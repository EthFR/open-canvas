import { createCommonJS, defineExports, gde, toESModule } from "../runtime.js";

var _de = {
  url: ``,
  title: ``,
  loading: false,
  canGoBack: false,
  canGoForward: false,
  pickerActive: false,
  pick: void 0,
  capture: void 0
};
var vde = class extends gde {
  setPickerState(e, t) {
    (this.picking !== e || this.pick !== t) && (this.picking = e, this.pick = t, this.syncPickerZoom(), this.notifyState());
  }
  pickerState() {
    return {
      picking: this.picking,
      pick: this.pick
    };
  }
  opensLinksOnCanvas() {
    return false;
  }
  constructor(e, t) {
    super(e, t, 30), this.zoom = 1, this.picking = false, this.container.style.pointerEvents = `auto`;
  }
  setRect(e, t, n) {
    this.rect = e, this.clipRect = t ?? e, this.viewportCss = n, this.container.style.visibility = e && this.webview ? `` : `hidden`, this.sync();
  }
  presentedScale() {
    let e = this.rect,
      t = this.viewportCss;
    return e && t && t.width > 0 ? e.width / t.width : this.zoom;
  }
  sync() {
    let e = this.rect,
      t = this.clipRect;
    if (!e || !t) return;
    let n = this.presentedScale(),
      r = this.viewportCss;
    this.applyGeometry(t, `matrix(${n}, 0, 0, ${n}, ${e.x - t.x}, ${e.y - t.y})`, r ? r.width : e.width / n, r ? r.height : e.height / n), this.syncPickerZoom();
  }
  syncPickerZoom() {
    if (!this.picking && !this.pick) {
      this.lastPickerZoom = void 0;
      return;
    }
    let e = this.presentedScale();
    this.contentsId != null && e !== this.lastPickerZoom && (this.lastPickerZoom = e, this.notifyPickerZoom(e));
  }
  load(e, t) {
    this.pendingScroll = t, this.restoredScroll = t === void 0, this.loadUrl(e), this.setRect(this.rect, this.clipRect, this.viewportCss);
  }
  closePage() {
    this.dropWebview(), this.loading = false, this.picking = false, this.pick = void 0, this.setRect(this.rect, this.clipRect, this.viewportCss), this.notifyState();
  }
  setViewport(e, t) {
    this.zoom = e, this.deviceId = t, this.applyWebviewSettings(t, false), this.sync();
  }
  get pageZoom() {
    return this.presentedScale();
  }
  initialScroll() {
    return this.pendingScroll;
  }
  onDomReady() {
    this.applyWebviewSettings(this.deviceId, true);
  }
  syncZoomOwner() {
    this.releaseZoom();
  }
  afterCaptureStaging() {
    this.sync();
  }
  captureTransformZoom() {
    return this.presentedScale();
  }
  onNavigated() {}
  onLoadingChange() {}
  onWebviewChannel() {}
};
var yde = createCommonJS((e, t, n) => {
  var r;
  (function (n, i) {
    typeof e == `object` && t !== void 0 ? t.exports = i() : typeof r == `function` && r.amd ? r(i) : (n = typeof globalThis < `u` ? globalThis : n || self, n.svgson = i());
  })(n, function () {
    var e = function (e) {
      return e != null && (t(e) || n(e) || !!e._isBuffer);
    };
    function t(e) {
      return !!e.constructor && typeof e.constructor.isBuffer == `function` && e.constructor.isBuffer(e);
    }
    function n(e) {
      return typeof e.readFloatLE == `function` && typeof e.slice == `function` && t(e.slice(0, 0));
    }
    var r = Object.prototype.toString,
      i = function (t) {
        if (t === void 0) return `undefined`;
        if (t === null) return `null`;
        if (t === true || t === false || t instanceof Boolean) return `boolean`;
        if (typeof t == `string` || t instanceof String) return `string`;
        if (typeof t == `number` || t instanceof Number) return `number`;
        if (typeof t == `function` || t instanceof Function) return `function`;
        if (Array.isArray !== void 0 && Array.isArray(t)) return `array`;
        if (t instanceof RegExp) return `regexp`;
        if (t instanceof Date) return `date`;
        var n = r.call(t);
        return n === `[object RegExp]` ? `regexp` : n === `[object Date]` ? `date` : n === `[object Arguments]` ? `arguments` : n === `[object Error]` ? `error` : e(t) ? `buffer` : n === `[object Set]` ? `set` : n === `[object WeakSet]` ? `weakset` : n === `[object Map]` ? `map` : n === `[object WeakMap]` ? `weakmap` : n === `[object Symbol]` ? `symbol` : n === `[object Int8Array]` ? `int8array` : n === `[object Uint8Array]` ? `uint8array` : n === `[object Uint8ClampedArray]` ? `uint8clampedarray` : n === `[object Int16Array]` ? `int16array` : n === `[object Uint16Array]` ? `uint16array` : n === `[object Int32Array]` ? `int32array` : n === `[object Uint32Array]` ? `uint32array` : n === `[object Float32Array]` ? `float32array` : n === `[object Float64Array]` ? `float64array` : `object`;
      };
    function a(e, t) {
      return t = {
        exports: {}
      }, e(t, t.exports), t.exports;
    }
    var o = a(function (e) {
        (function () {
          function t(e, t) {
            if (typeof t != `function`) return e;
            var n = {};
            for (var r in e) Object.prototype.hasOwnProperty.call(e, r) && (n[t(r, e[r]) || r] = e[r]);
            return n;
          }
          e.exports ? e.exports = t : window.rename = t;
        })();
      }),
      s = function e(t, n) {
        var r = i(t);
        if (r !== `object` && r !== `array`) throw Error(`expected an object`);
        var a = [];
        for (var s in r === `object` && (t = o(t, n), a = {}), t) if (t.hasOwnProperty(s)) {
          var c = t[s];
          i(c) === `object` || i(c) === `array` ? a[s] = e(c, n) : a[s] = c;
        }
        return a;
      },
      c = a(function (e) {
        var t = Object.prototype.hasOwnProperty,
          n = `~`;
        function r() {}
        Object.create && (r.prototype = Object.create(null), new r().__proto__ || (n = false));
        function i(e, t, n) {
          this.fn = e, this.context = t, this.once = n || false;
        }
        function a() {
          this._events = new r(), this._eventsCount = 0;
        }
        a.prototype.eventNames = function () {
          var e = [],
            r,
            i;
          if (this._eventsCount === 0) return e;
          for (i in r = this._events) t.call(r, i) && e.push(n ? i.slice(1) : i);
          return Object.getOwnPropertySymbols ? e.concat(Object.getOwnPropertySymbols(r)) : e;
        }, a.prototype.listeners = function (e, t) {
          var r = n ? n + e : e,
            i = this._events[r];
          if (t) return !!i;
          if (!i) return [];
          if (i.fn) return [i.fn];
          for (var a = 0, o = i.length, s = Array(o); a < o; a++) s[a] = i[a].fn;
          return s;
        }, a.prototype.emit = function (e, t, r, i, a, o) {
          var s = n ? n + e : e;
          if (!this._events[s]) return false;
          var c = this._events[s],
            l = arguments.length,
            u,
            d;
          if (c.fn) {
            switch (c.once && this.removeListener(e, c.fn, void 0, true), l) {
              case 1:
                return c.fn.call(c.context), true;
              case 2:
                return c.fn.call(c.context, t), true;
              case 3:
                return c.fn.call(c.context, t, r), true;
              case 4:
                return c.fn.call(c.context, t, r, i), true;
              case 5:
                return c.fn.call(c.context, t, r, i, a), true;
              case 6:
                return c.fn.call(c.context, t, r, i, a, o), true;
            }
            for (d = 1, u = Array(l - 1); d < l; d++) u[d - 1] = arguments[d];
            c.fn.apply(c.context, u);
          } else {
            var f = c.length,
              p;
            for (d = 0; d < f; d++) switch (c[d].once && this.removeListener(e, c[d].fn, void 0, true), l) {
              case 1:
                c[d].fn.call(c[d].context);
                break;
              case 2:
                c[d].fn.call(c[d].context, t);
                break;
              case 3:
                c[d].fn.call(c[d].context, t, r);
                break;
              case 4:
                c[d].fn.call(c[d].context, t, r, i);
                break;
              default:
                if (!u) for (p = 1, u = Array(l - 1); p < l; p++) u[p - 1] = arguments[p];
                c[d].fn.apply(c[d].context, u);
            }
          }
          return true;
        }, a.prototype.on = function (e, t, r) {
          var a = new i(t, r || this),
            o = n ? n + e : e;
          return this._events[o] ? this._events[o].fn ? this._events[o] = [this._events[o], a] : this._events[o].push(a) : (this._events[o] = a, this._eventsCount++), this;
        }, a.prototype.once = function (e, t, r) {
          var a = new i(t, r || this, true),
            o = n ? n + e : e;
          return this._events[o] ? this._events[o].fn ? this._events[o] = [this._events[o], a] : this._events[o].push(a) : (this._events[o] = a, this._eventsCount++), this;
        }, a.prototype.removeListener = function (e, t, i, a) {
          var o = n ? n + e : e;
          if (!this._events[o]) return this;
          if (!t) return --this._eventsCount === 0 ? this._events = new r() : delete this._events[o], this;
          var s = this._events[o];
          if (s.fn) s.fn !== t || a && !s.once || i && s.context !== i || (--this._eventsCount === 0 ? this._events = new r() : delete this._events[o]);else {
            for (var c = 0, l = [], u = s.length; c < u; c++) (s[c].fn !== t || a && !s[c].once || i && s[c].context !== i) && l.push(s[c]);
            l.length ? this._events[o] = l.length === 1 ? l[0] : l : --this._eventsCount === 0 ? this._events = new r() : delete this._events[o];
          }
          return this;
        }, a.prototype.removeAllListeners = function (e) {
          var t;
          return e ? (t = n ? n + e : e, this._events[t] && (--this._eventsCount === 0 ? this._events = new r() : delete this._events[t])) : (this._events = new r(), this._eventsCount = 0), this;
        }, a.prototype.off = a.prototype.removeListener, a.prototype.addListener = a.prototype.on, a.prototype.setMaxListeners = function () {
          return this;
        }, a.prefixed = n, a.EventEmitter = a, e.exports = a;
      });
    function l(e, t, n) {
      return t in e ? Object.defineProperty(e, t, {
        value: n,
        enumerable: true,
        configurable: true,
        writable: true
      }) : e[t] = n, e;
    }
    var u = function () {},
      d = {
        data: `state-data`,
        cdata: `state-cdata`,
        tagBegin: `state-tag-begin`,
        tagName: `state-tag-name`,
        tagEnd: `state-tag-end`,
        attributeNameStart: `state-attribute-name-start`,
        attributeName: `state-attribute-name`,
        attributeNameEnd: `state-attribute-name-end`,
        attributeValueBegin: `state-attribute-value-begin`,
        attributeValue: `state-attribute-value`
      },
      f = {
        lt: `action-lt`,
        gt: `action-gt`,
        space: `action-space`,
        equal: `action-equal`,
        quote: `action-quote`,
        slash: `action-slash`,
        char: `action-char`,
        error: `action-error`
      },
      p = {
        text: `text`,
        openTag: `open-tag`,
        closeTag: `close-tag`,
        attributeName: `attribute-name`,
        attributeValue: `attribute-value`
      },
      m = {
        " ": f.space,
        "	": f.space,
        "\n": f.space,
        "\r": f.space,
        "<": f.lt,
        ">": f.gt,
        '"': f.quote,
        "'": f.quote,
        "=": f.equal,
        "/": f.slash
      },
      h = function (e) {
        return m[e] || f.char;
      },
      g = {
        State: d,
        Action: f,
        Type: p,
        create: function (e) {
          var t, n, r, i, a, o, s, m, g, _;
          e = Object.assign({
            debug: false
          }, e);
          var v = new c(),
            y = d.data,
            b = ``,
            x = ``,
            S = ``,
            C = ``,
            w = ``,
            T = ``,
            E = function (t, n) {
              if (x[0] !== `?` && x[0] !== `!`) {
                var r = {
                  type: t,
                  value: n
                };
                e.debug && console.log(`emit:`, r), v.emit(`data`, r);
              }
            };
          v.stateMachine = (_ = {}, l(_, d.data, (t = {}, l(t, f.lt, function () {
            b.trim() && E(p.text, b), x = ``, w = false, y = d.tagBegin;
          }), l(t, f.char, function (e) {
            b += e;
          }), t)), l(_, d.cdata, l({}, f.char, function (e) {
            b += e, b.substr(-3) === `]]>` && (E(p.text, b.slice(0, -3)), b = ``, y = d.data);
          })), l(_, d.tagBegin, (n = {}, l(n, f.space, u), l(n, f.char, function (e) {
            x = e, y = d.tagName;
          }), l(n, f.slash, function () {
            x = ``, w = true;
          }), n)), l(_, d.tagName, (r = {}, l(r, f.space, function () {
            w ? y = d.tagEnd : (y = d.attributeNameStart, E(p.openTag, x));
          }), l(r, f.gt, function () {
            E(w ? p.closeTag : p.openTag, x), b = ``, y = d.data;
          }), l(r, f.slash, function () {
            y = d.tagEnd, E(p.openTag, x);
          }), l(r, f.char, function (e) {
            x += e, x === `![CDATA[` && (y = d.cdata, b = ``, x = ``);
          }), r)), l(_, d.tagEnd, (i = {}, l(i, f.gt, function () {
            E(p.closeTag, x), b = ``, y = d.data;
          }), l(i, f.char, u), i)), l(_, d.attributeNameStart, (a = {}, l(a, f.char, function (e) {
            S = e, y = d.attributeName;
          }), l(a, f.gt, function () {
            b = ``, y = d.data;
          }), l(a, f.space, u), l(a, f.slash, function () {
            w = true, y = d.tagEnd;
          }), a)), l(_, d.attributeName, (o = {}, l(o, f.space, function () {
            y = d.attributeNameEnd;
          }), l(o, f.equal, function () {
            E(p.attributeName, S), y = d.attributeValueBegin;
          }), l(o, f.gt, function () {
            C = ``, E(p.attributeName, S), E(p.attributeValue, C), b = ``, y = d.data;
          }), l(o, f.slash, function () {
            w = true, C = ``, E(p.attributeName, S), E(p.attributeValue, C), y = d.tagEnd;
          }), l(o, f.char, function (e) {
            S += e;
          }), o)), l(_, d.attributeNameEnd, (s = {}, l(s, f.space, u), l(s, f.equal, function () {
            E(p.attributeName, S), y = d.attributeValueBegin;
          }), l(s, f.gt, function () {
            C = ``, E(p.attributeName, S), E(p.attributeValue, C), b = ``, y = d.data;
          }), l(s, f.char, function (e) {
            C = ``, E(p.attributeName, S), E(p.attributeValue, C), S = e, y = d.attributeName;
          }), s)), l(_, d.attributeValueBegin, (m = {}, l(m, f.space, u), l(m, f.quote, function (e) {
            T = e, C = ``, y = d.attributeValue;
          }), l(m, f.gt, function () {
            C = ``, E(p.attributeValue, C), b = ``, y = d.data;
          }), l(m, f.char, function (e) {
            T = ``, C = e, y = d.attributeValue;
          }), m)), l(_, d.attributeValue, (g = {}, l(g, f.space, function (e) {
            T ? C += e : (E(p.attributeValue, C), y = d.attributeNameStart);
          }), l(g, f.quote, function (e) {
            T === e ? (E(p.attributeValue, C), y = d.attributeNameStart) : C += e;
          }), l(g, f.gt, function (e) {
            T ? C += e : (E(p.attributeValue, C), b = ``, y = d.data);
          }), l(g, f.slash, function (e) {
            T ? C += e : (E(p.attributeValue, C), w = true, y = d.tagEnd);
          }), l(g, f.char, function (e) {
            C += e;
          }), g)), _);
          var D = function (t) {
            e.debug && console.log(y, t);
            var n = v.stateMachine[y];
            (n[h(t)] || n[f.error] || n[f.char])(t);
          };
          return v.write = function (e) {
            for (var t = e.length, n = 0; n < t; n++) D(e[n]);
          }, v;
        }
      },
      _ = g.Type,
      v = {
        element: `element`,
        text: `text`
      },
      y = function (e) {
        return Object.assign({
          name: ``,
          type: v.element,
          value: ``,
          parent: null,
          attributes: {},
          children: []
        }, e);
      },
      b = function (e) {
        e = Object.assign({
          stream: false,
          parentNodes: true,
          doneEvent: `done`,
          tagPrefix: `tag:`,
          emitTopLevelOnly: false,
          debug: false
        }, e);
        var t = void 0,
          n = void 0,
          r = void 0,
          i = void 0,
          a = new c(),
          o = function (o) {
            switch (o.type) {
              case _.openTag:
                if (r === null) r = n, r.name = o.value;else {
                  var s = y({
                    name: o.value,
                    parent: r
                  });
                  r.children.push(s), r = s;
                }
                break;
              case _.closeTag:
                var c = r.parent;
                if (e.parentNodes || (r.parent = null), r.name !== o.value) break;
                e.stream && c === n && (n.children = [], r.parent = null), e.emitTopLevelOnly && c !== n || (a.emit(e.tagPrefix + r.name, r), a.emit(`tag`, r.name, r)), r === n && (t.removeAllListeners(`data`), a.emit(e.doneEvent, r), n = null), r = c;
                break;
              case _.text:
                r && r.children.push(y({
                  type: v.text,
                  value: o.value,
                  parent: e.parentNodes ? r : null
                }));
                break;
              case _.attributeName:
                i = o.value, r.attributes[i] = ``;
                break;
              case _.attributeValue:
                r.attributes[i] = o.value;
            }
          };
        return a.reset = function () {
          t = g.create({
            debug: e.debug
          }), t.on(`data`, o), n = y(), r = null, i = ``, a.parse = t.write;
        }, a.reset(), a;
      },
      x = {
        parseSync: function (e, t) {
          t = Object.assign({}, t, {
            stream: false,
            tagPrefix: `:`
          });
          var n = b(t),
            r = void 0;
          return n.on(`done`, function (e) {
            r = e;
          }), n.parse(e), r;
        },
        create: b,
        NodeType: v
      }.parseSync,
      S = function (e) {
        var t = x(`<root>${e}</root>`, {
          parentNodes: false
        });
        if (t.children && t.children.length > 0 && t.children.every(function (e) {
          return e.name === `svg`;
        })) return t.children.length === 1 ? t.children[0] : t.children;
        throw Error(`nothing to parse`);
      },
      C = function (e) {
        return s(e, function (e) {
          return T(e) ? e : w(e);
        });
      },
      w = function (e) {
        return e.replace(/[-|:]([a-z])/gi, function (e, t) {
          return t.toUpperCase();
        });
      },
      T = function (e) {
        return /^(data|aria)(-\w+)/.test(e);
      },
      E = function (e) {
        if (e) {
          var t = String(e);
          return /[&<>]/.test(t) ? `<![CDATA[${t.replace(/]]>/, `]]]]><![CDATA[>`)}]]>` : t;
        }
        return ``;
      },
      D = function (e) {
        return String(e).replace(/&/g, `&amp;`).replace(/'/g, `&apos;`).replace(/"/g, `&quot;`).replace(/</g, `&lt;`).replace(/>/g, `&gt;`);
      },
      O = function (e) {
        var t = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {},
          n = t.transformNode,
          r = n === void 0 ? function (e) {
            return e;
          } : n,
          i = t.camelcase,
          a = i !== void 0 && i;
        return function (e) {
          var t = r(e);
          return a && (t = C(t)), t;
        }(S(e));
      };
    function k() {
      var e = [...arguments];
      return new Promise(function (t, n) {
        try {
          t(O.apply(void 0, e));
        } catch (e) {
          n(e);
        }
      });
    }
    return Object.assign({}, {
      parse: k,
      parseSync: O,
      stringify: function e(t) {
        var n = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {},
          r = n.transformAttr,
          i = r === void 0 ? function (e, t, n) {
            return `${e}="${n(t)}"`;
          } : r,
          a = n.transformNode,
          o = a === void 0 ? function (e) {
            return e;
          } : a,
          s = n.selfClose,
          c = s === void 0 || s;
        if (Array.isArray(t)) return t.map(function (t) {
          return e(t, {
            transformAttr: i,
            selfClose: c,
            transformNode: o
          });
        }).join(``);
        var l = o(t);
        if (l.type === `text`) return E(l.value);
        var u = ``;
        for (var d in l.attributes) {
          var f = i(d, l.attributes[d], D, l.name);
          u += f ? ` ${f}` : ``;
        }
        return l.children && l.children.length > 0 || !c ? `<${l.name}${u}>${e(l.children, {
          transformAttr: i,
          transformNode: o,
          selfClose: c
        })}</${l.name}>` : `<${l.name}${u}/>`;
      }
    });
  });
});
var bde = createCommonJS((e, t) => {
  t.exports = {};
});
var xde = createCommonJS((e, t) => {
  function n(e) {
    if (typeof e != `string`) throw TypeError(`Path must be a string. Received ` + JSON.stringify(e));
  }
  function r(e, t) {
    for (var n = ``, r = 0, i = -1, a = 0, o, s = 0; s <= e.length; ++s) {
      if (s < e.length) o = e.charCodeAt(s);else if (o === 47) break;else o = 47;
      if (o === 47) {
        if (i !== s - 1 && a !== 1) {
          if (i !== s - 1 && a === 2) {
            if (n.length < 2 || r !== 2 || n.charCodeAt(n.length - 1) !== 46 || n.charCodeAt(n.length - 2) !== 46) {
              if (n.length > 2) {
                var c = n.lastIndexOf(`/`);
                if (c !== n.length - 1) {
                  c === -1 ? (n = ``, r = 0) : (n = n.slice(0, c), r = n.length - 1 - n.lastIndexOf(`/`)), i = s, a = 0;
                  continue;
                }
              } else if (n.length === 2 || n.length === 1) {
                n = ``, r = 0, i = s, a = 0;
                continue;
              }
            }
            t && (n.length > 0 ? n += `/..` : n = `..`, r = 2);
          } else n.length > 0 ? n += `/` + e.slice(i + 1, s) : n = e.slice(i + 1, s), r = s - i - 1;
        }
        i = s, a = 0;
      } else o === 46 && a !== -1 ? ++a : a = -1;
    }
    return n;
  }
  function i(e, t) {
    var n = t.dir || t.root,
      r = t.base || (t.name || ``) + (t.ext || ``);
    return n ? n === t.root ? n + r : n + e + r : r;
  }
  var a = {
    resolve: function () {
      for (var e = ``, t = false, i, a = arguments.length - 1; a >= -1 && !t; a--) {
        var o;
        a >= 0 ? o = arguments[a] : (i === void 0 && (i = process.cwd()), o = i), n(o), o.length !== 0 && (e = o + `/` + e, t = o.charCodeAt(0) === 47);
      }
      return e = r(e, !t), t ? e.length > 0 ? `/` + e : `/` : e.length > 0 ? e : `.`;
    },
    normalize: function (e) {
      if (n(e), e.length === 0) return `.`;
      var t = e.charCodeAt(0) === 47,
        i = e.charCodeAt(e.length - 1) === 47;
      return e = r(e, !t), e.length === 0 && !t && (e = `.`), e.length > 0 && i && (e += `/`), t ? `/` + e : e;
    },
    isAbsolute: function (e) {
      return n(e), e.length > 0 && e.charCodeAt(0) === 47;
    },
    join: function () {
      if (arguments.length === 0) return `.`;
      for (var e, t = 0; t < arguments.length; ++t) {
        var r = arguments[t];
        n(r), r.length > 0 && (e === void 0 ? e = r : e += `/` + r);
      }
      return e === void 0 ? `.` : a.normalize(e);
    },
    relative: function (e, t) {
      if (n(e), n(t), e === t || (e = a.resolve(e), t = a.resolve(t), e === t)) return ``;
      for (var r = 1; r < e.length && e.charCodeAt(r) === 47; ++r);
      for (var i = e.length, o = i - r, s = 1; s < t.length && t.charCodeAt(s) === 47; ++s);
      for (var c = t.length - s, l = o < c ? o : c, u = -1, d = 0; d <= l; ++d) {
        if (d === l) {
          if (c > l) {
            if (t.charCodeAt(s + d) === 47) return t.slice(s + d + 1);
            if (d === 0) return t.slice(s + d);
          } else o > l && (e.charCodeAt(r + d) === 47 ? u = d : d === 0 && (u = 0));
          break;
        }
        var f = e.charCodeAt(r + d);
        if (f !== t.charCodeAt(s + d)) break;
        f === 47 && (u = d);
      }
      var p = ``;
      for (d = r + u + 1; d <= i; ++d) (d === i || e.charCodeAt(d) === 47) && (p.length === 0 ? p += `..` : p += `/..`);
      return p.length > 0 ? p + t.slice(s + u) : (s += u, t.charCodeAt(s) === 47 && ++s, t.slice(s));
    },
    _makeLong: function (e) {
      return e;
    },
    dirname: function (e) {
      if (n(e), e.length === 0) return `.`;
      for (var t = e.charCodeAt(0), r = t === 47, i = -1, a = true, o = e.length - 1; o >= 1; --o) if (t = e.charCodeAt(o), t === 47) {
        if (!a) {
          i = o;
          break;
        }
      } else a = false;
      return i === -1 ? r ? `/` : `.` : r && i === 1 ? `//` : e.slice(0, i);
    },
    basename: function (e, t) {
      if (t !== void 0 && typeof t != `string`) throw TypeError(`"ext" argument must be a string`);
      n(e);
      var r = 0,
        i = -1,
        a = true,
        o;
      if (t !== void 0 && t.length > 0 && t.length <= e.length) {
        if (t.length === e.length && t === e) return ``;
        var s = t.length - 1,
          c = -1;
        for (o = e.length - 1; o >= 0; --o) {
          var l = e.charCodeAt(o);
          if (l === 47) {
            if (!a) {
              r = o + 1;
              break;
            }
          } else c === -1 && (a = false, c = o + 1), s >= 0 && (l === t.charCodeAt(s) ? --s === -1 && (i = o) : (s = -1, i = c));
        }
        return r === i ? i = c : i === -1 && (i = e.length), e.slice(r, i);
      }
      for (o = e.length - 1; o >= 0; --o) if (e.charCodeAt(o) === 47) {
        if (!a) {
          r = o + 1;
          break;
        }
      } else i === -1 && (a = false, i = o + 1);
      return i === -1 ? `` : e.slice(r, i);
    },
    extname: function (e) {
      n(e);
      for (var t = -1, r = 0, i = -1, a = true, o = 0, s = e.length - 1; s >= 0; --s) {
        var c = e.charCodeAt(s);
        if (c === 47) {
          if (!a) {
            r = s + 1;
            break;
          }
        } else i === -1 && (a = false, i = s + 1), c === 46 ? t === -1 ? t = s : o !== 1 && (o = 1) : t !== -1 && (o = -1);
      }
      return t === -1 || i === -1 || o === 0 || o === 1 && t === i - 1 && t === r + 1 ? `` : e.slice(t, i);
    },
    format: function (e) {
      if (typeof e != `object` || !e) throw TypeError(`The "pathObject" argument must be of type Object. Received type ` + typeof e);
      return i(`/`, e);
    },
    parse: function (e) {
      n(e);
      var t = {
        root: ``,
        dir: ``,
        base: ``,
        ext: ``,
        name: ``
      };
      if (e.length === 0) return t;
      var r = e.charCodeAt(0),
        i = r === 47,
        a;
      i ? (t.root = `/`, a = 1) : a = 0;
      for (var o = -1, s = 0, c = -1, l = true, u = e.length - 1, d = 0; u >= a; --u) if (r = e.charCodeAt(u), r === 47) {
        if (!l) {
          s = u + 1;
          break;
        }
      } else c === -1 && (l = false, c = u + 1), r === 46 ? o === -1 ? o = u : d !== 1 && (d = 1) : o !== -1 && (d = -1);
      return o === -1 || c === -1 || d === 0 || d === 1 && o === c - 1 && o === s + 1 ? c !== -1 && (t.base = t.name = s === 0 && i ? e.slice(1, c) : e.slice(s, c)) : (s === 0 && i ? (t.name = e.slice(1, o), t.base = e.slice(1, c)) : (t.name = e.slice(s, o), t.base = e.slice(s, c)), t.ext = e.slice(o, c)), s > 0 ? t.dir = e.slice(0, s - 1) : i && (t.dir = `/`), t;
    },
    sep: `/`,
    delimiter: `:`,
    win32: null,
    posix: null
  };
  a.posix = a, t.exports = a;
});
var Sde = toESModule(yde());
var Cde = toESModule(bde(), 1);
var i1 = toESModule(xde(), 1);
var a1 = Symbol();
var o1 = (e, t, n) => {
  let r = t[e.type];
  if (!(r?.enter && r.enter(e, n) === a1)) {
    if (e.type === `root`) for (let n of e.children) o1(n, t, e);
    if (e.type === `element` && n.children.includes(e)) for (let n of e.children) o1(n, t, e);
    r?.exit && r.exit(e, n);
  }
};
var wde = (e, t, n, r, i) => {
  for (let a of n) {
    let n = r?.[a.name];
    if (n === false) continue;
    let o = {
        ...a.params,
        ...i,
        ...n
      },
      s = a.fn(e, o, t);
    s != null && o1(e, s);
  }
};
var Tde = ({
  name: e,
  plugins: t
}) => ({
  name: e,
  isPreset: true,
  plugins: Object.freeze(t),
  fn: (n, r, i) => {
    let {
        floatPrecision: a,
        overrides: o
      } = r,
      s = {};
    if (a != null && (s.floatPrecision = a), o) {
      let n = t.map(({
        name: e
      }) => e);
      for (let t of Object.keys(o)) n.includes(t) || console.warn(`You are trying to configure ${t} which is not part of ${e}.\nTry to put it before or after, for example\n\nplugins: [\n  {\n    name: '${e}',\n  },\n  '${t}'\n]\n`);
    }
    wde(n, i, t, o, s);
  }
});
var s1;
(function (e) {
  e.Root = `root`, e.Text = `text`, e.Directive = `directive`, e.Comment = `comment`, e.Script = `script`, e.Style = `style`, e.Tag = `tag`, e.CDATA = `cdata`, e.Doctype = `doctype`;
})(s1 ||= {});
function Ede(e) {
  return e.type === s1.Tag || e.type === s1.Script || e.type === s1.Style;
}

