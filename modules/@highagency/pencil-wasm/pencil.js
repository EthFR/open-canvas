async function wd(p = {}) {
  var _,
    t = p,
    a = !!globalThis.window,
    l = !!globalThis.WorkerGlobalScope,
    o = globalThis.process?.versions?.node && globalThis.process?.type != "renderer";
  if (o) {
    let { createRequire: e } = await import("node:module");
    var d = e(import.meta.url);
  }
  var m = [],
    b = "./this.program",
    k = (e, n) => {
      throw n;
    },
    P = import.meta.url,
    T = "";
  function B(e) {
    return t.locateFile ? t.locateFile(e, T) : T + e;
  }
  var ce, ee;
  if (o) {
    var W = d("node:fs");
    (P.startsWith("file:") && (T = d("node:path").dirname(d("node:url").fileURLToPath(P)) + "/"),
      (ee = (e) => {
        e = Ut(e) ? new URL(e) : e;
        var n = W.readFileSync(e);
        return n;
      }),
      (ce = async (e, n = !0) => {
        e = Ut(e) ? new URL(e) : e;
        var i = W.readFileSync(e, n ? void 0 : "utf8");
        return i;
      }),
      process.argv.length > 1 && (b = process.argv[1].replace(/\\/g, "/")),
      (m = process.argv.slice(2)),
      (k = (e, n) => {
        throw ((process.exitCode = e), n);
      }));
  } else if (a || l) {
    try {
      T = new URL(".", P).href;
    } catch {}
    ce = async (e) => {
      var n = await fetch(e, { credentials: "same-origin" });
      if (n.ok) return n.arrayBuffer();
      throw new Error(n.status + " : " + n.url);
    };
  }
  var Qe = console.log.bind(console),
    q = console.error.bind(console),
    te,
    le = !1,
    fe,
    Ut = (e) => e.startsWith("file://");
  class L {}
  class M_ extends L {}
  var jt,
    It,
    Dt = !1;
  function Ot() {
    var e = Ce.buffer;
    ((t.HEAP8 = Be = new Int8Array(e)),
      (t.HEAP16 = Nt = new Int16Array(e)),
      (t.HEAPU8 = z = new Uint8Array(e)),
      (t.HEAPU16 = Vt = new Uint16Array(e)),
      (t.HEAP32 = y = new Int32Array(e)),
      (t.HEAPU32 = R = new Uint32Array(e)),
      (t.HEAPF32 = F = new Float32Array(e)),
      (t.HEAPF64 = z_ = new Float64Array(e)),
      (zt = new BigInt64Array(e)),
      (V_ = new BigUint64Array(e)));
  }
  function th() {}
  function U_() {
    ((Dt = !0), K.Tc());
  }
  function _h() {}
  function Wt(e) {
    (t.onAbort?.(e),
      (e = `Aborted(${e})`),
      q(e),
      (le = !0),
      (e += ". Build with -sASSERTIONS for more info."));
    var n = new WebAssembly.RuntimeError(e);
    throw (It?.(n), n);
  }
  var Ee;
  function j_() {
    return t.locateFile ? B("pencil.wasm") : new URL("pencil.wasm", import.meta.url).href;
  }
  function I_(e) {
    if (e == Ee && te) return new Uint8Array(te);
    if (ee) return ee(e);
    throw "both async and sync fetching of the wasm failed";
  }
  async function D_(e) {
    if (!te)
      try {
        var n = await ce(e);
        return new Uint8Array(n);
      } catch {}
    return I_(e);
  }
  async function O_(e, n) {
    try {
      var i = await D_(e),
        c = await WebAssembly.instantiate(i, n);
      return c;
    } catch (s) {
      (q(`failed to asynchronously prepare wasm: ${s}`), Wt(s));
    }
  }
  async function W_(e, n, i) {
    if (!e && !o)
      try {
        var c = fetch(n, { credentials: "same-origin" }),
          s = await WebAssembly.instantiateStreaming(c, i);
        return s;
      } catch (f) {
        (q(`wasm streaming compile failed: ${f}`), q("falling back to ArrayBuffer instantiation"));
      }
    return O_(n, i);
  }
  function w_() {
    var e = { a: kd };
    return e;
  }
  async function N_() {
    function e(f, g) {
      return ((K = f.exports), (K = jd(K)), bd(K), (t.wasmExports = K), Ot(), K);
    }
    function n(f) {
      return e(f.instance);
    }
    var i = w_();
    Ee ??= j_();
    var c = await W_(te, Ee, i),
      s = n(c);
    return s;
  }
  class wt {
    name = "ExitStatus";
    constructor(n) {
      ((this.message = `Program terminated with exit(${n})`), (this.status = n));
    }
  }
  var Nt,
    y,
    zt,
    Be,
    F,
    z_,
    Vt,
    R,
    V_,
    z,
    M = (e) => P_(e),
    U = () => F_(),
    Xt = new TextDecoder(),
    qt = (e, n, i, c) => {
      var s = n + i;
      if (c) return s;
      for (; e[n] && !(n >= s); ) ++n;
      return n;
    },
    He = (e, n, i) => {
      if (((e >>>= 0), !e)) return "";
      var c = qt(z, e, n, i);
      return Xt.decode(z.subarray(e >>> 0, c >>> 0));
    },
    $e = {
      varargs: void 0,
      getStr(e) {
        var n = He(e);
        return n;
      },
    },
    X_ = 9007199254740992,
    q_ = -9007199254740992,
    ue = (e) => (e < q_ || e > X_ ? NaN : Number(e));
  function Q_(e, n, i) {
    return ((i >>>= 0), ($e.varargs = i), 0);
  }
  function E_(e, n) {
    n >>>= 0;
  }
  function $_(e, n, i) {
    return ((i >>>= 0), ($e.varargs = i), 0);
  }
  function J_(e, n) {
    ((e >>>= 0), (n >>>= 0));
  }
  function Y_(e, n, i, c) {
    ((n >>>= 0), (i >>>= 0));
  }
  function K_(e, n, i, c) {
    ((n >>>= 0), (c >>>= 0), ($e.varargs = c));
  }
  function Z_(e, n) {
    ((e >>>= 0), (n >>>= 0));
  }
  var er = () => Wt(""),
    tr = 0,
    _r = () => {
      tr = 0;
    },
    rr = () => {
      throw new M_();
    };
  function nr(e, n) {
    ((e = ue(e)), (n >>>= 0));
    var i = new Date(e * 1e3);
    ((y[(n >>> 2) >>> 0] = i.getUTCSeconds()),
      (y[((n + 4) >>> 2) >>> 0] = i.getUTCMinutes()),
      (y[((n + 8) >>> 2) >>> 0] = i.getUTCHours()),
      (y[((n + 12) >>> 2) >>> 0] = i.getUTCDate()),
      (y[((n + 16) >>> 2) >>> 0] = i.getUTCMonth()),
      (y[((n + 20) >>> 2) >>> 0] = i.getUTCFullYear() - 1900),
      (y[((n + 24) >>> 2) >>> 0] = i.getUTCDay()));
    var c = Date.UTC(i.getUTCFullYear(), 0, 1, 0, 0, 0, 0),
      s = ((i.getTime() - c) / (1e3 * 60 * 60 * 24)) | 0;
    y[((n + 28) >>> 2) >>> 0] = s;
  }
  function ir(e, n, i, c, s, f, g) {
    return ((e >>>= 0), (s = ue(s)), (f >>>= 0), (g >>>= 0), -52);
  }
  function ar(e, n, i, c, s, f) {
    ((e >>>= 0), (n >>>= 0), (f = ue(f)));
  }
  var ye = {},
    Qt = (e) => {
      if (e instanceof wt || e == "unwind") return fe;
      k(1, e);
    },
    Et = () => !0,
    $t = (e) => {
      ((fe = e), Et() || (le = !0), k(e, new wt(e)));
    },
    cr = (e, n) => {
      ((fe = e), $t(e));
    },
    Jt = cr,
    lr = () => {
      if (!Et())
        try {
          Jt(fe);
        } catch (e) {
          Qt(e);
        }
    },
    sr = (e) => {
      if (!le)
        try {
          return e();
        } catch (n) {
          Qt(n);
        } finally {
          lr();
        }
    },
    Yt = () => performance.now(),
    pr = (e, n) => {
      if ((ye[e] && (clearTimeout(ye[e].id), delete ye[e]), !n)) return 0;
      var i = setTimeout(() => {
        (delete ye[e], sr(() => A_(e, Yt())));
      }, n);
      return ((ye[e] = { id: i, timeout_ms: n }), 0);
    },
    or = (e, n, i, c) => {
      if (((i >>>= 0), !(c > 0))) return 0;
      for (var s = i, f = i + c - 1, g = 0; g < e.length; ++g) {
        var v = e.codePointAt(g);
        if (v <= 127) {
          if (i >= f) break;
          n[i++ >>> 0] = v;
        } else if (v <= 2047) {
          if (i + 1 >= f) break;
          ((n[i++ >>> 0] = 192 | (v >> 6)), (n[i++ >>> 0] = 128 | (v & 63)));
        } else if (v <= 65535) {
          if (i + 2 >= f) break;
          ((n[i++ >>> 0] = 224 | (v >> 12)),
            (n[i++ >>> 0] = 128 | ((v >> 6) & 63)),
            (n[i++ >>> 0] = 128 | (v & 63)));
        } else {
          if (i + 3 >= f) break;
          ((n[i++ >>> 0] = 240 | (v >> 18)),
            (n[i++ >>> 0] = 128 | ((v >> 12) & 63)),
            (n[i++ >>> 0] = 128 | ((v >> 6) & 63)),
            (n[i++ >>> 0] = 128 | (v & 63)),
            g++);
        }
      }
      return ((n[i >>> 0] = 0), i - s);
    },
    _e = (e, n, i) => or(e, z, n, i),
    fr = function (e, n, i, c) {
      ((e >>>= 0), (n >>>= 0), (i >>>= 0), (c >>>= 0));
      var s = new Date().getFullYear(),
        f = new Date(s, 0, 1),
        g = new Date(s, 6, 1),
        v = f.getTimezoneOffset(),
        S = g.getTimezoneOffset(),
        C = Math.max(v, S);
      ((R[(e >>> 2) >>> 0] = C * 60), (y[(n >>> 2) >>> 0] = +(v != S)));
      var Z = (B_) => {
          var Dd = B_ >= 0 ? "-" : "+",
            H_ = Math.abs(B_),
            Od = String(Math.floor(H_ / 60)).padStart(2, "0"),
            Wd = String(H_ % 60).padStart(2, "0");
          return `UTC${Dd}${Od}${Wd}`;
        },
        w = Z(v),
        T_ = Z(S);
      S < v ? (_e(w, i, 17), _e(T_, c, 17)) : (_e(w, c, 17), _e(T_, i, 17));
    },
    Kt = () => Date.now(),
    ur = 1,
    dr = (e) => e >= 0 && e <= 3;
  function hr(e, n, i) {
    if (((n = ue(n)), (i >>>= 0), !dr(e))) return 28;
    var c;
    if (e === 0) c = Kt();
    else if (ur) c = Yt();
    else return 52;
    var s = Math.round(c * 1e3 * 1e3);
    return ((zt[(i >>> 3) >>> 0] = BigInt(s)), 0);
  }
  var u,
    gr = (e) => !!(e.dibvbi = e.getExtension("WEBGL_draw_instanced_base_vertex_base_instance")),
    mr = (e) => !!(e.mdibvbi = e.getExtension("WEBGL_multi_draw_instanced_base_vertex_base_instance")),
    vr = (e) => !!(e.extPolygonOffsetClamp = e.getExtension("EXT_polygon_offset_clamp")),
    br = (e) => !!(e.extClipControl = e.getExtension("EXT_clip_control")),
    kr = (e) => !!(e.webglPolygonMode = e.getExtension("WEBGL_polygon_mode")),
    yr = (e) => !!(e.multiDrawWebgl = e.getExtension("WEBGL_multi_draw")),
    Zt = (e) => {
      var n = [
        "EXT_color_buffer_float",
        "EXT_conservative_depth",
        "EXT_disjoint_timer_query_webgl2",
        "EXT_texture_norm16",
        "NV_shader_noperspective_interpolation",
        "WEBGL_clip_cull_distance",
        "EXT_clip_control",
        "EXT_color_buffer_half_float",
        "EXT_depth_clamp",
        "EXT_float_blend",
        "EXT_polygon_offset_clamp",
        "EXT_texture_compression_bptc",
        "EXT_texture_compression_rgtc",
        "EXT_texture_filter_anisotropic",
        "KHR_parallel_shader_compile",
        "OES_texture_float_linear",
        "WEBGL_blend_func_extended",
        "WEBGL_compressed_texture_astc",
        "WEBGL_compressed_texture_etc",
        "WEBGL_compressed_texture_etc1",
        "WEBGL_compressed_texture_s3tc",
        "WEBGL_compressed_texture_s3tc_srgb",
        "WEBGL_debug_renderer_info",
        "WEBGL_debug_shaders",
        "WEBGL_lose_context",
        "WEBGL_multi_draw",
        "WEBGL_polygon_mode",
      ];
      return (e.getSupportedExtensions() || []).filter((i) => n.includes(i));
    },
    h = {
      counter: 1,
      buffers: [],
      programs: [],
      framebuffers: [],
      renderbuffers: [],
      textures: [],
      shaders: [],
      vaos: [],
      contexts: [],
      offscreenCanvases: {},
      queries: [],
      samplers: [],
      transformFeedbacks: [],
      syncs: [],
      stringCache: {},
      stringiCache: {},
      unpackAlignment: 4,
      unpackRowLength: 0,
      recordError: (e) => {
        h.lastError || (h.lastError = e);
      },
      getNewId: (e) => {
        for (var n = h.counter++, i = e.length; i < n; i++) e[i] = null;
        return n;
      },
      genObject: (e, n, i, c) => {
        for (var s = 0; s < e; s++) {
          var f = u[i](),
            g = f && h.getNewId(c);
          (f ? ((f.name = g), (c[g] = f)) : h.recordError(1282), (y[((n + s * 4) >>> 2) >>> 0] = g));
        }
      },
      getSource: (e, n, i, c) => {
        for (var s = "", f = 0; f < n; ++f) {
          var g = c ? R[((c + f * 4) >>> 2) >>> 0] : void 0;
          s += He(R[((i + f * 4) >>> 2) >>> 0], g);
        }
        return s;
      },
      createContext: (e, n) => {
        if (!e.getContextSafariWebGL2Fixed) {
          let s = function (f, g) {
            var v = e.getContextSafariWebGL2Fixed(f, g);
            return (f == "webgl") == v instanceof WebGLRenderingContext ? v : null;
          };
          ((e.getContextSafariWebGL2Fixed = e.getContext), (e.getContext = s));
        }
        var i = e.getContext("webgl2", n);
        if (!i) return 0;
        var c = h.registerContext(i, n);
        return c;
      },
      registerContext: (e, n) => {
        var i = h.getNewId(h.contexts),
          c = { handle: i, attributes: n, version: n.majorVersion, GLctx: e };
        return (
          e.canvas && (e.canvas.GLctxObject = c),
          (h.contexts[i] = c),
          (typeof n.enableExtensionsByDefault > "u" || n.enableExtensionsByDefault) &&
            h.initExtensions(c),
          i
        );
      },
      makeContextCurrent: (e) => (
        (h.currentContext = h.contexts[e]),
        (t.ctx = u = h.currentContext?.GLctx),
        !(e && !u)
      ),
      getContext: (e) => h.contexts[e],
      deleteContext: (e) => {
        (h.currentContext === h.contexts[e] && (h.currentContext = null),
          typeof JSEvents == "object" && JSEvents.removeAllHandlersOnTarget(h.contexts[e].GLctx.canvas),
          h.contexts[e]?.GLctx.canvas && (h.contexts[e].GLctx.canvas.GLctxObject = void 0),
          (h.contexts[e] = null));
      },
      initExtensions: (e) => {
        if (((e ||= h.currentContext), !e.initExtensionsDone)) {
          e.initExtensionsDone = !0;
          var n = e.GLctx;
          (yr(n),
            vr(n),
            br(n),
            kr(n),
            gr(n),
            mr(n),
            e.version >= 2 &&
              (n.disjointTimerQueryExt = n.getExtension("EXT_disjoint_timer_query_webgl2")),
            (e.version < 2 || !n.disjointTimerQueryExt) &&
              (n.disjointTimerQueryExt = n.getExtension("EXT_disjoint_timer_query")));
          for (var i of Zt(n)) !i.includes("lose_context") && !i.includes("debug") && n.getExtension(i);
        }
      },
    },
    Ar = (e) => u.activeTexture(e),
    Pr = (e, n) => {
      u.attachShader(h.programs[e], h.shaders[n]);
    },
    Sr = (e, n) => {
      u.beginQuery(e, h.queries[n]);
    },
    Fr = (e, n) => {
      u.disjointTimerQueryExt.beginQueryEXT(e, h.queries[n]);
    };
  function Tr(e, n, i) {
    ((i >>>= 0), u.bindAttribLocation(h.programs[e], n, He(i)));
  }
  var Br = (e, n) => {
      (e == 35051
        ? (u.currentPixelPackBufferBinding = n)
        : e == 35052 && (u.currentPixelUnpackBufferBinding = n),
        u.bindBuffer(e, h.buffers[n]));
    },
    e_ = (e, n) => {
      u.bindFramebuffer(e, h.framebuffers[n]);
    },
    Hr = (e, n) => {
      u.bindRenderbuffer(e, h.renderbuffers[n]);
    },
    xr = (e, n) => {
      u.bindSampler(e, h.samplers[n]);
    },
    Cr = (e, n) => {
      u.bindTexture(e, h.textures[n]);
    },
    t_ = (e) => {
      u.bindVertexArray(h.vaos[e]);
    },
    Gr = t_,
    Lr = Gr,
    Rr = (e, n, i, c) => u.blendColor(e, n, i, c),
    Mr = (e) => u.blendEquation(e),
    Ur = (e, n) => u.blendFunc(e, n),
    jr = (e, n, i, c, s, f, g, v, S, C) => u.blitFramebuffer(e, n, i, c, s, f, g, v, S, C);
  function Ir(e, n, i, c) {
    ((n >>>= 0), (i >>>= 0), u.bufferData(e, i ? z.subarray(i >>> 0, (i + n) >>> 0) : n, c));
  }
  function Dr(e, n, i, c) {
    ((n >>>= 0), (i >>>= 0), (c >>>= 0), u.bufferSubData(e, n, z.subarray(c >>> 0, (c + i) >>> 0)));
  }
  var Or = (e) => u.checkFramebufferStatus(e),
    __ = (e) => u.clear(e),
    r_ = (e, n, i, c) => u.clearColor(e, n, i, c),
    n_ = (e) => u.clearStencil(e);
  function Wr(e, n, i) {
    return ((e >>>= 0), (i = Number(i)), u.clientWaitSync(h.syncs[e], n, i));
  }
  var wr = (e, n, i, c) => {
      u.colorMask(!!e, !!n, !!i, !!c);
    },
    Nr = (e) => {
      u.compileShader(h.shaders[e]);
    };
  function zr(e, n, i, c, s, f, g, v) {
    if (((v >>>= 0), u.currentPixelUnpackBufferBinding || !g)) {
      u.compressedTexImage2D(e, n, i, c, s, f, g, v);
      return;
    }
    u.compressedTexImage2D(e, n, i, c, s, f, z.subarray(v >>> 0, (v + g) >>> 0));
  }
  function Vr(e, n, i, c, s, f, g, v, S) {
    if (((S >>>= 0), u.currentPixelUnpackBufferBinding || !v)) {
      u.compressedTexSubImage2D(e, n, i, c, s, f, g, v, S);
      return;
    }
    u.compressedTexSubImage2D(e, n, i, c, s, f, g, z.subarray(S >>> 0, (S + v) >>> 0));
  }
  function Xr(e, n, i, c, s) {
    return ((i >>>= 0), (c >>>= 0), (s >>>= 0), u.copyBufferSubData(e, n, i, c, s));
  }
  var qr = (e, n, i, c, s, f, g, v) => u.copyTexSubImage2D(e, n, i, c, s, f, g, v),
    Qr = () => {
      var e = h.getNewId(h.programs),
        n = u.createProgram();
      return (
        (n.name = e),
        (n.maxUniformLength = n.maxAttributeLength = n.maxUniformBlockNameLength = 0),
        (n.uniformIdCounter = 1),
        (h.programs[e] = n),
        e
      );
    },
    Er = (e) => {
      var n = h.getNewId(h.shaders);
      return ((h.shaders[n] = u.createShader(e)), n);
    },
    $r = (e) => u.cullFace(e);
  function Jr(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.buffers[c];
      s &&
        (u.deleteBuffer(s),
        (s.name = 0),
        (h.buffers[c] = null),
        c == u.currentPixelPackBufferBinding && (u.currentPixelPackBufferBinding = 0),
        c == u.currentPixelUnpackBufferBinding && (u.currentPixelUnpackBufferBinding = 0));
    }
  }
  function Yr(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; ++i) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.framebuffers[c];
      s && (u.deleteFramebuffer(s), (s.name = 0), (h.framebuffers[c] = null));
    }
  }
  var Kr = (e) => {
    if (e) {
      var n = h.programs[e];
      if (!n) {
        h.recordError(1281);
        return;
      }
      (u.deleteProgram(n), (n.name = 0), (h.programs[e] = null));
    }
  };
  function Zr(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.queries[c];
      s && (u.deleteQuery(s), (h.queries[c] = null));
    }
  }
  function en(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.queries[c];
      s && (u.disjointTimerQueryExt.deleteQueryEXT(s), (h.queries[c] = null));
    }
  }
  function tn(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.renderbuffers[c];
      s && (u.deleteRenderbuffer(s), (s.name = 0), (h.renderbuffers[c] = null));
    }
  }
  function _n(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.samplers[c];
      s && (u.deleteSampler(s), (s.name = 0), (h.samplers[c] = null));
    }
  }
  var rn = (e) => {
    if (e) {
      var n = h.shaders[e];
      if (!n) {
        h.recordError(1281);
        return;
      }
      (u.deleteShader(n), (h.shaders[e] = null));
    }
  };
  function nn(e) {
    if (((e >>>= 0), !!e)) {
      var n = h.syncs[e];
      if (!n) {
        h.recordError(1281);
        return;
      }
      (u.deleteSync(n), (n.name = 0), (h.syncs[e] = null));
    }
  }
  function an(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0],
        s = h.textures[c];
      s && (u.deleteTexture(s), (s.name = 0), (h.textures[c] = null));
    }
  }
  function i_(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = y[((n + i * 4) >>> 2) >>> 0];
      (u.deleteVertexArray(h.vaos[c]), (h.vaos[c] = null));
    }
  }
  var cn = i_,
    ln = cn,
    sn = (e) => {
      u.depthMask(!!e);
    },
    pn = (e) => u.disable(e),
    on = (e) => {
      u.disableVertexAttribArray(e);
    },
    fn = (e, n, i) => {
      u.drawArrays(e, n, i);
    },
    un = (e, n, i, c) => {
      u.drawArraysInstanced(e, n, i, c);
    },
    dn = (e, n, i, c, s) => {
      u.dibvbi.drawArraysInstancedBaseInstanceWEBGL(e, n, i, c, s);
    },
    xe = [];
  function hn(e, n) {
    n >>>= 0;
    for (var i = xe[e], c = 0; c < e; c++) i[c] = y[((n + c * 4) >>> 2) >>> 0];
    u.drawBuffers(i);
  }
  function a_(e, n, i, c) {
    ((c >>>= 0), u.drawElements(e, n, i, c));
  }
  function gn(e, n, i, c, s) {
    ((c >>>= 0), u.drawElementsInstanced(e, n, i, c, s));
  }
  var mn = (e, n, i, c, s, f, g) => {
      u.dibvbi.drawElementsInstancedBaseVertexBaseInstanceWEBGL(e, n, i, c, s, f, g);
    },
    vn = a_;
  function bn(e, n, i, c, s, f) {
    ((f >>>= 0), vn(e, c, s, f));
  }
  var kn = (e) => u.enable(e),
    yn = (e) => {
      u.enableVertexAttribArray(e);
    },
    An = (e) => u.endQuery(e),
    Pn = (e) => {
      u.disjointTimerQueryExt.endQueryEXT(e);
    };
  function Sn(e, n) {
    var i = u.fenceSync(e, n);
    if (i) {
      var c = h.getNewId(h.syncs);
      return ((i.name = c), (h.syncs[c] = i), c);
    }
    return 0;
  }
  var Fn = () => u.finish(),
    Tn = () => u.flush(),
    Bn = (e, n, i, c) => {
      u.framebufferRenderbuffer(e, n, i, h.renderbuffers[c]);
    },
    Hn = (e, n, i, c, s) => {
      u.framebufferTexture2D(e, n, i, h.textures[c], s);
    },
    xn = (e) => u.frontFace(e);
  function Cn(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createBuffer", h.buffers));
  }
  function Gn(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createFramebuffer", h.framebuffers));
  }
  function Ln(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createQuery", h.queries));
  }
  function Rn(e, n) {
    n >>>= 0;
    for (var i = 0; i < e; i++) {
      var c = u.disjointTimerQueryExt.createQueryEXT();
      if (!c) {
        for (h.recordError(1282); i < e; ) y[((n + i++ * 4) >>> 2) >>> 0] = 0;
        return;
      }
      var s = h.getNewId(h.queries);
      ((c.name = s), (h.queries[s] = c), (y[((n + i * 4) >>> 2) >>> 0] = s));
    }
  }
  function Mn(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createRenderbuffer", h.renderbuffers));
  }
  function Un(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createSampler", h.samplers));
  }
  function jn(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createTexture", h.textures));
  }
  function c_(e, n) {
    ((n >>>= 0), h.genObject(e, n, "createVertexArray", h.vaos));
  }
  var In = c_,
    Dn = In,
    On = (e) => u.generateMipmap(e);
  function Wn(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    y[(i >>> 2) >>> 0] = u.getBufferParameter(e, n);
  }
  var wn = () => {
      var e = u.getError() || h.lastError;
      return ((h.lastError = 0), e);
    },
    l_ = (e, n) => {
      R[(e >>> 2) >>> 0] = n;
      var i = R[(e >>> 2) >>> 0];
      R[((e + 4) >>> 2) >>> 0] = (n - i) / 4294967296;
    },
    Je = () => {
      var e = Zt(u);
      return ((e = e.concat(e.map((n) => "GL_" + n))), e);
    },
    s_ = (e, n, i) => {
      if (!n) {
        h.recordError(1281);
        return;
      }
      var c = void 0;
      switch (e) {
        case 36346:
          c = 1;
          break;
        case 36344:
          i != 0 && i != 1 && h.recordError(1280);
          return;
        case 34814:
        case 36345:
          c = 0;
          break;
        case 34466:
          var s = u.getParameter(34467);
          c = s ? s.length : 0;
          break;
        case 33309:
          if (h.currentContext.version < 2) {
            h.recordError(1282);
            return;
          }
          c = Je().length;
          break;
        case 33307:
        case 33308:
          if (h.currentContext.version < 2) {
            h.recordError(1280);
            return;
          }
          c = e == 33307 ? 3 : 0;
          break;
      }
      if (c === void 0) {
        var f = u.getParameter(e);
        switch (typeof f) {
          case "number":
            c = f;
            break;
          case "boolean":
            c = f ? 1 : 0;
            break;
          case "string":
            h.recordError(1280);
            return;
          case "object":
            if (f === null)
              switch (e) {
                case 34964:
                case 35725:
                case 34965:
                case 36006:
                case 36007:
                case 32873:
                case 34229:
                case 36662:
                case 36663:
                case 35053:
                case 35055:
                case 36010:
                case 35097:
                case 35869:
                case 32874:
                case 36389:
                case 35983:
                case 35368:
                case 34068: {
                  c = 0;
                  break;
                }
                default: {
                  h.recordError(1280);
                  return;
                }
              }
            else if (
              f instanceof Float32Array ||
              f instanceof Uint32Array ||
              f instanceof Int32Array ||
              f instanceof Array
            ) {
              for (var g = 0; g < f.length; ++g)
                switch (i) {
                  case 0:
                    y[((n + g * 4) >>> 2) >>> 0] = f[g];
                    break;
                  case 2:
                    F[((n + g * 4) >>> 2) >>> 0] = f[g];
                    break;
                  case 4:
                    Be[(n + g) >>> 0] = f[g] ? 1 : 0;
                    break;
                }
              return;
            } else
              try {
                c = f.name | 0;
              } catch (v) {
                (h.recordError(1280),
                  q(
                    `GL_INVALID_ENUM in glGet${i}v: Unknown object returned from WebGL getParameter(${e})! (error: ${v})`,
                  ));
                return;
              }
            break;
          default:
            (h.recordError(1280),
              q(
                `GL_INVALID_ENUM in glGet${i}v: Native code calling glGet${i}v(${e}) and it returns ${f} of type ${typeof f}!`,
              ));
            return;
        }
      }
      switch (i) {
        case 1:
          l_(n, c);
          break;
        case 0:
          y[(n >>> 2) >>> 0] = c;
          break;
        case 2:
          F[(n >>> 2) >>> 0] = c;
          break;
        case 4:
          Be[n >>> 0] = c ? 1 : 0;
          break;
      }
    };
  function Nn(e, n) {
    return ((n >>>= 0), s_(e, n, 2));
  }
  function zn(e, n, i, c) {
    c >>>= 0;
    var s = u.getFramebufferAttachmentParameter(e, n, i);
    ((s instanceof WebGLRenderbuffer || s instanceof WebGLTexture) && (s = s.name | 0),
      (y[(c >>> 2) >>> 0] = s));
  }
  function p_(e, n) {
    return ((n >>>= 0), s_(e, n, 0));
  }
  function Vn(e, n, i, c) {
    ((i >>>= 0), (c >>>= 0));
    var s = u.getProgramInfoLog(h.programs[e]);
    s === null && (s = "(unknown error)");
    var f = n > 0 && c ? _e(s, c, n) : 0;
    i && (y[(i >>> 2) >>> 0] = f);
  }
  function Xn(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    if (e >= h.counter) {
      h.recordError(1281);
      return;
    }
    if (((e = h.programs[e]), n == 35716)) {
      var c = u.getProgramInfoLog(e);
      (c === null && (c = "(unknown error)"), (y[(i >>> 2) >>> 0] = c.length + 1));
    } else if (n == 35719) {
      if (!e.maxUniformLength)
        for (var s = u.getProgramParameter(e, 35718), f = 0; f < s; ++f)
          e.maxUniformLength = Math.max(e.maxUniformLength, u.getActiveUniform(e, f).name.length + 1);
      y[(i >>> 2) >>> 0] = e.maxUniformLength;
    } else if (n == 35722) {
      if (!e.maxAttributeLength)
        for (var g = u.getProgramParameter(e, 35721), f = 0; f < g; ++f)
          e.maxAttributeLength = Math.max(e.maxAttributeLength, u.getActiveAttrib(e, f).name.length + 1);
      y[(i >>> 2) >>> 0] = e.maxAttributeLength;
    } else if (n == 35381) {
      if (!e.maxUniformBlockNameLength)
        for (var v = u.getProgramParameter(e, 35382), f = 0; f < v; ++f)
          e.maxUniformBlockNameLength = Math.max(
            e.maxUniformBlockNameLength,
            u.getActiveUniformBlockName(e, f).length + 1,
          );
      y[(i >>> 2) >>> 0] = e.maxUniformBlockNameLength;
    } else y[(i >>> 2) >>> 0] = u.getProgramParameter(e, n);
  }
  function o_(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    var c = h.queries[e],
      s;
    h.currentContext.version < 2
      ? (s = u.disjointTimerQueryExt.getQueryObjectEXT(c, n))
      : (s = u.getQueryParameter(c, n));
    var f;
    (typeof s == "boolean" ? (f = s ? 1 : 0) : (f = s), l_(i, f));
  }
  var qn = o_,
    Qn = qn;
  function En(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    var c = h.queries[e],
      s = u.getQueryParameter(c, n),
      f;
    (typeof s == "boolean" ? (f = s ? 1 : 0) : (f = s), (y[(i >>> 2) >>> 0] = f));
  }
  function $n(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    var c = h.queries[e],
      s = u.disjointTimerQueryExt.getQueryObjectEXT(c, n),
      f;
    (typeof s == "boolean" ? (f = s ? 1 : 0) : (f = s), (y[(i >>> 2) >>> 0] = f));
  }
  var Jn = $n,
    Yn = Jn;
  function Kn(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    y[(i >>> 2) >>> 0] = u.getQuery(e, n);
  }
  function Zn(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    y[(i >>> 2) >>> 0] = u.disjointTimerQueryExt.getQueryEXT(e, n);
  }
  function ei(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    y[(i >>> 2) >>> 0] = u.getRenderbufferParameter(e, n);
  }
  function ti(e, n, i, c) {
    ((i >>>= 0), (c >>>= 0));
    var s = u.getShaderInfoLog(h.shaders[e]);
    s === null && (s = "(unknown error)");
    var f = n > 0 && c ? _e(s, c, n) : 0;
    i && (y[(i >>> 2) >>> 0] = f);
  }
  function _i(e, n, i, c) {
    ((i >>>= 0), (c >>>= 0));
    var s = u.getShaderPrecisionFormat(e, n);
    ((y[(i >>> 2) >>> 0] = s.rangeMin),
      (y[((i + 4) >>> 2) >>> 0] = s.rangeMax),
      (y[(c >>> 2) >>> 0] = s.precision));
  }
  function ri(e, n, i) {
    if (((i >>>= 0), !i)) {
      h.recordError(1281);
      return;
    }
    if (n == 35716) {
      var c = u.getShaderInfoLog(h.shaders[e]);
      c === null && (c = "(unknown error)");
      var s = c ? c.length + 1 : 0;
      y[(i >>> 2) >>> 0] = s;
    } else if (n == 35720) {
      var f = u.getShaderSource(h.shaders[e]),
        g = f ? f.length + 1 : 0;
      y[(i >>> 2) >>> 0] = g;
    } else y[(i >>> 2) >>> 0] = u.getShaderParameter(h.shaders[e], n);
  }
  var f_ = (e) => {
      for (var n = 0, i = 0; i < e.length; ++i) {
        var c = e.charCodeAt(i);
        c <= 127 ? n++ : c <= 2047 ? (n += 2) : c >= 55296 && c <= 57343 ? ((n += 4), ++i) : (n += 3);
      }
      return n;
    },
    Ae = (e) => {
      var n = f_(e) + 1,
        i = y_(n);
      return (i && _e(e, i, n), i);
    };
  function u_(e) {
    var n = h.stringCache[e];
    if (!n) {
      switch (e) {
        case 7939:
          n = Ae(Je().join(" "));
          break;
        case 7936:
        case 7937:
        case 37445:
        case 37446:
          var i = u.getParameter(e);
          (i || h.recordError(1280), (n = i ? Ae(i) : 0));
          break;
        case 7938:
          var c = u.getParameter(7938),
            s = `OpenGL ES 2.0 (${c})`;
          ((s = `OpenGL ES 3.0 (${c})`), (n = Ae(s)));
          break;
        case 35724:
          var f = u.getParameter(35724),
            g = /^WebGL GLSL ES ([0-9]\.[0-9][0-9]?)(?:$| .*)/,
            v = f.match(g);
          (v !== null &&
            (v[1].length == 3 && (v[1] = v[1] + "0"), (f = `OpenGL ES GLSL ES ${v[1]} (${f})`)),
            (n = Ae(f)));
          break;
        default:
          h.recordError(1280);
      }
      h.stringCache[e] = n;
    }
    return n;
  }
  function d_(e, n) {
    if (h.currentContext.version < 2) return (h.recordError(1282), 0);
    var i = h.stringiCache[e];
    if (i) return n < 0 || n >= i.length ? (h.recordError(1281), 0) : i[n];
    if (e === 7939) {
      var c = Je().map(Ae);
      return ((i = h.stringiCache[e] = c), n < 0 || n >= i.length ? (h.recordError(1281), 0) : i[n]);
    } else return (h.recordError(1280), 0);
  }
  var ni = (e) => parseInt(e),
    h_ = (e) => e.slice(-1) == "]" && e.lastIndexOf("["),
    ii = (e) => {
      var n = e.uniformLocsById,
        i = e.uniformSizeAndIdsByName,
        c,
        s;
      if (!n) {
        ((e.uniformLocsById = n = {}), (e.uniformArrayNamesById = {}));
        var f = u.getProgramParameter(e, 35718);
        for (c = 0; c < f; ++c) {
          var g = u.getActiveUniform(e, c),
            v = g.name,
            S = g.size,
            C = h_(v),
            Z = C > 0 ? v.slice(0, C) : v,
            w = e.uniformIdCounter;
          for (e.uniformIdCounter += S, i[Z] = [S, w], s = 0; s < S; ++s)
            ((n[w] = s), (e.uniformArrayNamesById[w++] = Z));
        }
      }
    };
  function ai(e, n) {
    if (((n >>>= 0), (n = He(n)), (e = h.programs[e]))) {
      ii(e);
      var i = e.uniformLocsById,
        c = 0,
        s = n,
        f = h_(n);
      f > 0 && ((c = ni(n.slice(f + 1)) >>> 0), (s = n.slice(0, f)));
      var g = e.uniformSizeAndIdsByName[s];
      if (g && c < g[0] && ((c += g[1]), (i[c] = i[c] || u.getUniformLocation(e, n)))) return c;
    } else h.recordError(1281);
    return -1;
  }
  function ci(e, n, i) {
    i >>>= 0;
    for (var c = xe[n], s = 0; s < n; s++) c[s] = y[((i + s * 4) >>> 2) >>> 0];
    u.invalidateFramebuffer(e, c);
  }
  function li(e, n, i, c, s, f, g) {
    i >>>= 0;
    for (var v = xe[n], S = 0; S < n; S++) v[S] = y[((i + S * 4) >>> 2) >>> 0];
    u.invalidateSubFramebuffer(e, v, c, s, f, g);
  }
  function si(e) {
    return ((e >>>= 0), u.isSync(h.syncs[e]));
  }
  var pi = (e) => {
      var n = h.textures[e];
      return n ? u.isTexture(n) : 0;
    },
    oi = (e) => u.lineWidth(e),
    fi = (e) => {
      ((e = h.programs[e]), u.linkProgram(e), (e.uniformLocsById = 0), (e.uniformSizeAndIdsByName = {}));
    },
    ui = (e, n, i, c, s, f) => {
      u.mdibvbi.multiDrawArraysInstancedBaseInstanceWEBGL(
        e,
        y,
        n >>> 2,
        y,
        i >>> 2,
        y,
        c >>> 2,
        R,
        s >>> 2,
        f,
      );
    },
    di = (e, n, i, c, s, f, g, v) => {
      u.mdibvbi.multiDrawElementsInstancedBaseVertexBaseInstanceWEBGL(
        e,
        y,
        n >>> 2,
        i,
        y,
        c >>> 2,
        y,
        s >>> 2,
        y,
        f >>> 2,
        R,
        g >>> 2,
        v,
      );
    },
    hi = (e, n) => {
      (e == 3317 ? (h.unpackAlignment = n) : e == 3314 && (h.unpackRowLength = n), u.pixelStorei(e, n));
    },
    gi = (e, n) => {
      u.disjointTimerQueryExt.queryCounterEXT(h.queries[e], n);
    },
    mi = (e) => u.readBuffer(e),
    vi = (e, n, i) => {
      function c(g, v) {
        return (g + v - 1) & -v;
      }
      var s = (h.unpackRowLength || e) * i,
        f = c(s, h.unpackAlignment);
      return n * f;
    },
    bi = (e) => {
      var n = { 5: 3, 6: 4, 8: 2, 29502: 3, 29504: 4, 26917: 2, 26918: 2, 29846: 3, 29847: 4 };
      return n[e - 6402] || 1;
    },
    ki = (e) => (
      (e -= 5120),
      e == 0
        ? Be
        : e == 1
          ? z
          : e == 2
            ? Nt
            : e == 4
              ? y
              : e == 6
                ? F
                : e == 5 || e == 28922 || e == 28520 || e == 30779 || e == 30782
                  ? R
                  : Vt
    ),
    g_ = (e, n) => e >>> (31 - Math.clz32(n.BYTES_PER_ELEMENT)),
    Ye = (e, n, i, c, s, f) => {
      var g = ki(e),
        v = bi(n) * g.BYTES_PER_ELEMENT,
        S = vi(i, c, v);
      return g.subarray(g_(s, g) >>> 0, g_(s + S, g) >>> 0);
    };
  function yi(e, n, i, c, s, f, g) {
    if (((g >>>= 0), u.currentPixelPackBufferBinding)) {
      u.readPixels(e, n, i, c, s, f, g);
      return;
    }
    var v = Ye(f, s, i, c, g, s);
    if (!v) {
      h.recordError(1280);
      return;
    }
    u.readPixels(e, n, i, c, s, f, v);
  }
  var Ai = (e, n, i, c) => u.renderbufferStorage(e, n, i, c),
    Pi = (e, n, i, c, s) => u.renderbufferStorageMultisample(e, n, i, c, s),
    Si = (e, n, i) => {
      u.samplerParameterf(h.samplers[e], n, i);
    },
    Fi = (e, n, i) => {
      u.samplerParameteri(h.samplers[e], n, i);
    };
  function Ti(e, n, i) {
    i >>>= 0;
    var c = y[(i >>> 2) >>> 0];
    u.samplerParameteri(h.samplers[e], n, c);
  }
  var Bi = (e, n, i, c) => u.scissor(e, n, i, c);
  function Hi(e, n, i, c) {
    ((i >>>= 0), (c >>>= 0));
    var s = h.getSource(e, n, i, c);
    u.shaderSource(h.shaders[e], s);
  }
  var xi = (e, n, i) => u.stencilFunc(e, n, i),
    Ci = (e, n, i, c) => u.stencilFuncSeparate(e, n, i, c),
    Gi = (e) => u.stencilMask(e),
    Li = (e, n) => u.stencilMaskSeparate(e, n),
    Ri = (e, n, i) => u.stencilOp(e, n, i),
    Mi = (e, n, i, c) => u.stencilOpSeparate(e, n, i, c);
  function Ui(e, n, i, c, s, f, g, v, S) {
    if (((S >>>= 0), u.currentPixelUnpackBufferBinding)) {
      u.texImage2D(e, n, i, c, s, f, g, v, S);
      return;
    }
    var C = S ? Ye(v, g, c, s, S, i) : null;
    u.texImage2D(e, n, i, c, s, f, g, v, C);
  }
  var ji = (e, n, i) => u.texParameterf(e, n, i);
  function Ii(e, n, i) {
    i >>>= 0;
    var c = F[(i >>> 2) >>> 0];
    u.texParameterf(e, n, c);
  }
  var Di = (e, n, i) => u.texParameteri(e, n, i);
  function Oi(e, n, i) {
    i >>>= 0;
    var c = y[(i >>> 2) >>> 0];
    u.texParameteri(e, n, c);
  }
  var Wi = (e, n, i, c, s) => u.texStorage2D(e, n, i, c, s);
  function wi(e, n, i, c, s, f, g, v, S) {
    if (((S >>>= 0), u.currentPixelUnpackBufferBinding)) {
      u.texSubImage2D(e, n, i, c, s, f, g, v, S);
      return;
    }
    var C = S ? Ye(v, g, s, f, S, 0) : null;
    u.texSubImage2D(e, n, i, c, s, f, g, v, C);
  }
  var H = (e) => {
      var n = u.currentProgram;
      if (n) {
        var i = n.uniformLocsById[e];
        return (
          typeof i == "number" &&
            (n.uniformLocsById[e] = i =
              u.getUniformLocation(n, n.uniformArrayNamesById[e] + (i > 0 ? `[${i}]` : ""))),
          i
        );
      } else h.recordError(1282);
    },
    Ni = (e, n) => {
      u.uniform1f(H(e), n);
    },
    re = [];
  function zi(e, n, i) {
    if (((i >>>= 0), n <= 288))
      for (var c = re[n], s = 0; s < n; ++s) c[s] = F[((i + 4 * s) >>> 2) >>> 0];
    else var c = F.subarray((i >>> 2) >>> 0, ((i + n * 4) >>> 2) >>> 0);
    u.uniform1fv(H(e), c);
  }
  var Vi = (e, n) => {
      u.uniform1i(H(e), n);
    },
    Pe = [];
  function Xi(e, n, i) {
    if (((i >>>= 0), n <= 288))
      for (var c = Pe[n], s = 0; s < n; ++s) c[s] = y[((i + 4 * s) >>> 2) >>> 0];
    else var c = y.subarray((i >>> 2) >>> 0, ((i + n * 4) >>> 2) >>> 0);
    u.uniform1iv(H(e), c);
  }
  var qi = (e, n, i) => {
    u.uniform2f(H(e), n, i);
  };
  function Qi(e, n, i) {
    if (((i >>>= 0), n <= 144)) {
      n *= 2;
      for (var c = re[n], s = 0; s < n; s += 2)
        ((c[s] = F[((i + 4 * s) >>> 2) >>> 0]), (c[s + 1] = F[((i + (4 * s + 4)) >>> 2) >>> 0]));
    } else var c = F.subarray((i >>> 2) >>> 0, ((i + n * 8) >>> 2) >>> 0);
    u.uniform2fv(H(e), c);
  }
  var Ei = (e, n, i) => {
    u.uniform2i(H(e), n, i);
  };
  function $i(e, n, i) {
    if (((i >>>= 0), n <= 144)) {
      n *= 2;
      for (var c = Pe[n], s = 0; s < n; s += 2)
        ((c[s] = y[((i + 4 * s) >>> 2) >>> 0]), (c[s + 1] = y[((i + (4 * s + 4)) >>> 2) >>> 0]));
    } else var c = y.subarray((i >>> 2) >>> 0, ((i + n * 8) >>> 2) >>> 0);
    u.uniform2iv(H(e), c);
  }
  var Ji = (e, n, i, c) => {
    u.uniform3f(H(e), n, i, c);
  };
  function Yi(e, n, i) {
    if (((i >>>= 0), n <= 96)) {
      n *= 3;
      for (var c = re[n], s = 0; s < n; s += 3)
        ((c[s] = F[((i + 4 * s) >>> 2) >>> 0]),
          (c[s + 1] = F[((i + (4 * s + 4)) >>> 2) >>> 0]),
          (c[s + 2] = F[((i + (4 * s + 8)) >>> 2) >>> 0]));
    } else var c = F.subarray((i >>> 2) >>> 0, ((i + n * 12) >>> 2) >>> 0);
    u.uniform3fv(H(e), c);
  }
  var Ki = (e, n, i, c) => {
    u.uniform3i(H(e), n, i, c);
  };
  function Zi(e, n, i) {
    if (((i >>>= 0), n <= 96)) {
      n *= 3;
      for (var c = Pe[n], s = 0; s < n; s += 3)
        ((c[s] = y[((i + 4 * s) >>> 2) >>> 0]),
          (c[s + 1] = y[((i + (4 * s + 4)) >>> 2) >>> 0]),
          (c[s + 2] = y[((i + (4 * s + 8)) >>> 2) >>> 0]));
    } else var c = y.subarray((i >>> 2) >>> 0, ((i + n * 12) >>> 2) >>> 0);
    u.uniform3iv(H(e), c);
  }
  var ea = (e, n, i, c, s) => {
    u.uniform4f(H(e), n, i, c, s);
  };
  function ta(e, n, i) {
    if (((i >>>= 0), n <= 72)) {
      var c = re[4 * n],
        s = F;
      ((i = i >>> 2), (n *= 4));
      for (var f = 0; f < n; f += 4) {
        var g = i + f;
        ((c[f] = s[g >>> 0]),
          (c[f + 1] = s[(g + 1) >>> 0]),
          (c[f + 2] = s[(g + 2) >>> 0]),
          (c[f + 3] = s[(g + 3) >>> 0]));
      }
    } else var c = F.subarray((i >>> 2) >>> 0, ((i + n * 16) >>> 2) >>> 0);
    u.uniform4fv(H(e), c);
  }
  var _a = (e, n, i, c, s) => {
    u.uniform4i(H(e), n, i, c, s);
  };
  function ra(e, n, i) {
    if (((i >>>= 0), n <= 72)) {
      n *= 4;
      for (var c = Pe[n], s = 0; s < n; s += 4)
        ((c[s] = y[((i + 4 * s) >>> 2) >>> 0]),
          (c[s + 1] = y[((i + (4 * s + 4)) >>> 2) >>> 0]),
          (c[s + 2] = y[((i + (4 * s + 8)) >>> 2) >>> 0]),
          (c[s + 3] = y[((i + (4 * s + 12)) >>> 2) >>> 0]));
    } else var c = y.subarray((i >>> 2) >>> 0, ((i + n * 16) >>> 2) >>> 0);
    u.uniform4iv(H(e), c);
  }
  function na(e, n, i, c) {
    if (((c >>>= 0), n <= 72)) {
      n *= 4;
      for (var s = re[n], f = 0; f < n; f += 4)
        ((s[f] = F[((c + 4 * f) >>> 2) >>> 0]),
          (s[f + 1] = F[((c + (4 * f + 4)) >>> 2) >>> 0]),
          (s[f + 2] = F[((c + (4 * f + 8)) >>> 2) >>> 0]),
          (s[f + 3] = F[((c + (4 * f + 12)) >>> 2) >>> 0]));
    } else var s = F.subarray((c >>> 2) >>> 0, ((c + n * 16) >>> 2) >>> 0);
    u.uniformMatrix2fv(H(e), !!i, s);
  }
  function ia(e, n, i, c) {
    if (((c >>>= 0), n <= 32)) {
      n *= 9;
      for (var s = re[n], f = 0; f < n; f += 9)
        ((s[f] = F[((c + 4 * f) >>> 2) >>> 0]),
          (s[f + 1] = F[((c + (4 * f + 4)) >>> 2) >>> 0]),
          (s[f + 2] = F[((c + (4 * f + 8)) >>> 2) >>> 0]),
          (s[f + 3] = F[((c + (4 * f + 12)) >>> 2) >>> 0]),
          (s[f + 4] = F[((c + (4 * f + 16)) >>> 2) >>> 0]),
          (s[f + 5] = F[((c + (4 * f + 20)) >>> 2) >>> 0]),
          (s[f + 6] = F[((c + (4 * f + 24)) >>> 2) >>> 0]),
          (s[f + 7] = F[((c + (4 * f + 28)) >>> 2) >>> 0]),
          (s[f + 8] = F[((c + (4 * f + 32)) >>> 2) >>> 0]));
    } else var s = F.subarray((c >>> 2) >>> 0, ((c + n * 36) >>> 2) >>> 0);
    u.uniformMatrix3fv(H(e), !!i, s);
  }
  function aa(e, n, i, c) {
    if (((c >>>= 0), n <= 18)) {
      var s = re[16 * n],
        f = F;
      ((c = c >>> 2), (n *= 16));
      for (var g = 0; g < n; g += 16) {
        var v = c + g;
        ((s[g] = f[v >>> 0]),
          (s[g + 1] = f[(v + 1) >>> 0]),
          (s[g + 2] = f[(v + 2) >>> 0]),
          (s[g + 3] = f[(v + 3) >>> 0]),
          (s[g + 4] = f[(v + 4) >>> 0]),
          (s[g + 5] = f[(v + 5) >>> 0]),
          (s[g + 6] = f[(v + 6) >>> 0]),
          (s[g + 7] = f[(v + 7) >>> 0]),
          (s[g + 8] = f[(v + 8) >>> 0]),
          (s[g + 9] = f[(v + 9) >>> 0]),
          (s[g + 10] = f[(v + 10) >>> 0]),
          (s[g + 11] = f[(v + 11) >>> 0]),
          (s[g + 12] = f[(v + 12) >>> 0]),
          (s[g + 13] = f[(v + 13) >>> 0]),
          (s[g + 14] = f[(v + 14) >>> 0]),
          (s[g + 15] = f[(v + 15) >>> 0]));
      }
    } else var s = F.subarray((c >>> 2) >>> 0, ((c + n * 64) >>> 2) >>> 0);
    u.uniformMatrix4fv(H(e), !!i, s);
  }
  var ca = (e) => {
      ((e = h.programs[e]), u.useProgram(e), (u.currentProgram = e));
    },
    la = (e, n) => u.vertexAttrib1f(e, n);
  function sa(e, n) {
    ((n >>>= 0), u.vertexAttrib2f(e, F[n >>> 2], F[(n + 4) >>> 2]));
  }
  function pa(e, n) {
    ((n >>>= 0), u.vertexAttrib3f(e, F[n >>> 2], F[(n + 4) >>> 2], F[(n + 8) >>> 2]));
  }
  function oa(e, n) {
    ((n >>>= 0), u.vertexAttrib4f(e, F[n >>> 2], F[(n + 4) >>> 2], F[(n + 8) >>> 2], F[(n + 12) >>> 2]));
  }
  var fa = (e, n) => {
    u.vertexAttribDivisor(e, n);
  };
  function ua(e, n, i, c, s) {
    ((s >>>= 0), u.vertexAttribIPointer(e, n, i, c, s));
  }
  function da(e, n, i, c, s, f) {
    ((f >>>= 0), u.vertexAttribPointer(e, n, i, !!c, s, f));
  }
  var ha = (e, n, i, c) => u.viewport(e, n, i, c);
  function ga(e, n, i) {
    ((e >>>= 0), (i = Number(i)), u.waitSync(h.syncs[e], n, i));
  }
  var ma = () => 4294901760,
    va = (e, n) => Math.ceil(e / n) * n,
    ba = (e) => {
      var n = Ce.buffer.byteLength,
        i = ((e - n + 65535) / 65536) | 0;
      try {
        return (Ce.grow(i), Ot(), 1);
      } catch {}
    };
  function ka(e) {
    e >>>= 0;
    var n = z.length,
      i = ma();
    if (e > i) return !1;
    for (var c = 1; c <= 4; c *= 2) {
      var s = n * (1 + 0.2 / c);
      s = Math.min(s, e + 100663296);
      var f = Math.min(i, va(Math.max(e, s), 65536)),
        g = ba(f);
      if (g) return !0;
    }
    return !1;
  }
  var Ke = {},
    ya = () => b || "./this.program",
    Se = () => {
      if (!Se.strings) {
        var e = (globalThis.navigator?.language ?? "C").replace("-", "_") + ".UTF-8",
          n = {
            USER: "web_user",
            LOGNAME: "web_user",
            PATH: "/",
            PWD: "/",
            HOME: "/home/web_user",
            LANG: e,
            _: ya(),
          };
        for (var i in Ke) Ke[i] === void 0 ? delete n[i] : (n[i] = Ke[i]);
        var c = [];
        for (var i in n) c.push(`${i}=${n[i]}`);
        Se.strings = c;
      }
      return Se.strings;
    };
  function Aa(e, n) {
    ((e >>>= 0), (n >>>= 0));
    var i = 0,
      c = 0;
    for (var s of Se()) {
      var f = n + i;
      ((R[((e + c) >>> 2) >>> 0] = f), (i += _e(s, f, 1 / 0) + 1), (c += 4));
    }
    return 0;
  }
  function Pa(e, n) {
    ((e >>>= 0), (n >>>= 0));
    var i = Se();
    R[(e >>> 2) >>> 0] = i.length;
    var c = 0;
    for (var s of i) c += f_(s) + 1;
    return ((R[(n >>> 2) >>> 0] = c), 0);
  }
  var Sa = (e) => 52;
  function Fa(e, n, i, c, s) {
    return ((n >>>= 0), (i >>>= 0), (c = ue(c)), (s >>>= 0), 52);
  }
  function Ta(e, n, i, c) {
    return ((n >>>= 0), (i >>>= 0), (c >>>= 0), 52);
  }
  function Ba(e, n, i, c) {
    return ((n = ue(n)), (c >>>= 0), 70);
  }
  var Ha = [null, [], []],
    xa = (e, n = 0, i, c) => {
      n >>>= 0;
      var s = qt(e, n, i, c);
      return Xt.decode(e.buffer ? e.subarray(n, s) : new Uint8Array(e.slice(n, s)));
    },
    Ca = (e, n) => {
      var i = Ha[e];
      n === 0 || n === 10 ? ((e === 1 ? Qe : q)(xa(i)), (i.length = 0)) : i.push(n);
    };
  function Ga(e, n, i, c) {
    ((n >>>= 0), (i >>>= 0), (c >>>= 0));
    for (var s = 0, f = 0; f < i; f++) {
      var g = R[(n >>> 2) >>> 0],
        v = R[((n + 4) >>> 2) >>> 0];
      n += 8;
      for (var S = 0; S < v; S++) Ca(e, z[(g + S) >>> 0]);
      s += v;
    }
    return ((R[(c >>> 2) >>> 0] = s), 0);
  }
  var La = e_,
    Ra = __,
    Ma = r_,
    Ua = n_,
    ja = p_,
    Ia = u_,
    Da = d_,
    Ze = [],
    j = (e) => {
      var n = Ze[e];
      return (n || (Ze[e] = n = he.get(e)), n);
    },
    Oa = (e) => S_(e),
    Wa = (e, n) => {
      if (de)
        for (var i = e; i < e + n; i++) {
          var c = j(i);
          c && de.set(c, i);
        }
    },
    de,
    wa = (e) => (de || ((de = new WeakMap()), Wa(0, he.length)), de.get(e) || 0),
    m_ = [],
    Na = () => (m_.length ? m_.pop() : he.grow(1)),
    v_ = (e, n) => {
      (he.set(e, n), (Ze[e] = he.get(e)));
    },
    b_ = (e) => {
      let n = e.length;
      return [n % 128 | 128, n >> 7, ...e];
    },
    za = { i: 127, p: 127, j: 126, f: 125, d: 124, e: 111 },
    k_ = (e) =>
      b_(
        Array.from(e, (n) => {
          var i = za[n];
          return i;
        }),
      ),
    Va = (e, n) => {
      var i = Uint8Array.of(
          0,
          97,
          115,
          109,
          1,
          0,
          0,
          0,
          1,
          ...b_([1, 96, ...k_(n.slice(1)), ...k_(n[0] === "v" ? "" : n[0])]),
          2,
          7,
          1,
          1,
          101,
          1,
          102,
          0,
          0,
          7,
          5,
          1,
          1,
          102,
          0,
          0,
        ),
        c = new WebAssembly.Module(i),
        s = new WebAssembly.Instance(c, { e: { f: e } }),
        f = s.exports.f;
      return f;
    },
    Xa = (e, n) => {
      var i = wa(e);
      if (i) return i;
      var c = Na();
      try {
        v_(c, e);
      } catch (f) {
        if (!(f instanceof TypeError)) throw f;
        var s = Va(e, n);
        v_(c, s);
      }
      return (de.set(e, c), c);
    };
  for (let e = 0; e < 32; ++e) xe.push(new Array(e));
  for (var qa = new Float32Array(288), Y = 0; Y <= 288; ++Y) re[Y] = qa.subarray(0, Y);
  for (var Qa = new Int32Array(288), Y = 0; Y <= 288; ++Y) Pe[Y] = Qa.subarray(0, Y);
  (t.wasmBinary && (te = t.wasmBinary),
    (t.wasmExports = K),
    (t.stackSave = U),
    (t.stackRestore = M),
    (t.stackAlloc = Oa),
    (t.addFunction = Xa),
    (t.GL = h));
  function Ea(e, n, i) {
    t.pencilWriteStream(e, n, i);
  }
  var $a,
    Ja,
    y_,
    Ya,
    Ka,
    Za,
    ec,
    tc,
    _c,
    rc,
    nc,
    ic,
    ac,
    cc,
    lc,
    sc,
    pc,
    oc,
    fc,
    uc,
    dc,
    hc,
    gc,
    mc,
    vc,
    bc,
    kc,
    yc,
    Ac,
    Pc,
    Sc,
    Fc,
    Tc,
    Bc,
    Hc,
    xc,
    Cc,
    Gc,
    Lc,
    Rc,
    Mc,
    Uc,
    jc,
    Ic,
    Dc,
    Oc,
    Wc,
    wc,
    Nc,
    zc,
    Vc,
    Xc,
    qc,
    Qc,
    Ec,
    $c,
    Jc,
    Yc,
    Kc,
    Zc,
    el,
    tl,
    _l,
    rl,
    nl,
    il,
    al,
    cl,
    ll,
    sl,
    pl,
    ol,
    fl,
    ul,
    dl,
    hl,
    gl,
    ml,
    vl,
    bl,
    kl,
    yl,
    Al,
    Pl,
    Sl,
    Fl,
    Tl,
    Bl,
    Hl,
    xl,
    Cl,
    Gl,
    Ll,
    Rl,
    Ml,
    Ul,
    jl,
    Il,
    Dl,
    Ol,
    Wl,
    wl,
    Nl,
    zl,
    Vl,
    Xl,
    ql,
    Ql,
    El,
    $l,
    Jl,
    Yl,
    Kl,
    Zl,
    es,
    ts,
    _s,
    rs,
    ns,
    is,
    as,
    cs,
    ls,
    ss,
    ps,
    os,
    fs,
    us,
    ds,
    hs,
    gs,
    ms,
    vs,
    bs,
    ks,
    ys,
    As,
    Ps,
    Ss,
    Fs,
    Ts,
    Bs,
    Hs,
    xs,
    Cs,
    Gs,
    Ls,
    Rs,
    Ms,
    Us,
    js,
    Is,
    Ds,
    Os,
    Ws,
    ws,
    Ns,
    zs,
    Vs,
    Xs,
    qs,
    Qs,
    Es,
    $s,
    Js,
    Ys,
    Ks,
    Zs,
    ep,
    tp,
    _p,
    rp,
    np,
    ip,
    ap,
    cp,
    lp,
    sp,
    pp,
    op,
    fp,
    up,
    dp,
    hp,
    gp,
    mp,
    vp,
    bp,
    kp,
    yp,
    Ap,
    Pp,
    Sp,
    Fp,
    Tp,
    Bp,
    Hp,
    xp,
    Cp,
    Gp,
    Lp,
    Rp,
    Mp,
    Up,
    jp,
    Ip,
    Dp,
    Op,
    Wp,
    wp,
    Np,
    zp,
    Vp,
    Xp,
    qp,
    Qp,
    Ep,
    $p,
    Jp,
    Yp,
    Kp,
    Zp,
    eo,
    to,
    _o,
    ro,
    no,
    io,
    ao,
    co,
    lo,
    so,
    po,
    oo,
    fo,
    uo,
    ho,
    go,
    mo,
    vo,
    bo,
    ko,
    yo,
    Ao,
    Po,
    So,
    Fo,
    To,
    Bo,
    Ho,
    xo,
    Co,
    Go,
    Lo,
    Ro,
    Mo,
    Uo,
    jo,
    Io,
    Do,
    Oo,
    Wo,
    wo,
    No,
    zo,
    Vo,
    Xo,
    qo,
    Qo,
    Eo,
    $o,
    Jo,
    Yo,
    Ko,
    Zo,
    ef,
    tf,
    _f,
    rf,
    nf,
    af,
    cf,
    lf,
    sf,
    pf,
    of,
    ff,
    uf,
    df,
    hf,
    gf,
    mf,
    vf,
    bf,
    kf,
    yf,
    Af,
    Pf,
    Sf,
    Ff,
    Tf,
    Bf,
    Hf,
    xf,
    Cf,
    Gf,
    Lf,
    Rf,
    Mf,
    Uf,
    jf,
    If,
    Df,
    Of,
    Wf,
    wf,
    Nf,
    zf,
    Vf,
    Xf,
    qf,
    Qf,
    Ef,
    $f,
    Jf,
    Yf,
    Kf,
    Zf,
    eu,
    tu,
    _u,
    ru,
    nu,
    iu,
    au,
    cu,
    lu,
    su,
    pu,
    ou,
    fu,
    uu,
    du,
    hu,
    gu,
    mu,
    vu,
    bu,
    ku,
    yu,
    Au,
    Pu,
    Su,
    Fu,
    Tu,
    Bu,
    Hu,
    xu,
    Cu,
    Gu,
    Lu,
    Ru,
    Mu,
    Uu,
    ju,
    Iu,
    Du,
    Ou,
    Wu,
    wu,
    Nu,
    zu,
    Vu,
    Xu,
    qu,
    Qu,
    Eu,
    $u,
    Ju,
    Yu,
    Ku,
    Zu,
    ed,
    td,
    _d,
    rd,
    nd,
    id,
    ad,
    cd,
    ld,
    sd,
    pd,
    od,
    fd,
    ud,
    dd,
    hd,
    gd,
    A_,
    I,
    P_,
    S_,
    F_,
    md,
    vd,
    Ce,
    he;
  function bd(e) {
    (($a = t._pencil_blender_make_mode = e.Uc),
      (Ja = t._free = e.Wc),
      (y_ = t._malloc = e.Xc),
      (Ya = t._pencil_blender_dispose = e.Yc),
      (Ka = t._pencil_paint_set_blender = e.Zc),
      (Za = t._pencil_runtime_effect_make_blender = e._c),
      (ec = t._pencil_canvas_clear = e.$c),
      (tc = t._pencil_canvas_draw_rect = e.ad),
      (_c = t._pencil_canvas_draw_rect_array = e.bd),
      (rc = t._pencil_canvas_draw_circle = e.cd),
      (nc = t._pencil_canvas_draw_oval = e.dd),
      (ic = t._pencil_canvas_draw_path = e.ed),
      (ac = t._pencil_canvas_draw_rrect = e.fd),
      (cc = t._pencil_canvas_draw_line = e.gd),
      (lc = t._pencil_canvas_draw_paint = e.hd),
      (sc = t._pencil_canvas_draw_color4f = e.id),
      (pc = t._pencil_canvas_draw_color_int = e.jd),
      (oc = t._pencil_canvas_save = e.kd),
      (fc = t._pencil_canvas_save_layer = e.ld),
      (uc = t._pencil_canvas_save_layer_paint_only = e.md),
      (dc = t._pencil_canvas_restore = e.nd),
      (hc = t._pencil_canvas_get_save_count = e.od),
      (gc = t._pencil_canvas_restore_to_count = e.pd),
      (mc = t._pencil_canvas_translate = e.qd),
      (vc = t._pencil_canvas_scale = e.rd),
      (bc = t._pencil_canvas_rotate = e.sd),
      (kc = t._pencil_canvas_skew = e.td),
      (yc = t._pencil_canvas_concat_3x3 = e.ud),
      (Ac = t._pencil_canvas_concat_4x4 = e.vd),
      (Pc = t._pencil_canvas_reset_matrix = e.wd),
      (Sc = t._pencil_canvas_clip_rect = e.xd),
      (Fc = t._pencil_canvas_clip_rrect = e.yd),
      (Tc = t._pencil_canvas_clip_path = e.zd),
      (Bc = t._pencil_canvas_read_pixels = e.Ad),
      (Hc = t._pencil_canvas_save_layer_rec = e.Bd),
      (xc = t._pencil_canvas_draw_arc = e.Cd),
      (Cc = t._pencil_canvas_draw_drrect = e.Dd),
      (Gc = t._pencil_canvas_draw_points = e.Ed),
      (Lc = t._pencil_canvas_get_total_matrix = e.Fd),
      (Rc = t._pencil_canvas_get_local_to_device = e.Gd),
      (Mc = t._pencil_canvas_get_surface = e.Hd),
      (Uc = t._pencil_canvas_write_pixels = e.Id),
      (jc = t._pencil_canvas_get_device_clip_bounds = e.Jd),
      (Ic = t._pencil_canvas_quick_reject = e.Kd),
      (Dc = t._pencil_canvas_draw_simple_text = e.Ld),
      (Oc = t._pencil_canvas_draw_glyphs = e.Md),
      (Wc = t._pencil_canvas_draw_text_blob = e.Nd),
      (wc = t._pencil_canvas_draw_patch = e.Od),
      (Nc = t._pencil_canvas_draw_atlas = e.Pd),
      (zc = t._pencil_canvas_draw_shadow = e.Qd),
      (Vc = t._pencil_canvas_draw_paragraph = e.Rd),
      (Xc = t._pencil_color_filter_make_matrix = e.Sd),
      (qc = t._pencil_color_filter_make_blend = e.Td),
      (Qc = t._pencil_color_filter_make_compose = e.Ud),
      (Ec = t._pencil_color_filter_make_lerp = e.Vd),
      ($c = t._pencil_color_filter_make_linear_to_srgb = e.Wd),
      (Jc = t._pencil_color_filter_make_srgb_to_linear = e.Xd),
      (Yc = t._pencil_color_filter_make_luma = e.Yd),
      (Kc = t._pencil_color_filter_dispose = e.Zd),
      (Zc = t._pencil_font_make = e._d),
      (el = t._pencil_font_make_default = e.$d),
      (tl = t._pencil_font_copy = e.ae),
      (_l = t._pencil_font_dispose = e.be),
      (rl = t._pencil_font_set_typeface = e.ce),
      (nl = t._pencil_font_set_size = e.de),
      (il = t._pencil_font_set_scale_x = e.ee),
      (al = t._pencil_font_set_skew_x = e.fe),
      (cl = t._pencil_font_set_edging = e.ge),
      (ll = t._pencil_font_set_hinting = e.he),
      (sl = t._pencil_font_set_subpixel = e.ie),
      (pl = t._pencil_font_set_embedded_bitmaps = e.je),
      (ol = t._pencil_font_set_force_auto_hinting = e.ke),
      (fl = t._pencil_font_set_linear_metrics = e.le),
      (ul = t._pencil_font_get_size = e.me),
      (dl = t._pencil_font_get_scale_x = e.ne),
      (hl = t._pencil_font_get_skew_x = e.oe),
      (gl = t._pencil_font_get_edging = e.pe),
      (ml = t._pencil_font_get_hinting = e.qe),
      (vl = t._pencil_font_count_text = e.re),
      (bl = t._pencil_font_get_glyphs = e.se),
      (kl = t._pencil_font_measure_text = e.te),
      (yl = t._pencil_font_get_widths = e.ue),
      (Al = t._pencil_contour_measure_iter_make = e.ve),
      (Pl = t._pencil_contour_measure_iter_next = e.we),
      (Sl = t._pencil_contour_measure_iter_dispose = e.xe),
      (Fl = t._pencil_contour_measure_length = e.ye),
      (Tl = t._pencil_contour_measure_is_closed = e.ze),
      (Bl = t._pencil_contour_measure_get_pos_tan = e.Ae),
      (Hl = t._pencil_contour_measure_get_segment = e.Be),
      (xl = t._pencil_contour_measure_dispose = e.Ce),
      (Cl = t._pencil_image_filter_make_blur = e.De),
      (Gl = t._pencil_image_filter_make_drop_shadow = e.Ee),
      (Ll = t._pencil_image_filter_make_drop_shadow_only = e.Fe),
      (Rl = t._pencil_image_filter_make_color_filter = e.Ge),
      (Ml = t._pencil_image_filter_make_compose = e.He),
      (Ul = t._pencil_image_filter_make_offset = e.Ie),
      (jl = t._pencil_image_filter_make_matrix = e.Je),
      (Il = t._pencil_image_filter_make_blend = e.Ke),
      (Dl = t._pencil_image_filter_make_erode = e.Le),
      (Ol = t._pencil_image_filter_make_dilate = e.Me),
      (Wl = t._pencil_image_filter_make_shader = e.Ne),
      (wl = t._pencil_image_filter_make_image = e.Oe),
      (Nl = t._pencil_image_filter_make_displacement_map = e.Pe),
      (zl = t._pencil_image_filter_dispose = e.Qe),
      (Vl = t._pencil_image_filter_get_output_bounds = e.Re),
      (Xl = t._pencil_font_collection_make = e.Se),
      (ql = t._pencil_font_collection_set_default_font_manager = e.Te),
      (Ql = t._pencil_font_collection_set_dynamic_font_manager = e.Ue),
      (El = t._pencil_font_collection_enable_font_fallback = e.Ve),
      ($l = t._pencil_font_collection_clear_caches = e.We),
      (Jl = t._pencil_font_collection_dispose = e.Xe),
      (Yl = t._pencil_font_mgr_make_empty = e.Ye),
      (Kl = t._pencil_font_mgr_dispose = e.Ze),
      (Zl = t._pencil_unicode_make_icu = e._e),
      (es = t._pencil_unicode_dispose = e.$e),
      (ts = t._pencil_image_width = e.af),
      (_s = t._pencil_image_height = e.bf),
      (rs = t._pencil_image_get_image_info = e.cf),
      (ns = t._pencil_image_get_unique_id = e.df),
      (is = t._pencil_image_make_shader = e.ef),
      (as = t._pencil_image_make_shader_cubic = e.ff),
      (cs = t._pencil_image_encode_to_bytes = e.gf),
      (ls = t._pencil_image_read_pixels = e.hf),
      (ss = t._pencil_image_dispose = e.jf),
      (ps = t._pencil_canvas_draw_image = e.kf),
      (os = t._pencil_canvas_draw_image_rect = e.lf),
      (fs = t._pencil_canvas_draw_image_cubic = e.mf),
      (us = t._pencil_canvas_draw_image_rect_cubic = e.nf),
      (ds = t._pencil_image_make_copy_with_default_mipmaps = e.of),
      (hs = t._pencil_canvas_draw_image_nine = e.pf),
      (gs = t._pencil_images_deferred_from_encoded_data = e.qf),
      (ms = t._pencil_images_deferred_from_picture = e.rf),
      (vs = t._pencil_image_reinterpret_color_space = e.sf),
      (bs = t._pencil_mask_filter_make_blur = e.tf),
      (ks = t._pencil_mask_filter_dispose = e.uf),
      (ys = t._pencil_paint_set_mask_filter = e.vf),
      (As = t._pencil_paint_make = e.wf),
      (Ps = t._pencil_paint_set_color4f = e.xf),
      (Ss = t._pencil_paint_set_anti_alias = e.yf),
      (Fs = t._pencil_paint_set_style = e.zf),
      (Ts = t._pencil_paint_set_stroke_width = e.Af),
      (Bs = t._pencil_paint_set_shader = e.Bf),
      (Hs = t._pencil_paint_set_image_filter = e.Cf),
      (xs = t._pencil_paint_set_color_filter = e.Df),
      (Cs = t._pencil_paint_set_path_effect = e.Ef),
      (Gs = t._pencil_paint_set_color_int = e.Ff),
      (Ls = t._pencil_paint_set_blend_mode = e.Gf),
      (Rs = t._pencil_paint_set_stroke_cap = e.Hf),
      (Ms = t._pencil_paint_set_stroke_join = e.If),
      (Us = t._pencil_paint_set_stroke_miter = e.Jf),
      (js = t._pencil_paint_set_dither = e.Kf),
      (Is = t._pencil_paint_set_alphaf = e.Lf),
      (Ds = t._pencil_paint_get_color4f = e.Mf),
      (Os = t._pencil_paint_get_alphaf = e.Nf),
      (Ws = t._pencil_paint_get_style = e.Of),
      (ws = t._pencil_paint_get_blend_mode = e.Pf),
      (Ns = t._pencil_paint_get_stroke_width = e.Qf),
      (zs = t._pencil_paint_get_stroke_cap = e.Rf),
      (Vs = t._pencil_paint_get_stroke_join = e.Sf),
      (Xs = t._pencil_paint_get_stroke_miter = e.Tf),
      (qs = t._pencil_paint_get_anti_alias = e.Uf),
      (Qs = t._pencil_paint_copy = e.Vf),
      (Es = t._pencil_paint_dispose = e.Wf),
      ($s = t._pencil_paragraph_dispose = e.Xf),
      (Js = t._pencil_paragraph_layout = e.Yf),
      (Ys = t._pencil_paragraph_paint = e.Zf),
      (Ks = t._pencil_paragraph_get_max_width = e._f),
      (Zs = t._pencil_paragraph_get_height = e.$f),
      (ep = t._pencil_paragraph_get_min_intrinsic_width = e.ag),
      (tp = t._pencil_paragraph_get_max_intrinsic_width = e.bg),
      (_p = t._pencil_paragraph_get_alphabetic_baseline = e.cg),
      (rp = t._pencil_paragraph_get_ideographic_baseline = e.dg),
      (np = t._pencil_paragraph_did_exceed_max_lines = e.eg),
      (ip = t._pencil_paragraph_get_glyph_position_at_coord = e.fg),
      (ap = t._pencil_paragraph_get_line_count = e.gg),
      (cp = t._pencil_paragraph_get_line_number_at = e.hg),
      (lp = t._pencil_paragraph_get_rects_for_placeholders = e.ig),
      (sp = t._pencil_paragraph_get_glyph_info_at = e.jg),
      (pp = t._pencil_paragraph_get_closest_glyph_info_at_coord = e.kg),
      (op = t._pencil_paragraph_get_line_metric_at = e.lg),
      (fp = t._pencil_paragraph_get_longest_line = e.mg),
      (up = t._pencil_paragraph_get_rects_for_range = e.ng),
      (dp = t._pencil_paragraph_get_word_boundary = e.og),
      (hp = t._pencil_paragraph_get_path = e.pg),
      (gp = t._pencil_paragraph_get_unresolved_codepoints = e.qg),
      (mp = t._pencil_paragraph_builder_make = e.rg),
      (vp = t._pencil_paragraph_builder_push_style = e.sg),
      (bp = t._pencil_paragraph_builder_pop = e.tg),
      (kp = t._pencil_paragraph_builder_add_text = e.ug),
      (yp = t._pencil_paragraph_builder_build = e.vg),
      (Ap = t._pencil_paragraph_builder_add_placeholder = e.wg),
      (Pp = t._pencil_paragraph_builder_reset = e.xg),
      (Sp = t._pencil_paragraph_builder_dispose = e.yg),
      (Fp = t._pencil_paragraph_builder_get_text = e.zg),
      (Tp = t._pencil_paragraph_builder_push_paint_style = e.Ag),
      (Bp = t._pencil_paragraph_style_make = e.Bg),
      (Hp = t._pencil_paragraph_style_dispose = e.Cg),
      (xp = t._pencil_paragraph_style_set_text_style = e.Dg),
      (Cp = t._pencil_paragraph_style_set_text_align = e.Eg),
      (Gp = t._pencil_paragraph_style_set_text_direction = e.Fg),
      (Lp = t._pencil_paragraph_style_set_max_lines = e.Gg),
      (Rp = t._pencil_paragraph_style_set_ellipsis = e.Hg),
      (Mp = t._pencil_paragraph_style_set_height = e.Ig),
      (Up = t._pencil_paragraph_style_set_text_height_behavior = e.Jg),
      (jp = t._pencil_paragraph_style_turn_hinting_off = e.Kg),
      (Ip = t._pencil_paragraph_style_set_replace_tab_characters = e.Lg),
      (Dp = t._pencil_paragraph_style_set_apply_rounding_hack = e.Mg),
      (Op = t._pencil_paragraph_style_set_strut_style = e.Ng),
      (Wp = t._pencil_path_builder_make = e.Og),
      (wp = t._pencil_path_builder_move_to = e.Pg),
      (Np = t._pencil_path_builder_line_to = e.Qg),
      (zp = t._pencil_path_builder_quad_to = e.Rg),
      (Vp = t._pencil_path_builder_cubic_to = e.Sg),
      (Xp = t._pencil_path_builder_close = e.Tg),
      (qp = t._pencil_path_builder_add_rect = e.Ug),
      (Qp = t._pencil_path_builder_add_oval = e.Vg),
      (Ep = t._pencil_path_builder_add_rrect = e.Wg),
      ($p = t._pencil_path_builder_detach = e.Xg),
      (Jp = t._pencil_path_builder_count_points = e.Yg),
      (Yp = t._pencil_path_builder_is_empty = e.Zg),
      (Kp = t._pencil_path_builder_compute_bounds = e._g),
      (Zp = t._pencil_path_builder_r_arc_to = e.$g),
      (eo = t._pencil_path_builder_dispose = e.ah),
      (to = t._pencil_path_builder_add_arc = e.bh),
      (_o = t._pencil_path_builder_arc_to_oval = e.ch),
      (ro = t._pencil_path_builder_conic_to = e.dh),
      (no = t._pencil_path_builder_offset = e.eh),
      (io = t._pencil_path_builder_set_fill_type = e.fh),
      (ao = t._pencil_path_builder_add_path = e.gh),
      (co = t._pencil_path_builder_reset = e.hh),
      (lo = t._pencil_path_dispose = e.ih),
      (so = t._pencil_path_make_stroked = e.jh),
      (po = t._pencil_path_set_fill_type = e.kh),
      (oo = t._pencil_path_get_fill_type = e.lh),
      (fo = t._pencil_path_contains = e.mh),
      (uo = t._pencil_path_compute_tight_bounds = e.nh),
      (ho = t._pencil_path_get_bounds = e.oh),
      (go = t._pencil_path_is_rect = e.ph),
      (mo = t._pencil_path_is_oval = e.qh),
      (vo = t._pencil_path_is_rrect = e.rh),
      (bo = t._pencil_path_make_from_svg = e.sh),
      (ko = t._pencil_path_make_from_op = e.th),
      (yo = t._pencil_path_copy = e.uh),
      (Ao = t._pencil_path_make_empty = e.vh),
      (Po = t._pencil_path_make_rect = e.wh),
      (So = t._pencil_path_make_oval = e.xh),
      (Fo = t._pencil_path_make_circle = e.yh),
      (To = t._pencil_path_make_rrect = e.zh),
      (Bo = t._pencil_path_make_line = e.Ah),
      (Ho = t._pencil_path_make_polygon = e.Bh),
      (xo = t._pencil_path_make_transformed = e.Ch),
      (Co = t._pencil_path_to_svg = e.Dh),
      (Go = t._pencil_path_get_segments = e.Eh),
      (Lo = t._pencil_path_is_empty = e.Fh),
      (Ro = t._pencil_path_count_points = e.Gh),
      (Mo = t._pencil_path_get_point = e.Hh),
      (Uo = t._pencil_path_get_generation_id = e.Ih),
      (jo = t._pencil_path_simplify = e.Jh),
      (Io = t._pencil_path_equals = e.Kh),
      (Do = t._pencil_path_trim = e.Lh),
      (Oo = t._pencil_path_make_as_winding = e.Mh),
      (Wo = t._pencil_path_make_dashed = e.Nh),
      (wo = t._pencil_path_set_is_volatile = e.Oh),
      (No = t._pencil_path_is_volatile = e.Ph),
      (zo = t._pencil_path_write_to_memory = e.Qh),
      (Vo = t._pencil_path_builder_r_move_to = e.Rh),
      (Xo = t._pencil_path_builder_r_line_to = e.Sh),
      (qo = t._pencil_path_builder_r_quad_to = e.Th),
      (Qo = t._pencil_path_builder_r_cubic_to = e.Uh),
      (Eo = t._pencil_path_builder_r_conic_to = e.Vh),
      ($o = t._pencil_path_builder_add_circle = e.Wh),
      (Jo = t._pencil_path_builder_add_polygon = e.Xh),
      (Yo = t._pencil_path_builder_arc_to_rotated = e.Yh),
      (Ko = t._pencil_path_builder_arc_to_tangent = e.Zh),
      (Zo = t._pencil_path_builder_snapshot = e._h),
      (ef = t._pencil_path_effect_make_dash = e.$h),
      (tf = t._pencil_path_effect_make_corner = e.ai),
      (_f = t._pencil_path_effect_make_discrete = e.bi),
      (rf = t._pencil_path_effect_make_compose = e.ci),
      (nf = t._pencil_path_effect_make_sum = e.di),
      (af = t._pencil_path_effect_make_path1d = e.ei),
      (cf = t._pencil_path_effect_make_line2d = e.fi),
      (lf = t._pencil_path_effect_make_path2d = e.gi),
      (sf = t._pencil_path_effect_dispose = e.hi),
      (pf = t._pencil_pdf_make_document = e.ii),
      (of = t._pencil_pdf_begin_page = e.ji),
      (ff = t._pencil_pdf_end_page = e.ki),
      (uf = t._pencil_pdf_close = e.li),
      (df = t._pencil_pdf_dispose = e.mi),
      (hf = t._pencil_picture_recorder_make = e.ni),
      (gf = t._pencil_picture_recorder_begin_recording = e.oi),
      (mf = t._pencil_picture_recorder_finish = e.pi),
      (vf = t._pencil_picture_recorder_dispose = e.qi),
      (bf = t._pencil_picture_dispose = e.ri),
      (kf = t._pencil_picture_cull_rect = e.si),
      (yf = t._pencil_picture_unique_id = e.ti),
      (Af = t._pencil_picture_approximate_op_count = e.ui),
      (Pf = t._pencil_picture_make_shader = e.vi),
      (Sf = t._pencil_picture_serialize = e.wi),
      (Ff = t._pencil_canvas_draw_picture = e.xi),
      (Tf = t._pencil_runtime_effect_make_for_shader = e.yi),
      (Bf = t._pencil_runtime_effect_make_for_color_filter = e.zi),
      (Hf = t._pencil_runtime_effect_make_for_blender = e.Ai),
      (xf = t._pencil_runtime_effect_uniform_count = e.Bi),
      (Cf = t._pencil_runtime_effect_uniform_size = e.Ci),
      (Gf = t._pencil_runtime_effect_uniform_at = e.Di),
      (Lf = t._pencil_runtime_effect_make_shader = e.Ei),
      (Rf = t._pencil_runtime_effect_make_color_filter = e.Fi),
      (Mf = t._pencil_runtime_effect_dispose = e.Gi),
      (Uf = t._pencil_shader_make_linear_gradient = e.Hi),
      (jf = t._pencil_shader_make_radial_gradient = e.Ii),
      (If = t._pencil_shader_make_sweep_gradient = e.Ji),
      (Df = t._pencil_shader_make_color = e.Ki),
      (Of = t._pencil_shader_make_two_point_conical_gradient = e.Li),
      (Wf = t._pencil_shader_make_fractal_noise = e.Mi),
      (wf = t._pencil_shader_make_turbulence = e.Ni),
      (Nf = t._pencil_shader_make_blend = e.Oi),
      (zf = t._pencil_shader_make_with_local_matrix = e.Pi),
      (Vf = t._pencil_shader_dispose = e.Qi),
      (Xf = t._pencil_make_webgl_gr_context = e.Ri),
      (qf = t._pencil_gr_context_set_resource_cache_limit = e.Si),
      (Qf = t._pencil_gr_context_get_resource_cache_limit = e.Ti),
      (Ef = t._pencil_gr_context_get_resource_cache_usage = e.Ui),
      ($f = t._pencil_gr_context_get_resource_cache_purgeable_bytes = e.Vi),
      (Jf = t._pencil_gr_context_free_gpu_resources = e.Wi),
      (Yf = t._pencil_gr_context_purge_unlocked_resources = e.Xi),
      (Kf = t._pencil_gr_context_perform_deferred_cleanup = e.Yi),
      (Zf = t._pencil_gr_context_flush = e.Zi),
      (eu = t._pencil_gr_context_submit = e._i),
      (tu = t._pencil_gr_context_flush_and_submit = e.$i),
      (_u = t._pencil_gr_context_abandon = e.aj),
      (ru = t._pencil_gr_context_is_abandoned = e.bj),
      (nu = t._pencil_gr_context_max_texture_size = e.cj),
      (iu = t._pencil_gr_context_max_render_target_size = e.dj),
      (au = t._pencil_gr_context_release_resources_and_abandon = e.ej),
      (cu = t._pencil_gr_context_dispose = e.fj),
      (lu = t._pencil_make_onscreen_gl_surface = e.gj),
      (su = t._pencil_surface_get_canvas = e.hj),
      (pu = t._pencil_surface_width = e.ij),
      (ou = t._pencil_surface_height = e.jj),
      (fu = t._pencil_surface_sample_cnt = e.kj),
      (uu = t._pencil_surface_make_image_from_texture = e.lj),
      (du = t._pencil_gr_context_adopt_texture = e.mj),
      (hu = t._pencil_gr_context_reset_context = e.nj),
      (gu = t._pencil_surface_image_info = e.oj),
      (mu = t._pencil_surface_flush = e.pj),
      (vu = t._pencil_surface_dispose = e.qj),
      (bu = t._pencil_surface_make_raster = e.rj),
      (ku = t._pencil_surface_make_render_target = e.sj),
      (yu = t._pencil_surface_make_compatible_surface = e.tj),
      (Au = t._pencil_surface_draw_to_canvas = e.uj),
      (Pu = t._pencil_surface_make_image_snapshot = e.vj),
      (Su = t._pencil_text_blob_make_from_text = e.wj),
      (Fu = t._pencil_text_blob_make_from_glyphs = e.xj),
      (Tu = t._pencil_text_blob_make_from_rsxform = e.yj),
      (Bu = t._pencil_text_blob_dispose = e.zj),
      (Hu = t._pencil_text_style_make = e.Aj),
      (xu = t._pencil_text_style_copy = e.Bj),
      (Cu = t._pencil_text_style_dispose = e.Cj),
      (Gu = t._pencil_text_style_set_color4f = e.Dj),
      (Lu = t._pencil_text_style_set_foreground_color4f = e.Ej),
      (Ru = t._pencil_text_style_set_background_color4f = e.Fj),
      (Mu = t._pencil_text_style_set_font_size = e.Gj),
      (Uu = t._pencil_text_style_set_letter_spacing = e.Hj),
      (ju = t._pencil_text_style_set_word_spacing = e.Ij),
      (Iu = t._pencil_text_style_set_height = e.Jj),
      (Du = t._pencil_text_style_set_font_style = e.Kj),
      (Ou = t._pencil_text_style_set_font_family = e.Lj),
      (Wu = t._pencil_text_style_set_font_families = e.Mj),
      (wu = t._pencil_text_style_set_half_leading = e.Nj),
      (Nu = t._pencil_text_style_set_decoration = e.Oj),
      (zu = t._pencil_text_style_set_decoration_style = e.Pj),
      (Vu = t._pencil_text_style_set_decoration_thickness = e.Qj),
      (Xu = t._pencil_text_style_set_decoration_color = e.Rj),
      (qu = t._pencil_text_style_set_text_baseline = e.Sj),
      (Qu = t._pencil_text_style_set_locale = e.Tj),
      (Eu = t._pencil_text_style_add_shadow = e.Uj),
      ($u = t._pencil_text_style_reset_shadows = e.Vj),
      (Ju = t._pencil_text_style_add_font_feature = e.Wj),
      (Yu = t._pencil_text_style_reset_font_features = e.Xj),
      (Ku = t._pencil_text_style_set_font_variations = e.Yj),
      (Zu = t._pencil_typeface_make_from_data = e.Zj),
      (ed = t._pencil_typeface_dispose = e._j),
      (td = t._pencil_typeface_get_family_name = e.$j),
      (_d = t._pencil_typeface_get_font_style = e.ak),
      (rd = t._pencil_typeface_get_variation_design_parameters_count = e.bk),
      (nd = t._pencil_typeface_get_variation_design_parameters = e.ck),
      (id = t._pencil_font_mgr_make_from_data = e.dk),
      (ad = t._pencil_font_mgr_count_families = e.ek),
      (cd = t._pencil_font_mgr_get_family_name = e.fk),
      (ld = t._pencil_font_mgr_match_family_style = e.gk),
      (sd = t._pencil_typeface_provider_make = e.hk),
      (pd = t._pencil_typeface_provider_register_font = e.ik),
      (od = t._pencil_typeface_provider_dispose = e.jk),
      (fd = t._pencil_vertices_make = e.kk),
      (ud = t._pencil_vertices_dispose = e.lk),
      (dd = t._pencil_vertices_bounds = e.mk),
      (hd = t._pencil_vertices_unique_id = e.nk),
      (gd = t._pencil_canvas_draw_vertices = e.ok),
      (A_ = e.pk),
      (I = e.qk),
      (P_ = e.rk),
      (S_ = e.sk),
      (F_ = e.tk),
      (md = Ce = t.wasmMemory = e.Sc),
      (vd = he = e.Vc));
  }
  var kd = {
    m: Q_,
    gb: E_,
    jb: $_,
    db: J_,
    cb: Y_,
    n: K_,
    eb: Z_,
    lb: er,
    Va: _r,
    Sa: rr,
    _a: nr,
    Ya: ir,
    Za: ar,
    Qa: pr,
    mb: fr,
    Ra: hr,
    kb: Kt,
    D: Ar,
    E: Pr,
    Eb: Sr,
    yb: Fr,
    F: Tr,
    G: Br,
    bc: e_,
    cc: Hr,
    Kb: xr,
    H: Cr,
    zc: t_,
    Cc: Lr,
    I: Rr,
    J: Mr,
    K: Ur,
    Wb: jr,
    L: Ir,
    M: Dr,
    dc: Or,
    N: __,
    O: r_,
    P: n_,
    Tb: Wr,
    Q: wr,
    R: Nr,
    S: zr,
    T: Vr,
    Vb: Xr,
    U: qr,
    V: Qr,
    W: Er,
    X: $r,
    Y: Jr,
    ec: Yr,
    Z: Kr,
    Fb: Zr,
    zb: en,
    fc: tn,
    Lb: _n,
    _: rn,
    Ub: nn,
    $: an,
    Ac: i_,
    Dc: ln,
    aa: sn,
    ba: pn,
    ca: on,
    da: fn,
    xc: un,
    tc: dn,
    rc: hn,
    ea: a_,
    yc: gn,
    uc: mn,
    kc: bn,
    fa: kn,
    ga: yn,
    Gb: An,
    Ab: Pn,
    Qb: Sn,
    ha: Fn,
    ia: Tn,
    gc: Bn,
    hc: Hn,
    ja: xn,
    ka: Cn,
    ic: Gn,
    Hb: Ln,
    Bb: Rn,
    jc: Mn,
    Mb: Un,
    la: jn,
    vc: c_,
    Ec: Dn,
    Yb: On,
    ma: Wn,
    na: wn,
    oa: Nn,
    Zb: zn,
    pa: p_,
    qa: Vn,
    ra: Xn,
    vb: o_,
    wb: Qn,
    Ib: En,
    Cb: Yn,
    Jb: Kn,
    Db: Zn,
    _b: ei,
    sa: ti,
    sb: _i,
    ta: ri,
    ua: u_,
    Bc: d_,
    va: ai,
    tb: ci,
    ub: li,
    Rb: si,
    wa: pi,
    xa: oi,
    ya: fi,
    pc: ui,
    qc: di,
    za: hi,
    xb: gi,
    sc: mi,
    Aa: yi,
    $b: Ai,
    Xb: Pi,
    Nb: Si,
    Ob: Fi,
    Pb: Ti,
    Ba: Bi,
    Ca: Hi,
    Da: xi,
    Ea: Ci,
    Fa: Gi,
    Ga: Li,
    Ha: Ri,
    Ia: Mi,
    Ja: Ui,
    Ka: ji,
    La: Ii,
    Ma: Di,
    Na: Oi,
    mc: Wi,
    Oa: wi,
    Pa: Ni,
    Wa: zi,
    z: Vi,
    A: Xi,
    B: qi,
    C: Qi,
    y: Ei,
    x: $i,
    w: Ji,
    v: Yi,
    u: Ki,
    t: Zi,
    s: ea,
    r: ta,
    Fc: _a,
    Gc: ra,
    Hc: na,
    Ic: ia,
    Jc: aa,
    Kc: ca,
    Lc: la,
    Mc: sa,
    Nc: pa,
    Oc: oa,
    nc: fa,
    oc: ua,
    Pc: da,
    Qc: ha,
    Sb: ga,
    Ta: ka,
    ab: Aa,
    bb: Pa,
    lc: Jt,
    j: Sa,
    Xa: Fa,
    ib: Ta,
    $a: Ba,
    hb: Ga,
    rb: La,
    ob: Ra,
    qb: Ma,
    pb: Ua,
    fb: ja,
    o: Ia,
    nb: Da,
    a: xd,
    f: Ad,
    b: Pd,
    h: Bd,
    i: Td,
    q: Ud,
    l: Cd,
    k: Ld,
    c: Sd,
    d: Fd,
    g: Hd,
    e: yd,
    ac: Md,
    wc: Rd,
    Rc: Gd,
    p: Ea,
    Ua: $t,
  };
  function yd(e, n, i, c, s) {
    var f = U();
    try {
      j(e)(n, i, c, s);
    } catch (g) {
      if ((M(f), !(g instanceof L))) throw g;
      I(1, 0);
    }
  }
  function Ad(e, n, i) {
    var c = U();
    try {
      return j(e)(n, i);
    } catch (s) {
      if ((M(c), !(s instanceof L))) throw s;
      I(1, 0);
    }
  }
  function Pd(e, n, i, c) {
    var s = U();
    try {
      return j(e)(n, i, c);
    } catch (f) {
      if ((M(s), !(f instanceof L))) throw f;
      I(1, 0);
    }
  }
  function Sd(e, n) {
    var i = U();
    try {
      j(e)(n);
    } catch (c) {
      if ((M(i), !(c instanceof L))) throw c;
      I(1, 0);
    }
  }
  function Fd(e, n, i) {
    var c = U();
    try {
      j(e)(n, i);
    } catch (s) {
      if ((M(c), !(s instanceof L))) throw s;
      I(1, 0);
    }
  }
  function Td(e, n, i, c, s, f, g) {
    var v = U();
    try {
      return j(e)(n, i, c, s, f, g);
    } catch (S) {
      if ((M(v), !(S instanceof L))) throw S;
      I(1, 0);
    }
  }
  function Bd(e, n, i, c, s) {
    var f = U();
    try {
      return j(e)(n, i, c, s);
    } catch (g) {
      if ((M(f), !(g instanceof L))) throw g;
      I(1, 0);
    }
  }
  function Hd(e, n, i, c) {
    var s = U();
    try {
      j(e)(n, i, c);
    } catch (f) {
      if ((M(s), !(f instanceof L))) throw f;
      I(1, 0);
    }
  }
  function xd(e, n) {
    var i = U();
    try {
      return j(e)(n);
    } catch (c) {
      if ((M(i), !(c instanceof L))) throw c;
      I(1, 0);
    }
  }
  function Cd(e, n, i, c, s, f, g, v, S, C) {
    var Z = U();
    try {
      return j(e)(n, i, c, s, f, g, v, S, C);
    } catch (w) {
      if ((M(Z), !(w instanceof L))) throw w;
      I(1, 0);
    }
  }
  function Gd(e, n, i, c, s, f, g, v, S, C) {
    var Z = U();
    try {
      j(e)(n, i, c, s, f, g, v, S, C);
    } catch (w) {
      if ((M(Z), !(w instanceof L))) throw w;
      I(1, 0);
    }
  }
  function Ld(e) {
    var n = U();
    try {
      j(e)();
    } catch (i) {
      if ((M(n), !(i instanceof L))) throw i;
      I(1, 0);
    }
  }
  function Rd(e, n, i, c, s, f, g) {
    var v = U();
    try {
      j(e)(n, i, c, s, f, g);
    } catch (S) {
      if ((M(v), !(S instanceof L))) throw S;
      I(1, 0);
    }
  }
  function Md(e, n, i, c, s, f) {
    var g = U();
    try {
      j(e)(n, i, c, s, f);
    } catch (v) {
      if ((M(g), !(v instanceof L))) throw v;
      I(1, 0);
    }
  }
  function Ud(e, n, i, c, s, f, g, v) {
    var S = U();
    try {
      return j(e)(n, i, c, s, f, g, v);
    } catch (C) {
      if ((M(S), !(C instanceof L))) throw C;
      I(1, 0);
    }
  }
  function jd(e) {
    e = Object.assign({}, e);
    var n = (c) => (s) => c(s) >>> 0,
      i = (c) => () => c() >>> 0;
    return ((e.Xc = n(e.Xc)), (e.sk = n(e.sk)), (e.tk = i(e.tk)), e);
  }
  function Id() {
    function e() {
      ((t.calledRun = !0), !le && (U_(), jt?.(t), t.onRuntimeInitialized?.(), void 0));
    }
    e();
  }
  var K;
  return (
    (K = await N_()),
    Id(),
    Dt
      ? (_ = t)
      : (_ = new Promise((e, n) => {
          ((jt = e), (It = n));
        })),
    _
  );
}
var x_ = wd;
var et = Object.freeze({ Fill: 0, Stroke: 1, StrokeAndFill: 2 }),
  Ge = Object.freeze({ Butt: 0, Round: 1, Square: 2 }),
  Le = Object.freeze({ Miter: 0, Round: 1, Bevel: 2 }),
  Fe = Object.freeze({ Clamp: 0, Repeat: 1, Mirror: 2, Decal: 3 }),
  Re = Object.freeze({ TopLeft: 0, BottomLeft: 1 }),
  Me = Object.freeze({
    RenderTarget: 1,
    TextureBinding: 2,
    View: 4,
    Blend: 8,
    MSAAEnable: 16,
    Vertex: 32,
    Stencil: 64,
    PixelStore: 128,
    Program: 256,
    FixedFunction: 512,
    Misc: 1024,
    All: 65535,
  }),
  Ue = Object.freeze({
    RGBA8: 32856,
    RGB8: 32849,
    RGBX8: 38586,
    BGRA8: 37793,
    RGB565: 36194,
    RGBA4: 32854,
    RGB10A2: 32857,
    SRGB8Alpha8: 35907,
    RGBA16: 32859,
    RGBA16F: 34842,
    R8: 33321,
    R16: 33322,
    R16F: 33325,
    RG8: 33323,
    RG16: 33324,
    RG16F: 33327,
    Alpha8: 32828,
    Luminance8: 32832,
    Luminance8Alpha8: 32837,
    Luminance16F: 34846,
  }),
  tt = Object.freeze({ Normal: 0, Solid: 1, Outer: 2, Inner: 3 }),
  _t = Object.freeze({ Red: 0, Green: 1, Blue: 2, Alpha: 3 }),
  rt = Object.freeze({ Translate: 0, Rotate: 1, Morph: 2 }),
  Q = Object.freeze({ UTF8: 0, UTF16: 1, UTF32: 2, GlyphID: 3 }),
  nt = Object.freeze({ Alias: 0, AntiAlias: 1, SubpixelAntiAlias: 2 }),
  it = Object.freeze({ None: 0, Slight: 1, Normal: 2, Full: 3 }),
  ge = Object.freeze({ Difference: 0, Intersect: 1 }),
  at = Object.freeze({ Triangles: 0, TrianglesStrip: 1, TriangleFan: 2 }),
  ct = Object.freeze({ Points: 0, Lines: 1, Polygon: 2 }),
  lt = Object.freeze({ Difference: 0, Intersect: 1, Union: 2, XOR: 3, ReverseDifference: 4 }),
  st = Object.freeze({ Winding: 0, EvenOdd: 1 }),
  je = Object.freeze({ Append: 0, Extend: 1 }),
  se = Object.freeze({ CW: 0, CCW: 1 }),
  O = Object.freeze({ SRGB: 0, SRGBLinear: 1, DisplayP3: 2, AdobeRGB: 3, None: 4 }),
  pe = Object.freeze({
    Clear: 0,
    Src: 1,
    Dst: 2,
    SrcOver: 3,
    DstOver: 4,
    SrcIn: 5,
    DstIn: 6,
    SrcOut: 7,
    DstOut: 8,
    SrcATop: 9,
    DstATop: 10,
    Xor: 11,
    Plus: 12,
    Modulate: 13,
    Screen: 14,
    Overlay: 15,
    Darken: 16,
    Lighten: 17,
    ColorDodge: 18,
    ColorBurn: 19,
    HardLight: 20,
    SoftLight: 21,
    Difference: 22,
    Exclusion: 23,
    Multiply: 24,
    Hue: 25,
    Saturation: 26,
    Color: 27,
    Luminosity: 28,
  }),
  N = Object.freeze({ Nearest: 0, Linear: 1 }),
  V = Object.freeze({ None: 0, Nearest: 1, Linear: 2 }),
  pt = Object.freeze({ Left: 0, Right: 1, Center: 2, Justify: 3, Start: 4, End: 5 }),
  ot = Object.freeze({ RTL: 0, LTR: 1 }),
  me = Object.freeze({ Upright: 0, Italic: 1, Oblique: 2 }),
  ve = Object.freeze({
    Invisible: 0,
    Thin: 100,
    ExtraLight: 200,
    Light: 300,
    Normal: 400,
    Medium: 500,
    SemiBold: 600,
    Bold: 700,
    ExtraBold: 800,
    Black: 900,
    ExtraBlack: 1e3,
  }),
  be = Object.freeze({
    UltraCondensed: 1,
    ExtraCondensed: 2,
    Condensed: 3,
    SemiCondensed: 4,
    Normal: 5,
    SemiExpanded: 6,
    Expanded: 7,
    ExtraExpanded: 8,
    UltraExpanded: 9,
  }),
  E = Object.freeze({
    Unknown: 0,
    Alpha_8: 1,
    RGB_565: 2,
    ARGB_4444: 3,
    RGBA_8888: 4,
    RGB_888x: 5,
    BGRA_8888: 6,
    RGBA_1010102: 7,
    BGRA_1010102: 8,
    RGB_101010x: 9,
    BGR_101010x: 10,
    Gray_8: 14,
    RGBA_F16Norm: 15,
    RGBA_F16: 16,
    RGBA_F32: 18,
    R16_float: 21,
  }),
  X = Object.freeze({ Unknown: 0, Opaque: 1, Premul: 2, Unpremul: 3 }),
  Ie = Object.freeze({ PNG: 0, JPEG: 1, WEBP: 2 }),
  ft = Object.freeze({ Move: 0, Line: 1, Quad: 2, Conic: 3, Cubic: 4, Close: 5 }),
  ut = Object.freeze({ InitWithPrevious: 4, F16ColorType: 16 }),
  dt = Object.freeze({ U8: 0, F16: 1 }),
  De = Object.freeze({ V100: 0, V300: 1 });
