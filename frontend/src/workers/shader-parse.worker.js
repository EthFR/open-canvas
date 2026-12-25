(() => {
  var g1 = Object.defineProperty;
  var Uo = (f, x) => {
    for (var r in x) g1(f, r, { get: x[r], enumerable: !0 });
  };
  function d1(f) {
    return f instanceof Error ? f.message : String(f);
  }
  function Bo(f, x) {
    let r = x;
    f.onmessage = (b) => {
      let k = b.data,
        _ = r[k.method];
      if (_ == null) {
        let O = { id: k.id, result: void 0, error: `Unknown worker method ${k.method}` };
        f.postMessage(O, []);
        return;
      }
      _.run(k.params).then(
        (O) => {
          let G = { id: k.id, result: O };
          f.postMessage(G, _.transferResult(O));
        },
        (O) => {
          let G = { id: k.id, result: void 0, error: d1(O) };
          f.postMessage(G, []);
        },
      );
    };
  }
  var ci = function (f) {
      var x = function (r) {
        return typeof r == "string"
          ? r
          : r == null
            ? ""
            : Array.isArray(r)
              ? r.map(x).join("")
              : r.type in f
                ? f[r.type](r)
                : "NO GENERATOR FOR ".concat(r.type) + r;
      };
      return x;
    },
    Go = function (f) {
      var x = function (r, b) {
        return r.reduce(function (k, _, O) {
          return k + f(_) + (O === r.length - 1 ? "" : f(b[O]));
        }, "");
      };
      return x;
    };
  var h1 = function (f) {
      return !!f?.type;
    },
    $1 = function (f) {
      return h1(f) || Array.isArray(f);
    },
    x1 = function (f, x, r, b, k) {
      return {
        node: f,
        parent: x,
        parentPath: r,
        key: b,
        index: k,
        stop: function () {
          this.stopped = !0;
        },
        skip: function () {
          this.skipped = !0;
        },
        remove: function () {
          this.removed = !0;
        },
        replaceWith: function (_) {
          this.replaced = _;
        },
        findParent: function (_) {
          return r && (_(r) ? r : r.findParent(_));
        },
      };
    },
    Ve = function (f, x) {
      var r = !1,
        b = function (k, _, O, G, V) {
          var j;
          if (!r) {
            var U = x[k.type],
              H = x1(k, _, O, G, V),
              re = _;
            if (U?.enter) {
              if ((U.enter(H), H.removed)) {
                if (!G || !_)
                  throw new Error(
                    "Asked to remove ".concat(k, " but no parent key was present in ").concat(_),
                  );
                return (typeof V == "number" ? re[G].splice(V, 1) : (re[G] = null), H);
              }
              if (H.replaced) {
                if (!G || !_)
                  throw new Error(
                    "Asked to remove ".concat(k, " but no parent key was present in ").concat(_),
                  );
                typeof V == "number" ? re[G].splice(V, 1, H.replaced) : (re[G] = H.replaced);
              }
              if (H.skipped) return H;
            }
            if (H.stopped) {
              r = !0;
              return;
            }
            if (H.replaced) {
              var Pe = H.replaced;
              b(Pe, _, O, G, V);
            } else
              (Object.entries(k)
                .filter(function (oe) {
                  var ce = oe[0],
                    fe = oe[1];
                  return $1(fe);
                })
                .forEach(function (oe) {
                  var ce = oe[0],
                    fe = oe[1];
                  if (Array.isArray(fe))
                    for (var z = 0, q = 0; z - q < fe.length && !r; z++) {
                      var I = fe[z - q],
                        F = b(I, k, H, ce, z - q);
                      F?.removed && (q += 1);
                    }
                  else r || b(fe, k, H, ce);
                }),
                r || (j = U?.exit) === null || j === void 0 || j.call(U, H));
          }
        };
      b(f);
    };
  var P1 = (function () {
      var f = function (x, r) {
        return (
          (f =
            Object.setPrototypeOf ||
            ({ __proto__: [] } instanceof Array &&
              function (b, k) {
                b.__proto__ = k;
              }) ||
            function (b, k) {
              for (var _ in k) Object.prototype.hasOwnProperty.call(k, _) && (b[_] = k[_]);
            }),
          f(x, r)
        );
      };
      return function (x, r) {
        if (typeof r != "function" && r !== null)
          throw new TypeError("Class extends value " + String(r) + " is not a constructor or null");
        f(x, r);
        function b() {
          this.constructor = x;
        }
        x.prototype = r === null ? Object.create(r) : ((b.prototype = r.prototype), new b());
      };
    })(),
    In = function () {
      return (
        (In =
          Object.assign ||
          function (f) {
            for (var x, r = 1, b = arguments.length; r < b; r++) {
              x = arguments[r];
              for (var k in x) Object.prototype.hasOwnProperty.call(x, k) && (f[k] = x[k]);
            }
            return f;
          }),
        In.apply(this, arguments)
      );
    },
    y1 = (function (f) {
      P1(x, f);
      function x(r, b, k) {
        var _ = f.call(this, k.format([{ source: b, text: r }])) || this;
        return ((_.location = k.location), (_.expected = k.expected), (_.found = k.found), _);
      }
      return x;
    })(Error);
  var m1 = "location",
    pi = function (f, x) {
      return (
        x === void 0 && (x = m1),
        function () {
          for (var r = [], b = 0; b < arguments.length; b++) r[b] = arguments[b];
          var k = r[0],
            _ = r[1];
          try {
            return f.parse(k, In({ grammarSource: x }, _));
          } catch (O) {
            throw O instanceof f.SyntaxError ? new y1(k, x, O) : O;
          }
        }
      );
    };
  var Gn = {};
  Uo(Gn, { SyntaxError: () => Ze, parse: () => _1 });
  var qo = function (f, x) {
    return (f || x) && !(f && x);
  };
  var jo = function (f, x, r) {
      if (r || arguments.length === 2)
        for (var b = 0, k = x.length, _; b < k; b++)
          (_ || !(b in x)) && (_ || (_ = Array.prototype.slice.call(x, 0, b)), (_[b] = x[b]));
      return f.concat(_ || Array.prototype.slice.call(x));
    },
    Is = "UNKNOWN TYPE",
    On = function (f, x) {
      return { declaration: x, references: [f] };
    },
    vi = function (f, x) {
      return f ? (x in f.types ? f : vi(f.parent, x)) : null;
    },
    Fn = function (f, x) {
      return vi(f, x) !== null;
    },
    Nn = function (f, x) {
      return f ? (x in f.bindings ? f : Nn(f.parent, x)) : null;
    },
    Yo = function (f) {
      var x = Is;
      return (
        "token" in f
          ? (x = f.token)
          : "identifier" in f && typeof f.identifier == "string"
            ? (x = f.identifier)
            : console.warn(x, f),
        x
      );
    },
    Wo = function (f) {
      return f
        .map(function (x) {
          return "[".concat(Yo(x.expression), "]");
        })
        .join("");
    },
    Ln = function (f) {
      var x,
        r = f.type === "function" ? f.prototype : f,
        b = r.header.returnType.specifier,
        k = b.quantifier || [],
        _ = ((x = r?.parameters) === null || x === void 0
          ? void 0
          : x.map(function (G) {
              var V = G.specifier,
                j = G.quantifier,
                U = V.quantifier || j || [];
              return "".concat(Yo(V.specifier)).concat(Wo(U));
            })) || ["void"],
        O = "".concat(b.specifier.token).concat(Wo(k));
      return [O, _, "".concat(O, ": ").concat(_.join(", "))];
    },
    A1 = function (f, x, r) {
      if (f === r[0]) return !0;
      var b = jo([x.returnType], x.parameterTypes, !0),
        k = jo([r[0]], r[1], !0);
      return b.length === 2 && qo(b[1] === "void", k[1] === "void")
        ? !1
        : b.length === k.length &&
            b.every(function (_, O) {
              return _ === k[O] || _ === Is || k[O] === Is;
            });
    },
    zo = function (f, x) {
      return Object.entries(x).reduce(
        function (r, b) {
          var k = b[0],
            _ = b[1];
          return r || (A1(k, _, f) ? _ : void 0);
        },
        void 0,
      );
    },
    Ho = function (f) {
      var x =
          f.args.length === 0
            ? ["void"]
            : f.args
                .filter(function (b) {
                  return b.literal !== ",";
                })
                .map(function () {
                  return Is;
                }),
        r = Is;
      return [r, x, "".concat(r, ": ").concat(x.join(", "))];
    },
    Os = function (f, x, r, b) {
      return { returnType: f, parameterTypes: x, declaration: b, references: [r] };
    },
    $r = function (f) {
      return f.parent ? $r(f.parent) : f;
    },
    Un = function (f, x) {
      return x in $r(f).functions;
    };
  var Ke = function () {
      return (
        (Ke =
          Object.assign ||
          function (f) {
            for (var x, r = 1, b = arguments.length; r < b; r++) {
              x = arguments[r];
              for (var k in x) Object.prototype.hasOwnProperty.call(x, k) && (f[k] = x[k]);
            }
            return f;
          }),
        Ke.apply(this, arguments)
      );
    },
    Xe = function (f, x, r) {
      if (r || arguments.length === 2)
        for (var b = 0, k = x.length, _; b < k; b++)
          (_ || !(b in x)) && (_ || (_ = Array.prototype.slice.call(x, 0, b)), (_[b] = x[b]));
      return f.concat(_ || Array.prototype.slice.call(x));
    };
  var Re = function (f, x) {
      return { partial: x === void 0 ? f : Ke({ type: f }, x) };
    },
    xr = function () {
      for (var f = [], x = 0; x < arguments.length; x++) f[x] = arguments[x];
      return f.flat().filter(function (r) {
        return r != null && r !== "" && r.length !== 0;
      });
    };
  var b1 = function (f) {
      return f.length > 1 ? f : f[0];
    },
    Vo = function () {
      for (var f = [], x = 0; x < arguments.length; x++) f[x] = arguments[x];
      return b1(xr(f));
    },
    Xo = function (f) {
      for (var x = [], r = 1; r < arguments.length; r++) x[r - 1] = arguments[r];
      return x.flat().reduce(function (b, k) {
        var _ = k[0],
          O = k[1];
        return { type: "binary", operator: _, left: b, right: O };
      }, f);
    },
    gi = {
      vertex: new Set([
        "gl_VertexID",
        "gl_InstanceID",
        "gl_DrawID",
        "gl_BaseVertex",
        "gl_BaseInstance",
        "gl_Position",
        "gl_PointSize",
        "gl_ClipDistance",
      ]),
      fragment: new Set([
        "gl_FragColor",
        "gl_FragData",
        "gl_FragCoord",
        "gl_FrontFacing",
        "gl_PointCoord",
        "gl_SampleID",
        "gl_SamplePosition",
        "gl_SampleMaskIn",
        "gl_ClipDistance",
        "gl_PrimitiveID",
        "gl_Layer",
        "gl_ViewportIndex",
        "gl_FragDepth",
        "gl_SampleMask",
      ]),
    },
    Ko = new Set([
      "abs",
      "acos",
      "acosh",
      "all",
      "any",
      "asin",
      "asinh",
      "atan",
      "atanh",
      "atomicAdd",
      "atomicAnd",
      "atomicCompSwap",
      "atomicCounter",
      "atomicCounterDecrement",
      "atomicCounterIncrement",
      "atomicExchange",
      "atomicMax",
      "atomicMin",
      "atomicOr",
      "atomicXor",
      "barrier",
      "bitCount",
      "bitfieldExtract",
      "bitfieldInsert",
      "bitfieldReverse",
      "ceil",
      "clamp",
      "cos",
      "cosh",
      "cross",
      "degrees",
      "determinant",
      "dFdx",
      "dFdxCoarse",
      "dFdxFine",
      "dFdy",
      "dFdyCoarse",
      "dFdyFine",
      "distance",
      "dot",
      "EmitStreamVertex",
      "EmitVertex",
      "EndPrimitive",
      "EndStreamPrimitive",
      "equal",
      "exp",
      "exp2",
      "faceforward",
      "findLSB",
      "findMSB",
      "floatBitsToInt",
      "floatBitsToUint",
      "floor",
      "fma",
      "fract",
      "frexp",
      "fwidth",
      "fwidthCoarse",
      "fwidthFine",
      "greaterThan",
      "greaterThanEqual",
      "groupMemoryBarrier",
      "imageAtomicAdd",
      "imageAtomicAnd",
      "imageAtomicCompSwap",
      "imageAtomicExchange",
      "imageAtomicMax",
      "imageAtomicMin",
      "imageAtomicOr",
      "imageAtomicXor",
      "imageLoad",
      "imageSamples",
      "imageSize",
      "imageStore",
      "imulExtended",
      "intBitsToFloat",
      "interpolateAtCentroid",
      "interpolateAtOffset",
      "interpolateAtSample",
      "inverse",
      "inversesqrt",
      "isinf",
      "isnan",
      "ldexp",
      "length",
      "lessThan",
      "lessThanEqual",
      "log",
      "log2",
      "matrixCompMult",
      "max",
      "memoryBarrier",
      "memoryBarrierAtomicCounter",
      "memoryBarrierBuffer",
      "memoryBarrierImage",
      "memoryBarrierShared",
      "min",
      "mix",
      "mod",
      "modf",
      "noise",
      "noise1",
      "noise2",
      "noise3",
      "noise4",
      "normalize",
      "not",
      "notEqual",
      "outerProduct",
      "packDouble2x32",
      "packHalf2x16",
      "packSnorm2x16",
      "packSnorm4x8",
      "packUnorm",
      "packUnorm2x16",
      "packUnorm4x8",
      "pow",
      "radians",
      "reflect",
      "refract",
      "round",
      "roundEven",
      "sign",
      "sin",
      "sinh",
      "smoothstep",
      "sqrt",
      "step",
      "tan",
      "tanh",
      "texelFetch",
      "texelFetchOffset",
      "texture",
      "textureGather",
      "textureGatherOffset",
      "textureGatherOffsets",
      "textureGrad",
      "textureGradOffset",
      "textureLod",
      "textureLodOffset",
      "textureOffset",
      "textureProj",
      "textureProjGrad",
      "textureProjGradOffset",
      "textureProjLod",
      "textureProjLodOffset",
      "textureProjOffset",
      "textureQueryLevels",
      "textureQueryLod",
      "textureSamples",
      "textureSize",
      "transpose",
      "trunc",
      "uaddCarry",
      "uintBitsToFloat",
      "umulExtended",
      "unpackDouble2x32",
      "unpackHalf2x16",
      "unpackSnorm2x16",
      "unpackSnorm4x8",
      "unpackUnorm",
      "unpackUnorm2x16",
      "unpackUnorm4x8",
      "usubBorrow",
      "texture2D",
      "textureCube",
    ]),
    Zo = function (f) {
      var x = function (z) {
          if (f.options.includeLocation) {
            var q = z || f.location(),
              I = q.start,
              F = q.end;
            return { start: I, end: F };
          }
        },
        r = function (z, q) {
          var I = Ke({ type: z }, q);
          return (f.options.includeLocation && (I.location = x()), I);
        },
        b = function (z, q, I) {
          var F = x(I);
          return Ke(Ke({ name: z, parent: q }, F ? { location: F } : !1), {
            bindings: {},
            types: {},
            functions: {},
          });
        },
        k = function (z) {
          if (f.options.failOnWarn) throw new Error(z);
          f.options.quiet || console.warn(z);
        },
        _ = function (z) {
          return (f.scopes.push(z), z);
        },
        O = function (z) {
          if (!z.parent) throw new Error("Popped bad scope ".concat(z, " at ").concat(f.text()));
          return z.parent;
        },
        G = function (z, q) {
          f.options.includeLocation &&
            (z.location ? (z.location.end = q) : console.error("No end location at ".concat(f.text())));
        },
        V = function (z, q, I) {
          var F,
            K = $r(z),
            se = Ho(I);
          if (!K.functions[q])
            (k('Encountered undeclared function: "'.concat(q, '" with signature "').concat(se[2], '"')),
              (K.functions[q] = ((F = {}), (F[se[2]] = Os(se[0], se[1], I)), F)));
          else {
            var xe = zo(se, K.functions[q]);
            xe
              ? xe.references.push(I)
              : (k(
                  'No matching overload for function: "'
                    .concat(q, '" with signature "')
                    .concat(se[2], '"'),
                ),
                (K.functions[q][se[2]] = Os(se[0], se[1], I)));
          }
        },
        j = function (z, q, I) {
          var F = $r(z),
            K = Ln(I);
          F.functions[q] || (F.functions[q] = {});
          var se = F.functions[q][K[2]];
          se
            ? (se.declaration
                ? k(
                    'Encountered duplicate function definition: "'
                      .concat(q, '" with signature "')
                      .concat(K[2], '"'),
                  )
                : (se.declaration = I),
              se.references.push(I))
            : ((F.functions[q][K[2]] = Os(K[0], K[1], I)), (F.functions[q][K[2]].declaration = I));
        },
        U = function (z, q, I) {
          var F = $r(z),
            K = Ln(I);
          F.functions[q] || (F.functions[q] = {});
          var se = F.functions[q][K[2]];
          se
            ? (k(
                'Encountered duplicate function prototype: "'
                  .concat(q, '" with signature "')
                  .concat(K[2], '"'),
              ),
              se.references.push(I))
            : (F.functions[q][K[2]] = Os(K[0], K[1], I));
        },
        H = function (z, q, I) {
          var F = vi(z, q);
          F
            ? F.types[q].references.push(I)
            : (k('Encountered undeclared type: "'.concat(q, '"')), (z.types[q] = { references: [I] }));
        },
        re = function (z, q, I) {
          q in z.types
            ? (z.types[q].declaration
                ? k('Encountered duplicate type declaration: "'.concat(q, '"'))
                : (k('Type "'.concat(q, '" was used before it was declared')),
                  (z.types[q].declaration = I)),
              z.types[q].references.push(I))
            : (z.types[q] = { declaration: I, references: [I] });
        },
        Pe = function (z, q) {
          var I,
            F =
              q.type === "fully_specified_type"
                ? (I = q?.specifier) === null || I === void 0
                  ? void 0
                  : I.specifier
                : q?.specifier;
          if (F.type === "type_name") {
            var K = F.identifier;
            H(z, K, F);
          } else if (F.type !== "struct" && F.type !== "keyword")
            throw (
              console.warn("Unknown specifier", F),
              new Error(
                "Unknown declarator specifier ".concat(
                  F?.type,
                  ". Please file a bug against @shaderfrog/glsl-parser and incldue your source grammar.",
                ),
              )
            );
        },
        oe = function (z) {
          for (var q = [], I = 1; I < arguments.length; I++) q[I - 1] = arguments[I];
          q.forEach(function (F) {
            var K = F[0],
              se = F[1],
              xe = z.bindings[K];
            xe
              ? (k('Encountered duplicate variable declaration: "'.concat(K, '"')),
                xe.references.unshift(se))
              : (z.bindings[K] = On(se, se));
          });
        },
        ce = function (z, q, I) {
          var F = Nn(z, q);
          F
            ? F.bindings[q].references.push(I)
            : ((!f.options.stage ||
                (f.options.stage === "vertex" && !gi.vertex.has(q)) ||
                (f.options.stage === "fragment" && !gi.fragment.has(q)) ||
                (f.options.stage === "either" && !gi.vertex.has(q) && !gi.fragment)) &&
                k('Encountered undefined variable: "'.concat(q, '"')),
              (z.bindings[q] = On(I)));
        },
        fe = function (z) {
          return z.reduce(function (q, I) {
            var F = "partial" in I ? I.partial : {};
            if (F.type === "case_label")
              return Xe(
                Xe([], q, !0),
                [r("switch_case", { statements: [], case: F.case, test: F.test, colon: F.colon })],
                !1,
              );
            if (F.type === "default_label")
              return Xe(
                Xe([], q, !0),
                [r("default_case", { statements: [], default: F.default, colon: F.colon })],
                !1,
              );
            if (q.length) {
              var K = q.slice(-1)[0];
              return Xe(
                Xe([], q.slice(0, -1), !0),
                [Ke(Ke({}, K), { statements: Xe(Xe([], K.statements, !0), [I], !1) })],
                !1,
              );
            } else throw new Error("A switch statement body must start with a case or default label");
          }, []);
        };
      return (
        (f.scope = b("global")),
        (f.scopes = [f.scope]),
        {
          getLocation: x,
          node: r,
          makeScope: b,
          warn: k,
          pushScope: _,
          popScope: O,
          setScopeEnd: G,
          createFunctionDefinition: j,
          addFunctionCallReference: V,
          createFunctionPrototype: U,
          groupCases: fe,
          addTypeReference: H,
          addTypeIfFound: Pe,
          createType: re,
          createBindings: oe,
          addOrCreateBindingReference: ce,
        }
      );
    };
  var k1 = "{";
  function E1(f, x) {
    function r() {
      this.constructor = f;
    }
    ((r.prototype = x.prototype), (f.prototype = new r()));
  }
  function Ze(f, x, r, b) {
    var k = Error.call(this, f);
    return (
      Object.setPrototypeOf && Object.setPrototypeOf(k, Ze.prototype),
      (k.expected = x),
      (k.found = r),
      (k.location = b),
      (k.name = "SyntaxError"),
      k
    );
  }
  E1(Ze, Error);
  function Bn(f, x, r) {
    return ((r = r || " "), f.length > x ? f : ((x -= f.length), (r += r.repeat(x)), f + r.slice(0, x)));
  }
  Ze.prototype.format = function (f) {
    var x = "Error: " + this.message;
    if (this.location) {
      var r = null,
        b;
      for (b = 0; b < f.length; b++)
        if (f[b].source === this.location.source) {
          r = f[b].text.split(/\r\n|\n|\r/g);
          break;
        }
      var k = this.location.start,
        _ = this.location.source + ":" + k.line + ":" + k.column;
      if (r) {
        var O = this.location.end,
          G = Bn("", k.line.toString().length),
          V = r[k.line - 1],
          j = k.line === O.line ? O.column : V.length + 1;
        x +=
          `
 --> ` +
          _ +
          `
` +
          G +
          ` |
` +
          k.line +
          " | " +
          V +
          `
` +
          G +
          " | " +
          Bn("", k.column - 1) +
          Bn("", j - k.column, "^");
      } else
        x +=
          `
 at ` + _;
    }
    return x;
  };
  Ze.buildMessage = function (f, x) {
    var r = {
      literal: function (j) {
        return '"' + k(j.text) + '"';
      },
      class: function (j) {
        var U = j.parts.map(function (H) {
          return Array.isArray(H) ? _(H[0]) + "-" + _(H[1]) : _(H);
        });
        return "[" + (j.inverted ? "^" : "") + U + "]";
      },
      any: function () {
        return "any character";
      },
      end: function () {
        return "end of input";
      },
      other: function (j) {
        return j.description;
      },
    };
    function b(j) {
      return j.charCodeAt(0).toString(16).toUpperCase();
    }
    function k(j) {
      return j
        .replace(/\\/g, "\\\\")
        .replace(/"/g, '\\"')
        .replace(/\0/g, "\\0")
        .replace(/\t/g, "\\t")
        .replace(/\n/g, "\\n")
        .replace(/\r/g, "\\r")
        .replace(/[\x00-\x0F]/g, function (U) {
          return "\\x0" + b(U);
        })
        .replace(/[\x10-\x1F\x7F-\x9F]/g, function (U) {
          return "\\x" + b(U);
        });
    }
    function _(j) {
      return j
        .replace(/\\/g, "\\\\")
        .replace(/\]/g, "\\]")
        .replace(/\^/g, "\\^")
        .replace(/-/g, "\\-")
        .replace(/\0/g, "\\0")
        .replace(/\t/g, "\\t")
        .replace(/\n/g, "\\n")
        .replace(/\r/g, "\\r")
        .replace(/[\x00-\x0F]/g, function (U) {
          return "\\x0" + b(U);
        })
        .replace(/[\x10-\x1F\x7F-\x9F]/g, function (U) {
          return "\\x" + b(U);
        });
    }
    function O(j) {
      return r[j.type](j);
    }
    function G(j) {
      var U = j.map(O),
        H,
        re;
      if ((U.sort(), U.length > 0)) {
        for (H = 1, re = 1; H < U.length; H++) U[H - 1] !== U[H] && ((U[re] = U[H]), re++);
        U.length = re;
      }
      switch (U.length) {
        case 1:
          return U[0];
        case 2:
          return U[0] + " or " + U[1];
        default:
          return U.slice(0, -1).join(", ") + ", or " + U[U.length - 1];
      }
    }
    function V(j) {
      return j ? '"' + k(j) + '"' : "end of input";
    }
    return "Expected " + G(f) + " but " + V(x) + " found.";
  };
  function _1(f, x) {
    x = x !== void 0 ? x : {};
    var r = {},
      b = x.grammarSource,
      k = { start: cf },
      _ = cf,
      O = "attribute",
      G = "varying",
      V = "const",
      j = "bool",
      U = "float",
      H = "double",
      re = "int",
      Pe = "uint",
      oe = "break",
      ce = "continue",
      fe = "do",
      z = "else",
      q = "for",
      I = "if",
      F = "discard",
      K = "return",
      se = "switch",
      xe = "case",
      Ge = "default",
      Us = "subroutine",
      Bs = "bvec2",
      Gs = "bvec3",
      qs = "bvec4",
      js = "ivec2",
      yr = "ivec3",
      mr = "ivec4",
      Ar = "uvec2",
      br = "uvec3",
      kr = "uvec4",
      Er = "vec2",
      _r = "vec3",
      wr = "vec4",
      Sr = "mat2",
      Dr = "mat3",
      Rr = "mat4",
      Tr = "centroid",
      Cr = "in",
      Mr = "out",
      Ir = "inout",
      Or = "uniform",
      Fr = "patch",
      Nr = "sample",
      Lr = "buffer",
      Fe = "shared",
      Ur = "coherent",
      qe = "volatile",
      Ws = "restrict",
      Ys = "readonly",
      Br = "writeonly",
      zs = "dvec2",
      Gr = "dvec3",
      Hs = "dvec4",
      Te = "dmat2",
      Ne = "dmat3",
      qr = "dmat4",
      Vs = "noperspective",
      Xs = "flat",
      Ks = "smooth",
      Zs = "layout",
      Qs = "mat2x2",
      Js = "mat2x3",
      et = "mat2x4",
      rt = "mat3x2",
      st = "mat3x3",
      tt = "mat3x4",
      at = "mat4x2",
      it = "mat4x3",
      nt = "mat4x4",
      ft = "dmat2x2",
      lt = "dmat2x3",
      ut = "dmat2x4",
      ot = "dmat3x2",
      ct = "dmat3x3",
      pt = "dmat3x4",
      vt = "dmat4x2",
      gt = "dmat4x3",
      dt = "dmat4x4",
      ht = "atomic_uint",
      $t = "sampler1D",
      jr = "sampler2D",
      xt = "sampler3D",
      Pt = "samplerCube",
      yt = "sampler1DShadow",
      mt = "sampler2DShadow",
      At = "samplerCubeShadow",
      bt = "sampler1DArray",
      kt = "sampler2DArray",
      Et = "sampler1DArrayShadow",
      _t = "sampler2DArrayShadow",
      wt = "isampler1D",
      St = "isampler2D",
      Dt = "isampler3D",
      Rt = "isamplerCube",
      Tt = "isampler1Darray",
      Ct = "isampler2DArray",
      Wr = "usampler1D",
      je = "usampler2D",
      Mt = "usampler3D",
      It = "usamplerCube",
      Ot = "usampler1DArray",
      Yr = "usampler2DArray",
      zr = "sampler2DRect",
      Ft = "sampler2DRectShadow",
      Hr = "isampler2DRect",
      Nt = "usampler2DRect",
      Lt = "samplerBuffer",
      Ce = "isamplerBuffer",
      Ut = "usamplerBuffer",
      Le = "samplerCubeArray",
      Bt = "samplerCubeArrayShadow",
      Gt = "isamplerCubeArray",
      qt = "usamplerCubeArray",
      jt = "sampler2DMS",
      Wt = "isampler2DMS",
      Yt = "usampler2DMS",
      zt = "sampler2DMSArray",
      Ht = "isampler2DMSArray",
      Vt = "usampler2DMSArray",
      Xt = "image1D",
      Kt = "iimage1D",
      Zt = "uimage1D",
      Qt = "image2D",
      Jt = "iimage2D",
      ea = "uimage2D",
      ra = "image3D",
      sa = "iimage3D",
      ta = "uimage3D",
      ar = "image2DRect",
      Vr = "iimage2DRect",
      aa = "uimage2DRect",
      Xr = "imageCube",
      ia = "iimageCube",
      na = "uimageCube",
      te = "imageBuffer",
      fa = "iimageBuffer",
      ve = "uimageBuffer",
      la = "image1DArray",
      ua = "iimage1DArray",
      Kr = "uimage1DArray",
      oa = "image2DArray",
      ca = "iimage2DArray",
      pa = "uimage2DArray",
      va = "imageCubeArray",
      ga = "iimageCubeArray",
      da = "uimageCubeArray",
      ha = "image2DMS",
      $a = "iimage2DMS",
      xa = "uimage2DMS",
      Pa = "image2DMArray",
      ya = "iimage2DMSArray",
      ma = "uimage2DMSArray",
      Zr = "struct",
      Aa = "void",
      ba = "while",
      ka = "invariant",
      Ea = "precise",
      _a = "highp",
      wa = "mediump",
      Sa = "lowp",
      Da = "precision",
      be = "true",
      Ra = "false",
      Qr = "<<",
      Ta = ">>",
      Jr = "++",
      Ca = "--",
      l = "<=",
      L = ">=",
      er = "==",
      ke = "!=",
      ir = "&&",
      T = "||",
      R = "^^",
      rr = "*=",
      di = "/=",
      hi = "+=",
      $i = "%=",
      xi = "<<=",
      Pi = ">>=",
      yi = "&=",
      Z = "^=",
      ye = "|=",
      Ma = "-=",
      mi = "(",
      le = ")",
      Ia = "[",
      sr = "]",
      N = "{",
      Ai = "}",
      es = ".",
      Oa = ",",
      bi = ":",
      ki = "=",
      Fa = ";",
      Na = "!",
      La = "-",
      Ua = "~",
      Ba = "+",
      Ga = "*",
      qa = "/",
      ja = "%",
      rs = "<",
      ss = ">",
      Wa = "|",
      Ei = "^",
      ts = "&",
      _i = "?",
      nr = "0",
      as = "lf",
      is = "LF",
      Ya = "#",
      ns = "//",
      fs = "/*",
      Ue = "*/",
      ls = /^[A-Za-z_]/,
      We = /^[A-Za-z_0-9]/,
      wi = /^[uU]/,
      he = /^[1-9]/,
      us = /^[0-7]/,
      Vn = /^[xX]/,
      za = /^[0-9a-fA-F]/,
      Si = /^[0-9]/,
      Di = /^[eE]/,
      Ri = /^[+\-]/,
      Ti = /^[fF]/,
      fr = /^[^\n]/,
      Ha = /^[ \t\n\r]/,
      Ci = A("attribute", !1),
      Va = A("varying", !1),
      Mi = A("const", !1),
      Ii = A("bool", !1),
      Oi = A("float", !1),
      Fi = A("double", !1),
      we = A("int", !1),
      Ni = A("uint", !1),
      Xa = A("break", !1),
      os = A("continue", !1),
      Li = A("do", !1),
      Ui = A("else", !1),
      Bi = A("for", !1),
      lr = A("if", !1),
      tr = A("discard", !1),
      Ka = A("return", !1),
      Ye = A("switch", !1),
      ur = A("case", !1),
      Gi = A("default", !1),
      qi = A("subroutine", !1),
      ji = A("bvec2", !1),
      or = A("bvec3", !1),
      cs = A("bvec4", !1),
      ps = A("ivec2", !1),
      vs = A("ivec3", !1),
      gs = A("ivec4", !1),
      ds = A("uvec2", !1),
      hs = A("uvec3", !1),
      $s = A("uvec4", !1),
      xs = A("vec2", !1),
      Ps = A("vec3", !1),
      Wi = A("vec4", !1),
      cr = A("mat2", !1),
      Q = A("mat3", !1),
      pr = A("mat4", !1),
      Yi = A("centroid", !1),
      zi = A("in", !1),
      ze = A("out", !1),
      ge = A("inout", !1),
      ae = A("uniform", !1),
      ys = A("patch", !1),
      Hi = A("sample", !1),
      Vi = A("buffer", !1),
      Xi = A("shared", !1),
      u = A("coherent", !1),
      p = A("volatile", !1),
      g = A("restrict", !1),
      o = A("readonly", !1),
      v = A("writeonly", !1),
      y = A("dvec2", !1),
      C = A("dvec3", !1),
      M = A("dvec4", !1),
      ue = A("dmat2", !1),
      $e = A("dmat3", !1),
      He = A("dmat4", !1),
      Za = A("noperspective", !1),
      ms = A("flat", !1),
      pc = A("smooth", !1),
      vc = A("layout", !1),
      gc = A("mat2x2", !1),
      dc = A("mat2x3", !1),
      hc = A("mat2x4", !1),
      $c = A("mat3x2", !1),
      xc = A("mat3x3", !1),
      Pc = A("mat3x4", !1),
      yc = A("mat4x2", !1),
      mc = A("mat4x3", !1),
      Ac = A("mat4x4", !1),
      bc = A("dmat2x2", !1),
      kc = A("dmat2x3", !1),
      Ec = A("dmat2x4", !1),
      _c = A("dmat3x2", !1),
      wc = A("dmat3x3", !1),
      Sc = A("dmat3x4", !1),
      Dc = A("dmat4x2", !1),
      Rc = A("dmat4x3", !1),
      Tc = A("dmat4x4", !1),
      Cc = A("atomic_uint", !1),
      Mc = A("sampler1D", !1),
      Ic = A("sampler2D", !1),
      Oc = A("sampler3D", !1),
      Fc = A("samplerCube", !1),
      Nc = A("sampler1DShadow", !1),
      Lc = A("sampler2DShadow", !1),
      Uc = A("samplerCubeShadow", !1),
      Bc = A("sampler1DArray", !1),
      Gc = A("sampler2DArray", !1),
      qc = A("sampler1DArrayShadow", !1),
      jc = A("sampler2DArrayShadow", !1),
      Wc = A("isampler1D", !1),
      Yc = A("isampler2D", !1),
      zc = A("isampler3D", !1),
      Hc = A("isamplerCube", !1),
      Vc = A("isampler1Darray", !1),
      Xc = A("isampler2DArray", !1),
      Kc = A("usampler1D", !1),
      Zc = A("usampler2D", !1),
      Qc = A("usampler3D", !1),
      Jc = A("usamplerCube", !1),
      ep = A("usampler1DArray", !1),
      rp = A("usampler2DArray", !1),
      sp = A("sampler2DRect", !1),
      tp = A("sampler2DRectShadow", !1),
      ap = A("isampler2DRect", !1),
      ip = A("usampler2DRect", !1),
      np = A("samplerBuffer", !1),
      fp = A("isamplerBuffer", !1),
      lp = A("usamplerBuffer", !1),
      up = A("samplerCubeArray", !1),
      op = A("samplerCubeArrayShadow", !1),
      cp = A("isamplerCubeArray", !1),
      pp = A("usamplerCubeArray", !1),
      vp = A("sampler2DMS", !1),
      gp = A("isampler2DMS", !1),
      dp = A("usampler2DMS", !1),
      hp = A("sampler2DMSArray", !1),
      $p = A("isampler2DMSArray", !1),
      xp = A("usampler2DMSArray", !1),
      Pp = A("image1D", !1),
      yp = A("iimage1D", !1),
      mp = A("uimage1D", !1),
      Ap = A("image2D", !1),
      bp = A("iimage2D", !1),
      kp = A("uimage2D", !1),
      Ep = A("image3D", !1),
      _p = A("iimage3D", !1),
      wp = A("uimage3D", !1),
      Sp = A("image2DRect", !1),
      Dp = A("iimage2DRect", !1),
      Rp = A("uimage2DRect", !1),
      Tp = A("imageCube", !1),
      Cp = A("iimageCube", !1),
      Mp = A("uimageCube", !1),
      Ip = A("imageBuffer", !1),
      Op = A("iimageBuffer", !1),
      Fp = A("uimageBuffer", !1),
      Np = A("image1DArray", !1),
      Lp = A("iimage1DArray", !1),
      Up = A("uimage1DArray", !1),
      Bp = A("image2DArray", !1),
      Gp = A("iimage2DArray", !1),
      qp = A("uimage2DArray", !1),
      jp = A("imageCubeArray", !1),
      Wp = A("iimageCubeArray", !1),
      Yp = A("uimageCubeArray", !1),
      zp = A("image2DMS", !1),
      Hp = A("iimage2DMS", !1),
      Vp = A("uimage2DMS", !1),
      Xp = A("image2DMArray", !1),
      Kp = A("iimage2DMSArray", !1),
      Zp = A("uimage2DMSArray", !1),
      Qp = A("struct", !1),
      Jp = A("void", !1),
      ev = A("while", !1),
      rv = A("invariant", !1),
      sv = A("precise", !1),
      tv = A("highp", !1),
      av = A("mediump", !1),
      iv = A("lowp", !1),
      nv = A("precision", !1),
      fv = A("true", !1),
      lv = A("false", !1),
      uv = ie("keyword"),
      ov = A("<<", !1),
      cv = A(">>", !1),
      pv = A("++", !1),
      vv = A("--", !1),
      gv = A("<=", !1),
      dv = A(">=", !1),
      hv = A("==", !1),
      $v = A("!=", !1),
      xv = A("&&", !1),
      Pv = A("||", !1),
      yv = A("^^", !1),
      mv = A("*=", !1),
      Av = A("/=", !1),
      bv = A("+=", !1),
      kv = A("%=", !1),
      Ev = A("<<=", !1),
      _v = A(">>=", !1),
      wv = A("&=", !1),
      Sv = A("^=", !1),
      Dv = A("|=", !1),
      Rv = A("-=", !1),
      Tv = A("(", !1),
      Cv = A(")", !1),
      Mv = A("[", !1),
      Iv = A("]", !1),
      Ov = A("{", !1),
      Fv = A("}", !1),
      Xn = A(".", !1),
      Nv = A(",", !1),
      Lv = A(":", !1),
      Uv = A("=", !1),
      Bv = A(";", !1),
      Gv = A("!", !1),
      qv = A("-", !1),
      jv = A("~", !1),
      Wv = A("+", !1),
      Yv = A("*", !1),
      zv = A("/", !1),
      Hv = A("%", !1),
      Vv = A("<", !1),
      Xv = A(">", !1),
      Kv = A("|", !1),
      Zv = A("^", !1),
      Qv = A("&", !1),
      Jv = A("?", !1),
      Kn = Ee([["A", "Z"], ["a", "z"], "_"], !1, !1),
      As = Ee([["A", "Z"], ["a", "z"], "_", ["0", "9"]], !1, !1),
      eg = Ee(["u", "U"], !1, !1),
      rg = Ee([["1", "9"]], !1, !1),
      Zn = A("0", !1),
      Qn = Ee([["0", "7"]], !1, !1),
      sg = Ee(["x", "X"], !1, !1),
      Jn = Ee(
        [
          ["0", "9"],
          ["a", "f"],
          ["A", "F"],
        ],
        !1,
        !1,
      ),
      tg = Ee([["0", "9"]], !1, !1),
      ag = ie("exponent"),
      ig = Ee(["e", "E"], !1, !1),
      ng = Ee(["+", "-"], !1, !1),
      fg = Ee(["f", "F"], !1, !1),
      lg = A("lf", !1),
      ug = A("LF", !1),
      og = ie("primary expression"),
      cg = ie("unary expression"),
      pg = ie("equality expression"),
      vg = ie("and expression"),
      gg = ie("asignment"),
      dg = ie("expression"),
      hg = ie("precision statement"),
      $g = ie("function prototype"),
      xg = ie("function header"),
      Pg = ie("function prototype scope"),
      yg = ie("function header scope"),
      mg = ie("function parameters"),
      Ag = ie("parameter declaration"),
      bg = ie("single type qualifier"),
      kg = ie("interpolation qualifier"),
      Eg = ie("storage qualifier"),
      ef = ie("type specifier"),
      _g = ie("array specifier"),
      wg = ie("precision qualifier"),
      Sg = ie("struct specifier"),
      Dg = ie("iteration statement"),
      Rg = ie("jump statement"),
      Tg = ie("prepocessor"),
      Cg = A("#", !1),
      Qa = Ee(
        [
          `
`,
        ],
        !0,
        !1,
      ),
      Mg = ie("whitespace"),
      Ig = A("//", !1),
      Og = A("/*", !1),
      Ki = A("*/", !1),
      rf = rd(),
      sf = Ee(
        [
          " ",
          "	",
          `
`,
          "\r",
        ],
        !1,
        !1,
      ),
      Fg = function (e, t) {
        return (Cs(ee.scope, n1()?.end), Y("program", { wsStart: e, program: t, scopes: ee.scopes }));
      },
      D = function (e, t) {
        return Y("keyword", { token: e, whitespace: t });
      },
      Ng = function (e, t) {
        return Y("float_constant", { token: e, whitespace: t });
      },
      Lg = function (e, t) {
        return Y("double_constant", { token: e, whitespace: t });
      },
      Ug = function (e, t) {
        return Y("int_constant", { token: e, whitespace: t });
      },
      Bg = function (e, t) {
        return Y("uint_constant", { token: e, whitespace: t });
      },
      Gg = function (e, t) {
        return Y("bool_constant", { token: e, whitespace: t });
      },
      J = function (e, t) {
        return Y("literal", { literal: e, whitespace: t });
      },
      qg = function (e, t) {
        return Y("identifier", { identifier: e, whitespace: t });
      },
      jg = function (e, t) {
        return Y("type_name", { identifier: e, whitespace: t });
      },
      Wg = function (e, t, a) {
        return Y("group", { lp: e, expression: t, rp: a });
      },
      Yg = function (e) {
        let { identifier: t } = e;
        return (p1(ee.scope, t, e), e);
      },
      zg = function (e) {
        return e.flat().reduceRight((t, a) => (t ? Y("postfix", { expression: a, postfix: t }) : a));
      },
      Hg = function (e, t, a) {
        return Y("quantifier", { lb: e, expression: t, rb: a });
      },
      Vg = function (e, t) {
        return Y("field_selection", { dot: e, selection: t });
      },
      Xg = function (e, t, a) {
        let n = e.partial,
          { identifier: i } = n,
          d =
            i.type === "postfix"
              ? i.expression.identifier
                ? i.expression.identifier.specifier
                : i.expression.specifier
              : i.specifier,
          m = d.identifier,
          E = Y("function_call", { ...n, args: t || [], rp: a }),
          W = Un(ee.scope, m),
          ne = Ko.has(m),
          de = Fn(ee.scope, m);
        if (
          m &&
          (!de &&
            d.type === "type_name" &&
            (!W || ne) &&
            ((d = Y("identifier", { identifier: d.identifier, whitespace: d.whitespace })),
            E.identifier.type === "postfix"
              ? (E.identifier.expression.identifier = d)
              : (E.identifier = d)),
          W || !ne)
        )
          if (de)
            if (i.type === "type_specifier") o1(ee.scope, m, i.specifier);
            else
              throw new Error(
                `Unknown function call identifier type ${i.type}. Please file a bug against @shaderfrog/glsl-parser and incldue your source grammar.`,
              );
          else l1(ee.scope, m, E);
        return E;
      },
      Kg = function (e) {
        return [e];
      },
      Zg = function (e, t) {
        return [e, ...t.flat()];
      },
      tf = function (e, t, a) {
        return Re({ head: [e, t], lp: a });
      },
      Qg = function (e) {
        return Re({
          lp: e.partial.lp,
          identifier: [e.partial.head]
            .flat()
            .reduceRight((t, a) => (t ? Y("postfix", { expression: a, postfix: t }) : a)),
        });
      },
      Jg = function (e, t, a, n) {
        return Y("function_call", { identifier: e, lp: t, args: a, rp: n });
      },
      e0 = function (e, t) {
        return Y("unary", { operator: e, expression: t });
      },
      Se = function (e, t) {
        return Xo(e, t);
      },
      r0 = function (e, t, a, n, i) {
        return { question: t, left: a, right: i, colon: n };
      },
      s0 = function (e, t) {
        return t ? Y("ternary", { expression: e, ...t }) : e;
      },
      t0 = function (e, t, a) {
        return Y("assignment", { left: e, operator: t, right: a });
      },
      a0 = function (e) {
        return Y("declaration_statement", { declaration: e.partial.node, semi: e.partial.semi });
      },
      i0 = function (e, t, a, n) {
        return Re({
          node: Y("qualifier_declarator", {
            qualifiers: e,
            declarations: xr([t, ...a.map((i) => i[1])]),
            commas: a.map((i) => i[0]),
          }),
          semi: n,
        });
      },
      n0 = function (e, t, a, n, i, d, m) {
        let E = Y("interface_declarator", {
          qualifiers: e,
          interface_type: t,
          lp: a,
          declarations: n,
          rp: i,
          identifier: d,
        });
        return (Ms(ee.scope, [t.identifier, E]), Re({ node: E, semi: m }));
      },
      f0 = function (e, t, a, n) {
        return Re({ node: Y("precision", { prefix: e, qualifier: t, specifier: a }), semi: n });
      },
      l0 = function (e, t, a) {
        let n = (t?.parameters || [])
          .filter((i) => !!i.identifier)
          .map((i) => [i.identifier.identifier, i]);
        return (Ms(ee.scope, ...n), Y("function_prototype", { header: e, ...t, rp: a }));
      },
      u0 = function (e, t, a) {
        let n = Y("function_header", { returnType: e, name: t, lp: a });
        return ((ee.scope = ui(li(t.identifier, ee.scope, a.location))), n);
      },
      o0 = function (e, t, a) {
        return Y("function_prototype", { header: e, ...t, rp: a });
      },
      c0 = function (e, t, a) {
        return Y("function_header", { returnType: e, name: t, lp: a });
      },
      p0 = function (e, t) {
        return { parameters: [e, ...t.map((a) => a[1])], commas: t.map((a) => a[0]) };
      },
      v0 = function (e, t, a) {
        return Y("parameter_declaration", {
          qualifier: e,
          specifier: t,
          identifier: a?.[0],
          quantifier: a?.[1],
        });
      },
      g0 = function (e, t, a) {
        let n = [e.partial.declaration, ...t.map((i) => i[1])].filter((i) => !!i.identifier);
        return (
          hr(ee.scope, e.partial.specified_type),
          Ms(ee.scope, ...t.map((i) => i[1]).map((i) => [i.identifier.identifier, i])),
          Re({
            node: Y("declarator_list", {
              specified_type: e.partial.specified_type,
              declarations: n,
              commas: t.map((i) => i[0]),
            }),
            semi: a,
          })
        );
      },
      d0 = function (e, t, a) {
        let [n, i] = a || [];
        return Y("declaration", { identifier: e, quantifier: t, equal: n, initializer: i });
      },
      h0 = function (e, t) {
        let [a, n, i] = t || [],
          [d, m] = i || [];
        return (
          a && Ms(ee.scope, [a.identifier, a]),
          Re({
            declaration: Y("declaration", { identifier: a, quantifier: n, equal: d, initializer: m }),
            specified_type: e,
          })
        );
      },
      $0 = function (e, t) {
        return Y("fully_specified_type", { qualifiers: e, specifier: t });
      },
      x0 = function (e, t, a, n) {
        return Re({ qualifiers: [a, ...n.map((i) => i[1])], commas: n.map((i) => i[0]) });
      },
      P0 = function (e, t, a, n) {
        return Y("layout_qualifier", { layout: e, lp: t, ...a.partial, rp: n });
      },
      y0 = function (e, t) {
        let [a, n] = t || [];
        return Y("layout_qualifier_id", { identifier: e, operator: a, expression: n });
      },
      m0 = function (e, t, a, n, i) {
        return Re({ lp: t, type_names: [a, ...n.map((d) => d[1])], commas: n.map((d) => d[0]), rp: i });
      },
      A0 = function (e, t) {
        return Y("subroutine_qualifier", { subroutine: e, ...t?.partial });
      },
      b0 = function (e, t) {
        return Y("type_specifier", { specifier: e, quantifier: t });
      },
      af = function (e, t, a) {
        return Y("array_specifier", { lb: e, expression: t, rb: a });
      },
      k0 = function (e) {
        return e;
      },
      E0 = function (e, t, a, n, i) {
        let d = Y("struct", { lb: a, declarations: n, rb: i, struct: e, typeName: t });
        return (t && c1(ee.scope, t.identifier, d.typeName), d);
      },
      nf = function (e, t) {
        return (hr(ee.scope, e.specified_type), Y("struct_declaration", { declaration: e, semi: t }));
      },
      _0 = function (e, t, a) {
        if (e)
          return Y("struct_declarator", {
            specified_type: e,
            declarations: [t, ...a.map((n) => n[1])],
            commas: a.map((n) => n[0]),
          });
      },
      w0 = function (e, t) {
        return Y("quantified_identifier", { identifier: e, quantifier: t });
      },
      S0 = function (e, t, a, n, i) {
        return Y("initializer_list", {
          lb: e,
          initializers: [t, ...a.map((d) => d[1])],
          commas: xr(
            a.map((d) => d[0]),
            n,
          ),
          rb: i,
        });
      },
      D0 = function (e) {
        return ((ee.scope = ui(li(k1, ee.scope))), e);
      },
      R0 = function (e, t, a) {
        return (
          Cs(ee.scope, a.location?.start),
          (ee.scope = oi(ee.scope)),
          Y("compound_statement", { lb: e, statements: (t || []).flat(), rb: a })
        );
      },
      T0 = function (e, t, a) {
        return Y("compound_statement", { lb: e, statements: (t || []).flat(), rb: a });
      },
      C0 = function (e, t) {
        return Y("expression_statement", { expression: e, semi: t });
      },
      M0 = function (e, t, a, n, i) {
        let [d, m] = i;
        return Y("if_statement", {
          if: e,
          body: d,
          lp: t,
          condition: a,
          rp: n,
          ...(m && { else: m.flat() }),
        });
      },
      I0 = function (e, t, a, n, i, d, m) {
        return Y("switch_statement", {
          switch: e,
          lp: t,
          expression: a,
          rp: n,
          lb: i,
          cases: v1(d),
          rb: m,
        });
      },
      O0 = function (e, t, a) {
        return Re("case_label", { case: e, test: t, colon: a });
      },
      F0 = function (e, t) {
        return Re("default_label", { default: e, colon: t });
      },
      N0 = function (e) {
        return ((ee.scope = ui(li("while", ee.scope))), e);
      },
      L0 = function (e, t, a, n, i) {
        let d = i.rb ? i.rb.location?.start : i.location?.end;
        return (
          Cs(ee.scope, d),
          (ee.scope = oi(ee.scope)),
          Y("while_statement", { while: e, lp: t, condition: a, rp: n, body: i })
        );
      },
      U0 = function (e, t, a, n, i, d, m) {
        return Y("do_statement", { do: e, body: t, while: a, lp: n, expression: i, rp: d, semi: m });
      },
      B0 = function (e) {
        return ((ee.scope = ui(li("for", ee.scope))), e);
      },
      G0 = function (e, t, a, n, i, d, m, E) {
        let W = E.rb ? E.rb.location?.start : E.location?.end;
        return (
          Cs(ee.scope, W),
          (ee.scope = oi(ee.scope)),
          Y("for_statement", {
            for: e,
            body: E,
            lp: t,
            init: a.expression || a.declaration,
            initSemi: a.semi,
            condition: n,
            conditionSemi: i,
            operation: d,
            rp: m,
          })
        );
      },
      q0 = function (e, t, a, n) {
        let i = Y("condition_expression", {
          specified_type: e,
          identifier: t,
          operator: a,
          initializer: n,
        });
        return (Ms(ee.scope, [t.identifier, i]), i);
      },
      j0 = function (e, t) {
        return Y("continue_statement", { continue: e, semi: t });
      },
      W0 = function (e, t) {
        return Y("break_statement", { break: e, semi: t });
      },
      Y0 = function (e, t, a) {
        return Y("return_statement", { return: e, expression: t, semi: a });
      },
      z0 = function (e, t) {
        return Y("discard_statement", { discard: e, semi: t });
      },
      H0 = function (e, t) {
        return Y("preprocessor", { line: e, _: t });
      },
      V0 = function (e, t) {
        return (
          (e.parameters || []).forEach((n) => hr(ee.scope, n.specifier)),
          hr(ee.scope, e.header.returnType),
          f1(ee.scope, e.header.name.identifier, e),
          Y("declaration_statement", { declaration: e, semi: t })
        );
      },
      X0 = function (e, t) {
        let a = Y("function", { prototype: e, body: t });
        return (
          Cs(ee.scope, t.rb.location?.start),
          (ee.scope = oi(ee.scope)),
          (e.parameters || []).forEach((n) => hr(ee.scope, n.specifier)),
          hr(ee.scope, e.header.returnType),
          u1(ee.scope, e.header.name.identifier, a, a),
          a
        );
      },
      K0 = function (e, t) {
        return Vo(e, t);
      },
      ff = function (e, t, a) {
        return xr(t, a);
      },
      Z0 = function (e, t) {
        return xr(e, t.flat());
      },
      lf = function (e) {
        return e;
      },
      Q0 = function (e) {
        return e;
      },
      s = 0,
      $ = 0,
      Ja = [{ line: 1, column: 1 }],
      Ie = 0,
      Zi = [],
      h = 0,
      c = {},
      ei;
    if ("startRule" in x) {
      if (!(x.startRule in k)) throw new Error(`Can't start parsing from rule "` + x.startRule + '".');
      _ = k[x.startRule];
    }
    function J0() {
      return f.substring($, s);
    }
    function eh() {
      return $;
    }
    function rh() {
      return { source: b, start: $, end: s };
    }
    function ed() {
      return bs($, s);
    }
    function sh(e, t) {
      throw ((t = t !== void 0 ? t : bs($, s)), of([ie(e)], f.substring($, s), t));
    }
    function th(e, t) {
      throw ((t = t !== void 0 ? t : bs($, s)), td(e, t));
    }
    function A(e, t) {
      return { type: "literal", text: e, ignoreCase: t };
    }
    function Ee(e, t, a) {
      return { type: "class", parts: e, inverted: t, ignoreCase: a };
    }
    function rd() {
      return { type: "any" };
    }
    function sd() {
      return { type: "end" };
    }
    function ie(e) {
      return { type: "other", description: e };
    }
    function uf(e) {
      var t = Ja[e],
        a;
      if (t) return t;
      for (a = e - 1; !Ja[a]; ) a--;
      for (t = Ja[a], t = { line: t.line, column: t.column }; a < e; )
        (f.charCodeAt(a) === 10 ? (t.line++, (t.column = 1)) : t.column++, a++);
      return ((Ja[e] = t), t);
    }
    function bs(e, t) {
      var a = uf(e),
        n = uf(t);
      return {
        source: b,
        start: { offset: e, line: a.line, column: a.column },
        end: { offset: t, line: n.line, column: n.column },
      };
    }
    function P(e) {
      s < Ie || (s > Ie && ((Ie = s), (Zi = [])), Zi.push(e));
    }
    function td(e, t) {
      return new Ze(e, null, null, t);
    }
    function of(e, t, a) {
      return new Ze(Ze.buildMessage(e, t), e, t, a);
    }
    function cf() {
      var e,
        t,
        a,
        n = s * 306 + 0,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = X()),
          (a = r1()),
          a !== r ? (($ = e), (e = Fg(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function pf() {
      var e,
        t,
        a,
        n = s * 306 + 1,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === O ? ((t = O), (s += 9)) : ((t = r), h === 0 && P(Ci)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vf() {
      var e,
        t,
        a,
        n = s * 306 + 2,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === G ? ((t = G), (s += 7)) : ((t = r), h === 0 && P(Va)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Qi() {
      var e,
        t,
        a,
        n = s * 306 + 3,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === V ? ((t = V), (s += 5)) : ((t = r), h === 0 && P(Mi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function gf() {
      var e,
        t,
        a,
        n = s * 306 + 4,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === j ? ((t = j), (s += 4)) : ((t = r), h === 0 && P(Ii)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function df() {
      var e,
        t,
        a,
        n = s * 306 + 5,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === U ? ((t = U), (s += 5)) : ((t = r), h === 0 && P(Oi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function hf() {
      var e,
        t,
        a,
        n = s * 306 + 6,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === H ? ((t = H), (s += 6)) : ((t = r), h === 0 && P(Fi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function $f() {
      var e,
        t,
        a,
        n = s * 306 + 7,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 3) === re ? ((t = re), (s += 3)) : ((t = r), h === 0 && P(we)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function xf() {
      var e,
        t,
        a,
        n = s * 306 + 8,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Pe ? ((t = Pe), (s += 4)) : ((t = r), h === 0 && P(Ni)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Pf() {
      var e,
        t,
        a,
        n = s * 306 + 9,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === oe ? ((t = oe), (s += 5)) : ((t = r), h === 0 && P(Xa)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function yf() {
      var e,
        t,
        a,
        n = s * 306 + 10,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === ce ? ((t = ce), (s += 8)) : ((t = r), h === 0 && P(os)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function mf() {
      var e,
        t,
        a,
        n = s * 306 + 11,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === fe ? ((t = fe), (s += 2)) : ((t = r), h === 0 && P(Li)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Af() {
      var e,
        t,
        a,
        n = s * 306 + 12,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === z ? ((t = z), (s += 4)) : ((t = r), h === 0 && P(Ui)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function bf() {
      var e,
        t,
        a,
        n = s * 306 + 13,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 3) === q ? ((t = q), (s += 3)) : ((t = r), h === 0 && P(Bi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function kf() {
      var e,
        t,
        a,
        n = s * 306 + 14,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === I ? ((t = I), (s += 2)) : ((t = r), h === 0 && P(lr)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ef() {
      var e,
        t,
        a,
        n = s * 306 + 15,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === F ? ((t = F), (s += 7)) : ((t = r), h === 0 && P(tr)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function _f() {
      var e,
        t,
        a,
        n = s * 306 + 16,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === K ? ((t = K), (s += 6)) : ((t = r), h === 0 && P(Ka)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function wf() {
      var e,
        t,
        a,
        n = s * 306 + 17,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === se ? ((t = se), (s += 6)) : ((t = r), h === 0 && P(Ye)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Sf() {
      var e,
        t,
        a,
        n = s * 306 + 18,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === xe ? ((t = xe), (s += 4)) : ((t = r), h === 0 && P(ur)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Df() {
      var e,
        t,
        a,
        n = s * 306 + 19,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === Ge ? ((t = Ge), (s += 7)) : ((t = r), h === 0 && P(Gi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Rf() {
      var e,
        t,
        a,
        n = s * 306 + 20,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === Us ? ((t = Us), (s += 10)) : ((t = r), h === 0 && P(qi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Tf() {
      var e,
        t,
        a,
        n = s * 306 + 21,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Bs ? ((t = Bs), (s += 5)) : ((t = r), h === 0 && P(ji)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Cf() {
      var e,
        t,
        a,
        n = s * 306 + 22,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Gs ? ((t = Gs), (s += 5)) : ((t = r), h === 0 && P(or)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Mf() {
      var e,
        t,
        a,
        n = s * 306 + 23,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === qs ? ((t = qs), (s += 5)) : ((t = r), h === 0 && P(cs)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function If() {
      var e,
        t,
        a,
        n = s * 306 + 24,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === js ? ((t = js), (s += 5)) : ((t = r), h === 0 && P(ps)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Of() {
      var e,
        t,
        a,
        n = s * 306 + 25,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === yr ? ((t = yr), (s += 5)) : ((t = r), h === 0 && P(vs)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ff() {
      var e,
        t,
        a,
        n = s * 306 + 26,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === mr ? ((t = mr), (s += 5)) : ((t = r), h === 0 && P(gs)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Nf() {
      var e,
        t,
        a,
        n = s * 306 + 27,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Ar ? ((t = Ar), (s += 5)) : ((t = r), h === 0 && P(ds)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Lf() {
      var e,
        t,
        a,
        n = s * 306 + 28,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === br ? ((t = br), (s += 5)) : ((t = r), h === 0 && P(hs)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Uf() {
      var e,
        t,
        a,
        n = s * 306 + 29,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === kr ? ((t = kr), (s += 5)) : ((t = r), h === 0 && P($s)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Bf() {
      var e,
        t,
        a,
        n = s * 306 + 30,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Er ? ((t = Er), (s += 4)) : ((t = r), h === 0 && P(xs)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Gf() {
      var e,
        t,
        a,
        n = s * 306 + 31,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === _r ? ((t = _r), (s += 4)) : ((t = r), h === 0 && P(Ps)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function qf() {
      var e,
        t,
        a,
        n = s * 306 + 32,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === wr ? ((t = wr), (s += 4)) : ((t = r), h === 0 && P(Wi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function jf() {
      var e,
        t,
        a,
        n = s * 306 + 33,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Sr ? ((t = Sr), (s += 4)) : ((t = r), h === 0 && P(cr)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Wf() {
      var e,
        t,
        a,
        n = s * 306 + 34,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Dr ? ((t = Dr), (s += 4)) : ((t = r), h === 0 && P(Q)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Yf() {
      var e,
        t,
        a,
        n = s * 306 + 35,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Rr ? ((t = Rr), (s += 4)) : ((t = r), h === 0 && P(pr)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function zf() {
      var e,
        t,
        a,
        n = s * 306 + 36,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Tr ? ((t = Tr), (s += 8)) : ((t = r), h === 0 && P(Yi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ji() {
      var e,
        t,
        a,
        n = s * 306 + 37,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Cr ? ((t = Cr), (s += 2)) : ((t = r), h === 0 && P(zi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function en() {
      var e,
        t,
        a,
        n = s * 306 + 38,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 3) === Mr ? ((t = Mr), (s += 3)) : ((t = r), h === 0 && P(ze)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function rn() {
      var e,
        t,
        a,
        n = s * 306 + 39,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Ir ? ((t = Ir), (s += 5)) : ((t = r), h === 0 && P(ge)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Hf() {
      var e,
        t,
        a,
        n = s * 306 + 40,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === Or ? ((t = Or), (s += 7)) : ((t = r), h === 0 && P(ae)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Vf() {
      var e,
        t,
        a,
        n = s * 306 + 41,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Fr ? ((t = Fr), (s += 5)) : ((t = r), h === 0 && P(ys)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Xf() {
      var e,
        t,
        a,
        n = s * 306 + 42,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Nr ? ((t = Nr), (s += 6)) : ((t = r), h === 0 && P(Hi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Kf() {
      var e,
        t,
        a,
        n = s * 306 + 43,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Lr ? ((t = Lr), (s += 6)) : ((t = r), h === 0 && P(Vi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function sn() {
      var e,
        t,
        a,
        n = s * 306 + 44,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Fe ? ((t = Fe), (s += 6)) : ((t = r), h === 0 && P(Xi)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function tn() {
      var e,
        t,
        a,
        n = s * 306 + 45,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Ur ? ((t = Ur), (s += 8)) : ((t = r), h === 0 && P(u)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function an() {
      var e,
        t,
        a,
        n = s * 306 + 46,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === qe ? ((t = qe), (s += 8)) : ((t = r), h === 0 && P(p)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function nn() {
      var e,
        t,
        a,
        n = s * 306 + 47,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Ws ? ((t = Ws), (s += 8)) : ((t = r), h === 0 && P(g)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function fn() {
      var e,
        t,
        a,
        n = s * 306 + 48,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Ys ? ((t = Ys), (s += 8)) : ((t = r), h === 0 && P(o)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ln() {
      var e,
        t,
        a,
        n = s * 306 + 49,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === Br ? ((t = Br), (s += 9)) : ((t = r), h === 0 && P(v)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Zf() {
      var e,
        t,
        a,
        n = s * 306 + 50,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === zs ? ((t = zs), (s += 5)) : ((t = r), h === 0 && P(y)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Qf() {
      var e,
        t,
        a,
        n = s * 306 + 51,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Gr ? ((t = Gr), (s += 5)) : ((t = r), h === 0 && P(C)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Jf() {
      var e,
        t,
        a,
        n = s * 306 + 52,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Hs ? ((t = Hs), (s += 5)) : ((t = r), h === 0 && P(M)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function el() {
      var e,
        t,
        a,
        n = s * 306 + 53,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Te ? ((t = Te), (s += 5)) : ((t = r), h === 0 && P(ue)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function rl() {
      var e,
        t,
        a,
        n = s * 306 + 54,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === Ne ? ((t = Ne), (s += 5)) : ((t = r), h === 0 && P($e)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function sl() {
      var e,
        t,
        a,
        n = s * 306 + 55,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === qr ? ((t = qr), (s += 5)) : ((t = r), h === 0 && P(He)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function tl() {
      var e,
        t,
        a,
        n = s * 306 + 56,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === Vs ? ((t = Vs), (s += 13)) : ((t = r), h === 0 && P(Za)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function al() {
      var e,
        t,
        a,
        n = s * 306 + 57,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Xs ? ((t = Xs), (s += 4)) : ((t = r), h === 0 && P(ms)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function il() {
      var e,
        t,
        a,
        n = s * 306 + 58,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Ks ? ((t = Ks), (s += 6)) : ((t = r), h === 0 && P(pc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function nl() {
      var e,
        t,
        a,
        n = s * 306 + 59,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Zs ? ((t = Zs), (s += 6)) : ((t = r), h === 0 && P(vc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function fl() {
      var e,
        t,
        a,
        n = s * 306 + 60,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Qs ? ((t = Qs), (s += 6)) : ((t = r), h === 0 && P(gc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ll() {
      var e,
        t,
        a,
        n = s * 306 + 61,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Js ? ((t = Js), (s += 6)) : ((t = r), h === 0 && P(dc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ul() {
      var e,
        t,
        a,
        n = s * 306 + 62,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === et ? ((t = et), (s += 6)) : ((t = r), h === 0 && P(hc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ol() {
      var e,
        t,
        a,
        n = s * 306 + 63,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === rt ? ((t = rt), (s += 6)) : ((t = r), h === 0 && P($c)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function cl() {
      var e,
        t,
        a,
        n = s * 306 + 64,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === st ? ((t = st), (s += 6)) : ((t = r), h === 0 && P(xc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function pl() {
      var e,
        t,
        a,
        n = s * 306 + 65,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === tt ? ((t = tt), (s += 6)) : ((t = r), h === 0 && P(Pc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vl() {
      var e,
        t,
        a,
        n = s * 306 + 66,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === at ? ((t = at), (s += 6)) : ((t = r), h === 0 && P(yc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function gl() {
      var e,
        t,
        a,
        n = s * 306 + 67,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === it ? ((t = it), (s += 6)) : ((t = r), h === 0 && P(mc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function dl() {
      var e,
        t,
        a,
        n = s * 306 + 68,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === nt ? ((t = nt), (s += 6)) : ((t = r), h === 0 && P(Ac)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function hl() {
      var e,
        t,
        a,
        n = s * 306 + 69,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === ft ? ((t = ft), (s += 7)) : ((t = r), h === 0 && P(bc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function $l() {
      var e,
        t,
        a,
        n = s * 306 + 70,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === lt ? ((t = lt), (s += 7)) : ((t = r), h === 0 && P(kc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function xl() {
      var e,
        t,
        a,
        n = s * 306 + 71,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === ut ? ((t = ut), (s += 7)) : ((t = r), h === 0 && P(Ec)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Pl() {
      var e,
        t,
        a,
        n = s * 306 + 72,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === ot ? ((t = ot), (s += 7)) : ((t = r), h === 0 && P(_c)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function yl() {
      var e,
        t,
        a,
        n = s * 306 + 73,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === ct ? ((t = ct), (s += 7)) : ((t = r), h === 0 && P(wc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ml() {
      var e,
        t,
        a,
        n = s * 306 + 74,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === pt ? ((t = pt), (s += 7)) : ((t = r), h === 0 && P(Sc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Al() {
      var e,
        t,
        a,
        n = s * 306 + 75,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === vt ? ((t = vt), (s += 7)) : ((t = r), h === 0 && P(Dc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function bl() {
      var e,
        t,
        a,
        n = s * 306 + 76,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === gt ? ((t = gt), (s += 7)) : ((t = r), h === 0 && P(Rc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function kl() {
      var e,
        t,
        a,
        n = s * 306 + 77,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === dt ? ((t = dt), (s += 7)) : ((t = r), h === 0 && P(Tc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function El() {
      var e,
        t,
        a,
        n = s * 306 + 78,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 11) === ht ? ((t = ht), (s += 11)) : ((t = r), h === 0 && P(Cc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function _l() {
      var e,
        t,
        a,
        n = s * 306 + 79,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === $t ? ((t = $t), (s += 9)) : ((t = r), h === 0 && P(Mc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function wl() {
      var e,
        t,
        a,
        n = s * 306 + 80,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === jr ? ((t = jr), (s += 9)) : ((t = r), h === 0 && P(Ic)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Sl() {
      var e,
        t,
        a,
        n = s * 306 + 81,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === xt ? ((t = xt), (s += 9)) : ((t = r), h === 0 && P(Oc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Dl() {
      var e,
        t,
        a,
        n = s * 306 + 82,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 11) === Pt ? ((t = Pt), (s += 11)) : ((t = r), h === 0 && P(Fc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Rl() {
      var e,
        t,
        a,
        n = s * 306 + 83,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === yt ? ((t = yt), (s += 15)) : ((t = r), h === 0 && P(Nc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Tl() {
      var e,
        t,
        a,
        n = s * 306 + 84,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === mt ? ((t = mt), (s += 15)) : ((t = r), h === 0 && P(Lc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Cl() {
      var e,
        t,
        a,
        n = s * 306 + 85,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 17) === At ? ((t = At), (s += 17)) : ((t = r), h === 0 && P(Uc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ml() {
      var e,
        t,
        a,
        n = s * 306 + 86,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === bt ? ((t = bt), (s += 14)) : ((t = r), h === 0 && P(Bc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Il() {
      var e,
        t,
        a,
        n = s * 306 + 87,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === kt ? ((t = kt), (s += 14)) : ((t = r), h === 0 && P(Gc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ol() {
      var e,
        t,
        a,
        n = s * 306 + 88,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 20) === Et ? ((t = Et), (s += 20)) : ((t = r), h === 0 && P(qc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Fl() {
      var e,
        t,
        a,
        n = s * 306 + 89,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 20) === _t ? ((t = _t), (s += 20)) : ((t = r), h === 0 && P(jc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Nl() {
      var e,
        t,
        a,
        n = s * 306 + 90,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === wt ? ((t = wt), (s += 10)) : ((t = r), h === 0 && P(Wc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ll() {
      var e,
        t,
        a,
        n = s * 306 + 91,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === St ? ((t = St), (s += 10)) : ((t = r), h === 0 && P(Yc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ul() {
      var e,
        t,
        a,
        n = s * 306 + 92,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === Dt ? ((t = Dt), (s += 10)) : ((t = r), h === 0 && P(zc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Bl() {
      var e,
        t,
        a,
        n = s * 306 + 93,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === Rt ? ((t = Rt), (s += 12)) : ((t = r), h === 0 && P(Hc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Gl() {
      var e,
        t,
        a,
        n = s * 306 + 94,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === Tt ? ((t = Tt), (s += 15)) : ((t = r), h === 0 && P(Vc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ql() {
      var e,
        t,
        a,
        n = s * 306 + 95,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === Ct ? ((t = Ct), (s += 15)) : ((t = r), h === 0 && P(Xc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function jl() {
      var e,
        t,
        a,
        n = s * 306 + 96,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === Wr ? ((t = Wr), (s += 10)) : ((t = r), h === 0 && P(Kc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Wl() {
      var e,
        t,
        a,
        n = s * 306 + 97,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === je ? ((t = je), (s += 10)) : ((t = r), h === 0 && P(Zc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Yl() {
      var e,
        t,
        a,
        n = s * 306 + 98,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === Mt ? ((t = Mt), (s += 10)) : ((t = r), h === 0 && P(Qc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function zl() {
      var e,
        t,
        a,
        n = s * 306 + 99,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === It ? ((t = It), (s += 12)) : ((t = r), h === 0 && P(Jc)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Hl() {
      var e,
        t,
        a,
        n = s * 306 + 100,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === Ot ? ((t = Ot), (s += 15)) : ((t = r), h === 0 && P(ep)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Vl() {
      var e,
        t,
        a,
        n = s * 306 + 101,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === Yr ? ((t = Yr), (s += 15)) : ((t = r), h === 0 && P(rp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Xl() {
      var e,
        t,
        a,
        n = s * 306 + 102,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === zr ? ((t = zr), (s += 13)) : ((t = r), h === 0 && P(sp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Kl() {
      var e,
        t,
        a,
        n = s * 306 + 103,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 19) === Ft ? ((t = Ft), (s += 19)) : ((t = r), h === 0 && P(tp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Zl() {
      var e,
        t,
        a,
        n = s * 306 + 104,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === Hr ? ((t = Hr), (s += 14)) : ((t = r), h === 0 && P(ap)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ql() {
      var e,
        t,
        a,
        n = s * 306 + 105,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === Nt ? ((t = Nt), (s += 14)) : ((t = r), h === 0 && P(ip)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Jl() {
      var e,
        t,
        a,
        n = s * 306 + 106,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === Lt ? ((t = Lt), (s += 13)) : ((t = r), h === 0 && P(np)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function eu() {
      var e,
        t,
        a,
        n = s * 306 + 107,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === Ce ? ((t = Ce), (s += 14)) : ((t = r), h === 0 && P(fp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ru() {
      var e,
        t,
        a,
        n = s * 306 + 108,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === Ut ? ((t = Ut), (s += 14)) : ((t = r), h === 0 && P(lp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function su() {
      var e,
        t,
        a,
        n = s * 306 + 109,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 16) === Le ? ((t = Le), (s += 16)) : ((t = r), h === 0 && P(up)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function tu() {
      var e,
        t,
        a,
        n = s * 306 + 110,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 22) === Bt ? ((t = Bt), (s += 22)) : ((t = r), h === 0 && P(op)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function au() {
      var e,
        t,
        a,
        n = s * 306 + 111,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 17) === Gt ? ((t = Gt), (s += 17)) : ((t = r), h === 0 && P(cp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function iu() {
      var e,
        t,
        a,
        n = s * 306 + 112,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 17) === qt ? ((t = qt), (s += 17)) : ((t = r), h === 0 && P(pp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function nu() {
      var e,
        t,
        a,
        n = s * 306 + 113,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 11) === jt ? ((t = jt), (s += 11)) : ((t = r), h === 0 && P(vp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function fu() {
      var e,
        t,
        a,
        n = s * 306 + 114,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === Wt ? ((t = Wt), (s += 12)) : ((t = r), h === 0 && P(gp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function lu() {
      var e,
        t,
        a,
        n = s * 306 + 115,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === Yt ? ((t = Yt), (s += 12)) : ((t = r), h === 0 && P(dp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function uu() {
      var e,
        t,
        a,
        n = s * 306 + 116,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 16) === zt ? ((t = zt), (s += 16)) : ((t = r), h === 0 && P(hp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ou() {
      var e,
        t,
        a,
        n = s * 306 + 117,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 17) === Ht ? ((t = Ht), (s += 17)) : ((t = r), h === 0 && P($p)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function cu() {
      var e,
        t,
        a,
        n = s * 306 + 118,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 17) === Vt ? ((t = Vt), (s += 17)) : ((t = r), h === 0 && P(xp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function pu() {
      var e,
        t,
        a,
        n = s * 306 + 119,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === Xt ? ((t = Xt), (s += 7)) : ((t = r), h === 0 && P(Pp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vu() {
      var e,
        t,
        a,
        n = s * 306 + 120,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Kt ? ((t = Kt), (s += 8)) : ((t = r), h === 0 && P(yp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function gu() {
      var e,
        t,
        a,
        n = s * 306 + 121,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Zt ? ((t = Zt), (s += 8)) : ((t = r), h === 0 && P(mp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function du() {
      var e,
        t,
        a,
        n = s * 306 + 122,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === Qt ? ((t = Qt), (s += 7)) : ((t = r), h === 0 && P(Ap)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function hu() {
      var e,
        t,
        a,
        n = s * 306 + 123,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === Jt ? ((t = Jt), (s += 8)) : ((t = r), h === 0 && P(bp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function $u() {
      var e,
        t,
        a,
        n = s * 306 + 124,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === ea ? ((t = ea), (s += 8)) : ((t = r), h === 0 && P(kp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function xu() {
      var e,
        t,
        a,
        n = s * 306 + 125,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === ra ? ((t = ra), (s += 7)) : ((t = r), h === 0 && P(Ep)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Pu() {
      var e,
        t,
        a,
        n = s * 306 + 126,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === sa ? ((t = sa), (s += 8)) : ((t = r), h === 0 && P(_p)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function yu() {
      var e,
        t,
        a,
        n = s * 306 + 127,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 8) === ta ? ((t = ta), (s += 8)) : ((t = r), h === 0 && P(wp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function mu() {
      var e,
        t,
        a,
        n = s * 306 + 128,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 11) === ar ? ((t = ar), (s += 11)) : ((t = r), h === 0 && P(Sp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Au() {
      var e,
        t,
        a,
        n = s * 306 + 129,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === Vr ? ((t = Vr), (s += 12)) : ((t = r), h === 0 && P(Dp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function bu() {
      var e,
        t,
        a,
        n = s * 306 + 130,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === aa ? ((t = aa), (s += 12)) : ((t = r), h === 0 && P(Rp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ku() {
      var e,
        t,
        a,
        n = s * 306 + 131,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === Xr ? ((t = Xr), (s += 9)) : ((t = r), h === 0 && P(Tp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Eu() {
      var e,
        t,
        a,
        n = s * 306 + 132,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === ia ? ((t = ia), (s += 10)) : ((t = r), h === 0 && P(Cp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function _u() {
      var e,
        t,
        a,
        n = s * 306 + 133,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === na ? ((t = na), (s += 10)) : ((t = r), h === 0 && P(Mp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function wu() {
      var e,
        t,
        a,
        n = s * 306 + 134,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 11) === te ? ((t = te), (s += 11)) : ((t = r), h === 0 && P(Ip)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Su() {
      var e,
        t,
        a,
        n = s * 306 + 135,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === fa ? ((t = fa), (s += 12)) : ((t = r), h === 0 && P(Op)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Du() {
      var e,
        t,
        a,
        n = s * 306 + 136,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === ve ? ((t = ve), (s += 12)) : ((t = r), h === 0 && P(Fp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ru() {
      var e,
        t,
        a,
        n = s * 306 + 137,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === la ? ((t = la), (s += 12)) : ((t = r), h === 0 && P(Np)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Tu() {
      var e,
        t,
        a,
        n = s * 306 + 138,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === ua ? ((t = ua), (s += 13)) : ((t = r), h === 0 && P(Lp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Cu() {
      var e,
        t,
        a,
        n = s * 306 + 139,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === Kr ? ((t = Kr), (s += 13)) : ((t = r), h === 0 && P(Up)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Mu() {
      var e,
        t,
        a,
        n = s * 306 + 140,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 12) === oa ? ((t = oa), (s += 12)) : ((t = r), h === 0 && P(Bp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Iu() {
      var e,
        t,
        a,
        n = s * 306 + 141,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === ca ? ((t = ca), (s += 13)) : ((t = r), h === 0 && P(Gp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ou() {
      var e,
        t,
        a,
        n = s * 306 + 142,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === pa ? ((t = pa), (s += 13)) : ((t = r), h === 0 && P(qp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Fu() {
      var e,
        t,
        a,
        n = s * 306 + 143,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 14) === va ? ((t = va), (s += 14)) : ((t = r), h === 0 && P(jp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Nu() {
      var e,
        t,
        a,
        n = s * 306 + 144,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === ga ? ((t = ga), (s += 15)) : ((t = r), h === 0 && P(Wp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Lu() {
      var e,
        t,
        a,
        n = s * 306 + 145,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === da ? ((t = da), (s += 15)) : ((t = r), h === 0 && P(Yp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Uu() {
      var e,
        t,
        a,
        n = s * 306 + 146,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === ha ? ((t = ha), (s += 9)) : ((t = r), h === 0 && P(zp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Bu() {
      var e,
        t,
        a,
        n = s * 306 + 147,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === $a ? ((t = $a), (s += 10)) : ((t = r), h === 0 && P(Hp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Gu() {
      var e,
        t,
        a,
        n = s * 306 + 148,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 10) === xa ? ((t = xa), (s += 10)) : ((t = r), h === 0 && P(Vp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function qu() {
      var e,
        t,
        a,
        n = s * 306 + 149,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 13) === Pa ? ((t = Pa), (s += 13)) : ((t = r), h === 0 && P(Xp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ju() {
      var e,
        t,
        a,
        n = s * 306 + 150,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === ya ? ((t = ya), (s += 15)) : ((t = r), h === 0 && P(Kp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Wu() {
      var e,
        t,
        a,
        n = s * 306 + 151,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 15) === ma ? ((t = ma), (s += 15)) : ((t = r), h === 0 && P(Zp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Yu() {
      var e,
        t,
        a,
        n = s * 306 + 152,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 6) === Zr ? ((t = Zr), (s += 6)) : ((t = r), h === 0 && P(Qp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function un() {
      var e,
        t,
        a,
        n = s * 306 + 153,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Aa ? ((t = Aa), (s += 4)) : ((t = r), h === 0 && P(Jp)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function on() {
      var e,
        t,
        a,
        n = s * 306 + 154,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === ba ? ((t = ba), (s += 5)) : ((t = r), h === 0 && P(ev)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function zu() {
      var e,
        t,
        a,
        n = s * 306 + 155,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === ka ? ((t = ka), (s += 9)) : ((t = r), h === 0 && P(rv)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Hu() {
      var e,
        t,
        a,
        n = s * 306 + 156,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === Ea ? ((t = Ea), (s += 7)) : ((t = r), h === 0 && P(sv)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Vu() {
      var e,
        t,
        a,
        n = s * 306 + 157,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 5) === _a ? ((t = _a), (s += 5)) : ((t = r), h === 0 && P(tv)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Xu() {
      var e,
        t,
        a,
        n = s * 306 + 158,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 7) === wa ? ((t = wa), (s += 7)) : ((t = r), h === 0 && P(av)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ku() {
      var e,
        t,
        a,
        n = s * 306 + 159,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === Sa ? ((t = Sa), (s += 4)) : ((t = r), h === 0 && P(iv)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Zu() {
      var e,
        t,
        a,
        n = s * 306 + 160,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 9) === Da ? ((t = Da), (s += 9)) : ((t = r), h === 0 && P(nv)),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = D(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ad() {
      var e,
        t,
        a,
        n = s * 306 + 161,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = yo()),
          t !== r ? ((a = X()), ($ = e), (e = Ng(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function id() {
      var e,
        t,
        a,
        n = s * 306 + 162,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = yo()),
          t !== r ? ((a = X()), ($ = e), (e = Lg(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function nd() {
      var e,
        t,
        a,
        n = s * 306 + 163,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Po()),
          t !== r ? ((a = X()), ($ = e), (e = Ug(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function fd() {
      var e,
        t,
        a,
        n = s * 306 + 164,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Po()),
          t !== r ? ((a = X()), ($ = e), (e = Bg(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ld() {
      var e,
        t,
        a,
        n = s * 306 + 165,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 4) === be ? ((t = be), (s += 4)) : ((t = r), h === 0 && P(fv)),
          t === r && (f.substr(s, 5) === Ra ? ((t = Ra), (s += 5)) : ((t = r), h === 0 && P(lv))),
          t !== r
            ? ((a = S()), a !== r ? (($ = e), (e = Gg(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Qu() {
      var e,
        t,
        a = s * 306 + 166,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : (h++,
          (e = pf()),
          e === r &&
            ((e = vf()),
            e === r &&
              ((e = Qi()),
              e === r &&
                ((e = gf()),
                e === r &&
                  ((e = df()),
                  e === r &&
                    ((e = hf()),
                    e === r &&
                      ((e = $f()),
                      e === r &&
                        ((e = xf()),
                        e === r &&
                          ((e = Pf()),
                          e === r &&
                            ((e = yf()),
                            e === r &&
                              ((e = mf()),
                              e === r &&
                                ((e = Af()),
                                e === r &&
                                  ((e = bf()),
                                  e === r &&
                                    ((e = kf()),
                                    e === r &&
                                      ((e = Ef()),
                                      e === r &&
                                        ((e = _f()),
                                        e === r &&
                                          ((e = wf()),
                                          e === r &&
                                            ((e = Sf()),
                                            e === r &&
                                              ((e = Df()),
                                              e === r &&
                                                ((e = Rf()),
                                                e === r &&
                                                  ((e = Tf()),
                                                  e === r &&
                                                    ((e = Cf()),
                                                    e === r &&
                                                      ((e = Mf()),
                                                      e === r &&
                                                        ((e = If()),
                                                        e === r &&
                                                          ((e = Of()),
                                                          e === r &&
                                                            ((e = Ff()),
                                                            e === r &&
                                                              ((e = Nf()),
                                                              e === r &&
                                                                ((e = Lf()),
                                                                e === r &&
                                                                  ((e = Uf()),
                                                                  e === r &&
                                                                    ((e = Bf()),
                                                                    e === r &&
                                                                      ((e = Gf()),
                                                                      e === r &&
                                                                        ((e = qf()),
                                                                        e === r &&
                                                                          ((e = jf()),
                                                                          e === r &&
                                                                            ((e = Wf()),
                                                                            e === r &&
                                                                              ((e = Yf()),
                                                                              e === r &&
                                                                                ((e = zf()),
                                                                                e === r &&
                                                                                  ((e = Ji()),
                                                                                  e === r &&
                                                                                    ((e = en()),
                                                                                    e === r &&
                                                                                      ((e = rn()),
                                                                                      e === r &&
                                                                                        ((e = Hf()),
                                                                                        e === r &&
                                                                                          ((e = Vf()),
                                                                                          e === r &&
                                                                                            ((e = Xf()),
                                                                                            e === r &&
                                                                                              ((e =
                                                                                                Kf()),
                                                                                              e === r &&
                                                                                                ((e =
                                                                                                  sn()),
                                                                                                e ===
                                                                                                  r &&
                                                                                                  ((e =
                                                                                                    tn()),
                                                                                                  e ===
                                                                                                    r &&
                                                                                                    ((e =
                                                                                                      an()),
                                                                                                    e ===
                                                                                                      r &&
                                                                                                      ((e =
                                                                                                        nn()),
                                                                                                      e ===
                                                                                                        r &&
                                                                                                        ((e =
                                                                                                          fn()),
                                                                                                        e ===
                                                                                                          r &&
                                                                                                          ((e =
                                                                                                            ln()),
                                                                                                          e ===
                                                                                                            r &&
                                                                                                            ((e =
                                                                                                              Zf()),
                                                                                                            e ===
                                                                                                              r &&
                                                                                                              ((e =
                                                                                                                Qf()),
                                                                                                              e ===
                                                                                                                r &&
                                                                                                                ((e =
                                                                                                                  Jf()),
                                                                                                                e ===
                                                                                                                  r &&
                                                                                                                  ((e =
                                                                                                                    el()),
                                                                                                                  e ===
                                                                                                                    r &&
                                                                                                                    ((e =
                                                                                                                      rl()),
                                                                                                                    e ===
                                                                                                                      r &&
                                                                                                                      ((e =
                                                                                                                        sl()),
                                                                                                                      e ===
                                                                                                                        r &&
                                                                                                                        ((e =
                                                                                                                          tl()),
                                                                                                                        e ===
                                                                                                                          r &&
                                                                                                                          ((e =
                                                                                                                            al()),
                                                                                                                          e ===
                                                                                                                            r &&
                                                                                                                            ((e =
                                                                                                                              il()),
                                                                                                                            e ===
                                                                                                                              r &&
                                                                                                                              ((e =
                                                                                                                                nl()),
                                                                                                                              e ===
                                                                                                                                r &&
                                                                                                                                ((e =
                                                                                                                                  fl()),
                                                                                                                                e ===
                                                                                                                                  r &&
                                                                                                                                  ((e =
                                                                                                                                    ll()),
                                                                                                                                  e ===
                                                                                                                                    r &&
                                                                                                                                    ((e =
                                                                                                                                      ul()),
                                                                                                                                    e ===
                                                                                                                                      r &&
                                                                                                                                      ((e =
                                                                                                                                        ol()),
                                                                                                                                      e ===
                                                                                                                                        r &&
                                                                                                                                        ((e =
                                                                                                                                          cl()),
                                                                                                                                        e ===
                                                                                                                                          r &&
                                                                                                                                          ((e =
                                                                                                                                            pl()),
                                                                                                                                          e ===
                                                                                                                                            r &&
                                                                                                                                            ((e =
                                                                                                                                              vl()),
                                                                                                                                            e ===
                                                                                                                                              r &&
                                                                                                                                              ((e =
                                                                                                                                                gl()),
                                                                                                                                              e ===
                                                                                                                                                r &&
                                                                                                                                                ((e =
                                                                                                                                                  dl()),
                                                                                                                                                e ===
                                                                                                                                                  r &&
                                                                                                                                                  ((e =
                                                                                                                                                    hl()),
                                                                                                                                                  e ===
                                                                                                                                                    r &&
                                                                                                                                                    ((e =
                                                                                                                                                      $l()),
                                                                                                                                                    e ===
                                                                                                                                                      r &&
                                                                                                                                                      ((e =
                                                                                                                                                        xl()),
                                                                                                                                                      e ===
                                                                                                                                                        r &&
                                                                                                                                                        ((e =
                                                                                                                                                          Pl()),
                                                                                                                                                        e ===
                                                                                                                                                          r &&
                                                                                                                                                          ((e =
                                                                                                                                                            yl()),
                                                                                                                                                          e ===
                                                                                                                                                            r &&
                                                                                                                                                            ((e =
                                                                                                                                                              ml()),
                                                                                                                                                            e ===
                                                                                                                                                              r &&
                                                                                                                                                              ((e =
                                                                                                                                                                Al()),
                                                                                                                                                              e ===
                                                                                                                                                                r &&
                                                                                                                                                                ((e =
                                                                                                                                                                  bl()),
                                                                                                                                                                e ===
                                                                                                                                                                  r &&
                                                                                                                                                                  ((e =
                                                                                                                                                                    kl()),
                                                                                                                                                                  e ===
                                                                                                                                                                    r &&
                                                                                                                                                                    ((e =
                                                                                                                                                                      El()),
                                                                                                                                                                    e ===
                                                                                                                                                                      r &&
                                                                                                                                                                      ((e =
                                                                                                                                                                        _l()),
                                                                                                                                                                      e ===
                                                                                                                                                                        r &&
                                                                                                                                                                        ((e =
                                                                                                                                                                          wl()),
                                                                                                                                                                        e ===
                                                                                                                                                                          r &&
                                                                                                                                                                          ((e =
                                                                                                                                                                            Sl()),
                                                                                                                                                                          e ===
                                                                                                                                                                            r &&
                                                                                                                                                                            ((e =
                                                                                                                                                                              Dl()),
                                                                                                                                                                            e ===
                                                                                                                                                                              r &&
                                                                                                                                                                              ((e =
                                                                                                                                                                                Rl()),
                                                                                                                                                                              e ===
                                                                                                                                                                                r &&
                                                                                                                                                                                ((e =
                                                                                                                                                                                  Tl()),
                                                                                                                                                                                e ===
                                                                                                                                                                                  r &&
                                                                                                                                                                                  ((e =
                                                                                                                                                                                    Cl()),
                                                                                                                                                                                  e ===
                                                                                                                                                                                    r &&
                                                                                                                                                                                    ((e =
                                                                                                                                                                                      Ml()),
                                                                                                                                                                                    e ===
                                                                                                                                                                                      r &&
                                                                                                                                                                                      ((e =
                                                                                                                                                                                        Il()),
                                                                                                                                                                                      e ===
                                                                                                                                                                                        r &&
                                                                                                                                                                                        ((e =
                                                                                                                                                                                          Ol()),
                                                                                                                                                                                        e ===
                                                                                                                                                                                          r &&
                                                                                                                                                                                          ((e =
                                                                                                                                                                                            Fl()),
                                                                                                                                                                                          e ===
                                                                                                                                                                                            r &&
                                                                                                                                                                                            ((e =
                                                                                                                                                                                              Nl()),
                                                                                                                                                                                            e ===
                                                                                                                                                                                              r &&
                                                                                                                                                                                              ((e =
                                                                                                                                                                                                Ll()),
                                                                                                                                                                                              e ===
                                                                                                                                                                                                r &&
                                                                                                                                                                                                ((e =
                                                                                                                                                                                                  Ul()),
                                                                                                                                                                                                e ===
                                                                                                                                                                                                  r &&
                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                    Bl()),
                                                                                                                                                                                                  e ===
                                                                                                                                                                                                    r &&
                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                      Gl()),
                                                                                                                                                                                                    e ===
                                                                                                                                                                                                      r &&
                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                        ql()),
                                                                                                                                                                                                      e ===
                                                                                                                                                                                                        r &&
                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                          jl()),
                                                                                                                                                                                                        e ===
                                                                                                                                                                                                          r &&
                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                            Wl()),
                                                                                                                                                                                                          e ===
                                                                                                                                                                                                            r &&
                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                              Yl()),
                                                                                                                                                                                                            e ===
                                                                                                                                                                                                              r &&
                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                zl()),
                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                  Hl()),
                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                    Vl()),
                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                      Xl()),
                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                        Kl()),
                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                          Zl()),
                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                            Ql()),
                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                              Jl()),
                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                eu()),
                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                  ru()),
                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                    su()),
                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                      tu()),
                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                        au()),
                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                          iu()),
                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                            nu()),
                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                              fu()),
                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                lu()),
                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                  uu()),
                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                    ou()),
                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                      cu()),
                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                        pu()),
                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                                          vu()),
                                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                                            gu()),
                                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                                              du()),
                                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                                hu()),
                                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                                  $u()),
                                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                                    xu()),
                                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                                      Pu()),
                                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                                        yu()),
                                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                                                          mu()),
                                                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                                                            Au()),
                                                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                                                              bu()),
                                                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                                                ku()),
                                                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                                                  Eu()),
                                                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                                                    _u()),
                                                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                                                      wu()),
                                                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                                                        Su()),
                                                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                                                                          Du()),
                                                                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                                                                            Ru()),
                                                                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                                                                              Tu()),
                                                                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                                                                Cu()),
                                                                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                                                                  Mu()),
                                                                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                                                                    Iu()),
                                                                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                                                                      Ou()),
                                                                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                                                                        Fu()),
                                                                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                                                                                          Nu()),
                                                                                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                                                                                            Lu()),
                                                                                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                                                                                              Uu()),
                                                                                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                                                                                Bu()),
                                                                                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                                                                                  Gu()),
                                                                                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                                                                                    qu()),
                                                                                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                                                                                      ju()),
                                                                                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                                                                                        Wu()),
                                                                                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                                                                                                          Yu()),
                                                                                                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                                                                                                            un()),
                                                                                                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                                                                                                              on()),
                                                                                                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                                                                                                zu()),
                                                                                                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                                                                                                  Hu()),
                                                                                                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                                                                                                    Vu()),
                                                                                                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                                                                                                      Xu()),
                                                                                                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                                                                                                        Ku()),
                                                                                                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                                                                                                        (e =
                                                                                                                                                                                                                                                                                                                                          Zu()))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))),
          h--,
          e === r && ((t = r), h === 0 && P(uv)),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function Ju() {
      var e,
        t,
        a,
        n = s * 306 + 167,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Qr ? ((t = Qr), (s += 2)) : ((t = r), h === 0 && P(ov)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function eo() {
      var e,
        t,
        a,
        n = s * 306 + 168,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Ta ? ((t = Ta), (s += 2)) : ((t = r), h === 0 && P(cv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ro() {
      var e,
        t,
        a,
        n = s * 306 + 169,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Jr ? ((t = Jr), (s += 2)) : ((t = r), h === 0 && P(pv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function so() {
      var e,
        t,
        a,
        n = s * 306 + 170,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Ca ? ((t = Ca), (s += 2)) : ((t = r), h === 0 && P(vv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function to() {
      var e,
        t,
        a,
        n = s * 306 + 171,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === l ? ((t = l), (s += 2)) : ((t = r), h === 0 && P(gv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ao() {
      var e,
        t,
        a,
        n = s * 306 + 172,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === L ? ((t = L), (s += 2)) : ((t = r), h === 0 && P(dv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function io() {
      var e,
        t,
        a,
        n = s * 306 + 173,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === er ? ((t = er), (s += 2)) : ((t = r), h === 0 && P(hv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function no() {
      var e,
        t,
        a,
        n = s * 306 + 174,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === ke ? ((t = ke), (s += 2)) : ((t = r), h === 0 && P($v)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function fo() {
      var e,
        t,
        a,
        n = s * 306 + 175,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === ir ? ((t = ir), (s += 2)) : ((t = r), h === 0 && P(xv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function lo() {
      var e,
        t,
        a,
        n = s * 306 + 176,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === T ? ((t = T), (s += 2)) : ((t = r), h === 0 && P(Pv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function uo() {
      var e,
        t,
        a,
        n = s * 306 + 177,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === R ? ((t = R), (s += 2)) : ((t = r), h === 0 && P(yv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ud() {
      var e,
        t,
        a,
        n = s * 306 + 178,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === rr ? ((t = rr), (s += 2)) : ((t = r), h === 0 && P(mv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function od() {
      var e,
        t,
        a,
        n = s * 306 + 179,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === di ? ((t = di), (s += 2)) : ((t = r), h === 0 && P(Av)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function cd() {
      var e,
        t,
        a,
        n = s * 306 + 180,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === hi ? ((t = hi), (s += 2)) : ((t = r), h === 0 && P(bv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function pd() {
      var e,
        t,
        a,
        n = s * 306 + 181,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === $i ? ((t = $i), (s += 2)) : ((t = r), h === 0 && P(kv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vd() {
      var e,
        t,
        a,
        n = s * 306 + 182,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 3) === xi ? ((t = xi), (s += 3)) : ((t = r), h === 0 && P(Ev)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function gd() {
      var e,
        t,
        a,
        n = s * 306 + 183,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 3) === Pi ? ((t = Pi), (s += 3)) : ((t = r), h === 0 && P(_v)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function dd() {
      var e,
        t,
        a,
        n = s * 306 + 184,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === yi ? ((t = yi), (s += 2)) : ((t = r), h === 0 && P(wv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function hd() {
      var e,
        t,
        a,
        n = s * 306 + 185,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Z ? ((t = Z), (s += 2)) : ((t = r), h === 0 && P(Sv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function $d() {
      var e,
        t,
        a,
        n = s * 306 + 186,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === ye ? ((t = ye), (s += 2)) : ((t = r), h === 0 && P(Dv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function xd() {
      var e,
        t,
        a,
        n = s * 306 + 187,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.substr(s, 2) === Ma ? ((t = Ma), (s += 2)) : ((t = r), h === 0 && P(Rv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function _e() {
      var e,
        t,
        a,
        n = s * 306 + 188,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 40 ? ((t = mi), s++) : ((t = r), h === 0 && P(Tv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function De() {
      var e,
        t,
        a,
        n = s * 306 + 189,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 41 ? ((t = le), s++) : ((t = r), h === 0 && P(Cv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function cn() {
      var e,
        t,
        a,
        n = s * 306 + 190,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 91 ? ((t = Ia), s++) : ((t = r), h === 0 && P(Mv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function pn() {
      var e,
        t,
        a,
        n = s * 306 + 191,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 93 ? ((t = sr), s++) : ((t = r), h === 0 && P(Iv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vr() {
      var e,
        t,
        a,
        n = s * 306 + 192,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 123 ? ((t = N), s++) : ((t = r), h === 0 && P(Ov)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function gr() {
      var e,
        t,
        a,
        n = s * 306 + 193,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 125 ? ((t = Ai), s++) : ((t = r), h === 0 && P(Fv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Pd() {
      var e,
        t,
        a,
        n = s * 306 + 194,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 46 ? ((t = es), s++) : ((t = r), h === 0 && P(Xn)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function pe() {
      var e,
        t,
        a,
        n = s * 306 + 195,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 44 ? ((t = Oa), s++) : ((t = r), h === 0 && P(Nv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vn() {
      var e,
        t,
        a,
        n = s * 306 + 196,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 58 ? ((t = bi), s++) : ((t = r), h === 0 && P(Lv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ks() {
      var e,
        t,
        a,
        n = s * 306 + 197,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 61 ? ((t = ki), s++) : ((t = r), h === 0 && P(Uv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function me() {
      var e,
        t,
        a,
        n = s * 306 + 198,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 59 ? ((t = Fa), s++) : ((t = r), h === 0 && P(Bv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function yd() {
      var e,
        t,
        a,
        n = s * 306 + 199,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 33 ? ((t = Na), s++) : ((t = r), h === 0 && P(Gv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function gn() {
      var e,
        t,
        a,
        n = s * 306 + 200,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 45 ? ((t = La), s++) : ((t = r), h === 0 && P(qv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function md() {
      var e,
        t,
        a,
        n = s * 306 + 201,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 126 ? ((t = Ua), s++) : ((t = r), h === 0 && P(jv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function dn() {
      var e,
        t,
        a,
        n = s * 306 + 202,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 43 ? ((t = Ba), s++) : ((t = r), h === 0 && P(Wv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function oo() {
      var e,
        t,
        a,
        n = s * 306 + 203,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 42 ? ((t = Ga), s++) : ((t = r), h === 0 && P(Yv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function co() {
      var e,
        t,
        a,
        n = s * 306 + 204,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 47 ? ((t = qa), s++) : ((t = r), h === 0 && P(zv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function po() {
      var e,
        t,
        a,
        n = s * 306 + 205,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 37 ? ((t = ja), s++) : ((t = r), h === 0 && P(Hv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function vo() {
      var e,
        t,
        a,
        n = s * 306 + 206,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 60 ? ((t = rs), s++) : ((t = r), h === 0 && P(Vv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function go() {
      var e,
        t,
        a,
        n = s * 306 + 207,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 62 ? ((t = ss), s++) : ((t = r), h === 0 && P(Xv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function ho() {
      var e,
        t,
        a,
        n = s * 306 + 208,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 124 ? ((t = Wa), s++) : ((t = r), h === 0 && P(Kv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function $o() {
      var e,
        t,
        a,
        n = s * 306 + 209,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 94 ? ((t = Ei), s++) : ((t = r), h === 0 && P(Zv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function xo() {
      var e,
        t,
        a,
        n = s * 306 + 210,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 38 ? ((t = ts), s++) : ((t = r), h === 0 && P(Qv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ad() {
      var e,
        t,
        a,
        n = s * 306 + 211,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          f.charCodeAt(s) === 63 ? ((t = _i), s++) : ((t = r), h === 0 && P(Jv)),
          t !== r ? ((a = X()), ($ = e), (e = J(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Ae() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 212,
        W = c[E];
      if (W) return ((s = W.nextPos), W.result);
      if (
        ((e = s), (t = s), h++, (a = Qu()), h--, a === r ? (t = void 0) : ((s = t), (t = r)), t !== r)
      ) {
        if (
          ((a = s),
          (n = s),
          ls.test(f.charAt(s)) ? ((i = f.charAt(s)), s++) : ((i = r), h === 0 && P(Kn)),
          i !== r)
        ) {
          for (
            d = [], We.test(f.charAt(s)) ? ((m = f.charAt(s)), s++) : ((m = r), h === 0 && P(As));
            m !== r;

          )
            (d.push(m), We.test(f.charAt(s)) ? ((m = f.charAt(s)), s++) : ((m = r), h === 0 && P(As)));
          ((i = [i, d]), (n = i));
        } else ((s = n), (n = r));
        (n !== r ? (a = f.substring(a, s)) : (a = n),
          a !== r ? ((n = X()), ($ = e), (e = qg(a, n))) : ((s = e), (e = r)));
      } else ((s = e), (e = r));
      return ((c[E] = { nextPos: s, result: e }), e);
    }
    function Es() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 213,
        W = c[E];
      if (W) return ((s = W.nextPos), W.result);
      if (
        ((e = s), (t = s), h++, (a = Qu()), h--, a === r ? (t = void 0) : ((s = t), (t = r)), t !== r)
      ) {
        if (
          ((a = s),
          (n = s),
          ls.test(f.charAt(s)) ? ((i = f.charAt(s)), s++) : ((i = r), h === 0 && P(Kn)),
          i !== r)
        ) {
          for (
            d = [], We.test(f.charAt(s)) ? ((m = f.charAt(s)), s++) : ((m = r), h === 0 && P(As));
            m !== r;

          )
            (d.push(m), We.test(f.charAt(s)) ? ((m = f.charAt(s)), s++) : ((m = r), h === 0 && P(As)));
          ((i = [i, d]), (n = i));
        } else ((s = n), (n = r));
        (n !== r ? (a = f.substring(a, s)) : (a = n),
          a !== r ? ((n = X()), ($ = e), (e = jg(a, n))) : ((s = e), (e = r)));
      } else ((s = e), (e = r));
      return ((c[E] = { nextPos: s, result: e }), e);
    }
    function Po() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 214,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = s),
          (a = Ed()),
          a !== r ? ((n = hn()), n === r && (n = null), (a = [a, n]), (t = a)) : ((s = t), (t = r)),
          t !== r ? (e = f.substring(e, s)) : (e = t),
          e === r &&
            ((e = s),
            (t = s),
            (a = bd()),
            a !== r ? ((n = hn()), n === r && (n = null), (a = [a, n]), (t = a)) : ((s = t), (t = r)),
            t !== r ? (e = f.substring(e, s)) : (e = t),
            e === r &&
              ((e = s),
              (t = s),
              (a = kd()),
              a !== r ? ((n = hn()), n === r && (n = null), (a = [a, n]), (t = a)) : ((s = t), (t = r)),
              t !== r ? (e = f.substring(e, s)) : (e = t))),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function hn() {
      var e,
        t = s * 306 + 215,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : (wi.test(f.charAt(s)) ? ((e = f.charAt(s)), s++) : ((e = r), h === 0 && P(eg)),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function bd() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 216,
        m = c[d];
      if (m) return ((s = m.nextPos), m.result);
      if (
        ((e = s),
        (t = s),
        he.test(f.charAt(s)) ? ((a = f.charAt(s)), s++) : ((a = r), h === 0 && P(rg)),
        a !== r)
      ) {
        for (n = [], i = ri(); i !== r; ) (n.push(i), (i = ri()));
        ((a = [a, n]), (t = a));
      } else ((s = t), (t = r));
      return (t !== r ? (e = f.substring(e, s)) : (e = t), (c[d] = { nextPos: s, result: e }), e);
    }
    function kd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 217,
        d = c[i];
      if (d) return ((s = d.nextPos), d.result);
      if (((e = s), f.charCodeAt(s) === 48 ? ((t = nr), s++) : ((t = r), h === 0 && P(Zn)), t !== r)) {
        for (
          a = [], us.test(f.charAt(s)) ? ((n = f.charAt(s)), s++) : ((n = r), h === 0 && P(Qn));
          n !== r;

        )
          (a.push(n), us.test(f.charAt(s)) ? ((n = f.charAt(s)), s++) : ((n = r), h === 0 && P(Qn)));
        ((t = [t, a]), (e = t));
      } else ((s = e), (e = r));
      return ((c[i] = { nextPos: s, result: e }), e);
    }
    function Ed() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 218,
        m = c[d];
      if (m) return ((s = m.nextPos), m.result);
      if (((e = s), f.charCodeAt(s) === 48 ? ((t = nr), s++) : ((t = r), h === 0 && P(Zn)), t !== r))
        if ((Vn.test(f.charAt(s)) ? ((a = f.charAt(s)), s++) : ((a = r), h === 0 && P(sg)), a !== r)) {
          for (
            n = [], za.test(f.charAt(s)) ? ((i = f.charAt(s)), s++) : ((i = r), h === 0 && P(Jn));
            i !== r;

          )
            (n.push(i), za.test(f.charAt(s)) ? ((i = f.charAt(s)), s++) : ((i = r), h === 0 && P(Jn)));
          ((t = [t, a, n]), (e = t));
        } else ((s = e), (e = r));
      else ((s = e), (e = r));
      return ((c[d] = { nextPos: s, result: e }), e);
    }
    function ri() {
      var e,
        t = s * 306 + 219,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : (Si.test(f.charAt(s)) ? ((e = f.charAt(s)), s++) : ((e = r), h === 0 && P(tg)),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function yo() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 220,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : ((e = s),
          (t = s),
          (a = _d()),
          a !== r
            ? ((n = mo()),
              n === r && (n = null),
              (i = Ao()),
              i === r && (i = null),
              (a = [a, n, i]),
              (t = a))
            : ((s = t), (t = r)),
          t !== r ? (e = f.substring(e, s)) : (e = t),
          e === r &&
            ((e = s),
            (t = s),
            (a = si()),
            a !== r
              ? ((n = mo()),
                n !== r
                  ? ((i = Ao()), i === r && (i = null), (a = [a, n, i]), (t = a))
                  : ((s = t), (t = r)))
              : ((s = t), (t = r)),
            t !== r ? (e = f.substring(e, s)) : (e = t)),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function _d() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 221,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : ((e = s),
          (t = s),
          (a = si()),
          a === r && (a = null),
          f.charCodeAt(s) === 46 ? ((n = es), s++) : ((n = r), h === 0 && P(Xn)),
          n !== r ? ((i = si()), i === r && (i = null), (a = [a, n, i]), (t = a)) : ((s = t), (t = r)),
          t !== r ? (e = f.substring(e, s)) : (e = t),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function mo() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 222,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : (h++,
          (e = s),
          (t = s),
          Di.test(f.charAt(s)) ? ((a = f.charAt(s)), s++) : ((a = r), h === 0 && P(ig)),
          a !== r
            ? (Ri.test(f.charAt(s)) ? ((n = f.charAt(s)), s++) : ((n = r), h === 0 && P(ng)),
              n === r && (n = null),
              (i = si()),
              i !== r ? ((a = [a, n, i]), (t = a)) : ((s = t), (t = r)))
            : ((s = t), (t = r)),
          t !== r ? (e = f.substring(e, s)) : (e = t),
          h--,
          e === r && ((t = r), h === 0 && P(ag)),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function si() {
      var e,
        t,
        a,
        n = s * 306 + 223,
        i = c[n];
      if (i) return ((s = i.nextPos), i.result);
      if (((e = s), (t = []), (a = ri()), a !== r)) for (; a !== r; ) (t.push(a), (a = ri()));
      else t = r;
      return (t !== r ? (e = f.substring(e, s)) : (e = t), (c[n] = { nextPos: s, result: e }), e);
    }
    function Ao() {
      var e,
        t = s * 306 + 224,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : (Ti.test(f.charAt(s)) ? ((e = f.charAt(s)), s++) : ((e = r), h === 0 && P(fg)),
          e === r &&
            (f.substr(s, 2) === as ? ((e = as), (s += 2)) : ((e = r), h === 0 && P(lg)),
            e === r && (f.substr(s, 2) === is ? ((e = is), (s += 2)) : ((e = r), h === 0 && P(ug)))),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function wd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 225,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : (h++,
          (e = ad()),
          e === r &&
            ((e = nd()),
            e === r &&
              ((e = fd()),
              e === r &&
                ((e = ld()),
                e === r &&
                  ((e = id()),
                  e === r &&
                    ((e = s),
                    (t = _e()),
                    t !== r
                      ? ((a = Me()),
                        a !== r
                          ? ((n = De()), n !== r ? (($ = e), (e = Wg(t, a, n))) : ((s = e), (e = r)))
                          : ((s = e), (e = r)))
                      : ((s = e), (e = r)),
                    e === r && ((e = s), (t = Ae()), t !== r && (($ = e), (t = Yg(t))), (e = t))))))),
          h--,
          e === r && ((t = r), h === 0 && P(og)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Sd() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 226,
        m = c[d];
      if (m) return ((s = m.nextPos), m.result);
      if (((e = s), (t = s), (a = Dd()), a !== r)) {
        for (n = [], i = ti(); i !== r; ) (n.push(i), (i = ti()));
        ((a = [a, n]), (t = a));
      } else ((s = t), (t = r));
      if (t === r)
        if (((t = s), (a = wd()), a !== r)) {
          for (n = [], i = ti(); i !== r; ) (n.push(i), (i = ti()));
          ((a = [a, n]), (t = a));
        } else ((s = t), (t = r));
      return (t !== r && (($ = e), (t = zg(t))), (e = t), (c[d] = { nextPos: s, result: e }), e);
    }
    function ti() {
      var e,
        t = s * 306 + 227,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = bo()),
          e === r && ((e = ko()), e === r && ((e = ro()), e === r && (e = so()))),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function bo() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 228,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = cn()),
          t !== r
            ? ((a = Me()),
              a !== r
                ? ((n = pn()), n !== r ? (($ = e), (e = Hg(t, a, n))) : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function ko() {
      var e,
        t,
        a,
        n = s * 306 + 229,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Pd()),
          t !== r
            ? ((a = Ae()), a !== r ? (($ = e), (e = Vg(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Dd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 230,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = Rd()),
          t !== r
            ? ((a = Eo()),
              a === r && (a = null),
              (n = De()),
              n !== r ? (($ = e), (e = Xg(t, a, n))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Eo() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 231,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = un()), t !== r && (($ = e), (t = Kg(t))), (e = t), e === r))
        if (((e = s), (t = Be()), t !== r)) {
          for (
            a = [],
              n = s,
              i = pe(),
              i !== r
                ? ((d = Be()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
                : ((s = n), (n = r));
            n !== r;

          )
            (a.push(n),
              (n = s),
              (i = pe()),
              i !== r
                ? ((d = Be()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
                : ((s = n), (n = r)));
          (($ = e), (e = Zg(t, a)));
        } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function Rd() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 232,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : ((e = s),
          (t = s),
          (a = Td()),
          a !== r
            ? ((n = _o()),
              n !== r
                ? ((i = _e()), i !== r ? (($ = t), (t = tf(a, n, i))) : ((s = t), (t = r)))
                : ((s = t), (t = r)))
            : ((s = t), (t = r)),
          t === r &&
            ((t = s),
            (a = Ss()),
            a !== r
              ? ((n = _o()),
                n === r && (n = null),
                (i = _e()),
                i !== r ? (($ = t), (t = tf(a, n, i))) : ((s = t), (t = r)))
              : ((s = t), (t = r))),
          t !== r && (($ = e), (t = Qg(t))),
          (e = t),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function _o() {
      var e,
        t = s * 306 + 233,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = bo()), e === r && (e = ko()), (c[t] = { nextPos: s, result: e }), e);
    }
    function Td() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 234,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : ((e = s),
          (t = Ss()),
          t !== r
            ? ((a = _e()),
              a !== r
                ? ((n = Eo()),
                  n === r && (n = null),
                  (i = De()),
                  i !== r ? (($ = e), (e = Jg(t, a, n, i))) : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function _s() {
      var e,
        t,
        a,
        n = s * 306 + 235,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : (h++,
          (e = Sd()),
          e === r &&
            ((e = s),
            (t = ro()),
            t === r &&
              ((t = so()),
              t === r &&
                ((t = dn()), t === r && ((t = gn()), t === r && ((t = yd()), t === r && (t = md()))))),
            t !== r
              ? ((a = _s()), a !== r ? (($ = e), (e = e0(t, a))) : ((s = e), (e = r)))
              : ((s = e), (e = r))),
          h--,
          e === r && ((t = r), h === 0 && P(cg)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function $n() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 236,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = _s()), t !== r)) {
        for (
          a = [],
            n = s,
            i = oo(),
            i === r && ((i = co()), i === r && (i = po())),
            i !== r
              ? ((d = _s()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = oo()),
            i === r && ((i = co()), i === r && (i = po())),
            i !== r
              ? ((d = _s()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function xn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 237,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = $n()), t !== r)) {
        for (
          a = [],
            n = s,
            i = dn(),
            i === r && (i = gn()),
            i !== r
              ? ((d = $n()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = dn()),
            i === r && (i = gn()),
            i !== r
              ? ((d = $n()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function Pn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 238,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = xn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = eo(),
            i === r && (i = Ju()),
            i !== r
              ? ((d = xn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = eo()),
            i === r && (i = Ju()),
            i !== r
              ? ((d = xn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function yn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 239,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = Pn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = to(),
            i === r && ((i = ao()), i === r && ((i = vo()), i === r && (i = go()))),
            i !== r
              ? ((d = Pn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = to()),
            i === r && ((i = ao()), i === r && ((i = vo()), i === r && (i = go()))),
            i !== r
              ? ((d = Pn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function mn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 240,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if ((h++, (e = s), (t = yn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = io(),
            i === r && (i = no()),
            i !== r
              ? ((d = yn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = io()),
            i === r && (i = no()),
            i !== r
              ? ((d = yn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return (h--, e === r && ((t = r), h === 0 && P(pg)), (c[m] = { nextPos: s, result: e }), e);
    }
    function An() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 241,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if ((h++, (e = s), (t = mn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = xo(),
            i !== r
              ? ((d = mn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = xo()),
            i !== r
              ? ((d = mn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return (h--, e === r && ((t = r), h === 0 && P(vg)), (c[m] = { nextPos: s, result: e }), e);
    }
    function bn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 242,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = An()), t !== r)) {
        for (
          a = [],
            n = s,
            i = $o(),
            i !== r
              ? ((d = An()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = $o()),
            i !== r
              ? ((d = An()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function kn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 243,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = bn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = ho(),
            i !== r
              ? ((d = bn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = ho()),
            i !== r
              ? ((d = bn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function En() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 244,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = kn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = fo(),
            i !== r
              ? ((d = kn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = fo()),
            i !== r
              ? ((d = kn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function _n() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 245,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = En()), t !== r)) {
        for (
          a = [],
            n = s,
            i = uo(),
            i !== r
              ? ((d = En()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = uo()),
            i !== r
              ? ((d = En()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function Cd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 246,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = _n()), t !== r)) {
        for (
          a = [],
            n = s,
            i = lo(),
            i !== r
              ? ((d = _n()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = lo()),
            i !== r
              ? ((d = _n()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function ai() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 247,
        W = c[E];
      return W
        ? ((s = W.nextPos), W.result)
        : ((e = s),
          (t = Cd()),
          t !== r
            ? ((a = s),
              (n = Ad()),
              n !== r
                ? ((i = Me()),
                  i !== r
                    ? ((d = vn()),
                      d !== r
                        ? ((m = Be()), m !== r ? (($ = a), (a = r0(t, n, i, d, m))) : ((s = a), (a = r)))
                        : ((s = a), (a = r)))
                    : ((s = a), (a = r)))
                : ((s = a), (a = r)),
              a === r && (a = null),
              ($ = e),
              (e = s0(t, a)))
            : ((s = e), (e = r)),
          (c[E] = { nextPos: s, result: e }),
          e);
    }
    function Be() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 248,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = _s()),
          t !== r
            ? ((a = Md()),
              a !== r
                ? ((n = Be()), n !== r ? (($ = e), (e = t0(t, a, n))) : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          e === r && (e = ai()),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Md() {
      var e,
        t,
        a = s * 306 + 249,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : (h++,
          (e = ks()),
          e === r &&
            ((e = ud()),
            e === r &&
              ((e = od()),
              e === r &&
                ((e = pd()),
                e === r &&
                  ((e = cd()),
                  e === r &&
                    ((e = xd()),
                    e === r &&
                      ((e = vd()),
                      e === r &&
                        ((e = gd()),
                        e === r && ((e = dd()), e === r && ((e = hd()), e === r && (e = $d())))))))))),
          h--,
          e === r && ((t = r), h === 0 && P(gg)),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function Me() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 250,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if ((h++, (e = s), (t = Be()), t !== r)) {
        for (
          a = [],
            n = s,
            i = pe(),
            i !== r
              ? ((d = Be()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = pe()),
            i !== r
              ? ((d = Be()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = Se(t, a)));
      } else ((s = e), (e = r));
      return (h--, e === r && ((t = r), h === 0 && P(dg)), (c[m] = { nextPos: s, result: e }), e);
    }
    function wn() {
      var e,
        t,
        a = s * 306 + 251,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : ((e = s),
          (t = Fd()),
          t === r && ((t = Od()), t === r && ((t = Id()), t === r && (t = qd()))),
          t !== r && (($ = e), (t = a0(t))),
          (e = t),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function Id() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 252,
        W = c[E];
      if (W) return ((s = W.nextPos), W.result);
      if (((e = s), (t = Rn()), t !== r)) {
        for (
          a = Ae(),
            a === r && (a = null),
            n = [],
            i = s,
            d = pe(),
            d !== r
              ? ((m = Ae()), m !== r ? ((d = [d, m]), (i = d)) : ((s = i), (i = r)))
              : ((s = i), (i = r));
          i !== r;

        )
          (n.push(i),
            (i = s),
            (d = pe()),
            d !== r
              ? ((m = Ae()), m !== r ? ((d = [d, m]), (i = d)) : ((s = i), (i = r)))
              : ((s = i), (i = r)));
        ((i = me()), i !== r ? (($ = e), (e = i0(t, a, n, i))) : ((s = e), (e = r)));
      } else ((s = e), (e = r));
      return ((c[E] = { nextPos: s, result: e }), e);
    }
    function Od() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W = s * 306 + 253,
        ne = c[W];
      return ne
        ? ((s = ne.nextPos), ne.result)
        : ((e = s),
          (t = Rn()),
          t !== r
            ? ((a = Ae()),
              a !== r
                ? ((n = vr()),
                  n !== r
                    ? ((i = To()),
                      i !== r
                        ? ((d = gr()),
                          d !== r
                            ? ((m = ii()),
                              m === r && (m = null),
                              (E = me()),
                              E !== r ? (($ = e), (e = n0(t, a, n, i, d, m, E))) : ((s = e), (e = r)))
                            : ((s = e), (e = r)))
                        : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[W] = { nextPos: s, result: e }),
          e);
    }
    function Fd() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 254,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : (h++,
          (e = s),
          (t = Zu()),
          t !== r
            ? ((a = Tn()),
              a !== r
                ? ((n = Ss()),
                  n !== r
                    ? ((i = me()), i !== r ? (($ = e), (e = f0(t, a, n, i))) : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P(hg)),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function Nd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 255,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : (h++,
          (e = s),
          (t = Ld()),
          t !== r
            ? ((a = wo()),
              a === r && (a = null),
              (n = De()),
              n !== r ? (($ = e), (e = l0(t, a, n))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P($g)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Ld() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 256,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : (h++,
          (e = s),
          (t = ws()),
          t !== r
            ? ((a = Ae()),
              a !== r
                ? ((n = _e()), n !== r ? (($ = e), (e = u0(t, a, n))) : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P(xg)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Ud() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 257,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : (h++,
          (e = s),
          (t = Bd()),
          t !== r
            ? ((a = wo()),
              a === r && (a = null),
              (n = De()),
              n !== r ? (($ = e), (e = o0(t, a, n))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P(Pg)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Bd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 258,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : (h++,
          (e = s),
          (t = ws()),
          t !== r
            ? ((a = Ae()),
              a !== r
                ? ((n = _e()), n !== r ? (($ = e), (e = c0(t, a, n))) : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P(yg)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function wo() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 259,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if ((h++, (e = s), (t = Sn()), t !== r)) {
        for (
          a = [],
            n = s,
            i = pe(),
            i !== r
              ? ((d = Sn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = pe()),
            i !== r
              ? ((d = Sn()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        (($ = e), (e = p0(t, a)));
      } else ((s = e), (e = r));
      return (h--, e === r && ((t = r), h === 0 && P(mg)), (c[m] = { nextPos: s, result: e }), e);
    }
    function Sn() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 260,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      for (h++, e = s, t = [], a = So(); a !== r; ) (t.push(a), (a = So()));
      return (
        (a = Ss()),
        a !== r
          ? ((n = s),
            (i = Ae()),
            i !== r ? ((d = Ds()), d === r && (d = null), (i = [i, d]), (n = i)) : ((s = n), (n = r)),
            n === r && (n = null),
            ($ = e),
            (e = v0(t, a, n)))
          : ((s = e), (e = r)),
        h--,
        e === r && ((t = r), h === 0 && P(Ag)),
        (c[m] = { nextPos: s, result: e }),
        e
      );
    }
    function So() {
      var e,
        t = s * 306 + 261,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = Qi()),
          e === r &&
            ((e = Ji()),
            e === r &&
              ((e = en()), e === r && ((e = rn()), e === r && ((e = Gd()), e === r && (e = Tn()))))),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function Gd() {
      var e,
        t = s * 306 + 262,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = tn()),
          e === r &&
            ((e = an()), e === r && ((e = nn()), e === r && ((e = fn()), e === r && (e = ln())))),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function qd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 263,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = s), (t = jd()), t !== r)) {
        for (
          a = [],
            n = s,
            i = pe(),
            i !== r
              ? ((d = Do()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r));
          n !== r;

        )
          (a.push(n),
            (n = s),
            (i = pe()),
            i !== r
              ? ((d = Do()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
              : ((s = n), (n = r)));
        ((n = me()), n !== r ? (($ = e), (e = g0(t, a, n))) : ((s = e), (e = r)));
      } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function Do() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 264,
        E = c[m];
      return E
        ? ((s = E.nextPos), E.result)
        : ((e = s),
          (t = Ae()),
          t !== r
            ? ((a = Ds()),
              a === r && (a = null),
              (n = s),
              (i = ks()),
              i !== r
                ? ((d = dr()), d !== r ? ((i = [i, d]), (n = i)) : ((s = n), (n = r)))
                : ((s = n), (n = r)),
              n === r && (n = null),
              ($ = e),
              (e = d0(t, a, n)))
            : ((s = e), (e = r)),
          (c[m] = { nextPos: s, result: e }),
          e);
    }
    function jd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W = s * 306 + 265,
        ne = c[W];
      return ne
        ? ((s = ne.nextPos), ne.result)
        : ((e = s),
          (t = ws()),
          t !== r
            ? ((a = s),
              (n = Ae()),
              n !== r
                ? ((i = Ds()),
                  i === r && (i = null),
                  (d = s),
                  (m = ks()),
                  m !== r
                    ? ((E = dr()), E !== r ? ((m = [m, E]), (d = m)) : ((s = d), (d = r)))
                    : ((s = d), (d = r)),
                  d === r && (d = null),
                  (n = [n, i, d]),
                  (a = n))
                : ((s = a), (a = r)),
              a === r && (a = null),
              ($ = e),
              (e = h0(t, a)))
            : ((s = e), (e = r)),
          (c[W] = { nextPos: s, result: e }),
          e);
    }
    function ws() {
      var e,
        t,
        a,
        n = s * 306 + 266,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Rn()),
          t === r && (t = null),
          (a = Ss()),
          a !== r ? (($ = e), (e = $0(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Wd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W,
        ne = s * 306 + 267,
        de = c[ne];
      if (de) return ((s = de.nextPos), de.result);
      if (((e = s), (t = nl()), t !== r))
        if (((a = _e()), a !== r)) {
          if (((n = s), (i = Dn()), i !== r)) {
            for (
              d = [],
                m = s,
                E = pe(),
                E !== r
                  ? ((W = Dn()), W !== r ? ((E = [E, W]), (m = E)) : ((s = m), (m = r)))
                  : ((s = m), (m = r));
              m !== r;

            )
              (d.push(m),
                (m = s),
                (E = pe()),
                E !== r
                  ? ((W = Dn()), W !== r ? ((E = [E, W]), (m = E)) : ((s = m), (m = r)))
                  : ((s = m), (m = r)));
            (($ = n), (n = x0(t, a, i, d)));
          } else ((s = n), (n = r));
          n !== r
            ? ((i = De()), i !== r ? (($ = e), (e = P0(t, a, n, i))) : ((s = e), (e = r)))
            : ((s = e), (e = r));
        } else ((s = e), (e = r));
      else ((s = e), (e = r));
      return ((c[ne] = { nextPos: s, result: e }), e);
    }
    function Dn() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 268,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : ((e = s),
          (t = Ae()),
          t !== r
            ? ((a = s),
              (n = ks()),
              n !== r
                ? ((i = ai()), i !== r ? ((n = [n, i]), (a = n)) : ((s = a), (a = r)))
                : ((s = a), (a = r)),
              a === r && (a = null),
              ($ = e),
              (e = y0(t, a)))
            : ((s = e), (e = r)),
          e === r && (e = sn()),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function Rn() {
      var e,
        t,
        a = s * 306 + 269,
        n = c[a];
      if (n) return ((s = n.nextPos), n.result);
      if (((e = []), (t = Ro()), t !== r)) for (; t !== r; ) (e.push(t), (t = Ro()));
      else e = r;
      return ((c[a] = { nextPos: s, result: e }), e);
    }
    function Ro() {
      var e,
        t,
        a = s * 306 + 270,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : (h++,
          (e = zd()),
          e === r &&
            ((e = Wd()),
            e === r &&
              ((e = Tn()), e === r && ((e = Yd()), e === r && ((e = zu()), e === r && (e = Hu()))))),
          h--,
          e === r && ((t = r), h === 0 && P(bg)),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function Yd() {
      var e,
        t,
        a = s * 306 + 271,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : (h++,
          (e = il()),
          e === r && ((e = al()), e === r && (e = tl())),
          h--,
          e === r && ((t = r), h === 0 && P(kg)),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function zd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W,
        ne = s * 306 + 272,
        de = c[ne];
      if (de) return ((s = de.nextPos), de.result);
      if (
        (h++,
        (e = Qi()),
        e === r &&
          ((e = rn()),
          e === r &&
            ((e = Ji()),
            e === r &&
              ((e = en()),
              e === r &&
                ((e = zf()),
                e === r &&
                  ((e = Vf()),
                  e === r &&
                    ((e = Xf()),
                    e === r &&
                      ((e = Hf()),
                      e === r &&
                        ((e = Kf()),
                        e === r &&
                          ((e = sn()),
                          e === r &&
                            ((e = tn()),
                            e === r &&
                              ((e = an()),
                              e === r &&
                                ((e = nn()),
                                e === r &&
                                  ((e = fn()),
                                  e === r &&
                                    ((e = ln()),
                                    e === r &&
                                      ((e = vf()), e === r && ((e = pf()), e === r)))))))))))))))))
      )
        if (((e = s), (t = Rf()), t !== r)) {
          if (((a = s), (n = _e()), n !== r))
            if (((i = Es()), i !== r)) {
              for (
                d = [],
                  m = s,
                  E = pe(),
                  E !== r
                    ? ((W = Es()), W !== r ? ((E = [E, W]), (m = E)) : ((s = m), (m = r)))
                    : ((s = m), (m = r));
                m !== r;

              )
                (d.push(m),
                  (m = s),
                  (E = pe()),
                  E !== r
                    ? ((W = Es()), W !== r ? ((E = [E, W]), (m = E)) : ((s = m), (m = r)))
                    : ((s = m), (m = r)));
              ((m = De()), m !== r ? (($ = a), (a = m0(t, n, i, d, m))) : ((s = a), (a = r)));
            } else ((s = a), (a = r));
          else ((s = a), (a = r));
          (a === r && (a = null), ($ = e), (e = A0(t, a)));
        } else ((s = e), (e = r));
      return (h--, e === r && ((t = r), h === 0 && P(Eg)), (c[ne] = { nextPos: s, result: e }), e);
    }
    function Ss() {
      var e,
        t,
        a,
        n = s * 306 + 273,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : (h++,
          (e = s),
          (t = Hd()),
          t !== r ? ((a = Ds()), a === r && (a = null), ($ = e), (e = b0(t, a))) : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P(ef)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Hd() {
      var e,
        t,
        a = s * 306 + 274,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : (h++,
          (e = un()),
          e === r &&
            ((e = df()),
            e === r &&
              ((e = hf()),
              e === r &&
                ((e = $f()),
                e === r &&
                  ((e = xf()),
                  e === r &&
                    ((e = gf()),
                    e === r &&
                      ((e = Bf()),
                      e === r &&
                        ((e = Gf()),
                        e === r &&
                          ((e = qf()),
                          e === r &&
                            ((e = Zf()),
                            e === r &&
                              ((e = Qf()),
                              e === r &&
                                ((e = Jf()),
                                e === r &&
                                  ((e = Tf()),
                                  e === r &&
                                    ((e = Cf()),
                                    e === r &&
                                      ((e = Mf()),
                                      e === r &&
                                        ((e = If()),
                                        e === r &&
                                          ((e = Of()),
                                          e === r &&
                                            ((e = Ff()),
                                            e === r &&
                                              ((e = Nf()),
                                              e === r &&
                                                ((e = Lf()),
                                                e === r &&
                                                  ((e = Uf()),
                                                  e === r &&
                                                    ((e = jf()),
                                                    e === r &&
                                                      ((e = Wf()),
                                                      e === r &&
                                                        ((e = Yf()),
                                                        e === r &&
                                                          ((e = fl()),
                                                          e === r &&
                                                            ((e = ll()),
                                                            e === r &&
                                                              ((e = ul()),
                                                              e === r &&
                                                                ((e = ol()),
                                                                e === r &&
                                                                  ((e = cl()),
                                                                  e === r &&
                                                                    ((e = pl()),
                                                                    e === r &&
                                                                      ((e = vl()),
                                                                      e === r &&
                                                                        ((e = gl()),
                                                                        e === r &&
                                                                          ((e = dl()),
                                                                          e === r &&
                                                                            ((e = el()),
                                                                            e === r &&
                                                                              ((e = rl()),
                                                                              e === r &&
                                                                                ((e = sl()),
                                                                                e === r &&
                                                                                  ((e = hl()),
                                                                                  e === r &&
                                                                                    ((e = $l()),
                                                                                    e === r &&
                                                                                      ((e = xl()),
                                                                                      e === r &&
                                                                                        ((e = Pl()),
                                                                                        e === r &&
                                                                                          ((e = yl()),
                                                                                          e === r &&
                                                                                            ((e = ml()),
                                                                                            e === r &&
                                                                                              ((e =
                                                                                                Al()),
                                                                                              e === r &&
                                                                                                ((e =
                                                                                                  bl()),
                                                                                                e ===
                                                                                                  r &&
                                                                                                  ((e =
                                                                                                    kl()),
                                                                                                  e ===
                                                                                                    r &&
                                                                                                    ((e =
                                                                                                      El()),
                                                                                                    e ===
                                                                                                      r &&
                                                                                                      ((e =
                                                                                                        _l()),
                                                                                                      e ===
                                                                                                        r &&
                                                                                                        ((e =
                                                                                                          wl()),
                                                                                                        e ===
                                                                                                          r &&
                                                                                                          ((e =
                                                                                                            Sl()),
                                                                                                          e ===
                                                                                                            r &&
                                                                                                            ((e =
                                                                                                              Dl()),
                                                                                                            e ===
                                                                                                              r &&
                                                                                                              ((e =
                                                                                                                Rl()),
                                                                                                              e ===
                                                                                                                r &&
                                                                                                                ((e =
                                                                                                                  Tl()),
                                                                                                                e ===
                                                                                                                  r &&
                                                                                                                  ((e =
                                                                                                                    Cl()),
                                                                                                                  e ===
                                                                                                                    r &&
                                                                                                                    ((e =
                                                                                                                      Ml()),
                                                                                                                    e ===
                                                                                                                      r &&
                                                                                                                      ((e =
                                                                                                                        Il()),
                                                                                                                      e ===
                                                                                                                        r &&
                                                                                                                        ((e =
                                                                                                                          Ol()),
                                                                                                                        e ===
                                                                                                                          r &&
                                                                                                                          ((e =
                                                                                                                            Fl()),
                                                                                                                          e ===
                                                                                                                            r &&
                                                                                                                            ((e =
                                                                                                                              su()),
                                                                                                                            e ===
                                                                                                                              r &&
                                                                                                                              ((e =
                                                                                                                                tu()),
                                                                                                                              e ===
                                                                                                                                r &&
                                                                                                                                ((e =
                                                                                                                                  Nl()),
                                                                                                                                e ===
                                                                                                                                  r &&
                                                                                                                                  ((e =
                                                                                                                                    Ll()),
                                                                                                                                  e ===
                                                                                                                                    r &&
                                                                                                                                    ((e =
                                                                                                                                      Ul()),
                                                                                                                                    e ===
                                                                                                                                      r &&
                                                                                                                                      ((e =
                                                                                                                                        Bl()),
                                                                                                                                      e ===
                                                                                                                                        r &&
                                                                                                                                        ((e =
                                                                                                                                          Gl()),
                                                                                                                                        e ===
                                                                                                                                          r &&
                                                                                                                                          ((e =
                                                                                                                                            ql()),
                                                                                                                                          e ===
                                                                                                                                            r &&
                                                                                                                                            ((e =
                                                                                                                                              au()),
                                                                                                                                            e ===
                                                                                                                                              r &&
                                                                                                                                              ((e =
                                                                                                                                                jl()),
                                                                                                                                              e ===
                                                                                                                                                r &&
                                                                                                                                                ((e =
                                                                                                                                                  Wl()),
                                                                                                                                                e ===
                                                                                                                                                  r &&
                                                                                                                                                  ((e =
                                                                                                                                                    Yl()),
                                                                                                                                                  e ===
                                                                                                                                                    r &&
                                                                                                                                                    ((e =
                                                                                                                                                      zl()),
                                                                                                                                                    e ===
                                                                                                                                                      r &&
                                                                                                                                                      ((e =
                                                                                                                                                        Hl()),
                                                                                                                                                      e ===
                                                                                                                                                        r &&
                                                                                                                                                        ((e =
                                                                                                                                                          Vl()),
                                                                                                                                                        e ===
                                                                                                                                                          r &&
                                                                                                                                                          ((e =
                                                                                                                                                            iu()),
                                                                                                                                                          e ===
                                                                                                                                                            r &&
                                                                                                                                                            ((e =
                                                                                                                                                              Xl()),
                                                                                                                                                            e ===
                                                                                                                                                              r &&
                                                                                                                                                              ((e =
                                                                                                                                                                Kl()),
                                                                                                                                                              e ===
                                                                                                                                                                r &&
                                                                                                                                                                ((e =
                                                                                                                                                                  Zl()),
                                                                                                                                                                e ===
                                                                                                                                                                  r &&
                                                                                                                                                                  ((e =
                                                                                                                                                                    Ql()),
                                                                                                                                                                  e ===
                                                                                                                                                                    r &&
                                                                                                                                                                    ((e =
                                                                                                                                                                      Jl()),
                                                                                                                                                                    e ===
                                                                                                                                                                      r &&
                                                                                                                                                                      ((e =
                                                                                                                                                                        eu()),
                                                                                                                                                                      e ===
                                                                                                                                                                        r &&
                                                                                                                                                                        ((e =
                                                                                                                                                                          ru()),
                                                                                                                                                                        e ===
                                                                                                                                                                          r &&
                                                                                                                                                                          ((e =
                                                                                                                                                                            nu()),
                                                                                                                                                                          e ===
                                                                                                                                                                            r &&
                                                                                                                                                                            ((e =
                                                                                                                                                                              fu()),
                                                                                                                                                                            e ===
                                                                                                                                                                              r &&
                                                                                                                                                                              ((e =
                                                                                                                                                                                lu()),
                                                                                                                                                                              e ===
                                                                                                                                                                                r &&
                                                                                                                                                                                ((e =
                                                                                                                                                                                  uu()),
                                                                                                                                                                                e ===
                                                                                                                                                                                  r &&
                                                                                                                                                                                  ((e =
                                                                                                                                                                                    ou()),
                                                                                                                                                                                  e ===
                                                                                                                                                                                    r &&
                                                                                                                                                                                    ((e =
                                                                                                                                                                                      cu()),
                                                                                                                                                                                    e ===
                                                                                                                                                                                      r &&
                                                                                                                                                                                      ((e =
                                                                                                                                                                                        pu()),
                                                                                                                                                                                      e ===
                                                                                                                                                                                        r &&
                                                                                                                                                                                        ((e =
                                                                                                                                                                                          vu()),
                                                                                                                                                                                        e ===
                                                                                                                                                                                          r &&
                                                                                                                                                                                          ((e =
                                                                                                                                                                                            gu()),
                                                                                                                                                                                          e ===
                                                                                                                                                                                            r &&
                                                                                                                                                                                            ((e =
                                                                                                                                                                                              du()),
                                                                                                                                                                                            e ===
                                                                                                                                                                                              r &&
                                                                                                                                                                                              ((e =
                                                                                                                                                                                                hu()),
                                                                                                                                                                                              e ===
                                                                                                                                                                                                r &&
                                                                                                                                                                                                ((e =
                                                                                                                                                                                                  $u()),
                                                                                                                                                                                                e ===
                                                                                                                                                                                                  r &&
                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                    xu()),
                                                                                                                                                                                                  e ===
                                                                                                                                                                                                    r &&
                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                      Pu()),
                                                                                                                                                                                                    e ===
                                                                                                                                                                                                      r &&
                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                        yu()),
                                                                                                                                                                                                      e ===
                                                                                                                                                                                                        r &&
                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                          mu()),
                                                                                                                                                                                                        e ===
                                                                                                                                                                                                          r &&
                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                            Au()),
                                                                                                                                                                                                          e ===
                                                                                                                                                                                                            r &&
                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                              bu()),
                                                                                                                                                                                                            e ===
                                                                                                                                                                                                              r &&
                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                ku()),
                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                  Eu()),
                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                    _u()),
                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                      wu()),
                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                        Su()),
                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                          Du()),
                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                            Ru()),
                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                              Tu()),
                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                Cu()),
                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                  Mu()),
                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                    Iu()),
                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                      Ou()),
                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                        Fu()),
                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                          Nu()),
                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                          ((e =
                                                                                                                                                                                                                                            Lu()),
                                                                                                                                                                                                                                          e ===
                                                                                                                                                                                                                                            r &&
                                                                                                                                                                                                                                            ((e =
                                                                                                                                                                                                                                              Uu()),
                                                                                                                                                                                                                                            e ===
                                                                                                                                                                                                                                              r &&
                                                                                                                                                                                                                                              ((e =
                                                                                                                                                                                                                                                Bu()),
                                                                                                                                                                                                                                              e ===
                                                                                                                                                                                                                                                r &&
                                                                                                                                                                                                                                                ((e =
                                                                                                                                                                                                                                                  Gu()),
                                                                                                                                                                                                                                                e ===
                                                                                                                                                                                                                                                  r &&
                                                                                                                                                                                                                                                  ((e =
                                                                                                                                                                                                                                                    qu()),
                                                                                                                                                                                                                                                  e ===
                                                                                                                                                                                                                                                    r &&
                                                                                                                                                                                                                                                    ((e =
                                                                                                                                                                                                                                                      ju()),
                                                                                                                                                                                                                                                    e ===
                                                                                                                                                                                                                                                      r &&
                                                                                                                                                                                                                                                      ((e =
                                                                                                                                                                                                                                                        Wu()),
                                                                                                                                                                                                                                                      e ===
                                                                                                                                                                                                                                                        r &&
                                                                                                                                                                                                                                                        ((e =
                                                                                                                                                                                                                                                          Vd()),
                                                                                                                                                                                                                                                        e ===
                                                                                                                                                                                                                                                          r &&
                                                                                                                                                                                                                                                          (e =
                                                                                                                                                                                                                                                            Es())))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))),
          h--,
          e === r && ((t = r), h === 0 && P(ef)),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function Ds() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 275,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (
        (h++,
        (e = s),
        (t = []),
        (a = s),
        (n = cn()),
        n !== r
          ? ((i = ai()),
            i === r && (i = null),
            (d = pn()),
            d !== r ? (($ = a), (a = af(n, i, d))) : ((s = a), (a = r)))
          : ((s = a), (a = r)),
        a !== r)
      )
        for (; a !== r; )
          (t.push(a),
            (a = s),
            (n = cn()),
            n !== r
              ? ((i = ai()),
                i === r && (i = null),
                (d = pn()),
                d !== r ? (($ = a), (a = af(n, i, d))) : ((s = a), (a = r)))
              : ((s = a), (a = r)));
      else t = r;
      return (
        t !== r && (($ = e), (t = k0(t))),
        (e = t),
        h--,
        e === r && ((t = r), h === 0 && P(_g)),
        (c[m] = { nextPos: s, result: e }),
        e
      );
    }
    function Tn() {
      var e,
        t,
        a = s * 306 + 276,
        n = c[a];
      return n
        ? ((s = n.nextPos), n.result)
        : (h++,
          (e = Vu()),
          e === r && ((e = Xu()), e === r && (e = Ku())),
          h--,
          e === r && ((t = r), h === 0 && P(wg)),
          (c[a] = { nextPos: s, result: e }),
          e);
    }
    function Vd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 277,
        E = c[m];
      return E
        ? ((s = E.nextPos), E.result)
        : (h++,
          (e = s),
          (t = Yu()),
          t !== r
            ? ((a = Es()),
              a === r && (a = null),
              (n = vr()),
              n !== r
                ? ((i = To()),
                  i !== r
                    ? ((d = gr()), d !== r ? (($ = e), (e = E0(t, a, n, i, d))) : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          h--,
          e === r && ((t = r), h === 0 && P(Sg)),
          (c[m] = { nextPos: s, result: e }),
          e);
    }
    function To() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 278,
        d = c[i];
      if (d) return ((s = d.nextPos), d.result);
      if (
        ((e = []),
        (t = s),
        (a = Co()),
        a !== r
          ? ((n = me()), n !== r ? (($ = t), (t = nf(a, n))) : ((s = t), (t = r)))
          : ((s = t), (t = r)),
        t !== r)
      )
        for (; t !== r; )
          (e.push(t),
            (t = s),
            (a = Co()),
            a !== r
              ? ((n = me()), n !== r ? (($ = t), (t = nf(a, n))) : ((s = t), (t = r)))
              : ((s = t), (t = r)));
      else e = r;
      return ((c[i] = { nextPos: s, result: e }), e);
    }
    function Co() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 279,
        W = c[E];
      if (W) return ((s = W.nextPos), W.result);
      if (((e = s), (t = ws()), t !== r))
        if (((a = ii()), a !== r)) {
          for (
            n = [],
              i = s,
              d = pe(),
              d !== r
                ? ((m = ii()), m !== r ? ((d = [d, m]), (i = d)) : ((s = i), (i = r)))
                : ((s = i), (i = r));
            i !== r;

          )
            (n.push(i),
              (i = s),
              (d = pe()),
              d !== r
                ? ((m = ii()), m !== r ? ((d = [d, m]), (i = d)) : ((s = i), (i = r)))
                : ((s = i), (i = r)));
          (($ = e), (e = _0(t, a, n)));
        } else ((s = e), (e = r));
      else ((s = e), (e = r));
      return ((c[E] = { nextPos: s, result: e }), e);
    }
    function ii() {
      var e,
        t,
        a,
        n = s * 306 + 280,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Ae()),
          t !== r ? ((a = Ds()), a === r && (a = null), ($ = e), (e = w0(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function dr() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 281,
        W = c[E];
      if (W) return ((s = W.nextPos), W.result);
      if (((e = Be()), e === r))
        if (((e = s), (t = vr()), t !== r))
          if (((a = dr()), a !== r)) {
            for (
              n = [],
                i = s,
                d = pe(),
                d !== r
                  ? ((m = dr()), m !== r ? ((d = [d, m]), (i = d)) : ((s = i), (i = r)))
                  : ((s = i), (i = r));
              i !== r;

            )
              (n.push(i),
                (i = s),
                (d = pe()),
                d !== r
                  ? ((m = dr()), m !== r ? ((d = [d, m]), (i = d)) : ((s = i), (i = r)))
                  : ((s = i), (i = r)));
            ((i = pe()),
              i === r && (i = null),
              (d = gr()),
              d !== r ? (($ = e), (e = S0(t, a, n, i, d))) : ((s = e), (e = r)));
          } else ((s = e), (e = r));
        else ((s = e), (e = r));
      return ((c[E] = { nextPos: s, result: e }), e);
    }
    function Rs() {
      var e,
        t = s * 306 + 282,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = Xd()), e === r && (e = Mo()), (c[t] = { nextPos: s, result: e }), e);
    }
    function Mo() {
      var e,
        t = s * 306 + 283,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = e1()),
          e === r &&
            ((e = wn()),
            e === r &&
              ((e = Fo()),
              e === r &&
                ((e = Kd()), e === r && ((e = Zd()), e === r && ((e = Qd()), e === r && (e = Jd())))))),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function Xd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 284,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = s),
          (a = vr()),
          a !== r && (($ = t), (a = D0(a))),
          (t = a),
          t !== r
            ? ((a = Cn()),
              a === r && (a = null),
              (n = gr()),
              n !== r ? (($ = e), (e = R0(t, a, n))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Io() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 285,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = vr()),
          t !== r
            ? ((a = Cn()),
              a === r && (a = null),
              (n = gr()),
              n !== r ? (($ = e), (e = T0(t, a, n))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Oo() {
      var e,
        t = s * 306 + 286,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = Io()), e === r && (e = Mo()), (c[t] = { nextPos: s, result: e }), e);
    }
    function Cn() {
      var e,
        t,
        a = s * 306 + 287,
        n = c[a];
      if (n) return ((s = n.nextPos), n.result);
      if (((e = []), (t = Rs()), t === r && (t = ni()), t !== r))
        for (; t !== r; ) (e.push(t), (t = Rs()), t === r && (t = ni()));
      else e = r;
      return ((c[a] = { nextPos: s, result: e }), e);
    }
    function Fo() {
      var e,
        t,
        a,
        n = s * 306 + 288,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Me()),
          t === r && (t = null),
          (a = me()),
          a !== r ? (($ = e), (e = C0(t, a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Kd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W,
        ne,
        de = s * 306 + 289,
        Mn = c[de];
      return Mn
        ? ((s = Mn.nextPos), Mn.result)
        : ((e = s),
          (t = kf()),
          t !== r
            ? ((a = _e()),
              a !== r
                ? ((n = Me()),
                  n !== r
                    ? ((i = De()),
                      i !== r
                        ? ((d = s),
                          (m = Rs()),
                          m !== r
                            ? ((E = s),
                              (W = Af()),
                              W !== r
                                ? ((ne = Rs()), ne !== r ? ((W = [W, ne]), (E = W)) : ((s = E), (E = r)))
                                : ((s = E), (E = r)),
                              E === r && (E = null),
                              (m = [m, E]),
                              (d = m))
                            : ((s = d), (d = r)),
                          d !== r ? (($ = e), (e = M0(t, a, n, i, d))) : ((s = e), (e = r)))
                        : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[de] = { nextPos: s, result: e }),
          e);
    }
    function Zd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W = s * 306 + 290,
        ne = c[W];
      return ne
        ? ((s = ne.nextPos), ne.result)
        : ((e = s),
          (t = wf()),
          t !== r
            ? ((a = _e()),
              a !== r
                ? ((n = Me()),
                  n !== r
                    ? ((i = De()),
                      i !== r
                        ? ((d = vr()),
                          d !== r
                            ? ((m = Cn()),
                              m !== r
                                ? ((E = gr()),
                                  E !== r
                                    ? (($ = e), (e = I0(t, a, n, i, d, m, E)))
                                    : ((s = e), (e = r)))
                                : ((s = e), (e = r)))
                            : ((s = e), (e = r)))
                        : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[W] = { nextPos: s, result: e }),
          e);
    }
    function Qd() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 291,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : ((e = s),
          (t = Sf()),
          t !== r
            ? ((a = Me()),
              a !== r
                ? ((n = vn()), n !== r ? (($ = e), (e = O0(t, a, n))) : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          e === r &&
            ((e = s),
            (t = Df()),
            t !== r
              ? ((a = vn()), a !== r ? (($ = e), (e = F0(t, a))) : ((s = e), (e = r)))
              : ((s = e), (e = r))),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function Jd() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E,
        W,
        ne = s * 306 + 292,
        de = c[ne];
      return de
        ? ((s = de.nextPos), de.result)
        : (h++,
          (e = s),
          (t = s),
          (a = on()),
          a !== r && (($ = t), (a = N0(a))),
          (t = a),
          t !== r
            ? ((a = _e()),
              a !== r
                ? ((n = No()),
                  n !== r
                    ? ((i = De()),
                      i !== r
                        ? ((d = Oo()), d !== r ? (($ = e), (e = L0(t, a, n, i, d))) : ((s = e), (e = r)))
                        : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          e === r &&
            ((e = s),
            (t = mf()),
            t !== r
              ? ((a = Rs()),
                a !== r
                  ? ((n = on()),
                    n !== r
                      ? ((i = _e()),
                        i !== r
                          ? ((d = Me()),
                            d !== r
                              ? ((m = De()),
                                m !== r
                                  ? ((E = me()),
                                    E !== r
                                      ? (($ = e), (e = U0(t, a, n, i, d, m, E)))
                                      : ((s = e), (e = r)))
                                  : ((s = e), (e = r)))
                              : ((s = e), (e = r)))
                          : ((s = e), (e = r)))
                      : ((s = e), (e = r)))
                  : ((s = e), (e = r)))
              : ((s = e), (e = r)),
            e === r &&
              ((e = s),
              (t = s),
              (a = bf()),
              a !== r && (($ = t), (a = B0(a))),
              (t = a),
              t !== r
                ? ((a = _e()),
                  a !== r
                    ? ((n = Fo()),
                      n === r && (n = wn()),
                      n === r && (n = null),
                      (i = No()),
                      i === r && (i = null),
                      (d = me()),
                      d !== r
                        ? ((m = Me()),
                          m === r && (m = null),
                          (E = De()),
                          E !== r
                            ? ((W = Oo()),
                              W !== r ? (($ = e), (e = G0(t, a, n, i, d, m, E, W))) : ((s = e), (e = r)))
                            : ((s = e), (e = r)))
                        : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))),
          h--,
          e === r && ((t = r), h === 0 && P(Dg)),
          (c[ne] = { nextPos: s, result: e }),
          e);
    }
    function No() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 293,
        m = c[d];
      return m
        ? ((s = m.nextPos), m.result)
        : ((e = s),
          (t = ws()),
          t !== r
            ? ((a = Ae()),
              a !== r
                ? ((n = ks()),
                  n !== r
                    ? ((i = dr()), i !== r ? (($ = e), (e = q0(t, a, n, i))) : ((s = e), (e = r)))
                    : ((s = e), (e = r)))
                : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          e === r && (e = Me()),
          (c[d] = { nextPos: s, result: e }),
          e);
    }
    function e1() {
      var e,
        t,
        a,
        n,
        i = s * 306 + 294,
        d = c[i];
      return d
        ? ((s = d.nextPos), d.result)
        : (h++,
          (e = s),
          (t = yf()),
          t !== r
            ? ((a = me()), a !== r ? (($ = e), (e = j0(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          e === r &&
            ((e = s),
            (t = Pf()),
            t !== r
              ? ((a = me()), a !== r ? (($ = e), (e = W0(t, a))) : ((s = e), (e = r)))
              : ((s = e), (e = r)),
            e === r &&
              ((e = s),
              (t = _f()),
              t !== r
                ? ((a = Me()),
                  a === r && (a = null),
                  (n = me()),
                  n !== r ? (($ = e), (e = Y0(t, a, n))) : ((s = e), (e = r)))
                : ((s = e), (e = r)),
              e === r &&
                ((e = s),
                (t = Ef()),
                t !== r
                  ? ((a = me()), a !== r ? (($ = e), (e = z0(t, a))) : ((s = e), (e = r)))
                  : ((s = e), (e = r))))),
          h--,
          e === r && ((t = r), h === 0 && P(Rg)),
          (c[i] = { nextPos: s, result: e }),
          e);
    }
    function ni() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 295,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (
        (h++,
        (e = s),
        (t = s),
        (a = s),
        f.charCodeAt(s) === 35 ? ((n = Ya), s++) : ((n = r), h === 0 && P(Cg)),
        n !== r)
      ) {
        for (
          i = [], fr.test(f.charAt(s)) ? ((d = f.charAt(s)), s++) : ((d = r), h === 0 && P(Qa));
          d !== r;

        )
          (i.push(d), fr.test(f.charAt(s)) ? ((d = f.charAt(s)), s++) : ((d = r), h === 0 && P(Qa)));
        ((n = [n, i]), (a = n));
      } else ((s = a), (a = r));
      return (
        a !== r ? (t = f.substring(t, s)) : (t = a),
        t !== r ? ((a = X()), ($ = e), (e = H0(t, a))) : ((s = e), (e = r)),
        h--,
        e === r && ((t = r), h === 0 && P(Tg)),
        (c[m] = { nextPos: s, result: e }),
        e
      );
    }
    function r1() {
      var e,
        t,
        a = s * 306 + 296,
        n = c[a];
      if (n) return ((s = n.nextPos), n.result);
      if (((e = []), (t = Lo()), t === r && (t = ni()), t !== r))
        for (; t !== r; ) (e.push(t), (t = Lo()), t === r && (t = ni()));
      else e = r;
      return ((c[a] = { nextPos: s, result: e }), e);
    }
    function s1() {
      var e,
        t,
        a,
        n = s * 306 + 297,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Ud()),
          t !== r
            ? ((a = me()), a !== r ? (($ = e), (e = V0(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function Lo() {
      var e,
        t = s * 306 + 298,
        a = c[t];
      return a
        ? ((s = a.nextPos), a.result)
        : ((e = s1()),
          e === r && ((e = t1()), e === r && (e = wn())),
          (c[t] = { nextPos: s, result: e }),
          e);
    }
    function t1() {
      var e,
        t,
        a,
        n = s * 306 + 299,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = Nd()),
          t !== r
            ? ((a = Io()), a !== r ? (($ = e), (e = X0(t, a))) : ((s = e), (e = r)))
            : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    function X() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 300,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      for (
        h++,
          e = s,
          t = Ts(),
          t === r && (t = null),
          a = [],
          n = s,
          i = fi(),
          i !== r ? ((d = Ts()), d === r && (d = null), (i = [i, d]), (n = i)) : ((s = n), (n = r));
        n !== r;

      )
        (a.push(n),
          (n = s),
          (i = fi()),
          i !== r ? ((d = Ts()), d === r && (d = null), (i = [i, d]), (n = i)) : ((s = n), (n = r)));
      return (
        ($ = e),
        (e = K0(t, a)),
        h--,
        (t = r),
        h === 0 && P(Mg),
        (c[m] = { nextPos: s, result: e }),
        e
      );
    }
    function fi() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m = s * 306 + 301,
        E = c[m];
      if (E) return ((s = E.nextPos), E.result);
      if (((e = a1()), e === r))
        if (((e = s), (t = i1()), t !== r)) {
          for (
            a = [],
              n = s,
              i = Ts(),
              i !== r
                ? ((d = fi()), d !== r ? (($ = n), (n = ff(t, i, d))) : ((s = n), (n = r)))
                : ((s = n), (n = r));
            n !== r;

          )
            (a.push(n),
              (n = s),
              (i = Ts()),
              i !== r
                ? ((d = fi()), d !== r ? (($ = n), (n = ff(t, i, d))) : ((s = n), (n = r)))
                : ((s = n), (n = r)));
          (($ = e), (e = Z0(t, a)));
        } else ((s = e), (e = r));
      return ((c[m] = { nextPos: s, result: e }), e);
    }
    function a1() {
      var e,
        t,
        a,
        n,
        i,
        d = s * 306 + 302,
        m = c[d];
      if (m) return ((s = m.nextPos), m.result);
      if (
        ((e = s),
        (t = s),
        f.substr(s, 2) === ns ? ((a = ns), (s += 2)) : ((a = r), h === 0 && P(Ig)),
        a !== r)
      ) {
        for (
          n = [], fr.test(f.charAt(s)) ? ((i = f.charAt(s)), s++) : ((i = r), h === 0 && P(Qa));
          i !== r;

        )
          (n.push(i), fr.test(f.charAt(s)) ? ((i = f.charAt(s)), s++) : ((i = r), h === 0 && P(Qa)));
        ((a = [a, n]), (t = a));
      } else ((s = t), (t = r));
      return (t !== r ? (e = f.substring(e, s)) : (e = t), (c[d] = { nextPos: s, result: e }), e);
    }
    function i1() {
      var e,
        t,
        a,
        n,
        i,
        d,
        m,
        E = s * 306 + 303,
        W = c[E];
      if (W) return ((s = W.nextPos), W.result);
      if (
        ((e = s),
        (t = s),
        f.substr(s, 2) === fs ? ((a = fs), (s += 2)) : ((a = r), h === 0 && P(Og)),
        a !== r)
      ) {
        for (
          n = [],
            i = s,
            d = s,
            h++,
            f.substr(s, 2) === Ue ? ((m = Ue), (s += 2)) : ((m = r), h === 0 && P(Ki)),
            h--,
            m === r ? (d = void 0) : ((s = d), (d = r)),
            d !== r
              ? (f.length > s ? ((m = f.charAt(s)), s++) : ((m = r), h === 0 && P(rf)),
                m !== r ? (($ = i), (i = lf(m))) : ((s = i), (i = r)))
              : ((s = i), (i = r));
          i !== r;

        )
          (n.push(i),
            (i = s),
            (d = s),
            h++,
            f.substr(s, 2) === Ue ? ((m = Ue), (s += 2)) : ((m = r), h === 0 && P(Ki)),
            h--,
            m === r ? (d = void 0) : ((s = d), (d = r)),
            d !== r
              ? (f.length > s ? ((m = f.charAt(s)), s++) : ((m = r), h === 0 && P(rf)),
                m !== r ? (($ = i), (i = lf(m))) : ((s = i), (i = r)))
              : ((s = i), (i = r)));
        (f.substr(s, 2) === Ue ? ((i = Ue), (s += 2)) : ((i = r), h === 0 && P(Ki)),
          i !== r ? ((a = [a, n, i]), (t = a)) : ((s = t), (t = r)));
      } else ((s = t), (t = r));
      return (t !== r ? (e = f.substring(e, s)) : (e = t), (c[E] = { nextPos: s, result: e }), e);
    }
    function Ts() {
      var e,
        t,
        a,
        n = s * 306 + 304,
        i = c[n];
      if (i) return ((s = i.nextPos), i.result);
      if (
        ((e = s),
        (t = []),
        Ha.test(f.charAt(s)) ? ((a = f.charAt(s)), s++) : ((a = r), h === 0 && P(sf)),
        a !== r)
      )
        for (; a !== r; )
          (t.push(a), Ha.test(f.charAt(s)) ? ((a = f.charAt(s)), s++) : ((a = r), h === 0 && P(sf)));
      else t = r;
      return (t !== r ? (e = f.substring(e, s)) : (e = t), (c[n] = { nextPos: s, result: e }), e);
    }
    function S() {
      var e,
        t,
        a,
        n = s * 306 + 305,
        i = c[n];
      return i
        ? ((s = i.nextPos), i.result)
        : ((e = s),
          (t = s),
          h++,
          We.test(f.charAt(s)) ? ((a = f.charAt(s)), s++) : ((a = r), h === 0 && P(As)),
          h--,
          a === r ? (t = void 0) : ((s = t), (t = r)),
          t !== r ? ((a = X()), ($ = e), (e = Q0(a))) : ((s = e), (e = r)),
          (c[n] = { nextPos: s, result: e }),
          e);
    }
    let ee = { options: x, location: ed, text: J0 },
      {
        getLocation: n1,
        node: Y,
        makeScope: li,
        warn: ah,
        pushScope: ui,
        popScope: oi,
        setScopeEnd: Cs,
        createFunctionPrototype: f1,
        addFunctionCallReference: l1,
        createFunctionDefinition: u1,
        addTypeReference: o1,
        addTypeIfFound: hr,
        createType: c1,
        addOrCreateBindingReference: p1,
        createBindings: Ms,
        groupCases: v1,
      } = Zo(ee);
    if (((ei = _()), ei !== r && s === f.length)) return ei;
    throw (
      ei !== r && s < f.length && P(sd()),
      of(Zi, Ie < f.length ? f.charAt(Ie) : null, Ie < f.length ? bs(Ie, Ie + 1) : bs(Ie, Ie))
    );
  }
  var w1 = pi(Gn),
    qn = w1;
  var S1 = {
      program: function (f) {
        return w(f.wsStart) + w(f.program);
      },
      preprocessor: function (f) {
        return w(f.line) + w(f._);
      },
      keyword: function (f) {
        return w(f.token) + w(f.whitespace);
      },
      precision: function (f) {
        return w(f.prefix) + w(f.qualifier) + w(f.specifier);
      },
      expression_statement: function (f) {
        return w(f.expression) + w(f.semi);
      },
      if_statement: function (f) {
        return w(f.if) + w(f.lp) + w(f.condition) + w(f.rp) + w(f.body) + w(f.else);
      },
      switch_statement: function (f) {
        return w(f.switch) + w(f.lp) + w(f.expression) + w(f.rp) + w(f.lb) + w(f.cases) + w(f.rb);
      },
      break_statement: function (f) {
        return w(f.break) + w(f.semi);
      },
      do_statement: function (f) {
        return w(f.do) + w(f.body) + w(f.while) + w(f.lp) + w(f.expression) + w(f.rp) + w(f.semi);
      },
      continue_statement: function (f) {
        return w(f.continue) + w(f.semi);
      },
      return_statement: function (f) {
        return w(f.return) + w(f.expression) + w(f.semi);
      },
      discard_statement: function (f) {
        return w(f.discard) + w(f.semi);
      },
      while_statement: function (f) {
        return w(f.while) + w(f.lp) + w(f.condition) + w(f.rp) + w(f.body);
      },
      for_statement: function (f) {
        return (
          w(f.for) +
          w(f.lp) +
          w(f.init) +
          w(f.initSemi) +
          w(f.condition) +
          w(f.conditionSemi) +
          w(f.operation) +
          w(f.rp) +
          w(f.body)
        );
      },
      condition_expression: function (f) {
        return w(f.specified_type) + w(f.identifier) + w(f.operator) + w(f.initializer);
      },
      declaration_statement: function (f) {
        return w(f.declaration) + w(f.semi);
      },
      fully_specified_type: function (f) {
        return w(f.qualifiers) + w(f.specifier);
      },
      layout_qualifier: function (f) {
        return w(f.layout) + w(f.lp) + Pr(f.qualifiers, f.commas) + w(f.rp);
      },
      layout_qualifier_id: function (f) {
        return w(f.identifier) + w(f.operator) + w(f.expression);
      },
      switch_case: function (f) {
        return w(f.case) + w(f.test) + w(f.colon) + w(f.statements);
      },
      default_case: function (f) {
        return w(f.default) + w(f.colon) + w(f.statements);
      },
      declaration: function (f) {
        return w(f.identifier) + w(f.quantifier) + w(f.equal) + w(f.initializer);
      },
      declarator_list: function (f) {
        return w(f.specified_type) + Pr(f.declarations, f.commas);
      },
      type_specifier: function (f) {
        return w(f.specifier) + w(f.quantifier);
      },
      array_specifier: function (f) {
        return w(f.lb) + w(f.expression) + w(f.rb);
      },
      identifier: function (f) {
        return f.identifier + w(f.whitespace);
      },
      type_name: function (f) {
        return f.identifier + w(f.whitespace);
      },
      function_header: function (f) {
        return w(f.returnType) + w(f.name) + w(f.lp);
      },
      function_prototype: function (f) {
        return (
          w(f.header.returnType) +
          w(f.header.name) +
          w(f.header.lp) +
          (f.parameters ? Pr(f.parameters, f.commas) : "") +
          w(f.rp)
        );
      },
      parameter_declaration: function (f) {
        return w(f.qualifier) + w(f.specifier) + w(f.identifier) + w(f.quantifier);
      },
      compound_statement: function (f) {
        return w(f.lb) + w(f.statements) + w(f.rb);
      },
      function: function (f) {
        return w(f.prototype) + w(f.body);
      },
      function_call: function (f) {
        return w(f.identifier) + w(f.lp) + w(f.args) + w(f.rp);
      },
      postfix: function (f) {
        return w(f.expression) + w(f.postfix);
      },
      quantifier: function (f) {
        return w(f.lb) + w(f.expression) + w(f.rb);
      },
      quantified_identifier: function (f) {
        return w(f.identifier) + w(f.quantifier);
      },
      field_selection: function (f) {
        return w(f.dot) + w(f.selection);
      },
      subroutine_qualifier: function (f) {
        return w(f.subroutine) + w(f.lp) + w(f.type_names) + w(f.commas) + w(f.rp);
      },
      assignment: function (f) {
        return w(f.left) + w(f.operator) + w(f.right);
      },
      ternary: function (f) {
        return w(f.expression) + w(f.question) + w(f.left) + w(f.colon) + w(f.right);
      },
      binary: function (f) {
        return w(f.left) + w(f.operator) + w(f.right);
      },
      group: function (f) {
        return w(f.lp) + w(f.expression) + w(f.rp);
      },
      unary: function (f) {
        return w(f.operator) + w(f.expression);
      },
      float_constant: function (f) {
        return w(f.token) + w(f.whitespace);
      },
      double_constant: function (f) {
        return w(f.token) + w(f.whitespace);
      },
      int_constant: function (f) {
        return w(f.token) + w(f.whitespace);
      },
      uint_constant: function (f) {
        return w(f.token) + w(f.whitespace);
      },
      bool_constant: function (f) {
        return w(f.token) + w(f.whitespace);
      },
      literal: function (f) {
        return w(f.literal) + w(f.whitespace);
      },
      struct: function (f) {
        return w(f.struct) + w(f.typeName) + w(f.lb) + w(f.declarations) + w(f.rb);
      },
      struct_declaration: function (f) {
        return w(f.declaration) + w(f.semi);
      },
      interface_declarator: function (f) {
        return (
          w(f.qualifiers) + w(f.interface_type) + w(f.lp) + w(f.declarations) + w(f.rp) + w(f.identifier)
        );
      },
      struct_declarator: function (f) {
        return w(f.specified_type) + Pr(f.declarations, f.commas);
      },
      initializer_list: function (f) {
        return w(f.lb) + Pr(f.initializers, f.commas) + w(f.rb);
      },
      qualifier_declarator: function (f) {
        return w(f.qualifiers) + Pr(f.declarations, f.commas);
      },
    },
    w = ci(S1),
    Pr = Go(w),
    Qo = w;
  var D1 = ci,
    R1 = {
      program: function (f) {
        return B(f.program) + B(f.wsEnd);
      },
      segment: function (f) {
        return B(f.blocks);
      },
      text: function (f) {
        return B(f.text);
      },
      literal: function (f) {
        return B(f.wsStart) + B(f.literal) + B(f.wsEnd);
      },
      identifier: function (f) {
        return B(f.identifier) + B(f.wsEnd);
      },
      binary: function (f) {
        return B(f.left) + B(f.operator) + B(f.right);
      },
      group: function (f) {
        return B(f.lp) + B(f.expression) + B(f.rp);
      },
      unary: function (f) {
        return B(f.operator) + B(f.expression);
      },
      unary_defined: function (f) {
        return B(f.operator) + B(f.lp) + B(f.identifier) + B(f.rp);
      },
      int_constant: function (f) {
        return B(f.token) + B(f.wsEnd);
      },
      elseif: function (f) {
        return B(f.token) + B(f.expression) + B(f.wsEnd) + B(f.body);
      },
      if: function (f) {
        return B(f.token) + B(f.expression) + B(f.wsEnd) + B(f.body);
      },
      ifdef: function (f) {
        return B(f.token) + B(f.identifier) + B(f.wsEnd) + B(f.body);
      },
      ifndef: function (f) {
        return B(f.token) + B(f.identifier) + B(f.wsEnd) + B(f.body);
      },
      else: function (f) {
        return B(f.token) + B(f.wsEnd) + B(f.body);
      },
      error: function (f) {
        return B(f.error) + B(f.message) + B(f.wsEnd);
      },
      undef: function (f) {
        return B(f.undef) + B(f.identifier) + B(f.wsEnd);
      },
      define: function (f) {
        return B(f.wsStart) + B(f.define) + B(f.identifier) + B(f.body) + B(f.wsEnd);
      },
      define_arguments: function (f) {
        return (
          B(f.wsStart) +
          B(f.define) +
          B(f.identifier) +
          B(f.lp) +
          B(f.args) +
          B(f.rp) +
          B(f.body) +
          B(f.wsEnd)
        );
      },
      conditional: function (f) {
        return B(f.wsStart) + B(f.ifPart) + B(f.elseIfParts) + B(f.elsePart) + B(f.endif) + B(f.wsEnd);
      },
      version: function (f) {
        return B(f.version) + B(f.value) + B(f.profile) + B(f.wsEnd);
      },
      pragma: function (f) {
        return B(f.pragma) + B(f.body) + B(f.wsEnd);
      },
      line: function (f) {
        return B(f.line) + B(f.value) + B(f.wsEnd);
      },
      extension: function (f) {
        return B(f.extension) + B(f.name) + B(f.colon) + B(f.behavior) + B(f.wsEnd);
      },
    },
    B = D1(R1),
    jn = B;
  var Qe = function () {
      return (
        (Qe =
          Object.assign ||
          function (f) {
            for (var x, r = 1, b = arguments.length; r < b; r++) {
              x = arguments[r];
              for (var k in x) Object.prototype.hasOwnProperty.call(x, k) && (f[k] = x[k]);
            }
            return f;
          }),
        Qe.apply(this, arguments)
      );
    },
    Jo = function (f, x, r) {
      if (r || arguments.length === 2)
        for (var b = 0, k = x.length, _; b < k; b++)
          (_ || !(b in x)) && (_ || (_ = Array.prototype.slice.call(x, 0, b)), (_[b] = x[b]));
      return f.concat(_ || Array.prototype.slice.call(x));
    },
    ec = function (f) {
      for (var x = [], r = 1; r < arguments.length; r++) x[r - 1] = arguments[r];
      return Object.entries(f).reduce(function (b, k) {
        var _,
          O = k[0],
          G = k[1];
        return Qe(Qe({}, b), !x.includes(O) && ((_ = {}), (_[O] = G), _));
      }, {});
    },
    T1 = function (f) {
      for (var x, r = 0, b = [], k = "", _ = 0; _ < f.length; _++) {
        if (((x = f.charAt(_)), x === "(" && r++, x === ")" && r--, r === -1))
          return ((k !== "" || b.length) && b.push(k), { args: b, length: _ });
        x === "," && r === 0 ? (b.push(k), (k = "")) : (k += x);
      }
      return null;
    },
    rc = function (f) {
      var x,
        r,
        b,
        k = "",
        _ = 1,
        O = 0,
        G = 0;
      for (x = 0; x < f.length; x++) {
        if (
          ((r = f.substring(x, x + 1)),
          (b = f.substring(x + 1, x + 2)),
          r == "/" && b == "/" && !O && !G)
        ) {
          ((O = _), x++);
          continue;
        }
        if (
          (r ==
            `
` &&
            O &&
            (O = 0),
          r == "/" && b == "*" && !G && !O)
        ) {
          ((G = _), x++);
          continue;
        }
        if (r == "*" && b == "/" && G) {
          (G == _ && (k += " "), (G = 0), x++);
          continue;
        }
        ((!G && !O) ||
          r ==
            `
`) &&
          ((k += r), _++);
      }
      return k;
    },
    sc = function (f) {
      return f.replace(/\s+##\s+/g, "");
    },
    C1 = function (f, x) {
      var r = function (b) {
        var k = x[b.type];
        if (!k) throw new Error("No evaluate() evaluator for ".concat(b.type));
        return k(b, r);
      };
      return r(f);
    },
    M1 = function (f, x, r, b) {
      for (
        var k = "\\b".concat(x, "\\s*\\("),
          _ = new RegExp(k, "m"),
          O = "",
          G = b,
          V,
          j = function () {
            var U = T1(G.substring(V.index + V[0].length));
            if (U === null) throw new Error("".concat(G.match(_), " unterminated macro invocation"));
            var H = (r.args || []).filter(function (K) {
                return K.literal !== ",";
              }),
              re = U.args,
              Pe = U.length,
              oe = V[0].length + Pe + 1;
            if (re.length > H.length) throw new Error("'".concat(x, "': Too many arguments for macro"));
            if (re.length < H.length)
              throw new Error("'".concat(x, "': Not enough arguments for macro"));
            var ce = H.map(function (K) {
                return K.identifier;
              }),
              fe = ce.reduce(function (K, se, xe) {
                var Ge;
                return Qe(Qe({}, K), ((Ge = {}), (Ge[se] = Fs(re[xe].trim(), f)), Ge));
              }, {}),
              z = sc(
                r.body.replace(
                  new RegExp(
                    "(" +
                      ce
                        .map(function (K) {
                          return "\\b".concat(K, "\\b");
                        })
                        .join("|") +
                      ")",
                    "g",
                  ),
                  function (K) {
                    return (K in fe) ? fe[K] : K;
                  },
                ),
              ),
              q = Fs(z, ec(f, x)),
              I = V.index + q.length,
              F = G.replace(G.substring(V.index, V.index + oe), q);
            ((O += F.substring(0, I)), (G = F.substring(I)));
          };
        (V = _.exec(G));

      )
        j();
      return O + G;
    },
    I1 = function (f, x, r, b) {
      var k = new RegExp("\\b".concat(x, "\\b"), "g"),
        _ = b;
      if (k.test(b)) {
        var O = r.body || "",
          G = Fs(O, ec(f, x));
        _ = sc(b.replace(new RegExp("\\b".concat(x, "\\b"), "g"), G));
      }
      return _;
    },
    Fs = function (f, x) {
      return Object.entries(x).reduce(function (r, b) {
        var k = b[0],
          _ = b[1];
        return _.args ? M1(x, k, _, r) : I1(x, k, _, r);
      }, f);
    },
    O1 = function (f) {
      return !!f;
    },
    F1 = function (f) {
      for (var x = [], r = 1; r < arguments.length; r++) x[r - 1] = arguments[r];
      x.forEach(function (b) {
        Ns(b, {
          unary_defined: {
            enter: function (k) {
              k.skip();
            },
          },
          identifier: {
            enter: function (k) {
              k.node.identifier = Fs(k.node.identifier, f);
            },
          },
        });
      });
    },
    N1 = function (f, x) {
      if (x.type === "if") return tc(x.expression, f);
      if (x.type === "ifdef") return x.identifier.identifier in f;
      if (x.type === "ifndef") return !(x.identifier.identifier in f);
    },
    tc = function (f, x) {
      return C1(f, {
        int_constant: function (r) {
          return parseInt(r.token, 10);
        },
        unary_defined: function (r) {
          return r.identifier.identifier in x;
        },
        identifier: function (r) {
          return r.identifier;
        },
        group: function (r, b) {
          return b(r.expression);
        },
        binary: function (r, b) {
          var k = r.left,
            _ = r.right,
            O = r.operator.literal;
          switch (O) {
            case "*":
              return b(k) * b(_);
            case "/":
              return b(k) / b(_);
            case "%":
              return b(k) % b(_);
            case "+":
              return b(k) + b(_);
            case "-":
              return b(k) - b(_);
            case "<<":
              return b(k) << b(_);
            case ">>":
              return b(k) >> b(_);
            case "<":
              return b(k) < b(_);
            case ">":
              return b(k) > b(_);
            case "<=":
              return b(k) <= b(_);
            case ">=":
              return b(k) >= b(_);
            case "==":
              return b(k) == b(_);
            case "!=":
              return b(k) != b(_);
            case "&":
              return b(k) & b(_);
            case "^":
              return b(k) ^ b(_);
            case "|":
              return b(k) | b(_);
            case "&&":
              return b(k) && b(_);
            case "||":
              return b(k) || b(_);
            default:
              throw new Error("Preprocessing error: Unknown binary operator ".concat(O));
          }
        },
        unary: function (r, b) {
          switch (r.operator.literal) {
            case "+":
              return b(r.expression);
            case "-":
              return -1 * b(r.expression);
            case "!":
              return !b(r.expression);
            case "~":
              return ~b(r.expression);
            default:
              throw new Error("Preprocessing error: Unknown unary operator ".concat(r.operator.literal));
          }
        },
      });
    },
    L1 = function (f) {
      return (
        f === void 0 && (f = {}),
        function (x) {
          var r = f?.[x.node.type];
          return typeof r == "function" ? r(x) : r;
        }
      );
    },
    Ns = Ve,
    Oe = function (f) {
      return f;
    },
    ac = function (f, x) {
      return (x === void 0 && (x = {}), f.replace(/\\[\n\r]/g, ""));
    },
    Wn = function (f, x) {
      x === void 0 && (x = {});
      var r = Object.entries(x.defines || {}).reduce(function (_, O) {
          var G,
            V = O[0],
            j = O[1];
          return Qe(Qe({}, _), ((G = {}), (G[V] = { body: j }), G));
        }, {}),
        b = x.preserve,
        k = L1(b);
      return (
        Ns(f, {
          conditional: {
            enter: function (_) {
              var O = Oe(_),
                G = O.node;
              if (!k(O))
                if (
                  (F1.apply(
                    void 0,
                    Jo(
                      [r],
                      Jo(
                        [G.ifPart.expression],
                        G.elseIfParts.map(function (j) {
                          return j.expression;
                        }),
                        !0,
                      ).filter(O1),
                      !1,
                    ),
                  ),
                  N1(r, G.ifPart))
                )
                  O.replaceWith(G.ifPart.body);
                else {
                  var V = G.elseIfParts.reduce(function (j, U) {
                    return j || (tc(U.expression, r) && (O.replaceWith(U.body), !0));
                  }, !1);
                  V || (G.elsePart ? O.replaceWith(G.elsePart.body) : O.remove());
                }
            },
          },
          text: {
            enter: function (_) {
              var O = Oe(_);
              O.node.text = Fs(O.node.text, r);
            },
          },
          define_arguments: {
            enter: function (_) {
              var O = Oe(_),
                G = O.node,
                V = G.identifier.identifier,
                j = G.body,
                U = G.args;
              ((r[V] = { args: U, body: j }), !k(O) && O.remove());
            },
          },
          define: {
            enter: function (_) {
              var O = Oe(_),
                G = O.node,
                V = G.identifier.identifier,
                j = G.body;
              ((r[V] = { body: j }), !k(O) && O.remove());
            },
          },
          undef: {
            enter: function (_) {
              var O = Oe(_);
              (delete r[O.node.identifier.identifier], !k(O) && O.remove());
            },
          },
          error: {
            enter: function (_) {
              var O = Oe(_);
              if (x.stopOnError) throw new Error(O.node.message);
              !k(O) && O.remove();
            },
          },
          pragma: {
            enter: function (_) {
              var O = Oe(_);
              !k(O) && O.remove();
            },
          },
          version: {
            enter: function (_) {
              var O = Oe(_);
              !k(O) && O.remove();
            },
          },
          extension: {
            enter: function (_) {
              var O = Oe(_);
              !k(O) && O.remove();
            },
          },
          line: {
            enter: function (_) {
              var O = Oe(_);
              !k(O) && O.remove();
            },
          },
        }),
        f
      );
    };
  var zn = {};
  Uo(zn, { SyntaxError: () => Je, parse: () => B1 });
  function U1(f, x) {
    function r() {
      this.constructor = f;
    }
    ((r.prototype = x.prototype), (f.prototype = new r()));
  }
  function Je(f, x, r, b) {
    var k = Error.call(this, f);
    return (
      Object.setPrototypeOf && Object.setPrototypeOf(k, Je.prototype),
      (k.expected = x),
      (k.found = r),
      (k.location = b),
      (k.name = "SyntaxError"),
      k
    );
  }
  U1(Je, Error);
  function Yn(f, x, r) {
    return ((r = r || " "), f.length > x ? f : ((x -= f.length), (r += r.repeat(x)), f + r.slice(0, x)));
  }
  Je.prototype.format = function (f) {
    var x = "Error: " + this.message;
    if (this.location) {
      var r = null,
        b;
      for (b = 0; b < f.length; b++)
        if (f[b].source === this.location.source) {
          r = f[b].text.split(/\r\n|\n|\r/g);
          break;
        }
      var k = this.location.start,
        _ = this.location.source + ":" + k.line + ":" + k.column;
      if (r) {
        var O = this.location.end,
          G = Yn("", k.line.toString().length),
          V = r[k.line - 1],
          j = k.line === O.line ? O.column : V.length + 1;
        x +=
          `
 --> ` +
          _ +
          `
` +
          G +
          ` |
` +
          k.line +
          " | " +
          V +
          `
` +
          G +
          " | " +
          Yn("", k.column - 1) +
          Yn("", j - k.column, "^");
      } else
        x +=
          `
 at ` + _;
    }
    return x;
  };
  Je.buildMessage = function (f, x) {
    var r = {
      literal: function (j) {
        return '"' + k(j.text) + '"';
      },
      class: function (j) {
        var U = j.parts.map(function (H) {
          return Array.isArray(H) ? _(H[0]) + "-" + _(H[1]) : _(H);
        });
        return "[" + (j.inverted ? "^" : "") + U + "]";
      },
      any: function () {
        return "any character";
      },
      end: function () {
        return "end of input";
      },
      other: function (j) {
        return j.description;
      },
    };
    function b(j) {
      return j.charCodeAt(0).toString(16).toUpperCase();
    }
    function k(j) {
      return j
        .replace(/\\/g, "\\\\")
        .replace(/"/g, '\\"')
        .replace(/\0/g, "\\0")
        .replace(/\t/g, "\\t")
        .replace(/\n/g, "\\n")
        .replace(/\r/g, "\\r")
        .replace(/[\x00-\x0F]/g, function (U) {
          return "\\x0" + b(U);
        })
        .replace(/[\x10-\x1F\x7F-\x9F]/g, function (U) {
          return "\\x" + b(U);
        });
    }
    function _(j) {
      return j
        .replace(/\\/g, "\\\\")
        .replace(/\]/g, "\\]")
        .replace(/\^/g, "\\^")
        .replace(/-/g, "\\-")
        .replace(/\0/g, "\\0")
        .replace(/\t/g, "\\t")
        .replace(/\n/g, "\\n")
        .replace(/\r/g, "\\r")
        .replace(/[\x00-\x0F]/g, function (U) {
          return "\\x0" + b(U);
        })
        .replace(/[\x10-\x1F\x7F-\x9F]/g, function (U) {
          return "\\x" + b(U);
        });
    }
    function O(j) {
      return r[j.type](j);
    }
    function G(j) {
      var U = j.map(O),
        H,
        re;
      if ((U.sort(), U.length > 0)) {
        for (H = 1, re = 1; H < U.length; H++) U[H - 1] !== U[H] && ((U[re] = U[H]), re++);
        U.length = re;
      }
      switch (U.length) {
        case 1:
          return U[0];
        case 2:
          return U[0] + " or " + U[1];
        default:
          return U.slice(0, -1).join(", ") + ", or " + U[U.length - 1];
      }
    }
    function V(j) {
      return j ? '"' + k(j) + '"' : "end of input";
    }
    return "Expected " + G(f) + " but " + V(x) + " found.";
  };
  function B1(f, x) {
    x = x !== void 0 ? x : {};
    var r = {},
      b = x.grammarSource,
      k = { start: Oa },
      _ = Oa,
      O = "<<",
      G = ">>",
      V = "<=",
      j = ">=",
      U = "==",
      H = "!=",
      re = "&&",
      Pe = "||",
      oe = "(",
      ce = ")",
      fe = ",",
      z = "!",
      q = "-",
      I = "~",
      F = "+",
      K = "*",
      se = "/",
      xe = "%",
      Ge = "<",
      Us = ">",
      Bs = "|",
      Gs = "^",
      qs = "&",
      js = ":",
      yr = "#",
      mr = "define",
      Ar = "include",
      br = "line",
      kr = "undef",
      Er = "error",
      _r = "pragma",
      wr = "defined",
      Sr = "if",
      Dr = "ifdef",
      Rr = "ifndef",
      Tr = "elif",
      Cr = "else",
      Mr = "endif",
      Ir = "version",
      Or = "extension",
      Fr = "0",
      Nr = "//",
      Lr = "/*",
      Fe = "*/",
      Ur = /^[A-Za-z_]/,
      qe = /^[A-Za-z_0-9]/,
      Ws = /^[uU]/,
      Ys = /^[1-9]/,
      Br = /^[0-7]/,
      zs = /^[xX]/,
      Gr = /^[0-9a-fA-F]/,
      Hs = /^[0-9]/,
      Te = /^[\n\r]/,
      Ne = /^[^\n\r]/,
      qr = /^[ \t]/,
      Vs = Z("<<", !1),
      Xs = Z(">>", !1),
      Ks = Z("<=", !1),
      Zs = Z(">=", !1),
      Qs = Z("==", !1),
      Js = Z("!=", !1),
      et = Z("&&", !1),
      rt = Z("||", !1),
      st = Z("(", !1),
      tt = Z(")", !1),
      at = Z(",", !1),
      it = Z("!", !1),
      nt = Z("-", !1),
      ft = Z("~", !1),
      lt = Z("+", !1),
      ut = Z("*", !1),
      ot = Z("/", !1),
      ct = Z("%", !1),
      pt = Z("<", !1),
      vt = Z(">", !1),
      gt = Z("|", !1),
      dt = Z("^", !1),
      ht = Z("&", !1),
      $t = Z(":", !1),
      jr = Z("#", !1),
      xt = Z("define", !1),
      Pt = Z("include", !1),
      yt = Z("line", !1),
      mt = Z("undef", !1),
      At = Z("error", !1),
      bt = Z("pragma", !1),
      kt = Z("defined", !1),
      Et = Z("if", !1),
      _t = Z("ifdef", !1),
      wt = Z("ifndef", !1),
      St = Z("elif", !1),
      Dt = Z("else", !1),
      Rt = Z("endif", !1),
      Tt = Z("version", !1),
      Ct = Z("extension", !1),
      Wr = ye([["A", "Z"], ["a", "z"], "_"], !1, !1),
      je = ye([["A", "Z"], ["a", "z"], "_", ["0", "9"]], !1, !1),
      Mt = le("number"),
      It = ye(["u", "U"], !1, !1),
      Ot = ye([["1", "9"]], !1, !1),
      Yr = Z("0", !1),
      zr = ye([["0", "7"]], !1, !1),
      Ft = ye(["x", "X"], !1, !1),
      Hr = ye(
        [
          ["0", "9"],
          ["a", "f"],
          ["A", "F"],
        ],
        !1,
        !1,
      ),
      Nt = ye([["0", "9"]], !1, !1),
      Lt = le("control line"),
      Ce = ye(
        [
          `
`,
          "\r",
        ],
        !1,
        !1,
      ),
      Ut = le("token string"),
      Le = ye(
        [
          `
`,
          "\r",
        ],
        !0,
        !1,
      ),
      Bt = le("text"),
      Gt = le("if"),
      qt = le("primary expression"),
      jt = le("unary expression"),
      Wt = le("multiplicative expression"),
      Yt = le("additive expression"),
      zt = le("shift expression"),
      Ht = le("relational expression"),
      Vt = le("equality expression"),
      Xt = le("and expression"),
      Kt = le("exclusive or expression"),
      Zt = le("inclusive or expression"),
      Qt = le("logical and expression"),
      Jt = le("logical or expression"),
      ea = le("constant expression"),
      ra = le("whitespace or comment"),
      sa = Z("//", !1),
      ta = Z("/*", !1),
      ar = Z("*/", !1),
      Vr = Ma(),
      aa = le("whitespace"),
      Xr = ye([" ", "	"], !1, !1),
      ia = function (u, p) {
        return ae("program", { program: u.blocks, wsEnd: p });
      },
      na = function (u, p) {
        return ae("int_constant", { token: u, wsEnd: p });
      },
      te = function (u, p) {
        return ae("literal", { literal: u, wsEnd: p });
      },
      fa = function (u) {
        return "#";
      },
      ve = function (u, p, g) {
        return ae("literal", { literal: p, wsStart: u, wsEnd: g });
      },
      la = function (u, p) {
        return ae("identifier", { identifier: u, wsEnd: p });
      },
      ua = function (u) {
        return ae("identifier", { identifier: u });
      },
      Kr = function (u) {
        return ae("text", { text: u.join("") });
      },
      oa = function (u) {
        return ae("segment", { blocks: u });
      },
      ca = function (u, p, g, o, v) {
        return [o, ...v.flat()];
      },
      pa = function (u, p, g, o, v, y) {
        return ae("define_arguments", {
          define: u,
          identifier: p,
          lp: g,
          args: o || [],
          rp: v,
          body: y,
        });
      },
      va = function (u, p, g) {
        return ae("define", { define: u, identifier: p, body: g });
      },
      ga = function (u, p) {
        return ae("line", { line: u, value: p });
      },
      da = function (u, p) {
        return ae("undef", { undef: u, identifier: p });
      },
      ha = function (u, p) {
        return ae("error", { error: u, message: p });
      },
      $a = function (u, p) {
        return ae("pragma", { pragma: u, body: p });
      },
      xa = function (u, p, g) {
        return ae("version", { version: u, value: p, profile: g });
      },
      Pa = function (u, p, g, o) {
        return ae("extension", { extension: u, name: p, colon: g, behavior: o });
      },
      ya = function (u, p) {
        return { ...u, wsEnd: p };
      },
      ma = function (u, p, g) {
        return { ...u, body: g, wsEnd: p };
      },
      Zr = function (u, p, g, o, v) {
        return ae("elseif", { token: p, expression: g, wsEnd: o, body: v });
      },
      Aa = function (u, p, g, o, v) {
        return ae("else", { token: g, wsEnd: o, body: v });
      },
      ba = function (u, p, g, o, v) {
        return ae("conditional", { ifPart: u, elseIfParts: p, elsePart: g, endif: o, wsEnd: v });
      },
      ka = function (u, p) {
        return ae("ifdef", { token: u, identifier: p });
      },
      Ea = function (u, p) {
        return ae("ifndef", { token: u, identifier: p });
      },
      _a = function (u, p) {
        return ae("if", { token: u, expression: p });
      },
      wa = function (u, p, g) {
        return ae("group", { lp: u, expression: p, rp: g });
      },
      Sa = function (u, p, g, o) {
        return ae("unary_defined", { operator: u, lp: p, identifier: g, rp: o });
      },
      Da = function (u, p) {
        return ae("unary", { operator: u, expression: p });
      },
      be = function (u, p) {
        return Xi(u, p);
      },
      Ra = function (u, p) {
        return Vi(u, p);
      },
      Qr = function (u, p, g) {
        return ys(p, g);
      },
      Ta = function (u, p) {
        return ys(u, p.flat());
      },
      Jr = function (u) {
        return u;
      },
      Ca = function (u) {
        return u;
      },
      l = 0,
      L = 0,
      er = [{ line: 1, column: 1 }],
      ke = 0,
      ir = [],
      T = 0,
      R = {},
      rr;
    if ("startRule" in x) {
      if (!(x.startRule in k)) throw new Error(`Can't start parsing from rule "` + x.startRule + '".');
      _ = k[x.startRule];
    }
    function di() {
      return f.substring(L, l);
    }
    function hi() {
      return L;
    }
    function $i() {
      return { source: b, start: L, end: l };
    }
    function xi() {
      return sr(L, l);
    }
    function Pi(u, p) {
      throw ((p = p !== void 0 ? p : sr(L, l)), es([le(u)], f.substring(L, l), p));
    }
    function yi(u, p) {
      throw ((p = p !== void 0 ? p : sr(L, l)), Ai(u, p));
    }
    function Z(u, p) {
      return { type: "literal", text: u, ignoreCase: p };
    }
    function ye(u, p, g) {
      return { type: "class", parts: u, inverted: p, ignoreCase: g };
    }
    function Ma() {
      return { type: "any" };
    }
    function mi() {
      return { type: "end" };
    }
    function le(u) {
      return { type: "other", description: u };
    }
    function Ia(u) {
      var p = er[u],
        g;
      if (p) return p;
      for (g = u - 1; !er[g]; ) g--;
      for (p = er[g], p = { line: p.line, column: p.column }; g < u; )
        (f.charCodeAt(g) === 10 ? (p.line++, (p.column = 1)) : p.column++, g++);
      return ((er[u] = p), p);
    }
    function sr(u, p) {
      var g = Ia(u),
        o = Ia(p);
      return {
        source: b,
        start: { offset: u, line: g.line, column: g.column },
        end: { offset: p, line: o.line, column: o.column },
      };
    }
    function N(u) {
      l < ke || (l > ke && ((ke = l), (ir = [])), ir.push(u));
    }
    function Ai(u, p) {
      return new Je(u, null, null, p);
    }
    function es(u, p, g) {
      return new Je(Je.buildMessage(u, p), u, p, g);
    }
    function Oa() {
      var u,
        p = l * 76 + 0,
        g = R[p];
      return g ? ((l = g.nextPos), g.result) : ((u = bi()), (R[p] = { nextPos: l, result: u }), u);
    }
    function bi() {
      var u,
        p,
        g,
        o = l * 76 + 1,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          (p = tr()),
          p !== r ? ((g = Q()), (L = u), (u = ia(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ki() {
      var u,
        p,
        g,
        o = l * 76 + 2,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          (p = Xa()),
          p !== r ? ((g = Q()), (L = u), (u = na(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Fa() {
      var u,
        p,
        g,
        o = l * 76 + 3,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === O ? ((p = O), (l += 2)) : ((p = r), T === 0 && N(Vs)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Na() {
      var u,
        p,
        g,
        o = l * 76 + 4,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === G ? ((p = G), (l += 2)) : ((p = r), T === 0 && N(Xs)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function La() {
      var u,
        p,
        g,
        o = l * 76 + 5,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === V ? ((p = V), (l += 2)) : ((p = r), T === 0 && N(Ks)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Ua() {
      var u,
        p,
        g,
        o = l * 76 + 6,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === j ? ((p = j), (l += 2)) : ((p = r), T === 0 && N(Zs)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Ba() {
      var u,
        p,
        g,
        o = l * 76 + 7,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === U ? ((p = U), (l += 2)) : ((p = r), T === 0 && N(Qs)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Ga() {
      var u,
        p,
        g,
        o = l * 76 + 8,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === H ? ((p = H), (l += 2)) : ((p = r), T === 0 && N(Js)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function qa() {
      var u,
        p,
        g,
        o = l * 76 + 9,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === re ? ((p = re), (l += 2)) : ((p = r), T === 0 && N(et)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ja() {
      var u,
        p,
        g,
        o = l * 76 + 10,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.substr(l, 2) === Pe ? ((p = Pe), (l += 2)) : ((p = r), T === 0 && N(rt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function rs() {
      var u,
        p,
        g,
        o = l * 76 + 11,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 40 ? ((p = oe), l++) : ((p = r), T === 0 && N(st)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ss() {
      var u,
        p,
        g,
        o = l * 76 + 12,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 41 ? ((p = ce), l++) : ((p = r), T === 0 && N(tt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Wa() {
      var u,
        p,
        g,
        o = l * 76 + 13,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 44 ? ((p = fe), l++) : ((p = r), T === 0 && N(at)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Ei() {
      var u,
        p,
        g,
        o = l * 76 + 14,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 33 ? ((p = z), l++) : ((p = r), T === 0 && N(it)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ts() {
      var u,
        p,
        g,
        o = l * 76 + 15,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 45 ? ((p = q), l++) : ((p = r), T === 0 && N(nt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function _i() {
      var u,
        p,
        g,
        o = l * 76 + 16,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 126 ? ((p = I), l++) : ((p = r), T === 0 && N(ft)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function nr() {
      var u,
        p,
        g,
        o = l * 76 + 17,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 43 ? ((p = F), l++) : ((p = r), T === 0 && N(lt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function as() {
      var u,
        p,
        g,
        o = l * 76 + 18,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 42 ? ((p = K), l++) : ((p = r), T === 0 && N(ut)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function is() {
      var u,
        p,
        g,
        o = l * 76 + 19,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 47 ? ((p = se), l++) : ((p = r), T === 0 && N(ot)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Ya() {
      var u,
        p,
        g,
        o = l * 76 + 20,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 37 ? ((p = xe), l++) : ((p = r), T === 0 && N(ct)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ns() {
      var u,
        p,
        g,
        o = l * 76 + 21,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 60 ? ((p = Ge), l++) : ((p = r), T === 0 && N(pt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function fs() {
      var u,
        p,
        g,
        o = l * 76 + 22,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 62 ? ((p = Us), l++) : ((p = r), T === 0 && N(vt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function Ue() {
      var u,
        p,
        g,
        o = l * 76 + 23,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 124 ? ((p = Bs), l++) : ((p = r), T === 0 && N(gt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ls() {
      var u,
        p,
        g,
        o = l * 76 + 24,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 94 ? ((p = Gs), l++) : ((p = r), T === 0 && N(dt)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function We() {
      var u,
        p,
        g,
        o = l * 76 + 25,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 38 ? ((p = qs), l++) : ((p = r), T === 0 && N(ht)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function wi() {
      var u,
        p,
        g,
        o = l * 76 + 26,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          f.charCodeAt(l) === 58 ? ((p = js), l++) : ((p = r), T === 0 && N($t)),
          p !== r ? ((g = Q()), (L = u), (u = te(p, g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function he() {
      var u,
        p,
        g,
        o = l * 76 + 27,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          (p = l),
          f.charCodeAt(l) === 35 ? ((g = yr), l++) : ((g = r), T === 0 && N(jr)),
          g !== r ? (p = f.substring(p, l)) : (p = g),
          p !== r ? ((g = Q()), (L = u), (u = fa(g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function us() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 28,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 6) === mr ? ((y = mr), (l += 6)) : ((y = r), T === 0 && N(xt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Vn() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 29,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 7) === Ar ? ((y = Ar), (l += 7)) : ((y = r), T === 0 && N(Pt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function za() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 30,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 4) === br ? ((y = br), (l += 4)) : ((y = r), T === 0 && N(yt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Si() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 31,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 5) === kr ? ((y = kr), (l += 5)) : ((y = r), T === 0 && N(mt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Di() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 32,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 5) === Er ? ((y = Er), (l += 5)) : ((y = r), T === 0 && N(At)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Ri() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 33,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 6) === _r ? ((y = _r), (l += 6)) : ((y = r), T === 0 && N(bt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Ti() {
      var u,
        p,
        g,
        o,
        v = l * 76 + 34,
        y = R[v];
      return y
        ? ((l = y.nextPos), y.result)
        : ((u = l),
          (p = Q()),
          f.substr(l, 7) === wr ? ((g = wr), (l += 7)) : ((g = r), T === 0 && N(kt)),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[v] = { nextPos: l, result: u }),
          u);
    }
    function fr() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 35,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 2) === Sr ? ((y = Sr), (l += 2)) : ((y = r), T === 0 && N(Et)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Ha() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 36,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 5) === Dr ? ((y = Dr), (l += 5)) : ((y = r), T === 0 && N(_t)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Ci() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 37,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 6) === Rr ? ((y = Rr), (l += 6)) : ((y = r), T === 0 && N(wt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Va() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 38,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 4) === Tr ? ((y = Tr), (l += 4)) : ((y = r), T === 0 && N(St)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Mi() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 39,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 4) === Cr ? ((y = Cr), (l += 4)) : ((y = r), T === 0 && N(Dt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Ii() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 40,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 5) === Mr ? ((y = Mr), (l += 5)) : ((y = r), T === 0 && N(Rt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Oi() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 41,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 7) === Ir ? ((y = Ir), (l += 7)) : ((y = r), T === 0 && N(Tt)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function Fi() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 42,
        M = R[C];
      return M
        ? ((l = M.nextPos), M.result)
        : ((u = l),
          (p = Q()),
          (g = l),
          (o = l),
          (v = he()),
          v !== r
            ? (f.substr(l, 9) === Or ? ((y = Or), (l += 9)) : ((y = r), T === 0 && N(Ct)),
              y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o !== r ? (g = f.substring(g, l)) : (g = o),
          g !== r
            ? ((o = ge()), o !== r ? ((L = u), (u = ve(p, g, o))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          (R[C] = { nextPos: l, result: u }),
          u);
    }
    function we() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 43,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if (
        ((u = l),
        (p = l),
        (g = l),
        Ur.test(f.charAt(l)) ? ((o = f.charAt(l)), l++) : ((o = r), T === 0 && N(Wr)),
        o !== r)
      ) {
        for (
          v = [], qe.test(f.charAt(l)) ? ((y = f.charAt(l)), l++) : ((y = r), T === 0 && N(je));
          y !== r;

        )
          (v.push(y), qe.test(f.charAt(l)) ? ((y = f.charAt(l)), l++) : ((y = r), T === 0 && N(je)));
        ((o = [o, v]), (g = o));
      } else ((l = g), (g = r));
      return (
        g !== r ? (p = f.substring(p, l)) : (p = g),
        p !== r ? ((g = Q()), (L = u), (u = la(p, g))) : ((l = u), (u = r)),
        (R[C] = { nextPos: l, result: u }),
        u
      );
    }
    function Ni() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 44,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if (
        ((u = l),
        (p = l),
        (g = l),
        Ur.test(f.charAt(l)) ? ((o = f.charAt(l)), l++) : ((o = r), T === 0 && N(Wr)),
        o !== r)
      ) {
        for (
          v = [], qe.test(f.charAt(l)) ? ((y = f.charAt(l)), l++) : ((y = r), T === 0 && N(je));
          y !== r;

        )
          (v.push(y), qe.test(f.charAt(l)) ? ((y = f.charAt(l)), l++) : ((y = r), T === 0 && N(je)));
        ((o = [o, v]), (g = o));
      } else ((l = g), (g = r));
      return (
        g !== r ? (p = f.substring(p, l)) : (p = g),
        p !== r && ((L = u), (p = ua(p))),
        (u = p),
        (R[C] = { nextPos: l, result: u }),
        u
      );
    }
    function Xa() {
      var u,
        p,
        g,
        o,
        v = l * 76 + 45,
        y = R[v];
      return y
        ? ((l = y.nextPos), y.result)
        : (T++,
          (u = l),
          (p = l),
          (g = Li()),
          g !== r ? ((o = os()), o === r && (o = null), (g = [g, o]), (p = g)) : ((l = p), (p = r)),
          p !== r ? (u = f.substring(u, l)) : (u = p),
          u === r &&
            ((u = l),
            (p = l),
            (g = Ui()),
            g !== r ? ((o = os()), o === r && (o = null), (g = [g, o]), (p = g)) : ((l = p), (p = r)),
            p !== r ? (u = f.substring(u, l)) : (u = p),
            u === r &&
              ((u = l),
              (p = l),
              (g = Bi()),
              g !== r ? ((o = os()), o === r && (o = null), (g = [g, o]), (p = g)) : ((l = p), (p = r)),
              p !== r ? (u = f.substring(u, l)) : (u = p))),
          T--,
          u === r && ((p = r), T === 0 && N(Mt)),
          (R[v] = { nextPos: l, result: u }),
          u);
    }
    function os() {
      var u,
        p = l * 76 + 46,
        g = R[p];
      return g
        ? ((l = g.nextPos), g.result)
        : (Ws.test(f.charAt(l)) ? ((u = f.charAt(l)), l++) : ((u = r), T === 0 && N(It)),
          (R[p] = { nextPos: l, result: u }),
          u);
    }
    function Li() {
      var u,
        p,
        g,
        o,
        v,
        y = l * 76 + 47,
        C = R[y];
      if (C) return ((l = C.nextPos), C.result);
      if (
        ((u = l),
        (p = l),
        Ys.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Ot)),
        g !== r)
      ) {
        for (o = [], v = lr(); v !== r; ) (o.push(v), (v = lr()));
        ((g = [g, o]), (p = g));
      } else ((l = p), (p = r));
      return (p !== r ? (u = f.substring(u, l)) : (u = p), (R[y] = { nextPos: l, result: u }), u);
    }
    function Ui() {
      var u,
        p,
        g,
        o,
        v = l * 76 + 48,
        y = R[v];
      if (y) return ((l = y.nextPos), y.result);
      if (((u = l), f.charCodeAt(l) === 48 ? ((p = Fr), l++) : ((p = r), T === 0 && N(Yr)), p !== r)) {
        for (
          g = [], Br.test(f.charAt(l)) ? ((o = f.charAt(l)), l++) : ((o = r), T === 0 && N(zr));
          o !== r;

        )
          (g.push(o), Br.test(f.charAt(l)) ? ((o = f.charAt(l)), l++) : ((o = r), T === 0 && N(zr)));
        ((p = [p, g]), (u = p));
      } else ((l = u), (u = r));
      return ((R[v] = { nextPos: l, result: u }), u);
    }
    function Bi() {
      var u,
        p,
        g,
        o,
        v,
        y = l * 76 + 49,
        C = R[y];
      if (C) return ((l = C.nextPos), C.result);
      if (((u = l), f.charCodeAt(l) === 48 ? ((p = Fr), l++) : ((p = r), T === 0 && N(Yr)), p !== r))
        if ((zs.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Ft)), g !== r)) {
          for (
            o = [], Gr.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Hr));
            v !== r;

          )
            (o.push(v), Gr.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Hr)));
          ((p = [p, g, o]), (u = p));
        } else ((l = u), (u = r));
      else ((l = u), (u = r));
      return ((R[y] = { nextPos: l, result: u }), u);
    }
    function lr() {
      var u,
        p = l * 76 + 50,
        g = R[p];
      return g
        ? ((l = g.nextPos), g.result)
        : (Hs.test(f.charAt(l)) ? ((u = f.charAt(l)), l++) : ((u = r), T === 0 && N(Nt)),
          (R[p] = { nextPos: l, result: u }),
          u);
    }
    function tr() {
      var u,
        p,
        g,
        o,
        v,
        y = l * 76 + 51,
        C = R[y];
      if (C) return ((l = C.nextPos), C.result);
      if (((u = l), (p = []), (g = Ka()), g === r)) {
        if (((g = l), (o = []), (v = ur()), v !== r)) for (; v !== r; ) (o.push(v), (v = ur()));
        else o = r;
        (o !== r && ((L = g), (o = Kr(o))), (g = o));
      }
      if (g !== r) {
        for (; g !== r; )
          if ((p.push(g), (g = Ka()), g === r)) {
            if (((g = l), (o = []), (v = ur()), v !== r)) for (; v !== r; ) (o.push(v), (v = ur()));
            else o = r;
            (o !== r && ((L = g), (o = Kr(o))), (g = o));
          }
      } else p = r;
      return (p !== r && ((L = u), (p = oa(p))), (u = p), (R[y] = { nextPos: l, result: u }), u);
    }
    function Ka() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C,
        M,
        ue,
        $e,
        He,
        Za = l * 76 + 52,
        ms = R[Za];
      if (ms) return ((l = ms.nextPos), ms.result);
      if ((T++, (u = Gi()), u === r)) {
        if (((u = l), (p = l), (g = us()), g !== r))
          if (((o = Ni()), o !== r))
            if (((v = rs()), v !== r)) {
              if (((y = l), (C = we()), C !== r)) {
                for (
                  M = [],
                    ue = l,
                    $e = Wa(),
                    $e !== r
                      ? ((He = we()), He !== r ? (($e = [$e, He]), (ue = $e)) : ((l = ue), (ue = r)))
                      : ((l = ue), (ue = r));
                  ue !== r;

                )
                  (M.push(ue),
                    (ue = l),
                    ($e = Wa()),
                    $e !== r
                      ? ((He = we()), He !== r ? (($e = [$e, He]), (ue = $e)) : ((l = ue), (ue = r)))
                      : ((l = ue), (ue = r)));
                ((L = y), (y = ca(g, o, v, C, M)));
              } else ((l = y), (y = r));
              (y === r && (y = null),
                (C = ss()),
                C !== r
                  ? ((M = Ye()), M === r && (M = null), (L = p), (p = pa(g, o, v, y, C, M)))
                  : ((l = p), (p = r)));
            } else ((l = p), (p = r));
          else ((l = p), (p = r));
        else ((l = p), (p = r));
        if (
          p === r &&
          ((p = l),
          (g = us()),
          g !== r
            ? ((o = we()),
              o !== r
                ? ((v = Ye()), v === r && (v = null), (L = p), (p = va(g, o, v)))
                : ((l = p), (p = r)))
            : ((l = p), (p = r)),
          p === r)
        ) {
          if (((p = l), (g = za()), g !== r)) {
            if (((o = l), (v = []), (y = lr()), y !== r)) for (; y !== r; ) (v.push(y), (y = lr()));
            else v = r;
            (v !== r ? (o = f.substring(o, l)) : (o = v),
              o !== r ? ((L = p), (p = ga(g, o))) : ((l = p), (p = r)));
          } else ((l = p), (p = r));
          p === r &&
            ((p = l),
            (g = Si()),
            g !== r
              ? ((o = we()), o !== r ? ((L = p), (p = da(g, o))) : ((l = p), (p = r)))
              : ((l = p), (p = r)),
            p === r &&
              ((p = l),
              (g = Di()),
              g !== r
                ? ((o = Ye()), o !== r ? ((L = p), (p = ha(g, o))) : ((l = p), (p = r)))
                : ((l = p), (p = r)),
              p === r &&
                ((p = l),
                (g = Ri()),
                g !== r
                  ? ((o = Ye()), o !== r ? ((L = p), (p = $a(g, o))) : ((l = p), (p = r)))
                  : ((l = p), (p = r)),
                p === r &&
                  ((p = l),
                  (g = Oi()),
                  g !== r
                    ? ((o = Xa()),
                      o !== r
                        ? ((v = Ye()), v === r && (v = null), (L = p), (p = xa(g, o, v)))
                        : ((l = p), (p = r)))
                    : ((l = p), (p = r)),
                  p === r &&
                    ((p = l),
                    (g = Fi()),
                    g !== r
                      ? ((o = we()),
                        o !== r
                          ? ((v = wi()),
                            v !== r
                              ? ((y = Ye()),
                                y !== r ? ((L = p), (p = Pa(g, o, v, y))) : ((l = p), (p = r)))
                              : ((l = p), (p = r)))
                          : ((l = p), (p = r)))
                      : ((l = p), (p = r)))))));
        }
        p !== r
          ? (Te.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Ce)),
            g === r && (g = null),
            (L = u),
            (u = ya(p, g)))
          : ((l = u), (u = r));
      }
      return (T--, u === r && ((p = r), T === 0 && N(Lt)), (R[Za] = { nextPos: l, result: u }), u);
    }
    function Ye() {
      var u,
        p,
        g,
        o = l * 76 + 53,
        v = R[o];
      if (v) return ((l = v.nextPos), v.result);
      if (
        (T++,
        (u = l),
        (p = []),
        Ne.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Le)),
        g !== r)
      )
        for (; g !== r; )
          (p.push(g), Ne.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Le)));
      else p = r;
      return (
        p !== r ? (u = f.substring(u, l)) : (u = p),
        T--,
        u === r && ((p = r), T === 0 && N(Ut)),
        (R[o] = { nextPos: l, result: u }),
        u
      );
    }
    function ur() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 54,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if (
        (T++,
        (u = l),
        (p = l),
        (g = l),
        T++,
        (o = l),
        (v = ze()),
        v === r && (v = null),
        f.charCodeAt(l) === 35 ? ((y = yr), l++) : ((y = r), T === 0 && N(jr)),
        y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)),
        T--,
        o === r ? (g = void 0) : ((l = g), (g = r)),
        g !== r)
      ) {
        if (
          ((o = []),
          Ne.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Le)),
          v !== r)
        )
          for (; v !== r; )
            (o.push(v), Ne.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Le)));
        else o = r;
        o !== r
          ? (Te.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Ce)),
            v === r && (v = null),
            (g = [g, o, v]),
            (p = g))
          : ((l = p), (p = r));
      } else ((l = p), (p = r));
      return (
        p === r && (Te.test(f.charAt(l)) ? ((p = f.charAt(l)), l++) : ((p = r), T === 0 && N(Ce))),
        p !== r ? (u = f.substring(u, l)) : (u = p),
        T--,
        u === r && ((p = r), T === 0 && N(Bt)),
        (R[C] = { nextPos: l, result: u }),
        u
      );
    }
    function Gi() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C,
        M,
        ue = l * 76 + 55,
        $e = R[ue];
      if ($e) return ((l = $e.nextPos), $e.result);
      if (
        ((u = l),
        (p = l),
        (g = qi()),
        g !== r
          ? (Te.test(f.charAt(l)) ? ((o = f.charAt(l)), l++) : ((o = r), T === 0 && N(Ce)),
            o !== r
              ? ((v = tr()), v === r && (v = null), (L = p), (p = ma(g, o, v)))
              : ((l = p), (p = r)))
          : ((l = p), (p = r)),
        p !== r)
      ) {
        for (
          g = [],
            o = l,
            v = Va(),
            v !== r
              ? ((y = cr()),
                y !== r
                  ? (Te.test(f.charAt(l)) ? ((C = f.charAt(l)), l++) : ((C = r), T === 0 && N(Ce)),
                    C !== r
                      ? ((M = tr()), M === r && (M = null), (L = o), (o = Zr(p, v, y, C, M)))
                      : ((l = o), (o = r)))
                  : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = Va()),
            v !== r
              ? ((y = cr()),
                y !== r
                  ? (Te.test(f.charAt(l)) ? ((C = f.charAt(l)), l++) : ((C = r), T === 0 && N(Ce)),
                    C !== r
                      ? ((M = tr()), M === r && (M = null), (L = o), (o = Zr(p, v, y, C, M)))
                      : ((l = o), (o = r)))
                  : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((o = l),
          (v = Mi()),
          v !== r
            ? (Te.test(f.charAt(l)) ? ((y = f.charAt(l)), l++) : ((y = r), T === 0 && N(Ce)),
              y !== r
                ? ((C = tr()), C === r && (C = null), (L = o), (o = Aa(p, g, v, y, C)))
                : ((l = o), (o = r)))
            : ((l = o), (o = r)),
          o === r && (o = null),
          (v = Ii()),
          v !== r
            ? (Te.test(f.charAt(l)) ? ((y = f.charAt(l)), l++) : ((y = r), T === 0 && N(Ce)),
              y === r && (y = null),
              (L = u),
              (u = ba(p, g, o, v, y)))
            : ((l = u), (u = r)));
      } else ((l = u), (u = r));
      return ((R[ue] = { nextPos: l, result: u }), u);
    }
    function qi() {
      var u,
        p,
        g,
        o = l * 76 + 56,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : (T++,
          (u = l),
          (p = Ha()),
          p !== r
            ? ((g = we()), g !== r ? ((L = u), (u = ka(p, g))) : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          u === r &&
            ((u = l),
            (p = Ci()),
            p !== r
              ? ((g = we()), g !== r ? ((L = u), (u = Ea(p, g))) : ((l = u), (u = r)))
              : ((l = u), (u = r)),
            u === r &&
              ((u = l),
              (p = fr()),
              p !== r
                ? ((g = cr()), g === r && (g = null), (L = u), (u = _a(p, g)))
                : ((l = u), (u = r)))),
          T--,
          u === r && ((p = r), T === 0 && N(Gt)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    function ji() {
      var u,
        p,
        g,
        o,
        v = l * 76 + 57,
        y = R[v];
      return y
        ? ((l = y.nextPos), y.result)
        : (T++,
          (u = ki()),
          u === r &&
            ((u = l),
            (p = rs()),
            p !== r
              ? ((g = cr()),
                g !== r
                  ? ((o = ss()), o !== r ? ((L = u), (u = wa(p, g, o))) : ((l = u), (u = r)))
                  : ((l = u), (u = r)))
              : ((l = u), (u = r)),
            u === r && (u = we())),
          T--,
          u === r && ((p = r), T === 0 && N(qt)),
          (R[v] = { nextPos: l, result: u }),
          u);
    }
    function or() {
      var u,
        p,
        g,
        o,
        v,
        y = l * 76 + 58,
        C = R[y];
      return C
        ? ((l = C.nextPos), C.result)
        : (T++,
          (u = l),
          (p = Ti()),
          p !== r
            ? ((g = rs()),
              g === r && (g = null),
              (o = we()),
              o !== r
                ? ((v = ss()), v === r && (v = null), (L = u), (u = Sa(p, g, o, v)))
                : ((l = u), (u = r)))
            : ((l = u), (u = r)),
          u === r &&
            ((u = l),
            (p = nr()),
            p === r && ((p = ts()), p === r && ((p = Ei()), p === r && (p = _i()))),
            p !== r
              ? ((g = or()), g !== r ? ((L = u), (u = Da(p, g))) : ((l = u), (u = r)))
              : ((l = u), (u = r)),
            u === r && (u = ji())),
          T--,
          u === r && ((p = r), T === 0 && N(jt)),
          (R[y] = { nextPos: l, result: u }),
          u);
    }
    function cs() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 59,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = or()), p !== r)) {
        for (
          g = [],
            o = l,
            v = as(),
            v === r && ((v = is()), v === r && (v = Ya())),
            v !== r
              ? ((y = or()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = as()),
            v === r && ((v = is()), v === r && (v = Ya())),
            v !== r
              ? ((y = or()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Wt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function ps() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 60,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = cs()), p !== r)) {
        for (
          g = [],
            o = l,
            v = nr(),
            v === r && (v = ts()),
            v !== r
              ? ((y = cs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = nr()),
            v === r && (v = ts()),
            v !== r
              ? ((y = cs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Yt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function vs() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 61,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = ps()), p !== r)) {
        for (
          g = [],
            o = l,
            v = Na(),
            v === r && (v = Fa()),
            v !== r
              ? ((y = ps()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = Na()),
            v === r && (v = Fa()),
            v !== r
              ? ((y = ps()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(zt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function gs() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 62,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = vs()), p !== r)) {
        for (
          g = [],
            o = l,
            v = La(),
            v === r && ((v = Ua()), v === r && ((v = ns()), v === r && (v = fs()))),
            v !== r
              ? ((y = vs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = La()),
            v === r && ((v = Ua()), v === r && ((v = ns()), v === r && (v = fs()))),
            v !== r
              ? ((y = vs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Ht)), (R[C] = { nextPos: l, result: u }), u);
    }
    function ds() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 63,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = gs()), p !== r)) {
        for (
          g = [],
            o = l,
            v = Ba(),
            v === r && (v = Ga()),
            v !== r
              ? ((y = gs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = Ba()),
            v === r && (v = Ga()),
            v !== r
              ? ((y = gs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Vt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function hs() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 64,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = ds()), p !== r)) {
        for (
          g = [],
            o = l,
            v = We(),
            v !== r
              ? ((y = ds()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = We()),
            v !== r
              ? ((y = ds()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Xt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function $s() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 65,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = hs()), p !== r)) {
        for (
          g = [],
            o = l,
            v = ls(),
            v !== r
              ? ((y = hs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = ls()),
            v !== r
              ? ((y = hs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Kt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function xs() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 66,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = $s()), p !== r)) {
        for (
          g = [],
            o = l,
            v = Ue(),
            v !== r
              ? ((y = $s()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = Ue()),
            v !== r
              ? ((y = $s()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Zt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function Ps() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 67,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = xs()), p !== r)) {
        for (
          g = [],
            o = l,
            v = qa(),
            v !== r
              ? ((y = xs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = qa()),
            v !== r
              ? ((y = xs()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Qt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function Wi() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 68,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if ((T++, (u = l), (p = Ps()), p !== r)) {
        for (
          g = [],
            o = l,
            v = ja(),
            v !== r
              ? ((y = Ps()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r));
          o !== r;

        )
          (g.push(o),
            (o = l),
            (v = ja()),
            v !== r
              ? ((y = Ps()), y !== r ? ((v = [v, y]), (o = v)) : ((l = o), (o = r)))
              : ((l = o), (o = r)));
        ((L = u), (u = be(p, g)));
      } else ((l = u), (u = r));
      return (T--, u === r && ((p = r), T === 0 && N(Jt)), (R[C] = { nextPos: l, result: u }), u);
    }
    function cr() {
      var u,
        p,
        g = l * 76 + 69,
        o = R[g];
      return o
        ? ((l = o.nextPos), o.result)
        : (T++,
          (u = Wi()),
          T--,
          u === r && ((p = r), T === 0 && N(ea)),
          (R[g] = { nextPos: l, result: u }),
          u);
    }
    function Q() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 70,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      for (
        T++,
          u = l,
          p = ze(),
          p === r && (p = null),
          g = [],
          o = l,
          v = pr(),
          v !== r ? ((y = ze()), y === r && (y = null), (v = [v, y]), (o = v)) : ((l = o), (o = r));
        o !== r;

      )
        (g.push(o),
          (o = l),
          (v = pr()),
          v !== r ? ((y = ze()), y === r && (y = null), (v = [v, y]), (o = v)) : ((l = o), (o = r)));
      return (
        (L = u),
        (u = Ra(p, g)),
        T--,
        (p = r),
        T === 0 && N(ra),
        (R[C] = { nextPos: l, result: u }),
        u
      );
    }
    function pr() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C = l * 76 + 71,
        M = R[C];
      if (M) return ((l = M.nextPos), M.result);
      if (((u = Yi()), u === r))
        if (((u = l), (p = zi()), p !== r)) {
          for (
            g = [],
              o = l,
              v = ze(),
              v !== r
                ? ((y = pr()), y !== r ? ((L = o), (o = Qr(p, v, y))) : ((l = o), (o = r)))
                : ((l = o), (o = r));
            o !== r;

          )
            (g.push(o),
              (o = l),
              (v = ze()),
              v !== r
                ? ((y = pr()), y !== r ? ((L = o), (o = Qr(p, v, y))) : ((l = o), (o = r)))
                : ((l = o), (o = r)));
          ((L = u), (u = Ta(p, g)));
        } else ((l = u), (u = r));
      return ((R[C] = { nextPos: l, result: u }), u);
    }
    function Yi() {
      var u,
        p,
        g,
        o,
        v,
        y = l * 76 + 72,
        C = R[y];
      if (C) return ((l = C.nextPos), C.result);
      if (
        ((u = l),
        (p = l),
        f.substr(l, 2) === Nr ? ((g = Nr), (l += 2)) : ((g = r), T === 0 && N(sa)),
        g !== r)
      ) {
        for (
          o = [], Ne.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Le));
          v !== r;

        )
          (o.push(v), Ne.test(f.charAt(l)) ? ((v = f.charAt(l)), l++) : ((v = r), T === 0 && N(Le)));
        ((g = [g, o]), (p = g));
      } else ((l = p), (p = r));
      return (p !== r ? (u = f.substring(u, l)) : (u = p), (R[y] = { nextPos: l, result: u }), u);
    }
    function zi() {
      var u,
        p,
        g,
        o,
        v,
        y,
        C,
        M = l * 76 + 73,
        ue = R[M];
      if (ue) return ((l = ue.nextPos), ue.result);
      if (
        ((u = l),
        (p = l),
        f.substr(l, 2) === Lr ? ((g = Lr), (l += 2)) : ((g = r), T === 0 && N(ta)),
        g !== r)
      ) {
        for (
          o = [],
            v = l,
            y = l,
            T++,
            f.substr(l, 2) === Fe ? ((C = Fe), (l += 2)) : ((C = r), T === 0 && N(ar)),
            T--,
            C === r ? (y = void 0) : ((l = y), (y = r)),
            y !== r
              ? (f.length > l ? ((C = f.charAt(l)), l++) : ((C = r), T === 0 && N(Vr)),
                C !== r ? ((L = v), (v = Jr(C))) : ((l = v), (v = r)))
              : ((l = v), (v = r));
          v !== r;

        )
          (o.push(v),
            (v = l),
            (y = l),
            T++,
            f.substr(l, 2) === Fe ? ((C = Fe), (l += 2)) : ((C = r), T === 0 && N(ar)),
            T--,
            C === r ? (y = void 0) : ((l = y), (y = r)),
            y !== r
              ? (f.length > l ? ((C = f.charAt(l)), l++) : ((C = r), T === 0 && N(Vr)),
                C !== r ? ((L = v), (v = Jr(C))) : ((l = v), (v = r)))
              : ((l = v), (v = r)));
        (f.substr(l, 2) === Fe ? ((v = Fe), (l += 2)) : ((v = r), T === 0 && N(ar)),
          v !== r ? ((g = [g, o, v]), (p = g)) : ((l = p), (p = r)));
      } else ((l = p), (p = r));
      return (p !== r ? (u = f.substring(u, l)) : (u = p), (R[M] = { nextPos: l, result: u }), u);
    }
    function ze() {
      var u,
        p,
        g,
        o = l * 76 + 74,
        v = R[o];
      if (v) return ((l = v.nextPos), v.result);
      if (
        (T++,
        (u = l),
        (p = []),
        qr.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Xr)),
        g !== r)
      )
        for (; g !== r; )
          (p.push(g), qr.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(Xr)));
      else p = r;
      return (
        p !== r ? (u = f.substring(u, l)) : (u = p),
        T--,
        u === r && ((p = r), T === 0 && N(aa)),
        (R[o] = { nextPos: l, result: u }),
        u
      );
    }
    function ge() {
      var u,
        p,
        g,
        o = l * 76 + 75,
        v = R[o];
      return v
        ? ((l = v.nextPos), v.result)
        : ((u = l),
          (p = l),
          T++,
          qe.test(f.charAt(l)) ? ((g = f.charAt(l)), l++) : ((g = r), T === 0 && N(je)),
          T--,
          g === r ? (p = void 0) : ((l = p), (p = r)),
          p !== r ? ((g = Q()), (L = u), (u = Ca(g))) : ((l = u), (u = r)),
          (R[o] = { nextPos: l, result: u }),
          u);
    }
    f = ac(f);
    let ae = (u, p) => ({ type: u, ...p }),
      ys = (...u) => u.flat().filter((p) => p != null && p !== "" && p.length !== 0),
      Hi = (u) => (u.length > 1 ? u : u[0]),
      Vi = (...u) => Hi(ys(u.flat())),
      Xi = (...u) =>
        u.flat().reduce((p, [g, o]) => ({ type: "binary", operator: g, left: p, right: o }));
    if (((rr = _()), rr !== r && l === f.length)) return rr;
    throw (
      rr !== r && l < f.length && N(mi()),
      es(ir, ke < f.length ? f.charAt(ke) : null, ke < f.length ? sr(ke, ke + 1) : sr(ke, ke))
    );
  }
  var ic = function (f, x) {
    return pi(zn)(x?.preserveComments ? f : rc(f), x);
  };
  var nc = {
    float: "float",
    vec2: "float2",
    vec3: "float3",
    vec4: "float4",
    int: "int",
    ivec2: "int2",
    ivec3: "int3",
    ivec4: "int4",
    bool: "bool",
    bvec2: "bool2",
    bvec3: "bool3",
    bvec4: "bool4",
    mat2: "float2x2",
    mat3: "float3x3",
    mat4: "float4x4",
    sampler2D: "int",
  };
  function lc(f) {
    let x = !1,
      r = ic(f, { preserveComments: !1 });
    Ns(r, {
      version: {
        enter(I) {
          x = Number.parseInt(I.node.value, 10) >= 300;
        },
      },
    });
    let b = jn(Wn(r)),
      k = (I) => b.substring(I.start.offset, I.end.offset),
      _ = qn(b, { stage: "fragment", failOnWarn: !0 }),
      O = q1(_);
    if (!O) throw new Error("main() is missing!");
    let G = new Set();
    for (let I of _.scopes) {
      for (let F of Object.keys(I.bindings)) G.add(F);
      for (let F of Object.keys(I.types)) G.add(F);
      for (let F of Object.keys(I.functions)) G.add(F);
    }
    let V = [];
    Ve(_, {
      declarator_list: {
        enter(I) {
          if (Hn(I.node.specified_type)) {
            let F = I.node.specified_type.specifier.specifier;
            if (F.type !== "keyword" || !nc[F.token])
              throw new Error(`Unsupported uniform type: ${k(I.node.specified_type.location)}`);
            for (let K of I.node.declarations)
              switch (F.token) {
                case "sampler2D":
                  V.push({ name: K.identifier.identifier, type: "sampler2D" });
                  break;
                case "bool":
                case "bvec2":
                case "bvec3":
                case "bvec4":
                  V.push({ name: K.identifier.identifier, type: "bool" });
                  break;
                case "int":
                case "ivec2":
                case "ivec3":
                case "ivec4":
                  V.push({ name: K.identifier.identifier, type: "int" });
                  break;
                case "float":
                case "vec2":
                case "vec3":
                case "vec4":
                  V.push({ name: K.identifier.identifier, type: "float" });
              }
          }
        },
      },
    });
    let j = (I) => {
        let F,
          K = 0;
        do F = `${I}_${K++}`;
        while (G.has(F));
        return (G.add(F), F);
      },
      U,
      H = j("fragCoord"),
      re = [],
      Pe = new Map(),
      oe = new Map(),
      ce,
      fe;
    if (
      (Ve(_, {
        identifier: {
          enter(I) {
            !x && I.node.identifier === "gl_FragColor"
              ? (U ?? (U = j("fragColor")), (I.node.identifier = U))
              : I.node.identifier === "gl_FragCoord" && (I.node.identifier = H);
          },
        },
        function_call: {
          enter(I) {
            if (I.node.identifier.type !== "identifier") return;
            let F = I.node.identifier.identifier;
            F === (x ? "texture" : "texture2D")
              ? (ce ?? (ce = j("texture")), (I.node.identifier.identifier = ce))
              : F === "textureSize" &&
                (fe ?? (fe = j("textureSize")), (I.node.identifier.identifier = fe));
          },
        },
        declaration_statement: {
          enter(I) {
            let F = I.node.declaration;
            if (F.type === "precision") {
              I.remove();
              return;
            } else if (F.type === "declarator_list") {
              let K = F.specified_type.qualifiers;
              if (!K) return;
              for (let se of K)
                if (se.type === "keyword")
                  if (se.token === "out") {
                    if (U || F.declarations.length !== 1)
                      throw new Error("More than one `out` variables are not allowed!");
                    if (
                      F.declarations[0].quantifier?.length ||
                      F.specified_type.specifier.specifier.type !== "keyword" ||
                      F.specified_type.specifier.specifier.token !== "vec4" ||
                      F.specified_type.specifier.quantifier?.length
                    )
                      throw new Error("Must use a single `out vec4` variable!" + JSON.stringify(F));
                    ((U = F.declarations[0].identifier.identifier), I.remove());
                    return;
                  } else {
                    if (se.token === "in" || se.token === "varying")
                      throw new Error("The shader must not use anything but gl_FragCoord and uniforms!");
                    if (
                      se.token === "uniform" &&
                      F.specified_type.specifier.specifier.type === "keyword" &&
                      F.specified_type.specifier.specifier.token === "sampler2D"
                    ) {
                      F.specified_type.specifier.specifier.token = "shader";
                      for (let xe of F.declarations)
                        (Pe.set(xe.identifier.identifier, re.length), re.push(xe.identifier.identifier));
                    }
                  }
            }
          },
        },
      }),
      !U)
    )
      throw new Error("No color output found. Expected `out vec4 <name>` or `gl_FragColor`.");
    if (
      (Ve(_, {
        keyword: {
          enter(I) {
            I.node.token = nc[I.node.token] ?? I.node.token;
          },
        },
      }),
      Ve(_, {
        declarator_list: {
          enter(I) {
            Hn(I.node.specified_type) && I.skip();
          },
        },
        identifier: {
          enter(I) {
            I.node.identifier = Pe.get(I.node.identifier)?.toString() ?? I.node.identifier;
          },
        },
      }),
      ce &&
        (re.length === 1
          ? _.program.unshift(`float4 ${ce}(int t, float2 p) { return ${re[0]}.eval(p); }
`)
          : _.program.unshift(`float4 ${ce}(int t, float2 p) {
  switch (t) {
    ${re.map((I, F) => `case ${F}:${F === re.length - 1 ? " default:" : ""} return ${I}.eval(p);`).join(`
`)}
  }
}
`)),
      fe)
    ) {
      for (let I of re) oe.set(I, j("uTextureSize"));
      (_.program.unshift(`int2 ${fe}(int t, int lod) { return ${fe}(t); }
`),
        re.length === 1
          ? _.program.unshift(`int2 ${fe}(int t) { return ${oe.get(re[0])}; }
`)
          : _.program.unshift(`int2 ${fe}(int t) {
  switch (t) {
    ${re.map((I, F) => `case ${F}:${F === re.length - 1 ? " default:" : ""} return ${oe.get(I)};`).join(`
`)}
  }
}
`));
    }
    let z = 0;
    for (let I = 0; I < _.program.length; I++) {
      let F = _.program[I];
      F.type === "declaration_statement" &&
        F.declaration.type === "declarator_list" &&
        Hn(F.declaration.specified_type) &&
        _.program.splice(z++, 0, ..._.program.splice(I, 1));
    }
    if (oe.size !== 0) {
      for (let I of V)
        if (I.type === "sampler2D") {
          let F = oe.get(I.name);
          if (F === void 0) continue;
          ((I.sizeName = F),
            _.program.splice(
              z++,
              0,
              `uniform int2 ${F};
`,
            ));
        }
    }
    _.program.splice(
      z,
      0,
      `
    float4 ${U};
    float2 ${H};
    `,
    );
    let q = j("fragCoord");
    return (
      j1(O, U, H, q),
      x &&
        _.program.unshift(`#version 300
`),
      { sksl: Qo(_), uniforms: V }
    );
  }
  function q1(f) {
    for (let x of f.program)
      if (x.type === "function" && x.prototype.header.name.identifier === "main") return x;
  }
  function j1(f, x, r, b) {
    ((f.prototype.header.returnType = "float4 "),
      (f.prototype.parameters = [`float2 ${b}`]),
      f.body.statements.unshift(`${r} = ${b};
`),
      Ve(f.body, {
        return_statement: {
          enter(k) {
            k.replaceWith({
              type: "literal",
              literal: `return ${x};`,
              whitespace: `
`,
            });
          },
        },
      }),
      f.body.statements.push(`return ${x};
`));
  }
  function Hn(f) {
    return f.qualifiers?.some((x) => x.type === "keyword" && x.token === "uniform") === !0;
  }
  var W1 = ["float", "int", "bool", "vec2", "vec3", "vec4", "ivec2", "ivec3", "ivec4", "sampler2D"];
  function uc(f) {
    let x = qn(f, { stage: "fragment", includeLocation: !0 }),
      r = [];
    for (let b of x.program) {
      if (b.type !== "declaration_statement") continue;
      let k = b.declaration;
      if (k.type !== "declarator_list" || !Y1(k)) continue;
      let _ = z1(k);
      if (_ == null) continue;
      let O = k.location?.start?.offset,
        G = O != null ? H1(f, O) : {};
      for (let V of k.declarations)
        r.push({ name: V.identifier.identifier, glslType: _, annotations: G });
    }
    return r;
  }
  function Y1(f) {
    let x = f.specified_type?.qualifiers ?? [];
    for (let r of x) if (r.type === "keyword" && r.token === "uniform") return !0;
    return !1;
  }
  function z1(f) {
    let x = f.specified_type?.specifier?.specifier;
    if (x.type === "keyword" && W1.includes(x.token)) return x.token;
  }
  function H1(f, x) {
    let r = x - 1;
    for (; r >= 0 && V1(f[r]); ) r--;
    if (r < 3 || f[r] !== "/" || f[r - 1] !== "*") return {};
    let b = r - 2;
    for (; b >= 1; ) {
      if (f[b - 1] === "/" && f[b] === "*") {
        let k = f.substring(b + 1, r - 1);
        return k.startsWith("*") ? X1(k.substring(1)) : {};
      }
      b--;
    }
    return {};
  }
  function V1(f) {
    return (
      f === " " ||
      f === "	" ||
      f ===
        `
` ||
      f === "\r"
    );
  }
  function X1(f) {
    let x = {};
    for (let r of f.split(`
`)) {
      let b = r.replace(/^\s*\*\s?/, "").trim();
      if (b.length === 0) continue;
      let k = b;
      for (; k.length > 0; ) {
        let _ = k.match(/^@(\w+)\s*/);
        if (!_) break;
        let O = _[1];
        k = k.substring(_[0].length);
        let { args: G, remaining: V } = K1(k);
        ((k = V), Z1(x, O, G));
      }
    }
    return x;
  }
  function K1(f) {
    if (f.length === 0) return { args: "", remaining: "" };
    if (f[0] === "(") {
      let r = 0,
        b = -1;
      for (let k = 0; k < f.length; k++)
        if (f[k] === "(") r++;
        else if (f[k] === ")" && (r--, r === 0)) {
          b = k;
          break;
        }
      if (b < 0) throw new Error(`Unterminated argument list in annotation: '${f}'`);
      return { args: f.substring(1, b), remaining: f.substring(b + 1).trimStart() };
    }
    let x = f.indexOf("@");
    return x < 0
      ? { args: f.trim(), remaining: "" }
      : { args: f.substring(0, x).trim(), remaining: f.substring(x) };
  }
  function Z1(f, x, r) {
    switch (x) {
      case "color":
        if (r.length > 0) throw new Error("@color takes no arguments");
        f.color = !0;
        break;
      case "resolution":
        if (r.length > 0) throw new Error("@resolution takes no arguments");
        f.resolution = !0;
        break;
      case "time":
        if (r.length > 0) throw new Error("@time takes no arguments");
        f.time = !0;
        break;
      case "mouse":
        if (r.length > 0) throw new Error("@mouse takes no arguments");
        f.mouse = !0;
        break;
      case "min":
        f.min = fc("@min", r);
        break;
      case "max":
        f.max = fc("@max", r);
        break;
      case "range": {
        let b = oc(r);
        if (b.length !== 2) throw new Error("@range expects 2 numeric arguments");
        ((f.min = Ls("@range", b[0])), (f.max = Ls("@range", b[1])));
        break;
      }
      case "default":
        f.defaultValue = Q1(r);
        break;
      case "sdf":
        if (r.length > 0) throw new Error("@sdf takes no arguments");
        f.sdf = !0;
        break;
      case "content":
        if (r.length > 0) throw new Error("@content takes no arguments");
        f.content = !0;
        break;
      case "backdrop":
        if (r.length > 0) throw new Error("@backdrop takes no arguments");
        f.backdrop = !0;
        break;
      case "mipmap":
        switch (r.trim()) {
          case "":
          case "true":
            f.mipmap = !0;
            break;
          case "false":
            f.mipmap = !1;
            break;
          default:
            throw new Error("@mipmap takes true or false");
        }
        break;
      case "label": {
        let b = r.trim();
        if (b.length === 0) throw new Error("@label requires a value");
        f.label = b;
        break;
      }
      default:
        throw new Error(`Unknown annotation directive: @${x}`);
    }
  }
  function Q1(f) {
    let x = f.trim();
    if (x.length === 0) throw new Error("@default requires a value");
    if (x === "true") return !0;
    if (x === "false") return !1;
    if (x.startsWith("#")) {
      if (!/^#[0-9a-fA-F]+$/.test(x)) throw new Error(`@default invalid hex literal: '${x}'`);
      return x;
    }
    let r = oc(x);
    return r.length === 1
      ? Number.isFinite(Number.parseFloat(r[0]))
        ? Ls("@default", r[0])
        : r[0]
      : r.map((b) => Ls("@default", b));
  }
  function oc(f) {
    return f
      .split(",")
      .map((x) => x.trim())
      .filter((x) => x.length > 0);
  }
  function fc(f, x) {
    let r = x.trim();
    if (r.length === 0) throw new Error(`${f} requires a numeric argument`);
    return Ls(f, r);
  }
  function Ls(f, x) {
    let r = Number.parseFloat(x);
    if (!Number.isFinite(r)) throw new Error(`${f} got non-numeric value: '${x}'`);
    return r;
  }
  async function J1(f) {
    let { sksl: x, uniforms: r } = lc(f.source),
      b = uc(f.source);
    return { sksl: x, uniforms: r, declarations: b };
  }
  var cc = {
    name: "shader-parse",
    handlers: { 0: { run: J1, transferParams: () => [], transferResult: () => [] } },
  };
  Bo(globalThis, cc.handlers);
})();