var Dde = s1.Root;
var Ode = s1.Text;
var kde = s1.Directive;
var Ade = s1.Comment;
var jde = s1.Script;
var Mde = s1.Style;
var Nde = s1.Tag;
var Pde = s1.CDATA;
var Fde = s1.Doctype;
function c1(e) {
  return Ede(e);
}

function Ide(e) {
  return e.type === s1.CDATA;
}

function l1(e) {
  return e.type === s1.Text;
}

function Lde(e) {
  return e.type === s1.Comment;
}

function Rde(e) {
  return e.type === s1.Root;
}

function u1(e) {
  return Object.prototype.hasOwnProperty.call(e, `children`);
}

var zde = /["&'<>$\x80-\uFFFF]/g;
var Bde = new Map([[34, `&quot;`], [38, `&amp;`], [39, `&apos;`], [60, `&lt;`], [62, `&gt;`]]);
var Vde = String.prototype.codePointAt == null ? (e, t) => (e.charCodeAt(t) & 64512) == 55296 ? (e.charCodeAt(t) - 55296) * 1024 + e.charCodeAt(t + 1) - 56320 + 65536 : e.charCodeAt(t) : (e, t) => e.codePointAt(t);
function Hde(e) {
  let t = ``,
    n = 0,
    r;
  for (; (r = zde.exec(e)) !== null;) {
    let i = r.index,
      a = e.charCodeAt(i),
      o = Bde.get(a);
    o === void 0 ? (t += `${e.substring(n, i)}&#x${Vde(e, i).toString(16)};`, n = zde.lastIndex += Number((a & 64512) == 55296)) : (t += e.substring(n, i) + o, n = i + 1);
  }
  return t + e.substr(n);
}

function Ude(e, t) {
  return function (n) {
    let r,
      i = 0,
      a = ``;
    for (; r = e.exec(n);) i !== r.index && (a += n.substring(i, r.index)), a += t.get(r[0].charCodeAt(0)), i = r.index + 1;
    return a + n.substring(i);
  };
}

var Wde = Ude(/["&\u00A0]/g, new Map([[34, `&quot;`], [38, `&amp;`], [160, `&nbsp;`]]));
var Gde = Ude(/[&<>\u00A0]/g, new Map([[38, `&amp;`], [60, `&lt;`], [62, `&gt;`], [160, `&nbsp;`]]));
var Kde = new Map(`altGlyph.altGlyphDef.altGlyphItem.animateColor.animateMotion.animateTransform.clipPath.feBlend.feColorMatrix.feComponentTransfer.feComposite.feConvolveMatrix.feDiffuseLighting.feDisplacementMap.feDistantLight.feDropShadow.feFlood.feFuncA.feFuncB.feFuncG.feFuncR.feGaussianBlur.feImage.feMerge.feMergeNode.feMorphology.feOffset.fePointLight.feSpecularLighting.feSpotLight.feTile.feTurbulence.foreignObject.glyphRef.linearGradient.radialGradient.textPath`.split(`.`).map(e => [e.toLowerCase(), e]));
var qde = new Map(`definitionURL.attributeName.attributeType.baseFrequency.baseProfile.calcMode.clipPathUnits.diffuseConstant.edgeMode.filterUnits.glyphRef.gradientTransform.gradientUnits.kernelMatrix.kernelUnitLength.keyPoints.keySplines.keyTimes.lengthAdjust.limitingConeAngle.markerHeight.markerUnits.markerWidth.maskContentUnits.maskUnits.numOctaves.pathLength.patternContentUnits.patternTransform.patternUnits.pointsAtX.pointsAtY.pointsAtZ.preserveAlpha.preserveAspectRatio.primitiveUnits.refX.refY.repeatCount.repeatDur.requiredExtensions.requiredFeatures.specularConstant.specularExponent.spreadMethod.startOffset.stdDeviation.stitchTiles.surfaceScale.systemLanguage.tableValues.targetX.targetY.textLength.viewBox.viewTarget.xChannelSelector.yChannelSelector.zoomAndPan`.split(`.`).map(e => [e.toLowerCase(), e]));
var Jde = new Set([`style`, `script`, `xmp`, `iframe`, `noembed`, `noframes`, `plaintext`, `noscript`]);
function Yde(e) {
  return e.replace(/"/g, `&quot;`);
}

function Xde(e, t) {
  if (!e) return;
  let n = (t.encodeEntities ?? t.decodeEntities) === false ? Yde : t.xmlMode || t.encodeEntities !== `utf8` ? Hde : Wde;
  return Object.keys(e).map(r => {
    let i = e[r] ?? ``;
    return t.xmlMode === `foreign` && (r = qde.get(r) ?? r), !t.emptyAttrs && !t.xmlMode && i === `` ? r : `${r}="${n(i)}"`;
  }).join(` `);
}

var Zde = new Set([`area`, `base`, `basefont`, `br`, `col`, `command`, `embed`, `frame`, `hr`, `img`, `input`, `isindex`, `keygen`, `link`, `meta`, `param`, `source`, `track`, `wbr`]);
function Qde(e, t = {}) {
  let n = `length` in e ? e : [e],
    r = ``;
  for (let e = 0; e < n.length; e++) r += $de(n[e], t);
  return r;
}

function $de(e, t) {
  switch (e.type) {
    case Dde:
      return Qde(e.children, t);
    case Fde:
    case kde:
      return rfe(e);
    case Ade:
      return ofe(e);
    case Pde:
      return afe(e);
    case jde:
    case Mde:
    case Nde:
      return nfe(e, t);
    case Ode:
      return ife(e, t);
  }
}

var efe = new Set([`mi`, `mo`, `mn`, `ms`, `mtext`, `annotation-xml`, `foreignObject`, `desc`, `title`]);
var tfe = new Set([`svg`, `math`]);
function nfe(e, t) {
  t.xmlMode === `foreign` && (e.name = Kde.get(e.name) ?? e.name, e.parent && efe.has(e.parent.name) && (t = {
    ...t,
    xmlMode: false
  })), !t.xmlMode && tfe.has(e.name) && (t = {
    ...t,
    xmlMode: `foreign`
  });
  let n = `<${e.name}`,
    r = Xde(e.attribs, t);
  return r && (n += ` ${r}`), e.children.length === 0 && (t.xmlMode ? t.selfClosingTags !== false : t.selfClosingTags && Zde.has(e.name)) ? (t.xmlMode || (n += ` `), n += `/>`) : (n += `>`, e.children.length > 0 && (n += Qde(e.children, t)), (t.xmlMode || !Zde.has(e.name)) && (n += `</${e.name}>`)), n;
}

function rfe(e) {
  return `<${e.data}>`;
}

function ife(e, t) {
  let n = e.data || ``;
  return (t.encodeEntities ?? t.decodeEntities) !== false && !(!t.xmlMode && e.parent && Jde.has(e.parent.name)) && (n = t.xmlMode || t.encodeEntities !== `utf8` ? Hde(n) : Gde(n)), n;
}

function afe(e) {
  return `<![CDATA[${e.children[0].data}]]>`;
}

function ofe(e) {
  return `<!--${e.data}-->`;
}

function sfe(e, t) {
  return Qde(e, t);
}

function cfe(e, t) {
  return u1(e) ? e.children.map(e => sfe(e, t)).join(``) : ``;
}

function d1(e) {
  return Array.isArray(e) ? e.map(d1).join(``) : c1(e) ? e.name === `br` ? `
` : d1(e.children) : Ide(e) ? d1(e.children) : l1(e) ? e.data : ``;
}

function f1(e) {
  return Array.isArray(e) ? e.map(f1).join(``) : u1(e) && !Lde(e) ? f1(e.children) : l1(e) ? e.data : ``;
}

function lfe(e) {
  return Array.isArray(e) ? e.map(lfe).join(``) : u1(e) && (e.type === s1.Tag || Ide(e)) ? lfe(e.children) : l1(e) ? e.data : ``;
}

function ufe(e) {
  return u1(e) ? e.children : [];
}

function dfe(e) {
  return e.parent || null;
}

function ffe(e) {
  let t = dfe(e);
  if (t != null) return ufe(t);
  let n = [e],
    {
      prev: r,
      next: i
    } = e;
  for (; r != null;) n.unshift(r), {
    prev: r
  } = r;
  for (; i != null;) n.push(i), {
    next: i
  } = i;
  return n;
}

function pfe(e, t) {
  return e.attribs?.[t];
}

function mfe(e, t) {
  return e.attribs != null && Object.prototype.hasOwnProperty.call(e.attribs, t) && e.attribs[t] != null;
}

function hfe(e) {
  return e.name;
}

function gfe(e) {
  let {
    next: t
  } = e;
  for (; t !== null && !c1(t);) ({
    next: t
  } = t);
  return t;
}

function _fe(e) {
  let {
    prev: t
  } = e;
  for (; t !== null && !c1(t);) ({
    prev: t
  } = t);
  return t;
}

function p1(e) {
  if (e.prev && (e.prev.next = e.next), e.next && (e.next.prev = e.prev), e.parent) {
    let t = e.parent.children,
      n = t.lastIndexOf(e);
    n >= 0 && t.splice(n, 1);
  }
  e.next = null, e.prev = null, e.parent = null;
}

function vfe(e, t) {
  let n = t.prev = e.prev;
  n && (n.next = t);
  let r = t.next = e.next;
  r && (r.prev = t);
  let i = t.parent = e.parent;
  if (i) {
    let n = i.children;
    n[n.lastIndexOf(e)] = t, e.parent = null;
  }
}

function yfe(e, t) {
  if (p1(t), t.next = null, t.parent = e, e.children.push(t) > 1) {
    let n = e.children[e.children.length - 2];
    n.next = t, t.prev = n;
  } else t.prev = null;
}

function bfe(e, t) {
  p1(t);
  let {
      parent: n
    } = e,
    r = e.next;
  if (t.next = r, t.prev = e, e.next = t, t.parent = n, r) {
    if (r.prev = t, n) {
      let e = n.children;
      e.splice(e.lastIndexOf(r), 0, t);
    }
  } else n && n.children.push(t);
}

function xfe(e, t) {
  if (p1(t), t.parent = e, t.prev = null, e.children.unshift(t) !== 1) {
    let n = e.children[1];
    n.prev = t, t.next = n;
  } else t.next = null;
}

function Sfe(e, t) {
  p1(t);
  let {
    parent: n
  } = e;
  if (n) {
    let r = n.children;
    r.splice(r.indexOf(e), 0, t);
  }
  e.prev && (e.prev.next = t), t.parent = n, t.prev = e.prev, t.next = e, e.prev = t;
}

function m1(e, t, n = true, r = 1 / 0) {
  return Cfe(e, Array.isArray(t) ? t : [t], n, r);
}

function Cfe(e, t, n, r) {
  let i = [],
    a = [Array.isArray(t) ? t : [t]],
    o = [0];
  for (;;) {
    if (o[0] >= a[0].length) {
      if (o.length === 1) return i;
      a.shift(), o.shift();
      continue;
    }
    let t = a[0][o[0]++];
    if (e(t) && (i.push(t), --r <= 0)) return i;
    n && u1(t) && t.children.length > 0 && (o.unshift(0), a.unshift(t.children));
  }
}

function wfe(e, t) {
  return t.find(e);
}

function Tfe(e, t, n = true) {
  let r = Array.isArray(t) ? t : [t];
  for (let t = 0; t < r.length; t++) {
    let i = r[t];
    if (c1(i) && e(i)) return i;
    if (n && u1(i) && i.children.length > 0) {
      let t = Tfe(e, i.children, true);
      if (t) return t;
    }
  }
  return null;
}

function Efe(e, t) {
  return (Array.isArray(t) ? t : [t]).some(t => c1(t) && e(t) || u1(t) && Efe(e, t.children));
}

function Dfe(e, t) {
  let n = [],
    r = [Array.isArray(t) ? t : [t]],
    i = [0];
  for (;;) {
    if (i[0] >= r[0].length) {
      if (r.length === 1) return n;
      r.shift(), i.shift();
      continue;
    }
    let t = r[0][i[0]++];
    c1(t) && e(t) && n.push(t), u1(t) && t.children.length > 0 && (i.unshift(0), r.unshift(t.children));
  }
}

var h1 = {
  tag_name(e) {
    return typeof e == `function` ? t => c1(t) && e(t.name) : e === `*` ? c1 : t => c1(t) && t.name === e;
  },
  tag_type(e) {
    return typeof e == `function` ? t => e(t.type) : t => t.type === e;
  },
  tag_contains(e) {
    return typeof e == `function` ? t => l1(t) && e(t.data) : t => l1(t) && t.data === e;
  }
};
function Ofe(e, t) {
  return typeof t == `function` ? n => c1(n) && t(n.attribs[e]) : n => c1(n) && n.attribs[e] === t;
}

function kfe(e, t) {
  return n => e(n) || t(n);
}

function Afe(e) {
  let t = Object.keys(e).map(t => {
    let n = e[t];
    return Object.prototype.hasOwnProperty.call(h1, t) ? h1[t](n) : Ofe(t, n);
  });
  return t.length === 0 ? null : t.reduce(kfe);
}

function jfe(e, t) {
  let n = Afe(e);
  return !n || n(t);
}

function Mfe(e, t, n, r = 1 / 0) {
  let i = Afe(e);
  return i ? m1(i, t, n, r) : [];
}

function Nfe(e, t, n = true) {
  return Array.isArray(t) || (t = [t]), Tfe(Ofe(`id`, e), t, n);
}

function g1(e, t, n = true, r = 1 / 0) {
  return m1(h1.tag_name(e), t, n, r);
}

function Pfe(e, t, n = true, r = 1 / 0) {
  return m1(Ofe(`class`, e), t, n, r);
}

function Ffe(e, t, n = true, r = 1 / 0) {
  return m1(h1.tag_type(e), t, n, r);
}

function Ife(e) {
  let t = e.length;
  for (; --t >= 0;) {
    let n = e[t];
    if (t > 0 && e.lastIndexOf(n, t - 1) >= 0) e.splice(t, 1);else for (let r = n.parent; r; r = r.parent) if (e.includes(r)) {
      e.splice(t, 1);
      break;
    }
  }
  return e;
}

var _1;
(function (e) {
  e[e.DISCONNECTED = 1] = `DISCONNECTED`, e[e.PRECEDING = 2] = `PRECEDING`, e[e.FOLLOWING = 4] = `FOLLOWING`, e[e.CONTAINS = 8] = `CONTAINS`, e[e.CONTAINED_BY = 16] = `CONTAINED_BY`;
})(_1 ||= {});
function Lfe(e, t) {
  let n = [],
    r = [];
  if (e === t) return 0;
  let i = u1(e) ? e : e.parent;
  for (; i;) n.unshift(i), i = i.parent;
  for (i = u1(t) ? t : t.parent; i;) r.unshift(i), i = i.parent;
  let a = Math.min(n.length, r.length),
    o = 0;
  for (; o < a && n[o] === r[o];) o++;
  if (o === 0) return _1.DISCONNECTED;
  let s = n[o - 1],
    c = s.children,
    l = n[o],
    u = r[o];
  return c.indexOf(l) > c.indexOf(u) ? s === t ? _1.FOLLOWING | _1.CONTAINED_BY : _1.FOLLOWING : s === e ? _1.PRECEDING | _1.CONTAINS : _1.PRECEDING;
}

function Rfe(e) {
  return e = e.filter((e, t, n) => !n.includes(e, t + 1)), e.sort((e, t) => {
    let n = Lfe(e, t);
    return n & _1.PRECEDING ? -1 : n & _1.FOLLOWING ? 1 : 0;
  }), e;
}

function zfe(e) {
  let t = v1(Gfe, e);
  return t ? t.name === `feed` ? Bfe(t) : Vfe(t) : null;
}

function Bfe(e) {
  let t = e.children,
    n = {
      type: `atom`,
      items: g1(`entry`, t).map(e => {
        let {
            children: t
          } = e,
          n = {
            media: Wfe(t)
          };
        b1(n, `id`, `id`, t), b1(n, `title`, `title`, t);
        let r = v1(`link`, t)?.attribs.href;
        r && (n.link = r);
        let i = y1(`summary`, t) || y1(`content`, t);
        i && (n.description = i);
        let a = y1(`updated`, t);
        return a && (n.pubDate = new Date(a)), n;
      })
    };
  b1(n, `id`, `id`, t), b1(n, `title`, `title`, t);
  let r = v1(`link`, t)?.attribs.href;
  r && (n.link = r), b1(n, `description`, `subtitle`, t);
  let i = y1(`updated`, t);
  return i && (n.updated = new Date(i)), b1(n, `author`, `email`, t, true), n;
}

function Vfe(e) {
  let t = v1(`channel`, e.children)?.children ?? [],
    n = {
      type: e.name.substr(0, 3),
      id: ``,
      items: g1(`item`, e.children).map(e => {
        let {
            children: t
          } = e,
          n = {
            media: Wfe(t)
          };
        b1(n, `id`, `guid`, t), b1(n, `title`, `title`, t), b1(n, `link`, `link`, t), b1(n, `description`, `description`, t);
        let r = y1(`pubDate`, t) || y1(`dc:date`, t);
        return r && (n.pubDate = new Date(r)), n;
      })
    };
  b1(n, `title`, `title`, t), b1(n, `link`, `link`, t), b1(n, `description`, `description`, t);
  let r = y1(`lastBuildDate`, t);
  return r && (n.updated = new Date(r)), b1(n, `author`, `managingEditor`, t, true), n;
}

var Hfe = [`url`, `type`, `lang`];
var Ufe = [`fileSize`, `bitrate`, `framerate`, `samplingrate`, `channels`, `duration`, `height`, `width`];
function Wfe(e) {
  return g1(`media:content`, e).map(e => {
    let {
        attribs: t
      } = e,
      n = {
        medium: t.medium,
        isDefault: !!t.isDefault
      };
    for (let e of Hfe) t[e] && (n[e] = t[e]);
    for (let e of Ufe) t[e] && (n[e] = parseInt(t[e], 10));
    return t.expression && (n.expression = t.expression), n;
  });
}

function v1(e, t) {
  return g1(e, t, true, 1)[0];
}

function y1(e, t, n = false) {
  return f1(g1(e, t, n, 1)).trim();
}

function b1(e, t, n, r, i = false) {
  let a = y1(n, r, i);
  a && (e[t] = a);
}

function Gfe(e) {
  return e === `rss` || e === `feed` || e === `rdf:RDF`;
}

var Kfe = defineExports({
  DocumentPosition: () => _1,
  append: () => bfe,
  appendChild: () => yfe,
  compareDocumentPosition: () => Lfe,
  existsOne: () => Efe,
  filter: () => m1,
  find: () => Cfe,
  findAll: () => Dfe,
  findOne: () => Tfe,
  findOneChild: () => wfe,
  getAttributeValue: () => pfe,
  getChildren: () => ufe,
  getElementById: () => Nfe,
  getElements: () => Mfe,
  getElementsByClassName: () => Pfe,
  getElementsByTagName: () => g1,
  getElementsByTagType: () => Ffe,
  getFeed: () => zfe,
  getInnerHTML: () => cfe,
  getName: () => hfe,
  getOuterHTML: () => sfe,
  getParent: () => dfe,
  getSiblings: () => ffe,
  getText: () => d1,
  hasAttrib: () => mfe,
  hasChildren: () => u1,
  innerText: () => lfe,
  isCDATA: () => Ide,
  isComment: () => Lde,
  isDocument: () => Rde,
  isTag: () => c1,
  isText: () => l1,
  nextElementSibling: () => gfe,
  prepend: () => Sfe,
  prependChild: () => xfe,
  prevElementSibling: () => _fe,
  removeElement: () => p1,
  removeSubsets: () => Ife,
  replaceElement: () => vfe,
  testElement: () => jfe,
  textContent: () => f1,
  uniqueSort: () => Rfe
});
var qfe = createCommonJS((e, t) => {
  t.exports = {
    trueFunc: function () {
      return true;
    },
    falseFunc: function () {
      return false;
    }
  };
});
var x1;
(function (e) {
  e.Attribute = `attribute`, e.Pseudo = `pseudo`, e.PseudoElement = `pseudo-element`, e.Tag = `tag`, e.Universal = `universal`, e.Adjacent = `adjacent`, e.Child = `child`, e.Descendant = `descendant`, e.Parent = `parent`, e.Sibling = `sibling`, e.ColumnCombinator = `column-combinator`;
})(x1 ||= {});
var S1;
(function (e) {
  e.Any = `any`, e.Element = `element`, e.End = `end`, e.Equals = `equals`, e.Exists = `exists`, e.Hyphen = `hyphen`, e.Not = `not`, e.Start = `start`;
})(S1 ||= {});
var Jfe = /^[^\\#]?(?:\\(?:[\da-f]{1,6}\s?|.)|[\w\-\u00b0-\uFFFF])+/;
var Yfe = /\\([\da-f]{1,6}\s?|(\s)|.)/gi;
var Xfe = new Map([[126, S1.Element], [94, S1.Start], [36, S1.End], [42, S1.Any], [33, S1.Not], [124, S1.Hyphen]]);
var Zfe = new Set([`has`, `not`, `matches`, `is`, `where`, `host`, `host-context`]);
function Qfe(e) {
  switch (e.type) {
    case x1.Adjacent:
    case x1.Child:
    case x1.Descendant:
    case x1.Parent:
    case x1.Sibling:
    case x1.ColumnCombinator:
      return true;
    default:
      return false;
  }
}

var $fe = new Set([`contains`, `icontains`]);
function epe(e, t, n) {
  let r = parseInt(t, 16) - 65536;
  return r !== r || n ? t : r < 0 ? String.fromCharCode(r + 65536) : String.fromCharCode(r >> 10 | 55296, r & 1023 | 56320);
}

function C1(e) {
  return e.replace(Yfe, epe);
}

function tpe(e) {
  return e === 39 || e === 34;
}

function npe(e) {
  return e === 32 || e === 9 || e === 10 || e === 12 || e === 13;
}

function w1(e) {
  let t = [],
    n = rpe(t, `${e}`, 0);
  if (n < e.length) throw Error(`Unmatched selector: ${e.slice(n)}`);
  return t;
}

function rpe(e, t, n) {
  let r = [];
  function i(e) {
    let r = t.slice(n + e).match(Jfe);
    if (!r) throw Error(`Expected name, found ${t.slice(n)}`);
    let [i] = r;
    return n += e + i.length, C1(i);
  }
  function a(e) {
    for (n += e; n < t.length && npe(t.charCodeAt(n));) n++;
  }
  function o() {
    n += 1;
    let e = n,
      r = 1;
    for (; r > 0 && n < t.length; n++) t.charCodeAt(n) === 40 && !s(n) ? r++ : t.charCodeAt(n) === 41 && !s(n) && r--;
    if (r) throw Error(`Parenthesis not matched`);
    return C1(t.slice(e, n - 1));
  }
  function s(e) {
    let n = 0;
    for (; t.charCodeAt(--e) === 92;) n++;
    return (n & 1) == 1;
  }
  function c() {
    if (r.length > 0 && Qfe(r[r.length - 1])) throw Error(`Did not expect successive traversals.`);
  }
  function l(e) {
    r.length > 0 && r[r.length - 1].type === x1.Descendant ? r[r.length - 1].type = e : (c(), r.push({
      type: e
    }));
  }
  function u(e, t) {
    r.push({
      type: x1.Attribute,
      name: e,
      action: t,
      value: i(1),
      namespace: null,
      ignoreCase: `quirks`
    });
  }
  function d() {
    if (r.length && r[r.length - 1].type === x1.Descendant && r.pop(), r.length === 0) throw Error(`Empty sub-selector`);
    e.push(r);
  }
  if (a(0), t.length === n) return n;
  e: for (; n < t.length;) {
    let e = t.charCodeAt(n);
    switch (e) {
      case 32:
      case 9:
      case 10:
      case 12:
      case 13:
        (r.length === 0 || r[0].type !== x1.Descendant) && (c(), r.push({
          type: x1.Descendant
        })), a(1);
        break;
      case 62:
        l(x1.Child), a(1);
        break;
      case 60:
        l(x1.Parent), a(1);
        break;
      case 126:
        l(x1.Sibling), a(1);
        break;
      case 43:
        l(x1.Adjacent), a(1);
        break;
      case 46:
        u(`class`, S1.Element);
        break;
      case 35:
        u(`id`, S1.Equals);
        break;
      case 91:
        {
          a(1);
          let e,
            o = null;
          t.charCodeAt(n) === 124 ? e = i(1) : t.startsWith(`*|`, n) ? (o = `*`, e = i(2)) : (e = i(0), t.charCodeAt(n) === 124 && t.charCodeAt(n + 1) !== 61 && (o = e, e = i(1))), a(0);
          let c = S1.Exists,
            l = Xfe.get(t.charCodeAt(n));
          if (l) {
            if (c = l, t.charCodeAt(n + 1) !== 61) throw Error("Expected `=`");
            a(2);
          } else t.charCodeAt(n) === 61 && (c = S1.Equals, a(1));
          let u = ``,
            d = null;
          if (c !== `exists`) {
            if (tpe(t.charCodeAt(n))) {
              let e = t.charCodeAt(n),
                r = n + 1;
              for (; r < t.length && (t.charCodeAt(r) !== e || s(r));) r += 1;
              if (t.charCodeAt(r) !== e) throw Error(`Attribute value didn't end`);
              u = C1(t.slice(n + 1, r)), n = r + 1;
            } else {
              let e = n;
              for (; n < t.length && (!npe(t.charCodeAt(n)) && t.charCodeAt(n) !== 93 || s(n));) n += 1;
              u = C1(t.slice(e, n));
            }
            a(0);
            let e = t.charCodeAt(n) | 32;
            e === 115 ? (d = false, a(1)) : e === 105 && (d = true, a(1));
          }
          if (t.charCodeAt(n) !== 93) throw Error(`Attribute selector didn't terminate`);
          n += 1;
          let f = {
            type: x1.Attribute,
            name: e,
            action: c,
            value: u,
            namespace: o,
            ignoreCase: d
          };
          r.push(f);
          break;
        }
      case 58:
        {
          if (t.charCodeAt(n + 1) === 58) {
            r.push({
              type: x1.PseudoElement,
              name: i(2).toLowerCase(),
              data: t.charCodeAt(n) === 40 ? o() : null
            });
            continue;
          }
          let e = i(1).toLowerCase(),
            a = null;
          if (t.charCodeAt(n) === 40) {
            if (Zfe.has(e)) {
              if (tpe(t.charCodeAt(n + 1))) throw Error(`Pseudo-selector ${e} cannot be quoted`);
              if (a = [], n = rpe(a, t, n + 1), t.charCodeAt(n) !== 41) throw Error(`Missing closing parenthesis in :${e} (${t})`);
              n += 1;
            } else {
              if (a = o(), $fe.has(e)) {
                let e = a.charCodeAt(0);
                e === a.charCodeAt(a.length - 1) && tpe(e) && (a = a.slice(1, -1));
              }
              a = C1(a);
            }
          }
          r.push({
            type: x1.Pseudo,
            name: e,
            data: a
          });
          break;
        }
      case 44:
        d(), r = [], a(1);
        break;
      default:
        {
          if (t.startsWith(`/*`, n)) {
            let e = t.indexOf(`*/`, n + 2);
            if (e < 0) throw Error(`Comment was not terminated`);
            n = e + 2, r.length === 0 && a(0);
            break;
          }
          let o = null,
            s;
          if (e === 42) n += 1, s = `*`;else if (e === 124) {
            if (s = ``, t.charCodeAt(n + 1) === 124) {
              l(x1.ColumnCombinator), a(2);
              break;
            }
          } else if (Jfe.test(t.slice(n))) s = i(0);else break e;
          t.charCodeAt(n) === 124 && t.charCodeAt(n + 1) !== 124 && (o = s, t.charCodeAt(n + 1) === 42 ? (s = `*`, n += 2) : s = i(1)), r.push(s === `*` ? {
            type: x1.Universal,
            namespace: o
          } : {
            type: x1.Tag,
            name: s,
            namespace: o
          });
        }
    }
  }
  return d(), n;
}

var T1 = toESModule(qfe());
var ipe = new Map([[x1.Universal, 50], [x1.Tag, 30], [x1.Attribute, 1], [x1.Pseudo, 0]]);
function ape(e) {
  return !ipe.has(e.type);
}

var ope = new Map([[S1.Exists, 10], [S1.Equals, 8], [S1.Not, 7], [S1.Start, 6], [S1.End, 6], [S1.Any, 5]]);
function spe(e) {
  let t = e.map(cpe);
  for (let n = 1; n < e.length; n++) {
    let r = t[n];
    if (!(r < 0)) for (let i = n - 1; i >= 0 && r < t[i]; i--) {
      let n = e[i + 1];
      e[i + 1] = e[i], e[i] = n, t[i + 1] = t[i], t[i] = r;
    }
  }
}

function cpe(e) {
  let t = ipe.get(e.type) ?? -1;
  return e.type === x1.Attribute ? (t = ope.get(e.action) ?? 4, e.action === S1.Equals && e.name === `id` && (t = 9), e.ignoreCase && (t >>= 1)) : e.type === x1.Pseudo && (e.data ? e.name === `has` || e.name === `contains` ? t = 0 : Array.isArray(e.data) ? (t = Math.min(...e.data.map(e => Math.min(...e.map(cpe)))), t < 0 && (t = 0)) : t = 2 : t = 3), t;
}

var lpe = /[-[\]{}()*+?.,\\^$|#\s]/g;
function upe(e) {
  return e.replace(lpe, `\\$&`);
}

var dpe = new Set(`accept.accept-charset.align.alink.axis.bgcolor.charset.checked.clear.codetype.color.compact.declare.defer.dir.direction.disabled.enctype.face.frame.hreflang.http-equiv.lang.language.link.media.method.multiple.nohref.noresize.noshade.nowrap.readonly.rel.rev.rules.scope.scrolling.selected.shape.target.text.type.valign.valuetype.vlink`.split(`.`));
function E1(e, t) {
  return typeof e.ignoreCase == `boolean` ? e.ignoreCase : e.ignoreCase === `quirks` ? !!t.quirksMode : !t.xmlMode && dpe.has(e.name);
}

var fpe = {
  equals(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i
      } = t,
      {
        value: a
      } = t;
    return E1(t, n) ? (a = a.toLowerCase(), t => {
      let n = r.getAttributeValue(t, i);
      return n != null && n.length === a.length && n.toLowerCase() === a && e(t);
    }) : t => r.getAttributeValue(t, i) === a && e(t);
  },
  hyphen(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i
      } = t,
      {
        value: a
      } = t,
      o = a.length;
    return E1(t, n) ? (a = a.toLowerCase(), function (t) {
      let n = r.getAttributeValue(t, i);
      return n != null && (n.length === o || n.charAt(o) === `-`) && n.substr(0, o).toLowerCase() === a && e(t);
    }) : function (t) {
      let n = r.getAttributeValue(t, i);
      return n != null && (n.length === o || n.charAt(o) === `-`) && n.substr(0, o) === a && e(t);
    };
  },
  element(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i,
        value: a
      } = t;
    if (/\s/.test(a)) return T1.default.falseFunc;
    let o = RegExp(`(?:^|\\s)${upe(a)}(?:$|\\s)`, E1(t, n) ? `i` : ``);
    return function (t) {
      let n = r.getAttributeValue(t, i);
      return n != null && n.length >= a.length && o.test(n) && e(t);
    };
  },
  exists(e, {
    name: t
  }, {
    adapter: n
  }) {
    return r => n.hasAttrib(r, t) && e(r);
  },
  start(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i
      } = t,
      {
        value: a
      } = t,
      o = a.length;
    return o === 0 ? T1.default.falseFunc : E1(t, n) ? (a = a.toLowerCase(), t => {
      let n = r.getAttributeValue(t, i);
      return n != null && n.length >= o && n.substr(0, o).toLowerCase() === a && e(t);
    }) : t => !!r.getAttributeValue(t, i)?.startsWith(a) && e(t);
  },
  end(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i
      } = t,
      {
        value: a
      } = t,
      o = -a.length;
    return o === 0 ? T1.default.falseFunc : E1(t, n) ? (a = a.toLowerCase(), t => r.getAttributeValue(t, i)?.substr(o).toLowerCase() === a && e(t)) : t => !!r.getAttributeValue(t, i)?.endsWith(a) && e(t);
  },
  any(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i,
        value: a
      } = t;
    if (a === ``) return T1.default.falseFunc;
    if (E1(t, n)) {
      let t = new RegExp(upe(a), `i`);
      return function (n) {
        let o = r.getAttributeValue(n, i);
        return o != null && o.length >= a.length && t.test(o) && e(n);
      };
    }
    return t => !!r.getAttributeValue(t, i)?.includes(a) && e(t);
  },
  not(e, t, n) {
    let {
        adapter: r
      } = n,
      {
        name: i
      } = t,
      {
        value: a
      } = t;
    return a === `` ? t => !!r.getAttributeValue(t, i) && e(t) : E1(t, n) ? (a = a.toLowerCase(), t => {
      let n = r.getAttributeValue(t, i);
      return (n == null || n.length !== a.length || n.toLowerCase() !== a) && e(t);
    }) : t => r.getAttributeValue(t, i) !== a && e(t);
  }
};
var ppe = new Set([9, 10, 12, 13, 32]);
var mpe = 48;
var hpe = 57;
function gpe(e) {
  if (e = e.trim().toLowerCase(), e === `even`) return [2, 0];
  if (e === `odd`) return [2, 1];
  let t = 0,
    n = 0,
    r = a(),
    i = o();
  if (t < e.length && e.charAt(t) === `n` && (t++, n = r * (i ?? 1), s(), t < e.length ? (r = a(), s(), i = o()) : r = i = 0), i === null || t < e.length) throw Error(`n-th rule couldn't be parsed ('${e}')`);
  return [n, r * i];
  function a() {
    return e.charAt(t) === `-` ? (t++, -1) : (e.charAt(t) === `+` && t++, 1);
  }
  function o() {
    let n = t,
      r = 0;
    for (; t < e.length && e.charCodeAt(t) >= mpe && e.charCodeAt(t) <= hpe;) r = r * 10 + (e.charCodeAt(t) - mpe), t++;
    return t === n ? null : r;
  }
  function s() {
    for (; t < e.length && ppe.has(e.charCodeAt(t));) t++;
  }
}