var r,
  $ = new Float32Array(9);
function J(p) {
  if (p != null)
    return p.length === 16
      ? (($[0] = p[0]),
        ($[1] = p[1]),
        ($[2] = p[3]),
        ($[3] = p[4]),
        ($[4] = p[5]),
        ($[5] = p[7]),
        ($[6] = p[12]),
        ($[7] = p[13]),
        ($[8] = p[15]),
        $)
      : p;
}
var A = 0,
  D = new TextEncoder(),
  Te = new TextDecoder();
function G(p) {
  if (p == null || p.length === 0) return 0;
  let _ = r.stackAlloc(p.length);
  return (r.HEAPU8.set(p, _), _);
}
function L_(p) {
  if (p == null || p.length === 0) return 0;
  let _ = r.stackAlloc(p.length * 4);
  return (r.HEAPU32.set(p, _ >>> 2), _);
}
function x(p) {
  if (p == null || p.length === 0) return 0;
  let _ = r.stackAlloc(p.length * 4);
  return (r.HEAPF32.set(p, _ >>> 2), _);
}
function R_(p) {
  let _ = p.map((d) => D.encode(d)),
    t = 0;
  for (let d of _) t += d.length;
  let a = new Uint8Array(t),
    l = new Uint32Array(_.length),
    o = 0;
  for (let d = 0; d < _.length; d++) (a.set(_[d], o), (l[d] = _[d].length), (o += _[d].length));
  return { buf: a, lengths: l };
}
function C_(p, _) {
  return Te.decode(r.HEAPU8.subarray(p, p + _));
}
function Nd(p, _, t, a) {
  let l = new Float32Array(4);
  return ((l[0] = p), (l[1] = _), (l[2] = p + t), (l[3] = _ + a), l);
}
function zd(p, _, t, a) {
  let l = new Float32Array(4);
  return ((l[0] = p), (l[1] = _), (l[2] = t), (l[3] = a), l);
}
function Vd(p, _, t) {
  let a = new Float32Array(12);
  return (
    (a[0] = p[0]),
    (a[1] = p[1]),
    (a[2] = p[2]),
    (a[3] = p[3]),
    (a[4] = _),
    (a[5] = t),
    (a[6] = _),
    (a[7] = t),
    (a[8] = _),
    (a[9] = t),
    (a[10] = _),
    (a[11] = t),
    a
  );
}
var ht = class p {
    constructor(_) {
      this.ptr = _ ?? r._pencil_paint_make();
    }
    setColor4f(_, t, a, l) {
      r._pencil_paint_set_color4f(this.ptr, _, t, a, l);
    }
    setColorComponents(_, t, a, l) {
      r._pencil_paint_set_color4f(this.ptr, _, t, a, l);
    }
    setColor(_) {
      r._pencil_paint_set_color4f(this.ptr, _[0], _[1], _[2], _.length > 3 ? _[3] : 1);
    }
    setColorInt(_) {
      r._pencil_paint_set_color_int(this.ptr, _);
    }
    setAlphaf(_) {
      r._pencil_paint_set_alphaf(this.ptr, _);
    }
    setAntiAlias(_) {
      r._pencil_paint_set_anti_alias(this.ptr, _ ? 1 : 0);
    }
    setDither(_) {
      r._pencil_paint_set_dither(this.ptr, _ ? 1 : 0);
    }
    setStyle(_) {
      r._pencil_paint_set_style(this.ptr, _);
    }
    setBlendMode(_) {
      r._pencil_paint_set_blend_mode(this.ptr, _);
    }
    setStrokeWidth(_) {
      r._pencil_paint_set_stroke_width(this.ptr, _);
    }
    setStrokeCap(_) {
      r._pencil_paint_set_stroke_cap(this.ptr, _);
    }
    setStrokeJoin(_) {
      r._pencil_paint_set_stroke_join(this.ptr, _);
    }
    setStrokeMiter(_) {
      r._pencil_paint_set_stroke_miter(this.ptr, _);
    }
    setShader(_) {
      r._pencil_paint_set_shader(this.ptr, _ ? _.ptr : 0);
    }
    setImageFilter(_) {
      r._pencil_paint_set_image_filter(this.ptr, _ ? _.ptr : 0);
    }
    setColorFilter(_) {
      r._pencil_paint_set_color_filter(this.ptr, _ ? _.ptr : 0);
    }
    setPathEffect(_) {
      r._pencil_paint_set_path_effect(this.ptr, _ ? _.ptr : 0);
    }
    setMaskFilter(_) {
      r._pencil_paint_set_mask_filter(this.ptr, _ ? _.ptr : 0);
    }
    setBlender(_) {
      r._pencil_paint_set_blender(this.ptr, _ ? _.ptr : 0);
    }
    getColor() {
      let _ = A;
      r._pencil_paint_get_color4f(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    getAlphaf() {
      return r._pencil_paint_get_alphaf(this.ptr);
    }
    getStyle() {
      return r._pencil_paint_get_style(this.ptr);
    }
    getBlendMode() {
      return r._pencil_paint_get_blend_mode(this.ptr);
    }
    getStrokeWidth() {
      return r._pencil_paint_get_stroke_width(this.ptr);
    }
    getStrokeCap() {
      return r._pencil_paint_get_stroke_cap(this.ptr);
    }
    getStrokeJoin() {
      return r._pencil_paint_get_stroke_join(this.ptr);
    }
    getStrokeMiter() {
      return r._pencil_paint_get_stroke_miter(this.ptr);
    }
    isAntiAlias() {
      return r._pencil_paint_get_anti_alias(this.ptr) !== 0;
    }
    copy() {
      return new p(r._pencil_paint_copy(this.ptr));
    }
    delete() {
      this.ptr && (r._pencil_paint_dispose(this.ptr), (this.ptr = 0));
    }
  },
  ne = class p {
    constructor(_) {
      this.ptr = _ ?? r._pencil_path_make_empty();
    }
    static MakeFromSVGString(_) {
      let t = D.encode(_),
        a = t.length,
        l = r._malloc(a);
      r.HEAPU8.set(t, l);
      let o = r._pencil_path_make_from_svg(l, a);
      return (r._free(l), o ? new p(o) : void 0);
    }
    static MakeFromOp(_, t, a) {
      let l = r._pencil_path_make_from_op(_.ptr, t.ptr, a);
      return l ? new p(l) : void 0;
    }
    static MakeRect(_, t = se.CW) {
      let a = A;
      return (r.HEAPF32.set(_, a >>> 2), new p(r._pencil_path_make_rect(a, t, 0)));
    }
    static MakeOval(_, t = se.CW, a = 1) {
      let l = A;
      return (r.HEAPF32.set(_, l >>> 2), new p(r._pencil_path_make_oval(l, t, a)));
    }
    static MakeCircle(_, t, a, l = se.CW) {
      return new p(r._pencil_path_make_circle(_, t, a, l));
    }
    static MakeRRect(_, t = se.CW) {
      let a = A;
      r.HEAPF32.set(_, a >>> 2);
      let l = t === se.CCW ? 7 : 6;
      return new p(r._pencil_path_make_rrect(a, t, l));
    }
    static MakeLine(_, t, a, l) {
      return new p(r._pencil_path_make_line(_, t, a, l));
    }
    static MakePolygon(_, t) {
      let a = r.stackSave(),
        l = x(_),
        o = r._pencil_path_make_polygon(l, _.length / 2, t ? 1 : 0);
      return (r.stackRestore(a), new p(o));
    }
    copy() {
      return new p(r._pencil_path_copy(this.ptr));
    }
    makeTransformed(_) {
      let t = A;
      return (r.HEAPF32.set(_, t >>> 2), new p(r._pencil_path_make_transformed(this.ptr, t)));
    }
    makeStroked(_) {
      let t = _ ?? {},
        a = r._pencil_path_make_stroked(
          this.ptr,
          t.width ?? 0,
          t.miter_limit ?? 4,
          t.join ?? Le.Miter,
          t.cap ?? Ge.Butt,
          t.precision ?? 1,
        );
      return a ? new p(a) : void 0;
    }
    toSVGString() {
      let _ = A,
        t = r._pencil_path_to_svg(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2],
        l = Te.decode(r.HEAPU8.subarray(t, t + a));
      return (r._free(t), l);
    }
    readSegments() {
      let _ = A,
        t = r._pencil_path_get_segments(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2],
        l = t >>> 2,
        o = new Float32Array(r.HEAPF32.subarray(l, l + a));
      return (r._free(t), o);
    }
    setFillType(_) {
      r._pencil_path_set_fill_type(this.ptr, _);
    }
    getFillType() {
      return r._pencil_path_get_fill_type(this.ptr);
    }
    contains(_, t) {
      return r._pencil_path_contains(this.ptr, _, t) !== 0;
    }
    computeTightBounds() {
      let _ = A;
      r._pencil_path_compute_tight_bounds(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    getBounds() {
      let _ = A;
      r._pencil_path_get_bounds(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    isRect() {
      let _ = A;
      if (r._pencil_path_is_rect(this.ptr, _) === 0) return;
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    isOval() {
      let _ = A;
      if (r._pencil_path_is_oval(this.ptr, _) === 0) return;
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    isRRect() {
      let _ = A;
      if (r._pencil_path_is_rrect(this.ptr, _) === 0) return;
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 12));
    }
    isEmpty() {
      return r._pencil_path_is_empty(this.ptr) !== 0;
    }
    countPoints() {
      return r._pencil_path_count_points(this.ptr);
    }
    getPoint(_) {
      let t = A;
      r._pencil_path_get_point(this.ptr, _, t);
      let a = t >>> 2;
      return [r.HEAPF32[a], r.HEAPF32[a + 1]];
    }
    getGenerationID() {
      return r._pencil_path_get_generation_id(this.ptr);
    }
    simplify() {
      let _ = r._pencil_path_simplify(this.ptr);
      return _ ? new p(_) : void 0;
    }
    trim(_, t, a = !1) {
      let l = r._pencil_path_trim(this.ptr, _, t, a ? 1 : 0);
      return l ? new p(l) : void 0;
    }
    makeAsWinding() {
      let _ = r._pencil_path_make_as_winding(this.ptr);
      return _ ? new p(_) : void 0;
    }
    makeDashed(_, t, a) {
      let l = r._pencil_path_make_dashed(this.ptr, _, t, a);
      return l ? new p(l) : void 0;
    }
    setIsVolatile(_) {
      r._pencil_path_set_is_volatile(this.ptr, _ ? 1 : 0);
    }
    isVolatile() {
      return r._pencil_path_is_volatile(this.ptr) !== 0;
    }
    equals(_) {
      return r._pencil_path_equals(this.ptr, _.ptr) !== 0;
    }
    delete() {
      this.ptr && (r._pencil_path_dispose(this.ptr), (this.ptr = 0));
    }
    writeToMemory() {
      let _ = A,
        t = r._pencil_path_write_to_memory(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2],
        l = new Uint8Array(r.HEAPU8.subarray(t, t + a));
      return (r._free(t), l);
    }
  };
ne.AddMode = je;
var gt = class {
  constructor() {
    this.ptr = r._pencil_path_builder_make();
  }
  moveTo(_, t) {
    return (r._pencil_path_builder_move_to(this.ptr, _, t), this);
  }
  lineTo(_, t) {
    return (r._pencil_path_builder_line_to(this.ptr, _, t), this);
  }
  quadTo(_, t, a, l) {
    return (r._pencil_path_builder_quad_to(this.ptr, _, t, a, l), this);
  }
  cubicTo(_, t, a, l, o, d) {
    return (r._pencil_path_builder_cubic_to(this.ptr, _, t, a, l, o, d), this);
  }
  close() {
    return (r._pencil_path_builder_close(this.ptr), this);
  }
  addRect(_, t = !1) {
    let a = A,
      l = a >>> 2;
    return (r.HEAPF32.set(_, l), r._pencil_path_builder_add_rect(this.ptr, a, t ? 1 : 0, 0), this);
  }
  addOval(_, t = !1, a = 1) {
    let l = A,
      o = l >>> 2;
    return (r.HEAPF32.set(_, o), r._pencil_path_builder_add_oval(this.ptr, l, t ? 1 : 0, a), this);
  }
  addRRect(_, t = !1) {
    let a = A;
    return (
      r.HEAPF32.set(_, a >>> 2),
      r._pencil_path_builder_add_rrect(this.ptr, a, t ? 1 : 0, t ? 7 : 6),
      this
    );
  }
  addArc(_, t, a) {
    let l = A,
      o = l >>> 2;
    return (r.HEAPF32.set(_, o), r._pencil_path_builder_add_arc(this.ptr, l, t, a), this);
  }
  arcToOval(_, t, a, l) {
    let o = A,
      d = o >>> 2;
    return (r.HEAPF32.set(_, d), r._pencil_path_builder_arc_to_oval(this.ptr, o, t, a, l ? 1 : 0), this);
  }
  conicTo(_, t, a, l, o) {
    return (r._pencil_path_builder_conic_to(this.ptr, _, t, a, l, o), this);
  }
  offset(_, t) {
    return (r._pencil_path_builder_offset(this.ptr, _, t), this);
  }
  setFillType(_) {
    return (r._pencil_path_builder_set_fill_type(this.ptr, _), this);
  }
  addPath(_, t = je.Append) {
    return (r._pencil_path_builder_add_path(this.ptr, _.ptr, t), this);
  }
  rMoveTo(_, t) {
    return (r._pencil_path_builder_r_move_to(this.ptr, _, t), this);
  }
  rLineTo(_, t) {
    return (r._pencil_path_builder_r_line_to(this.ptr, _, t), this);
  }
  rQuadTo(_, t, a, l) {
    return (r._pencil_path_builder_r_quad_to(this.ptr, _, t, a, l), this);
  }
  rCubicTo(_, t, a, l, o, d) {
    return (r._pencil_path_builder_r_cubic_to(this.ptr, _, t, a, l, o, d), this);
  }
  rConicTo(_, t, a, l, o) {
    return (r._pencil_path_builder_r_conic_to(this.ptr, _, t, a, l, o), this);
  }
  addCircle(_, t, a, l = !1) {
    return (r._pencil_path_builder_add_circle(this.ptr, _, t, a, l ? 1 : 0), this);
  }
  addPolygon(_, t) {
    let a = r.stackSave(),
      l = x(_);
    return (
      r._pencil_path_builder_add_polygon(this.ptr, l, _.length / 2, t ? 1 : 0),
      r.stackRestore(a),
      this
    );
  }
  arcToRotated(_, t, a, l, o, d, m) {
    return (r._pencil_path_builder_arc_to_rotated(this.ptr, _, t, a, l ? 1 : 0, o ? 1 : 0, d, m), this);
  }
  arcToTangent(_, t, a, l, o) {
    return (r._pencil_path_builder_arc_to_tangent(this.ptr, _, t, a, l, o), this);
  }
  rArcTo(_, t, a, l, o, d, m) {
    return (r._pencil_path_builder_r_arc_to(this.ptr, _, t, a, l ? 1 : 0, o ? 1 : 0, d, m), this);
  }
  snapshot() {
    return new ne(r._pencil_path_builder_snapshot(this.ptr));
  }
  reset() {
    return (r._pencil_path_builder_reset(this.ptr), this);
  }
  detach() {
    return new ne(r._pencil_path_builder_detach(this.ptr));
  }
  detachAndDelete() {
    let _ = this.detach();
    return (this.delete(), _);
  }
  countPoints() {
    return r._pencil_path_builder_count_points(this.ptr);
  }
  isEmpty() {
    return r._pencil_path_builder_is_empty(this.ptr) !== 0;
  }
  getBounds() {
    let _ = A;
    r._pencil_path_builder_compute_bounds(this.ptr, _);
    let t = _ >>> 2;
    return new Float32Array(r.HEAPF32.subarray(t, t + 4));
  }
  contains(_, t) {
    let a = this.snapshot(),
      l = a.contains(_, t);
    return (a.delete(), l);
  }
  delete() {
    this.ptr && (r._pencil_path_builder_dispose(this.ptr), (this.ptr = 0));
  }
};
function Oe(p, _, t) {
  let a = x(p),
    l = p.length / 4,
    o = _ != null && _.length > 0 ? x(_) : 0,
    d = J(t),
    m = d != null && d.length > 0 ? x(d) : 0;
  return { colorsPtr: a, colorCount: l, posPtr: o, lmPtr: m };
}
var oe = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeColor(_, t = O.SRGB) {
      let a = A;
      r.HEAPF32.set(_, a >>> 2);
      let l = r._pencil_shader_make_color(a, t);
      return new p(l);
    }
    static MakeLinearGradient(_, t, a, l, o, d = void 0, m = 0) {
      let b = r.stackSave(),
        k = Oe(a, l, d),
        P = r._pencil_shader_make_linear_gradient(
          _[0],
          _[1],
          t[0],
          t[1],
          k.colorsPtr,
          k.colorCount,
          k.posPtr,
          o,
          k.lmPtr,
          m,
        );
      return (r.stackRestore(b), new p(P));
    }
    static MakeRadialGradient(_, t, a, l, o, d = void 0, m = 0) {
      let b = r.stackSave(),
        k = Oe(a, l, d),
        P = r._pencil_shader_make_radial_gradient(
          _[0],
          _[1],
          t,
          k.colorsPtr,
          k.colorCount,
          k.posPtr,
          o,
          k.lmPtr,
          m,
        );
      return (r.stackRestore(b), new p(P));
    }
    static MakeSweepGradient(_, t, a, l, o, d = void 0, m = 0, b = 0, k = 360) {
      let P = r.stackSave(),
        T = Oe(a, l, d),
        B = r._pencil_shader_make_sweep_gradient(
          _,
          t,
          T.colorsPtr,
          T.colorCount,
          T.posPtr,
          o,
          T.lmPtr,
          b,
          k,
          m,
        );
      return (r.stackRestore(P), new p(B));
    }
    static MakeTwoPointConicalGradient(_, t, a, l, o, d, m, b = void 0, k = 0) {
      let P = r.stackSave(),
        T = Oe(o, d, b),
        B = r._pencil_shader_make_two_point_conical_gradient(
          _[0],
          _[1],
          t,
          a[0],
          a[1],
          l,
          T.colorsPtr,
          T.colorCount,
          T.posPtr,
          m,
          T.lmPtr,
          k,
        );
      return (r.stackRestore(P), new p(B));
    }
    static MakeBlend(_, t, a) {
      let l = r._pencil_shader_make_blend(_, t.ptr, a.ptr);
      return new p(l);
    }
    static MakeFractalNoise(_, t, a, l, o = 0, d = 0) {
      let m = r._pencil_shader_make_fractal_noise(_, t, a, l, o, d);
      return new p(m);
    }
    static MakeTurbulence(_, t, a, l, o = 0, d = 0) {
      let m = r._pencil_shader_make_turbulence(_, t, a, l, o, d);
      return new p(m);
    }
    delete() {
      this.ptr && (r._pencil_shader_dispose(this.ptr), (this.ptr = 0));
    }
    makeWithLocalMatrix(_) {
      let t = r.stackSave(),
        a = r._pencil_shader_make_with_local_matrix(this.ptr, x(J(_)));
      return (r.stackRestore(t), new p(a));
    }
  },
  mt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeBlur(_, t, a, l) {
      let o = r._pencil_image_filter_make_blur(_, t, a, l ? l.ptr : 0);
      return new p(o);
    }
    static MakeDropShadow(_, t, a, l, o, d) {
      let m = r._pencil_image_filter_make_drop_shadow(_, t, a, l, o[0], o[1], o[2], o[3], d ? d.ptr : 0);
      return new p(m);
    }
    static MakeDropShadowOnly(_, t, a, l, o, d) {
      let m = r._pencil_image_filter_make_drop_shadow_only(
        _,
        t,
        a,
        l,
        o[0],
        o[1],
        o[2],
        o[3],
        d ? d.ptr : 0,
      );
      return new p(m);
    }
    static MakeColorFilter(_, t) {
      let a = r._pencil_image_filter_make_color_filter(_.ptr, t ? t.ptr : 0);
      return new p(a);
    }
    static MakeCompose(_, t) {
      let a = r._pencil_image_filter_make_compose(_.ptr, t.ptr);
      return new p(a);
    }
    static MakeOffset(_, t, a) {
      let l = r._pencil_image_filter_make_offset(_, t, a ? a.ptr : 0);
      return new p(l);
    }
    static MakeMatrix(_, t = N.Nearest, a = V.None, l) {
      let o = A;
      r.HEAPF32.set(_, o >>> 2);
      let d = r._pencil_image_filter_make_matrix(o, t, a, l ? l.ptr : 0);
      return new p(d);
    }
    static MakeBlend(_, t, a) {
      let l = r._pencil_image_filter_make_blend(_, t ? t.ptr : 0, a ? a.ptr : 0);
      return new p(l);
    }
    static MakeErode(_, t, a) {
      let l = r._pencil_image_filter_make_erode(_, t, a ? a.ptr : 0);
      return new p(l);
    }
    static MakeDilate(_, t, a) {
      let l = r._pencil_image_filter_make_dilate(_, t, a ? a.ptr : 0);
      return new p(l);
    }
    static MakeShader(_) {
      let t = r._pencil_image_filter_make_shader(_.ptr);
      return new p(t);
    }
    static MakeImage(_, t, a, l) {
      let o = t?.filter ?? N.Nearest,
        d = t?.mipmap ?? V.None,
        m = r.stackSave(),
        b = 0,
        k = 0;
      if (a != null) {
        b = r.stackAlloc(16);
        let T = b >>> 2;
        r.HEAPF32.set(a, T);
      }
      if (l != null) {
        k = r.stackAlloc(16);
        let T = k >>> 2;
        r.HEAPF32.set(l, T);
      }
      let P = r._pencil_image_filter_make_image(_.ptr, o, d, b, k);
      return (r.stackRestore(m), new p(P));
    }
    static MakeDisplacementMap(_, t, a, l, o) {
      let d = r._pencil_image_filter_make_displacement_map(_, t, a, l ? l.ptr : 0, o ? o.ptr : 0);
      return new p(d);
    }
    getOutputBounds(_, t) {
      let a = r.stackSave(),
        l = r.stackAlloc(16),
        o = l >>> 2;
      r.HEAPF32.set(_, o);
      let d = 0;
      if (t) {
        let P = J(t);
        P && P.length >= 9 && ((d = r.stackAlloc(36)), r.HEAPF32.set(P, d >>> 2));
      }
      let m = r.stackAlloc(16);
      r._pencil_image_filter_get_output_bounds(this.ptr, l, d, m);
      let b = m >>> 2,
        k = new Int32Array(r.HEAP32.subarray(b, b + 4));
      return (r.stackRestore(a), k);
    }
    delete() {
      this.ptr && (r._pencil_image_filter_dispose(this.ptr), (this.ptr = 0));
    }
  },
  vt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeBlur(_, t, a = !0) {
      let l = r._pencil_mask_filter_make_blur(_, t, a ? 1 : 0);
      return new p(l);
    }
    delete() {
      this.ptr && (r._pencil_mask_filter_dispose(this.ptr), (this.ptr = 0));
    }
  },
  We = class p {
    constructor(_) {
      this.ptr = _;
    }
    static Mode(_) {
      let t = r._pencil_blender_make_mode(_);
      return new p(t);
    }
    delete() {
      this.ptr && (r._pencil_blender_dispose(this.ptr), (this.ptr = 0));
    }
  },
  bt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeDash(_, t = 0) {
      let a = r.stackSave(),
        l = x(_),
        o = r._pencil_path_effect_make_dash(l, _.length, t);
      return (r.stackRestore(a), new p(o));
    }
    static MakeCorner(_) {
      let t = r._pencil_path_effect_make_corner(_);
      return new p(t);
    }
    static MakeDiscrete(_, t, a) {
      let l = r._pencil_path_effect_make_discrete(_, t, a >>> 0);
      return new p(l);
    }
    static MakeCompose(_, t) {
      let a = r._pencil_path_effect_make_compose(_.ptr, t.ptr);
      return new p(a);
    }
    static MakeSum(_, t) {
      let a = r._pencil_path_effect_make_sum(_.ptr, t.ptr);
      return new p(a);
    }
    static MakePath1D(_, t, a, l) {
      let o = r._pencil_path_effect_make_path1d(_.ptr, t, a, l);
      return new p(o);
    }
    static MakeLine2D(_, t) {
      let a = J(t);
      if (a == null || a.length < 9) throw new Error("MakeLine2D: matrix must be a 3x3 or 4x4 matrix");
      let l = A;
      r.HEAPF32.set(a, l >>> 2);
      let o = r._pencil_path_effect_make_line2d(_, l);
      return new p(o);
    }
    static MakePath2D(_, t) {
      let a = J(_);
      if (a == null || a.length < 9) throw new Error("MakePath2D: matrix must be a 3x3 or 4x4 matrix");
      let l = A;
      r.HEAPF32.set(a, l >>> 2);
      let o = r._pencil_path_effect_make_path2d(l, t.ptr);
      return new p(o);
    }
    delete() {
      this.ptr && (r._pencil_path_effect_dispose(this.ptr), (this.ptr = 0));
    }
  },
  we = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeMatrix(_) {
      let t = A;
      r.HEAPF32.set(_, t >>> 2);
      let a = r._pencil_color_filter_make_matrix(t);
      return new p(a);
    }
    static MakeBlend(_, t) {
      let a = r._pencil_color_filter_make_blend(_[0], _[1], _[2], _[3], t);
      return new p(a);
    }
    static MakeCompose(_, t) {
      let a = r._pencil_color_filter_make_compose(_.ptr, t.ptr);
      return new p(a);
    }
    static MakeLerp(_, t, a) {
      let l = r._pencil_color_filter_make_lerp(_, t.ptr, a.ptr);
      return new p(l);
    }
    static MakeLinearToSRGB() {
      return new p(r._pencil_color_filter_make_linear_to_srgb());
    }
    static MakeSRGBToLinear() {
      return new p(r._pencil_color_filter_make_srgb_to_linear());
    }
    static MakeLuma() {
      return new p(r._pencil_color_filter_make_luma());
    }
    delete() {
      this.ptr && (r._pencil_color_filter_dispose(this.ptr), (this.ptr = 0));
    }
  },
  kt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeVertices(_, t, a, l, o) {
      let d = t.length / 2,
        m = a ? a.length : 0,
        b = l ? l.length : 0,
        k = o ? o.length : 0,
        P = (t.length + m) * 4,
        T = b * 4,
        B = k * 2,
        ce = P + T + B,
        ee = r._malloc(ce),
        W = ee,
        Qe = W;
      (r.HEAPF32.set(t, W >>> 2), (W += t.length * 4));
      let q = 0;
      a && ((q = W), r.HEAPF32.set(a, W >>> 2), (W += m * 4));
      let te = 0;
      l && ((te = W), r.HEAPU32.set(l, W >>> 2), (W += b * 4));
      let le = 0;
      o && ((le = W), r.HEAPU16.set(o, W >>> 1));
      let fe = r._pencil_vertices_make(_, d, Qe, q, te, k, le);
      return (r._free(ee), new p(fe));
    }
    bounds() {
      let _ = A;
      r._pencil_vertices_bounds(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    uniqueID() {
      return r._pencil_vertices_unique_id(this.ptr) >>> 0;
    }
    delete() {
      this.ptr && (r._pencil_vertices_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Ne = class {
    constructor(_) {
      this.ptr = _;
    }
    length() {
      return r._pencil_contour_measure_length(this.ptr);
    }
    isClosed() {
      return r._pencil_contour_measure_is_closed(this.ptr) !== 0;
    }
    getPosTan(_) {
      let t = A;
      if (!r._pencil_contour_measure_get_pos_tan(this.ptr, _, t)) return;
      let l = t >>> 2;
      return [r.HEAPF32[l], r.HEAPF32[l + 1], r.HEAPF32[l + 2], r.HEAPF32[l + 3]];
    }
    getSegment(_, t, a) {
      let l = r._pencil_contour_measure_get_segment(this.ptr, _, t, a ? 1 : 0);
      return l ? new ne(l) : void 0;
    }
    delete() {
      this.ptr && (r._pencil_contour_measure_dispose(this.ptr), (this.ptr = 0));
    }
  },
  yt = class {
    constructor(_, t, a = 1) {
      this.ptr = r._pencil_contour_measure_iter_make(_.ptr, t ? 1 : 0, a);
    }
    next() {
      let _ = r._pencil_contour_measure_iter_next(this.ptr);
      return _ ? new Ne(_) : void 0;
    }
    delete() {
      this.ptr && (r._pencil_contour_measure_iter_dispose(this.ptr), (this.ptr = 0));
    }
  },
  ie = class p {
    constructor(_) {
      this.ptr = _;
    }
    width() {
      return r._pencil_image_width(this.ptr);
    }
    height() {
      return r._pencil_image_height(this.ptr);
    }
    getImageInfo() {
      let _ = A;
      r._pencil_image_get_image_info(this.ptr, _);
      let t = _ >>> 2;
      return {
        width: r.HEAP32[t],
        height: r.HEAP32[t + 1],
        colorType: r.HEAP32[t + 2],
        alphaType: r.HEAP32[t + 3],
      };
    }
    getUniqueID() {
      return r._pencil_image_get_unique_id(this.ptr);
    }
    makeCopyWithDefaultMipmaps() {
      let _ = r._pencil_image_make_copy_with_default_mipmaps(this.ptr);
      return new p(_);
    }
    getColorSpace() {
      return O.SRGB;
    }
    makeShader(_, t, a = N.Nearest, l = V.None, o = void 0) {
      let d = J(o),
        m = 0;
      if (d != null && d.length > 0) {
        let k = A;
        (r.HEAPF32.set(d, k >>> 2), (m = k));
      }
      let b = r._pencil_image_make_shader(this.ptr, _, t, a, l, m);
      return new oe(b);
    }
    makeShaderOptions(_, t, a = N.Nearest, l = V.None, o = void 0) {
      return this.makeShader(_, t, a, l, o);
    }
    makeShaderCubic(_, t, a, l, o = void 0) {
      let d = J(o),
        m = 0;
      if (d != null && d.length > 0) {
        let k = A;
        (r.HEAPF32.set(d, k >>> 2), (m = k));
      }
      let b = r._pencil_image_make_shader_cubic(this.ptr, _, t, a, l, m);
      return new oe(b);
    }
    encodeToBytes(_, t = Ie.PNG, a = 95) {
      let l = A,
        o = r._pencil_image_encode_to_bytes(_ != null ? _.ptr : 0, this.ptr, t, a, l) >>> 0;
      if (!o) return;
      let d = r.HEAP32[l >>> 2],
        m = new Uint8Array(r.HEAPU8.subarray(o, o + d));
      return (r._free(o), m);
    }
    readPixels(_, t, a) {
      let l = A,
        o =
          r._pencil_image_read_pixels(
            this.ptr,
            _,
            t,
            a.width,
            a.height,
            a.colorType,
            a.alphaType,
            a.colorSpace ?? O.SRGB,
            l,
          ) >>> 0;
      if (!o) return;
      let d = r.HEAP32[l >>> 2],
        m = new Uint8Array(r.HEAPU8.subarray(o, o + d));
      return (r._free(o), m);
    }
    reinterpretColorSpace(_) {
      let t = r._pencil_image_reinterpret_color_space(this.ptr, _);
      return new p(t);
    }
    delete() {
      this.ptr && (r._pencil_image_dispose(this.ptr), (this.ptr = 0));
    }
  },
  At = class {
    static deferredFromEncodedData(_, t = X.Unknown) {
      let a = _ instanceof ArrayBuffer ? new Uint8Array(_) : _,
        l = a.length,
        o = r._malloc(l);
      if (o === 0) throw new Error(`Out of memory allocating ${l} bytes for an image`);
      r.HEAPU8.set(a, o);
      let d = r._pencil_images_deferred_from_encoded_data(o, l, t);
      return d ? new ie(d) : void 0;
    }
    static deferredFromPicture(_, t, a, l = void 0, o = void 0, d = dt.U8, m = O.SRGB) {
      let b = r.stackSave(),
        k = J(l),
        P = 0;
      k != null && k.length === 9 && ((P = r.stackAlloc(36)), r.HEAPF32.set(k, P >>> 2));
      let T = r._pencil_images_deferred_from_picture(_.ptr, t, a, P, o, d, m);
      return (r.stackRestore(b), new ie(T));
    }
  },
  Pt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static Make(_, t) {
      return p.MakeForShader(_, t);
    }
    static MakeForShader(_, t) {
      return p._make("_pencil_runtime_effect_make_for_shader", _, t);
    }
    static MakeForColorFilter(_, t) {
      return p._make("_pencil_runtime_effect_make_for_color_filter", _, t);
    }
    static MakeForBlender(_, t) {
      return p._make("_pencil_runtime_effect_make_for_blender", _, t);
    }
    static _make(_, t, a) {
      let l = D.encode(t),
        o = l.length,
        d = r._malloc(o);
      r.HEAPU8.set(l, d);
      let m = A,
        b = r[_](d, o, a?.allowPrivateAccess === !0, a?.maxVersionAllowed ?? De.V100, m, m + 4);
      if ((r._free(d), b)) return { effect: new p(b) };
      let k = r.HEAPU32[m >>> 2],
        P = r.HEAP32[(m + 4) >>> 2];
      if (!k) return {};
      let T = C_(k, P);
      return (r._free(k), { error: T });
    }
    getUniformCount() {
      return r._pencil_runtime_effect_uniform_count(this.ptr);
    }
    getUniformSize() {
      return r._pencil_runtime_effect_uniform_size(this.ptr);
    }
    getUniform(_) {
      let t = A,
        a = r._pencil_runtime_effect_uniform_at(this.ptr, _, t) >>> 0;
      if (!a) return;
      let l = t >>> 2,
        o = r.HEAP32[l + 2];
      return {
        type: r.HEAP32[l],
        count: r.HEAP32[l + 1],
        offset: o,
        flags: r.HEAP32[l + 3],
        name: C_(a, r.HEAP32[l + 4]),
        isArray: r.HEAP32[l + 5] !== 0,
        isColor: r.HEAP32[l + 6] !== 0,
        columns: r.HEAP32[l + 7],
        rows: r.HEAP32[l + 8],
        slot: o >>> 2,
        isInteger: r.HEAP32[l + 9] !== 0,
      };
    }
    makeShader(_, t = void 0) {
      return this._makeShader(_, [], t);
    }
    makeShaderWithChildren(_, t = [], a = void 0) {
      return this._makeShader(_, t, a);
    }
    _makeShader(_, t, a) {
      let l = r.stackSave(),
        o = _ instanceof Uint8Array ? G(_) : x(_),
        d = _ != null ? (_ instanceof Uint8Array ? _.length : _.length * 4) : 0,
        m = 0;
      if (t.length > 0) {
        m = r.stackAlloc(t.length * 4);
        let T = m >>> 2;
        for (let B = 0; B < t.length; B++) r.HEAPU32[T + B] = t[B] ? t[B].ptr : 0;
      }
      let b = J(a),
        k = 0;
      b != null && b.length === 9 && ((k = r.stackAlloc(36)), r.HEAPF32.set(b, k >>> 2));
      let P = r._pencil_runtime_effect_make_shader(this.ptr, o, d, m, t.length, k);
      return (r.stackRestore(l), new oe(P));
    }
    makeColorFilter(_) {
      let t = r.stackSave(),
        a = _ instanceof Uint8Array ? G(_) : x(_),
        l = _ != null ? (_ instanceof Uint8Array ? _.length : _.length * 4) : 0,
        o = r._pencil_runtime_effect_make_color_filter(this.ptr, a, l);
      return (r.stackRestore(t), new we(o));
    }
    makeBlender(_) {
      let t = r.stackSave(),
        a = _ instanceof Uint8Array ? G(_) : x(_),
        l = _ != null ? (_ instanceof Uint8Array ? _.length : _.length * 4) : 0,
        o = r._pencil_runtime_effect_make_blender(this.ptr, a, l);
      return (r.stackRestore(t), new We(o));
    }
    delete() {
      this.ptr && (r._pencil_runtime_effect_dispose(this.ptr), (this.ptr = 0));
    }
  },
  St = new Map();
function Xd(p, _, t) {
  let a = St.get(p);
  if (a == null) throw new Error(`Unknown write stream ${p}`);
  let l = _ >>> 0;
  a(r.HEAPU8.slice(l, l + t));
}
var Ft = class {
    constructor(_) {
      if (((this.ptr = r._pencil_pdf_make_document()), this.ptr === 0))
        throw new Error("Failed to create a PDF document");
      St.set(this.ptr, _);
    }
    beginPage(_, t) {
      return new ke(r._pencil_pdf_begin_page(this.ptr, _, t));
    }
    endPage() {
      r._pencil_pdf_end_page(this.ptr);
    }
    close() {
      r._pencil_pdf_close(this.ptr);
    }
    delete() {
      this.ptr && (r._pencil_pdf_dispose(this.ptr), St.delete(this.ptr), (this.ptr = 0));
    }
  },
  ze = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeFromData(_) {
      let t = _ instanceof ArrayBuffer ? new Uint8Array(_) : _,
        a = t.length,
        l = r._malloc(a);
      r.HEAPU8.set(t, l);
      let o = r._pencil_typeface_make_from_data(l, a);
      return (r._free(l), o ? new p(o) : void 0);
    }
    getFamilyName() {
      let _ = A,
        t = r._pencil_typeface_get_family_name(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2],
        l = Te.decode(r.HEAPU8.subarray(t, t + a));
      return (r._free(t), l);
    }
    fontStyle() {
      let _ = A;
      r._pencil_typeface_get_font_style(this.ptr, _);
      let t = _ >>> 2;
      return { weight: r.HEAP32[t], width: r.HEAP32[t + 1], slant: r.HEAP32[t + 2] };
    }
    getVariationDesignParameters() {
      let _ = r._pencil_typeface_get_variation_design_parameters_count(this.ptr);
      if (_ <= 0) return [];
      let t = r._malloc(_ * 5 * 4),
        a = r._pencil_typeface_get_variation_design_parameters(this.ptr, _, t),
        l = [];
      for (let o = 0; o < a; o++) {
        let d = (t >>> 2) + o * 5;
        l.push({
          tag: r.HEAPU32[d],
          min: r.HEAPF32[d + 1],
          def: r.HEAPF32[d + 2],
          max: r.HEAPF32[d + 3],
          isHidden: r.HEAPF32[d + 4] !== 0,
        });
      }
      return (r._free(t), l);
    }
    delete() {
      this.ptr && (r._pencil_typeface_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Tt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeEmpty() {
      return new p(r._pencil_font_mgr_make_empty());
    }
    static FromData(..._) {
      if (_.length === 0) return;
      let t = [],
        a = [];
      for (let P of _) {
        let T = P instanceof ArrayBuffer ? new Uint8Array(P) : P,
          B = r._malloc(T.length);
        (r.HEAPU8.set(T, B), t.push(B), a.push(T.length));
      }
      let l = r.stackSave(),
        o = r.stackAlloc(_.length * 4),
        d = r.stackAlloc(_.length * 4),
        m = o >>> 2,
        b = d >>> 2;
      for (let P = 0; P < _.length; P++) ((r.HEAPU32[m + P] = t[P]), (r.HEAP32[b + P] = a[P]));
      let k = r._pencil_font_mgr_make_from_data(o, d, _.length);
      r.stackRestore(l);
      for (let P of t) r._free(P);
      return k ? new p(k) : void 0;
    }
    countFamilies() {
      return r._pencil_font_mgr_count_families(this.ptr);
    }
    getFamilyName(_) {
      let t = A,
        a = r._pencil_font_mgr_get_family_name(this.ptr, _, t) >>> 0,
        l = r.HEAP32[t >>> 2],
        o = Te.decode(r.HEAPU8.subarray(a, a + l));
      return (r._free(a), o);
    }
    matchFamilyStyle(_, t) {
      let a = D.encode(_),
        l = r.stackSave(),
        o = G(a),
        d = r._pencil_font_mgr_match_family_style(
          this.ptr,
          o,
          a.length,
          t.weight ?? ve.Normal,
          t.width ?? be.Normal,
          t.slant ?? me.Upright,
        );
      return (r.stackRestore(l), d ? new ze(d) : void 0);
    }
    delete() {
      this.ptr && (r._pencil_font_mgr_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Bt = class p {
    constructor(_, t) {
      _ == null && t == null
        ? (this.ptr = r._pencil_font_make_default())
        : (this.ptr = r._pencil_font_make(_ ? _.ptr : 0, t ?? 12));
    }
    copy() {
      let _ = Object.create(p.prototype);
      return ((_.ptr = r._pencil_font_copy(this.ptr)), _);
    }
    setTypeface(_) {
      r._pencil_font_set_typeface(this.ptr, _ ? _.ptr : 0);
    }
    setSize(_) {
      r._pencil_font_set_size(this.ptr, _);
    }
    setScaleX(_) {
      r._pencil_font_set_scale_x(this.ptr, _);
    }
    setSkewX(_) {
      r._pencil_font_set_skew_x(this.ptr, _);
    }
    setEdging(_) {
      r._pencil_font_set_edging(this.ptr, _);
    }
    setHinting(_) {
      r._pencil_font_set_hinting(this.ptr, _);
    }
    setSubpixel(_) {
      r._pencil_font_set_subpixel(this.ptr, _ ? 1 : 0);
    }
    setEmbeddedBitmaps(_) {
      r._pencil_font_set_embedded_bitmaps(this.ptr, _ ? 1 : 0);
    }
    setForceAutoHinting(_) {
      r._pencil_font_set_force_auto_hinting(this.ptr, _ ? 1 : 0);
    }
    setLinearMetrics(_) {
      r._pencil_font_set_linear_metrics(this.ptr, _ ? 1 : 0);
    }
    getSize() {
      return r._pencil_font_get_size(this.ptr);
    }
    getScaleX() {
      return r._pencil_font_get_scale_x(this.ptr);
    }
    getSkewX() {
      return r._pencil_font_get_skew_x(this.ptr);
    }
    getEdging() {
      return r._pencil_font_get_edging(this.ptr);
    }
    getHinting() {
      return r._pencil_font_get_hinting(this.ptr);
    }
    countText(_, t = Q.UTF8) {
      let a = D.encode(_),
        l = r.stackSave(),
        o = G(a),
        d = r._pencil_font_count_text(this.ptr, o, a.length, t);
      return (r.stackRestore(l), d);
    }
    getGlyphIDs(_) {
      let t = D.encode(_),
        a = r.stackSave(),
        l = G(t),
        o = r._pencil_font_count_text(this.ptr, l, t.length, Q.UTF8),
        d = r.stackAlloc(o * 2);
      r._pencil_font_get_glyphs(this.ptr, l, t.length, Q.UTF8, d, o);
      let m = d >>> 1,
        b = new Uint16Array(r.HEAPU16.subarray(m, m + o));
      return (r.stackRestore(a), b);
    }
    measureText(_) {
      let t = D.encode(_),
        a = r.stackSave(),
        l = G(t),
        o = r._pencil_font_measure_text(this.ptr, l, t.length, Q.UTF8, 0);
      return (r.stackRestore(a), o);
    }
    getGlyphWidths(_) {
      let t = _.length,
        a = r.stackSave(),
        l = r.stackAlloc(t * 2);
      r.HEAPU16.set(_, l >>> 1);
      let o = r.stackAlloc(t * 4);
      r._pencil_font_get_widths(this.ptr, l, t, o);
      let d = o >>> 2,
        m = new Float32Array(r.HEAPF32.subarray(d, d + t));
      return (r.stackRestore(a), m);
    }
    delete() {
      this.ptr && (r._pencil_font_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Ht = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeFromText(_, t, a = Q.UTF8) {
      let l = D.encode(_),
        o = r.stackSave(),
        d = G(l),
        m = r._pencil_text_blob_make_from_text(d, l.length, t.ptr, a);
      return (r.stackRestore(o), m ? new p(m) : void 0);
    }
    static MakeFromGlyphs(_, t) {
      let a = r.stackSave(),
        l = r.stackAlloc(_.length * 2);
      r.HEAPU16.set(_, l >>> 1);
      let o = r._pencil_text_blob_make_from_glyphs(l, _.length, t.ptr);
      return (r.stackRestore(a), o ? new p(o) : void 0);
    }
    static MakeFromRSXform(_, t, a, l = Q.UTF8) {
      let o = D.encode(_),
        d = r.stackSave(),
        m = G(o),
        b = x(t),
        k = r._pencil_text_blob_make_from_rsxform(m, o.length, b, (t.length / 4) | 0, a.ptr, l);
      return (r.stackRestore(d), k ? new p(k) : void 0);
    }
    delete() {
      this.ptr && (r._pencil_text_blob_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Ve = class {
    constructor(_) {
      this.ptr = _;
    }
    cullRect() {
      let _ = A;
      r._pencil_picture_cull_rect(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 4));
    }
    uniqueID() {
      return r._pencil_picture_unique_id(this.ptr) >>> 0;
    }
    approximateOpCount() {
      return r._pencil_picture_approximate_op_count(this.ptr);
    }
    makeShader(_, t, a = N.Nearest, l = void 0, o = void 0) {
      let d = r.stackSave(),
        m = 0;
      if (l) {
        let P = J(l);
        P && P.length >= 9 && ((m = r.stackAlloc(36)), r.HEAPF32.set(P, m >>> 2));
      }
      let b = 0;
      if (o) {
        b = r.stackAlloc(16);
        let P = b >>> 2;
        r.HEAPF32.set(o, P);
      }
      let k = r._pencil_picture_make_shader(this.ptr, _, t, a, m, b);
      return (r.stackRestore(d), new oe(k));
    }
    serialize() {
      let _ = A,
        t = r._pencil_picture_serialize(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2];
      if (!t || a === 0) return;
      let l = new Uint8Array(r.HEAPU8.subarray(t, t + a));
      return (r._free(t), l);
    }
    delete() {
      this.ptr && (r._pencil_picture_dispose(this.ptr), (this.ptr = 0));
    }
  },
  xt = class {
    constructor() {
      this.ptr = r._pencil_picture_recorder_make();
    }
    beginRecording(_) {
      let t = A,
        a = t >>> 2;
      return (r.HEAPF32.set(_, a), new ke(r._pencil_picture_recorder_begin_recording(this.ptr, t)));
    }
    finishRecordingAsPicture() {
      let _ = r._pencil_picture_recorder_finish(this.ptr);
      return _ ? new Ve(_) : void 0;
    }
    delete() {
      this.ptr && (r._pencil_picture_recorder_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Ct = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeICU() {
      let _ = r._pencil_unicode_make_icu();
      return _ ? new p(_) : void 0;
    }
    delete() {
      this.ptr && (r._pencil_unicode_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Gt = class p {
    constructor() {
      this.ptr = r._pencil_typeface_provider_make();
    }
    static Make() {
      return new p();
    }
    registerFont(_, t = "") {
      let a = _ instanceof Uint8Array ? _ : new Uint8Array(_),
        l = D.encode(t),
        o = a.length,
        d = r._malloc(o);
      r.HEAPU8.set(a, d);
      let m = r.stackSave(),
        b = G(l),
        k = r._pencil_typeface_provider_register_font(this.ptr, d, o, b, l.length);
      return (r.stackRestore(m), r._free(d), k !== 0);
    }
    delete() {
      this.ptr && (r._pencil_typeface_provider_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Lt = class p {
    constructor() {
      this.ptr = r._pencil_font_collection_make();
    }
    static Make() {
      return new p();
    }
    setDefaultFontManager(_) {
      r._pencil_font_collection_set_default_font_manager(this.ptr, _ ? _.ptr : 0);
    }
    setDynamicFontManager(_) {
      r._pencil_font_collection_set_dynamic_font_manager(this.ptr, _ ? _.ptr : 0);
    }
    enableFontFallback() {
      r._pencil_font_collection_enable_font_fallback(this.ptr);
    }
    clearCaches() {
      r._pencil_font_collection_clear_caches(this.ptr);
    }
    delete() {
      this.ptr && (r._pencil_font_collection_dispose(this.ptr), (this.ptr = 0));
    }
  };
function Rt(p) {
  let _ = r._pencil_text_style_make();
  if (
    (p.color && r._pencil_text_style_set_color4f(_, p.color[0], p.color[1], p.color[2], p.color[3]),
    p.foregroundColor &&
      r._pencil_text_style_set_foreground_color4f(
        _,
        p.foregroundColor[0],
        p.foregroundColor[1],
        p.foregroundColor[2],
        p.foregroundColor[3],
      ),
    p.backgroundColor &&
      r._pencil_text_style_set_background_color4f(
        _,
        p.backgroundColor[0],
        p.backgroundColor[1],
        p.backgroundColor[2],
        p.backgroundColor[3],
      ),
    p.fontFamilies && p.fontFamilies.length > 0)
  ) {
    let { buf: t, lengths: a } = R_(p.fontFamilies),
      l = r.stackSave(),
      o = G(t),
      d = L_(a);
    (r._pencil_text_style_set_font_families(_, o, t.length, d, p.fontFamilies.length),
      r.stackRestore(l));
  }
  if (
    (p.fontSize != null && r._pencil_text_style_set_font_size(_, p.fontSize),
    p.fontStyle &&
      r._pencil_text_style_set_font_style(
        _,
        p.fontStyle.weight ?? ve.Normal,
        p.fontStyle.width ?? be.Normal,
        p.fontStyle.slant ?? me.Upright,
      ),
    p.letterSpacing != null && r._pencil_text_style_set_letter_spacing(_, p.letterSpacing),
    p.wordSpacing != null && r._pencil_text_style_set_word_spacing(_, p.wordSpacing),
    p.heightMultiplier != null && r._pencil_text_style_set_height(_, p.heightMultiplier),
    p.halfLeading != null && r._pencil_text_style_set_half_leading(_, p.halfLeading ? 1 : 0),
    p.decoration != null && r._pencil_text_style_set_decoration(_, p.decoration),
    p.decorationStyle != null && r._pencil_text_style_set_decoration_style(_, p.decorationStyle),
    p.decorationThickness != null &&
      r._pencil_text_style_set_decoration_thickness(_, p.decorationThickness),
    p.decorationColor &&
      r._pencil_text_style_set_decoration_color(
        _,
        p.decorationColor[0],
        p.decorationColor[1],
        p.decorationColor[2],
        p.decorationColor[3],
      ),
    p.textBaseline != null && r._pencil_text_style_set_text_baseline(_, p.textBaseline),
    p.locale != null)
  ) {
    let t = D.encode(p.locale),
      a = r.stackSave(),
      l = G(t);
    (r._pencil_text_style_set_locale(_, l, t.length), r.stackRestore(a));
  }
  if (p.shadows)
    for (let t of p.shadows) {
      let a = t.color ?? [0, 0, 0, 1],
        l = t.offset ?? [0, 0];
      r._pencil_text_style_add_shadow(_, a[0], a[1], a[2], a[3], l[0], l[1], t.blurRadius ?? 0);
    }
  if (p.fontFeatures)
    for (let t of p.fontFeatures) {
      let a = D.encode(t.name),
        l = r.stackSave(),
        o = G(a);
      (r._pencil_text_style_add_font_feature(_, o, a.length, t.value), r.stackRestore(l));
    }
  if (p.fontVariations && p.fontVariations.length > 0) {
    let t = p.fontVariations.length,
      a = new Uint8Array(t * 4),
      l = new Float32Array(t);
    for (let b = 0; b < t; b++) {
      let k = D.encode(p.fontVariations[b].axis);
      ((a[b * 4] = k[0] ?? 0),
        (a[b * 4 + 1] = k[1] ?? 0),
        (a[b * 4 + 2] = k[2] ?? 0),
        (a[b * 4 + 3] = k[3] ?? 0),
        (l[b] = p.fontVariations[b].value));
    }
    let o = r.stackSave(),
      d = G(a),
      m = x(l);
    (r._pencil_text_style_set_font_variations(_, d, m, t), r.stackRestore(o));
  }
  return _;
}
function qd(p, _) {
  let t = _.fontStyle ?? {},
    a = t.weight ?? ve.Normal,
    l = t.width ?? be.Normal,
    o = t.slant ?? me.Upright,
    d = _.fontFamilies ?? [],
    m = d.length > 0 ? R_(d) : void 0,
    b = r.stackSave(),
    k = m ? G(m.buf) : 0,
    P = m ? L_(m.lengths) : 0;
  (r._pencil_paragraph_style_set_strut_style(
    p,
    (_.strutEnabled ?? !1) ? 1 : 0,
    (_.forceStrutHeight ?? !1) ? 1 : 0,
    k,
    m ? m.buf.length : 0,
    P,
    d.length,
    a,
    l,
    o,
    _.fontSize ?? -1,
    _.heightMultiplier ?? -1,
    (_.halfLeading ?? !1) ? 1 : 0,
    _.leading ?? 0,
  ),
    r.stackRestore(b));
}
function Qd(p) {
  let _ = r._pencil_paragraph_style_make();
  if (p.textStyle) {
    let t = Rt(p.textStyle);
    (r._pencil_paragraph_style_set_text_style(_, t), r._pencil_text_style_dispose(t));
  }
  if (
    (p.textAlign != null && r._pencil_paragraph_style_set_text_align(_, p.textAlign),
    p.textDirection != null && r._pencil_paragraph_style_set_text_direction(_, p.textDirection),
    p.maxLines != null && r._pencil_paragraph_style_set_max_lines(_, p.maxLines),
    p.ellipsis != null)
  ) {
    let t = D.encode(p.ellipsis),
      a = r.stackSave(),
      l = G(t);
    (r._pencil_paragraph_style_set_ellipsis(_, l, t.length), r.stackRestore(a));
  }
  return (
    p.heightMultiplier != null && r._pencil_paragraph_style_set_height(_, p.heightMultiplier),
    p.textHeightBehavior != null &&
      r._pencil_paragraph_style_set_text_height_behavior(_, p.textHeightBehavior),
    p.disableHinting && r._pencil_paragraph_style_turn_hinting_off(_),
    p.replaceTabCharacters != null &&
      r._pencil_paragraph_style_set_replace_tab_characters(_, p.replaceTabCharacters ? 1 : 0),
    p.applyRoundingHack != null &&
      r._pencil_paragraph_style_set_apply_rounding_hack(_, p.applyRoundingHack ? 1 : 0),
    p.strutStyle && qd(_, p.strutStyle),
    _
  );
}
var Xe = class {
    constructor(_) {
      this.ptr = _;
    }
    layout(_) {
      r._pencil_paragraph_layout(this.ptr, _);
    }
    paint(_, t, a) {
      r._pencil_paragraph_paint(this.ptr, _.ptr, t, a);
    }
    getMaxWidth() {
      return r._pencil_paragraph_get_max_width(this.ptr);
    }
    getHeight() {
      return r._pencil_paragraph_get_height(this.ptr);
    }
    getMinIntrinsicWidth() {
      return r._pencil_paragraph_get_min_intrinsic_width(this.ptr);
    }
    getMaxIntrinsicWidth() {
      return r._pencil_paragraph_get_max_intrinsic_width(this.ptr);
    }
    getAlphabeticBaseline() {
      return r._pencil_paragraph_get_alphabetic_baseline(this.ptr);
    }
    getIdeographicBaseline() {
      return r._pencil_paragraph_get_ideographic_baseline(this.ptr);
    }
    getNumberOfLines() {
      return r._pencil_paragraph_get_line_count(this.ptr);
    }
    didExceedMaxLines() {
      return r._pencil_paragraph_did_exceed_max_lines(this.ptr) !== 0;
    }
    getGlyphPositionAtCoordinate(_, t) {
      let a = A;
      r._pencil_paragraph_get_glyph_position_at_coord(this.ptr, _, t, a);
      let l = a >>> 2;
      return { position: r.HEAP32[l], affinity: r.HEAP32[l + 1] };
    }
    getLineMetricsAt(_) {
      let t = A;
      if (!r._pencil_paragraph_get_line_metric_at(this.ptr, _, t)) return;
      let l = t >>> 2;
      return {
        startIndex: r.HEAP32[l],
        endIndex: r.HEAP32[l + 1],
        endExcludingWhitespaces: r.HEAP32[l + 2],
        endIncludingNewline: r.HEAP32[l + 3],
        hardBreak: r.HEAP32[l + 4] !== 0,
        ascent: r.HEAPF32[l + 5],
        descent: r.HEAPF32[l + 6],
        height: r.HEAPF32[l + 7],
        width: r.HEAPF32[l + 8],
        left: r.HEAPF32[l + 9],
        baseline: r.HEAPF32[l + 10],
        lineNumber: r.HEAP32[l + 11],
      };
    }
    getLineMetrics() {
      let _ = r._pencil_paragraph_get_line_count(this.ptr);
      if (_ === 0) return [];
      let t = [];
      for (let a = 0; a < _; a++) {
        let l = this.getLineMetricsAt(a);
        l && t.push(l);
      }
      return t;
    }
    getLongestLine() {
      return r._pencil_paragraph_get_longest_line(this.ptr);
    }
    getRectsForRange(_, t, a, l) {
      let o = A,
        d = r._pencil_paragraph_get_rects_for_range(this.ptr, _, t, a, l, o) >>> 0,
        m = r.HEAP32[o >>> 2];
      if (!d || m === 0) return new Float32Array(0);
      let b = m * 5,
        k = new Float32Array(r.HEAPF32.subarray(d >>> 2, (d >>> 2) + b));
      return (r._free(d), k);
    }
    getWordBoundary(_) {
      let t = A;
      r._pencil_paragraph_get_word_boundary(this.ptr, _, t);
      let a = t >>> 2;
      return { start: r.HEAP32[a], end: r.HEAP32[a + 1] };
    }
    getLineNumberAt(_) {
      return r._pencil_paragraph_get_line_number_at(this.ptr, _);
    }
    getRectsForPlaceholders() {
      let _ = A,
        t = r._pencil_paragraph_get_rects_for_placeholders(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2];
      if (!t || a === 0) return new Float32Array(0);
      let l = a * 5,
        o = new Float32Array(r.HEAPF32.subarray(t >>> 2, (t >>> 2) + l));
      return (r._free(t), o);
    }
    getGlyphInfoAt(_) {
      let t = A;
      if (!r._pencil_paragraph_get_glyph_info_at(this.ptr, _, t)) return;
      let l = t >>> 2;
      return {
        graphemeLayoutBounds: new Float32Array(r.HEAPF32.subarray(l, l + 4)),
        graphemeClusterTextRange: { start: r.HEAP32[l + 4], end: r.HEAP32[l + 5] },
        direction: r.HEAP32[l + 6],
        isEllipsis: r.HEAP32[l + 7] !== 0,
      };
    }
    getClosestGlyphInfoAtCoordinate(_, t) {
      let a = A;
      if (!r._pencil_paragraph_get_closest_glyph_info_at_coord(this.ptr, _, t, a)) return;
      let o = a >>> 2;
      return {
        graphemeLayoutBounds: new Float32Array(r.HEAPF32.subarray(o, o + 4)),
        graphemeClusterTextRange: { start: r.HEAP32[o + 4], end: r.HEAP32[o + 5] },
        direction: r.HEAP32[o + 6],
        isEllipsis: r.HEAP32[o + 7] !== 0,
      };
    }
    getPath() {
      let _ = r._pencil_paragraph_get_path(this.ptr);
      return new ne(_);
    }
    unresolvedCodepoints() {
      let _ = A,
        t = r._pencil_paragraph_get_unresolved_codepoints(this.ptr, _);
      if (t === 0) return [];
      let a = r.HEAPU32[_ >>> 2],
        l = a >>> 2,
        o = Array.from(r.HEAPU32.subarray(l, l + t));
      return (r._free(a), o);
    }
    delete() {
      this.ptr && (r._pencil_paragraph_dispose(this.ptr), (this.ptr = 0));
    }
  },
  Mt = class p {
    constructor(_) {
      this.ptr = _;
    }
    static MakeFromFontCollection(_, t, a) {
      let l = Qd(_),
        o = r._pencil_paragraph_builder_make(l, t.ptr, a ? a.ptr : 0);
      return (r._pencil_paragraph_style_dispose(l), new p(o));
    }
    pushStyle(_) {
      let t = Rt(_);
      (r._pencil_paragraph_builder_push_style(this.ptr, t), r._pencil_text_style_dispose(t));
    }
    pushPaintStyle(_, t, a) {
      let l = Rt(_);
      (r._pencil_paragraph_builder_push_paint_style(this.ptr, l, t.ptr, a.ptr),
        r._pencil_text_style_dispose(l));
    }
    pop() {
      r._pencil_paragraph_builder_pop(this.ptr);
    }
    addText(_) {
      let t = D.encode(_),
        a = t.length,
        l = r._malloc(a);
      (r.HEAPU8.set(t, l), r._pencil_paragraph_builder_add_text(this.ptr, l, a), r._free(l));
    }
    addPlaceholder(_, t, a, l, o) {
      r._pencil_paragraph_builder_add_placeholder(this.ptr, _, t, a, l, o);
    }
    build() {
      let _ = r._pencil_paragraph_builder_build(this.ptr);
      return new Xe(_);
    }
    reset() {
      r._pencil_paragraph_builder_reset(this.ptr);
    }
    getText() {
      let _ = A,
        t = r._pencil_paragraph_builder_get_text(this.ptr, _) >>> 0,
        a = r.HEAP32[_ >>> 2],
        l = Te.decode(r.HEAPU8.subarray(t, t + a));
      return (r._free(t), l);
    }
    delete() {
      this.ptr && (r._pencil_paragraph_builder_dispose(this.ptr), (this.ptr = 0));
    }
  },
  ke = class {
    constructor(_) {
      ((this._glHandle = 0), (this.ptr = _));
    }
    clear(_, t, a, l) {
      typeof _ == "number"
        ? r._pencil_canvas_clear(this.ptr, _, t ?? 0, a ?? 0, l ?? 1)
        : r._pencil_canvas_clear(this.ptr, _[0], _[1], _[2], _[3]);
    }
    drawColor(_, t = pe.SrcOver) {
      r._pencil_canvas_draw_color4f(this.ptr, _[0], _[1], _[2], _.length > 3 ? _[3] : 1, t);
    }
    drawColorInt(_, t = pe.SrcOver) {
      r._pencil_canvas_draw_color_int(this.ptr, _, t);
    }
    drawPaint(_) {
      r._pencil_canvas_draw_paint(this.ptr, _.ptr);
    }
    drawRect(_, t) {
      let a = A,
        l = a >>> 2;
      (r.HEAPF32.set(_, l), r._pencil_canvas_draw_rect_array(this.ptr, a, t.ptr));
    }
    drawRect4f(_, t, a, l, o) {
      r._pencil_canvas_draw_rect(this.ptr, _, t, a, l, o.ptr);
    }
    drawRRect(_, t) {
      let a = A;
      (r.HEAPF32.set(_, a >>> 2), r._pencil_canvas_draw_rrect(this.ptr, a, t.ptr));
    }
    drawCircle(_, t, a, l) {
      r._pencil_canvas_draw_circle(this.ptr, _, t, a, l.ptr);
    }
    drawOval(_, t) {
      let a = A,
        l = a >>> 2;
      (r.HEAPF32.set(_, l), r._pencil_canvas_draw_oval(this.ptr, a, t.ptr));
    }
    drawLine(_, t, a, l, o) {
      r._pencil_canvas_draw_line(this.ptr, _, t, a, l, o.ptr);
    }
    drawPath(_, t) {
      r._pencil_canvas_draw_path(this.ptr, _.ptr, t.ptr);
    }
    drawVertices(_, t, a) {
      r._pencil_canvas_draw_vertices(this.ptr, _.ptr, t, a.ptr);
    }
    drawImage(_, t, a, l = void 0, o = N.Nearest, d = V.None) {
      r._pencil_canvas_draw_image(this.ptr, _.ptr, t, a, o, d, l ? l.ptr : 0);
    }
    drawImageRect(_, t, a, l = void 0, o = !1, d = N.Linear, m = V.None) {
      r._pencil_canvas_draw_image_rect(
        this.ptr,
        _.ptr,
        t[0],
        t[1],
        t[2],
        t[3],
        a[0],
        a[1],
        a[2],
        a[3],
        d,
        m,
        o ? 1 : 0,
        l ? l.ptr : 0,
      );
    }
    drawImageNine(_, t, a, l, o = void 0) {
      r._pencil_canvas_draw_image_nine(
        this.ptr,
        _.ptr,
        t[0] | 0,
        t[1] | 0,
        t[2] | 0,
        t[3] | 0,
        a[0],
        a[1],
        a[2],
        a[3],
        l,
        o ? o.ptr : 0,
      );
    }
    drawImageCubic(_, t, a, l, o, d = void 0) {
      r._pencil_canvas_draw_image_cubic(this.ptr, _.ptr, t, a, l, o, d ? d.ptr : 0);
    }
    drawImageRectCubic(_, t, a, l, o, d = void 0) {
      r._pencil_canvas_draw_image_rect_cubic(
        this.ptr,
        _.ptr,
        t[0],
        t[1],
        t[2],
        t[3],
        a[0],
        a[1],
        a[2],
        a[3],
        l,
        o,
        d ? d.ptr : 0,
      );
    }
    writePixels(_, t, a, l, o, d = X.Unpremul, m = E.RGBA_8888, b = O.SRGB) {
      let k = _.length,
        P = r._malloc(k);
      r.HEAPU8.set(_, P);
      let T = (k / a) | 0,
        B = r._pencil_canvas_write_pixels(this.ptr, P, T, t, a, m, d, b, l, o);
      return (r._free(P), B !== 0);
    }
    makeSurface(_) {
      return ae.MakeSurfaceWithInfo(_);
    }
    drawParagraph(_, t, a) {
      r._pencil_canvas_draw_paragraph(this.ptr, _.ptr, t, a);
    }
    drawArc(_, t, a, l, o) {
      let d = A,
        m = d >>> 2;
      (r.HEAPF32.set(_, m), r._pencil_canvas_draw_arc(this.ptr, d, t, a, l ? 1 : 0, o.ptr));
    }
    drawDRRect(_, t, a) {
      let l = A,
        o = l >>> 2;
      (r.HEAPF32.set(_, o),
        r.HEAPF32.set(t, o + 12),
        r._pencil_canvas_draw_drrect(this.ptr, l, l + 48, a.ptr));
    }
    drawPoints(_, t, a) {
      let l = r.stackSave(),
        o = x(t);
      (r._pencil_canvas_draw_points(this.ptr, _, o, t.length / 2, a.ptr), r.stackRestore(l));
    }
    quickReject(_) {
      let t = A,
        a = t >>> 2;
      return (r.HEAPF32.set(_, a), r._pencil_canvas_quick_reject(this.ptr, t) !== 0);
    }
    drawText(_, t, a, l, o) {
      let d = D.encode(_),
        m = r.stackSave(),
        b = G(d);
      (r._pencil_canvas_draw_simple_text(this.ptr, b, d.length, Q.UTF8, t, a, o.ptr, l.ptr),
        r.stackRestore(m));
    }
    drawGlyphs(_, t, a, l, o, d) {
      let m = _.length,
        b = r.stackSave(),
        k = r.stackAlloc(m * 2);
      r.HEAPU16.set(_, k >>> 1);
      let P = x(t);
      (r._pencil_canvas_draw_glyphs(this.ptr, k, m, P, a, l, o.ptr, d.ptr), r.stackRestore(b));
    }
    drawTextBlob(_, t, a, l) {
      r._pencil_canvas_draw_text_blob(this.ptr, _.ptr, t, a, l.ptr);
    }
    drawPicture(_) {
      r._pencil_canvas_draw_picture(this.ptr, _.ptr);
    }
    drawPatch(_, t = void 0, a = void 0, l = pe.Modulate, o) {
      let d = r.stackSave(),
        m = x(_),
        b = 0;
      t && ((b = r.stackAlloc(t.length * 4)), r.HEAPU32.set(t, b >>> 2));
      let k = 0;
      (a && (k = x(a)),
        r._pencil_canvas_draw_patch(this.ptr, m, b, k, l, o ? o.ptr : 0),
        r.stackRestore(d));
    }
    drawAtlas(_, t, a, l, o = pe.SrcOver, d = void 0, m) {
      let b = (a.length / 4) | 0,
        k = r.stackSave(),
        P = x(a),
        T = x(t),
        B = 0;
      d && ((B = r.stackAlloc(d.length * 4)), r.HEAPU32.set(d, B >>> 2));
      let ce = m?.filter ?? N.Linear,
        ee = m?.mipmap ?? V.None;
      (r._pencil_canvas_draw_atlas(this.ptr, _.ptr, P, T, B, b, o, ce, ee, l.ptr), r.stackRestore(k));
    }
    drawShadow(_, t, a, l, o, d, m) {
      r._pencil_canvas_draw_shadow(
        this.ptr,
        _.ptr,
        t[0],
        t[1],
        t[2],
        a[0],
        a[1],
        a[2],
        l,
        o[0],
        o[1],
        o[2],
        o[3],
        d[0],
        d[1],
        d[2],
        d[3],
        m,
      );
    }
    save() {
      return r._pencil_canvas_save(this.ptr);
    }
    saveLayer(_ = void 0, t = void 0, a = void 0, l = 0, o = Fe.Clamp) {
      if (a != null || l !== 0 || o !== Fe.Clamp) {
        let d = 0;
        if (t != null && t.length > 0) {
          let m = A,
            b = m >>> 2;
          (r.HEAPF32.set(t, b), (d = m));
        }
        return r._pencil_canvas_save_layer_rec(this.ptr, d, _ ? _.ptr : 0, a ? a.ptr : 0, l, o);
      }
      return t != null
        ? r._pencil_canvas_save_layer(this.ptr, t[0], t[1], t[2], t[3], _ ? _.ptr : 0)
        : r._pencil_canvas_save_layer_paint_only(this.ptr, _ ? _.ptr : 0);
    }
    restore() {
      r._pencil_canvas_restore(this.ptr);
    }
    getSaveCount() {
      return r._pencil_canvas_get_save_count(this.ptr);
    }
    restoreToCount(_) {
      r._pencil_canvas_restore_to_count(this.ptr, _);
    }
    translate(_, t) {
      r._pencil_canvas_translate(this.ptr, _, t);
    }
    scale(_, t) {
      r._pencil_canvas_scale(this.ptr, _, t);
    }
    rotate(_, t = 0, a = 0) {
      r._pencil_canvas_rotate(this.ptr, _, t, a);
    }
    skew(_, t) {
      r._pencil_canvas_skew(this.ptr, _, t);
    }
    concat(_) {
      let t = _.length;
      if (t !== 9 && t !== 16) throw new Error(`concat: expected 9 or 16 floats, got ${t}`);
      let a = A;
      (r.HEAPF32.set(_, a >>> 2),
        t === 9 ? r._pencil_canvas_concat_3x3(this.ptr, a) : r._pencil_canvas_concat_4x4(this.ptr, a));
    }
    resetMatrix() {
      r._pencil_canvas_reset_matrix(this.ptr);
    }
    clipRect(_, t = ge.Intersect, a = !1) {
      let l = A,
        o = l >>> 2;
      (r.HEAPF32.set(_, o), r._pencil_canvas_clip_rect(this.ptr, l, t, a ? 1 : 0));
    }
    clipRRect(_, t = ge.Intersect, a = !1) {
      let l = A;
      (r.HEAPF32.set(_, l >>> 2), r._pencil_canvas_clip_rrect(this.ptr, l, t, a ? 1 : 0));
    }
    clipPath(_, t = ge.Intersect, a = !1) {
      r._pencil_canvas_clip_path(this.ptr, _.ptr, t, a ? 1 : 0);
    }
    readPixels(_, t, a, l) {
      let o = a.colorSpace ?? O.SRGB,
        d = A,
        m =
          r._pencil_canvas_read_pixels(
            this.ptr,
            _,
            t,
            a.width,
            a.height,
            a.colorType,
            a.alphaType,
            o,
            d,
          ) >>> 0;
      if (!m) return;
      let b = r.HEAP32[d >>> 2],
        k = r.HEAPU8.subarray(m, m + b);
      return (l ? l.set(k) : (l = new Uint8Array(k)), r._free(m), l);
    }
    getTotalMatrix() {
      let _ = A;
      r._pencil_canvas_get_total_matrix(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 9));
    }
    getLocalToDevice() {
      let _ = A;
      r._pencil_canvas_get_local_to_device(this.ptr, _);
      let t = _ >>> 2;
      return new Float32Array(r.HEAPF32.subarray(t, t + 16));
    }
    getDeviceClipBounds() {
      let _ = A;
      r._pencil_canvas_get_device_clip_bounds(this.ptr, _);
      let t = _ >>> 2,
        a = new Int32Array(4);
      return (
        (a[0] = r.HEAP32[t]),
        (a[1] = r.HEAP32[t + 1]),
        (a[2] = r.HEAP32[t + 2]),
        (a[3] = r.HEAP32[t + 3]),
        a
      );
    }
    getSurface() {
      let _ = r._pencil_canvas_get_surface(this.ptr);
      if (!_) return;
      let t = new ae(_);
      return ((t._glHandle = this._glHandle), t);
    }
  },
  qe = class {
    constructor(_, t = 0) {
      ((this.ptr = _), (this._glHandle = t));
    }
    _bind() {
      this._glHandle && r.GL.makeContextCurrent(this._glHandle);
    }
    get gl() {
      if (this._glHandle) return r.GL.contexts[this._glHandle]?.GLctx;
    }
    setResourceCacheLimitBytes(_) {
      (this._bind(), r._pencil_gr_context_set_resource_cache_limit(this.ptr, _));
    }
    getResourceCacheLimitBytes() {
      return (this._bind(), r._pencil_gr_context_get_resource_cache_limit(this.ptr) >>> 0);
    }
    getResourceCacheUsage() {
      this._bind();
      let _ = A;
      r._pencil_gr_context_get_resource_cache_usage(this.ptr, _);
      let t = _ >>> 2;
      return { count: r.HEAP32[t], bytes: r.HEAP32[t + 1] >>> 0 };
    }
    getResourceCacheUsageBytes() {
      return this.getResourceCacheUsage().bytes;
    }
    getResourceCachePurgeableBytes() {
      return (this._bind(), r._pencil_gr_context_get_resource_cache_purgeable_bytes(this.ptr) >>> 0);
    }
    freeGpuResources() {
      (this._bind(), r._pencil_gr_context_free_gpu_resources(this.ptr));
    }
    purgeUnlockedResources(_ = !1) {
      (this._bind(), r._pencil_gr_context_purge_unlocked_resources(this.ptr, _ ? 1 : 0));
    }
    performDeferredCleanup(_, t = !1) {
      (this._bind(), r._pencil_gr_context_perform_deferred_cleanup(this.ptr, _, t ? 1 : 0));
    }
    flush() {
      (this._bind(), r._pencil_gr_context_flush(this.ptr));
    }
    submit(_ = !1) {
      (this._bind(), r._pencil_gr_context_submit(this.ptr, _ ? 1 : 0));
    }
    flushAndSubmit(_ = !1) {
      (this._bind(), r._pencil_gr_context_flush_and_submit(this.ptr, _ ? 1 : 0));
    }
    abandonContext() {
      (this._bind(), r._pencil_gr_context_abandon(this.ptr));
    }
    isAbandoned() {
      return r._pencil_gr_context_is_abandoned(this.ptr) !== 0;
    }
    maxTextureSize() {
      return r._pencil_gr_context_max_texture_size(this.ptr);
    }
    maxRenderTargetSize() {
      return r._pencil_gr_context_max_render_target_size(this.ptr);
    }
    resetContext(_ = Me.All) {
      (this._bind(), r._pencil_gr_context_reset_context(this.ptr, _));
    }
    adoptTexture(_, t) {
      this._bind();
      let a = r.GL.getNewId(r.GL.textures);
      ((r.GL.textures[a] = _), (_.name = a));
      let l = r._pencil_gr_context_adopt_texture(
        this.ptr,
        a,
        t.glFormat ?? Ue.RGBA8,
        t.width,
        t.height,
        t.mipmapped ? 1 : 0,
        t.colorType ?? E.RGBA_8888,
        t.alphaType ?? X.Unpremul,
        t.colorSpace ?? O.None,
        t.origin ?? Re.TopLeft,
      );
      if (!l) {
        r.GL.textures[a] = null;
        return;
      }
      return new ie(l);
    }
    releaseResourcesAndAbandonContext() {
      (this._bind(), r._pencil_gr_context_release_resources_and_abandon(this.ptr));
    }
    delete() {
      this.ptr && (this._bind(), r._pencil_gr_context_dispose(this.ptr), (this.ptr = 0));
    }
  },
  ae = class p {
    constructor(_) {
      ((this._glHandle = 0), (this.ptr = _));
    }
    _bind() {
      this._glHandle && r.GL.makeContextCurrent(this._glHandle);
    }
    static MakeSurface(_, t) {
      let a = r._pencil_surface_make_raster(_, t, E.RGBA_8888, X.Premul, O.SRGB);
      return a ? new p(a) : void 0;
    }
    static MakeSurfaceWithInfo(_) {
      let t = r._pencil_surface_make_raster(
        _.width,
        _.height,
        _.colorType ?? E.RGBA_8888,
        _.alphaType ?? X.Premul,
        _.colorSpace ?? O.SRGB,
      );
      return t ? new p(t) : void 0;
    }
    makeImageSnapshot(_) {
      this._bind();
      let t = 0;
      if (_ != null && _.length >= 4) {
        let l = A,
          o = l >>> 2;
        ((r.HEAP32[o] = _[0] | 0),
          (r.HEAP32[o + 1] = _[1] | 0),
          (r.HEAP32[o + 2] = _[2] | 0),
          (r.HEAP32[o + 3] = _[3] | 0),
          (t = l));
      }
      let a = r._pencil_surface_make_image_snapshot(this.ptr, t);
      return new ie(a);
    }
    draw(_, t, a, l = N.Nearest, o = V.None, d = void 0) {
      (this._bind(), r._pencil_surface_draw_to_canvas(this.ptr, _.ptr, t, a, l, o, d ? d.ptr : 0));
    }
    makeSurface(_, t = 0) {
      this._bind();
      let a = r._pencil_surface_make_compatible_surface(
        this.ptr,
        _.width,
        _.height,
        _.colorType ?? E.RGBA_8888,
        _.alphaType ?? X.Premul,
        _.colorSpace ?? O.SRGB,
        t,
      );
      if (!a) return;
      let l = new p(a);
      return ((l._glHandle = this._glHandle), l);
    }
    width() {
      return r._pencil_surface_width(this.ptr);
    }
    height() {
      return r._pencil_surface_height(this.ptr);
    }
    sampleCnt() {
      return r._pencil_surface_sample_cnt(this.ptr);
    }
    makeImageFromTexture(_, t) {
      this._bind();
      let a = r._pencil_surface_make_image_from_texture(
        this.ptr,
        _,
        t.width,
        t.height,
        t.colorType ?? E.RGBA_8888,
        t.alphaType ?? X.Unpremul,
      );
      return a ? new ie(a) : void 0;
    }
    imageInfo() {
      let _ = A;
      r._pencil_surface_image_info(this.ptr, _);
      let t = _ >>> 2;
      return {
        width: r.HEAP32[t],
        height: r.HEAP32[t + 1],
        colorType: r.HEAP32[t + 2],
        alphaType: r.HEAP32[t + 3],
        colorSpace: r.HEAP32[t + 4],
      };
    }
    flush() {
      (this._bind(), r._pencil_surface_flush(this.ptr));
    }
    getCanvas() {
      this._bind();
      let _ = new ke(r._pencil_surface_get_canvas(this.ptr));
      return ((_._glHandle = this._glHandle), _);
    }
    delete() {
      this.ptr && (this._bind(), r._pencil_surface_dispose(this.ptr), (this.ptr = 0));
    }
  };
function Ed(p) {
  r.GL.makeContextCurrent(p);
  let _ = r._pencil_make_webgl_gr_context();
  return _ ? new qe(_, p) : void 0;
}
function $d(p, _, t, a = O.SRGB, l = 0, o = 8) {
  let d = p._glHandle || (r.GL.currentContext ? r.GL.currentContext.handle : 0);
  d && r.GL.makeContextCurrent(d);
  let m = r._pencil_make_onscreen_gl_surface(p.ptr, _, t, a, l, o);
  if (!m) return;
  let b = new ae(m);
  return ((b._glHandle = d), b);
}
function Jd(p, _) {
  return ae.MakeSurface(p, _);
}
function Yd(p, _, t = 0) {
  p._glHandle && r.GL.makeContextCurrent(p._glHandle);
  let a = r._pencil_surface_make_render_target(
    p.ptr,
    _.width,
    _.height,
    _.colorType ?? E.RGBA_8888,
    _.alphaType ?? X.Premul,
    _.colorSpace ?? O.SRGB,
    t,
  );
  if (!a) return;
  let l = new ae(a);
  return ((l._glHandle = p._glHandle), l);
}
function G_(p, _) {
  let t = {
    majorVersion: 2,
    alpha: !0,
    depth: !0,
    stencil: !0,
    antialias: !1,
    premultipliedAlpha: !0,
    preserveDrawingBuffer: !1,
    enableExtensionsByDefault: !0,
    failIfMajorPerformanceCaveat: !1,
  };
  if (_) for (let l in _) Object.prototype.hasOwnProperty.call(_, l) && (t[l] = _[l]);
  let a = r.GL.createContext(p, t);
  return a
    ? (r.GL.makeContextCurrent(a),
      r.GL.currentContext.GLctx.getExtension("WEBGL_debug_renderer_info"),
      a)
    : 0;
}
function Kd(p) {
  return !!r.GL.makeContextCurrent(p);
}
function Zd(p) {
  r.GL.deleteContext(p);
}
async function eh(p) {
  let _ = new AbortController();
  return (
    (r = await x_({
      wasmBinary: p?.wasmBinary,
      locateFile: p?.locateFile,
      onAbort: (t) => {
        let a = "pencil-wasm aborted";
        (t != null && t !== "" && (a = `pencil-wasm aborted: ${String(t)}`), _.abort(new Error(a)));
      },
    })),
    (A = r._malloc(256)),
    (r.pencilWriteStream = Xd),
    {
      abortSignal: _.signal,
      Surface: ae,
      Canvas: ke,
      Paint: ht,
      Path: ne,
      PathBuilder: gt,
      Shader: oe,
      ImageFilter: mt,
      ColorFilter: we,
      Vertices: kt,
      ContourMeasure: Ne,
      ContourMeasureIter: yt,
      Image: ie,
      Images: At,
      RuntimeEffect: Pt,
      PDFDocument: Ft,
      FontMgr: Tt,
      Typeface: ze,
      Font: Bt,
      TextBlob: Ht,
      Picture: Ve,
      PictureRecorder: xt,
      MaskFilter: vt,
      Blender: We,
      SkUnicodeImpl: Ct,
      TypefaceFontProvider: Gt,
      FontCollection: Lt,
      ParagraphBuilder: Mt,
      Paragraph: Xe,
      PathEffect: bt,
      GrDirectContext: qe,
      XYWHRect: Nd,
      LTRBRect: zd,
      RRectXY: Vd,
      PaintStyle: et,
      StrokeCap: Ge,
      StrokeJoin: Le,
      TileMode: Fe,
      SurfaceOrigin: Re,
      GLBackendState: Me,
      GLTextureFormat: Ue,
      ClipOp: ge,
      VertexMode: at,
      PointMode: ct,
      PathOp: lt,
      FillType: st,
      BlendMode: pe,
      BlurStyle: tt,
      FilterMode: N,
      MipmapMode: V,
      ImageFormat: Ie,
      TextAlign: pt,
      TextDirection: ot,
      TextEncoding: Q,
      FontSlant: me,
      FontWeight: ve,
      FontWidth: be,
      FontEdging: nt,
      FontHinting: it,
      ColorType: E,
      AlphaType: X,
      ColorSpace: O,
      ColorChannel: _t,
      Path1DEffectStyle: rt,
      PathVerb: ft,
      SaveLayerFlag: ut,
      SkSLVersion: De,
      createWebGLContext: G_,
      setCurrentContext: Kd,
      deleteContext: Zd,
      GetWebGLContext: G_,
      MakeWebGLContext: Ed,
      MakeOnScreenGLSurface: $d,
      MakeSurface: Jd,
      MakeRenderTarget: Yd,
    }
  );
}
export {
  je as AddPathMode,
  X as AlphaType,
  dt as BitDepth,
  pe as BlendMode,
  We as Blender,
  tt as BlurStyle,
  ke as Canvas,
  ge as ClipOp,
  _t as ColorChannel,
  we as ColorFilter,
  O as ColorSpace,
  E as ColorType,
  Ne as ContourMeasure,
  yt as ContourMeasureIter,
  st as FillType,
  N as FilterMode,
  Bt as Font,
  Lt as FontCollection,
  nt as FontEdging,
  it as FontHinting,
  Tt as FontMgr,
  me as FontSlant,
  ve as FontWeight,
  be as FontWidth,
  Me as GLBackendState,
  Ue as GLTextureFormat,
  G_ as GetWebGLContext,
  qe as GrDirectContext,
  mt as ImageFilter,
  Ie as ImageFormat,
  zd as LTRBRect,
  $d as MakeOnScreenGLSurface,
  Yd as MakeRenderTarget,
  Jd as MakeSurface,
  Ed as MakeWebGLContext,
  vt as MaskFilter,
  V as MipmapMode,
  Ft as PDFDocument,
  ht as Paint,
  et as PaintStyle,
  Xe as Paragraph,
  Mt as ParagraphBuilder,
  ne as Path,
  rt as Path1DEffectStyle,
  gt as PathBuilder,
  se as PathDirection,
  bt as PathEffect,
  lt as PathOp,
  ft as PathVerb,
  Ve as Picture,
  xt as PictureRecorder,
  ct as PointMode,
  Vd as RRectXY,
  Pt as RuntimeEffect,
  ut as SaveLayerFlag,
  oe as Shader,
  ie as SkImage,
  At as SkImages,
  De as SkSLVersion,
  Ct as SkUnicodeImpl,
  Ge as StrokeCap,
  Le as StrokeJoin,
  ae as Surface,
  Re as SurfaceOrigin,
  pt as TextAlign,
  Ht as TextBlob,
  ot as TextDirection,
  Q as TextEncoding,
  Fe as TileMode,
  ze as Typeface,
  Gt as TypefaceFontProvider,
  at as VertexMode,
  kt as Vertices,
  Nd as XYWHRect,
  eh as default,
  Zd as deleteContext,
  Kd as setCurrentContext,
};