function _pe(e) {
  let t = e[0],
    n = e[1] - 1;
  if (n < 0 && t <= 0) return T1.default.falseFunc;
  if (t === -1) return e => e <= n;
  if (t === 0) return e => e === n;
  if (t === 1) return n < 0 ? T1.default.trueFunc : e => e >= n;
  let r = Math.abs(t),
    i = (n % r + r) % r;
  return t > 1 ? e => e >= n && e % r === i : e => e <= n && e % r === i;
}

function D1(e) {
  return _pe(gpe(e));
}

function O1(e, t) {
  return n => {
    let r = t.getParent(n);
    return r != null && t.isTag(r) && e(n);
  };
}

var vpe = {
  contains(e, t, {
    adapter: n
  }) {
    return function (r) {
      return e(r) && n.getText(r).includes(t);
    };
  },
  icontains(e, t, {
    adapter: n
  }) {
    let r = t.toLowerCase();
    return function (t) {
      return e(t) && n.getText(t).toLowerCase().includes(r);
    };
  },
  "nth-child"(e, t, {
    adapter: n,
    equals: r
  }) {
    let i = D1(t);
    return i === T1.default.falseFunc ? T1.default.falseFunc : i === T1.default.trueFunc ? O1(e, n) : function (t) {
      let a = n.getSiblings(t),
        o = 0;
      for (let e = 0; e < a.length && !r(t, a[e]); e++) n.isTag(a[e]) && o++;
      return i(o) && e(t);
    };
  },
  "nth-last-child"(e, t, {
    adapter: n,
    equals: r
  }) {
    let i = D1(t);
    return i === T1.default.falseFunc ? T1.default.falseFunc : i === T1.default.trueFunc ? O1(e, n) : function (t) {
      let a = n.getSiblings(t),
        o = 0;
      for (let e = a.length - 1; e >= 0 && !r(t, a[e]); e--) n.isTag(a[e]) && o++;
      return i(o) && e(t);
    };
  },
  "nth-of-type"(e, t, {
    adapter: n,
    equals: r
  }) {
    let i = D1(t);
    return i === T1.default.falseFunc ? T1.default.falseFunc : i === T1.default.trueFunc ? O1(e, n) : function (t) {
      let a = n.getSiblings(t),
        o = 0;
      for (let e = 0; e < a.length; e++) {
        let i = a[e];
        if (r(t, i)) break;
        n.isTag(i) && n.getName(i) === n.getName(t) && o++;
      }
      return i(o) && e(t);
    };
  },
  "nth-last-of-type"(e, t, {
    adapter: n,
    equals: r
  }) {
    let i = D1(t);
    return i === T1.default.falseFunc ? T1.default.falseFunc : i === T1.default.trueFunc ? O1(e, n) : function (t) {
      let a = n.getSiblings(t),
        o = 0;
      for (let e = a.length - 1; e >= 0; e--) {
        let i = a[e];
        if (r(t, i)) break;
        n.isTag(i) && n.getName(i) === n.getName(t) && o++;
      }
      return i(o) && e(t);
    };
  },
  root(e, t, {
    adapter: n
  }) {
    return t => {
      let r = n.getParent(t);
      return (r == null || !n.isTag(r)) && e(t);
    };
  },
  scope(e, t, n, r) {
    let {
      equals: i
    } = n;
    return !r || r.length === 0 ? vpe.root(e, t, n) : r.length === 1 ? t => i(r[0], t) && e(t) : t => r.includes(t) && e(t);
  },
  hover: ype(`isHovered`),
  visited: ype(`isVisited`),
  active: ype(`isActive`)
};
function ype(e) {
  return function (t, n, {
    adapter: r
  }) {
    let i = r[e];
    return typeof i == `function` ? function (e) {
      return i(e) && t(e);
    } : T1.default.falseFunc;
  };
}

var bpe = {
  empty(e, {
    adapter: t
  }) {
    return !t.getChildren(e).some(e => t.isTag(e) || t.getText(e) !== ``);
  },
  "first-child"(e, {
    adapter: t,
    equals: n
  }) {
    if (t.prevElementSibling) return t.prevElementSibling(e) == null;
    let r = t.getSiblings(e).find(e => t.isTag(e));
    return r != null && n(e, r);
  },
  "last-child"(e, {
    adapter: t,
    equals: n
  }) {
    let r = t.getSiblings(e);
    for (let i = r.length - 1; i >= 0; i--) {
      if (n(e, r[i])) return true;
      if (t.isTag(r[i])) break;
    }
    return false;
  },
  "first-of-type"(e, {
    adapter: t,
    equals: n
  }) {
    let r = t.getSiblings(e),
      i = t.getName(e);
    for (let a = 0; a < r.length; a++) {
      let o = r[a];
      if (n(e, o)) return true;
      if (t.isTag(o) && t.getName(o) === i) break;
    }
    return false;
  },
  "last-of-type"(e, {
    adapter: t,
    equals: n
  }) {
    let r = t.getSiblings(e),
      i = t.getName(e);
    for (let a = r.length - 1; a >= 0; a--) {
      let o = r[a];
      if (n(e, o)) return true;
      if (t.isTag(o) && t.getName(o) === i) break;
    }
    return false;
  },
  "only-of-type"(e, {
    adapter: t,
    equals: n
  }) {
    let r = t.getName(e);
    return t.getSiblings(e).every(i => n(e, i) || !t.isTag(i) || t.getName(i) !== r);
  },
  "only-child"(e, {
    adapter: t,
    equals: n
  }) {
    return t.getSiblings(e).every(r => n(e, r) || !t.isTag(r));
  }
};
function xpe(e, t, n, r) {
  if (n === null) {
    if (e.length > r) throw Error(`Pseudo-class :${t} requires an argument`);
  } else if (e.length === r) throw Error(`Pseudo-class :${t} doesn't have any arguments`);
}

var Spe = {
  "any-link": `:is(a, area, link)[href]`,
  link: `:any-link:not(:visited)`,
  disabled: `:is(
        :is(button, input, select, textarea, optgroup, option)[disabled],
        optgroup[disabled] > option,
        fieldset[disabled]:not(fieldset[disabled] legend:first-of-type *)
    )`,
  enabled: `:not(:disabled)`,
  checked: `:is(:is(input[type=radio], input[type=checkbox])[checked], option:selected)`,
  required: `:is(input, select, textarea)[required]`,
  optional: `:is(input, select, textarea):not([required])`,
  selected: `option:is([selected], select:not([multiple]):not(:has(> option[selected])) > :first-of-type)`,
  checkbox: `[type=checkbox]`,
  file: `[type=file]`,
  password: `[type=password]`,
  radio: `[type=radio]`,
  reset: `[type=reset]`,
  image: `[type=image]`,
  submit: `[type=submit]`,
  parent: `:not(:empty)`,
  header: `:is(h1, h2, h3, h4, h5, h6)`,
  button: `:is(button, input[type=button])`,
  input: `:is(input, textarea, select, button)`,
  text: `input:is(:not([type!='']), [type=text])`
};
var Cpe = {};
function wpe(e, t) {
  return e === T1.default.falseFunc ? T1.default.falseFunc : n => t.isTag(n) && e(n);
}

function Tpe(e, t) {
  let n = t.getSiblings(e);
  if (n.length <= 1) return [];
  let r = n.indexOf(e);
  return r < 0 || r === n.length - 1 ? [] : n.slice(r + 1).filter(t.isTag);
}

function Epe(e) {
  return {
    xmlMode: !!e.xmlMode,
    lowerCaseAttributeNames: !!e.lowerCaseAttributeNames,
    lowerCaseTags: !!e.lowerCaseTags,
    quirksMode: !!e.quirksMode,
    cacheResults: !!e.cacheResults,
    pseudos: e.pseudos,
    adapter: e.adapter,
    equals: e.equals
  };
}

var Dpe = (e, t, n, r, i) => {
  let a = i(t, Epe(n), r);
  return a === T1.default.trueFunc ? e : a === T1.default.falseFunc ? T1.default.falseFunc : t => a(t) && e(t);
};
var Ope = {
  is: Dpe,
  matches: Dpe,
  where: Dpe,
  not(e, t, n, r, i) {
    let a = i(t, Epe(n), r);
    return a === T1.default.falseFunc ? e : a === T1.default.trueFunc ? T1.default.falseFunc : t => !a(t) && e(t);
  },
  has(e, t, n, r, i) {
    let {
        adapter: a
      } = n,
      o = Epe(n);
    o.relativeSelector = true;
    let s = t.some(e => e.some(ape)) ? [Cpe] : void 0,
      c = i(t, o, s);
    if (c === T1.default.falseFunc) return T1.default.falseFunc;
    let l = wpe(c, a);
    if (s && c !== T1.default.trueFunc) {
      let {
        shouldTestNextSiblings: t = false
      } = c;
      return n => {
        if (!e(n)) return false;
        s[0] = n;
        let r = a.getChildren(n),
          i = t ? [...r, ...Tpe(n, a)] : r;
        return a.existsOne(l, i);
      };
    }
    return t => e(t) && a.existsOne(l, a.getChildren(t));
  }
};
function kpe(e, t, n, r, i) {
  let {
    name: a,
    data: o
  } = t;
  if (Array.isArray(o)) {
    if (!(a in Ope)) throw Error(`Unknown pseudo-class :${a}(${o})`);
    return Ope[a](e, o, n, r, i);
  }
  let s = n.pseudos?.[a],
    c = typeof s == `string` ? s : Spe[a];
  if (typeof c == `string`) {
    if (o != null) throw Error(`Pseudo ${a} doesn't have any arguments`);
    let t = w1(c);
    return Ope.is(e, t, n, r, i);
  }
  if (typeof s == `function`) return xpe(s, a, o, 1), t => s(t, o) && e(t);
  if (a in vpe) return vpe[a](e, o, n, r);
  if (a in bpe) {
    let t = bpe[a];
    return xpe(t, a, o, 2), r => t(r, n, o) && e(r);
  }
  throw Error(`Unknown pseudo-class :${a}`);
}

function Ape(e, t) {
  let n = t.getParent(e);
  return n && t.isTag(n) ? n : null;
}

function jpe(e, t, n, r, i) {
  let {
    adapter: a,
    equals: o
  } = n;
  switch (t.type) {
    case x1.PseudoElement:
      throw Error(`Pseudo-elements are not supported by css-select`);
    case x1.ColumnCombinator:
      throw Error(`Column combinators are not yet supported by css-select`);
    case x1.Attribute:
      if (t.namespace != null) throw Error(`Namespaced attributes are not yet supported by css-select`);
      return (!n.xmlMode || n.lowerCaseAttributeNames) && (t.name = t.name.toLowerCase()), fpe[t.action](e, t, n);
    case x1.Pseudo:
      return kpe(e, t, n, r, i);
    case x1.Tag:
      {
        if (t.namespace != null) throw Error(`Namespaced tag names are not yet supported by css-select`);
        let {
          name: r
        } = t;
        return (!n.xmlMode || n.lowerCaseTags) && (r = r.toLowerCase()), function (t) {
          return a.getName(t) === r && e(t);
        };
      }
    case x1.Descendant:
      {
        if (n.cacheResults === false || typeof WeakSet > `u`) return function (t) {
          let n = t;
          for (; n = Ape(n, a);) if (e(n)) return true;
          return false;
        };
        let t = new WeakSet();
        return function (n) {
          let r = n;
          for (; r = Ape(r, a);) if (!t.has(r)) {
            if (a.isTag(r) && e(r)) return true;
            t.add(r);
          }
          return false;
        };
      }
    case `_flexibleDescendant`:
      return function (t) {
        let n = t;
        do if (e(n)) return true; while (n = Ape(n, a));
        return false;
      };
    case x1.Parent:
      return function (t) {
        return a.getChildren(t).some(t => a.isTag(t) && e(t));
      };
    case x1.Child:
      return function (t) {
        let n = a.getParent(t);
        return n != null && a.isTag(n) && e(n);
      };
    case x1.Sibling:
      return function (t) {
        let n = a.getSiblings(t);
        for (let r = 0; r < n.length; r++) {
          let i = n[r];
          if (o(t, i)) break;
          if (a.isTag(i) && e(i)) return true;
        }
        return false;
      };
    case x1.Adjacent:
      return a.prevElementSibling ? function (t) {
        let n = a.prevElementSibling(t);
        return n != null && e(n);
      } : function (t) {
        let n = a.getSiblings(t),
          r;
        for (let e = 0; e < n.length; e++) {
          let i = n[e];
          if (o(t, i)) break;
          a.isTag(i) && (r = i);
        }
        return !!r && e(r);
      };
    case x1.Universal:
      if (t.namespace != null && t.namespace !== `*`) throw Error(`Namespaced universal selectors are not yet supported by css-select`);
      return e;
  }
}

function Mpe(e, t, n) {
  return wpe(Npe(e, t, n), t.adapter);
}

function Npe(e, t, n) {
  return zpe(typeof e == `string` ? w1(e) : e, t, n);
}

function Ppe(e) {
  return e.type === x1.Pseudo && (e.name === `scope` || Array.isArray(e.data) && e.data.some(e => e.some(Ppe)));
}

var Fpe = {
  type: x1.Descendant
};
var Ipe = {
  type: `_flexibleDescendant`
};
var Lpe = {
  type: x1.Pseudo,
  name: `scope`,
  data: null
};
function Rpe(e, {
  adapter: t
}, n) {
  let r = !!n?.every(e => {
    let n = t.isTag(e) && t.getParent(e);
    return e === Cpe || n && t.isTag(n);
  });
  for (let t of e) {
    if (!(t.length > 0 && ape(t[0]) && t[0].type !== x1.Descendant)) {
      if (r && !t.some(Ppe)) t.unshift(Fpe);else continue;
    }
    t.unshift(Lpe);
  }
}

function zpe(e, t, n) {
  e.forEach(spe), n = t.context ?? n;
  let r = Array.isArray(n),
    i = n && (Array.isArray(n) ? n : [n]);
  if (t.relativeSelector !== false) Rpe(e, t, i);else if (e.some(e => e.length > 0 && ape(e[0]))) throw Error("Relative selectors are not allowed when the `relativeSelector` option is disabled");
  let a = false,
    o = e.map(e => {
      if (e.length >= 2) {
        let [t, n] = e;
        t.type !== x1.Pseudo || t.name !== `scope` || (r && n.type === x1.Descendant ? e[1] = Ipe : (n.type === x1.Adjacent || n.type === x1.Sibling) && (a = true));
      }
      return Bpe(e, t, i);
    }).reduce(Vpe, T1.default.falseFunc);
  return o.shouldTestNextSiblings = a, o;
}

function Bpe(e, t, n) {
  return e.reduce((e, r) => e === T1.default.falseFunc ? T1.default.falseFunc : jpe(e, r, t, n, zpe), t.rootFunc ?? T1.default.trueFunc);
}

function Vpe(e, t) {
  return t === T1.default.falseFunc || e === T1.default.trueFunc ? e : e === T1.default.falseFunc || t === T1.default.trueFunc ? t : function (n) {
    return e(n) || t(n);
  };
}

var Hpe = (e, t) => e === t;
var Upe = {
  adapter: Kfe,
  equals: Hpe
};
function Wpe(e) {
  let t = e ?? Upe;
  return t.adapter ??= Kfe, t.equals ??= t.adapter?.equals ?? Hpe, t;
}

function Gpe(e) {
  return function (t, n, r) {
    let i = Wpe(r);
    typeof t != `function` && (t = Npe(t, i, n));
    let a = Kpe(n, i.adapter, t.shouldTestNextSiblings);
    return e(t, a, i);
  };
}

function Kpe(e, t, n = false) {
  return n && (e = qpe(e, t)), Array.isArray(e) ? t.removeSubsets(e) : t.getChildren(e);
}

function qpe(e, t) {
  let n = Array.isArray(e) ? e.slice(0) : [e],
    r = n.length;
  for (let e = 0; e < r; e++) {
    let r = Tpe(n[e], t);
    n.push(...r);
  }
  return n;
}

var Jpe = Gpe((e, t, n) => e === T1.default.falseFunc || !t || t.length === 0 ? [] : n.adapter.findAll(e, t));
var Ype = Gpe((e, t, n) => e === T1.default.falseFunc || !t || t.length === 0 ? null : n.adapter.findOne(e, t));
function Xpe(e, t, n) {
  let r = Wpe(n);
  return (typeof t == `function` ? t : Mpe(t, r))(e);
}

function Zpe(e) {
  let t = new Map();
  for (let n of e.children) t.set(n, e), o1(n, {
    element: {
      enter: (e, n) => {
        t.set(e, n);
      }
    }
  }, e);
  return t;
}

var k1 = e => e.type === `element`;
var Qpe = (e, t) => t.some(t => k1(t) && (e(t) || Qpe(e, A1(t))));
var $pe = (e, t) => e.attributes[t];
var A1 = e => e.children || [];
var eme = e => e.name;
var tme = e => e.children[0].type === `text` || e.children[0].type === `cdata` ? e.children[0].value : ``;
var nme = (e, t) => e.attributes[t] !== void 0;
var rme = (e, t) => {
  let n = [];
  for (let r of t) k1(r) && (e(r) && n.push(r), n.push(...rme(e, A1(r))));
  return n;
};
var ime = (e, t) => {
  for (let n of t) if (k1(n)) {
    if (e(n)) return n;
    let t = ime(e, A1(n));
    if (t) return t;
  }
  return null;
};
function ame(e, t) {
  let n = n => (t ||= Zpe(e), t.get(n) || null);
  return {
    isTag: k1,
    existsOne: Qpe,
    getAttributeValue: $pe,
    getChildren: A1,
    getName: eme,
    getParent: n,
    getSiblings: e => {
      let t = n(e);
      return t ? A1(t) : [];
    },
    getText: tme,
    hasAttrib: nme,
    removeSubsets: e => {
      let t = e.length,
        r,
        i,
        a;
      for (; --t > -1;) {
        for (r = i = e[t], e[t] = null, a = true; i;) {
          if (e.includes(i)) {
            a = false, e.splice(t, 1);
            break;
          }
          i = n(i);
        }
        a && (e[t] = r);
      }
      return e;
    },
    findAll: rme,
    findOne: ime
  };
}

function ome(e, t) {
  return {
    xmlMode: true,
    adapter: ame(e, t)
  };
}

var j1 = (e, t, n) => Jpe(t, e, ome(e, n));
var sme = (e, t, n) => Ype(t, e, ome(e, n));
var cme = (e, t, n) => Xpe(e, t, ome(e, n));
var M1 = (e, t) => {
  t.children = t.children.filter(t => t !== e);
};
var lme = defineExports({
  description: () => dme,
  fn: () => fme,
  name: () => ume
});
var ume = `removeDoctype`;
var dme = `removes doctype declaration`;
var fme = () => ({
  doctype: {
    enter: (e, t) => {
      M1(e, t);
    }
  }
});
var pme = defineExports({
  description: () => hme,
  fn: () => gme,
  name: () => mme
});
var mme = `removeXMLProcInst`;
var hme = `removes XML processing instructions`;
var gme = () => ({
  instruction: {
    enter: (e, t) => {
      e.name === `xml` && M1(e, t);
    }
  }
});
var _me = defineExports({
  description: () => yme,
  fn: () => xme,
  name: () => vme
});
var vme = `removeComments`;
var yme = `removes comments`;
var bme = [/^!/];
var xme = (e, t) => {
  let {
    preservePatterns: n = bme
  } = t;
  return {
    comment: {
      enter: (e, t) => {
        if (n) {
          if (!Array.isArray(n)) throw Error(`Expected array in removeComments preservePatterns parameter but received ${n}`);
          if (n.some(t => new RegExp(t).test(e.value))) return;
        }
        M1(e, t);
      }
    }
  };
};
var N1 = {
  animation: new Set([`animate`, `animateColor`, `animateMotion`, `animateTransform`, `set`]),
  descriptive: new Set([`desc`, `metadata`, `title`]),
  shape: new Set([`circle`, `ellipse`, `line`, `path`, `polygon`, `polyline`, `rect`]),
  structural: new Set([`defs`, `g`, `svg`, `symbol`, `use`]),
  paintServer: new Set([`hatch`, `linearGradient`, `meshGradient`, `pattern`, `radialGradient`, `solidColor`]),
  nonRendering: new Set([`clipPath`, `filter`, `linearGradient`, `marker`, `mask`, `pattern`, `radialGradient`, `solidColor`, `symbol`]),
  container: new Set([`a`, `defs`, `foreignObject`, `g`, `marker`, `mask`, `missing-glyph`, `pattern`, `svg`, `switch`, `symbol`]),
  textContent: new Set([`a`, `altGlyph`, `altGlyphDef`, `altGlyphItem`, `glyph`, `glyphRef`, `text`, `textPath`, `tref`, `tspan`]),
  textContentChild: new Set([`altGlyph`, `textPath`, `tref`, `tspan`]),
  lightSource: new Set([`feDiffuseLighting`, `feDistantLight`, `fePointLight`, `feSpecularLighting`, `feSpotLight`]),
  filterPrimitive: new Set([`feBlend`, `feColorMatrix`, `feComponentTransfer`, `feComposite`, `feConvolveMatrix`, `feDiffuseLighting`, `feDisplacementMap`, `feDropShadow`, `feFlood`, `feFuncA`, `feFuncB`, `feFuncG`, `feFuncR`, `feGaussianBlur`, `feImage`, `feMerge`, `feMergeNode`, `feMorphology`, `feOffset`, `feSpecularLighting`, `feTile`, `feTurbulence`])
};
var Sme = new Set([...N1.textContent, `pre`, `title`]);
var Cme = new Set([`glyph`, `missing-glyph`, `path`]);
var P1 = {
  animationAddition: new Set([`additive`, `accumulate`]),
  animationAttributeTarget: new Set([`attributeType`, `attributeName`]),
  animationEvent: new Set([`onbegin`, `onend`, `onrepeat`, `onload`]),
  animationTiming: new Set([`begin`, `dur`, `end`, `fill`, `max`, `min`, `repeatCount`, `repeatDur`, `restart`]),
  animationValue: new Set([`by`, `calcMode`, `from`, `keySplines`, `keyTimes`, `to`, `values`]),
  conditionalProcessing: new Set([`requiredExtensions`, `requiredFeatures`, `systemLanguage`]),
  core: new Set([`id`, `tabindex`, `xml:base`, `xml:lang`, `xml:space`]),
  graphicalEvent: new Set([`onactivate`, `onclick`, `onfocusin`, `onfocusout`, `onload`, `onmousedown`, `onmousemove`, `onmouseout`, `onmouseover`, `onmouseup`]),
  presentation: new Set(`alignment-baseline.baseline-shift.clip-path.clip-rule.clip.color-interpolation-filters.color-interpolation.color-profile.color-rendering.color.cursor.direction.display.dominant-baseline.enable-background.fill-opacity.fill-rule.fill.filter.flood-color.flood-opacity.font-family.font-size-adjust.font-size.font-stretch.font-style.font-variant.font-weight.glyph-orientation-horizontal.glyph-orientation-vertical.image-rendering.letter-spacing.lighting-color.marker-end.marker-mid.marker-start.mask.opacity.overflow.paint-order.pointer-events.shape-rendering.stop-color.stop-opacity.stroke-dasharray.stroke-dashoffset.stroke-linecap.stroke-linejoin.stroke-miterlimit.stroke-opacity.stroke-width.stroke.text-anchor.text-decoration.text-overflow.text-rendering.transform-origin.transform.unicode-bidi.vector-effect.visibility.word-spacing.writing-mode`.split(`.`)),
  xlink: new Set([`xlink:actuate`, `xlink:arcrole`, `xlink:href`, `xlink:role`, `xlink:show`, `xlink:title`, `xlink:type`]),
  documentEvent: new Set([`onabort`, `onerror`, `onresize`, `onscroll`, `onunload`, `onzoom`]),
  documentElementEvent: new Set([`oncopy`, `oncut`, `onpaste`]),
  globalEvent: new Set(`oncancel.oncanplay.oncanplaythrough.onchange.onclick.onclose.oncuechange.ondblclick.ondrag.ondragend.ondragenter.ondragleave.ondragover.ondragstart.ondrop.ondurationchange.onemptied.onended.onerror.onfocus.oninput.oninvalid.onkeydown.onkeypress.onkeyup.onload.onloadeddata.onloadedmetadata.onloadstart.onmousedown.onmouseenter.onmouseleave.onmousemove.onmouseout.onmouseover.onmouseup.onmousewheel.onpause.onplay.onplaying.onprogress.onratechange.onreset.onresize.onscroll.onseeked.onseeking.onselect.onshow.onstalled.onsubmit.onsuspend.ontimeupdate.ontoggle.onvolumechange.onwaiting`.split(`.`)),
  filterPrimitive: new Set([`x`, `y`, `width`, `height`, `result`]),
  transferFunction: new Set([`amplitude`, `exponent`, `intercept`, `offset`, `slope`, `tableValues`, `type`])
};
var wme = {
  core: {
    "xml:space": `default`
  },
  presentation: {
    clip: `auto`,
    "clip-path": `none`,
    "clip-rule": `nonzero`,
    mask: `none`,
    opacity: `1`,
    "stop-color": `#000`,
    "stop-opacity": `1`,
    "fill-opacity": `1`,
    "fill-rule": `nonzero`,
    fill: `#000`,
    stroke: `none`,
    "stroke-width": `1`,
    "stroke-linecap": `butt`,
    "stroke-linejoin": `miter`,
    "stroke-miterlimit": `4`,
    "stroke-dasharray": `none`,
    "stroke-dashoffset": `0`,
    "stroke-opacity": `1`,
    "paint-order": `normal`,
    "vector-effect": `none`,
    display: `inline`,
    visibility: `visible`,
    "marker-start": `none`,
    "marker-mid": `none`,
    "marker-end": `none`,
    "color-interpolation": `sRGB`,
    "color-interpolation-filters": `linearRGB`,
    "color-rendering": `auto`,
    "shape-rendering": `auto`,
    "text-rendering": `auto`,
    "image-rendering": `auto`,
    "font-style": `normal`,
    "font-variant": `normal`,
    "font-weight": `normal`,
    "font-stretch": `normal`,
    "font-size": `medium`,
    "font-size-adjust": `none`,
    kerning: `auto`,
    "letter-spacing": `normal`,
    "word-spacing": `normal`,
    "text-decoration": `none`,
    "text-anchor": `start`,
    "text-overflow": `clip`,
    "writing-mode": `lr-tb`,
    "glyph-orientation-vertical": `auto`,
    "glyph-orientation-horizontal": `0deg`,
    direction: `ltr`,
    "unicode-bidi": `normal`,
    "dominant-baseline": `auto`,
    "alignment-baseline": `baseline`,
    "baseline-shift": `baseline`
  },
  transferFunction: {
    slope: `1`,
    intercept: `0`,
    amplitude: `1`,
    exponent: `1`,
    offset: `0`
  }
};
var Tme = {
  animationAttributeTarget: {
    unsafe: new Set([`attributeType`])
  },
  conditionalProcessing: {
    unsafe: new Set([`requiredFeatures`])
  },
  core: {
    unsafe: new Set([`xml:base`, `xml:lang`, `xml:space`])
  },
  presentation: {
    unsafe: new Set([`clip`, `color-profile`, `enable-background`, `glyph-orientation-horizontal`, `glyph-orientation-vertical`, `kerning`])
  }
};
var Eme = {
  a: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `style`, `target`, `transform`]),
    defaults: {
      target: `_self`
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`, `tspan`])
  },
  altGlyph: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `dx`, `dy`, `externalResourcesRequired`, `format`, `glyphRef`, `rotate`, `style`, `x`, `y`])
  },
  altGlyphDef: {
    attrsGroups: new Set([`core`]),
    content: new Set([`glyphRef`])
  },
  altGlyphItem: {
    attrsGroups: new Set([`core`]),
    content: new Set([`glyphRef`, `altGlyphItem`])
  },
  animate: {
    attrsGroups: new Set([`animationAddition`, `animationAttributeTarget`, `animationEvent`, `animationTiming`, `animationValue`, `conditionalProcessing`, `core`, `presentation`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`]),
    contentGroups: new Set([`descriptive`])
  },
  animateColor: {
    attrsGroups: new Set([`animationAddition`, `animationAttributeTarget`, `animationEvent`, `animationTiming`, `animationValue`, `conditionalProcessing`, `core`, `presentation`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`]),
    contentGroups: new Set([`descriptive`])
  },
  animateMotion: {
    attrsGroups: new Set([`animationAddition`, `animationEvent`, `animationTiming`, `animationValue`, `conditionalProcessing`, `core`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`, `keyPoints`, `origin`, `path`, `rotate`]),
    defaults: {
      rotate: `0`
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`mpath`])
  },
  animateTransform: {
    attrsGroups: new Set([`animationAddition`, `animationAttributeTarget`, `animationEvent`, `animationTiming`, `animationValue`, `conditionalProcessing`, `core`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`, `type`]),
    contentGroups: new Set([`descriptive`])
  },
  circle: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `cx`, `cy`, `externalResourcesRequired`, `r`, `style`, `transform`]),
    defaults: {
      cx: `0`,
      cy: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  clipPath: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `presentation`]),
    attrs: new Set([`class`, `clipPathUnits`, `externalResourcesRequired`, `style`, `transform`]),
    defaults: {
      clipPathUnits: `userSpaceOnUse`
    },
    contentGroups: new Set([`animation`, `descriptive`, `shape`]),
    content: new Set([`text`, `use`])
  },
  "color-profile": {
    attrsGroups: new Set([`core`, `xlink`]),
    attrs: new Set([`local`, `name`, `rendering-intent`]),
    defaults: {
      name: `sRGB`,
      "rendering-intent": `auto`
    },
    deprecated: {
      unsafe: new Set([`name`])
    },
    contentGroups: new Set([`descriptive`])
  },
  cursor: {
    attrsGroups: new Set([`core`, `conditionalProcessing`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`, `x`, `y`]),
    defaults: {
      x: `0`,
      y: `0`
    },
    contentGroups: new Set([`descriptive`])
  },
  defs: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `style`, `transform`]),
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  desc: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`class`, `style`])
  },
  ellipse: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `cx`, `cy`, `externalResourcesRequired`, `rx`, `ry`, `style`, `transform`]),
    defaults: {
      cx: `0`,
      cy: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  feBlend: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`, `in2`, `mode`]),
    defaults: {
      mode: `normal`
    },
    content: new Set([`animate`, `set`])
  },
  feColorMatrix: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`, `type`, `values`]),
    defaults: {
      type: `matrix`
    },
    content: new Set([`animate`, `set`])
  },
  feComponentTransfer: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`]),
    content: new Set([`feFuncA`, `feFuncB`, `feFuncG`, `feFuncR`])
  },
  feComposite: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `in`, `in2`, `k1`, `k2`, `k3`, `k4`, `operator`, `style`]),
    defaults: {
      operator: `over`,
      k1: `0`,
      k2: `0`,
      k3: `0`,
      k4: `0`
    },
    content: new Set([`animate`, `set`])
  },
  feConvolveMatrix: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `in`, `kernelMatrix`, `order`, `style`, `bias`, `divisor`, `edgeMode`, `targetX`, `targetY`, `kernelUnitLength`, `preserveAlpha`]),
    defaults: {
      order: `3`,
      bias: `0`,
      edgeMode: `duplicate`,
      preserveAlpha: `false`
    },
    content: new Set([`animate`, `set`])
  },
  feDiffuseLighting: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `diffuseConstant`, `in`, `kernelUnitLength`, `style`, `surfaceScale`]),
    defaults: {
      surfaceScale: `1`,
      diffuseConstant: `1`
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`feDistantLight`, `fePointLight`, `feSpotLight`])
  },
  feDisplacementMap: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `in`, `in2`, `scale`, `style`, `xChannelSelector`, `yChannelSelector`]),
    defaults: {
      scale: `0`,
      xChannelSelector: `A`,
      yChannelSelector: `A`
    },
    content: new Set([`animate`, `set`])
  },
  feDistantLight: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`azimuth`, `elevation`]),
    defaults: {
      azimuth: `0`,
      elevation: `0`
    },
    content: new Set([`animate`, `set`])
  },
  feFlood: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`]),
    content: new Set([`animate`, `animateColor`, `set`])
  },
  feFuncA: {
    attrsGroups: new Set([`core`, `transferFunction`]),
    content: new Set([`set`, `animate`])
  },
  feFuncB: {
    attrsGroups: new Set([`core`, `transferFunction`]),
    content: new Set([`set`, `animate`])
  },
  feFuncG: {
    attrsGroups: new Set([`core`, `transferFunction`]),
    content: new Set([`set`, `animate`])
  },
  feFuncR: {
    attrsGroups: new Set([`core`, `transferFunction`]),
    content: new Set([`set`, `animate`])
  },
  feGaussianBlur: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`, `stdDeviation`]),
    defaults: {
      stdDeviation: `0`
    },
    content: new Set([`set`, `animate`])
  },
  feImage: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `href`, `preserveAspectRatio`, `style`, `xlink:href`]),
    defaults: {
      preserveAspectRatio: `xMidYMid meet`
    },
    content: new Set([`animate`, `animateTransform`, `set`])
  },
  feMerge: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`]),
    content: new Set([`feMergeNode`])
  },
  feMergeNode: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`in`]),
    content: new Set([`animate`, `set`])
  },
  feMorphology: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`, `operator`, `radius`]),
    defaults: {
      operator: `erode`,
      radius: `0`
    },
    content: new Set([`animate`, `set`])
  },
  feOffset: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`, `dx`, `dy`]),
    defaults: {
      dx: `0`,
      dy: `0`
    },
    content: new Set([`animate`, `set`])
  },
  fePointLight: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`x`, `y`, `z`]),
    defaults: {
      x: `0`,
      y: `0`,
      z: `0`
    },
    content: new Set([`animate`, `set`])
  },
  feSpecularLighting: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `in`, `kernelUnitLength`, `specularConstant`, `specularExponent`, `style`, `surfaceScale`]),
    defaults: {
      surfaceScale: `1`,
      specularConstant: `1`,
      specularExponent: `1`
    },
    contentGroups: new Set([`descriptive`, `lightSource`])
  },
  feSpotLight: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`limitingConeAngle`, `pointsAtX`, `pointsAtY`, `pointsAtZ`, `specularExponent`, `x`, `y`, `z`]),
    defaults: {
      x: `0`,
      y: `0`,
      z: `0`,
      pointsAtX: `0`,
      pointsAtY: `0`,
      pointsAtZ: `0`,
      specularExponent: `1`
    },
    content: new Set([`animate`, `set`])
  },
  feTile: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`class`, `style`, `in`]),
    content: new Set([`animate`, `set`])
  },
  feTurbulence: {
    attrsGroups: new Set([`core`, `presentation`, `filterPrimitive`]),
    attrs: new Set([`baseFrequency`, `class`, `numOctaves`, `seed`, `stitchTiles`, `style`, `type`]),
    defaults: {
      baseFrequency: `0`,
      numOctaves: `1`,
      seed: `0`,
      stitchTiles: `noStitch`,
      type: `turbulence`
    },
    content: new Set([`animate`, `set`])
  },
  filter: {
    attrsGroups: new Set([`core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `filterRes`, `filterUnits`, `height`, `href`, `primitiveUnits`, `style`, `width`, `x`, `xlink:href`, `y`]),
    defaults: {
      primitiveUnits: `userSpaceOnUse`,
      x: `-10%`,
      y: `-10%`,
      width: `120%`,
      height: `120%`
    },
    deprecated: {
      unsafe: new Set([`filterRes`])
    },
    contentGroups: new Set([`descriptive`, `filterPrimitive`]),
    content: new Set([`animate`, `set`])
  },
  font: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `horiz-adv-x`, `horiz-origin-x`, `horiz-origin-y`, `style`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`]),
    defaults: {
      "horiz-origin-x": `0`,
      "horiz-origin-y": `0`
    },
    deprecated: {
      unsafe: new Set([`horiz-origin-x`, `horiz-origin-y`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`])
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`font-face`, `glyph`, `hkern`, `missing-glyph`, `vkern`])
  },
  "font-face": {
    attrsGroups: new Set([`core`]),
    attrs: new Set(`font-family.font-style.font-variant.font-weight.font-stretch.font-size.unicode-range.units-per-em.panose-1.stemv.stemh.slope.cap-height.x-height.accent-height.ascent.descent.widths.bbox.ideographic.alphabetic.mathematical.hanging.v-ideographic.v-alphabetic.v-mathematical.v-hanging.underline-position.underline-thickness.strikethrough-position.strikethrough-thickness.overline-position.overline-thickness`.split(`.`)),
    defaults: {
      "font-style": `all`,
      "font-variant": `normal`,
      "font-weight": `all`,
      "font-stretch": `normal`,
      "unicode-range": `U+0-10FFFF`,
      "units-per-em": `1000`,
      "panose-1": `0 0 0 0 0 0 0 0 0 0`,
      slope: `0`
    },
    deprecated: {
      unsafe: new Set([`accent-height`, `alphabetic`, `ascent`, `bbox`, `cap-height`, `descent`, `hanging`, `ideographic`, `mathematical`, `panose-1`, `slope`, `stemh`, `stemv`, `unicode-range`, `units-per-em`, `v-alphabetic`, `v-hanging`, `v-ideographic`, `v-mathematical`, `widths`, `x-height`])
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`font-face-src`])
  },
  "font-face-format": {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`string`]),
    deprecated: {
      unsafe: new Set([`string`])
    }
  },
  "font-face-name": {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`name`]),
    deprecated: {
      unsafe: new Set([`name`])
    }
  },
  "font-face-src": {
    attrsGroups: new Set([`core`]),
    content: new Set([`font-face-name`, `font-face-uri`])
  },
  "font-face-uri": {
    attrsGroups: new Set([`core`, `xlink`]),
    attrs: new Set([`href`, `xlink:href`]),
    content: new Set([`font-face-format`])
  },
  foreignObject: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `height`, `style`, `transform`, `width`, `x`, `y`]),
    defaults: {
      x: `0`,
      y: `0`
    }
  },
  g: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `style`, `transform`]),
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  glyph: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`arabic-form`, `class`, `d`, `glyph-name`, `horiz-adv-x`, `lang`, `orientation`, `style`, `unicode`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`]),
    defaults: {
      "arabic-form": `initial`
    },
    deprecated: {
      unsafe: new Set([`arabic-form`, `glyph-name`, `horiz-adv-x`, `orientation`, `unicode`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`])
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  glyphRef: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `d`, `horiz-adv-x`, `style`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`]),
    deprecated: {
      unsafe: new Set([`horiz-adv-x`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`])
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  hatch: {
    attrsGroups: new Set([`core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `hatchContentUnits`, `hatchUnits`, `pitch`, `rotate`, `style`, `transform`, `x`, `y`]),
    defaults: {
      hatchUnits: `objectBoundingBox`,
      hatchContentUnits: `userSpaceOnUse`,
      x: `0`,
      y: `0`,
      pitch: `0`,
      rotate: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`]),
    content: new Set([`hatchPath`])
  },
  hatchPath: {
    attrsGroups: new Set([`core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `style`, `d`, `offset`]),
    defaults: {
      offset: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  hkern: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`u1`, `g1`, `u2`, `g2`, `k`]),
    deprecated: {
      unsafe: new Set([`g1`, `g2`, `k`, `u1`, `u2`])
    }
  },
  image: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `height`, `href`, `preserveAspectRatio`, `style`, `transform`, `width`, `x`, `xlink:href`, `y`]),
    defaults: {
      x: `0`,
      y: `0`,
      preserveAspectRatio: `xMidYMid meet`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  line: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `style`, `transform`, `x1`, `x2`, `y1`, `y2`]),
    defaults: {
      x1: `0`,
      y1: `0`,
      x2: `0`,
      y2: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  linearGradient: {
    attrsGroups: new Set([`core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `gradientTransform`, `gradientUnits`, `href`, `spreadMethod`, `style`, `x1`, `x2`, `xlink:href`, `y1`, `y2`]),
    defaults: {
      x1: `0`,
      y1: `0`,
      x2: `100%`,
      y2: `0`,
      spreadMethod: `pad`
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`animate`, `animateTransform`, `set`, `stop`])
  },
  marker: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `markerHeight`, `markerUnits`, `markerWidth`, `orient`, `preserveAspectRatio`, `refX`, `refY`, `style`, `viewBox`]),
    defaults: {
      markerUnits: `strokeWidth`,
      refX: `0`,
      refY: `0`,
      markerWidth: `3`,
      markerHeight: `3`
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  mask: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `height`, `mask-type`, `maskContentUnits`, `maskUnits`, `style`, `width`, `x`, `y`]),
    defaults: {
      maskUnits: `objectBoundingBox`,
      maskContentUnits: `userSpaceOnUse`,
      x: `-10%`,
      y: `-10%`,
      width: `120%`,
      height: `120%`
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  metadata: {
    attrsGroups: new Set([`core`])
  },
  "missing-glyph": {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `d`, `horiz-adv-x`, `style`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`]),
    deprecated: {
      unsafe: new Set([`horiz-adv-x`, `vert-adv-y`, `vert-origin-x`, `vert-origin-y`])
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  mpath: {
    attrsGroups: new Set([`core`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`, `href`, `xlink:href`]),
    contentGroups: new Set([`descriptive`])
  },
  path: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `d`, `externalResourcesRequired`, `pathLength`, `style`, `transform`]),
    contentGroups: new Set([`animation`, `descriptive`])
  },
  pattern: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `height`, `href`, `patternContentUnits`, `patternTransform`, `patternUnits`, `preserveAspectRatio`, `style`, `viewBox`, `width`, `x`, `xlink:href`, `y`]),
    defaults: {
      patternUnits: `objectBoundingBox`,
      patternContentUnits: `userSpaceOnUse`,
      x: `0`,
      y: `0`,
      width: `0`,
      height: `0`,
      preserveAspectRatio: `xMidYMid meet`
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  polygon: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `points`, `style`, `transform`]),
    contentGroups: new Set([`animation`, `descriptive`])
  },
  polyline: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `points`, `style`, `transform`]),
    contentGroups: new Set([`animation`, `descriptive`])
  },
  radialGradient: {
    attrsGroups: new Set([`core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `cx`, `cy`, `externalResourcesRequired`, `fr`, `fx`, `fy`, `gradientTransform`, `gradientUnits`, `href`, `r`, `spreadMethod`, `style`, `xlink:href`]),
    defaults: {
      gradientUnits: `objectBoundingBox`,
      cx: `50%`,
      cy: `50%`,
      r: `50%`
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`animate`, `animateTransform`, `set`, `stop`])
  },
  meshGradient: {
    attrsGroups: new Set([`core`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `style`, `x`, `y`, `gradientUnits`, `transform`]),
    contentGroups: new Set([`descriptive`, `paintServer`, `animation`]),
    content: new Set([`meshRow`])
  },
  meshRow: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `style`]),
    contentGroups: new Set([`descriptive`]),
    content: new Set([`meshPatch`])
  },
  meshPatch: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `style`]),
    contentGroups: new Set([`descriptive`]),
    content: new Set([`stop`])
  },
  rect: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `height`, `rx`, `ry`, `style`, `transform`, `width`, `x`, `y`]),
    defaults: {
      x: `0`,
      y: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  script: {
    attrsGroups: new Set([`core`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`, `type`, `href`, `xlink:href`])
  },
  set: {
    attrsGroups: new Set([`animation`, `animationAttributeTarget`, `animationTiming`, `conditionalProcessing`, `core`, `xlink`]),
    attrs: new Set([`externalResourcesRequired`, `to`]),
    contentGroups: new Set([`descriptive`])
  },
  solidColor: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `style`]),
    contentGroups: new Set([`paintServer`])
  },
  stop: {
    attrsGroups: new Set([`core`, `presentation`]),
    attrs: new Set([`class`, `style`, `offset`, `path`]),
    content: new Set([`animate`, `animateColor`, `set`])
  },
  style: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`type`, `media`, `title`]),
    defaults: {
      type: `text/css`
    }
  },
  svg: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `documentEvent`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`baseProfile`, `class`, `contentScriptType`, `contentStyleType`, `height`, `preserveAspectRatio`, `style`, `version`, `viewBox`, `width`, `x`, `y`, `zoomAndPan`]),
    defaults: {
      x: `0`,
      y: `0`,
      width: `100%`,
      height: `100%`,
      preserveAspectRatio: `xMidYMid meet`,
      zoomAndPan: `magnify`,
      version: `1.1`,
      baseProfile: `none`,
      contentScriptType: `application/ecmascript`,
      contentStyleType: `text/css`
    },
    deprecated: {
      safe: new Set([`version`]),
      unsafe: new Set([`baseProfile`, `contentScriptType`, `contentStyleType`, `zoomAndPan`])
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  switch: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `style`, `transform`]),
    contentGroups: new Set([`animation`, `descriptive`, `shape`]),
    content: new Set([`a`, `foreignObject`, `g`, `image`, `svg`, `switch`, `text`, `use`])
  },
  symbol: {
    attrsGroups: new Set([`core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `preserveAspectRatio`, `refX`, `refY`, `style`, `viewBox`]),
    defaults: {
      refX: `0`,
      refY: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`, `paintServer`, `shape`, `structural`]),
    content: new Set([`a`, `altGlyphDef`, `clipPath`, `color-profile`, `cursor`, `filter`, `font-face`, `font`, `foreignObject`, `image`, `marker`, `mask`, `pattern`, `script`, `style`, `switch`, `text`, `view`])
  },
  text: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `dx`, `dy`, `externalResourcesRequired`, `lengthAdjust`, `rotate`, `style`, `textLength`, `transform`, `x`, `y`]),
    defaults: {
      x: `0`,
      y: `0`,
      lengthAdjust: `spacing`
    },
    contentGroups: new Set([`animation`, `descriptive`, `textContentChild`]),
    content: new Set([`a`])
  },
  textPath: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `d`, `externalResourcesRequired`, `href`, `method`, `spacing`, `startOffset`, `style`, `xlink:href`]),
    defaults: {
      startOffset: `0`,
      method: `align`,
      spacing: `exact`
    },
    contentGroups: new Set([`descriptive`]),
    content: new Set([`a`, `altGlyph`, `animate`, `animateColor`, `set`, `tref`, `tspan`])
  },
  title: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`class`, `style`])
  },
  tref: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `href`, `style`, `xlink:href`]),
    contentGroups: new Set([`descriptive`]),
    content: new Set([`animate`, `animateColor`, `set`])
  },
  tspan: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`]),
    attrs: new Set([`class`, `dx`, `dy`, `externalResourcesRequired`, `lengthAdjust`, `rotate`, `style`, `textLength`, `x`, `y`]),
    contentGroups: new Set([`descriptive`]),
    content: new Set([`a`, `altGlyph`, `animate`, `animateColor`, `set`, `tref`, `tspan`])
  },
  use: {
    attrsGroups: new Set([`conditionalProcessing`, `core`, `graphicalEvent`, `presentation`, `xlink`]),
    attrs: new Set([`class`, `externalResourcesRequired`, `height`, `href`, `style`, `transform`, `width`, `x`, `xlink:href`, `y`]),
    defaults: {
      x: `0`,
      y: `0`
    },
    contentGroups: new Set([`animation`, `descriptive`])
  },
  view: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`externalResourcesRequired`, `preserveAspectRatio`, `viewBox`, `viewTarget`, `zoomAndPan`]),
    deprecated: {
      unsafe: new Set([`viewTarget`, `zoomAndPan`])
    },
    contentGroups: new Set([`descriptive`])
  },
  vkern: {
    attrsGroups: new Set([`core`]),
    attrs: new Set([`u1`, `g1`, `u2`, `g2`, `k`]),
    deprecated: {
      unsafe: new Set([`g1`, `g2`, `k`, `u1`, `u2`])
    }
  }
};
var Dme = new Set([`http://creativecommons.org/ns#`, `http://inkscape.sourceforge.net/DTD/sodipodi-0.dtd`, `http://krita.org/namespaces/svg/krita`, `http://ns.adobe.com/AdobeIllustrator/10.0/`, `http://ns.adobe.com/AdobeSVGViewerExtensions/3.0/`, `http://ns.adobe.com/Extensibility/1.0/`, `http://ns.adobe.com/Flows/1.0/`, `http://ns.adobe.com/GenericCustomNamespace/1.0/`, `http://ns.adobe.com/Graphs/1.0/`, `http://ns.adobe.com/ImageReplacement/1.0/`, `http://ns.adobe.com/SaveForWeb/1.0/`, `http://ns.adobe.com/Variables/1.0/`, `http://ns.adobe.com/XPath/1.0/`, `http://purl.org/dc/elements/1.1/`, `http://schemas.microsoft.com/visio/2003/SVGExtensions/`, `http://sodipodi.sourceforge.net/DTD/sodipodi-0.dtd`, `http://taptrix.com/vectorillustrator/svg_extensions`, `http://www.bohemiancoding.com/sketch/ns`, `http://www.figma.com/figma/ns`, `http://www.inkscape.org/namespaces/inkscape`, `http://www.serif.com/`, `http://www.vector.evaxdesign.sk`, `http://www.w3.org/1999/02/22-rdf-syntax-ns#`, `https://boxy-svg.com`]);
var F1 = new Set([`clip-path`, `color-profile`, `fill`, `filter`, `marker-end`, `marker-mid`, `marker-start`, `mask`, `stroke`, `style`]);
var I1 = new Set(`clip-rule.color-interpolation-filters.color-interpolation.color-profile.color-rendering.color.cursor.direction.dominant-baseline.fill-opacity.fill-rule.fill.font-family.font-size-adjust.font-size.font-stretch.font-style.font-variant.font-weight.font.glyph-orientation-horizontal.glyph-orientation-vertical.image-rendering.letter-spacing.marker-end.marker-mid.marker-start.marker.paint-order.pointer-events.shape-rendering.stroke-dasharray.stroke-dashoffset.stroke-linecap.stroke-linejoin.stroke-miterlimit.stroke-opacity.stroke-width.stroke.text-anchor.text-rendering.transform.visibility.word-spacing.writing-mode`.split(`.`));
var Ome = new Set([`clip-path`, `display`, `filter`, `mask`, `opacity`, `text-decoration`, `transform`, `unicode-bidi`]);
var kme = {
  aliceblue: `#f0f8ff`,
  antiquewhite: `#faebd7`,
  aqua: `#0ff`,
  aquamarine: `#7fffd4`,
  azure: `#f0ffff`,
  beige: `#f5f5dc`,
  bisque: `#ffe4c4`,
  black: `#000`,
  blanchedalmond: `#ffebcd`,
  blue: `#00f`,
  blueviolet: `#8a2be2`,
  brown: `#a52a2a`,
  burlywood: `#deb887`,
  cadetblue: `#5f9ea0`,
  chartreuse: `#7fff00`,
  chocolate: `#d2691e`,
  coral: `#ff7f50`,
  cornflowerblue: `#6495ed`,
  cornsilk: `#fff8dc`,
  crimson: `#dc143c`,
  cyan: `#0ff`,
  darkblue: `#00008b`,
  darkcyan: `#008b8b`,
  darkgoldenrod: `#b8860b`,
  darkgray: `#a9a9a9`,
  darkgreen: `#006400`,
  darkgrey: `#a9a9a9`,
  darkkhaki: `#bdb76b`,
  darkmagenta: `#8b008b`,
  darkolivegreen: `#556b2f`,
  darkorange: `#ff8c00`,
  darkorchid: `#9932cc`,
  darkred: `#8b0000`,
  darksalmon: `#e9967a`,
  darkseagreen: `#8fbc8f`,
  darkslateblue: `#483d8b`,
  darkslategray: `#2f4f4f`,
  darkslategrey: `#2f4f4f`,
  darkturquoise: `#00ced1`,
  darkviolet: `#9400d3`,
  deeppink: `#ff1493`,
  deepskyblue: `#00bfff`,
  dimgray: `#696969`,
  dimgrey: `#696969`,
  dodgerblue: `#1e90ff`,
  firebrick: `#b22222`,
  floralwhite: `#fffaf0`,
  forestgreen: `#228b22`,
  fuchsia: `#f0f`,
  gainsboro: `#dcdcdc`,
  ghostwhite: `#f8f8ff`,
  gold: `#ffd700`,
  goldenrod: `#daa520`,
  gray: `#808080`,
  green: `#008000`,
  greenyellow: `#adff2f`,
  grey: `#808080`,
  honeydew: `#f0fff0`,
  hotpink: `#ff69b4`,
  indianred: `#cd5c5c`,
  indigo: `#4b0082`,
  ivory: `#fffff0`,
  khaki: `#f0e68c`,
  lavender: `#e6e6fa`,
  lavenderblush: `#fff0f5`,
  lawngreen: `#7cfc00`,
  lemonchiffon: `#fffacd`,
  lightblue: `#add8e6`,
  lightcoral: `#f08080`,
  lightcyan: `#e0ffff`,
  lightgoldenrodyellow: `#fafad2`,
  lightgray: `#d3d3d3`,
  lightgreen: `#90ee90`,
  lightgrey: `#d3d3d3`,
  lightpink: `#ffb6c1`,
  lightsalmon: `#ffa07a`,
  lightseagreen: `#20b2aa`,
  lightskyblue: `#87cefa`,
  lightslategray: `#789`,
  lightslategrey: `#789`,
  lightsteelblue: `#b0c4de`,
  lightyellow: `#ffffe0`,
  lime: `#0f0`,
  limegreen: `#32cd32`,
  linen: `#faf0e6`,
  magenta: `#f0f`,
  maroon: `#800000`,
  mediumaquamarine: `#66cdaa`,
  mediumblue: `#0000cd`,
  mediumorchid: `#ba55d3`,
  mediumpurple: `#9370db`,
  mediumseagreen: `#3cb371`,
  mediumslateblue: `#7b68ee`,
  mediumspringgreen: `#00fa9a`,
  mediumturquoise: `#48d1cc`,
  mediumvioletred: `#c71585`,
  midnightblue: `#191970`,
  mintcream: `#f5fffa`,
  mistyrose: `#ffe4e1`,
  moccasin: `#ffe4b5`,
  navajowhite: `#ffdead`,
  navy: `#000080`,
  oldlace: `#fdf5e6`,
  olive: `#808000`,
  olivedrab: `#6b8e23`,
  orange: `#ffa500`,
  orangered: `#ff4500`,
  orchid: `#da70d6`,
  palegoldenrod: `#eee8aa`,
  palegreen: `#98fb98`,
  paleturquoise: `#afeeee`,
  palevioletred: `#db7093`,
  papayawhip: `#ffefd5`,
  peachpuff: `#ffdab9`,
  peru: `#cd853f`,
  pink: `#ffc0cb`,
  plum: `#dda0dd`,
  powderblue: `#b0e0e6`,
  purple: `#800080`,
  rebeccapurple: `#639`,
  red: `#f00`,
  rosybrown: `#bc8f8f`,
  royalblue: `#4169e1`,
  saddlebrown: `#8b4513`,
  salmon: `#fa8072`,
  sandybrown: `#f4a460`,
  seagreen: `#2e8b57`,
  seashell: `#fff5ee`,
  sienna: `#a0522d`,
  silver: `#c0c0c0`,
  skyblue: `#87ceeb`,
  slateblue: `#6a5acd`,
  slategray: `#708090`,
  slategrey: `#708090`,
  snow: `#fffafa`,
  springgreen: `#00ff7f`,
  steelblue: `#4682b4`,
  tan: `#d2b48c`,
  teal: `#008080`,
  thistle: `#d8bfd8`,
  tomato: `#ff6347`,
  turquoise: `#40e0d0`,
  violet: `#ee82ee`,
  wheat: `#f5deb3`,
  white: `#fff`,
  whitesmoke: `#f5f5f5`,
  yellow: `#ff0`,
  yellowgreen: `#9acd32`
};
var Ame = {
  "#f0ffff": `azure`,
  "#f5f5dc": `beige`,
  "#ffe4c4": `bisque`,
  "#a52a2a": `brown`,
  "#ff7f50": `coral`,
  "#ffd700": `gold`,
  "#808080": `gray`,
  "#008000": `green`,
  "#4b0082": `indigo`,
  "#fffff0": `ivory`,
  "#f0e68c": `khaki`,
  "#faf0e6": `linen`,
  "#800000": `maroon`,
  "#000080": `navy`,
  "#808000": `olive`,
  "#ffa500": `orange`,
  "#da70d6": `orchid`,
  "#cd853f": `peru`,
  "#ffc0cb": `pink`,
  "#dda0dd": `plum`,
  "#800080": `purple`,
  "#f00": `red`,
  "#ff0000": `red`,
  "#fa8072": `salmon`,
  "#a0522d": `sienna`,
  "#c0c0c0": `silver`,
  "#fffafa": `snow`,
  "#d2b48c": `tan`,
  "#008080": `teal`,
  "#ff6347": `tomato`,
  "#ee82ee": `violet`,
  "#f5deb3": `wheat`
};
var jme = new Set([`color`, `fill`, `flood-color`, `lighting-color`, `stop-color`, `stroke`]);
var Mme = {
  displayState: new Set([`fullscreen`, `modal`, `picture-in-picture`]),
  input: new Set([`autofill`, `blank`, `checked`, `default`, `disabled`, `enabled`, `in-range`, `indeterminate`, `invalid`, `optional`, `out-of-range`, `placeholder-shown`, `read-only`, `read-write`, `required`, `user-invalid`, `valid`]),
  linguistic: new Set([`dir`, `lang`]),
  location: new Set([`any-link`, `link`, `local-link`, `scope`, `target-within`, `target`, `visited`]),
  resourceState: new Set([`playing`, `paused`]),
  timeDimensional: new Set([`current`, `past`, `future`]),
  treeStructural: new Set([`empty`, `first-child`, `first-of-type`, `last-child`, `last-of-type`, `nth-child`, `nth-last-child`, `nth-last-of-type`, `nth-of-type`, `only-child`, `only-of-type`, `root`]),
  userAction: new Set([`active`, `focus-visible`, `focus-within`, `focus`, `hover`]),
  functional: new Set([`is`, `not`, `where`, `has`])
};
var Nme = 0;
function L1(e) {
  return e >= 48 && e <= 57;
}

function R1(e) {
  return L1(e) || e >= 65 && e <= 70 || e >= 97 && e <= 102;
}

function Pme(e) {
  return e >= 65 && e <= 90;
}

function Fme(e) {
  return e >= 97 && e <= 122;
}

function Ime(e) {
  return Pme(e) || Fme(e);
}

function Lme(e) {
  return e >= 128;
}

function z1(e) {
  return Ime(e) || Lme(e) || e === 95;
}

function Rme(e) {
  return z1(e) || L1(e) || e === 45;
}

function zme(e) {
  return e >= 0 && e <= 8 || e === 11 || e >= 14 && e <= 31 || e === 127;
}

function B1(e) {
  return e === 10 || e === 13 || e === 12;
}

function V1(e) {
  return B1(e) || e === 32 || e === 9;
}

function H1(e, t) {
  return !(e !== 92 || B1(t) || t === Nme);
}

function U1(e, t, n) {
  return e === 45 ? z1(t) || t === 45 || H1(t, n) : z1(e) ? true : e === 92 && H1(e, t);
}

function Bme(e, t, n) {
  return e === 43 || e === 45 ? L1(t) ? 2 : t === 46 && L1(n) ? 3 : 0 : e === 46 ? L1(t) ? 2 : 0 : +!!L1(e);
}

function Vme(e) {
  return +(e === 65279 || e === 65534);
}

var Hme = Array(128);
for (let e = 0; e < Hme.length; e++) Hme[e] = V1(e) && 130 || L1(e) && 131 || z1(e) && 132 || zme(e) && 133 || e || 128;
function Ume(e) {
  return e < 128 ? Hme[e] : 132;
}

function W1(e, t) {
  return t < e.length ? e.charCodeAt(t) : 0;
}

function Wme(e, t, n) {
  return n === 13 && W1(e, t + 1) === 10 ? 2 : 1;
}

function G1(e, t, n) {
  let r = e.charCodeAt(t);
  return Pme(r) && (r |= 32), r === n;
}

function K1(e, t, n, r) {
  if (n - t !== r.length || t < 0 || n > e.length) return false;
  for (let i = t; i < n; i++) {
    let n = r.charCodeAt(i - t),
      a = e.charCodeAt(i);
    if (Pme(a) && (a |= 32), a !== n) return false;
  }
  return true;
}

function Gme(e, t) {
  for (; t >= 0 && V1(e.charCodeAt(t)); t--);
  return t + 1;
}

function q1(e, t) {
  for (; t < e.length && V1(e.charCodeAt(t)); t++);
  return t;
}

function Kme(e, t) {
  for (; t < e.length && L1(e.charCodeAt(t)); t++);
  return t;
}

function J1(e, t) {
  if (t += 2, R1(W1(e, t - 1))) {
    for (let n = Math.min(e.length, t + 5); t < n && R1(W1(e, t)); t++);
    let n = W1(e, t);
    V1(n) && (t += Wme(e, t, n));
  }
  return t;
}

function Y1(e, t) {
  for (; t < e.length; t++) {
    let n = e.charCodeAt(t);
    if (!Rme(n)) {
      if (H1(n, W1(e, t + 1))) t = J1(e, t) - 1;else break;
    }
  }
  return t;
}

function X1(e, t) {
  let n = e.charCodeAt(t);
  if ((n === 43 || n === 45) && (n = e.charCodeAt(t += 1)), L1(n) && (t = Kme(e, t + 1), n = e.charCodeAt(t)), n === 46 && L1(e.charCodeAt(t + 1)) && (t += 2, t = Kme(e, t)), G1(e, t, 101)) {
    let r = 0;
    n = e.charCodeAt(t + 1), (n === 45 || n === 43) && (r = 1, n = e.charCodeAt(t + 2)), L1(n) && (t = Kme(e, t + 1 + r + 1));
  }
  return t;
}

function qme(e, t) {
  for (; t < e.length; t++) {
    let n = e.charCodeAt(t);
    if (n === 41) {
      t++;
      break;
    }
    H1(n, W1(e, t + 1)) && (t = J1(e, t));
  }
  return t;
}

function Jme(e) {
  if (e.length === 1 && !R1(e.charCodeAt(0))) return e[0];
  let t = parseInt(e, 16);
  return (t === 0 || t >= 55296 && t <= 57343 || t > 1114111) && (t = 65533), String.fromCodePoint(t);
}

var Yme = `EOF-token.ident-token.function-token.at-keyword-token.hash-token.string-token.bad-string-token.url-token.bad-url-token.delim-token.number-token.percentage-token.dimension-token.whitespace-token.CDO-token.CDC-token.colon-token.semicolon-token.comma-token.[-token.]-token.(-token.)-token.{-token.}-token.comment-token`.split(`.`);
var Xme = 16384;
function Z1(e = null, t) {
  return e === null || e.length < t ? new Uint32Array(Math.max(t + 1024, Xme)) : e;
}

var Zme = 10;
var Qme = 12;
var $me = 13;
function ehe(e) {
  let t = e.source,
    n = t.length,
    r = t.length > 0 ? Vme(t.charCodeAt(0)) : 0,
    i = Z1(e.lines, n),
    a = Z1(e.columns, n),
    o = e.startLine,
    s = e.startColumn;
  for (let e = r; e < n; e++) {
    let r = t.charCodeAt(e);
    i[e] = o, a[e] = s++, (r === Zme || r === $me || r === Qme) && (r === $me && e + 1 < n && t.charCodeAt(e + 1) === Zme && (e++, i[e] = o, a[e] = s), o++, s = 1);
  }
  i[n] = o, a[n] = s, e.lines = i, e.columns = a, e.computed = true;
}

var the = class {
  constructor(e, t, n, r) {
    this.setSource(e, t, n, r), this.lines = null, this.columns = null;
  }
  setSource(e = ``, t = 0, n = 1, r = 1) {
    this.source = e, this.startOffset = t, this.startLine = n, this.startColumn = r, this.computed = false;
  }
  getLocation(e, t) {
    return this.computed || ehe(this), {
      source: t,
      offset: this.startOffset + e,
      line: this.lines[e],
      column: this.columns[e]
    };
  }
  getLocationRange(e, t, n) {
    return this.computed || ehe(this), {
      source: n,
      start: {
        offset: this.startOffset + e,
        line: this.lines[e],
        column: this.columns[e]
      },
      end: {
        offset: this.startOffset + t,
        line: this.lines[t],
        column: this.columns[t]
      }
    };
  }
};
var Q1 = 0xffffff;
var $1 = 24;
var e0 = 1;
var t0 = 2;
var n0 = new Uint8Array(32);
n0[2] = 22, n0[21] = 22, n0[19] = 20, n0[23] = 24;
var r0 = new Uint8Array(32);
r0[2] = e0, r0[21] = e0, r0[19] = e0, r0[23] = e0, r0[22] = t0, r0[20] = t0, r0[24] = t0;
function nhe(e, t, n) {
  return e < t ? t : e > n ? n : e;
}

var rhe = class {
  constructor(e, t) {
    this.setSource(e, t);
  }
  reset() {
    this.eof = false, this.tokenIndex = -1, this.tokenType = 0, this.tokenStart = this.firstCharOffset, this.tokenEnd = this.firstCharOffset;
  }
  setSource(e = ``, t = () => {}) {
    e = String(e || ``);
    let n = e.length,
      r = Z1(this.offsetAndType, e.length + 1),
      i = Z1(this.balance, e.length + 1),
      a = 0,
      o = -1,
      s = 0,
      c = e.length;
    this.offsetAndType = null, this.balance = null, i.fill(0), t(e, (e, t, n) => {
      let l = a++;
      if (r[l] = e << $1 | n, o === -1 && (o = t), i[l] = c, e === s) {
        let e = i[c];
        i[c] = l, c = e, s = n0[r[e] >> $1];
      } else this.isBlockOpenerTokenType(e) && (c = l, s = n0[e]);
    }), r[a] = 0 << $1 | n, i[a] = a;
    for (let e = 0; e < a; e++) {
      let t = i[e];
      if (t <= e) {
        let n = i[t];
        n !== e && (i[e] = n);
      } else t > a && (i[e] = a);
    }
    this.source = e, this.firstCharOffset = o === -1 ? 0 : o, this.tokenCount = a, this.offsetAndType = r, this.balance = i, this.reset(), this.next();
  }
  lookupType(e) {
    return e += this.tokenIndex, e < this.tokenCount ? this.offsetAndType[e] >> $1 : 0;
  }
  lookupTypeNonSC(e) {
    for (let t = this.tokenIndex; t < this.tokenCount; t++) {
      let n = this.offsetAndType[t] >> $1;
      if (n !== 13 && n !== 25 && e-- === 0) return n;
    }
    return 0;
  }
  lookupOffset(e) {
    return e += this.tokenIndex, e < this.tokenCount ? this.offsetAndType[e - 1] & Q1 : this.source.length;
  }
  lookupOffsetNonSC(e) {
    for (let t = this.tokenIndex; t < this.tokenCount; t++) {
      let n = this.offsetAndType[t] >> $1;
      if (n !== 13 && n !== 25 && e-- === 0) return t - this.tokenIndex;
    }
    return 0;
  }
  lookupValue(e, t) {
    return e += this.tokenIndex, e < this.tokenCount && K1(this.source, this.offsetAndType[e - 1] & Q1, this.offsetAndType[e] & Q1, t);
  }
  getTokenStart(e) {
    return e === this.tokenIndex ? this.tokenStart : e > 0 ? e < this.tokenCount ? this.offsetAndType[e - 1] & Q1 : this.offsetAndType[this.tokenCount] & Q1 : this.firstCharOffset;
  }
  getTokenEnd(e) {
    return e === this.tokenIndex ? this.tokenEnd : this.offsetAndType[nhe(e, 0, this.tokenCount)] & Q1;
  }
  getTokenType(e) {
    return e === this.tokenIndex ? this.tokenType : this.offsetAndType[nhe(e, 0, this.tokenCount)] >> $1;
  }
  substrToCursor(e) {
    return this.source.substring(e, this.tokenStart);
  }
  isBlockOpenerTokenType(e) {
    return r0[e] === e0;
  }
  isBlockCloserTokenType(e) {
    return r0[e] === t0;
  }
  getBlockTokenPairIndex(e) {
    let t = this.getTokenType(e);
    if (r0[t] === 1) {
      let n = this.balance[e],
        r = this.getTokenType(n);
      return n0[t] === r ? n : -1;
    }
    if (r0[t] === 2) {
      let n = this.balance[e];
      return n0[this.getTokenType(n)] === t ? n : -1;
    }
    return -1;
  }
  isBalanceEdge(e) {
    return this.balance[this.tokenIndex] < e;
  }
  isDelim(e, t) {
    return t ? this.lookupType(t) === 9 && this.source.charCodeAt(this.lookupOffset(t)) === e : this.tokenType === 9 && this.source.charCodeAt(this.tokenStart) === e;
  }
  skip(e) {
    let t = this.tokenIndex + e;
    t < this.tokenCount ? (this.tokenIndex = t, this.tokenStart = this.offsetAndType[t - 1] & Q1, t = this.offsetAndType[t], this.tokenType = t >> $1, this.tokenEnd = t & Q1) : (this.tokenIndex = this.tokenCount, this.next());
  }
  next() {
    let e = this.tokenIndex + 1;
    e < this.tokenCount ? (this.tokenIndex = e, this.tokenStart = this.tokenEnd, e = this.offsetAndType[e], this.tokenType = e >> $1, this.tokenEnd = e & Q1) : (this.eof = true, this.tokenIndex = this.tokenCount, this.tokenType = 0, this.tokenStart = this.tokenEnd = this.source.length);
  }
  skipSC() {
    for (; this.tokenType === 13 || this.tokenType === 25;) this.next();
  }
  skipUntilBalanced(e, t) {
    let n = e,
      r = 0,
      i = 0;
    e: for (; n < this.tokenCount && (r = this.balance[n], !(r < e)); n++) switch (i = n > 0 ? this.offsetAndType[n - 1] & Q1 : this.firstCharOffset, t(this.source.charCodeAt(i))) {
      case 1:
        break e;
      case 2:
        n++;
        break e;
      default:
        this.isBlockOpenerTokenType(this.offsetAndType[n] >> $1) && (n = r);
    }
    this.skip(n - this.tokenIndex);
  }
  forEachToken(e) {
    for (let t = 0, n = this.firstCharOffset; t < this.tokenCount; t++) {
      let r = n,
        i = this.offsetAndType[t],
        a = i & Q1,
        o = i >> $1;
      n = a, e(o, r, a, t);
    }
  }
  dump() {
    let e = Array(this.tokenCount);
    return this.forEachToken((t, n, r, i) => {
      e[i] = {
        idx: i,
        type: Yme[t],
        chunk: this.source.substring(n, r),
        balance: this.balance[i]
      };
    }), e;
  }
};
function i0(e, t) {
  function n(t) {
    return t < s ? e.charCodeAt(t) : 0;
  }
  function r() {
    l = X1(e, l), U1(n(l), n(l + 1), n(l + 2)) ? (u = 12, l = Y1(e, l)) : n(l) === 37 ? (u = 11, l++) : u = 10;
  }
  function i() {
    let t = l;
    if (l = Y1(e, l), K1(e, t, l, `url`) && n(l) === 40) {
      if (l = q1(e, l + 1), n(l) === 34 || n(l) === 39) {
        u = 2, l = t + 4;
        return;
      }
      o();
    } else n(l) === 40 ? (u = 2, l++) : u = 1;
  }
  function a(t) {
    for (t ||= n(l++), u = 5; l < e.length; l++) {
      let r = e.charCodeAt(l);
      switch (Ume(r)) {
        case t:
          l++;
          return;
        case 130:
          if (B1(r)) {
            l += Wme(e, l, r), u = 6;
            return;
          }
          break;
        case 92:
          if (l === e.length - 1) break;
          let i = n(l + 1);
          B1(i) ? l += Wme(e, l + 1, i) : H1(r, i) && (l = J1(e, l) - 1);
      }
    }
  }
  function o() {
    for (u = 7, l = q1(e, l); l < e.length; l++) {
      let t = e.charCodeAt(l);
      switch (Ume(t)) {
        case 41:
          l++;
          return;
        case 130:
          if (l = q1(e, l), n(l) === 41 || l >= e.length) {
            l < e.length && l++;
            return;
          }
          l = qme(e, l), u = 8;
          return;
        case 34:
        case 39:
        case 40:
        case 133:
          l = qme(e, l), u = 8;
          return;
        case 92:
          if (H1(t, n(l + 1))) {
            l = J1(e, l) - 1;
            break;
          }
          l = qme(e, l), u = 8;
          return;
      }
    }
  }
  e = String(e || ``);
  let s = e.length,
    c = Vme(n(0)),
    l = c,
    u;
  for (; l < s;) {
    let o = e.charCodeAt(l);
    switch (Ume(o)) {
      case 130:
        u = 13, l = q1(e, l + 1);
        break;
      case 34:
        a();
        break;
      case 35:
        Rme(n(l + 1)) || H1(n(l + 1), n(l + 2)) ? (u = 4, l = Y1(e, l + 1)) : (u = 9, l++);
        break;
      case 39:
        a();
        break;
      case 40:
        u = 21, l++;
        break;
      case 41:
        u = 22, l++;
        break;
      case 43:
        Bme(o, n(l + 1), n(l + 2)) ? r() : (u = 9, l++);
        break;
      case 44:
        u = 18, l++;
        break;
      case 45:
        Bme(o, n(l + 1), n(l + 2)) ? r() : n(l + 1) === 45 && n(l + 2) === 62 ? (u = 15, l += 3) : U1(o, n(l + 1), n(l + 2)) ? i() : (u = 9, l++);
        break;
      case 46:
        Bme(o, n(l + 1), n(l + 2)) ? r() : (u = 9, l++);
        break;
      case 47:
        n(l + 1) === 42 ? (u = 25, l = e.indexOf(`*/`, l + 2), l = l === -1 ? e.length : l + 2) : (u = 9, l++);
        break;
      case 58:
        u = 16, l++;
        break;
      case 59:
        u = 17, l++;
        break;
      case 60:
        n(l + 1) === 33 && n(l + 2) === 45 && n(l + 3) === 45 ? (u = 14, l += 4) : (u = 9, l++);
        break;
      case 64:
        U1(n(l + 1), n(l + 2), n(l + 3)) ? (u = 3, l = Y1(e, l + 1)) : (u = 9, l++);
        break;
      case 91:
        u = 19, l++;
        break;
      case 92:
        H1(o, n(l + 1)) ? i() : (u = 9, l++);
        break;
      case 93:
        u = 20, l++;
        break;
      case 123:
        u = 23, l++;
        break;
      case 125:
        u = 24, l++;
        break;
      case 131:
        r();
        break;
      case 132:
        i();
        break;
      default:
        u = 9, l++;
    }
    t(u, c, c = l);
  }
}

var a0 = null;
var o0 = class e {
  static createItem(e) {
    return {
      prev: null,
      next: null,
      data: e
    };
  }
  constructor() {
    this.head = null, this.tail = null, this.cursor = null;
  }
  createItem(t) {
    return e.createItem(t);
  }
  allocateCursor(e, t) {
    let n;
    return a0 === null ? n = {
      prev: e,
      next: t,
      cursor: this.cursor
    } : (n = a0, a0 = a0.cursor, n.prev = e, n.next = t, n.cursor = this.cursor), this.cursor = n, n;
  }
  releaseCursor() {
    let {
      cursor: e
    } = this;
    this.cursor = e.cursor, e.prev = null, e.next = null, e.cursor = a0, a0 = e;
  }
  updateCursors(e, t, n, r) {
    let {
      cursor: i
    } = this;
    for (; i !== null;) i.prev === e && (i.prev = t), i.next === n && (i.next = r), i = i.cursor;
  }
  *[Symbol.iterator]() {
    for (let e = this.head; e !== null; e = e.next) yield e.data;
  }
  get size() {
    let e = 0;
    for (let t = this.head; t !== null; t = t.next) e++;
    return e;
  }
  get isEmpty() {
    return this.head === null;
  }
  get first() {
    return this.head && this.head.data;
  }
  get last() {
    return this.tail && this.tail.data;
  }
  fromArray(t) {
    let n = null;
    this.head = null;
    for (let r of t) {
      let t = e.createItem(r);
      n === null ? this.head = t : n.next = t, t.prev = n, n = t;
    }
    return this.tail = n, this;
  }
  toArray() {
    return [...this];
  }
  toJSON() {
    return [...this];
  }
  forEach(e, t = this) {
    let n = this.allocateCursor(null, this.head);
    for (; n.next !== null;) {
      let r = n.next;
      n.next = r.next, e.call(t, r.data, r, this);
    }
    this.releaseCursor();
  }
  forEachRight(e, t = this) {
    let n = this.allocateCursor(this.tail, null);
    for (; n.prev !== null;) {
      let r = n.prev;
      n.prev = r.prev, e.call(t, r.data, r, this);
    }
    this.releaseCursor();
  }
  reduce(e, t, n = this) {
    let r = this.allocateCursor(null, this.head),
      i = t,
      a;
    for (; r.next !== null;) a = r.next, r.next = a.next, i = e.call(n, i, a.data, a, this);
    return this.releaseCursor(), i;
  }
  reduceRight(e, t, n = this) {
    let r = this.allocateCursor(this.tail, null),
      i = t,
      a;
    for (; r.prev !== null;) a = r.prev, r.prev = a.prev, i = e.call(n, i, a.data, a, this);
    return this.releaseCursor(), i;
  }
  some(e, t = this) {
    for (let n = this.head; n !== null; n = n.next) if (e.call(t, n.data, n, this)) return true;
    return false;
  }
  map(t, n = this) {
    let r = new e();
    for (let e = this.head; e !== null; e = e.next) r.appendData(t.call(n, e.data, e, this));
    return r;
  }
  filter(t, n = this) {
    let r = new e();
    for (let e = this.head; e !== null; e = e.next) t.call(n, e.data, e, this) && r.appendData(e.data);
    return r;
  }
  nextUntil(e, t, n = this) {
    if (e === null) return;
    let r = this.allocateCursor(null, e);
    for (; r.next !== null;) {
      let e = r.next;
      if (r.next = e.next, t.call(n, e.data, e, this)) break;
    }
    this.releaseCursor();
  }
  prevUntil(e, t, n = this) {
    if (e === null) return;
    let r = this.allocateCursor(e, null);
    for (; r.prev !== null;) {
      let e = r.prev;
      if (r.prev = e.prev, t.call(n, e.data, e, this)) break;
    }
    this.releaseCursor();
  }
  clear() {
    this.head = null, this.tail = null;
  }
  copy() {
    let t = new e();
    for (let e of this) t.appendData(e);
    return t;
  }
  prepend(e) {
    return this.updateCursors(null, e, this.head, e), this.head === null ? this.tail = e : (this.head.prev = e, e.next = this.head), this.head = e, this;
  }
  prependData(t) {
    return this.prepend(e.createItem(t));
  }
  append(e) {
    return this.insert(e);
  }
  appendData(t) {
    return this.insert(e.createItem(t));
  }
  insert(e, t = null) {
    if (t !== null) {
      if (this.updateCursors(t.prev, e, t, e), t.prev === null) {
        if (this.head !== t) throw Error(`before doesn't belong to list`);
        this.head = e, t.prev = e, e.next = t, this.updateCursors(null, e);
      } else t.prev.next = e, e.prev = t.prev, t.prev = e, e.next = t;
    } else this.updateCursors(this.tail, e, null, e), this.tail === null ? this.head = e : (this.tail.next = e, e.prev = this.tail), this.tail = e;
    return this;
  }
  insertData(t, n) {
    return this.insert(e.createItem(t), n);
  }
  remove(e) {
    if (this.updateCursors(e, e.prev, e, e.next), e.prev !== null) e.prev.next = e.next;else {
      if (this.head !== e) throw Error(`item doesn't belong to list`);
      this.head = e.next;
    }
    if (e.next !== null) e.next.prev = e.prev;else {
      if (this.tail !== e) throw Error(`item doesn't belong to list`);
      this.tail = e.prev;
    }
    return e.prev = null, e.next = null, e;
  }
  push(t) {
    this.insert(e.createItem(t));
  }
  pop() {
    return this.tail === null ? null : this.remove(this.tail);
  }
  unshift(t) {
    this.prepend(e.createItem(t));
  }
  shift() {
    return this.head === null ? null : this.remove(this.head);
  }
  prependList(e) {
    return this.insertList(e, this.head);
  }
  appendList(e) {
    return this.insertList(e);
  }
  insertList(e, t) {
    return e.head === null || (t == null ? (this.updateCursors(this.tail, e.tail, null, e.head), this.tail === null ? this.head = e.head : (this.tail.next = e.head, e.head.prev = this.tail), this.tail = e.tail) : (this.updateCursors(t.prev, e.tail, t, e.head), t.prev === null ? this.head = e.head : (t.prev.next = e.head, e.head.prev = t.prev), t.prev = e.tail, e.tail.next = t), e.head = null, e.tail = null), this;
  }
  replace(e, t) {
    `head` in t ? this.insertList(t, e) : this.insert(t, e), this.remove(e);
  }
};
function s0(e, t) {
  let n = Object.create(SyntaxError.prototype),
    r = Error();
  return Object.assign(n, {
    name: e,
    message: t,
    get stack() {
      return (r.stack || ``).replace(/^(.+\n){1,3}/, `${e}: ${t}\n`);
    }
  });
}

var ihe = 100;
var ahe = 60;
var ohe = `    `;
function she({
  source: e,
  line: t,
  column: n,
  baseLine: r,
  baseColumn: i
}, a) {
  function o(e, t) {
    return s.slice(e, t).map((t, n) => String(e + n + 1).padStart(u) + ` |` + t).join(`
`);
  }
  let s = (`
`.repeat(Math.max(r - 1, 0)) + ` `.repeat(Math.max(i - 1, 0)) + e).split(/\r\n?|\n|\f/),
    c = Math.max(1, t - a) - 1,
    l = Math.min(t + a, s.length + 1),
    u = Math.max(4, String(l).length) + 1,
    d = 0;
  n += 3 * (s[t - 1].substr(0, n - 1).match(/\t/g) || []).length, n > ihe && (d = n - ahe + 3, n = 58);
  for (let e = c; e <= l; e++) e >= 0 && e < s.length && (s[e] = s[e].replace(/\t/g, ohe), s[e] = (d > 0 && s[e].length > d ? `…` : ``) + s[e].substr(d, 98) + (s[e].length > d + ihe - 1 ? `…` : ``));
  return [o(c, t), Array(n + u + 2).join(`-`) + `^`, o(t, l)].filter(Boolean).join(`
`).replace(/^(\s+\d+\s+\|\n)+/, ``).replace(/\n(\s+\d+\s+\|)+$/, ``);
}

function che(e, t, n, r, i, a = 1, o = 1) {
  return Object.assign(s0(`SyntaxError`, e), {
    source: t,
    offset: n,
    line: r,
    column: i,
    sourceFragment(e) {
      return she({
        source: t,
        line: r,
        column: i,
        baseLine: a,
        baseColumn: o
      }, isNaN(e) ? 0 : e);
    },
    get formattedMessage() {
      return `Parse error: ${e}\n` + she({
        source: t,
        line: r,
        column: i,
        baseLine: a,
        baseColumn: o
      }, 2);
    }
  });
}

function lhe(e) {
  let t = this.createList(),
    n = false,
    r = {
      recognizer: e
    };
  for (; !this.eof;) {
    switch (this.tokenType) {
      case 25:
        this.next();
        continue;
      case 13:
        n = true, this.next();
        continue;
    }
    let i = e.getNode.call(this, r);
    if (i === void 0) break;
    n &&= (e.onWhiteSpace && e.onWhiteSpace.call(this, i, t, r), false), t.push(i);
  }
  return n && e.onWhiteSpace && e.onWhiteSpace.call(this, null, t, r), t;
}

var c0 = () => {};
var uhe = 33;
var dhe = 35;
var fhe = 59;
var phe = 123;
var mhe = 0;
var hhe = {
  createList() {
    return [];
  },
  createSingleNodeList(e) {
    return [e];
  },
  getFirstListNode(e) {
    return e && e[0] || null;
  },
  getLastListNode(e) {
    return e && e.length > 0 ? e[e.length - 1] : null;
  }
};
var ghe = {
  createList() {
    return new o0();
  },
  createSingleNodeList(e) {
    return new o0().appendData(e);
  },
  getFirstListNode(e) {
    return e && e.first;
  },
  getLastListNode(e) {
    return e && e.last;
  }
};
function _he(e) {
  return function () {
    return this[e]();
  };
}

function vhe(e) {
  let t = Object.create(null);
  for (let n of Object.keys(e)) {
    let r = e[n],
      i = r.parse || r;
    i && (t[n] = i);
  }
  return t;
}

function yhe(e) {
  let t = {
    context: Object.create(null),
    features: Object.assign(Object.create(null), e.features),
    scope: Object.assign(Object.create(null), e.scope),
    atrule: vhe(e.atrule),
    pseudo: vhe(e.pseudo),
    node: vhe(e.node)
  };
  for (let [n, r] of Object.entries(e.parseContext)) switch (typeof r) {
    case `function`:
      t.context[n] = r;
      break;
    case `string`:
      t.context[n] = _he(r);
  }
  return {
    config: t,
    ...t,
    ...t.node
  };
}

function bhe(e) {
  let t = ``,
    n = `<unknown>`,
    r = false,
    i = c0,
    a = false,
    o = new the(),
    s = Object.assign(new rhe(), yhe(e || {}), {
      parseAtrulePrelude: true,
      parseRulePrelude: true,
      parseValue: true,
      parseCustomProperty: false,
      readSequence: lhe,
      consumeUntilBalanceEnd: () => 0,
      consumeUntilLeftCurlyBracket(e) {
        return +(e === phe);
      },
      consumeUntilLeftCurlyBracketOrSemicolon(e) {
        return +(e === phe || e === fhe);
      },
      consumeUntilExclamationMarkOrSemicolon(e) {
        return +(e === uhe || e === fhe);
      },
      consumeUntilSemicolonIncluded(e) {
        return e === fhe ? 2 : 0;
      },
      createList: c0,
      createSingleNodeList: c0,
      getFirstListNode: c0,
      getLastListNode: c0,
      parseWithFallback(e, t) {
        let n = this.tokenIndex;
        try {
          return e.call(this);
        } catch (e) {
          if (a) throw e;
          this.skip(n - this.tokenIndex);
          let r = t.call(this);
          return a = true, i(e, r), a = false, r;
        }
      },
      lookupNonWSType(e) {
        let t;
        do if (t = this.lookupType(e++), t !== 13 && t !== 25) return t; while (t !== mhe);
        return mhe;
      },
      charCodeAt(e) {
        return e >= 0 && e < t.length ? t.charCodeAt(e) : 0;
      },
      substring(e, n) {
        return t.substring(e, n);
      },
      substrToCursor(e) {
        return this.source.substring(e, this.tokenStart);
      },
      cmpChar(e, n) {
        return G1(t, e, n);
      },
      cmpStr(e, n, r) {
        return K1(t, e, n, r);
      },
      consume(e) {
        let t = this.tokenStart;
        return this.eat(e), this.substrToCursor(t);
      },
      consumeFunctionName() {
        let e = t.substring(this.tokenStart, this.tokenEnd - 1);
        return this.eat(2), e;
      },
      consumeNumber(e) {
        let n = t.substring(this.tokenStart, X1(t, this.tokenStart));
        return this.eat(e), n;
      },
      eat(e) {
        if (this.tokenType !== e) {
          let t = Yme[e].slice(0, -6).replace(/-/g, ` `).replace(/^./, e => e.toUpperCase()),
            n = `${/[[\](){}]/.test(t) ? `"${t}"` : t} is expected`,
            r = this.tokenStart;
          switch (e) {
            case 1:
              this.tokenType === 2 || this.tokenType === 7 ? (r = this.tokenEnd - 1, n = `Identifier is expected but function found`) : n = `Identifier is expected`;
              break;
            case 4:
              this.isDelim(dhe) && (this.next(), r++, n = `Name is expected`);
              break;
            case 11:
              this.tokenType === 10 && (r = this.tokenEnd, n = `Percent sign is expected`);
          }
          this.error(n, r);
        }
        this.next();
      },
      eatIdent(e) {
        (this.tokenType !== 1 || this.lookupValue(0, e) === false) && this.error(`Identifier "${e}" is expected`), this.next();
      },
      eatDelim(e) {
        this.isDelim(e) || this.error(`Delim "${String.fromCharCode(e)}" is expected`), this.next();
      },
      getLocation(e, t) {
        return r ? o.getLocationRange(e, t, n) : null;
      },
      getLocationFromList(e) {
        if (r) {
          let t = this.getFirstListNode(e),
            r = this.getLastListNode(e);
          return o.getLocationRange(t === null ? this.tokenStart : t.loc.start.offset - o.startOffset, r === null ? this.tokenStart : r.loc.end.offset - o.startOffset, n);
        }
        return null;
      },
      error(e, n) {
        let r = n !== void 0 && n < t.length ? o.getLocation(n) : this.eof ? o.getLocation(Gme(t, t.length - 1)) : o.getLocation(this.tokenStart);
        throw new che(e || `Unexpected input`, t, r.offset, r.line, r.column, o.startLine, o.startColumn);
      }
    }),
    c = () => ({
      filename: n,
      source: t,
      tokenCount: s.tokenCount,
      getTokenType: e => s.getTokenType(e),
      getTokenTypeName: e => Yme[s.getTokenType(e)],
      getTokenStart: e => s.getTokenStart(e),
      getTokenEnd: e => s.getTokenEnd(e),
      getTokenValue: e => s.source.substring(s.getTokenStart(e), s.getTokenEnd(e)),
      substring: (e, t) => s.source.substring(e, t),
      balance: s.balance.subarray(0, s.tokenCount + 1),
      isBlockOpenerTokenType: s.isBlockOpenerTokenType,
      isBlockCloserTokenType: s.isBlockCloserTokenType,
      getBlockTokenPairIndex: e => s.getBlockTokenPairIndex(e),
      getLocation: e => o.getLocation(e, n),
      getRangeLocation: (e, t) => o.getLocationRange(e, t, n)
    });
  return Object.assign(function (e, l) {
    t = e, l ||= {}, s.setSource(t, i0), o.setSource(t, l.offset, l.line, l.column), n = l.filename || `<unknown>`, r = !!l.positions, i = typeof l.onParseError == `function` ? l.onParseError : c0, a = false, s.parseAtrulePrelude = `parseAtrulePrelude` in l ? !!l.parseAtrulePrelude : true, s.parseRulePrelude = `parseRulePrelude` in l ? !!l.parseRulePrelude : true, s.parseValue = `parseValue` in l ? !!l.parseValue : true, s.parseCustomProperty = `parseCustomProperty` in l && !!l.parseCustomProperty;
    let {
      context: u = `default`,
      list: d = true,
      onComment: f,
      onToken: p
    } = l;
    if (!(u in s.context)) throw Error("Unknown context `" + u + "`");
    Object.assign(s, d ? ghe : hhe), Array.isArray(p) ? s.forEachToken((e, t, n) => {
      p.push({
        type: e,
        start: t,
        end: n
      });
    }) : typeof p == `function` && s.forEachToken(p.bind(c())), typeof f == `function` && s.forEachToken((e, n, r) => {
      if (e === 25) {
        let e = s.getLocation(n, r),
          i = K1(t, r - 2, r, `*/`) ? t.slice(n + 2, r - 2) : t.slice(n + 2, r);
        f(i, e);
      }
    });
    let m = s.context[u].call(s, l);
    return s.eof || s.error(), m;
  }, {
    SyntaxError: che,
    config: s.config
  });
}

var xhe = createCommonJS(e => {
  var t = `ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/`.split(``);
  e.encode = function (e) {
    if (0 <= e && e < t.length) return t[e];
    throw TypeError(`Must be between 0 and 63: ` + e);
  }, e.decode = function (e) {
    var t = 65,
      n = 90,
      r = 97,
      i = 122,
      a = 48;
    return t <= e && e <= n ? e - t : r <= e && e <= i ? e - r + 26 : a <= e && e <= 57 ? e - a + 52 : e == 43 ? 62 : e == 47 ? 63 : -1;
  };
});
var She = createCommonJS(e => {
  var t = xhe(),
    n = 5,
    r = 1 << n,
    i = r - 1,
    a = r;
  function o(e) {
    return e < 0 ? (-e << 1) + 1 : e << 1;
  }
  function s(e) {
    var t = (e & 1) == 1,
      n = e >>> 1;
    return t ? -n : n;
  }
  e.encode = function (e) {
    var r = ``,
      s,
      c = o(e);
    do s = c & i, c >>>= n, c > 0 && (s |= a), r += t.encode(s); while (c > 0);
    return r;
  }, e.decode = function (e, r, o) {
    var c = e.length,
      l = 0,
      u = 0,
      d,
      f;
    do {
      if (r >= c) throw Error(`Expected more digits in base 64 VLQ value.`);
      if (f = t.decode(e.charCodeAt(r++)), f === -1) throw Error(`Invalid base64 digit: ` + e.charAt(r - 1));
      d = !!(f & a), f &= i, l += f << u, u += n;
    } while (d);
    o.value = s(l), o.rest = r;
  };
});
var Che = createCommonJS(e => {
  e.getArg = function (e, t, n) {
    if (t in e) return e[t];
    if (arguments.length === 3) return n;
    throw Error(`"` + t + `" is a required argument.`);
  };
  var t = /^(?:([\w+\-.]+):)?\/\/(?:(\w+:\w+)@)?([\w.-]*)(?::(\d+))?(.*)$/,
    n = /^data:.+\,.+$/;
  function r(e) {
    var n = e.match(t);
    return n ? {
      scheme: n[1],
      auth: n[2],
      host: n[3],
      port: n[4],
      path: n[5]
    } : null;
  }
  e.urlParse = r;
  function i(e) {
    var t = ``;
    return e.scheme && (t += e.scheme + `:`), t += `//`, e.auth && (t += e.auth + `@`), e.host && (t += e.host), e.port && (t += `:` + e.port), e.path && (t += e.path), t;
  }
  e.urlGenerate = i;
  var a = 32;
  function o(e) {
    var t = [];
    return function (n) {
      for (var r = 0; r < t.length; r++) if (t[r].input === n) {
        var i = t[0];
        return t[0] = t[r], t[r] = i, t[0].result;
      }
      var o = e(n);
      return t.unshift({
        input: n,
        result: o
      }), t.length > a && t.pop(), o;
    };
  }
  var s = o(function (t) {
    var n = t,
      a = r(t);
    if (a) {
      if (!a.path) return t;
      n = a.path;
    }
    for (var o = e.isAbsolute(n), s = [], c = 0, l = 0;;) {
      if (c = l, l = n.indexOf(`/`, c), l === -1) {
        s.push(n.slice(c));
        break;
      }
      for (s.push(n.slice(c, l)); l < n.length && n[l] === `/`;) l++;
    }
    for (var u, d = 0, l = s.length - 1; l >= 0; l--) u = s[l], u === `.` ? s.splice(l, 1) : u === `..` ? d++ : d > 0 && (u === `` ? (s.splice(l + 1, d), d = 0) : (s.splice(l, 2), d--));
    return n = s.join(`/`), n === `` && (n = o ? `/` : `.`), a ? (a.path = n, i(a)) : n;
  });
  e.normalize = s;
  function c(e, t) {
    e === `` && (e = `.`), t === `` && (t = `.`);
    var a = r(t),
      o = r(e);
    if (o && (e = o.path || `/`), a && !a.scheme) return o && (a.scheme = o.scheme), i(a);
    if (a || t.match(n)) return t;
    if (o && !o.host && !o.path) return o.host = t, i(o);
    var c = t.charAt(0) === `/` ? t : s(e.replace(/\/+$/, ``) + `/` + t);
    return o ? (o.path = c, i(o)) : c;
  }
  e.join = c, e.isAbsolute = function (e) {
    return e.charAt(0) === `/` || t.test(e);
  }, e.relative = function (e, t) {
    e === `` && (e = `.`), e = e.replace(/\/$/, ``);
    for (var n = 0; t.indexOf(e + `/`) !== 0;) {
      var r = e.lastIndexOf(`/`);
      if (r < 0 || (e = e.slice(0, r), e.match(/^([^\/]+:\/)?\/*$/))) return t;
      ++n;
    }
    return Array(n + 1).join(`../`) + t.substr(e.length + 1);
  };
  var l = function () {
    return !(`__proto__` in Object.create(null));
  }();
  function u(e) {
    return e;
  }
  function d(e) {
    return p(e) ? `$` + e : e;
  }
  e.toSetString = l ? u : d;
  function f(e) {
    return p(e) ? e.slice(1) : e;
  }
  e.fromSetString = l ? u : f;
  function p(e) {
    if (!e) return false;
    var t = e.length;
    if (t < 9 || e.charCodeAt(t - 1) !== 95 || e.charCodeAt(t - 2) !== 95 || e.charCodeAt(t - 3) !== 111 || e.charCodeAt(t - 4) !== 116 || e.charCodeAt(t - 5) !== 111 || e.charCodeAt(t - 6) !== 114 || e.charCodeAt(t - 7) !== 112 || e.charCodeAt(t - 8) !== 95 || e.charCodeAt(t - 9) !== 95) return false;
    for (var n = t - 10; n >= 0; n--) if (e.charCodeAt(n) !== 36) return false;
    return true;
  }
  e.compareByOriginalPositions = function (e, t, n) {
    var r = m(e.source, t.source);
    return r !== 0 || (r = e.originalLine - t.originalLine, r !== 0) || (r = e.originalColumn - t.originalColumn, r !== 0 || n) || (r = e.generatedColumn - t.generatedColumn, r !== 0) || (r = e.generatedLine - t.generatedLine, r !== 0) ? r : m(e.name, t.name);
  }, e.compareByOriginalPositionsNoSource = function (e, t, n) {
    var r = e.originalLine - t.originalLine;
    return r !== 0 || (r = e.originalColumn - t.originalColumn, r !== 0 || n) || (r = e.generatedColumn - t.generatedColumn, r !== 0) || (r = e.generatedLine - t.generatedLine, r !== 0) ? r : m(e.name, t.name);
  }, e.compareByGeneratedPositionsDeflated = function (e, t, n) {
    var r = e.generatedLine - t.generatedLine;
    return r !== 0 || (r = e.generatedColumn - t.generatedColumn, r !== 0 || n) || (r = m(e.source, t.source), r !== 0) || (r = e.originalLine - t.originalLine, r !== 0) || (r = e.originalColumn - t.originalColumn, r !== 0) ? r : m(e.name, t.name);
  }, e.compareByGeneratedPositionsDeflatedNoLine = function (e, t, n) {
    var r = e.generatedColumn - t.generatedColumn;
    return r !== 0 || n || (r = m(e.source, t.source), r !== 0) || (r = e.originalLine - t.originalLine, r !== 0) || (r = e.originalColumn - t.originalColumn, r !== 0) ? r : m(e.name, t.name);
  };
  function m(e, t) {
    return e === t ? 0 : e === null ? 1 : t === null ? -1 : e > t ? 1 : -1;
  }
  e.compareByGeneratedPositionsInflated = function (e, t) {
    var n = e.generatedLine - t.generatedLine;
    return n !== 0 || (n = e.generatedColumn - t.generatedColumn, n !== 0) || (n = m(e.source, t.source), n !== 0) || (n = e.originalLine - t.originalLine, n !== 0) || (n = e.originalColumn - t.originalColumn, n !== 0) ? n : m(e.name, t.name);
  }, e.parseSourceMapInput = function (e) {
    return JSON.parse(e.replace(/^\)]}'[^\n]*\n/, ``));
  }, e.computeSourceURL = function (e, t, n) {
    if (t ||= ``, e && (e[e.length - 1] !== `/` && t[0] !== `/` && (e += `/`), t = e + t), n) {
      var a = r(n);
      if (!a) throw Error(`sourceMapURL could not be parsed`);
      if (a.path) {
        var o = a.path.lastIndexOf(`/`);
        o >= 0 && (a.path = a.path.substring(0, o + 1));
      }
      t = c(i(a), t);
    }
    return s(t);
  };
});
var whe = createCommonJS(e => {
  var t = Che(),
    n = Object.prototype.hasOwnProperty,
    r = typeof Map < `u`;
  function i() {
    this._array = [], this._set = r ? new Map() : Object.create(null);
  }
  i.fromArray = function (e, t) {
    for (var n = new i(), r = 0, a = e.length; r < a; r++) n.add(e[r], t);
    return n;
  }, i.prototype.size = function () {
    return r ? this._set.size : Object.getOwnPropertyNames(this._set).length;
  }, i.prototype.add = function (e, i) {
    var a = r ? e : t.toSetString(e),
      o = r ? this.has(e) : n.call(this._set, a),
      s = this._array.length;
    (!o || i) && this._array.push(e), o || (r ? this._set.set(e, s) : this._set[a] = s);
  }, i.prototype.has = function (e) {
    if (r) return this._set.has(e);
    var i = t.toSetString(e);
    return n.call(this._set, i);
  }, i.prototype.indexOf = function (e) {
    if (r) {
      var i = this._set.get(e);
      if (i >= 0) return i;
    } else {
      var a = t.toSetString(e);
      if (n.call(this._set, a)) return this._set[a];
    }
    throw Error(`"` + e + `" is not in the set.`);
  }, i.prototype.at = function (e) {
    if (e >= 0 && e < this._array.length) return this._array[e];
    throw Error(`No element indexed by ` + e);
  }, i.prototype.toArray = function () {
    return this._array.slice();
  }, e.ArraySet = i;
});
var The = createCommonJS(e => {
  var t = Che();
  function n(e, n) {
    var r = e.generatedLine,
      i = n.generatedLine,
      a = e.generatedColumn,
      o = n.generatedColumn;
    return i > r || i == r && o >= a || t.compareByGeneratedPositionsInflated(e, n) <= 0;
  }
  function r() {
    this._array = [], this._sorted = true, this._last = {
      generatedLine: -1,
      generatedColumn: 0
    };
  }
  r.prototype.unsortedForEach = function (e, t) {
    this._array.forEach(e, t);
  }, r.prototype.add = function (e) {
    n(this._last, e) ? (this._last = e, this._array.push(e)) : (this._sorted = false, this._array.push(e));
  }, r.prototype.toArray = function () {
    return this._sorted ||= (this._array.sort(t.compareByGeneratedPositionsInflated), true), this._array;
  }, e.MappingList = r;
});
var Ehe = createCommonJS(e => {
  var t = She(),
    n = Che(),
    r = whe().ArraySet,
    i = The().MappingList;
  function a(e) {
    e ||= {}, this._file = n.getArg(e, `file`, null), this._sourceRoot = n.getArg(e, `sourceRoot`, null), this._skipValidation = n.getArg(e, `skipValidation`, false), this._ignoreInvalidMapping = n.getArg(e, `ignoreInvalidMapping`, false), this._sources = new r(), this._names = new r(), this._mappings = new i(), this._sourcesContents = null, this._ignoredSources = null, this._fromSourceMapContents = null;
  }
  a.prototype._version = 3, a.fromSourceMap = function (e, t) {
    var r = e.sourceRoot,
      i = new a(Object.assign(t || {}, {
        file: e.file,
        sourceRoot: r
      }));
    e.eachMapping(function (e) {
      var t = {
        generated: {
          line: e.generatedLine,
          column: e.generatedColumn
        }
      };
      e.source != null && (t.source = e.source, r != null && (t.source = n.relative(r, t.source)), t.original = {
        line: e.originalLine,
        column: e.originalColumn
      }, e.name != null && (t.name = e.name)), i.addMapping(t);
    });
    var o = [];
    (e.ignoreList || []).forEach(function (e) {
      o[e] = true;
    });
    var s = Object.create(null);
    return e.sources.forEach(function (t, a) {
      var c = t;
      r != null && (c = n.relative(r, t)), i._sources.has(c) || i._sources.add(c);
      var l = e.sourceContentFor(t, true);
      if (l != null && i.setSourceContent(t, l), o[a] && i._setIgnored(c), r != null) {
        var u = n.toSetString(c);
        l == null && Object.prototype.hasOwnProperty.call(s, u) || (s[u] = l ?? null);
      }
    }), r != null && (i._fromSourceMapContents = s), i;
  }, a.prototype.addMapping = function (e) {
    var t = n.getArg(e, `generated`),
      r = n.getArg(e, `original`, null),
      i = n.getArg(e, `source`, null),
      a = n.getArg(e, `name`, null);
    (this._skipValidation || this._validateMapping(t, r, i, a) !== false) && (i != null && (i = String(i), this._sources.has(i) || this._sources.add(i)), a != null && (a = String(a), this._names.has(a) || this._names.add(a)), this._mappings.add({
      generatedLine: t.line,
      generatedColumn: t.column,
      originalLine: r != null && r.line,
      originalColumn: r != null && r.column,
      source: i,
      name: a
    }));
  }, a.prototype.setSourceContent = function (e, t) {
    this._fromSourceMapContents = null;
    var r = e;
    this._sourceRoot != null && (r = n.relative(this._sourceRoot, r)), t == null ? this._sourcesContents && (delete this._sourcesContents[n.toSetString(r)], Object.keys(this._sourcesContents).length === 0 && (this._sourcesContents = null)) : (this._sourcesContents ||= Object.create(null), this._sourcesContents[n.toSetString(r)] = t);
  }, a.prototype._setIgnored = function (e) {
    this._ignoredSources ||= Object.create(null), this._ignoredSources[n.toSetString(e)] = true;
  }, a.prototype.applySourceMap = function (e, t, i) {
    this._fromSourceMapContents = null;
    var a = t;
    if (t == null) {
      if (e.file == null) throw Error(`SourceMapGenerator.prototype.applySourceMap requires either an explicit source file, or the source map's "file" property. Both were omitted.`);
      a = e.file;
    }
    var o = this._sourceRoot;
    o != null && (a = n.relative(o, a));
    var s = new r(),
      c = new r();
    this._mappings.unsortedForEach(function (t) {
      if (t.source === a && t.originalLine != null) {
        var r = e.originalPositionFor({
          line: t.originalLine,
          column: t.originalColumn
        });
        r.source != null && (t.source = r.source, i != null && (t.source = n.join(i, t.source)), o != null && (t.source = n.relative(o, t.source)), t.originalLine = r.line, t.originalColumn = r.column, r.name != null && (t.name = r.name));
      }
      var l = t.source;
      l != null && !s.has(l) && s.add(l);
      var u = t.name;
      u != null && !c.has(u) && c.add(u);
    }, this), this._sources = s, this._names = c, e.sources.forEach(function (t) {
      var r = e.sourceContentFor(t, true);
      r != null && (i != null && (t = n.join(i, t)), o != null && (t = n.relative(o, t)), this.setSourceContent(t, r));
    }, this);
  }, a.prototype._validateMapping = function (e, t, n, r) {
    if (t && typeof t.line != `number` && typeof t.column != `number`) {
      var i = `original.line and original.column are not numbers -- you probably meant to omit the original mapping entirely and only map the generated position. If so, pass null for the original mapping instead of an object with empty or null values.`;
      if (this._ignoreInvalidMapping) return typeof console < `u` && console.warn && console.warn(i), false;
      throw Error(i);
    }
    if (!(e && `line` in e && `column` in e && e.line > 0 && e.column >= 0 && !t && !n && !r) && !(e && `line` in e && `column` in e && t && `line` in t && `column` in t && e.line > 0 && e.column >= 0 && t.line > 0 && t.column >= 0 && n)) {
      var i = `Invalid mapping: ` + JSON.stringify({
        generated: e,
        source: n,
        original: t,
        name: r
      });
      if (this._ignoreInvalidMapping) return typeof console < `u` && console.warn && console.warn(i), false;
      throw Error(i);
    }
  }, a.prototype._serializeMappings = function () {
    for (var e = 0, r = 1, i = 0, a = 0, o = 0, s = 0, c = ``, l, u, d, f, p = this._mappings.toArray(), m = 0, h = p.length; m < h; m++) {
      if (u = p[m], l = ``, u.generatedLine !== r) {
        e = 0;
        var g = u.generatedLine - r;
        l += g === 1 ? `;` : `;`.repeat(g), r = u.generatedLine;
      } else if (m > 0) {
        if (!n.compareByGeneratedPositionsInflated(u, p[m - 1])) continue;
        l += `,`;
      }
      l += t.encode(u.generatedColumn - e), e = u.generatedColumn, u.source != null && (f = this._sources.indexOf(u.source), l += t.encode(f - s), s = f, l += t.encode(u.originalLine - 1 - a), a = u.originalLine - 1, l += t.encode(u.originalColumn - i), i = u.originalColumn, u.name != null && (d = this._names.indexOf(u.name), l += t.encode(d - o), o = d)), c += l;
    }
    return c;
  }, a.prototype._generateSourcesContent = function (e, t) {
    return e.map(function (e) {
      if (!this._sourcesContents) return null;
      var r = this._fromSourceMapContents;
      if (r) {
        var i = n.toSetString(e);
        if (Object.prototype.hasOwnProperty.call(r, i)) return r[i];
      }
      t != null && (e = n.relative(t, e));
      var a = n.toSetString(e);
      return Object.prototype.hasOwnProperty.call(this._sourcesContents, a) ? this._sourcesContents[a] : null;
    }, this);
  }, a.prototype._generateIgnoreList = function (e) {
    var t = [];
    if (!this._ignoredSources) return t;
    for (var r = 0; r < e.length; r++) n.toSetString(e[r]) in this._ignoredSources && t.push(r);
    return t;
  }, a.prototype.toJSON = function () {
    var e = {
      version: this._version,
      sources: this._sources.toArray(),
      names: this._names.toArray(),
      mappings: this._serializeMappings()
    };
    if (this._file != null && (e.file = this._file), this._sourceRoot != null && (e.sourceRoot = this._sourceRoot), this._sourcesContents && (e.sourcesContent = this._generateSourcesContent(e.sources, e.sourceRoot)), this._ignoredSources) {
      var t = this._generateIgnoreList(e.sources);
      t.length > 0 && (e.ignoreList = t);
    }
    return e;
  }, a.prototype.toString = function () {
    return JSON.stringify(this.toJSON());
  }, e.SourceMapGenerator = a;
})();
var Dhe = new Set([`Atrule`, `Selector`, `Declaration`]);
function Ohe(e) {
  let t = new Ehe.SourceMapGenerator(),
    n = {
      line: 1,
      column: 0
    },
    r = {
      line: 0,
      column: 0
    },
    i = {
      line: 1,
      column: 0
    },
    a = {
      generated: i
    },
    o = 1,
    s = 0,
    c = false,
    l = e.node;
  e.node = function (e) {
    if (e.loc && e.loc.start && Dhe.has(e.type)) {
      let l = e.loc.start.line,
        u = e.loc.start.column - 1;
      (r.line !== l || r.column !== u) && (r.line = l, r.column = u, n.line = o, n.column = s, c && (c = false, (n.line !== i.line || n.column !== i.column) && t.addMapping(a)), c = true, t.addMapping({
        source: e.loc.source,
        original: r,
        generated: n
      }));
    }
    l.call(this, e), c && Dhe.has(e.type) && (i.line = o, i.column = s);
  };
  let u = e.emit;
  e.emit = function (e, t, n) {
    for (let t = 0; t < e.length; t++) e.charCodeAt(t) === 10 ? (o++, s = 0) : s++;
    u(e, t, n);
  };
  let d = e.result;
  return e.result = function () {
    return c && t.addMapping(a), {
      css: d(),
      map: t
    };
  }, e;
}

var khe = defineExports({
  safe: () => Lhe,
  spec: () => Ihe
});
var Ahe = 43;
var jhe = 45;
var Mhe = (e, t) => (e === 9 && (e = t), typeof e == `string` && (e = Math.min(e.charCodeAt(0), 128) << 6), e << 1);
var Nhe = [[1, 1], [1, 2], [1, 7], [1, 8], [1, `-`], [1, 10], [1, 11], [1, 12], [1, 15], [1, 21], [3, 1], [3, 2], [3, 7], [3, 8], [3, `-`], [3, 10], [3, 11], [3, 12], [3, 15], [4, 1], [4, 2], [4, 7], [4, 8], [4, `-`], [4, 10], [4, 11], [4, 12], [4, 15], [12, 1], [12, 2], [12, 7], [12, 8], [12, `-`], [12, 10], [12, 11], [12, 12], [12, 15], [`#`, 1], [`#`, 2], [`#`, 7], [`#`, 8], [`#`, `-`], [`#`, 10], [`#`, 11], [`#`, 12], [`#`, 15], [`-`, 1], [`-`, 2], [`-`, 7], [`-`, 8], [`-`, `-`], [`-`, 10], [`-`, 11], [`-`, 12], [`-`, 15], [10, 1], [10, 2], [10, 7], [10, 8], [10, 10], [10, 11], [10, 12], [10, `%`], [10, 15], [`@`, 1], [`@`, 2], [`@`, 7], [`@`, 8], [`@`, `-`], [`@`, 15], [`.`, 10], [`.`, 11], [`.`, 12], [`+`, 10], [`+`, 11], [`+`, 12], [`/`, `*`]];
var Phe = Nhe.concat([[1, 4], [12, 4], [4, 4], [3, 21], [3, 5], [3, 16], [11, 11], [11, 12], [11, 2], [11, `-`], [22, 1], [22, 2], [22, 11], [22, 12], [22, 4], [22, `-`]]);
function Fhe(e) {
  let t = new Set(e.map(([e, t]) => Mhe(e) << 16 | Mhe(t)));
  return function (e, n, r) {
    let i = Mhe(n, r),
      a = r.charCodeAt(0);
    return i | (a === jhe && n !== 1 && n !== 2 && n !== 15 || a === Ahe ? t.has((e & 65534) << 16 | a << 7) : t.has((e & 65534) << 16 | i));
  };
}

var Ihe = Fhe(Nhe);
var Lhe = Fhe(Phe);
var Rhe = 92;
function zhe(e, t) {
  if (typeof t == `function`) {
    let n = null;
    e.children.forEach(e => {
      n !== null && t.call(this, n), this.node(e), n = e;
    });
  } else e.children.forEach(this.node, this);
}

function Bhe(e) {
  let t = new Map();
  for (let [n, r] of Object.entries(e.node)) typeof (r.generate || r) == `function` && t.set(n, r.generate || r);
  return function (e, n) {
    let r = ``,
      i = 0,
      a = {
        node(e) {
          if (t.has(e.type)) t.get(e.type).call(o, e);else throw Error(`Unknown node type: ` + e.type);
        },
        tokenBefore: Lhe,
        token(e, t, n) {
          i = this.tokenBefore(i, e, t), !n && i & 1 && this.emit(` `, 13, true), this.emit(t, e, false), e === 9 && t.charCodeAt(0) === Rhe && this.emit(`
`, 13, true);
        },
        emit(e) {
          r += e;
        },
        result() {
          return r;
        }
      };
    n && (typeof n.decorator == `function` && (a = n.decorator(a)), n.sourceMap && (a = Ohe(a)), n.mode in khe && (a.tokenBefore = khe[n.mode]));
    let o = {
      node: e => a.node(e),
      children: zhe,
      token: (e, t) => a.token(e, t),
      tokenize: e => i0(e, (t, n, r) => {
        a.token(t, e.slice(n, r), n !== 0);
      })
    };
    return a.node(e), a.result();
  };
}

function Vhe(e) {
  return {
    fromPlainObject(t) {
      return e(t, {
        enter(e) {
          e.children && !(e.children instanceof o0) && (e.children = new o0().fromArray(e.children));
        }
      }), t;
    },
    toPlainObject(t) {
      return e(t, {
        leave(e) {
          e.children && e.children instanceof o0 && (e.children = e.children.toArray());
        }
      }), t;
    }
  };
}

var {
  hasOwnProperty: Hhe
} = Object.prototype;
var l0 = function () {};
function Uhe(e) {
  return typeof e == `function` ? e : l0;
}

function Whe(e, t) {
  return function (n, r, i) {
    n.type === t && e.call(this, n, r, i);
  };
}

function Ghe(e, t) {
  let n = t.structure,
    r = [];
  for (let e in n) {
    if (Hhe.call(n, e) === false) continue;
    let t = n[e],
      i = {
        name: e,
        type: false,
        nullable: false
      };
    Array.isArray(t) || (t = [t]);
    for (let e of t) e === null ? i.nullable = true : typeof e == `string` ? i.type = `node` : Array.isArray(e) && (i.type = `list`);
    i.type && r.push(i);
  }
  return r.length ? {
    context: t.walkContext,
    fields: r
  } : null;
}

function Khe(e) {
  let t = {};
  for (let n in e.node) if (Hhe.call(e.node, n)) {
    let r = e.node[n];
    if (!r.structure) throw Error("Missed `structure` field in `" + n + "` node type definition");
    t[n] = Ghe(n, r);
  }
  return t;
}

function qhe(e, t) {
  let n = e.fields.slice(),
    r = e.context,
    i = typeof r == `string`;
  return t && n.reverse(), function (e, a, o, s) {
    let c;
    i && (c = a[r], a[r] = e);
    for (let r of n) {
      let n = e[r.name];
      if (!r.nullable || n) {
        if (r.type === `list`) {
          if (t ? n.reduceRight(s, false) : n.reduce(s, false)) return true;
        } else if (o(n)) return true;
      }
    }
    i && (a[r] = c);
  };
}

function Jhe({
  StyleSheet: e,
  Atrule: t,
  Rule: n,
  Block: r,
  DeclarationList: i
}) {
  return {
    Atrule: {
      StyleSheet: e,
      Atrule: t,
      Rule: n,
      Block: r
    },
    Rule: {
      StyleSheet: e,
      Atrule: t,
      Rule: n,
      Block: r
    },
    Declaration: {
      StyleSheet: e,
      Atrule: t,
      Rule: n,
      Block: r,
      DeclarationList: i
    }
  };
}

function Yhe(e) {
  let t = Khe(e),
    n = {},
    r = {},
    i = Symbol(`break-walk`),
    a = Symbol(`skip-node`);
  for (let e in t) Hhe.call(t, e) && t[e] !== null && (n[e] = qhe(t[e], false), r[e] = qhe(t[e], true));
  let o = Jhe(n),
    s = Jhe(r),
    c = function (e, c) {
      function l(e, t, n) {
        let r = u.call(m, e, t, n);
        return r === i || r !== a && !!(f.hasOwnProperty(e.type) && f[e.type](e, m, l, p) || d.call(m, e, t, n) === i);
      }
      let u = l0,
        d = l0,
        f = n,
        p = (e, t, n, r) => e || l(t, n, r),
        m = {
          break: i,
          skip: a,
          root: e,
          stylesheet: null,
          atrule: null,
          atrulePrelude: null,
          rule: null,
          selector: null,
          block: null,
          declaration: null,
          function: null
        };
      if (typeof c == `function`) u = c;else if (c && (u = Uhe(c.enter), d = Uhe(c.leave), c.reverse && (f = r), c.visit)) {
        if (o.hasOwnProperty(c.visit)) f = c.reverse ? s[c.visit] : o[c.visit];else if (!t.hasOwnProperty(c.visit)) throw Error("Bad value `" + c.visit + "` for `visit` option (should be: " + Object.keys(t).sort().join(`, `) + `)`);
        u = Whe(u, c.visit), d = Whe(d, c.visit);
      }
      if (u === l0 && d === l0) throw Error("Neither `enter` nor `leave` walker handler is set or both aren't a function");
      l(e);
    };
  return c.break = i, c.skip = a, c.find = function (e, t) {
    let n = null;
    return c(e, function (e, r, a) {
      if (t.call(this, e, r, a)) return n = e, i;
    }), n;
  }, c.findLast = function (e, t) {
    let n = null;
    return c(e, {
      reverse: true,
      enter(e, r, a) {
        if (t.call(this, e, r, a)) return n = e, i;
      }
    }), n;
  }, c.findAll = function (e, t) {
    let n = [];
    return c(e, function (e, r, i) {
      t.call(this, e, r, i) && n.push(e);
    }), n;
  }, c;
}

function Xhe(e) {
  return e;
}

function Zhe(e) {
  let {
    min: t,
    max: n,
    comma: r
  } = e;
  return t === 0 && n === 0 ? r ? `#?` : `*` : t === 0 && n === 1 ? `?` : t === 1 && n === 0 ? r ? `#` : `+` : t === 1 && n === 1 ? `` : (r ? `#` : ``) + (t === n ? `{` + t + `}` : `{` + t + `,` + (n === 0 ? `` : n) + `}`);
}

function Qhe(e) {
  if (e.type === `Range`) return ` [` + (e.min === null ? `-∞` : e.min) + `,` + (e.max === null ? `∞` : e.max) + `]`;
  throw Error("Unknown node type `" + e.type + "`");
}

function $he(e, t, n, r) {
  let i = e.combinator === ` ` || r ? e.combinator : ` ` + e.combinator + ` `,
    a = e.terms.map(e => u0(e, t, n, r)).join(i);
  return e.explicit || n ? (r || a[0] === `,` ? `[` : `[ `) + a + (r ? `]` : ` ]`) : a;
}

function u0(e, t, n, r) {
  let i;
  switch (e.type) {
    case `Group`:
      i = $he(e, t, n, r) + (e.disallowEmpty ? `!` : ``);
      break;
    case `Multiplier`:
      return u0(e.term, t, n, r) + t(Zhe(e), e);
    case `Boolean`:
      i = `<boolean-expr[` + u0(e.term, t, n, r) + `]>`;
      break;
    case `Type`:
      i = `<` + e.name + (e.opts ? t(Qhe(e.opts), e.opts) : ``) + `>`;
      break;
    case `Property`:
      i = `<'` + e.name + `'>`;
      break;
    case `Keyword`:
      i = e.name;
      break;
    case `AtKeyword`:
      i = `@` + e.name;
      break;
    case `Function`:
      i = e.name + `(`;
      break;
    case `String`:
    case `Token`:
      i = e.value;
      break;
    case `Comma`:
      i = `,`;
      break;
    default:
      throw Error("Unknown node type `" + e.type + "`");
  }
  return t(i, e);
}

function ege(e, t) {
  let n = Xhe,
    r = false,
    i = false;
  return typeof t == `function` ? n = t : t && (r = !!t.forceBraces, i = !!t.compact, typeof t.decorate == `function` && (n = t.decorate)), u0(e, n, r, i);
}

var tge = {
  offset: 0,
  line: 1,
  column: 1
};
function nge(e, t) {
  let n = e.tokens,
    r = e.longestMatch,
    i = r < n.length && n[r].node || null,
    a = i === t ? null : i,
    o = 0,
    s = 0,
    c = 0,
    l = ``,
    u,
    d;
  for (let e = 0; e < n.length; e++) {
    let t = n[e].value;
    e === r && (s = t.length, o = l.length), a !== null && n[e].node === a && (e <= r ? c++ : c = 0), l += t;
  }
  return r === n.length || c > 1 ? (u = d0(a || t, `end`) || f0(tge, l), d = f0(u)) : (u = d0(a, `start`) || f0(d0(t, `start`) || tge, l.slice(0, o)), d = d0(a, `end`) || f0(u, l.substr(o, s))), {
    css: l,
    mismatchOffset: o,
    mismatchLength: s,
    start: u,
    end: d
  };
}

function d0(e, t) {
  let n = e && e.loc && e.loc[t];
  return n ? `line` in n ? f0(n) : n : null;
}

function f0({
  offset: e,
  line: t,
  column: n
}, r) {
  let i = {
    offset: e,
    line: t,
    column: n
  };
  if (r) {
    let e = r.split(/\n|\r\n?|\f/);
    i.offset += r.length, i.line += e.length - 1, i.column = e.length === 1 ? i.column + r.length : e.pop().length + 1;
  }
  return i;
}

var p0 = function (e, t) {
  let n = s0(`SyntaxReferenceError`, e + (t ? " `" + t + "`" : ``));
  return n.reference = t, n;
};
var rge = function (e, t, n, r) {
  let i = s0(`SyntaxMatchError`, e),
    {
      css: a,
      mismatchOffset: o,
      mismatchLength: s,
      start: c,
      end: l
    } = nge(r, n);
  return i.rawMessage = e, i.syntax = t ? ege(t) : `<generic>`, i.css = a, i.mismatchOffset = o, i.mismatchLength = s, i.message = e + `
  syntax: ` + i.syntax + `
   value: ` + (a || `<empty string>`) + `
  --------` + Array(i.mismatchOffset + 1).join(`-`) + `^`, Object.assign(i, c), i.loc = {
    source: n && n.loc && n.loc.source || `<unknown>`,
    start: c,
    end: l
  }, i;
};
var m0 = new Map();
var h0 = new Map();
var g0 = 45;
var ige = cge;
var age = lge;
function oge(e, t) {
  return t ||= 0, e.length - t >= 2 && e.charCodeAt(t) === g0 && e.charCodeAt(t + 1) === g0;
}

function sge(e, t) {
  if (t ||= 0, e.length - t >= 3 && e.charCodeAt(t) === g0 && e.charCodeAt(t + 1) !== g0) {
    let n = e.indexOf(`-`, t + 2);
    if (n !== -1) return e.substring(t, n + 1);
  }
  return ``;
}

function cge(e) {
  if (m0.has(e)) return m0.get(e);
  let t = e.toLowerCase(),
    n = m0.get(t);
  if (n === void 0) {
    let e = oge(t, 0),
      r = e ? `` : sge(t, 0);
    n = Object.freeze({
      basename: t.substr(r.length),
      name: t,
      prefix: r,
      vendor: r,
      custom: e
    });
  }
  return m0.set(e, n), n;
}

function lge(e) {
  if (h0.has(e)) return h0.get(e);
  let t = e,
    n = e[0];
  n === `/` ? n = e[1] === `/` ? `//` : `/` : n !== `_` && n !== `*` && n !== `$` && n !== `#` && n !== `+` && n !== `&` && (n = ``);
  let r = oge(t, n.length);
  if (!r && (t = t.toLowerCase(), h0.has(t))) {
    let n = h0.get(t);
    return h0.set(e, n), n;
  }
  let i = r ? `` : sge(t, n.length),
    a = t.substr(0, n.length + i.length),
    o = Object.freeze({
      basename: t.substr(a.length),
      name: t.substr(n.length),
      hack: n,
      vendor: i,
      prefix: a,
      custom: r
    });
  return h0.set(e, o), o;
}

var uge = [`initial`, `inherit`, `unset`, `revert`, `revert-layer`];
var _0 = 43;
var v0 = 45;
var dge = 110;
var y0 = true;
var fge = false;
function pge(e, t) {
  return e !== null && e.type === 9 && e.value.charCodeAt(0) === t;
}

function b0(e, t, n) {
  for (; e !== null && (e.type === 13 || e.type === 25);) e = n(++t);
  return t;
}

function x0(e, t, n, r) {
  if (!e) return 0;
  let i = e.value.charCodeAt(t);
  if (i === _0 || i === v0) {
    if (n) return 0;
    t++;
  }
  for (; t < e.value.length; t++) if (!L1(e.value.charCodeAt(t))) return 0;
  return r + 1;
}

function mge(e, t, n) {
  let r = false,
    i = b0(e, t, n);
  if (e = n(i), e === null) return t;
  if (e.type !== 10) {
    if (pge(e, _0) || pge(e, v0)) {
      if (r = true, i = b0(n(++i), i, n), e = n(i), e === null || e.type !== 10) return 0;
    } else return t;
  }
  if (!r) {
    let t = e.value.charCodeAt(0);
    if (t !== _0 && t !== v0) return 0;
  }
  return x0(e, +!r, r, i);
}

function hge(e, t) {
  let n = 0;
  if (!e) return 0;
  if (e.type === 10) return x0(e, 0, fge, n);
  if (e.type === 1 && e.value.charCodeAt(0) === v0) {
    if (!G1(e.value, 1, dge)) return 0;
    switch (e.value.length) {
      case 2:
        return mge(t(++n), n, t);
      case 3:
        return e.value.charCodeAt(2) === v0 ? (n = b0(t(++n), n, t), e = t(n), x0(e, 0, y0, n)) : 0;
      default:
        return e.value.charCodeAt(2) === v0 ? x0(e, 3, y0, n) : 0;
    }
  } else if (e.type === 1 || pge(e, _0) && t(n + 1).type === 1) {
    if (e.type !== 1 && (e = t(++n)), e === null || !G1(e.value, 0, dge)) return 0;
    switch (e.value.length) {
      case 1:
        return mge(t(++n), n, t);
      case 2:
        return e.value.charCodeAt(1) === v0 ? (n = b0(t(++n), n, t), e = t(n), x0(e, 0, y0, n)) : 0;
      default:
        return e.value.charCodeAt(1) === v0 ? x0(e, 2, y0, n) : 0;
    }
  } else if (e.type === 12) {
    let r = e.value.charCodeAt(0),
      i = +(r === _0 || r === v0),
      a = i;
    for (; a < e.value.length && L1(e.value.charCodeAt(a)); a++);
    return a === i || !G1(e.value, a, dge) ? 0 : a + 1 === e.value.length ? mge(t(++n), n, t) : e.value.charCodeAt(a + 1) === v0 ? a + 2 === e.value.length ? (n = b0(t(++n), n, t), e = t(n), x0(e, 0, y0, n)) : x0(e, a + 2, y0, n) : 0;
  }
  return 0;
}

var gge = 43;
var _ge = 45;
var vge = 63;
var yge = 117;
function bge(e, t) {
  return e !== null && e.type === 9 && e.value.charCodeAt(0) === t;
}

function xge(e, t) {
  return e.value.charCodeAt(0) === t;
}

function S0(e, t, n) {
  let r = 0;
  for (let i = t; i < e.value.length; i++) {
    let a = e.value.charCodeAt(i);
    if (a === _ge && n && r !== 0) return S0(e, t + r + 1, false), 6;
    if (!R1(a) || ++r > 6) return 0;
  }
  return r;
}

function C0(e, t, n) {
  if (!e) return 0;
  for (; bge(n(t), vge);) {
    if (++e > 6) return 0;
    t++;
  }
  return t;
}

function Sge(e, t) {
  let n = 0;
  if (e === null || e.type !== 1 || !G1(e.value, 0, yge) || (e = t(++n), e === null)) return 0;
  if (bge(e, gge)) return e = t(++n), e === null ? 0 : e.type === 1 ? C0(S0(e, 0, true), ++n, t) : bge(e, vge) ? C0(1, ++n, t) : 0;
  if (e.type === 10) {
    let r = S0(e, 1, true);
    return r === 0 ? 0 : (e = t(++n), e === null ? n : e.type === 12 || e.type === 10 ? !xge(e, _ge) || !S0(e, 1, false) ? 0 : n + 1 : C0(r, n, t));
  }
  return e.type === 12 ? C0(S0(e, 1, true), ++n, t) : 0;
}

var Cge = [`calc(`, `-moz-calc(`, `-webkit-calc(`];
var wge = [`min(`, `max(`, `clamp(`];
var Tge = [`round(`, `mod(`, `rem(`];
var Ege = [`sin(`, `cos(`, `tan(`];
var Dge = [`asin(`, `acos(`, `atan(`, `atan2(`];
var Oge = [`pow(`, `sqrt(`, `log(`, `exp(`, `sign(`];
var kge = [`hypot(`];
var Age = [`abs(`];
var jge = [...Cge, ...wge, ...Tge, ...Ege, ...Oge, ...kge, ...Age];
var Mge = [...Cge, ...wge, ...Tge, ...kge, ...Age];
var w0 = [...Cge, ...wge, ...Tge, ...Dge, ...kge, ...Age];
var Nge = new Map([[2, 22], [21, 22], [19, 20], [23, 24]]);
function T0(e, t) {
  return t < e.length ? e.charCodeAt(t) : 0;
}

function Pge(e, t) {
  return K1(e, 0, e.length, t);
}

function Fge(e, t) {
  for (let n = 0; n < t.length; n++) if (Pge(e, t[n])) return true;
  return false;
}

function Ige(e, t) {
  return t === e.length - 2 && T0(e, t) === 92 && L1(T0(e, t + 1));
}

function E0(e, t, n) {
  if (e && e.type === `Range`) {
    let r = Number(n !== void 0 && n !== t.length ? t.substr(0, n) : t);
    if (isNaN(r) || e.min !== null && r < e.min && typeof e.min != `string` || e.max !== null && r > e.max && typeof e.max != `string`) return true;
  }
  return false;
}

function Lge(e, t) {
  let n = 0,
    r = [],
    i = 0;
  e: do {
    switch (e.type) {
      case 24:
      case 22:
      case 20:
        if (e.type !== n) break e;
        if (n = r.pop(), r.length === 0) {
          i++;
          break e;
        }
        break;
      case 2:
      case 21:
      case 19:
      case 23:
        r.push(n), n = Nge.get(e.type);
    }
    i++;
  } while (e = t(i));
  return i;
}

function D0(e, t) {
  return function (n, r, i) {
    return n === null ? 0 : n.type === 2 && Fge(n.value, t) ? Lge(n, r) : e(n, r, i);
  };
}

function O0(e) {
  return function (t) {
    return t === null || t.type !== e ? 0 : 1;
  };
}

function Rge(e) {
  if (e === null || e.type !== 1) return 0;
  let t = e.value.toLowerCase();
  return Fge(t, uge) || Pge(t, `default`) ? 0 : 1;
}

function zge(e) {
  return e === null || e.type !== 1 || T0(e.value, 0) !== 45 || T0(e.value, 1) !== 45 ? 0 : 1;
}

function Bge(e) {
  return !zge(e) || e.value === `--` ? 0 : 1;
}

function Vge(e) {
  if (e === null || e.type !== 4) return 0;
  let t = e.value.length;
  if (t !== 4 && t !== 5 && t !== 7 && t !== 9) return 0;
  for (let n = 1; n < t; n++) if (!R1(T0(e.value, n))) return 0;
  return 1;
}

function Hge(e) {
  return e === null || e.type !== 4 || !U1(T0(e.value, 1), T0(e.value, 2), T0(e.value, 3)) ? 0 : 1;
}

function Uge(e, t) {
  if (!e) return 0;
  let n = 0,
    r = [],
    i = 0;
  e: do {
    switch (e.type) {
      case 6:
      case 8:
        break e;
      case 24:
      case 22:
      case 20:
        if (e.type !== n) break e;
        n = r.pop();
        break;
      case 17:
        if (n === 0) break e;
        break;
      case 9:
        if (n === 0 && e.value === `!`) break e;
        break;
      case 2:
      case 21:
      case 19:
      case 23:
        r.push(n), n = Nge.get(e.type);
    }
    i++;
  } while (e = t(i));
  return i;
}

function Wge(e, t) {
  if (!e) return 0;
  let n = 0,
    r = [],
    i = 0;
  e: do {
    switch (e.type) {
      case 6:
      case 8:
        break e;
      case 24:
      case 22:
      case 20:
        if (e.type !== n) break e;
        n = r.pop();
        break;
      case 2:
      case 21:
      case 19:
      case 23:
        r.push(n), n = Nge.get(e.type);
    }
    i++;
  } while (e = t(i));
  return i;
}

function k0(e) {
  return e &&= new Set(e), function (t, n, r) {
    if (t === null || t.type !== 12) return 0;
    let i = X1(t.value, 0);
    if (e !== null) {
      let n = t.value.indexOf(`\\`, i),
        r = n === -1 || !Ige(t.value, n) ? t.value.substr(i) : t.value.substring(i, n);
      if (e.has(r.toLowerCase()) === false) return 0;
    }
    return +!E0(r, t.value, i);
  };
}

function Gge(e, t, n) {
  return e === null || e.type !== 11 || E0(n, e.value, e.value.length - 1) ? 0 : 1;
}

function Kge(e) {
  return typeof e != `function` && (e = function () {
    return 0;
  }), function (t, n, r) {
    return t !== null && t.type === 10 && Number(t.value) === 0 ? 1 : e(t, n, r);
  };
}

function qge(e, t, n) {
  if (e === null) return 0;
  let r = X1(e.value, 0);
  return r !== e.value.length && !Ige(e.value, r) || E0(n, e.value, r) ? 0 : 1;
}

function Jge(e, t, n) {
  if (e === null || e.type !== 10) return 0;
  let r = +(T0(e.value, 0) === 43 || T0(e.value, 0) === 45);
  for (; r < e.value.length; r++) if (!L1(T0(e.value, r))) return 0;
  return +!E0(n, e.value, r);
}

var Yge = {
  "ident-token": O0(1),
  "function-token": O0(2),
  "at-keyword-token": O0(3),
  "hash-token": O0(4),
  "string-token": O0(5),
  "bad-string-token": O0(6),
  "url-token": O0(7),
  "bad-url-token": O0(8),
  "delim-token": O0(9),
  "number-token": O0(10),
  "percentage-token": O0(11),
  "dimension-token": O0(12),
  "whitespace-token": O0(13),
  "CDO-token": O0(14),
  "CDC-token": O0(15),
  "colon-token": O0(16),
  "semicolon-token": O0(17),
  "comma-token": O0(18),
  "[-token": O0(19),
  "]-token": O0(20),
  "(-token": O0(21),
  ")-token": O0(22),
  "{-token": O0(23),
  "}-token": O0(24)
};
var Xge = {
  string: O0(5),
  ident: O0(1),
  percentage: D0(Gge, Mge),
  zero: Kge(),
  number: D0(qge, jge),
  integer: D0(Jge, jge),
  "custom-ident": Rge,
  "dashed-ident": zge,
  "custom-property-name": Bge,
  "hex-color": Vge,
  "id-selector": Hge,
  "an-plus-b": hge,
  urange: Sge,
  "declaration-value": Uge,
  "any-value": Wge
};
var Zge = [`length`, `angle`, `time`, `frequency`, `resolution`, `flex`, `decibel`, `semitones`];
function Qge(e) {
  let {
    angle: t,
    decibel: n,
    frequency: r,
    flex: i,
    length: a,
    resolution: o,
    semitones: s,
    time: c
  } = e || {};
  return {
    dimension: D0(k0(null), w0),
    angle: D0(k0(t), w0),
    decibel: D0(k0(n), w0),
    frequency: D0(k0(r), w0),
    flex: D0(k0(i), w0),
    length: D0(Kge(k0(a)), w0),
    resolution: D0(k0(o), w0),
    semitones: D0(k0(s), w0),
    time: D0(k0(c), w0)
  };
}

function $ge(e) {
  let t = new Set();
  for (let n of Zge) if (Array.isArray(e[n])) for (let r of e[n]) t.add(r.toLowerCase());
  return function (e) {
    return e === null ? 0 : e.type === 9 && e.value === `%` || e.type === 1 && t.has(e.value.toLowerCase()) ? 1 : 0;
  };
}

function e_e(e) {
  return {
    ...Yge,
    ...Xge,
    ...Qge(e),
    "attr-unit": $ge(e)
  };
}

var t_e = defineExports({
  angle: () => r_e,
  decibel: () => c_e,
  flex: () => s_e,
  frequency: () => a_e,
  length: () => n_e,
  resolution: () => o_e,
  semitones: () => l_e,
  time: () => i_e
});
var n_e = `cm.mm.q.in.pt.pc.px.em.rem.ex.rex.cap.rcap.ch.rch.ic.ric.lh.rlh.vw.svw.lvw.dvw.vh.svh.lvh.dvh.vi.svi.lvi.dvi.vb.svb.lvb.dvb.vmin.svmin.lvmin.dvmin.vmax.svmax.lvmax.dvmax.cqw.cqh.cqi.cqb.cqmin.cqmax`.split(`.`);
var r_e = [`deg`, `grad`, `rad`, `turn`];
var i_e = [`s`, `ms`];
var a_e = [`hz`, `khz`];
var o_e = [`dpi`, `dpcm`, `dppx`, `x`];
var s_e = [`fr`];
var c_e = [`db`];
var l_e = [`st`];
function u_e(e, t, n) {
  return Object.assign(s0(`SyntaxError`, e), {
    input: t,
    offset: n,
    rawMessage: e,
    message: e + `
  ` + t + `
--` + Array((n || t.length) + 1).join(`-`) + `^`
  });
}

var d_e = 9;
var f_e = 10;
var p_e = 12;
var m_e = 13;
var h_e = 32;
var g_e = new Uint8Array(128).map((e, t) => +!!/[a-zA-Z0-9\-]/.test(String.fromCharCode(t)));
var __e = class {
  constructor(e) {
    this.str = e, this.pos = 0;
  }
  charCodeAt(e) {
    return e < this.str.length ? this.str.charCodeAt(e) : 0;
  }
  charCode() {
    return this.charCodeAt(this.pos);
  }
  isNameCharCode(e = this.charCode()) {
    return e < 128 && g_e[e] === 1;
  }
  nextCharCode() {
    return this.charCodeAt(this.pos + 1);
  }
  nextNonWsCode(e) {
    return this.charCodeAt(this.findWsEnd(e));
  }
  skipWs() {
    this.pos = this.findWsEnd(this.pos);
  }
  findWsEnd(e) {
    for (; e < this.str.length; e++) {
      let t = this.str.charCodeAt(e);
      if (t !== m_e && t !== f_e && t !== p_e && t !== h_e && t !== d_e) break;
    }
    return e;
  }
  substringToPos(e) {
    return this.str.substring(this.pos, this.pos = e);
  }
  eat(e) {
    this.charCode() !== e && this.error("Expect `" + String.fromCharCode(e) + "`"), this.pos++;
  }
  peek() {
    return this.pos < this.str.length ? this.str.charAt(this.pos++) : ``;
  }
  error(e) {
    throw new u_e(e, this.str, this.pos);
  }
  scanSpaces() {
    return this.substringToPos(this.findWsEnd(this.pos));
  }
  scanWord() {
    let e = this.pos;
    for (; e < this.str.length; e++) {
      let t = this.str.charCodeAt(e);
      if (t >= 128 || g_e[t] === 0) break;
    }
    return this.pos === e && this.error(`Expect a keyword`), this.substringToPos(e);
  }
  scanNumber() {
    let e = this.pos;
    for (; e < this.str.length; e++) {
      let t = this.str.charCodeAt(e);
      if (t < 48 || t > 57) break;
    }
    return this.pos === e && this.error(`Expect a number`), this.substringToPos(e);
  }
  scanString() {
    let e = this.str.indexOf(`'`, this.pos + 1);
    return e === -1 && (this.pos = this.str.length, this.error(`Expect an apostrophe`)), this.substringToPos(e + 1);
  }
};
var v_e = 9;
var y_e = 10;
var b_e = 12;
var x_e = 13;
var S_e = 32;
var C_e = 33;
var w_e = 35;
var T_e = 38;
var A0 = 39;
var E_e = 40;
var D_e = 41;
var O_e = 42;
var k_e = 43;
var A_e = 44;
var j_e = 45;
var M_e = 60;
var N_e = 62;
var j0 = 63;
var P_e = 64;
var M0 = 91;
var N0 = 93;
var P0 = 123;
var F_e = 124;
var I_e = 125;
var L_e = 8734;
var R_e = {
  " ": 1,
  "&&": 2,
  "||": 3,
  "|": 4
};
function z_e(e) {
  let t = null,
    n = null;
  return e.eat(P0), e.skipWs(), t = e.scanNumber(e), e.skipWs(), e.charCode() === A_e ? (e.pos++, e.skipWs(), e.charCode() !== I_e && (n = e.scanNumber(e), e.skipWs())) : n = t, e.eat(I_e), {
    min: Number(t),
    max: n ? Number(n) : 0
  };
}

function B_e(e) {
  let t = null,
    n = false;
  switch (e.charCode()) {
    case O_e:
      e.pos++, t = {
        min: 0,
        max: 0
      };
      break;
    case k_e:
      e.pos++, t = {
        min: 1,
        max: 0
      };
      break;
    case j0:
      e.pos++, t = {
        min: 0,
        max: 1
      };
      break;
    case w_e:
      e.pos++, n = true, e.charCode() === P0 ? t = z_e(e) : e.charCode() === j0 ? (e.pos++, t = {
        min: 0,
        max: 0
      }) : t = {
        min: 1,
        max: 0
      };
      break;
    case P0:
      t = z_e(e);
      break;
    default:
      return null;
  }
  return {
    type: `Multiplier`,
    comma: n,
    min: t.min,
    max: t.max,
    term: null
  };
}

function F0(e, t) {
  let n = B_e(e);
  return n === null ? t : (n.term = t, e.charCode() === w_e && e.charCodeAt(e.pos - 1) === k_e || e.charCode() === j0 && e.charCodeAt(e.pos - 1) === I_e ? F0(e, n) : n);
}

function V_e(e) {
  let t = e.peek();
  return t === `` ? null : F0(e, {
    type: `Token`,
    value: t
  });
}

function H_e(e) {
  let t;
  return e.eat(M_e), e.eat(A0), t = e.scanWord(), e.eat(A0), e.eat(N_e), F0(e, {
    type: `Property`,
    name: t
  });
}

function U_e(e) {
  let t = null,
    n = null,
    r = 1;
  return e.eat(M0), e.charCode() === j_e && (e.peek(), r = -1), r == -1 && e.charCode() === L_e ? e.peek() : (t = r * Number(e.scanNumber(e)), e.isNameCharCode() && (t += e.scanWord())), e.skipWs(), e.eat(A_e), e.skipWs(), e.charCode() === L_e ? e.peek() : (r = 1, e.charCode() === j_e && (e.peek(), r = -1), n = r * Number(e.scanNumber(e)), e.isNameCharCode() && (n += e.scanWord())), e.eat(N0), {
    type: `Range`,
    min: t,
    max: n
  };
}

function W_e(e) {
  let t,
    n = null;
  if (e.eat(M_e), t = e.scanWord(), t === `boolean-expr`) {
    e.eat(M0);
    let t = I0(e, N0);
    return e.eat(N0), e.eat(N_e), F0(e, {
      type: `Boolean`,
      term: t.terms.length === 1 ? t.terms[0] : t
    });
  }
  return e.charCode() === E_e && e.nextCharCode() === D_e && (e.pos += 2, t += `()`), e.charCodeAt(e.findWsEnd(e.pos)) === M0 && (e.skipWs(), n = U_e(e)), e.eat(N_e), F0(e, {
    type: `Type`,
    name: t,
    opts: n
  });
}

function G_e(e) {
  let t = e.scanWord();
  return e.charCode() === E_e ? (e.pos++, {
    type: `Function`,
    name: t
  }) : F0(e, {
    type: `Keyword`,
    name: t
  });
}

function K_e(e, t) {
  function n(e, t) {
    return {
      type: `Group`,
      terms: e,
      combinator: t,
      disallowEmpty: false,
      explicit: false
    };
  }
  let r;
  for (t = Object.keys(t).sort((e, t) => R_e[e] - R_e[t]); t.length > 0;) {
    r = t.shift();
    let i = 0,
      a = 0;
    for (; i < e.length; i++) {
      let t = e[i];
      t.type === `Combinator` && (t.value === r ? (a === -1 && (a = i - 1), e.splice(i, 1), i--) : (a !== -1 && i - a > 1 && (e.splice(a, i - a, n(e.slice(a, i), r)), i = a + 1), a = -1));
    }
    a !== -1 && t.length && e.splice(a, i - a, n(e.slice(a, i), r));
  }
  return r;
}

function I0(e, t = -1) {
  let n = Object.create(null),
    r = [],
    i = null,
    a = e.pos,
    o = false;
  for (; e.charCode() !== t;) {
    let t = o ? I0(e, D_e) : J_e(e);
    if (!t) break;
    if (t.type !== `Spaces`) {
      if (o) {
        if (t.terms.length === 0) {
          o = false;
          continue;
        }
        if (t.combinator === ` `) {
          for (; t.terms.length > 1;) n[` `] = true, r.push({
            type: `Combinator`,
            value: ` `
          }, t.terms.shift());
          t = t.terms[0];
        }
      }
      t.type === `Combinator` ? ((i === null || i.type === `Combinator`) && (e.pos = a, e.error(`Unexpected combinator`)), n[t.value] = true) : i !== null && i.type !== `Combinator` && (n[` `] = true, r.push({
        type: `Combinator`,
        value: ` `
      })), r.push(t), i = t, a = e.pos, o = t.type === `Function`;
    }
  }
  return i !== null && i.type === `Combinator` && (e.pos -= a, e.error(`Unexpected combinator`)), {
    type: `Group`,
    terms: r,
    combinator: K_e(r, n) || ` `,
    disallowEmpty: false,
    explicit: false
  };
}

function q_e(e) {
  let t;
  return e.eat(M0), t = I0(e, N0), e.eat(N0), t.explicit = true, e.charCode() === C_e && (e.pos++, t.disallowEmpty = true), t;
}

function J_e(e) {
  let t = e.charCode();
  switch (t) {
    case N0:
      break;
    case M0:
      return F0(e, q_e(e));
    case M_e:
      return e.nextCharCode() === A0 ? H_e(e) : W_e(e);
    case F_e:
      return {
        type: `Combinator`,
        value: e.substringToPos(e.pos + (e.nextCharCode() === F_e ? 2 : 1))
      };
    case T_e:
      return e.pos++, e.eat(T_e), {
        type: `Combinator`,
        value: `&&`
      };
    case A_e:
      return e.pos++, {
        type: `Comma`
      };
    case A0:
      return F0(e, {
        type: `String`,
        value: e.scanString()
      });
    case S_e:
    case v_e:
    case y_e:
    case x_e:
    case b_e:
      return {
        type: `Spaces`,
        value: e.scanSpaces()
      };
    case P_e:
      return t = e.nextCharCode(), e.isNameCharCode(t) ? (e.pos++, {
        type: `AtKeyword`,
        name: e.scanWord()
      }) : V_e(e);
    case O_e:
    case k_e:
    case j0:
    case w_e:
    case C_e:
      break;
    case P0:
      if (t = e.nextCharCode(), t < 48 || t > 57) return V_e(e);
      break;
    default:
      return e.isNameCharCode(t) ? G_e(e) : V_e(e);
  }
}

function Y_e(e) {
  let t = new __e(e),
    n = I0(t);
  return t.pos !== e.length && t.error(`Unexpected input`), n.terms.length === 1 && n.terms[0].type === `Group` ? n.terms[0] : n;
}

var L0 = function () {};
function X_e(e) {
  return typeof e == `function` ? e : L0;
}

function Z_e(e, t, n) {
  function r(e) {
    switch (i.call(n, e), e.type) {
      case `Group`:
        e.terms.forEach(r);
        break;
      case `Multiplier`:
      case `Boolean`:
        r(e.term);
        break;
      case `Type`:
      case `Property`:
      case `Keyword`:
      case `AtKeyword`:
      case `Function`:
      case `String`:
      case `Token`:
      case `Comma`:
        break;
      default:
        throw Error(`Unknown type: ` + e.type);
    }
    a.call(n, e);
  }
  let i = L0,
    a = L0;
  if (typeof t == `function` ? i = t : t && (i = X_e(t.enter), a = X_e(t.leave)), i === L0 && a === L0) throw Error("Neither `enter` nor `leave` walker handler is set or both aren't a function");
  r(e, n);
}

var Q_e = {
  decorator(e) {
    let t = [],
      n = null;
    return {
      ...e,
      node(t) {
        let r = n;
        n = t, e.node.call(this, t), n = r;
      },
      emit(e, r, i) {
        t.push({
          type: r,
          value: e,
          node: i ? null : n
        });
      },
      result() {
        return t;
      }
    };
  }
};
function $_e(e) {
  let t = [];
  return i0(e, (n, r, i) => t.push({
    type: n,
    value: e.slice(r, i),
    node: null
  })), t;
}

function e1e(e, t) {
  return typeof e == `string` ? $_e(e) : t.generate(e, Q_e);
}

var R0 = {
  type: `Match`
};
var z0 = {
  type: `Mismatch`
};
var t1e = {
  type: `DisallowEmpty`
};
var n1e = 40;
var r1e = 41;
function B0(e, t, n) {
  return t === R0 && n === z0 || e === R0 && t === R0 && n === R0 ? e : (e.type === `If` && e.else === z0 && t === R0 && (t = e.then, e = e.match), {
    type: `If`,
    match: e,
    then: t,
    else: n
  });
}

function i1e(e) {
  return e.length > 2 && e.charCodeAt(e.length - 2) === n1e && e.charCodeAt(e.length - 1) === r1e;
}

function a1e(e) {
  return e.type === `Keyword` || e.type === `AtKeyword` || e.type === `Function` || e.type === `Type` && i1e(e.name);
}

function V0(e, t = ` `, n = false) {
  return {
    type: `Group`,
    terms: e,
    combinator: t,
    disallowEmpty: false,
    explicit: n
  };
}

function H0(e, t, n = new Set()) {
  if (!n.has(e)) switch (n.add(e), e.type) {
    case `If`:
      e.match = H0(e.match, t, n), e.then = H0(e.then, t, n), e.else = H0(e.else, t, n);
      break;
    case `Type`:
      return t[e.name] || e;
  }
  return e;
}

function o1e(e, t, n) {
  switch (e) {
    case ` `:
      {
        let e = R0;
        for (let n = t.length - 1; n >= 0; n--) e = B0(t[n], e, z0);
        return e;
      }
    case `|`:
      {
        let e = z0,
          n = null;
        for (let r = t.length - 1; r >= 0; r--) {
          let i = t[r];
          if (a1e(i) && (n === null && r > 0 && a1e(t[r - 1]) && (n = Object.create(null), e = B0({
            type: `Enum`,
            map: n
          }, R0, e)), n !== null)) {
            let e = (i1e(i.name) ? i.name.slice(0, -1) : i.name).toLowerCase();
            if (!(e in n)) {
              n[e] = i;
              continue;
            }
          }
          n = null, e = B0(i, R0, e);
        }
        return e;
      }
    case `&&`:
      {
        if (t.length > 5) return {
          type: `MatchOnce`,
          terms: t,
          all: true
        };
        let n = z0;
        for (let r = t.length - 1; r >= 0; r--) {
          let i = t[r],
            a;
          a = t.length > 1 ? o1e(e, t.filter(function (e) {
            return e !== i;
          }), false) : R0, n = B0(i, a, n);
        }
        return n;
      }
    case `||`:
      {
        if (t.length > 5) return {
          type: `MatchOnce`,
          terms: t,
          all: false
        };
        let r = n ? R0 : z0;
        for (let n = t.length - 1; n >= 0; n--) {
          let i = t[n],
            a;
          a = t.length > 1 ? o1e(e, t.filter(function (e) {
            return e !== i;
          }), true) : R0, r = B0(i, a, r);
        }
        return r;
      }
  }
}

function s1e(e) {
  let t = R0,
    n = U0(e.term);
  if (e.max === 0) n = B0(n, t1e, z0), t = B0(n, null, z0), t.then = B0(R0, R0, t), e.comma && (t.then.else = B0({
    type: `Comma`,
    syntax: e
  }, t, z0));else for (let r = e.min || 1; r <= e.max; r++) e.comma && t !== R0 && (t = B0({
    type: `Comma`,
    syntax: e
  }, t, z0)), t = B0(n, B0(R0, R0, t), z0);
  if (e.min === 0) t = B0(R0, R0, t);else for (let r = 0; r < e.min - 1; r++) e.comma && t !== R0 && (t = B0({
    type: `Comma`,
    syntax: e
  }, t, z0)), t = B0(n, t, z0);
  return t;
}

function U0(e) {
  if (typeof e == `function`) return {
    type: `Generic`,
    fn: e
  };
  switch (e.type) {
    case `Group`:
      {
        let t = o1e(e.combinator, e.terms.map(U0), false);
        return e.disallowEmpty && (t = B0(t, t1e, z0)), t;
      }
    case `Multiplier`:
      return s1e(e);
    case `Boolean`:
      {
        let t = U0(e.term),
          n = U0(V0([V0([{
            type: `Keyword`,
            name: `not`
          }, {
            type: `Type`,
            name: `!boolean-group`
          }]), V0([{
            type: `Type`,
            name: `!boolean-group`
          }, V0([{
            type: `Multiplier`,
            comma: false,
            min: 0,
            max: 0,
            term: V0([{
              type: `Keyword`,
              name: `and`
            }, {
              type: `Type`,
              name: `!boolean-group`
            }])
          }, {
            type: `Multiplier`,
            comma: false,
            min: 0,
            max: 0,
            term: V0([{
              type: `Keyword`,
              name: `or`
            }, {
              type: `Type`,
              name: `!boolean-group`
            }])
          }], `|`)])], `|`)),
          r = U0(V0([{
            type: `Type`,
            name: `!term`
          }, V0([{
            type: `Token`,
            value: `(`
          }, {
            type: `Type`,
            name: `!self`
          }, {
            type: `Token`,
            value: `)`
          }]), {
            type: `Type`,
            name: `general-enclosed`
          }], `|`));
        return H0(r, {
          "!term": t,
          "!self": n
        }), H0(n, {
          "!boolean-group": r
        }), n;
      }
    case `Type`:
    case `Property`:
      return {
        type: e.type,
        name: e.name,
        syntax: e
      };
    case `Keyword`:
      return {
        type: e.type,
        name: e.name.toLowerCase(),
        syntax: e
      };
    case `AtKeyword`:
      return {
        type: e.type,
        name: `@` + e.name.toLowerCase(),
        syntax: e
      };
    case `Function`:
      return {
        type: e.type,
        name: e.name.toLowerCase() + `(`,
        syntax: e
      };
    case `String`:
      return e.value.length === 3 ? {
        type: `Token`,
        value: e.value.charAt(1),
        syntax: e
      } : {
        type: e.type,
        value: e.value.substr(1, e.value.length - 2).replace(/\\'/g, `'`),
        syntax: e
      };
    case `Token`:
      return {
        type: e.type,
        value: e.value,
        syntax: e
      };
    case `Comma`:
      return {
        type: e.type,
        syntax: e
      };
    default:
      throw Error(`Unknown node type:`, e.type);
  }
}


export { Ame, Bhe, Cde, Cme, Dme, Ehe, Eme, F1, H1, I1, J1, Jme, L1, M1, Mme, N1, Ome, P1, Qfe, R0, R1, Sde, Sme, Tde, Tme, U0, V1, Vhe, Y_e, Yhe, Z_e, _de, _me, a1, age, bde, bhe, cme, e1e, e_e, ege, i0, i1, ige, j1, jme, kme, lme, o0, o1, oge, p0, pme, rge, sme, t1e, t_e, uge, vde, w1, wde, wme, z0 };
