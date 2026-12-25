import { Pt, createCommonJS, kt, toESModule } from "../runtime.js";

var Xa = {
  id: `subq-savant-1.4`,
  name: `SubQ Savant 1.4`,
  pricing: {
    input: .1,
    output: .5,
    cacheRead: .01
  },
  contextWindow: 4e6,
  maxTokens: 131072,
  effortLevels: [`low`, `high`, `max`]
};
Xa.id, Xa.name, {
  ...Xa.pricing
}, Xa.contextWindow, Xa.maxTokens, Pt(Xa.effortLevels);
var Za = [`pen`, `pen_pro`, `quiver`, `quiver_telos`, `recraft`];
function Qa(e) {
  return e ? `pen_pro` : `pen`;
}

var $a = [`pen`];
function eo(e) {
  return !$a.includes(e);
}

var {
  randomUUID: to
} = new kt.default({
  length: 5
});
var {
  randomUUID: no
} = new kt.default({
  length: 1,
  dictionary: `alpha`
});
function ro() {
  let e = to();
  return /^[0-9]/.test(e) ? no() + e : e;
}

function io(e, t) {
  let {
      allowDots: n = false,
      trimEdges: r = true,
      maxLength: i = 255
    } = t ?? {},
    a = e.trim();
  if (a.length === 0) return ``;
  let o = n ? /[^a-zA-Z0-9._-]/g : /[^a-zA-Z0-9_-]/g,
    s = a.replace(o, `-`);
  if (s = s.replace(/-{2,}/g, `-`), n && (s = s.replace(/\.{2,}/g, `.`)), r) {
    let e = n ? /^[._-]+|[._-]+$/g : /^[_-]+|[_-]+$/g;
    s = s.replace(e, ``);
  }
  return s.length > i && (s = s.slice(0, i)), s;
}

var ao = `mcp_usage_days`;
var oo = `pen_inference_budget_usd`;
var so = `parallel_agents`;
var co = `image_generations`;
var lo = `premium_image_models`;
var uo = false;
function fo(e) {
  uo = e;
}

function po() {
  return uo;
}

function mo(e, t) {
  return e.isPersonal && e.createdBy === t;
}

function ho(e, t) {
  return e.find(e => mo(e, t));
}

var go = typeof __SENTRY_DEBUG__ > `u` || __SENTRY_DEBUG__;
var _o = globalThis;
var vo = `10.75.3`;
function yo() {
  return bo(_o), _o;
}

function bo(e) {
  let t = e.__SENTRY__ = e.__SENTRY__ || {};
  return t.version = t.version || `10.75.3`, t[vo] = t[`10.75.3`] || {};
}

function xo(e, t, n = _o) {
  let r = n.__SENTRY__ = n.__SENTRY__ || {},
    i = r[vo] = r[`10.75.3`] || {};
  return i[e] || (i[e] = t());
}

var So = [`debug`, `info`, `warn`, `error`, `log`, `assert`, `trace`];
var Co = `Sentry Logger `;
var wo = {};
function To(e) {
  if (!(`console` in _o)) return e();
  let t = _o.console,
    n = {},
    r = Object.keys(wo);
  r.forEach(e => {
    let r = wo[e];
    n[e] = t[e], t[e] = r;
  });
  try {
    return e();
  } finally {
    r.forEach(e => {
      t[e] = n[e];
    });
  }
}

function eee() {
  Mo().enabled = true;
}

function Eo() {
  Mo().enabled = false;
}

function Do() {
  return Mo().enabled;
}

function Oo(...e) {
  jo(`log`, ...e);
}

function ko(...e) {
  jo(`warn`, ...e);
}

function Ao(...e) {
  jo(`error`, ...e);
}

function jo(e, ...t) {
  go && Do() && To(() => {
    _o.console[e](`${Co}[${e}]:`, ...t);
  });
}

function Mo() {
  return go ? xo(`loggerSettings`, () => ({
    enabled: false
  })) : {
    enabled: false
  };
}

var No = {
  enable: eee,
  disable: Eo,
  isEnabled: Do,
  log: Oo,
  warn: ko,
  error: Ao
};
var Po = 50;
var Fo = /\(error: (.*)\)/;
var Io = /captureMessage|captureException/;
function Lo(...e) {
  let t = e.sort((e, t) => e[0] - t[0]).map(e => e[1]);
  return (e, n = 0, r = 0) => {
    let i = [],
      a = e.split(`
`);
    for (let e = n; e < a.length; e++) {
      let n = a[e];
      n.length > 1024 && (n = n.slice(0, 1024));
      let o = Fo.test(n) ? n.replace(Fo, `$1`) : n;
      if (!o.includes(`Error: `)) {
        for (let e of t) {
          let t = e(o);
          if (t) {
            i.push(t);
            break;
          }
        }
        if (i.length >= Po + r) break;
      }
    }
    return zo(i.slice(r));
  };
}

function Ro(e) {
  return Array.isArray(e) ? Lo(...e) : e;
}

function zo(e) {
  if (!e.length) return [];
  let t = Array.from(e);
  return /sentryWrapped/.test(Bo(t).function || ``) && t.pop(), t.reverse(), Io.test(Bo(t).function || ``) && (t.pop(), Io.test(Bo(t).function || ``) && t.pop()), t.slice(0, Po).map(e => ({
    ...e,
    filename: e.filename || Bo(t).filename,
    function: e.function || `?`
  }));
}

function Bo(e) {
  return e[e.length - 1] || {};
}

var Vo = `<anonymous>`;
function Ho(e) {
  try {
    return !e || typeof e != `function` ? Vo : e.name || Vo;
  } catch {
    return Vo;
  }
}

function Uo(e) {
  let t = e.exception;
  if (t) {
    let e = [];
    try {
      return t.values.forEach(t => {
        t.stacktrace.frames && e.push(...t.stacktrace.frames);
      }), e;
    } catch {
      return;
    }
  }
}

var Wo = {};
var Go = {};
function Ko(e, t) {
  return Wo[e] = Wo[e] || [], Wo[e].push(t), () => {
    let n = Wo[e];
    if (n) {
      let e = n.indexOf(t);
      e !== -1 && n.splice(e, 1);
    }
  };
}

function qo(e, t) {
  if (!Go[e]) {
    Go[e] = true;
    try {
      t();
    } catch (t) {
      go && No.error(`Error while instrumenting ${e}`, t);
    }
  }
}

function Jo(e, t) {
  let n = e && Wo[e];
  if (n) for (let r of n) try {
    r(t);
  } catch (t) {
    go && No.error(`Error while triggering instrumentation handler.
Type: ${e}
Name: ${Ho(r)}
Error:`, t);
  }
}

var Yo = null;
function Xo(e) {
  let t = `error`;
  Ko(t, e), qo(t, Zo);
}

function Zo() {
  Yo = _o.onerror, _o.onerror = function (e, t, n, r, i) {
    return Jo(`error`, {
      column: r,
      error: i,
      line: n,
      msg: e,
      url: t
    }), Yo ? Yo.apply(this, arguments) : false;
  }, _o.onerror.__SENTRY_INSTRUMENTED__ = true;
}

var Qo = null;
function $o(e) {
  let t = `unhandledrejection`;
  Ko(t, e), qo(t, es);
}

function es() {
  Qo = _o.onunhandledrejection, _o.onunhandledrejection = function (e) {
    return Jo(`unhandledrejection`, e), !Qo || Qo.apply(this, arguments);
  }, _o.onunhandledrejection.__SENTRY_INSTRUMENTED__ = true;
}

var ts = Object.prototype.toString;
function ns(e) {
  switch (ts.call(e)) {
    case `[object Error]`:
    case `[object Exception]`:
    case `[object DOMException]`:
    case `[object WebAssembly.Exception]`:
      return true;
    default:
      return gs(e, Error);
  }
}

function rs(e, t) {
  return ts.call(e) === `[object ${t}]`;
}

function is(e) {
  return rs(e, `ErrorEvent`);
}

function as(e) {
  return rs(e, `DOMError`);
}

function ss(e) {
  return rs(e, `DOMException`);
}

function cs(e) {
  return rs(e, `String`);
}

function ls(e) {
  return typeof e == `object` && !!e && `__sentry_template_string__` in e && `__sentry_template_values__` in e;
}

function us(e) {
  return e === null || ls(e) || typeof e != `object` && typeof e != `function`;
}

function ds(e) {
  return rs(e, `Object`);
}

function fs(e) {
  return typeof e == `object` && !!e;
}

function ps(e) {
  return typeof Event < `u` && gs(e, Event);
}

function ms(e) {
  return rs(e, `RegExp`);
}

function hs(e) {
  return !!(e?.then && typeof e.then == `function`);
}

function gs(e, t) {
  try {
    return e instanceof t;
  } catch {
    return false;
  }
}

function _s(e) {
  return typeof Request < `u` && gs(e, Request);
}

function vs(e, t, n) {
  if (!(t in e)) return;
  let r = e[t];
  if (typeof r != `function`) return;
  let i = n(r);
  typeof i == `function` && bs(i, r);
  try {
    e[t] = i;
  } catch {
    go && No.log(`Failed to replace method "${t}" in object`, e);
  }
}

function ys(e, t, n) {
  try {
    Object.defineProperty(e, t, {
      value: n,
      writable: true,
      configurable: true
    });
  } catch {
    go && No.log(`Failed to add non-enumerable property "${String(t)}" to object`, e);
  }
}

function bs(e, t) {
  try {
    e.prototype = t.prototype = t.prototype || {}, ys(e, `__sentry_original__`, t);
  } catch {}
}

function xs(e) {
  return e.__sentry_original__;
}

function Ss(e) {
  if (ns(e)) return {
    message: e.message,
    name: e.name,
    stack: e.stack,
    ...Cs(e)
  };
  if (ps(e)) {
    let {
      type: t,
      target: n,
      currentTarget: r,
      detail: i
    } = e;
    return {
      type: t,
      target: n,
      currentTarget: r,
      ...(i ? {
        detail: i
      } : {}),
      ...Cs(e)
    };
  }
  return e;
}

function Cs(e) {
  return fs(e) ? Object.fromEntries(Object.entries(e)) : {};
}

function tee(e) {
  let t = Object.keys(Ss(e));
  return t.sort(), t[0] ? t.join(`, `) : `[object has no keys]`;
}

var ws;
function Ts(e) {
  if (ws !== void 0) return ws ? ws(e) : e();
  let t = Symbol.for(`__SENTRY_SAFE_RANDOM_ID_WRAPPER__`),
    n = _o;
  return t in n && typeof n[t] == `function` ? (ws = n[t], ws(e)) : (ws = null, e());
}

function Es() {
  return Ts(() => Math.random());
}

function Ds() {
  return Ts(() => Date.now());
}

var Os = Symbol.for(`sentry.skipNormalization`);
var ks = Symbol.for(`sentry.overrideNormalizationDepth`);
function nee(e) {
  return !!e[Os];
}

function As(e) {
  let t = e[ks];
  return typeof t == `number` ? t : void 0;
}

var js;
function Ms(e) {
  js = e;
}

function Ns(e, t = 100, n = 1 / 0) {
  try {
    return Fs(``, e, t, n);
  } catch (e) {
    return {
      ERROR: `**non-serializable** (${e})`
    };
  }
}

function Ps(e, t = 3, n = 102400) {
  let r = Ns(e, t);
  return zs(r) > n ? Ps(e, t - 1, n) : r;
}

function Fs(e, t, n = 1 / 0, r = 1 / 0, i = Bs()) {
  let [a, o] = i;
  if (t == null || [`boolean`, `string`].includes(typeof t) || typeof t == `number` && Number.isFinite(t)) return t;
  let s = Is(e, t);
  if (!s.startsWith(`[object `)) return s;
  if (nee(t)) return t;
  let c = As(t),
    l = c === void 0 ? n : c;
  if (l === 0) return s.replace(`object `, ``);
  if (a(t)) return `[Circular ~]`;
  let u = t;
  if (u && typeof u.toJSON == `function`) try {
    return Fs(``, u.toJSON(), l - 1, r, i);
  } catch {}
  let d = Array.isArray(t) ? [] : {},
    f = 0,
    p = Ss(t);
  for (let e in p) if (Object.prototype.hasOwnProperty.call(p, e)) {
    if (f >= r) {
      d[e] = `[MaxProperties ~]`;
      break;
    }
    d[e] = Fs(e, p[e], l - 1, r, i), f++;
  }
  return o(t), d;
}

function Is(e, t) {
  try {
    if (js) {
      let e = js(t);
      if (e) return e;
    }
    return typeof globalThis < `u` && t === globalThis ? `[Global]` : typeof t == `number` && !Number.isFinite(t) ? `[${t}]` : typeof t == `function` ? `[Function: ${Ho(t)}]` : typeof t == `symbol` ? `[${String(t)}]` : typeof t == `bigint` ? `[BigInt: ${String(t)}]` : `[object ${Ls(t)}]`;
  } catch (e) {
    return `**non-serializable** (${e})`;
  }
}

function Ls(e) {
  let t = Object.getPrototypeOf(e);
  return t?.constructor ? t.constructor.name : `null prototype`;
}

function Rs(e) {
  return ~-encodeURI(e).split(/%..|./).length;
}

function zs(e) {
  return Rs(JSON.stringify(e));
}

function Bs() {
  let e = new WeakSet();
  function t(t) {
    return e.has(t) ? true : (e.add(t), false);
  }
  function n(t) {
    e.delete(t);
  }
  return [t, n];
}

function Vs(e, t = 0) {
  return typeof e != `string` || t === 0 || e.length <= t ? e : `${e.slice(0, t)}...`;
}

function Hs(e, t) {
  if (!Array.isArray(e)) return ``;
  let n = [];
  for (let t = 0; t < e.length; t++) {
    let r = e[t];
    us(r) ? n.push(String(r)) : r instanceof Error ? n.push(r.message ? `${r.name}: ${r.message}` : r.name) : n.push(Is(void 0, r));
  }
  return n.join(t);
}

function Us(e, t, n = false) {
  return cs(e) ? ms(t) ? t.test(e) : cs(t) ? n ? e === t : e.includes(t) : typeof t == `function` && t(e) : false;
}

function Ws(e, t = [], n = false) {
  for (let r of t) if (Us(e, r, n)) return true;
  return false;
}

function Gs() {
  let e = _o;
  return e.crypto || e.msCrypto;
}

var Ks;
function ree() {
  return Es() * 16;
}

function qs(e = Gs()) {
  try {
    if (e?.randomUUID) return Ts(() => e.randomUUID()).replace(/-/g, ``);
  } catch {}
  return Ks ||= `10000000100040008000100000000000`, Ks.replace(/[018]/g, e => (e ^ (ree() & 15) >> e / 4).toString(16));
}

function Js(e) {
  return e.exception?.values?.[0];
}

function Ys(e) {
  let {
    message: t,
    event_id: n
  } = e;
  if (t) return t;
  let r = Js(e);
  return r ? r.type && r.value ? `${r.type}: ${r.value}` : r.type || r.value || n || `<unknown>` : n || `<unknown>`;
}

function Xs(e, t, n) {
  let r = e.exception = e.exception || {},
    i = r.values = r.values || [],
    a = i[0] = i[0] || {};
  a.value ||= t || ``, a.type ||= n || `Error`;
}

function Zs(e, t) {
  let n = Js(e);
  if (!n) return;
  let r = {
      type: `generic`,
      handled: true
    },
    i = n.mechanism;
  if (n.mechanism = {
    ...r,
    ...i,
    ...t
  }, t && `data` in t) {
    let e = {
      ...i?.data,
      ...t.data
    };
    n.mechanism.data = e;
  }
}

function Qs(e) {
  if ($s(e)) return true;
  try {
    ys(e, `__sentry_captured__`, true);
  } catch {}
  return false;
}

function $s(e) {
  try {
    return e.__sentry_captured__;
  } catch {}
}

var ec = 1e3;
function tc() {
  return Ds() / ec;
}

function nc() {
  let {
    performance: e
  } = _o;
  if (!e?.now || !e.timeOrigin) return tc;
  let t = e.timeOrigin;
  return () => (t + Ts(() => e.now())) / ec;
}

var rc;
function ic() {
  return (rc ??= nc())();
}

function ac(e) {
  let t = ic(),
    n = {
      sid: qs(),
      init: true,
      timestamp: t,
      started: t,
      duration: 0,
      status: `ok`,
      errors: 0,
      ignoreDuration: false,
      toJSON: () => cc(n)
    };
  return e && oc(n, e), n;
}

function oc(e, t = {}) {
  if (t.user && (!e.ipAddress && t.user.ip_address && (e.ipAddress = t.user.ip_address), !e.did && !t.did && (e.did = t.user.id || t.user.email || t.user.username)), e.timestamp = t.timestamp || ic(), t.abnormal_mechanism && (e.abnormal_mechanism = t.abnormal_mechanism), t.ignoreDuration && (e.ignoreDuration = t.ignoreDuration), t.sid && (e.sid = t.sid.length === 32 ? t.sid : qs()), t.init !== void 0 && (e.init = t.init), !e.did && t.did && (e.did = `${t.did}`), typeof t.started == `number` && (e.started = t.started), e.ignoreDuration) e.duration = void 0;else if (typeof t.duration == `number`) e.duration = t.duration;else {
    let t = e.timestamp - e.started;
    e.duration = t >= 0 ? t : 0;
  }
  t.release && (e.release = t.release), t.environment && (e.environment = t.environment), !e.ipAddress && t.ipAddress && (e.ipAddress = t.ipAddress), !e.userAgent && t.userAgent && (e.userAgent = t.userAgent), typeof t.errors == `number` && (e.errors = t.errors), t.status && (e.status = t.status);
}

function sc(e, t) {
  let n = {};
  t ? n = {
    status: t
  } : e.status === `ok` && (n = {
    status: `exited`
  }), oc(e, n);
}

function cc(e) {
  return {
    sid: `${e.sid}`,
    init: e.init,
    started: new Date(e.started * 1e3).toISOString(),
    timestamp: new Date(e.timestamp * 1e3).toISOString(),
    status: e.status,
    errors: e.errors,
    did: typeof e.did == `number` || typeof e.did == `string` ? `${e.did}` : void 0,
    duration: e.duration,
    abnormal_mechanism: e.abnormal_mechanism,
    attrs: {
      release: e.release,
      environment: e.environment,
      ip_address: e.ipAddress,
      user_agent: e.userAgent
    }
  };
}

function lc(e, t, n = 2) {
  if (!t || typeof t != `object` || n <= 0) return t;
  if (e && Object.keys(t).length === 0) return e;
  let r = {
    ...e
  };
  for (let e in t) Object.prototype.hasOwnProperty.call(t, e) && (r[e] = lc(r[e], t[e], n - 1));
  return r;
}

function uc() {
  return qs();
}

function dc() {
  return qs().substring(16);
}

function fc(e) {
  try {
    let t = _o.WeakRef;
    if (typeof t == `function`) return new t(e);
  } catch {}
  return e;
}

function pc(e) {
  if (e) {
    if (typeof e == `object` && `deref` in e && typeof e.deref == `function`) try {
      return e.deref();
    } catch {
      return;
    }
    return e;
  }
}

var mc = `_sentrySpan`;
function hc(e, t) {
  t ? ys(e, mc, fc(t)) : delete e[mc];
}

function gc(e) {
  return pc(e[mc]);
}

var _c = 100;
var vc = class e {
  constructor() {
    this._notifyingListeners = false, this._scopeListeners = [], this._eventProcessors = [], this._breadcrumbs = [], this._attachments = [], this._user = {}, this._tags = {}, this._attributes = {}, this._extra = {}, this._contexts = {}, this._sdkProcessingMetadata = {}, this._propagationContext = {
      traceId: uc(),
      sampleRand: Es()
    };
  }
  clone() {
    let t = new e();
    return t._breadcrumbs = [...this._breadcrumbs], t._tags = {
      ...this._tags
    }, t._attributes = {
      ...this._attributes
    }, t._extra = {
      ...this._extra
    }, t._contexts = {
      ...this._contexts
    }, this._contexts.flags && (t._contexts.flags = {
      values: [...this._contexts.flags.values]
    }), t._user = this._user, t._level = this._level, t._session = this._session, t._transactionName = this._transactionName, t._fingerprint = this._fingerprint, t._eventProcessors = [...this._eventProcessors], t._attachments = [...this._attachments], t._sdkProcessingMetadata = {
      ...this._sdkProcessingMetadata
    }, t._propagationContext = {
      ...this._propagationContext
    }, t._client = this._client, t._lastEventId = this._lastEventId, t._conversationId = this._conversationId, hc(t, gc(this)), t;
  }
  setClient(e) {
    this._client = e;
  }
  setLastEventId(e) {
    this._lastEventId = e;
  }
  getClient() {
    return this._client;
  }
  lastEventId() {
    return this._lastEventId;
  }
  addScopeListener(e) {
    this._scopeListeners.push(e);
  }
  addEventProcessor(e) {
    return this._eventProcessors.push(e), this;
  }
  setUser(e) {
    return this._user = e || {
      email: void 0,
      id: void 0,
      ip_address: void 0,
      username: void 0
    }, this._session && oc(this._session, {
      user: e
    }), this._notifyScopeListeners(), this;
  }
  getUser() {
    return this._user;
  }
  setConversationId(e) {
    return this._conversationId = e || void 0, this._notifyScopeListeners(), this;
  }
  setTags(e) {
    return this._tags = {
      ...this._tags,
      ...e
    }, this._notifyScopeListeners(), this;
  }
  setTag(e, t) {
    return this.setTags({
      [e]: t
    });
  }
  setAttributes(e) {
    return this._attributes = {
      ...this._attributes,
      ...e
    }, this._notifyScopeListeners(), this;
  }
  setAttribute(e, t) {
    return this.setAttributes({
      [e]: t
    });
  }
  removeAttribute(e) {
    return e in this._attributes && (delete this._attributes[e], this._notifyScopeListeners()), this;
  }
  setExtras(e) {
    return this._extra = {
      ...this._extra,
      ...e
    }, this._notifyScopeListeners(), this;
  }
  setExtra(e, t) {
    return this._extra = {
      ...this._extra,
      [e]: t
    }, this._notifyScopeListeners(), this;
  }
  setFingerprint(e) {
    return this._fingerprint = e, this._notifyScopeListeners(), this;
  }
  setLevel(e) {
    return this._level = e, this._notifyScopeListeners(), this;
  }
  setTransactionName(e) {
    return this._transactionName = e, this._notifyScopeListeners(), this;
  }
  setContext(e, t) {
    return t === null ? delete this._contexts[e] : this._contexts[e] = t, this._notifyScopeListeners(), this;
  }
  setSession(e) {
    return e ? this._session = e : delete this._session, this._notifyScopeListeners(), this;
  }
  getSession() {
    return this._session;
  }
  update(t) {
    if (!t) return this;
    let n = typeof t == `function` ? t(this) : t,
      {
        tags: r,
        attributes: i,
        extra: a,
        user: o,
        contexts: s,
        level: c,
        fingerprint: l = [],
        propagationContext: u,
        conversationId: d
      } = (n instanceof e ? n.getScopeData() : ds(n) ? t : void 0) || {};
    return this._tags = {
      ...this._tags,
      ...r
    }, this._attributes = {
      ...this._attributes,
      ...i
    }, this._extra = {
      ...this._extra,
      ...a
    }, this._contexts = {
      ...this._contexts,
      ...s
    }, o && Object.keys(o).length && (this._user = o), c && (this._level = c), l.length && (this._fingerprint = l), u && (this._propagationContext = u), d && (this._conversationId = d), this;
  }
  clear() {
    return this._breadcrumbs = [], this._tags = {}, this._attributes = {}, this._extra = {}, this._user = {}, this._contexts = {}, this._level = void 0, this._transactionName = void 0, this._fingerprint = void 0, this._session = void 0, this._conversationId = void 0, hc(this, void 0), this._attachments = [], this.setPropagationContext({
      traceId: uc(),
      sampleRand: Es()
    }), this._notifyScopeListeners(), this;
  }
  addBreadcrumb(e, t) {
    let n = typeof t == `number` ? t : _c;
    if (n <= 0) return this;
    let r = {
      timestamp: tc(),
      ...e,
      message: e.message ? Vs(e.message, 2048) : e.message
    };
    return this._breadcrumbs.push(r), this._breadcrumbs.length > n && (this._breadcrumbs = this._breadcrumbs.slice(-n), this._client?.recordDroppedEvent(`buffer_overflow`, `log_item`)), this._notifyScopeListeners(), this;
  }
  getLastBreadcrumb() {
    return this._breadcrumbs[this._breadcrumbs.length - 1];
  }
  clearBreadcrumbs() {
    return this._breadcrumbs = [], this._notifyScopeListeners(), this;
  }
  addAttachment(e) {
    return this._attachments.push(e), this;
  }
  clearAttachments() {
    return this._attachments = [], this;
  }
  getScopeData() {
    return {
      breadcrumbs: this._breadcrumbs,
      attachments: this._attachments,
      contexts: this._contexts,
      tags: this._tags,
      attributes: this._attributes,
      extra: this._extra,
      user: this._user,
      level: this._level,
      fingerprint: this._fingerprint || [],
      eventProcessors: this._eventProcessors,
      propagationContext: this._propagationContext,
      sdkProcessingMetadata: this._sdkProcessingMetadata,
      transactionName: this._transactionName,
      span: gc(this),
      conversationId: this._conversationId
    };
  }
  setSDKProcessingMetadata(e) {
    return this._sdkProcessingMetadata = lc(this._sdkProcessingMetadata, e, 2), this;
  }
  setPropagationContext(e) {
    return this._propagationContext = e, this;
  }
  getPropagationContext() {
    return this._propagationContext;
  }
  captureException(e, t) {
    let n = t?.event_id || qs();
    if (!this._client) return go && No.warn(`No client configured on scope - will not capture exception!`), n;
    let r = Error(`Sentry syntheticException`);
    return this._client.captureException(e, {
      originalException: e,
      syntheticException: r,
      ...t,
      event_id: n
    }, this), n;
  }
  captureMessage(e, t, n) {
    let r = n?.event_id || qs();
    if (!this._client) return go && No.warn(`No client configured on scope - will not capture message!`), r;
    let i = n?.syntheticException ?? Error(e);
    return this._client.captureMessage(e, t, {
      originalException: e,
      syntheticException: i,
      ...n,
      event_id: r
    }, this), r;
  }
  captureEvent(e, t) {
    let n = e.event_id || t?.event_id || qs();
    return this._client ? (this._client.captureEvent(e, {
      ...t,
      event_id: n
    }, this), n) : (go && No.warn(`No client configured on scope - will not capture event!`), n);
  }
  _notifyScopeListeners() {
    this._notifyingListeners ||= (this._notifyingListeners = true, this._scopeListeners.forEach(e => {
      e(this);
    }), false);
  }
};
function yc() {
  return xo(`defaultCurrentScope`, () => new vc());
}

function bc() {
  return xo(`defaultIsolationScope`, () => new vc());
}

var xc = e => e instanceof Promise && !e[Sc];
var Sc = Symbol(`chained PromiseLike`);
var Cc = (e, t, n) => {
  let r = e.then(e => (t(e), e), e => {
    throw n(e), e;
  });
  return xc(r) && xc(e) ? r : wc(e, r);
};
var wc = (e, t) => {
  if (!t) return e;
  let n = false;
  for (let r in e) {
    if (r in t) continue;
    n = true;
    let i = e[r];
    typeof i == `function` ? Object.defineProperty(t, r, {
      value: (...t) => i.apply(e, t),
      enumerable: true,
      configurable: true,
      writable: true
    }) : t[r] = i;
  }
  return n && Object.assign(t, {
    [Sc]: true
  }), t;
};
var Tc = class {
  constructor(e, t) {
    let n;
    n = e || new vc();
    let r;
    r = t || new vc(), this._stack = [{
      scope: n
    }], this._isolationScope = r;
  }
  withScope(e) {
    let t = this._pushScope(),
      n;
    try {
      n = e(t);
    } catch (e) {
      throw this._popScope(), e;
    }
    return hs(n) ? Cc(n, () => this._popScope(), () => this._popScope()) : (this._popScope(), n);
  }
  getClient() {
    return this.getStackTop().client;
  }
  getScope() {
    return this.getStackTop().scope;
  }
  getIsolationScope() {
    return this._isolationScope;
  }
  getStackTop() {
    return this._stack[this._stack.length - 1];
  }
  _pushScope() {
    let e = this.getScope().clone();
    return this._stack.push({
      client: this.getClient(),
      scope: e
    }), e;
  }
  _popScope() {
    return this._stack.length <= 1 ? false : !!this._stack.pop();
  }
};
function Ec() {
  let e = bo(yo());
  return e.stack = e.stack || new Tc(yc(), bc());
}

function Dc(e) {
  return Ec().withScope(e);
}

function Oc(e, t) {
  let n = Ec();
  return n.withScope(() => (n.getStackTop().scope = e, t(e)));
}

function kc(e) {
  return Ec().withScope(() => e(Ec().getIsolationScope()));
}

function Ac() {
  return {
    withIsolationScope: kc,
    withScope: Dc,
    withSetScope: Oc,
    withSetIsolationScope: (e, t) => kc(t),
    getCurrentScope: () => Ec().getScope(),
    getIsolationScope: () => Ec().getIsolationScope()
  };
}

function jc(e) {
  let t = bo(e);
  return t.acs ? t.acs : Ac();
}

function Mc(e) {
  return typeof e == `object` && !!e && !Array.isArray(e) && Object.keys(e).includes(`value`);
}

function Nc(e, t) {
  let {
      value: n,
      unit: r
    } = Mc(e) ? e : {
      value: e,
      unit: void 0
    },
    i = Fc(n),
    a = r && typeof r == `string` ? {
      unit: r
    } : {};
  if (i) return {
    ...i,
    ...a
  };
  if (!t || t === `skip-undefined` && n === void 0) return;
  let o = ``;
  try {
    o = JSON.stringify(n) ?? ``;
  } catch {}
  return {
    value: o,
    type: `string`,
    ...a
  };
}

function Pc(e, t = false) {
  let n = {};
  for (let [r, i] of Object.entries(e ?? {})) {
    let e = Nc(i, t);
    e && (n[r] = e);
  }
  return n;
}

function Fc(e) {
  if (Array.isArray(e)) return {
    value: e,
    type: `array`
  };
  let t = typeof e == `string` ? `string` : typeof e == `boolean` ? `boolean` : typeof e == `number` && !Number.isNaN(e) ? Number.isInteger(e) ? `integer` : `double` : null;
  if (t) return {
    value: e,
    type: t
  };
}

function Ic() {
  return jc(yo()).getCurrentScope();
}

function Lc() {
  return jc(yo()).getIsolationScope();
}

function iee() {
  return xo(`globalScope`, () => new vc());
}

function Rc(...e) {
  let t = jc(yo());
  if (e.length === 2) {
    let [n, r] = e;
    return n ? t.withSetScope(n, r) : t.withScope(r);
  }
  return t.withScope(e[0]);
}

function zc() {
  return Ic().getClient();
}

function Bc(e) {
  let {
      traceId: t,
      parentSpanId: n,
      propagationSpanId: r
    } = e.getPropagationContext(),
    i = {
      trace_id: t,
      span_id: r || dc()
    };
  return n && (i.parent_span_id = n), i;
}

var Vc = `sentry.op`;
var Hc = `sentry.origin`;
var Uc = `sentry.profile_id`;
var Wc = `sentry.exclusive_time`;
var Gc = `gen_ai.conversation.id`;
var Kc = `_sentryScope`;
var qc = `_sentryIsolationScope`;
function Jc(e) {
  let t = e;
  return {
    scope: t[Kc],
    isolationScope: pc(t[qc])
  };
}

function Yc(e) {
  let t = Xc(e);
  if (!t) return;
  let n = Object.entries(t).reduce((e, [t, n]) => {
    if (t.startsWith(`sentry-`)) {
      let r = t.slice(7);
      e[r] = n;
    }
    return e;
  }, {});
  if (Object.keys(n).length > 0) return n;
}

function Xc(e) {
  if (e && (cs(e) || Array.isArray(e))) return Array.isArray(e) ? e.reduce((e, t) => {
    let n = Zc(t);
    return Object.entries(n).forEach(([t, n]) => {
      e[t] = n;
    }), e;
  }, {}) : Zc(e);
}

function Zc(e) {
  return e.split(`,`).map(e => {
    let t = e.indexOf(`=`);
    return t === -1 ? [] : [e.slice(0, t), e.slice(t + 1)].map(e => {
      try {
        return decodeURIComponent(e.trim());
      } catch {
        return;
      }
    });
  }).reduce((e, [t, n]) => (t && n && (e[t] = n), e), {});
}

var Qc = /^o(\d+)\./;
var $c = /^(?:(\w+):)\/\/(?:(\w+)(?::(\w+)?)?@)((?:\[[:.%\w]+\]|[\w.-]+))(?::(\d+))?\/(.+)/;
function el(e) {
  return e === `http` || e === `https`;
}

function tl(e, t = false) {
  let {
    host: n,
    path: r,
    pass: i,
    port: a,
    projectId: o,
    protocol: s,
    publicKey: c
  } = e;
  return `${s}://${c}${t && i ? `:${i}` : ``}@${n}${a ? `:${a}` : ``}/${r && `${r}/`}${o}`;
}

function nl(e) {
  let t = $c.exec(e);
  if (!t) {
    To(() => {
      console.error(`Invalid Sentry Dsn: ${e}`);
    });
    return;
  }
  let [n, r, i = ``, a = ``, o = ``, s = ``] = t.slice(1),
    c = ``,
    l = s,
    u = l.split(`/`);
  if (u.length > 1 && (c = u.slice(0, -1).join(`/`), l = u.pop()), l) {
    let e = l.match(/^\d+/);
    e && (l = e[0]);
  }
  return rl({
    host: a,
    pass: i,
    path: c,
    projectId: l,
    port: o,
    protocol: n,
    publicKey: r
  });
}

function rl(e) {
  return {
    protocol: e.protocol,
    publicKey: e.publicKey || ``,
    pass: e.pass || ``,
    host: e.host,
    port: e.port || ``,
    path: e.path || ``,
    projectId: e.projectId
  };
}

function il(e) {
  if (!go) return true;
  let {
    port: t,
    projectId: n,
    protocol: r
  } = e;
  return [`protocol`, `publicKey`, `host`, `projectId`].find(t => !e[t] && (No.error(`Invalid Sentry Dsn: ${t} missing`), true)) ? false : n.match(/^\d+$/) ? el(r) ? t && isNaN(parseInt(t, 10)) ? (No.error(`Invalid Sentry Dsn: Invalid port ${t}`), false) : true : (No.error(`Invalid Sentry Dsn: Invalid protocol ${r}`), false) : (No.error(`Invalid Sentry Dsn: Invalid projectId ${n}`), false);
}

function al(e) {
  return e.match(Qc)?.[1];
}

function ol(e) {
  let t = e.getOptions(),
    {
      host: n
    } = e.getDsn() || {},
    r;
  return t.orgId ? r = String(t.orgId) : n && (r = al(n)), r;
}

function sl(e) {
  let t = typeof e == `string` ? nl(e) : rl(e);
  if (t && il(t)) return t;
}

function cl(e) {
  if (typeof e == `boolean`) return Number(e);
  let t = typeof e == `string` ? parseFloat(e) : e;
  if (!(typeof t != `number` || isNaN(t) || t < 0 || t > 1)) return t;
}

var ll = false;
function ul(e) {
  let {
      spanId: t,
      traceId: n,
      isRemote: r
    } = e.spanContext(),
    i = r ? t : ml(e).parent_span_id,
    a = Jc(e).scope;
  return {
    parent_span_id: i,
    span_id: r ? a?.getPropagationContext().propagationSpanId || dc() : t,
    trace_id: n
  };
}

function dl(e) {
  if (e && e.length > 0) return e.map(({
    context: {
      spanId: e,
      traceId: t,
      traceFlags: n,
      ...r
    },
    attributes: i
  }) => ({
    span_id: e,
    trace_id: t,
    sampled: n === 1,
    attributes: i,
    ...r
  }));
}

function fl(e) {
  return typeof e == `number` ? pl(e) : Array.isArray(e) ? e[0] + e[1] / 1e9 : e instanceof Date ? pl(e.getTime()) : ic();
}

function pl(e) {
  return e > 9999999999 ? e / 1e3 : e;
}

function ml(e) {
  if (vl(e)) return e.getSpanJSON();
  let {
    spanId: t,
    traceId: n
  } = e.spanContext();
  if (_l(e)) {
    let {
      attributes: r,
      startTime: i,
      name: a,
      endTime: o,
      status: s,
      links: c
    } = e;
    return {
      span_id: t,
      trace_id: n,
      data: r,
      description: a,
      parent_span_id: hl(e),
      start_timestamp: fl(i),
      timestamp: fl(o) || void 0,
      status: bl(s),
      op: r[Vc],
      origin: r[Hc],
      links: dl(c)
    };
  }
  return {
    span_id: t,
    trace_id: n,
    start_timestamp: 0,
    data: {}
  };
}

function hl(e) {
  return `parentSpanId` in e ? e.parentSpanId : `parentSpanContext` in e ? e.parentSpanContext?.spanId : void 0;
}

function gl(e) {
  return {
    ...e,
    attributes: Pc(e.attributes),
    links: e.links?.map(e => ({
      ...e,
      attributes: Pc(e.attributes)
    }))
  };
}

function _l(e) {
  let t = e;
  return !!t.attributes && !!t.startTime && !!t.name && !!t.endTime && !!t.status;
}

function vl(e) {
  return typeof e.getSpanJSON == `function`;
}

function yl(e) {
  let {
    traceFlags: t
  } = e.spanContext();
  return t === 1;
}

function bl(e) {
  if (e && e.code !== 0) return e.code === 1 ? `ok` : e.message || `internal_error`;
}

var xl = `_sentryRootSpan`;
var Sl = Cl;
function Cl(e) {
  return e[xl] || e;
}

function wl() {
  ll ||= (To(() => {
    console.warn("[Sentry] Returning null from `beforeSendSpan` is disallowed. To drop certain spans, configure the respective integrations directly or use `ignoreSpans`.");
  }), true);
}

function Tl(e) {
  if (typeof __SENTRY_TRACING__ == `boolean` && !__SENTRY_TRACING__) return false;
  let t = e || zc()?.getOptions();
  return !!t && (t.tracesSampleRate != null || !!t.tracesSampler);
}

function El(e) {
  No.log(`Ignoring span ${e.op} - ${e.description} because it matches \`ignoreSpans\`.`);
}

function Dl(e, t) {
  if (!t?.length) return false;
  for (let n of t) {
    if (Al(n)) {
      if (e.description && Us(e.description, n)) return go && El(e), true;
      continue;
    }
    let t = !!n.attributes && Object.keys(n.attributes).length > 0;
    if (!n.name && !n.op && !t) continue;
    let r = !n.name || e.description && Us(e.description, n.name),
      i = !n.op || e.op && Us(e.op, n.op),
      a = !n.attributes || Object.entries(n.attributes).every(([t, n]) => Ol(e.attributes?.[t], n));
    if (r && i && a) return go && El(e), true;
  }
  return false;
}

function Ol(e, t) {
  return typeof e == `string` && (typeof t == `string` || t instanceof RegExp) ? Us(e, t) : Array.isArray(e) && Array.isArray(t) ? e.length === t.length && e.every((e, n) => e === t[n]) : e === t;
}

function kl(e, t) {
  let n = t.parent_span_id,
    r = t.span_id;
  if (n) for (let t of e) t.parent_span_id === r && (t.parent_span_id = n);
}

function Al(e) {
  return typeof e == `string` || e instanceof RegExp;
}

var jl = Symbol.for(`sentry.nonRecordingSpan`);
function Ml(e) {
  return !!e && e[jl] === true;
}

var Nl = `production`;
var Pl = `_frozenDsc`;
function Fl(e, t) {
  let n = t.getOptions(),
    {
      publicKey: r
    } = t.getDsn() || {},
    i = {
      environment: n.environment || `production`,
      release: n.release,
      public_key: r,
      trace_id: e,
      org_id: ol(t)
    };
  return t.emit(`createDsc`, i), i;
}

function Il(e, t) {
  let n = t.getPropagationContext();
  return n.dsc || Fl(n.traceId, e);
}

function aee(e) {
  let t = zc();
  if (!t) return {};
  let n = Sl(e),
    r = ml(n),
    i = r.data,
    a = n.spanContext().traceState,
    o = a?.get(`sentry.sample_rate`) ?? i[`sentry.sample_rate`] ?? i[`sentry.previous_trace_sample_rate`];
  function s(e) {
    return (typeof o == `number` || typeof o == `string`) && (e.sample_rate = `${o}`), e;
  }
  let c = n[Pl];
  if (c) return s(c);
  let l = Ml(n),
    u = l && n.dropReason === `ignored`;
  if (l && (!Tl(t.getOptions()) || u)) {
    let e = Jc(n).scope;
    if (e) {
      let n = {
        ...Il(t, e)
      };
      return u && (n.sampled = `false`), s(n);
    }
  }
  let d = a?.get(`sentry.dsc`),
    f = d && Yc(d);
  if (f) return s(f);
  let p = Fl(e.spanContext().traceId, t),
    m = i[`sentry.source`] ?? i[`sentry.segment.name.source`],
    h = r.description;
  return m !== `url` && h && (p.transaction = h), Tl() && (p.sampled = String(yl(n)), p.sample_rand = a?.get(`sentry.sample_rand`) ?? Jc(n).scope?.getPropagationContext().sampleRand.toString()), s(p), t.emit(`createDsc`, p, n), p;
}

function B(e) {
  return !!e && typeof e == `function` && `_streamed` in e && !!e._streamed;
}

function V(e, t = []) {
  return [e, t];
}

function Ll(e, t) {
  let [n, r] = e;
  return [n, [...r, t]];
}

function Rl(e, t) {
  let n = e[1];
  for (let e of n) if (t(e, e[0].type)) return true;
  return false;
}

function zl(e, t) {
  return Rl(e, (e, n) => t.includes(n));
}

function H(e) {
  let t = bo(_o);
  return t.encodePolyfill ? t.encodePolyfill(e) : new TextEncoder().encode(e);
}

function U(e) {
  let [t, n] = e,
    r = JSON.stringify(t);
  function i(e) {
    typeof r == `string` ? r = typeof e == `string` ? r + e : [H(r), e] : r.push(typeof e == `string` ? H(e) : e);
  }
  for (let e of n) {
    let [t, n] = e;
    if (i(`
${JSON.stringify(t)}
`), typeof n == `string` || n instanceof Uint8Array) i(n);else {
      let e;
      try {
        e = JSON.stringify(n);
      } catch {
        e = JSON.stringify(Ns(n));
      }
      i(e);
    }
  }
  return typeof r == `string` ? r : Bl(r);
}

function Bl(e) {
  let t = e.reduce((e, t) => e + t.length, 0),
    n = new Uint8Array(t),
    r = 0;
  for (let t of e) n.set(t, r), r += t.length;
  return n;
}

function Vl(e) {
  let t = typeof e.data == `string` ? H(e.data) : e.data;
  return [{
    type: `attachment`,
    length: t.length,
    filename: e.filename,
    content_type: e.contentType,
    attachment_type: e.attachmentType
  }, t];
}

var Hl = {
  sessions: `session`,
  event: `error`,
  client_report: `internal`,
  user_report: `default`,
  profile_chunk: `profile`,
  replay_event: `replay`,
  replay_recording: `replay`,
  check_in: `monitor`,
  raw_security: `security`,
  log: `log_item`,
  trace_metric: `metric`
};
function Ul(e) {
  return e in Hl;
}

function Wl(e) {
  return Ul(e) ? Hl[e] : e;
}

function Gl(e) {
  if (!e?.sdk) return;
  let {
    name: t,
    version: n
  } = e.sdk;
  return {
    name: t,
    version: n
  };
}

function Kl(e, t, n, r) {
  let i = e.sdkProcessingMetadata?.dynamicSamplingContext;
  return {
    event_id: e.event_id,
    sent_at: new Date(Ds()).toISOString(),
    ...(t && {
      sdk: t
    }),
    ...(!!n && r && {
      dsn: tl(r)
    }),
    ...(i && {
      trace: i
    })
  };
}

function ql(e, t) {
  if (!t) return e;
  let n = e.sdk || {};
  return e.sdk = {
    ...n,
    name: n.name || t.name,
    version: n.version || t.version,
    integrations: [...(e.sdk?.integrations || []), ...(t.integrations || [])],
    packages: [...(e.sdk?.packages || []), ...(t.packages || [])],
    settings: e.sdk?.settings || t.settings ? {
      ...e.sdk?.settings,
      ...t.settings
    } : void 0
  }, e;
}

function Jl(e, t, n, r) {
  let i = Gl(n);
  return V({
    sent_at: new Date(Ds()).toISOString(),
    ...(i && {
      sdk: i
    }),
    ...(!!r && t && {
      dsn: tl(t)
    })
  }, [`aggregates` in e ? [{
    type: `sessions`
  }, e] : [{
    type: `session`
  }, e.toJSON()]]);
}

function Yl(e, t, n, r) {
  let i = Gl(n),
    a = e.type && e.type !== `replay_event` ? e.type : `event`;
  ql(e, n?.sdk);
  let o = Kl(e, i, r, t);
  return delete e.sdkProcessingMetadata, V(o, [[{
    type: a
  }, e]]);
}

function Xl(e) {
  return e.getOptions().traceLifecycle === `stream`;
}

function Zl(e, t) {
  let {
    fingerprint: n,
    span: r,
    breadcrumbs: i,
    sdkProcessingMetadata: a
  } = t;
  tu(e, t), r && iu(e, r), au(e, n), nu(e, i), ru(e, a);
}

function Ql(e, t) {
  let {
    extra: n,
    tags: r,
    attributes: i,
    user: a,
    contexts: o,
    level: s,
    sdkProcessingMetadata: c,
    breadcrumbs: l,
    fingerprint: u,
    eventProcessors: d,
    attachments: f,
    propagationContext: p,
    transactionName: m,
    span: h
  } = t;
  $l(e, `extra`, n), $l(e, `tags`, r), $l(e, `attributes`, i), $l(e, `user`, a), $l(e, `contexts`, o), e.sdkProcessingMetadata = lc(e.sdkProcessingMetadata, c, 2), s && (e.level = s), m && (e.transactionName = m), h && (e.span = h), l.length && (e.breadcrumbs = [...e.breadcrumbs, ...l]), u.length && (e.fingerprint = [...e.fingerprint, ...u]), d.length && (e.eventProcessors = [...e.eventProcessors, ...d]), f.length && (e.attachments = [...e.attachments, ...f]), e.propagationContext = {
    ...e.propagationContext,
    ...p
  };
}

function $l(e, t, n) {
  e[t] = lc(e[t], n, 1);
}

function eu(e, t) {
  let n = iee().getScopeData();
  return e && Ql(n, e.getScopeData()), t && Ql(n, t.getScopeData()), n;
}

function tu(e, t) {
  let {
    extra: n,
    tags: r,
    user: i,
    contexts: a,
    level: o,
    transactionName: s
  } = t;
  Object.keys(n).length && (e.extra = {
    ...n,
    ...e.extra
  }), Object.keys(r).length && (e.tags = {
    ...r,
    ...e.tags
  }), Object.keys(i).length && (e.user = {
    ...i,
    ...e.user
  }), Object.keys(a).length && (e.contexts = {
    ...a,
    ...e.contexts
  }), o && (e.level = o), s && e.type !== `transaction` && (e.transaction = s);
}

function nu(e, t) {
  let n = [...(e.breadcrumbs || []), ...t];
  e.breadcrumbs = n.length ? n : void 0;
}

function ru(e, t) {
  e.sdkProcessingMetadata = {
    ...e.sdkProcessingMetadata,
    ...t
  };
}

function iu(e, t) {
  e.contexts = {
    trace: ul(t),
    ...e.contexts
  }, e.sdkProcessingMetadata = {
    dynamicSamplingContext: aee(t),
    ...e.sdkProcessingMetadata
  };
  let n = ml(Sl(t)).description;
  n && !e.transaction && e.type === `transaction` && (e.transaction = n);
}

function au(e, t) {
  e.fingerprint = e.fingerprint ? Array.isArray(e.fingerprint) ? e.fingerprint : [e.fingerprint] : [], t && (e.fingerprint = e.fingerprint.concat(t)), e.fingerprint.length || delete e.fingerprint;
}

var ou = `user_agent.original`;
function su(e, t) {
  let n = e.attributes ??= {};
  Object.entries(t).forEach(([e, t]) => {
    t != null && !(e in n) && (n[e] = t);
  });
}

var cu = 0;
var lu = 1;
var uu = 2;
function du(e) {
  return new pu(t => {
    t(e);
  });
}

function fu(e) {
  return new pu((t, n) => {
    n(e);
  });
}

var pu = class e {
  constructor(e) {
    this._state = cu, this._handlers = [], this._runExecutor(e);
  }
  then(t, n) {
    return new e((e, r) => {
      this._handlers.push([false, n => {
        if (!t) e(n);else try {
          e(t(n));
        } catch (e) {
          r(e);
        }
      }, t => {
        if (!n) r(t);else try {
          e(n(t));
        } catch (e) {
          r(e);
        }
      }]), this._executeHandlers();
    });
  }
  catch(e) {
    return this.then(e => e, e);
  }
  finally(t) {
    return new e((e, n) => {
      let r, i;
      return this.then(e => {
        i = false, r = e, t && t();
      }, e => {
        i = true, r = e, t && t();
      }).then(() => {
        i ? n(r) : e(r);
      });
    });
  }
  _executeHandlers() {
    if (this._state === cu) return;
    let e = this._handlers.slice();
    this._handlers = [], e.forEach(e => {
      e[0] ||= (this._state === lu && e[1](this._value), this._state === uu && e[2](this._value), true);
    });
  }
  _runExecutor(e) {
    let t = (e, t) => {
        this._state === cu && (hs(t) ? t.then(n, r) : (this._state = e, this._value = t, this._executeHandlers()));
      },
      n = e => {
        t(lu, e);
      },
      r = e => {
        t(uu, e);
      };
    try {
      e(n, r);
    } catch (e) {
      r(e);
    }
  }
};
function mu(e, t, n, r = 0) {
  try {
    let i = hu(t, n, e, r);
    return hs(i) ? i : du(i);
  } catch (e) {
    return fu(e);
  }
}

function hu(e, t, n, r) {
  let i = n[r];
  if (!e || !i) return e;
  let a = i({
    ...e
  }, t);
  return go && a === null && No.log(`Event processor "${i.id || `?`}" dropped event`), hs(a) ? a.then(e => hu(e, t, n, r + 1)) : hu(a, t, n, r + 1);
}

var gu;
var _u;
var vu;
var yu;
function bu(e) {
  let t = _o._sentryDebugIds,
    n = _o._debugIds;
  if (!t && !n) return {};
  let r = t ? Object.keys(t) : [],
    i = n ? Object.keys(n) : [];
  if (yu && r.length === _u && i.length === vu) return yu;
  _u = r.length, vu = i.length, yu = {}, gu ||= {};
  let a = (t, n) => {
    for (let r of t) {
      let t = n[r],
        i = gu?.[r];
      if (i && yu && t) yu[i[0]] = t, gu && (gu[r] = [i[0], t]);else if (t) {
        let n = e(r);
        for (let e = n.length - 1; e >= 0; e--) {
          let i = n[e]?.filename;
          if (i && yu && gu) {
            yu[i] = t, gu[r] = [i, t];
            break;
          }
        }
      }
    }
  };
  return t && a(r, t), n && a(i, n), yu;
}

function xu(e, t, n, r, i, a) {
  let {
      normalizeDepth: o = 3,
      normalizeMaxBreadth: s = 1e3
    } = e,
    c = {
      ...t,
      event_id: t.event_id || n.event_id || qs(),
      timestamp: t.timestamp || tc()
    },
    l = n.integrations || e.integrations.map(e => e.name);
  Su(c, e), Tu(c, l), i && i.emit(`applyFrameMetadata`, t), t.type === void 0 && Cu(c, e.stackParser);
  let u = Du(r, n.captureContext);
  n.mechanism && Zs(c, n.mechanism);
  let d = i ? i.getEventProcessors() : [],
    f = eu(a, u),
    p = [...(n.attachments || []), ...f.attachments];
  p.length && (n.attachments = p), Zl(c, f);
  let m = [...d, ...f.eventProcessors];
  return (n.data && n.data.__sentry__ === true ? du(c) : mu(m, c, n)).then(e => (e && wu(e), typeof o == `number` && o > 0 ? Eu(e, o, s) : e));
}

function Su(e, t) {
  let {
    environment: n,
    release: r,
    dist: i,
    maxValueLength: a
  } = t;
  e.environment = e.environment || n || `production`, !e.release && r && (e.release = r), !e.dist && i && (e.dist = i);
  let o = e.request;
  o?.url && a && (o.url = Vs(o.url, a)), a && e.exception?.values?.forEach(e => {
    e.value &&= Vs(e.value, a);
  });
}

function Cu(e, t) {
  let n = bu(t);
  e.exception?.values?.forEach(e => {
    e.stacktrace?.frames?.forEach(e => {
      e.filename && (e.debug_id = n[e.filename]);
    });
  });
}

function wu(e) {
  let t = {};
  if (e.exception?.values?.forEach(e => {
    e.stacktrace?.frames?.forEach(e => {
      e.debug_id && (e.abs_path ? t[e.abs_path] = e.debug_id : e.filename && (t[e.filename] = e.debug_id), delete e.debug_id);
    });
  }), Object.keys(t).length === 0) return;
  e.debug_meta = e.debug_meta || {}, e.debug_meta.images = e.debug_meta.images || [];
  let n = e.debug_meta.images;
  Object.entries(t).forEach(([e, t]) => {
    n.push({
      type: `sourcemap`,
      code_file: e,
      debug_id: t
    });
  });
}

function Tu(e, t) {
  t.length > 0 && (e.sdk = e.sdk || {}, e.sdk.integrations = [...(e.sdk.integrations || []), ...t]);
}

function Eu(e, t, n) {
  if (!e) return null;
  let r = {
    ...e,
    ...(e.breadcrumbs && {
      breadcrumbs: e.breadcrumbs.map(e => ({
        ...e,
        ...(e.data && {
          data: Ns(e.data, t, n)
        })
      }))
    }),
    ...(e.user && {
      user: Ns(e.user, t, n)
    }),
    ...(e.contexts && {
      contexts: Ns(e.contexts, t, n)
    }),
    ...(e.extra && {
      extra: Ns(e.extra, t, n)
    })
  };
  return e.contexts?.trace && r.contexts && (r.contexts.trace = e.contexts.trace, e.contexts.trace.data && (r.contexts.trace.data = Ns(e.contexts.trace.data, t, n))), e.spans && (r.spans = e.spans.map(e => ({
    ...e,
    ...(e.data && {
      data: Ns(e.data, t, n)
    })
  }))), e.contexts?.flags && r.contexts && (r.contexts.flags = Ns(e.contexts.flags, 3, n)), r;
}

function Du(e, t) {
  if (!t) return e;
  let n = e ? e.clone() : new vc();
  return n.update(t), n;
}

function Ou(e) {
  if (e) return ku(e) || ju(e) ? {
    captureContext: e
  } : e;
}

function ku(e) {
  return e instanceof vc || typeof e == `function`;
}

var Au = [`user`, `level`, `extra`, `contexts`, `tags`, `fingerprint`, `propagationContext`];
function ju(e) {
  return Object.keys(e).some(e => Au.includes(e));
}

function Mu(e, t) {
  return Ic().captureException(e, Ou(t));
}

function Nu(e, t) {
  return Ic().captureEvent(e, t);
}

function Pu(e, t) {
  Lc().setContext(e, t);
}

function Fu() {
  return Lc().lastEventId();
}

function Iu(e) {
  let t = Lc(),
    {
      user: n
    } = eu(t, Ic()),
    {
      userAgent: r
    } = _o.navigator || {},
    i = ac({
      user: n,
      ...(r && {
        userAgent: r
      }),
      ...e
    }),
    a = t.getSession();
  return a?.status === `ok` && oc(a, {
    status: `exited`
  }), Lu(), t.setSession(i), i;
}

function Lu() {
  let e = Lc(),
    t = Ic().getSession() || e.getSession();
  t && sc(t), Ru(), e.setSession();
}

function Ru() {
  let e = Lc(),
    t = zc(),
    n = e.getSession();
  n && t && t.captureSession(n);
}

function zu(e = false) {
  e ? Lu() : Ru();
}

function Bu(e) {
  return typeof e == `object` && typeof e.unref == `function` && e.unref(), e;
}

function Vu(e) {
  let t = e.protocol ? `${e.protocol}:` : ``,
    n = e.port ? `:${e.port}` : ``;
  return `${t}//${e.host}${n}${e.path ? `/${e.path}` : ``}/api/`;
}

function Hu(e) {
  return `${Vu(e)}${e.projectId}/envelope/`;
}

function Uu(e, t) {
  let n = {
    sentry_version: `7`
  };
  return e.publicKey && (n.sentry_key = e.publicKey), t && (n.sentry_client = `${t.name}/${t.version}`), new URLSearchParams(n).toString();
}

function Wu(e, t, n) {
  return t || `${Hu(e)}?${Uu(e, n)}`;
}

function Gu(e, t) {
  let n = sl(e);
  if (!n) return ``;
  let r = `${Vu(n)}embed/error-page/`,
    i = `dsn=${tl(n)}`;
  for (let e in t) if (e !== `dsn` && e !== `onClose`) {
    if (e === `user`) {
      let e = t.user;
      if (!e) continue;
      e.name && (i += `&name=${encodeURIComponent(e.name)}`), e.email && (i += `&email=${encodeURIComponent(e.email)}`);
    } else i += `&${encodeURIComponent(e)}=${encodeURIComponent(t[e])}`;
  }
  return `${r}?${i}`;
}

var Ku = [];
function qu(e) {
  let t = {};
  return e.forEach(e => {
    let {
        name: n
      } = e,
      r = t[n];
    r && !r.isDefaultInstance && e.isDefaultInstance || (t[n] = e);
  }), Object.values(t);
}

function Ju(e) {
  let t = e.defaultIntegrations || [],
    n = e.integrations;
  t.forEach(e => {
    e.isDefaultInstance = true;
  });
  let r;
  if (Array.isArray(n)) r = [...t, ...n];else if (typeof n == `function`) {
    let e = n(t);
    r = Array.isArray(e) ? e : [e];
  } else r = t;
  return qu(r);
}

function Yu(e, t) {
  let n = {};
  return t.forEach(t => {
    t?.beforeSetup && t.beforeSetup(e);
  }), t.forEach(t => {
    t && Zu(e, t, n);
  }), n;
}

function Xu(e, t) {
  for (let n of t) n?.afterAllSetup && n.afterAllSetup(e);
}

function Zu(e, t, n) {
  if (n[t.name]) go && No.log(`Integration skipped because it was already installed: ${t.name}`);else {
    if (n[t.name] = t, !Ku.includes(t.name) && typeof t.setupOnce == `function` && (t.setupOnce(), Ku.push(t.name)), t.setup && typeof t.setup == `function` && t.setup(e), typeof t.preprocessEvent == `function`) {
      let n = t.preprocessEvent.bind(t);
      e.on(`preprocessEvent`, (t, r) => n(t, r, e));
    }
    if (typeof t.processEvent == `function`) {
      let n = t.processEvent.bind(t),
        r = Object.assign((t, r) => n(t, r, e), {
          id: t.name
        });
      e.addEventProcessor(r);
    }
    [`processSpan`, `processSegmentSpan`].forEach(n => {
      let r = t[n];
      typeof r == `function` && e.on(n, n => r.call(t, n, e));
    }), go && No.log(`Integration installed: ${t.name}`);
  }
}

function Qu(e) {
  return e;
}

function $u() {
  return typeof __SENTRY_BROWSER_BUNDLE__ < `u` && !!__SENTRY_BROWSER_BUNDLE__;
}

function ed() {
  return `npm`;
}

function td() {
  return !$u() && Object.prototype.toString.call(typeof process < `u` ? process : 0) === `[object process]`;
}

function nd() {
  return typeof window < `u` && (!td() || rd());
}

function rd() {
  return _o.process?.type === `renderer`;
}

function id(e, t) {
  let n = t ? `auto` : `never`;
  return [{
    type: `log`,
    item_count: e.length,
    content_type: `application/vnd.sentry.items.log+json`
  }, {
    version: 2,
    ...(nd() && {
      ingest_settings: {
        infer_ip: n,
        infer_user_agent: n
      }
    }),
    items: e
  }];
}

function ad(e, t, n, r, i) {
  let a = {};
  return t?.sdk && (a.sdk = {
    name: t.sdk.name,
    version: t.sdk.version
  }), n && r && (a.dsn = tl(r)), V(a, [id(e, i)]);
}

function od(e, t) {
  let n = t ?? sd(e) ?? [];
  if (n.length === 0) return;
  let r = e.getOptions(),
    i = ad(n, r._metadata, r.tunnel, e.getDsn(), e.getDataCollectionOptions().userInfo);
  cd().set(e, []), e.emit(`flushLogs`), e.sendEnvelope(i);
}

function sd(e) {
  return cd().get(e);
}

function cd() {
  return xo(`clientToLogBufferMap`, () => new WeakMap());
}

function ld(e, t) {
  let n = t ? `auto` : `never`;
  return [{
    type: `trace_metric`,
    item_count: e.length,
    content_type: `application/vnd.sentry.items.trace-metric+json`
  }, {
    version: 2,
    ...(nd() && {
      ingest_settings: {
        infer_ip: n,
        infer_user_agent: n
      }
    }),
    items: e
  }];
}

function ud(e, t, n, r, i) {
  let a = {};
  return t?.sdk && (a.sdk = {
    name: t.sdk.name,
    version: t.sdk.version
  }), n && r && (a.dsn = tl(r)), V(a, [ld(e, i)]);
}

function dd(e, t) {
  let n = t ?? fd(e) ?? [];
  if (n.length === 0) return;
  let r = e.getOptions(),
    i = ud(n, r._metadata, r.tunnel, e.getDsn(), e.getDataCollectionOptions().userInfo);
  pd().set(e, []), e.emit(`flushMetrics`), e.sendEnvelope(i);
}

function fd(e) {
  return pd().get(e);
}

function pd() {
  return xo(`clientToMetricBufferMap`, () => new WeakMap());
}

function md(e) {
  return gl({
    trace_id: e.trace_id,
    span_id: e.span_id,
    parent_span_id: e.parent_span_id,
    name: e.description || ``,
    start_timestamp: e.start_timestamp,
    end_timestamp: e.timestamp || e.start_timestamp,
    status: !e.status || e.status === `ok` || e.status === `cancelled` ? `ok` : `error`,
    is_segment: false,
    attributes: {
      ...e.data
    },
    links: e.links
  });
}

function hd(e, t) {
  if (e.type !== `transaction` || !e.spans?.length || !e.sdkProcessingMetadata?.hasGenAiSpans || t.getOptions().streamGenAiSpans === false || Xl(t)) return;
  let n = [],
    r = [];
  for (let t of e.spans) t.op?.startsWith(`gen_ai.`) ? n.push(md(t)) : r.push(t);
  if (n.length === 0) return;
  e.spans = r;
  let i = t.getDataCollectionOptions().userInfo ? `auto` : `never`;
  return [{
    type: `span`,
    item_count: n.length,
    content_type: `application/vnd.sentry.items.span.v2+json`
  }, {
    version: 2,
    ...(nd() && {
      ingest_settings: {
        infer_ip: i,
        infer_user_agent: i
      }
    }),
    items: n
  }];
}

var gd = Symbol.for(`SentryBufferFullError`);
function _d(e = 100) {
  let t = new Set();
  function n() {
    return t.size < e;
  }
  function r(e) {
    t.delete(e);
  }
  function i(e) {
    if (!n()) return fu(gd);
    let i = e();
    return t.add(i), i.then(() => r(i), () => r(i)), i;
  }
  function a(e) {
    if (!t.size) return du(true);
    let n = Promise.allSettled(Array.from(t)).then(() => true);
    if (!e) return n;
    let r = [n, new Promise(t => Bu(setTimeout(() => t(false), e)))];
    return Promise.race(r);
  }
  return {
    get $() {
      return Array.from(t);
    },
    add: i,
    drain: a
  };
}

var vd = 6e4;
function yd(e, t = Ds()) {
  let n = parseInt(`${e}`, 10);
  if (!isNaN(n)) return n * 1e3;
  let r = Date.parse(`${e}`);
  return isNaN(r) ? vd : r - t;
}

function bd(e, t) {
  return e[t] || e.all || 0;
}

function xd(e, t, n = Ds()) {
  return bd(e, t) > n;
}

function Sd(e, {
  statusCode: t,
  headers: n
}, r = Ds()) {
  let i = {
      ...e
    },
    a = n?.[`x-sentry-rate-limits`],
    o = n?.[`retry-after`];
  if (a) for (let e of a.trim().split(`,`)) {
    let [t, n,,, a] = e.split(`:`, 5),
      o = parseInt(t, 10),
      s = (isNaN(o) ? 60 : o) * 1e3;
    if (!n) i.all = r + s;else for (let e of n.split(`;`)) e === `metric_bucket` ? (!a || a.split(`;`).includes(`custom`)) && (i[e] = r + s) : i[e] = r + s;
  } else o ? i.all = r + yd(o, r) : t === 429 && (i.all = r + 6e4);
  return i;
}

function Cd(e, t, n = _d(e.bufferSize || 64)) {
  let r = {},
    i = e => n.drain(e);
  function a(i) {
    let a = [];
    if (Rl(i, (t, n) => {
      let i = Wl(n);
      xd(r, i) ? e.recordDroppedEvent(`ratelimit_backoff`, i) : a.push(t);
    }), a.length === 0) return Promise.resolve({});
    let o = V(i[0], a),
      s = t => {
        zl(o, [`client_report`]) ? go && No.warn(`Dropping client report. Will not send outcomes (reason: ${t}).`) : Rl(o, (n, r) => {
          e.recordDroppedEvent(t, Wl(r));
        });
      };
    return n.add(() => t({
      body: U(o)
    }).then(e => e.statusCode === 413 ? (go && No.error(`Sentry responded with status code 413. Envelope was discarded due to exceeding size limits.`), s(`send_error`), e) : (go && e.statusCode !== void 0 && (e.statusCode < 200 || e.statusCode >= 300) && No.warn(`Sentry responded with status code ${e.statusCode} to sent event.`), r = Sd(r, e), e), e => {
      throw s(`network_error`), go && No.error(`Encountered error running transport request:`, e), e;
    })).then(e => e, e => {
      if (e === gd) return go && No.error(`Skipped sending event because buffer is full.`), s(`queue_overflow`), Promise.resolve({});
      throw e;
    });
  }
  return {
    send: a,
    flush: i
  };
}

function wd(e, t, n) {
  let r = [{
    type: `client_report`
  }, {
    timestamp: n || tc(),
    discarded_events: e
  }];
  return V(t ? {
    dsn: t
  } : {}, [r]);
}

function Td(e) {
  let t = [];
  e.message && t.push(e.message);
  try {
    let n = e.exception.values[e.exception.values.length - 1];
    n?.value && (t.push(n.value), n.type && t.push(`${n.type}: ${n.value}`));
  } catch {}
  return t;
}

function Ed(e) {
  let {
    trace_id: t,
    parent_span_id: n,
    span_id: r,
    status: i,
    origin: a,
    data: o,
    op: s
  } = e.contexts?.trace ?? {};
  return {
    data: o ?? {},
    description: e.transaction,
    op: s,
    parent_span_id: n,
    span_id: r ?? ``,
    start_timestamp: e.start_timestamp ?? 0,
    status: i,
    timestamp: e.timestamp,
    trace_id: t ?? ``,
    origin: a,
    profile_id: o?.[Uc],
    exclusive_time: o?.[Wc],
    measurements: e.measurements,
    is_segment: true
  };
}

function Dd(e) {
  return {
    type: `transaction`,
    timestamp: e.timestamp,
    start_timestamp: e.start_timestamp,
    transaction: e.description,
    contexts: {
      trace: {
        trace_id: e.trace_id,
        span_id: e.span_id,
        parent_span_id: e.parent_span_id,
        op: e.op,
        status: e.status,
        origin: e.origin,
        data: {
          ...e.data,
          ...(e.profile_id && {
            "sentry.profile_id": e.profile_id
          }),
          ...(e.exclusive_time && {
            "sentry.exclusive_time": e.exclusive_time
          })
        }
      }
    },
    measurements: e.measurements
  };
}

var Od = `[Filtered]`;
var kd = [`forwarded`, `-ip`, `remote-`, `via`, `-user`];
var Ad = [`auth`, `token`, `secret`, `session`, `password`, `passwd`, `pwd`, `key`, `jwt`, `bearer`, `sso`, `saml`, `csrf`, `xsrf`, `credentials`, `sid`, `identity`, `set-cookie`, `cookie`];
function jd(e) {
  return e === true ? {
    userInfo: true,
    cookies: true,
    httpHeaders: {
      request: true,
      response: true
    },
    httpBodies: [`incomingRequest`, `outgoingRequest`, `incomingResponse`, `outgoingResponse`],
    urlQueryParams: true,
    graphQL: {
      document: true,
      variables: true
    },
    genAI: {
      inputs: true,
      outputs: true
    },
    databaseQueryData: true,
    stackFrameVariables: true,
    frameContextLines: 7
  } : {
    userInfo: false,
    cookies: {
      deny: kd
    },
    httpHeaders: {
      request: {
        deny: kd
      },
      response: {
        deny: kd
      }
    },
    httpBodies: [],
    urlQueryParams: {
      deny: kd
    },
    graphQL: {
      document: true,
      variables: true
    },
    genAI: {
      inputs: false,
      outputs: false
    },
    databaseQueryData: false,
    stackFrameVariables: true,
    frameContextLines: 7
  };
}

var Md = {
  userInfo: true,
  cookies: true,
  httpHeaders: {
    request: true,
    response: true
  },
  httpBodies: [`incomingRequest`, `outgoingRequest`, `incomingResponse`, `outgoingResponse`],
  urlQueryParams: true,
  graphQL: {
    document: true,
    variables: true
  },
  genAI: {
    inputs: true,
    outputs: true
  },
  databaseQueryData: true,
  stackFrameVariables: true,
  frameContextLines: 5
};
function Nd(e) {
  return typeof e == `boolean` || `allow` in e || `deny` in e;
}

function Pd(e, t) {
  return e === void 0 ? {
    ...t.httpHeaders
  } : Nd(e) ? {
    request: e,
    response: e
  } : {
    request: e.request ?? t.httpHeaders.request,
    response: e.response ?? t.httpHeaders.response
  };
}

function Fd(e) {
  let t = e.dataCollection == null ? jd(e.sendDefaultPii) : Md,
    n = e.dataCollection ?? {};
  return {
    userInfo: n.userInfo ?? t.userInfo,
    cookies: n.cookies ?? t.cookies,
    httpHeaders: Pd(n.httpHeaders, t),
    httpBodies: n.httpBodies ?? t.httpBodies,
    urlQueryParams: n.urlQueryParams ?? n.queryParams ?? t.urlQueryParams,
    graphQL: {
      document: n.graphQL?.document ?? t.graphQL.document,
      variables: n.graphQL?.variables ?? t.graphQL.variables
    },
    genAI: {
      inputs: n.genAI?.inputs ?? t.genAI.inputs,
      outputs: n.genAI?.outputs ?? t.genAI.outputs
    },
    databaseQueryData: n.databaseQueryData ?? t.databaseQueryData,
    stackFrameVariables: n.stackFrameVariables ?? t.stackFrameVariables,
    frameContextLines: n.frameContextLines ?? t.frameContextLines
  };
}

var Id = `Not capturing exception because it's already been captured.`;
var Ld = `Discarded session because of missing or non-string release`;
var Rd = Symbol.for(`SentryInternalError`);
var zd = Symbol.for(`SentryDoNotSendEventError`);
var Bd = 5e3;
function Vd(e) {
  return {
    message: e,
    [Rd]: true
  };
}

function Hd(e) {
  return {
    message: e,
    [zd]: true
  };
}

function Ud(e) {
  return fs(e) && Rd in e;
}

function Wd(e) {
  return fs(e) && zd in e;
}

function Gd(e, t, n, r, i) {
  let a = 0,
    o,
    s = false;
  e.on(n, () => {
    a = 0, clearTimeout(o), s = false;
  }), e.on(t, t => {
    if (a += r(t), a >= 8e5) i(e);else if (!s) {
      let t = e.getOptions()._flushInterval ?? Bd;
      t > 0 && (s = true, o = Bu(setTimeout(() => {
        i(e);
      }, t)));
    }
  }), e.on(`flush`, () => {
    i(e);
  });
}

var Kd = class {
  constructor(e) {
    if (this._options = e, this._integrations = {}, this._numProcessing = 0, this._outcomes = {}, this._hooks = {}, this._eventProcessors = [], this._promiseBuffer = _d(e.transportOptions?.bufferSize ?? 64), this._dataCollection = Fd(e), e.dsn ? this._dsn = sl(e.dsn) : go && No.warn(`No DSN provided, client will not send events.`), this._dsn) {
      let t = Wu(this._dsn, e.tunnel, e._metadata ? e._metadata.sdk : void 0);
      this._transport = e.transport({
        tunnel: this._options.tunnel,
        recordDroppedEvent: this.recordDroppedEvent.bind(this),
        ...e.transportOptions,
        url: t
      });
    }
    this._options.enableLogs = this._options.enableLogs ?? this._options._experiments?.enableLogs ?? true, this._options.enableLogs && Gd(this, `afterCaptureLog`, `flushLogs`, $d, od), (this._options.enableMetrics ?? this._options._experiments?.enableMetrics ?? true) && Gd(this, `afterCaptureMetric`, `flushMetrics`, Qd, dd);
  }
  captureException(e, t, n) {
    let r = qs();
    if (Qs(e)) return go && No.log(Id), r;
    let i = {
      event_id: r,
      ...t
    };
    return this._process(() => this.eventFromException(e, i).then(e => this._captureEvent(e, i, n)).then(e => e), `error`), i.event_id;
  }
  captureMessage(e, t, n, r) {
    let i = {
        event_id: qs(),
        ...n
      },
      a = ls(e) ? e : String(e),
      o = us(e),
      s = o ? this.eventFromMessage(a, t, i) : this.eventFromException(e, i);
    return this._process(() => s.then(e => this._captureEvent(e, i, r)), o ? `unknown` : `error`), i.event_id;
  }
  captureEvent(e, t, n) {
    let r = qs();
    if (t?.originalException && Qs(t.originalException)) return go && No.log(Id), r;
    let i = {
        event_id: r,
        ...t
      },
      a = e.sdkProcessingMetadata || {},
      o = a.capturedSpanScope,
      s = a.capturedSpanIsolationScope,
      c = qd(e.type);
    return this._process(() => this._captureEvent(e, i, o || n, s), c), i.event_id;
  }
  captureSession(e) {
    this.sendSession(e), oc(e, {
      init: false
    });
  }
  getDsn() {
    return this._dsn;
  }
  getOptions() {
    return this._options;
  }
  getDataCollectionOptions() {
    return this._dataCollection;
  }
  getSdkMetadata() {
    return this._options._metadata;
  }
  getTransport() {
    return this._transport;
  }
  async flush(e) {
    let t = this._transport;
    if (this.emit(`flush`), !t) return true;
    let n = await this._isClientDoneProcessing(e),
      r = await t.flush(e);
    return n && r;
  }
  async close(e) {
    let t = await this.flush(e);
    return this.getOptions().enabled = false, this.emit(`close`), t;
  }
  getEventProcessors() {
    return this._eventProcessors;
  }
  addEventProcessor(e) {
    this._eventProcessors.push(e);
  }
  init() {
    (this._isEnabled() || this._options.integrations.some(({
      name: e
    }) => e.startsWith(`Spotlight`))) && this._setupIntegrations();
  }
  getIntegrationByName(e) {
    return this._integrations[e];
  }
  getIntegrationNames() {
    return Object.keys(this._integrations);
  }
  addIntegration(e) {
    let t = this._integrations[e.name];
    !t && e.beforeSetup && e.beforeSetup(this), Zu(this, e, this._integrations), t || Xu(this, [e]);
  }
  sendEvent(e, t = {}) {
    this.emit(`beforeSendEvent`, e, t);
    let n = hd(e, this),
      r = Yl(e, this._dsn, this._options._metadata, this._options.tunnel);
    for (let e of t.attachments || []) r = Ll(r, Vl(e));
    n && (r = Ll(r, n)), this.sendEnvelope(r).then(t => this.emit(`afterSendEvent`, e, t));
  }
  sendSession(e) {
    let {
      release: t,
      environment: n = Nl
    } = this._options;
    if (`aggregates` in e) {
      let r = e.attrs || {};
      if (!r.release && !t) {
        go && No.warn(Ld);
        return;
      }
      r.release = r.release || t, r.environment = r.environment || n, e.attrs = r;
    } else {
      if (!e.release && !t) {
        go && No.warn(Ld);
        return;
      }
      e.release = e.release || t, e.environment = e.environment || n;
    }
    this.emit(`beforeSendSession`, e);
    let r = Jl(e, this._dsn, this._options._metadata, this._options.tunnel);
    this.sendEnvelope(r);
  }
  recordDroppedEvent(e, t, n = 1) {
    if (this._options.sendClientReports) {
      let r = `${e}:${t}`;
      go && No.log(`Recording outcome: "${r}"${n > 1 ? ` (${n} times)` : ``}`), this._outcomes[r] = (this._outcomes[r] || 0) + n;
    }
  }
  on(e, t) {
    let n = this._hooks[e] = this._hooks[e] || new Set(),
      r = (...e) => t(...e);
    return n.add(r), () => {
      n.delete(r);
    };
  }
  emit(e, ...t) {
    let n = this._hooks[e];
    n && n.forEach(e => e(...t));
  }
  async sendEnvelope(e) {
    if (this.emit(`beforeEnvelope`, e), this._isEnabled() && this._transport) try {
      return await this._transport.send(e);
    } catch (e) {
      return go && No.error(`Error while sending envelope:`, e), {};
    }
    return go && No.error(`Transport disabled`), {};
  }
  registerCleanup(e) {}
  dispose() {}
  _setupIntegrations() {
    let {
      integrations: e
    } = this._options;
    this._integrations = Yu(this, e), Xu(this, e);
  }
  _updateSessionFromEvent(e, t) {
    let n = t.level === `fatal`,
      r = false,
      i = t.exception?.values;
    if (i) {
      r = true, n = false;
      for (let e of i) if (e.mechanism?.handled === false) {
        n = true;
        break;
      }
    }
    let a = e.status === `ok`;
    (a && e.errors === 0 || a && n) && (oc(e, {
      ...(n && {
        status: `crashed`
      }),
      errors: e.errors || Number(r || n)
    }), this.captureSession(e));
  }
  async _isClientDoneProcessing(e) {
    let t = 0;
    for (; !e || t < e;) {
      if (await new Promise(e => setTimeout(e, 1)), !this._numProcessing) return true;
      t++;
    }
    return false;
  }
  _isEnabled() {
    return this.getOptions().enabled !== false && this._transport !== void 0;
  }
  _prepareEvent(e, t, n, r) {
    let i = this.getOptions(),
      a = this.getIntegrationNames();
    return !t.integrations && a.length && (t.integrations = a), this.emit(`preprocessEvent`, e, t), e.type || r.setLastEventId(e.event_id || t.event_id), xu(i, e, t, n, this, r).then(e => (e === null || (this.emit(`postprocessEvent`, e, t), e.contexts = {
      trace: {
        ...e.contexts?.trace,
        ...Bc(n)
      },
      ...e.contexts
    }, e.sdkProcessingMetadata = {
      dynamicSamplingContext: Il(this, n),
      ...e.sdkProcessingMetadata
    }), e));
  }
  _captureEvent(e, t = {}, n = Ic(), r = Lc()) {
    return go && Xd(e) && No.log(`Captured error event \`${Td(e)[0] || `<unknown>`}\``), this._processEvent(e, t, n, r).then(e => e.event_id, e => {
      go && (Wd(e) ? No.log(e.message) : Ud(e) ? No.warn(e.message) : No.warn(e));
    });
  }
  _processEvent(e, t, n, r) {
    let i = this.getOptions(),
      {
        sampleRate: a
      } = i,
      o = Zd(e),
      s = Xd(e),
      c = `before send for type \`${e.type || `error`}\``,
      l = a === void 0 ? void 0 : cl(a),
      u = qd(e.type);
    return this._prepareEvent(e, t, n, r).then(e => {
      if (e === null) throw this.recordDroppedEvent(`event_processor`, u), Hd("An event processor returned `null`, will not send event.");
      return t.data?.__sentry__ === true ? e : Jd(Yd(this, i, e, t), c);
    }).then(i => {
      if (i === null) {
        if (this.recordDroppedEvent(`before_send`, u), o) {
          let t = 1 + (e.spans || []).length;
          this.recordDroppedEvent(`before_send`, `span`, t);
        }
        throw Hd(`${c} returned \`null\`, will not send event.`);
      }
      let d = n.getSession() || r.getSession();
      if (s && d && this._updateSessionFromEvent(d, i), s && typeof l == `number` && Es() > l) throw this.recordDroppedEvent(`sample_rate`, `error`), Hd(`Discarding event because it's not included in the random sample (sampling rate = ${a})`);
      if (o) {
        let e = (i.sdkProcessingMetadata?.spanCountBeforeProcessing || 0) - (i.spans ? i.spans.length : 0);
        e > 0 && this.recordDroppedEvent(`before_send`, `span`, e);
      }
      let f = i.transaction_info;
      return o && f && i.transaction !== e.transaction && (i.transaction_info = {
        ...f,
        source: `custom`
      }), this.sendEvent(i, t), i;
    }).then(null, e => {
      throw Wd(e) || Ud(e) ? e : (this.captureException(e, {
        mechanism: {
          handled: false,
          type: `internal`
        },
        data: {
          __sentry__: true
        },
        originalException: e
      }), Vd(`Event processing pipeline threw an error, original event will not be sent. Details have been sent as a new event.
Reason: ${e}`));
    });
  }
  _process(e, t) {
    this._numProcessing++, this._promiseBuffer.add(e).then(e => (this._numProcessing--, e), e => (this._numProcessing--, e === gd && this.recordDroppedEvent(`queue_overflow`, t), e));
  }
  _clearOutcomes() {
    let e = this._outcomes;
    return this._outcomes = {}, Object.entries(e).map(([e, t]) => {
      let [n, r] = e.split(`:`);
      return {
        reason: n,
        category: r,
        quantity: t
      };
    });
  }
  _flushOutcomes() {
    go && No.log(`Flushing outcomes...`);
    let e = this._clearOutcomes();
    if (e.length === 0) {
      go && No.log(`No outcomes to send`);
      return;
    }
    if (!this._dsn) {
      go && No.log(`No dsn provided, will not send outcomes`);
      return;
    }
    go && No.log(`Sending outcomes:`, e);
    let t = wd(e, this._options.tunnel && tl(this._dsn));
    this.sendEnvelope(t);
  }
};
function qd(e) {
  return e === `replay_event` ? `replay` : e || `error`;
}

function Jd(e, t) {
  let n = `${t} must return \`null\` or a valid event.`;
  if (hs(e)) return e.then(e => {
    if (!ds(e) && e !== null) throw Vd(n);
    return e;
  }, e => {
    throw Vd(`${t} rejected with ${e}`);
  });
  if (!ds(e) && e !== null) throw Vd(n);
  return e;
}

function Yd(e, t, n, r) {
  let {
      beforeSend: i,
      beforeSendTransaction: a,
      ignoreSpans: o
    } = t,
    s = !B(t.beforeSendSpan) && t.beforeSendSpan,
    c = n;
  if (Xd(c) && i) return i(c, r);
  if (Zd(c)) {
    if (s || o) {
      let t = Ed(c);
      if (o?.length && Dl({
        description: t.description,
        op: t.op,
        attributes: t.data
      }, o)) return null;
      if (s) {
        let e = s(t);
        e ? c = lc(n, Dd(e)) : wl();
      }
      if (c.spans) {
        let t = [],
          n = c.spans;
        for (let e of n) if (o?.length && Dl({
          description: e.description,
          op: e.op,
          attributes: e.data
        }, o)) kl(n, e);else if (s) {
          let n = s(e);
          n ? t.push(n) : (wl(), t.push(e));
        } else t.push(e);
        let r = c.spans.length - t.length;
        r && e.recordDroppedEvent(`before_send`, `span`, r), c.spans = t;
      }
    }
    if (a) {
      if (c.spans) {
        let e = c.spans.length;
        c.sdkProcessingMetadata = {
          ...n.sdkProcessingMetadata,
          spanCountBeforeProcessing: e
        };
      }
      return a(c, r);
    }
  }
  return c;
}

function Xd(e) {
  return e.type === void 0;
}

function Zd(e) {
  return e.type === `transaction`;
}

function Qd(e) {
  let t = 0;
  return e.name && (t += e.name.length * 2), t += 8, t + ef(e.attributes);
}

function $d(e) {
  let t = 0;
  return e.message && (t += e.message.length * 2), t + ef(e.attributes);
}

function ef(e) {
  if (!e) return 0;
  let t = 0;
  return Object.values(e).forEach(e => {
    Array.isArray(e) ? t += e.length * tf(e[0]) : us(e) ? t += tf(e) : t += 100;
  }), t;
}

function tf(e) {
  return typeof e == `string` ? e.length * 2 : typeof e == `number` ? 8 : typeof e == `boolean` ? 4 : 0;
}

function nf(e, t) {
  t.debug === true && (go ? No.enable() : To(() => {
    console.warn("[Sentry] Cannot initialize SDK with `debug` option using a non-debug bundle.");
  })), Ic().update(t.initialScope);
  let n = new e(t);
  return rf(n), n.init(), n;
}

function rf(e) {
  Ic().setClient(e);
}

function af(e, t) {
  return t.some(t => e.includes(t));
}

function of(e, t, n) {
  if (t === false) return true;
  let r = e.toLowerCase();
  if (af(r, n == null ? Ad : [...Ad, ...n])) return true;
  if (t === true) return false;
  let i = (`deny` in t ? t.deny : t.allow).some(e => r.includes(e.toLowerCase()));
  return `deny` in t ? i : !i;
}

function sf(e, t) {
  if (e && t !== false) return e.split(`&`).map(e => {
    let n = e.indexOf(`=`),
      r = n === -1 ? e : e.slice(0, n),
      i = new URLSearchParams(`${r}=`).keys().next().value;
    return i !== void 0 && of(i, t) ? `${r}=${Od}` : e;
  }).join(`&`);
}

function cf(e, t) {
  let n = e.indexOf(`#`),
    r = n === -1 ? e.length : n,
    i = e.indexOf(`?`);
  if (i === -1 || i > r) return e;
  let a = e.slice(0, i),
    o = e.slice(i + 1, r),
    s = e.slice(r),
    c = sf(o, t);
  return c ? `${a}?${c}${s}` : `${a}${s}`;
}

function lf(e) {
  return (e ?? zc())?.getDataCollectionOptions().urlQueryParams ?? true;
}

function uf(e, t) {
  return e === void 0 ? void 0 : cf(e, lf(t));
}

function df(e) {
  if (!e) return {};
  let t = e.match(/^(([^:/?#]+):)?(\/\/([^/?#]*))?([^?#]*)(\?([^#]*))?(#(.*))?$/);
  if (!t) return {};
  let n = t[6] || ``,
    r = t[8] || ``;
  return {
    host: t[4],
    path: t[5],
    protocol: t[2],
    search: n,
    hash: r,
    relative: t[5] + n + r
  };
}

function ff(e, t = true) {
  if (e.startsWith(`data:`)) {
    let n = e.match(/^data:([^;,]+)/),
      r = n ? n[1] : `text/plain`,
      i = e.includes(`;base64,`),
      a = e.indexOf(`,`),
      o = ``;
    if (t && a !== -1) {
      let t = e.slice(a + 1);
      o = t.length > 10 ? `${t.slice(0, 10)}... [truncated]` : t;
    }
    return `data:${r}${i ? `,base64` : ``}${o ? `,${o}` : ``}`;
  }
  return e;
}

function pf(e) {
  `aggregates` in e ? e.attrs?.ip_address === void 0 && (e.attrs = {
    ...e.attrs,
    ip_address: `{{auto}}`
  }) : e.ipAddress === void 0 && (e.ipAddress = `{{auto}}`);
}

function mf(e, t, n = [t], r = `npm`) {
  let i = (e._metadata = e._metadata || {}).sdk = e._metadata.sdk || {};
  i.name || (i.name = `sentry.javascript.${t}`, i.packages = n.map(e => ({
    name: `${r}:@sentry/${e}`,
    version: vo
  })), i.version = vo);
}

var hf = 100;
function gf(e, t) {
  let n = zc(),
    r = Lc();
  if (!n) return;
  let {
    beforeBreadcrumb: i = null,
    maxBreadcrumbs: a = hf
  } = n.getOptions();
  if (a <= 0) return;
  let o = {
      timestamp: tc(),
      ...e
    },
    s = i ? To(() => i(o, t)) : o;
  s !== null && (n.emit && n.emit(`beforeAddBreadcrumb`, s, t), r.addBreadcrumb(s, a));
}

var _f = `FunctionToString`;
var vf = new WeakMap();
var yf = Qu(() => ({
  name: _f,
  setupOnce() {
    let e = Function.prototype.toString;
    try {
      Function.prototype.toString = function (...t) {
        let n = xs(this),
          r;
        try {
          vf.has(zc()) && n !== void 0 && (r = n);
        } catch {}
        return e.apply(r ?? this, t);
      };
    } catch {}
  },
  setup(e) {
    vf.set(e, true);
  }
}));
var bf = [/^Script error\.?$/, /^Javascript error: Script error\.? on line 0$/, /^ResizeObserver loop completed with undelivered notifications.$/, /^Cannot redefine property: googletag$/, /^Can't find variable: gmo$/, /^undefined is not an object \(evaluating 'a\.[A-Z]'\)$/, /can't redefine non-configurable property "solana"/, /vv\(\)\.getRestrictions is not a function/, /Can't find variable: _AutofillCallbackHandler/, /Object Not Found Matching Id:\d+, MethodName:simulateEvent/, /Java exception was raised during method invocation$/, /Java object is gone$/];
var xf = `EventFilters`;
var Sf = Qu((e = {}) => {
  let t;
  return {
    name: xf,
    setup(n) {
      t = wf(e, n.getOptions());
    },
    processEvent(n, r, i) {
      return t ||= wf(e, i.getOptions()), Tf(n, t) ? null : n;
    }
  };
});
var Cf = Qu((e = {}) => ({
  ...Sf(e),
  name: `InboundFilters`
}));
function wf(e = {}, t = {}) {
  return {
    allowUrls: [...(e.allowUrls || []), ...(t.allowUrls || [])],
    denyUrls: [...(e.denyUrls || []), ...(t.denyUrls || [])],
    ignoreErrors: [...(e.ignoreErrors || []), ...(t.ignoreErrors || []), ...(e.disableErrorDefaults ? [] : bf)],
    ignoreTransactions: [...(e.ignoreTransactions || []), ...(t.ignoreTransactions || [])]
  };
}

function Tf(e, t) {
  if (!e.type) {
    if (Ef(e, t.ignoreErrors)) return go && No.warn(`Event dropped due to being matched by \`ignoreErrors\` option.
Event: ${Ys(e)}`), true;
    if (Mf(e)) return go && No.warn(`Event dropped due to not having an error message, error type or stacktrace.
Event: ${Ys(e)}`), true;
    if (Of(e, t.denyUrls)) return go && No.warn(`Event dropped due to being matched by \`denyUrls\` option.
Event: ${Ys(e)}.
Url: ${jf(e)}`), true;
    if (!kf(e, t.allowUrls)) return go && No.warn(`Event dropped due to not being matched by \`allowUrls\` option.
Event: ${Ys(e)}.
Url: ${jf(e)}`), true;
  } else if (e.type === `transaction` && Df(e, t.ignoreTransactions)) return go && No.warn(`Event dropped due to being matched by \`ignoreTransactions\` option.
Event: ${Ys(e)}`), true;
  return false;
}

function Ef(e, t) {
  return t?.length ? Td(e).some(e => Ws(e, t)) : false;
}

function Df(e, t) {
  if (!t?.length) return false;
  let n = e.transaction;
  return n ? Ws(n, t) : false;
}

function Of(e, t) {
  if (!t?.length) return false;
  let n = jf(e);
  return n ? Ws(n, t) : false;
}

function kf(e, t) {
  if (!t?.length) return true;
  let n = jf(e);
  return !n || Ws(n, t);
}

function Af(e = []) {
  for (let t = e.length - 1; t >= 0; t--) {
    let n = e[t];
    if (n && n.filename !== `<anonymous>` && n.filename !== `[native code]`) return n.filename || null;
  }
  return null;
}

function jf(e) {
  try {
    let t = [...(e.exception?.values ?? [])].reverse().find(e => e.mechanism?.parent_id === void 0 && e.stacktrace?.frames?.length)?.stacktrace?.frames;
    return t ? Af(t) : null;
  } catch {
    return go && No.error(`Cannot extract url for event ${Ys(e)}`), null;
  }
}

function Mf(e) {
  return e.exception?.values?.length ? !e.message && !e.exception.values.some(e => e.stacktrace || e.type && e.type !== `Error` || e.value) : false;
}

function Nf(e, t, n, r, i, a) {
  if (!i.exception?.values || !a || !ns(a.originalException)) return;
  let o = i.exception.values.length > 0 ? i.exception.values[i.exception.values.length - 1] : void 0;
  o && (i.exception.values = Pf(e, t, r, a.originalException, n, i.exception.values, o, 0));
}

function Pf(e, t, n, r, i, a, o, s) {
  if (a.length >= n + 1) return a;
  let c = [...a];
  if (ns(r[i])) {
    If(o, s, r);
    let a = e(t, r[i]),
      l = c.length;
    Lf(a, i, l, s), c = Pf(e, t, n, r[i], i, [a, ...c], a, l);
  }
  return Ff(r) && r.errors.forEach((a, l) => {
    if (ns(a)) {
      If(o, s, r);
      let u = e(t, a),
        d = c.length;
      Lf(u, `errors[${l}]`, d, s), c = Pf(e, t, n, a, i, [u, ...c], u, d);
    }
  }), c;
}

function Ff(e) {
  return Array.isArray(e.errors);
}

function If(e, t, n) {
  e.mechanism = {
    handled: true,
    type: `auto.core.linked_errors`,
    ...(Ff(n) && {
      is_exception_group: true
    }),
    ...e.mechanism,
    exception_id: t
  };
}

function Lf(e, t, n, r) {
  e.mechanism = {
    handled: true,
    ...e.mechanism,
    type: `chained`,
    source: t,
    exception_id: n,
    parent_id: r
  };
}

function Rf(e) {
  return ns(e) && `__sentry_fetch_url_host__` in e && typeof e.__sentry_fetch_url_host__ == `string`;
}

function zf(e) {
  return Rf(e) ? `${e.message} (${e.__sentry_fetch_url_host__})` : e.message;
}

var Bf = new Set([]);
function Vf(e) {
  let t = `console`,
    n = Ko(t, e);
  return qo(t, Uf), n;
}

var Hf = new Set();
function Uf() {
  `console` in _o && So.forEach(function (e) {
    !Hf.has(e) && e in _o.console && (Hf.add(e), vs(_o.console, e, function (t) {
      return wo[e] = t, function (...t) {
        let n = t[0],
          r = wo[e],
          i = Bf.size && typeof n == `string` && Ws(n, Bf);
        i || Jo(`console`, {
          args: t,
          level: e
        }), (!i || go && No.isEnabled()) && r?.apply(_o.console, t);
      };
    }));
  });
}

function Wf(e) {
  return e === `warn` ? `warning` : [`fatal`, `error`, `warning`, `log`, `info`, `debug`].includes(e) ? e : `log`;
}

var Gf = `Dedupe`;
var Kf = Qu(() => {
  let e;
  return {
    name: Gf,
    processEvent(t) {
      if (t.type) return t;
      try {
        if (qf(t, e)) return go && No.warn(`Event dropped due to being a duplicate of previously captured event.`), null;
      } catch {}
      return e = t;
    }
  };
});
function qf(e, t) {
  return t ? !!(Jf(e, t) || Yf(e, t)) : false;
}

function Jf(e, t) {
  let n = e.message,
    r = t.message;
  return !(!n && !r || n && !r || !n && r || n !== r || !Zf(e, t) || !Xf(e, t));
}

function Yf(e, t) {
  let n = Qf(t),
    r = Qf(e);
  return !(!n || !r || n.type !== r.type || n.value !== r.value || !Zf(e, t) || !Xf(e, t));
}

function Xf(e, t) {
  let n = Uo(e),
    r = Uo(t);
  if (!n && !r) return true;
  if (n && !r || !n && r || (n = n, r = r, r.length !== n.length)) return false;
  for (let e = 0; e < r.length; e++) {
    let t = r[e],
      i = n[e];
    if (t.filename !== i.filename || t.lineno !== i.lineno || t.colno !== i.colno || t.function !== i.function) return false;
  }
  return true;
}

function Zf(e, t) {
  let n = e.fingerprint,
    r = t.fingerprint;
  if (!n && !r) return true;
  if (n && !r || !n && r) return false;
  n = n, r = r;
  try {
    return n.join(``) === r.join(``);
  } catch {
    return false;
  }
}

function Qf(e) {
  return e.exception?.values?.[0];
}

var oee = `ConversationId`;
var $f = Qu(() => ({
  name: oee,
  setup(e) {
    e.on(`spanStart`, e => {
      let t = Ic().getScopeData(),
        n = Lc().getScopeData(),
        r = t.conversationId || n.conversationId;
      if (r) {
        let {
          op: t,
          data: n,
          description: i
        } = ml(e);
        if (!t?.startsWith(`gen_ai.`) && !n[`ai.operationId`] && !i?.startsWith(`ai.`)) return;
        e.setAttribute(Gc, r);
      }
    });
  }
}));
function ep(e) {
  if (e !== void 0) {
    if (e >= 400 && e < 500) return `warning`;
    if (e >= 500) return `error`;
  }
}

var tp = _o;
function np() {
  return `history` in tp && !!tp.history;
}

function rp() {
  if (!(`fetch` in tp)) return false;
  try {
    return new Headers(), new Request(`data:,`), new Response(), true;
  } catch {
    return false;
  }
}

function ip(e) {
  return e && /^function\s+\w+\(\)\s+\{\s+\[native code\]\s+\}$/.test(e.toString());
}

function ap() {
  if (typeof EdgeRuntime == `string`) return true;
  if (!rp()) return false;
  if (ip(tp.fetch)) return true;
  let e = false,
    t = tp.document;
  if (t && typeof t.createElement == `function`) try {
    let n = t.createElement(`iframe`);
    n.hidden = true, t.head.appendChild(n), n.contentWindow?.fetch && (e = ip(n.contentWindow.fetch)), t.head.removeChild(n);
  } catch (e) {
    go && No.warn(`Could not create sandbox iframe for pure fetch check, bailing to window.fetch: `, e);
  }
  return e;
}

function op(e, t) {
  let n = `fetch`,
    r = Ko(n, e);
  return qo(n, () => sp(void 0, t)), r;
}

function sp(e, t = false) {
  (!t || ap()) && vs(_o, `fetch`, function (t) {
    return function (...n) {
      let r = Error(),
        {
          method: i,
          url: a
        } = up(n),
        o = {
          args: n,
          fetchData: {
            method: i,
            url: a
          },
          startTimestamp: ic() * 1e3,
          virtualError: r,
          headers: dp(n)
        };
      return e || Jo(`fetch`, {
        ...o
      }), t.apply(_o, n).then(async t => (e ? e(t) : Jo(`fetch`, {
        ...o,
        endTimestamp: ic() * 1e3,
        response: t
      }), t), e => {
        Jo(`fetch`, {
          ...o,
          endTimestamp: ic() * 1e3,
          error: e
        }), ns(e) && e.stack === void 0 && (e.stack = r.stack, ys(e, `framesToPop`, 1));
        let t = zc()?.getOptions().enhanceFetchErrorMessages ?? `always`;
        if (t !== false && ns(e) && e.name === `TypeError` && (e.message === `Failed to fetch` || e.message === `Load failed` || e.message === `NetworkError when attempting to fetch resource.`)) try {
          let n = new URL(o.fetchData.url).host;
          t === `always` ? e.message = `${e.message} (${n})` : ys(e, `__sentry_fetch_url_host__`, n);
        } catch {}
        throw e;
      });
    };
  });
}

function cp(e, t) {
  return fs(e) && !!e[t];
}

function lp(e) {
  return typeof e == `string` ? e : e ? cp(e, `url`) ? e.url : e.toString ? e.toString() : `` : ``;
}

function up(e) {
  if (e.length === 0) return {
    method: `GET`,
    url: ``
  };
  if (e.length === 2) {
    let [t, n] = e;
    return {
      url: lp(t),
      method: cp(n, `method`) ? String(n.method).toUpperCase() : _s(t) && cp(t, `method`) ? String(t.method).toUpperCase() : `GET`
    };
  }
  let t = e[0];
  return {
    url: lp(t),
    method: cp(t, `method`) ? String(t.method).toUpperCase() : `GET`
  };
}

function dp(e) {
  let [t, n] = e;
  try {
    if (typeof n == `object` && n && `headers` in n && n.headers) return new Headers(n.headers);
    if (_s(t)) return new Headers(t.headers);
  } catch {}
}

var fp = _o;
function pp() {
  try {
    return fp.document.location.href;
  } catch {
    return ``;
  }
}

function mp(e, t = 5) {
  if (!fp.HTMLElement) return null;
  let n = e;
  for (let e = 0; e < t; e++) {
    if (!n) return null;
    if (n instanceof HTMLElement) {
      if (n.dataset.sentryComponent) return n.dataset.sentryComponent;
      if (n.dataset.sentryElement) return n.dataset.sentryElement;
    }
    n = n.parentNode;
  }
  return null;
}

var hp = _o;
var gp = 0;
function _p() {
  return gp > 0;
}

function vp() {
  gp++, setTimeout(() => {
    gp--;
  });
}

function yp(e, t = {}) {
  function n(e) {
    return typeof e == `function`;
  }
  if (!n(e)) return e;
  try {
    if (Object.prototype.hasOwnProperty.call(e, `__sentry_wrapped__`)) {
      let t = e.__sentry_wrapped__;
      return typeof t == `function` ? t : e;
    }
    if (xs(e)) return e;
  } catch {
    return e;
  }
  let r = function (...n) {
    _o._sentryWrappedDepth = (_o._sentryWrappedDepth || 0) + 1;
    try {
      let r = n.map(e => yp(e, t));
      return e.apply(this, r);
    } catch (e) {
      throw vp(), Rc(r => {
        r.addEventProcessor(e => (t.mechanism && (Xs(e, void 0, void 0), Zs(e, t.mechanism)), e.extra = {
          ...e.extra,
          arguments: n
        }, e)), Mu(e);
      }), e;
    } finally {
      _o._sentryWrappedDepth = (_o._sentryWrappedDepth || 0) - 1;
    }
  };
  try {
    for (let t in e) Object.prototype.hasOwnProperty.call(e, t) && (r[t] = e[t]);
  } catch {}
  bs(r, e), ys(e, `__sentry_wrapped__`, r);
  try {
    Object.getOwnPropertyDescriptor(r, `name`).configurable && Object.defineProperty(r, "name", {
      get() {
        return e.name;
      }
    });
  } catch {}
  return r;
}

function bp() {
  let e = pp(),
    {
      referrer: t
    } = hp.document || {},
    {
      userAgent: n
    } = hp.navigator || {};
  return {
    url: e,
    headers: {
      ...(t && {
        Referer: t
      }),
      ...(n && {
        "User-Agent": n
      })
    }
  };
}

function xp(e, t) {
  let n = wp(e, t),
    r = {
      type: kp(t),
      value: see(t)
    };
  return n.length && (r.stacktrace = {
    frames: n
  }), r.type === void 0 && r.value === `` && (r.value = `Unrecoverable error caught`), r;
}

function Sp(e, t, n, r) {
  let i = zc()?.getOptions().normalizeDepth,
    a = Fp(t),
    o = {
      __serialized__: Ps(t, i)
    };
  if (a) return {
    exception: {
      values: [xp(e, a)]
    },
    extra: o
  };
  let s = {
    exception: {
      values: [{
        type: ps(t) ? t.constructor.name : r ? `UnhandledRejection` : `Error`,
        value: cee(t, {
          isUnhandledRejection: r
        })
      }]
    },
    extra: o
  };
  if (n) {
    let t = wp(e, n);
    t.length && (s.exception.values[0].stacktrace = {
      frames: t
    });
  }
  return s;
}

function Cp(e, t) {
  return {
    exception: {
      values: [xp(e, t)]
    }
  };
}

function wp(e, t) {
  let n = t.stacktrace || t.stack || ``,
    r = Ep(t),
    i = Dp(t);
  try {
    return e(n, r, i);
  } catch {}
  return [];
}

var Tp = /Minified React error #\d+;/i;
function Ep(e) {
  return e && Tp.test(e.message) ? 1 : 0;
}

function Dp(e) {
  return typeof e.framesToPop == `number` ? e.framesToPop : 0;
}

function Op(e) {
  return typeof WebAssembly < `u` && WebAssembly.Exception !== void 0 && e instanceof WebAssembly.Exception;
}

function kp(e) {
  let t = e?.name;
  return !t && Op(e) ? e.message && Array.isArray(e.message) && e.message.length == 2 ? e.message[0] : `WebAssembly.Exception` : t;
}

function see(e) {
  let t = e?.message;
  return Op(e) ? Array.isArray(e.message) && e.message.length == 2 ? e.message[1] : `wasm exception` : t ? t.error && typeof t.error.message == `string` ? zf(t.error) : zf(e) : `No error message`;
}

function Ap(e, t, n, r) {
  let i = Mp(e, t, n?.syntheticException || void 0, r);
  return Zs(i), i.level = `error`, n?.event_id && (i.event_id = n.event_id), du(i);
}

function jp(e, t, n = `info`, r, i) {
  let a = Np(e, t, r?.syntheticException || void 0, i);
  return a.level = n, r?.event_id && (a.event_id = r.event_id), du(a);
}

function Mp(e, t, n, r, i) {
  let a;
  if (is(t) && t.error) return Cp(e, t.error);
  if (as(t) || ss(t)) {
    let i = t;
    if (`stack` in t) {
      a = Cp(e, t);
      let i = a.exception?.values?.[0];
      if (r && n && i && !i.stacktrace) {
        let t = wp(e, n);
        t.length && (i.stacktrace = {
          frames: t
        }, Zs(a, {
          synthetic: true
        }));
      }
    } else {
      let t = i.name || (as(i) ? `DOMError` : `DOMException`),
        o = i.message ? `${t}: ${i.message}` : t;
      a = Np(e, o, n, r), Xs(a, o);
    }
    return `code` in i && (a.tags = {
      ...a.tags,
      "DOMException.code": `${i.code}`
    }), a;
  }
  return ns(t) ? Cp(e, t) : ds(t) || ps(t) ? (a = Sp(e, t, n, i), Zs(a, {
    synthetic: true
  }), a) : (a = Np(e, t, n, r), Xs(a, `${t}`, void 0), Zs(a, {
    synthetic: true
  }), a);
}

function Np(e, t, n, r) {
  let i = {};
  if (r && n) {
    let r = wp(e, n);
    r.length && (i.exception = {
      values: [{
        value: t,
        stacktrace: {
          frames: r
        }
      }]
    }), Zs(i, {
      synthetic: true
    });
  }
  if (ls(t)) {
    let {
      __sentry_template_string__: e,
      __sentry_template_values__: n
    } = t;
    return i.logentry = {
      message: e,
      params: n
    }, i;
  }
  return i.message = t, i;
}

function cee(e, {
  isUnhandledRejection: t
}) {
  let n = tee(e),
    r = t ? `promise rejection` : `exception`;
  return is(e) ? `Event \`ErrorEvent\` captured as ${r} with message \`${e.message}\`` : ps(e) ? `Event \`${Pp(e)}\` (type=${e.type}) captured as ${r}` : `Object captured as ${r} with keys: ${n}`;
}

function Pp(e) {
  try {
    let t = Object.getPrototypeOf(e);
    return t ? t.constructor.name : void 0;
  } catch {}
}

function Fp(e) {
  return Object.values(e).find(ns);
}

var Ip = class extends Kd {
  constructor(e) {
    let t = Lp(e);
    mf(t, `browser`, [`browser`], hp.SENTRY_SDK_SOURCE || ed()), super(t);
    let {
      userInfo: n
    } = this.getDataCollectionOptions();
    t._metadata?.sdk && (t._metadata.sdk.settings = {
      infer_ip: n ? `auto` : `never`,
      ...t._metadata.sdk.settings
    });
    let {
      sendClientReports: r
    } = this._options;
    hp.document && hp.document.addEventListener(`visibilitychange`, () => {
      hp.document.visibilityState === `hidden` && (r && this._flushOutcomes(), queueMicrotask(() => {
        this.flush();
      }));
    }), n && this.on(`beforeSendSession`, pf);
  }
  eventFromException(e, t) {
    return Ap(this._options.stackParser, e, t, this._options.attachStacktrace);
  }
  eventFromMessage(e, t = `info`, n) {
    return jp(this._options.stackParser, e, t, n, this._options.attachStacktrace);
  }
  _prepareEvent(e, t, n, r) {
    return e.platform = e.platform || `javascript`, super._prepareEvent(e, t, n, r);
  }
};
function Lp(e) {
  return {
    release: typeof __SENTRY_RELEASE__ == `string` ? __SENTRY_RELEASE__ : hp.SENTRY_RELEASE?.id,
    sendClientReports: true,
    parentSpanIsAlwaysRootSpan: true,
    ...e
  };
}

var Rp = typeof __SENTRY_DEBUG__ > `u` || __SENTRY_DEBUG__;
var zp = _o;
function Bp(e, t, n) {
  zp.document && zp.addEventListener(e, t, n);
}

function Vp(e, t, n) {
  zp.document && zp.removeEventListener(e, t, n);
}

var lee = e => {
  let t = false;
  return () => {
    t ||= (e(), true);
  };
};
var uee = e => {
  let t = zp.requestIdleCallback || zp.setTimeout;
  zp.document?.visibilityState === `hidden` ? e() : (e = lee(e), Bp(`visibilitychange`, e, {
    once: true,
    capture: true
  }), Bp(`pagehide`, e, {
    once: true,
    capture: true
  }), t(() => {
    e(), Vp(`visibilitychange`, e, {
      capture: true
    }), Vp(`pagehide`, e, {
      capture: true
    });
  }));
};
var dee = 80;
var Hp = {};
try {
  typeof Node < `u` && (Hp.parentNode = Object.getOwnPropertyDescriptor(Node.prototype, `parentNode`).get), typeof Element < `u` && (Hp.tagName = Object.getOwnPropertyDescriptor(Element.prototype, `tagName`).get, Hp.id = Object.getOwnPropertyDescriptor(Element.prototype, `id`).get, Hp.className = Object.getOwnPropertyDescriptor(Element.prototype, `className`).get, Hp.getAttribute = Element.prototype.getAttribute), typeof HTMLElement < `u` && (Hp.dataset = Object.getOwnPropertyDescriptor(HTMLElement.prototype, `dataset`).get);
} catch {}
function Up(e, t, n) {
  let r = Hp[t];
  if (r) try {
    return r.call(e, n);
  } catch {}
  let i = e[t];
  return typeof i == `function` ? i.call(e, n) : i;
}

function Wp(e, t = {}) {
  if (!e) return `<unknown>`;
  try {
    let n = e,
      r = [],
      i = 0,
      a = 0,
      o,
      s = Array.isArray(t) ? t : t.keyAttrs,
      c = !Array.isArray(t) && t.maxStringLength || dee;
    for (; n && i++ < 5 && (o = fee(n, s), !(o === `html` || i > 1 && a + r.length * 3 + o.length >= c));) r.push(o), a += o.length, n = Up(n, `parentNode`);
    return r.reverse().join(` > `);
  } catch {
    return `<unknown>`;
  }
}

function fee(e, t) {
  let n = [],
    r = Up(e, `tagName`);
  if (!r) return ``;
  if (typeof HTMLElement < `u` && e instanceof HTMLElement) {
    let t = Up(e, `dataset`);
    if (t) {
      if (t.sentryComponent) return t.sentryComponent;
      if (t.sentryElement) return t.sentryElement;
    }
  }
  n.push(r.toLowerCase());
  let i = t?.length ? t.filter(t => Up(e, `getAttribute`, t)).map(t => [t, Up(e, `getAttribute`, t)]) : null;
  if (i?.length) i.forEach(e => {
    n.push(`[${e[0]}="${e[1]}"]`);
  });else {
    let t = Up(e, `id`);
    t && n.push(`#${t}`);
    let r = Up(e, `className`);
    if (r && cs(r)) {
      let e = r.split(/\s+/);
      for (let t of e) n.push(`.${t}`);
    }
  }
  for (let t of [`aria-label`, `type`, `name`, `title`, `alt`]) {
    let r = Up(e, `getAttribute`, t);
    r && n.push(`[${t}="${r}"]`);
  }
  return n.join(``);
}

var Gp = 1e3;
var pee;
var Kp;
var qp;
function Jp(e) {
  Ko(`dom`, e), qo(`dom`, mee);
}

function mee() {
  if (!zp.document) return;
  let e = Jo.bind(null, `dom`),
    t = Yp(e, true);
  zp.document.addEventListener(`click`, t, false), zp.document.addEventListener(`keypress`, t, false), [`EventTarget`, `Node`].forEach(t => {
    let n = zp[t]?.prototype;
    n?.hasOwnProperty?.(`addEventListener`) && (vs(n, `addEventListener`, function (t) {
      return function (n, r, i) {
        if (n === `click` || n == `keypress`) try {
          let r = this.__sentry_instrumentation_handlers__ = this.__sentry_instrumentation_handlers__ || {},
            a = r[n] = r[n] || {
              refCount: 0
            };
          if (!a.handler) {
            let r = Yp(e);
            a.handler = r, t.call(this, n, r, i);
          }
          a.refCount++;
        } catch {}
        return t.call(this, n, r, i);
      };
    }), vs(n, `removeEventListener`, function (e) {
      return function (t, n, r) {
        if (t === `click` || t == `keypress`) try {
          let n = this.__sentry_instrumentation_handlers__ || {},
            i = n[t];
          i && (i.refCount--, i.refCount <= 0 && (e.call(this, t, i.handler, r), i.handler = void 0, delete n[t]), Object.keys(n).length === 0 && delete this.__sentry_instrumentation_handlers__);
        } catch {}
        return e.call(this, t, n, r);
      };
    }));
  });
}

function hee(e) {
  if (e.type !== Kp) return false;
  try {
    if (!e.target || e.target._sentryId !== qp) return false;
  } catch {}
  return true;
}

function gee(e, t) {
  return e === `keypress` ? !t?.tagName || !(t.tagName === `INPUT` || t.tagName === `TEXTAREA` || t.isContentEditable) : false;
}

function Yp(e, t = false) {
  return n => {
    if (!n || n._sentryCaptured) return;
    let r = _ee(n);
    if (gee(n.type, r)) return;
    ys(n, `_sentryCaptured`, true), r && !r._sentryId && ys(r, `_sentryId`, qs());
    let i = n.type === `keypress` ? `input` : n.type;
    hee(n) || (e({
      event: n,
      name: i,
      global: t
    }), Kp = n.type, qp = r ? r._sentryId : void 0), clearTimeout(pee), pee = zp.setTimeout(() => {
      qp = void 0, Kp = void 0;
    }, Gp);
  };
}

function _ee(e) {
  try {
    return e.target;
  } catch {
    return null;
  }
}

var Xp;
function vee(e) {
  let t = `history`;
  Ko(t, e), qo(t, Zp);
}

function Zp() {
  if (zp.addEventListener(`popstate`, () => {
    let e = zp.location.href,
      t = Xp;
    Xp = e, t !== e && Jo(`history`, {
      from: t,
      to: e
    });
  }), !np()) return;
  function e(e) {
    return function (...t) {
      let n = t.length > 2 ? t[2] : void 0;
      if (n) {
        let r = Xp,
          i = yee(String(n));
        if (Xp = i, r === i) return e.apply(this, t);
        Jo(`history`, {
          from: r,
          to: i
        });
      }
      return e.apply(this, t);
    };
  }
  vs(zp.history, `pushState`, e), vs(zp.history, `replaceState`, e);
}

function yee(e) {
  try {
    return new URL(e, zp.location.origin).toString();
  } catch {
    return e;
  }
}

var Qp = {};
function bee(e) {
  let t = Qp[e];
  if (t) return t;
  let n = zp[e];
  if (ip(n)) return Qp[e] = n.bind(zp);
  let r = zp.document;
  if (r && typeof r.createElement == `function`) try {
    let t = r.createElement(`iframe`);
    t.hidden = true, r.head.appendChild(t);
    let i = t.contentWindow;
    i?.[e] && (n = i[e]), r.head.removeChild(t);
  } catch (t) {
    Rp && No.warn(`Could not create sandbox iframe for ${e} check, bailing to window.${e}: `, t);
  }
  return n && (Qp[e] = n.bind(zp));
}

function xee(e) {
  Qp[e] = void 0;
}

var $p = `__sentry_xhr_v3__`;
function See(e) {
  Ko(`xhr`, e), qo(`xhr`, Cee);
}

function Cee() {
  if (!zp.XMLHttpRequest) return;
  let e = XMLHttpRequest.prototype;
  e.open = new Proxy(e.open, {
    apply(e, t, n) {
      let r = Error(),
        i = ic() * 1e3,
        a = cs(n[0]) ? n[0].toUpperCase() : void 0,
        o = em(n[1]);
      if (!a || !o) return e.apply(t, n);
      t[$p] = {
        method: a,
        url: o,
        request_headers: {}
      }, a === `POST` && o.match(/sentry_key/) && (t.__sentry_own_request__ = true);
      let s = () => {
        let e = t[$p];
        if (e && t.readyState === 4) {
          try {
            e.status_code = t.status;
          } catch {}
          Jo(`xhr`, {
            endTimestamp: ic() * 1e3,
            startTimestamp: i,
            xhr: t,
            virtualError: r
          }), r = void 0, t.removeEventListener(`readystatechange`, s);
        }
      };
      return `onreadystatechange` in t && typeof t.onreadystatechange == `function` ? t.onreadystatechange = new Proxy(t.onreadystatechange, {
        apply(e, t, n) {
          return s(), e.apply(t, n);
        }
      }) : t.addEventListener(`readystatechange`, s), t.setRequestHeader = new Proxy(t.setRequestHeader, {
        apply(e, t, n) {
          let [r, i] = n,
            a = t[$p];
          return a && cs(r) && cs(i) && (a.request_headers[r.toLowerCase()] = i), e.apply(t, n);
        }
      }), e.apply(t, n);
    }
  }), e.send = new Proxy(e.send, {
    apply(e, t, n) {
      let r = t[$p];
      return r && (n[0] !== void 0 && (r.body = n[0]), Jo(`xhr`, {
        startTimestamp: ic() * 1e3,
        xhr: t
      })), e.apply(t, n);
    }
  });
}

function em(e) {
  if (cs(e)) return e;
  try {
    return e.toString();
  } catch {}
}

function tm(e) {
  if (typeof Element > `u`) return false;
  try {
    return e instanceof Element;
  } catch {
    return false;
  }
}

var nm = 40;
function rm(e, t = bee(`fetch`)) {
  let n = 0,
    r = 0;
  async function i(i) {
    let a = i.body.length;
    n += a, r++;
    let o = {
      body: i.body,
      method: `POST`,
      referrerPolicy: `strict-origin`,
      headers: e.headers,
      keepalive: n <= 6e4 && r < 15,
      ...e.fetchOptions
    };
    try {
      let n = await t(e.url, o);
      return {
        statusCode: n.status,
        headers: {
          "x-sentry-rate-limits": n.headers.get(`X-Sentry-Rate-Limits`),
          "retry-after": n.headers.get(`Retry-After`)
        }
      };
    } catch (e) {
      throw xee(`fetch`), e;
    } finally {
      n -= a, r--;
    }
  }
  return Cd(e, i, _d(e.bufferSize || nm));
}

var im = typeof __SENTRY_DEBUG__ > `u` || __SENTRY_DEBUG__;
var am = 30;
var om = 50;
function sm(e, t, n, r) {
  let i = {
    filename: e,
    function: t === `<anonymous>` ? `?` : t,
    in_app: true
  };
  return n !== void 0 && (i.lineno = n), r !== void 0 && (i.colno = r), i;
}

var cm = /^\s*at (\S+?)(?::(\d+))(?::(\d+))\s*$/i;
var lm = /^\s*at (?:(.+?\)(?: \[.+\])?|.*?) ?\((?:address at )?)?(?:async )?((?:<anonymous>|[-a-z]+:|.*bundle|\/)?.*?)(?::(\d+))?(?::(\d+))?\)?\s*$/i;
var um = /\((\S*)(?::(\d+))(?::(\d+))\)/;
var wee = /at (.+?) ?\(data:(.+?),/;
var dm = [am, e => {
  let t = e.match(wee);
  if (t) return {
    filename: `<data:${t[2]}>`,
    function: t[1]
  };
  let n = cm.exec(e);
  if (n) {
    let [, e, t, r] = n;
    return sm(e, `?`, +t, +r);
  }
  let r = lm.exec(e);
  if (r) {
    if (r[2]?.indexOf(`eval`) === 0) {
      let e = um.exec(r[2]);
      e && (r[2] = e[1], r[3] = e[2], r[4] = e[3]);
    }
    let [e, t] = mm(r[1] || `?`, r[2]);
    return sm(t, e, r[3] ? +r[3] : void 0, r[4] ? +r[4] : void 0);
  }
}];
var fm = /^\s*(.*?)(?:\((.*?)\))?(?:^|@)?((?:[-a-z]+)?:\/.*?|\[native code\]|[^@]*(?:bundle|\d+\.js)|\/[\w\-. /=]+)(?::(\d+))?(?::(\d+))?\s*$/i;
var Tee = /(\S+) line (\d+)(?: > eval line \d+)* > eval/i;
var pm = Lo(dm, [om, e => {
  let t = fm.exec(e);
  if (t) {
    if (t[3] && t[3].indexOf(` > eval`) > -1) {
      let e = Tee.exec(t[3]);
      e && (t[1] = t[1] || `eval`, t[3] = e[1], t[4] = e[2], t[5] = ``);
    }
    let e = t[3],
      n = t[1] || `?`;
    return [n, e] = mm(n, e), sm(e, n, t[4] ? +t[4] : void 0, t[5] ? +t[5] : void 0);
  }
}]);
var mm = (e, t) => {
  let n = e.indexOf(`safari-extension`) !== -1,
    r = e.indexOf(`safari-web-extension`) !== -1;
  return n || r ? [e.indexOf(`@`) === -1 ? `?` : e.split(`@`)[0], n ? `safari-extension:${t}` : `safari-web-extension:${t}`] : [e, t];
};
var hm = 1024;
var Eee = `Breadcrumbs`;
var Dee = Qu((e = {}) => {
  let t = {
    console: true,
    dom: true,
    fetch: true,
    history: true,
    sentry: true,
    xhr: true,
    ...e
  };
  return {
    name: Eee,
    setup(e) {
      t.console && Vf(Aee(e)), t.dom && Jp(kee(e, t.dom)), t.xhr && See(jee(e)), t.fetch && op(Mee(e)), t.history && vee(gm(e)), t.sentry && e.on(`beforeSendEvent`, Oee(e));
    }
  };
});
function Oee(e) {
  return function (t) {
    zc() === e && gf({
      category: `sentry.${t.type === `transaction` ? `transaction` : `event`}`,
      event_id: t.event_id,
      level: t.level,
      message: Ys(t)
    }, {
      event: t
    });
  };
}

function kee(e, t) {
  return function (n) {
    if (zc() !== e) return;
    let r,
      i,
      a = typeof t == `object` ? t.serializeAttribute : void 0,
      o = typeof t == `object` && typeof t.maxStringLength == `number` ? t.maxStringLength : void 0;
    o && o > hm && (im && No.warn(`\`dom.maxStringLength\` cannot exceed ${hm}, but a value of ${o} was configured. Sentry will use ${hm} instead.`), o = hm), typeof a == `string` && (a = [a]);
    try {
      let e = n.event,
        t = Nee(e) ? e.target : e;
      r = Wp(t, {
        keyAttrs: a,
        maxStringLength: o
      }), i = mp(t);
    } catch {
      r = `<unknown>`;
    }
    if (r.length === 0) return;
    let s = {
      category: `ui.${n.name}`,
      message: r
    };
    i && (s.data = {
      "ui.component_name": i
    }), gf(s, {
      event: n.event,
      name: n.name,
      global: n.global
    });
  };
}

function Aee(e) {
  return function (t) {
    if (zc() !== e) return;
    let n = {
      category: `console`,
      data: {
        arguments: t.args,
        logger: `console`
      },
      level: Wf(t.level),
      message: Hs(t.args, ` `)
    };
    if (t.level === `assert`) {
      if (t.args[0] === false) n.message = `Assertion failed: ${Hs(t.args.slice(1), ` `) || `console.assert`}`, n.data.arguments = t.args.slice(1);else return;
    }
    gf(n, {
      input: t.args,
      level: t.level
    });
  };
}

function jee(e) {
  return function (t) {
    if (zc() !== e) return;
    let {
        startTimestamp: n,
        endTimestamp: r
      } = t,
      i = t.xhr[$p];
    if (!n || !r || !i) return;
    let {
        method: a,
        url: o,
        status_code: s,
        body: c
      } = i,
      l = {
        method: a,
        url: o,
        status_code: s
      },
      u = {
        xhr: t.xhr,
        input: c,
        startTimestamp: n,
        endTimestamp: r
      },
      d = {
        category: `xhr`,
        data: l,
        type: `http`,
        level: ep(s)
      };
    e.emit(`beforeOutgoingRequestBreadcrumb`, d, u), gf(d, u);
  };
}

function Mee(e) {
  return function (t) {
    if (zc() !== e) return;
    let {
      startTimestamp: n,
      endTimestamp: r
    } = t;
    if (r && !(t.fetchData.url.match(/sentry_key/) && t.fetchData.method === `POST`)) {
      if (t.error) {
        let i = {
            data: t.error,
            input: t.args,
            startTimestamp: n,
            endTimestamp: r
          },
          a = {
            category: `fetch`,
            data: t.fetchData,
            level: `error`,
            type: `http`
          };
        e.emit(`beforeOutgoingRequestBreadcrumb`, a, i), gf(a, i);
      } else {
        let i = t.response,
          a = {
            ...t.fetchData,
            status_code: i?.status
          },
          o = {
            input: t.args,
            response: i,
            startTimestamp: n,
            endTimestamp: r
          },
          s = {
            category: `fetch`,
            data: a,
            type: `http`,
            level: ep(a.status_code)
          };
        e.emit(`beforeOutgoingRequestBreadcrumb`, s, o), gf(s, o);
      }
    }
  };
}

function gm(e) {
  return function (t) {
    if (zc() !== e) return;
    let n = t.from,
      r = t.to,
      i = df(hp.location.href),
      a = n ? df(n) : void 0,
      o = df(r);
    a?.path || (a = i), i.protocol === o.protocol && i.host === o.host && (r = o.relative), i.protocol === a.protocol && i.host === a.host && (n = a.relative), gf({
      category: `navigation`,
      data: {
        from: n,
        to: r
      }
    });
  };
}

function Nee(e) {
  return !!e && !!e.target;
}

var Pee = `EventTarget,Window,Node,ApplicationCache,AudioTrackList,BroadcastChannel,ChannelMergerNode,CryptoOperation,EventSource,FileReader,HTMLUnknownElement,IDBDatabase,IDBRequest,IDBTransaction,KeyOperation,MediaController,MessagePort,ModalWindow,Notification,SVGElementInstance,Screen,SharedWorker,TextTrack,TextTrackCue,TextTrackList,WebSocket,WebSocketWorker,Worker,XMLHttpRequest,XMLHttpRequestEventTarget,XMLHttpRequestUpload`.split(`,`);
var Fee = `BrowserApiErrors`;
var Iee = Qu((e = {}) => {
  let t = {
    XMLHttpRequest: true,
    eventTarget: true,
    requestAnimationFrame: true,
    setInterval: true,
    setTimeout: true,
    unregisterOriginalCallbacks: false,
    ...e
  };
  return {
    name: Fee,
    setupOnce() {
      t.setTimeout && vs(hp, `setTimeout`, Lee), t.setInterval && vs(hp, `setInterval`, Lee), t.requestAnimationFrame && vs(hp, `requestAnimationFrame`, _m), t.XMLHttpRequest && `XMLHttpRequest` in hp && vs(XMLHttpRequest.prototype, `send`, Ree);
      let e = t.eventTarget;
      e && (Array.isArray(e) ? e : Pee).forEach(e => vm(e, t));
    }
  };
});
function Lee(e) {
  return function (...t) {
    return t[0] = yp(t[0], {
      mechanism: {
        handled: false,
        type: `auto.browser.browserapierrors.${Ho(e)}`
      }
    }), e.apply(this, t);
  };
}

function _m(e) {
  return function (t) {
    return e.apply(this, [yp(t, {
      mechanism: {
        data: {
          handler: Ho(e)
        },
        handled: false,
        type: `auto.browser.browserapierrors.requestAnimationFrame`
      }
    })]);
  };
}

function Ree(e) {
  return function (...t) {
    let n = this;
    return [`onload`, `onerror`, `onprogress`, `onreadystatechange`].forEach(e => {
      e in n && typeof n[e] == `function` && vs(n, e, function (t) {
        let n = {
            mechanism: {
              data: {
                handler: Ho(t)
              },
              handled: false,
              type: `auto.browser.browserapierrors.xhr.${e}`
            }
          },
          r = xs(t);
        return r && (n.mechanism.data.handler = Ho(r)), yp(t, n);
      });
    }), e.apply(this, t);
  };
}

function vm(e, t) {
  let n = hp[e]?.prototype;
  n?.hasOwnProperty?.(`addEventListener`) && (vs(n, `addEventListener`, function (n) {
    return function (r, i, a) {
      try {
        ym(i) && (i.handleEvent = yp(i.handleEvent, {
          mechanism: {
            data: {
              handler: Ho(i),
              target: e
            },
            handled: false,
            type: `auto.browser.browserapierrors.handleEvent`
          }
        }));
      } catch {}
      return t.unregisterOriginalCallbacks && zee(this, r, i), n.apply(this, [r, yp(i, {
        mechanism: {
          data: {
            handler: Ho(i),
            target: e
          },
          handled: false,
          type: `auto.browser.browserapierrors.addEventListener`
        }
      }), a]);
    };
  }), vs(n, `removeEventListener`, function (e) {
    return function (t, n, r) {
      try {
        if (Object.prototype.hasOwnProperty.call(n, `__sentry_wrapped__`)) {
          let i = n.__sentry_wrapped__;
          i && e.call(this, t, i, r);
        }
      } catch {}
      return e.call(this, t, n, r);
    };
  }));
}

function ym(e) {
  return typeof e.handleEvent == `function`;
}

function zee(e, t, n) {
  e && typeof e == `object` && `removeEventListener` in e && typeof e.removeEventListener == `function` && e.removeEventListener(t, n);
}

var Bee = Qu((e = {}) => {
  let t = e.lifecycle ?? `route`;
  return {
    name: `BrowserSession`,
    setupOnce() {
      if (hp.document === void 0) {
        im && No.warn("Using the `browserSessionIntegration` in non-browser environments is not supported.");
        return;
      }
      Iu({
        ignoreDuration: true
      });
      let e = false;
      uee(() => {
        e ||= (zu(), true);
      });
      let n = Lc(),
        r = n.getUser();
      n.addScopeListener(t => {
        let n = t.getUser();
        (r?.id !== n?.id || r?.ip_address !== n?.ip_address) && (r = n, e && zu());
      }), t === `route` && vee(({
        from: t,
        to: n
      }) => {
        t !== n && (Iu({
          ignoreDuration: true
        }), zu(), e = true);
      });
    }
  };
});
var Vee = `CultureContext`;
var bm = Qu(() => ({
  name: Vee,
  preprocessEvent(e) {
    let t = Hee();
    t && (e.contexts = {
      ...e.contexts,
      culture: {
        ...t,
        ...e.contexts?.culture
      }
    });
  },
  processSegmentSpan(e) {
    let t = Hee();
    t && su(e, {
      "culture.locale": t.locale,
      "culture.timezone": t.timezone,
      "culture.calendar": t.calendar
    });
  }
}));
function Hee() {
  try {
    let e = hp.Intl;
    if (!e) return;
    let t = e.DateTimeFormat().resolvedOptions();
    return {
      locale: t.locale,
      timezone: t.timeZone,
      calendar: t.calendar
    };
  } catch {
    return;
  }
}

var xm = `GlobalHandlers`;
var Sm = Qu((e = {}) => {
  let t = {
    onerror: true,
    onunhandledrejection: true,
    ...e
  };
  return {
    name: xm,
    setupOnce() {
      Error.stackTraceLimit = 50;
    },
    setup(e) {
      t.onerror && (Uee(e), Tm(`onerror`)), t.onunhandledrejection && (Wee(e), Tm(`onunhandledrejection`));
    }
  };
});
function Uee(e) {
  Xo(t => {
    let {
      stackParser: n,
      attachStacktrace: r
    } = Em();
    if (zc() !== e || _p()) return;
    let {
        msg: i,
        url: a,
        line: o,
        column: s,
        error: c
      } = t,
      l = wm(Mp(n, c || i, void 0, r, false), a, o, s);
    l.level = `error`, Nu(l, {
      originalException: c,
      mechanism: {
        handled: false,
        type: `auto.browser.global_handlers.onerror`
      }
    });
  });
}

function Wee(e) {
  $o(t => {
    let {
      stackParser: n,
      attachStacktrace: r
    } = Em();
    if (zc() !== e || _p()) return;
    let i = Gee(t),
      a = us(i) ? Cm(i) : Mp(n, i, void 0, r, true);
    a.level = `error`, Nu(a, {
      originalException: i,
      mechanism: {
        handled: false,
        type: `auto.browser.global_handlers.onunhandledrejection`
      }
    });
  });
}

function Gee(e) {
  if (us(e)) return e;
  try {
    if (`reason` in e) return e.reason;
    if (`detail` in e && `reason` in e.detail) return e.detail.reason;
  } catch {}
  return e;
}

function Cm(e) {
  return {
    exception: {
      values: [{
        type: `UnhandledRejection`,
        value: `Non-Error promise rejection captured with value: ${String(e)}`
      }]
    }
  };
}

function wm(e, t, n, r) {
  let i = e.exception = e.exception || {},
    a = i.values = i.values || [],
    o = a[0] = a[0] || {},
    s = o.stacktrace = o.stacktrace || {},
    c = s.frames = s.frames || [];
  return c.length === 0 && c.push({
    colno: r,
    lineno: n,
    filename: Kee(t) ?? pp(),
    function: `?`,
    in_app: true
  }), e;
}

function Tm(e) {
  im && No.log(`Global Handler attached: ${e}`);
}

function Em() {
  return zc()?.getOptions() || {
    stackParser: () => [],
    attachStacktrace: false
  };
}

function Kee(e) {
  if (cs(e) && e.length !== 0) return e.startsWith(`data:`) ? `<${ff(e, false)}>` : e;
}

var qee = Qu(() => ({
  name: `HttpContext`,
  preprocessEvent(e) {
    if (!hp.navigator && !hp.location && !hp.document) return;
    let t = bp(),
      n = {
        ...t.headers,
        ...e.request?.headers
      };
    e.request = {
      ...t,
      ...e.request,
      headers: n
    };
  },
  processSpan(e) {
    if (!hp.navigator && !hp.location && !hp.document) return;
    let t = bp();
    su(e, {
      [ou]: t.headers[`User-Agent`],
      ...(e.is_segment && {
        "url.full": e.attributes?.[`sentry.op`] === `http.client` ? void 0 : uf(t.url),
        "http.request.header.referer": t.headers.Referer
      })
    });
  }
}));
var Jee = `cause`;
var Dm = 5;
var Yee = `LinkedErrors`;
var Xee = Qu((e = {}) => {
  let t = e.limit || Dm,
    n = e.key || Jee;
  return {
    name: Yee,
    preprocessEvent(e, r, i) {
      Nf(xp, i.getOptions().stackParser, n, t, e, r);
    }
  };
});
var Zee = /^HTML(\w*)Element$/;
function Qee(e) {
  if (typeof window < `u` && e === window) return `[Window]`;
  if (typeof document < `u` && e === document) return `[Document]`;
  if (tm(e)) {
    let t = $ee(e);
    if (Zee.test(t)) return `[HTMLElement: ${Wp(e)}]`;
  }
}

function $ee(e) {
  let t = Object.getPrototypeOf(e);
  return t?.constructor ? t.constructor.name : `null prototype`;
}

function ete() {
  return tte() ? (im && To(() => {
    console.error(`[Sentry] You cannot use Sentry.init() in a browser extension, see: https://docs.sentry.io/platforms/javascript/best-practices/browser-extensions/`);
  }), true) : false;
}

function tte() {
  if (hp.window === void 0) return false;
  let e = hp;
  if (e.nw || !(e.chrome || e.browser)?.runtime?.id) return false;
  let t = pp();
  return !(hp === hp.top && /^(?:chrome-extension|moz-extension|ms-browser-extension|safari-web-extension):\/\//.test(t));
}

function Om(e) {
  return [Cf(), yf(), $f(), Iee(), Dee(), Sm(), Xee(), Kf(), qee(), bm(), Bee()];
}

function nte(e = {}) {
  let t = !e.skipBrowserExtensionCheck && ete(),
    n = e.defaultIntegrations == null ? Om() : e.defaultIntegrations,
    r = {
      ...e,
      enabled: !t && e.enabled,
      stackParser: Ro(e.stackParser || pm),
      integrations: Ju({
        integrations: e.integrations,
        defaultIntegrations: n
      }),
      transport: e.transport || rm
    };
  return Ms(Qee), nf(Ip, r);
}

function rte(e = {}) {
  let t = hp.document,
    n = t?.head || t?.body;
  if (!n) {
    im && No.error(`[showReportDialog] Global document not defined`);
    return;
  }
  let r = Ic(),
    i = zc()?.getDsn();
  if (!i) {
    im && No.error(`[showReportDialog] DSN not configured`);
    return;
  }
  let a = {
      ...e,
      user: {
        ...r.getUser(),
        ...e.user
      },
      eventId: e.eventId || Fu()
    },
    o = hp.document.createElement(`script`);
  o.async = true, o.crossOrigin = `anonymous`, o.src = Gu(i, a);
  let {
    onLoad: s,
    onClose: c
  } = a;
  if (s && (o.onload = s), c) {
    let e = t => {
      if (t.data === `__sentry_reportdialog_closed__`) try {
        c();
      } finally {
        hp.removeEventListener(`message`, e);
      }
    };
    hp.addEventListener(`message`, e);
  }
  n.appendChild(o);
}

var ite = createCommonJS(e => {
  var t = Symbol.for(`react.transitional.element`),
    n = Symbol.for(`react.portal`),
    r = Symbol.for(`react.fragment`),
    i = Symbol.for(`react.strict_mode`),
    a = Symbol.for(`react.profiler`),
    o = Symbol.for(`react.consumer`),
    s = Symbol.for(`react.context`),
    c = Symbol.for(`react.forward_ref`),
    l = Symbol.for(`react.suspense`),
    u = Symbol.for(`react.memo`),
    d = Symbol.for(`react.lazy`),
    f = Symbol.for(`react.activity`),
    p = Symbol.iterator;
  function m(e) {
    return typeof e != `object` || !e ? null : (e = p && e[p] || e[`@@iterator`], typeof e == `function` ? e : null);
  }
  var h = {
      isMounted: function () {
        return false;
      },
      enqueueForceUpdate: function () {},
      enqueueReplaceState: function () {},
      enqueueSetState: function () {}
    },
    g = Object.assign,
    _ = {};
  function v(e, t, n) {
    this.props = e, this.context = t, this.refs = _, this.updater = n || h;
  }
  v.prototype.isReactComponent = {}, v.prototype.setState = function (e, t) {
    if (typeof e != `object` && typeof e != `function` && e != null) throw Error(`takes an object of state variables to update or a function which returns an object of state variables.`);
    this.updater.enqueueSetState(this, e, t, `setState`);
  }, v.prototype.forceUpdate = function (e) {
    this.updater.enqueueForceUpdate(this, e, `forceUpdate`);
  };
  function y() {}
  y.prototype = v.prototype;
  function b(e, t, n) {
    this.props = e, this.context = t, this.refs = _, this.updater = n || h;
  }
  var x = b.prototype = new y();
  x.constructor = b, g(x, v.prototype), x.isPureReactComponent = true;
  var S = Array.isArray;
  function C() {}
  var w = {
      H: null,
      A: null,
      T: null,
      S: null
    },
    T = Object.prototype.hasOwnProperty;
  function E(e, n, r) {
    var i = r.ref;
    return {
      $$typeof: t,
      type: e,
      key: n,
      ref: i === void 0 ? null : i,
      props: r
    };
  }
  function D(e, t) {
    return E(e.type, t, e.props);
  }
  function O(e) {
    return typeof e == `object` && !!e && e.$$typeof === t;
  }
  function k(e) {
    var t = {
      "=": `=0`,
      ":": `=2`
    };
    return `$` + e.replace(/[=:]/g, function (e) {
      return t[e];
    });
  }
  var A = /\/+/g;
  function j(e, t) {
    return typeof e == `object` && e && e.key != null ? k(`` + e.key) : t.toString(36);
  }
  function M(e) {
    switch (e.status) {
      case `fulfilled`:
        return e.value;
      case `rejected`:
        throw e.reason;
      default:
        switch (typeof e.status == `string` ? e.then(C, C) : (e.status = `pending`, e.then(function (t) {
          e.status === `pending` && (e.status = `fulfilled`, e.value = t);
        }, function (t) {
          e.status === `pending` && (e.status = `rejected`, e.reason = t);
        })), e.status) {
          case `fulfilled`:
            return e.value;
          case `rejected`:
            throw e.reason;
        }
    }
    throw e;
  }
  function N(e, r, i, a, o) {
    var s = typeof e;
    (s === `undefined` || s === `boolean`) && (e = null);
    var c = false;
    if (e === null) c = true;else switch (s) {
      case `bigint`:
      case `string`:
      case `number`:
        c = true;
        break;
      case `object`:
        switch (e.$$typeof) {
          case t:
          case n:
            c = true;
            break;
          case d:
            return c = e._init, N(c(e._payload), r, i, a, o);
        }
    }
    if (c) return o = o(e), c = a === `` ? `.` + j(e, 0) : a, S(o) ? (i = ``, c != null && (i = c.replace(A, `$&/`) + `/`), N(o, r, i, ``, function (e) {
      return e;
    })) : o != null && (O(o) && (o = D(o, i + (o.key == null || e && e.key === o.key ? `` : (`` + o.key).replace(A, `$&/`) + `/`) + c)), r.push(o)), 1;
    c = 0;
    var l = a === `` ? `.` : a + `:`;
    if (S(e)) for (var u = 0; u < e.length; u++) a = e[u], s = l + j(a, u), c += N(a, r, i, s, o);else if (u = m(e), typeof u == `function`) for (e = u.call(e), u = 0; !(a = e.next()).done;) a = a.value, s = l + j(a, u++), c += N(a, r, i, s, o);else if (s === `object`) {
      if (typeof e.then == `function`) return N(M(e), r, i, a, o);
      throw r = String(e), Error(`Objects are not valid as a React child (found: ` + (r === `[object Object]` ? `object with keys {` + Object.keys(e).join(`, `) + `}` : r) + `). If you meant to render a collection of children, use an array instead.`);
    }
    return c;
  }
  function P(e, t, n) {
    if (e == null) return e;
    var r = [],
      i = 0;
    return N(e, r, ``, ``, function (e) {
      return t.call(n, e, i++);
    }), r;
  }
  function F(e) {
    if (e._status === -1) {
      var t = e._result;
      t = t(), t.then(function (t) {
        (e._status === 0 || e._status === -1) && (e._status = 1, e._result = t);
      }, function (t) {
        (e._status === 0 || e._status === -1) && (e._status = 2, e._result = t);
      }), e._status === -1 && (e._status = 0, e._result = t);
    }
    if (e._status === 1) return e._result.default;
    throw e._result;
  }
  var I = typeof reportError == `function` ? reportError : function (e) {
      if (typeof window == `object` && typeof window.ErrorEvent == `function`) {
        var t = new window.ErrorEvent(`error`, {
          bubbles: true,
          cancelable: true,
          message: typeof e == `object` && e && typeof e.message == `string` ? String(e.message) : String(e),
          error: e
        });
        if (!window.dispatchEvent(t)) return;
      } else if (typeof process == `object` && typeof process.emit == `function`) {
        process.emit(`uncaughtException`, e);
        return;
      }
      console.error(e);
    },
    L = {
      map: P,
      forEach: function (e, t, n) {
        P(e, function () {
          t.apply(this, arguments);
        }, n);
      },
      count: function (e) {
        var t = 0;
        return P(e, function () {
          t++;
        }), t;
      },
      toArray: function (e) {
        return P(e, function (e) {
          return e;
        }) || [];
      },
      only: function (e) {
        if (!O(e)) throw Error(`React.Children.only expected to receive a single React element child.`);
        return e;
      }
    };
  e.Activity = f, e.Children = L, e.Component = v, e.Fragment = r, e.Profiler = a, e.PureComponent = b, e.StrictMode = i, e.Suspense = l, e.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE = w, e.__COMPILER_RUNTIME = {
    __proto__: null,
    c: function (e) {
      return w.H.useMemoCache(e);
    }
  }, e.cache = function (e) {
    return function () {
      return e.apply(null, arguments);
    };
  }, e.cacheSignal = function () {
    return null;
  }, e.cloneElement = function (e, t, n) {
    if (e == null) throw Error(`The argument must be a React element, but you passed ` + e + `.`);
    var r = g({}, e.props),
      i = e.key;
    if (t != null) for (a in t.key !== void 0 && (i = `` + t.key), t) !T.call(t, a) || a === `key` || a === `__self` || a === `__source` || a === `ref` && t.ref === void 0 || (r[a] = t[a]);
    var a = arguments.length - 2;
    if (a === 1) r.children = n;else if (1 < a) {
      for (var o = Array(a), s = 0; s < a; s++) o[s] = arguments[s + 2];
      r.children = o;
    }
    return E(e.type, i, r);
  }, e.createContext = function (e) {
    return e = {
      $$typeof: s,
      _currentValue: e,
      _currentValue2: e,
      _threadCount: 0,
      Provider: null,
      Consumer: null
    }, e.Provider = e, e.Consumer = {
      $$typeof: o,
      _context: e
    }, e;
  }, e.createElement = function (e, t, n) {
    var r,
      i = {},
      a = null;
    if (t != null) for (r in t.key !== void 0 && (a = `` + t.key), t) T.call(t, r) && r !== `key` && r !== `__self` && r !== `__source` && (i[r] = t[r]);
    var o = arguments.length - 2;
    if (o === 1) i.children = n;else if (1 < o) {
      for (var s = Array(o), c = 0; c < o; c++) s[c] = arguments[c + 2];
      i.children = s;
    }
    if (e && e.defaultProps) for (r in o = e.defaultProps, o) i[r] === void 0 && (i[r] = o[r]);
    return E(e, a, i);
  }, e.createRef = function () {
    return {
      current: null
    };
  }, e.forwardRef = function (e) {
    return {
      $$typeof: c,
      render: e
    };
  }, e.isValidElement = O, e.lazy = function (e) {
    return {
      $$typeof: d,
      _payload: {
        _status: -1,
        _result: e
      },
      _init: F
    };
  }, e.memo = function (e, t) {
    return {
      $$typeof: u,
      type: e,
      compare: t === void 0 ? null : t
    };
  }, e.startTransition = function (e) {
    var t = w.T,
      n = {};
    w.T = n;
    try {
      var r = e(),
        i = w.S;
      i !== null && i(n, r), typeof r == `object` && r && typeof r.then == `function` && r.then(C, I);
    } catch (e) {
      I(e);
    } finally {
      t !== null && n.types !== null && (t.types = n.types), w.T = t;
    }
  }, e.unstable_useCacheRefresh = function () {
    return w.H.useCacheRefresh();
  }, e.use = function (e) {
    return w.H.use(e);
  }, e.useActionState = function (e, t, n) {
    return w.H.useActionState(e, t, n);
  }, e.useCallback = function (e, t) {
    return w.H.useCallback(e, t);
  }, e.useContext = function (e) {
    return w.H.useContext(e);
  }, e.useDebugValue = function () {}, e.useDeferredValue = function (e, t) {
    return w.H.useDeferredValue(e, t);
  }, e.useEffect = function (e, t) {
    return w.H.useEffect(e, t);
  }, e.useEffectEvent = function (e) {
    return w.H.useEffectEvent(e);
  }, e.useId = function () {
    return w.H.useId();
  }, e.useImperativeHandle = function (e, t, n) {
    return w.H.useImperativeHandle(e, t, n);
  }, e.useInsertionEffect = function (e, t) {
    return w.H.useInsertionEffect(e, t);
  }, e.useLayoutEffect = function (e, t) {
    return w.H.useLayoutEffect(e, t);
  }, e.useMemo = function (e, t) {
    return w.H.useMemo(e, t);
  }, e.useOptimistic = function (e, t) {
    return w.H.useOptimistic(e, t);
  }, e.useReducer = function (e, t, n) {
    return w.H.useReducer(e, t, n);
  }, e.useRef = function (e) {
    return w.H.useRef(e);
  }, e.useState = function (e) {
    return w.H.useState(e);
  }, e.useSyncExternalStore = function (e, t, n) {
    return w.H.useSyncExternalStore(e, t, n);
  }, e.useTransition = function () {
    return w.H.useTransition();
  }, e.version = `19.2.3`;
});
var requireReact = createCommonJS((e, t) => {
  t.exports = ite();
});
function Am(e) {
  return ds(e) && `nativeEvent` in e && `preventDefault` in e && `stopPropagation` in e;
}

var React = toESModule(requireReact());
function initSentry(e) {
  let t = {
    ...e
  };
  mf(t, `react`), Pu(`react`, {
    version: React.version
  });
  let n = nte(t);
  return Ms(ote), n;
}

function ote(e) {
  return Am(e) ? `[SyntheticEvent]` : Qee(e);
}

function jm(e) {
  let t = e.match(/^([^.]+)/);
  return t !== null && parseInt(t[0]) >= 17;
}

function Mm(e, t) {
  let n = new WeakSet();
  function r(e, t) {
    if (!n.has(e)) {
      if (e.cause) return n.add(e), r(e.cause, t);
      e.cause = t;
    }
  }
  r(e, t);
}

function Nm(e, {
  componentStack: t
}, n) {
  if (jm(React.version) && ns(e) && t) {
    let n = Error(e.message);
    n.name = `React ErrorBoundary ${e.name}`, n.stack = t, Mm(e, n);
  }
  return Mu(e, n);
}

function createErrorHandler(e) {
  return (t, n) => {
    let r = !!e,
      i = Nm(t, n, {
        mechanism: {
          handled: r,
          type: `auto.function.react.error_handler`
        }
      });
    r && e(t, n, i);
  };
}

var Fm = typeof __SENTRY_DEBUG__ > `u` || __SENTRY_DEBUG__;
var Im = {
  componentStack: null,
  error: null,
  eventId: null
};
var ErrorBoundary = class extends React.Component {
  constructor(e) {
    super(e), this.state = Im, this._openFallbackReportDialog = true;
    let t = zc();
    t && e.showDialog && (this._openFallbackReportDialog = false, this._cleanupHook = t.on(`afterSendEvent`, t => {
      !t.type && this._lastEventId && t.event_id === this._lastEventId && rte({
        ...e.dialogOptions,
        eventId: this._lastEventId
      });
    }));
  }
  componentDidCatch(e, t) {
    let {
        componentStack: n
      } = t,
      {
        beforeCapture: r,
        onError: i,
        showDialog: a,
        dialogOptions: o
      } = this.props;
    Rc(s => {
      r && r(s, e, n);
      let c = Nm(e, t, {
        mechanism: {
          handled: this.props.handled == null ? !!this.props.fallback : this.props.handled,
          type: `auto.function.react.error_boundary`
        }
      });
      i && i(e, n, c), a && (this._lastEventId = c, this._openFallbackReportDialog && rte({
        ...o,
        eventId: c
      })), this.setState({
        error: e,
        componentStack: n,
        eventId: c
      });
    });
  }
  componentDidMount() {
    let {
      onMount: e
    } = this.props;
    e && e();
  }
  componentWillUnmount() {
    let {
        error: e,
        componentStack: t,
        eventId: n
      } = this.state,
      {
        onUnmount: r
      } = this.props;
    r && (this.state === Im ? r(null, null, null) : r(e, t, n)), this._cleanupHook &&= (this._cleanupHook(), void 0);
  }
  resetErrorBoundary() {
    let {
        onReset: e
      } = this.props,
      {
        error: t,
        componentStack: n,
        eventId: r
      } = this.state;
    e && e(t, n, r), this.setState(Im);
  }
  render() {
    let {
        fallback: e,
        children: t
      } = this.props,
      n = this.state;
    if (n.componentStack === null) return typeof t == `function` ? t() : t;
    let r = typeof e == `function` ? React.createElement(e, {
      error: n.error,
      componentStack: n.componentStack,
      resetError: () => this.resetErrorBoundary(),
      eventId: n.eventId
    }) : e;
    return React.isValidElement(r) ? r : (e && Fm && No.warn(`fallback did not produce a valid ReactElement`), null);
  }
};
var Lm = createCommonJS(e => {
  function t(e, t) {
    var n = e.length;
    for (e.push(t); 0 < n;) {
      var r = n - 1 >>> 1,
        a = e[r];
      if (0 < i(a, t)) e[r] = t, e[n] = a, n = r;else break;
    }
  }
  function n(e) {
    return e.length === 0 ? null : e[0];
  }
  function r(e) {
    if (e.length === 0) return null;
    var t = e[0],
      n = e.pop();
    if (n !== t) {
      e[0] = n;
      for (var r = 0, a = e.length, o = a >>> 1; r < o;) {
        var s = 2 * (r + 1) - 1,
          c = e[s],
          l = s + 1,
          u = e[l];
        if (0 > i(c, n)) l < a && 0 > i(u, c) ? (e[r] = u, e[l] = n, r = l) : (e[r] = c, e[s] = n, r = s);else if (l < a && 0 > i(u, n)) e[r] = u, e[l] = n, r = l;else break;
      }
    }
    return t;
  }
  function i(e, t) {
    var n = e.sortIndex - t.sortIndex;
    return n === 0 ? e.id - t.id : n;
  }
  if (e.unstable_now = void 0, typeof performance == `object` && typeof performance.now == `function`) {
    var a = performance;
    e.unstable_now = function () {
      return a.now();
    };
  } else {
    var o = Date,
      s = o.now();
    e.unstable_now = function () {
      return o.now() - s;
    };
  }
  var c = [],
    l = [],
    u = 1,
    d = null,
    f = 3,
    p = false,
    m = false,
    h = false,
    g = false,
    _ = typeof setTimeout == `function` ? setTimeout : null,
    v = typeof clearTimeout == `function` ? clearTimeout : null,
    y = typeof setImmediate < `u` ? setImmediate : null;
  function b(e) {
    for (var i = n(l); i !== null;) {
      if (i.callback === null) r(l);else if (i.startTime <= e) r(l), i.sortIndex = i.expirationTime, t(c, i);else break;
      i = n(l);
    }
  }
  function x(e) {
    if (h = false, b(e), !m) {
      if (n(c) !== null) m = true, S || (S = true, O());else {
        var t = n(l);
        t !== null && j(x, t.startTime - e);
      }
    }
  }
  var S = false,
    C = -1,
    w = 5,
    T = -1;
  function E() {
    return g ? true : !(e.unstable_now() - T < w);
  }
  function D() {
    if (g = false, S) {
      var t = e.unstable_now();
      T = t;
      var i = true;
      try {
        e: {
          m = false, h && (h = false, v(C), C = -1), p = true;
          var a = f;
          try {
            t: {
              for (b(t), d = n(c); d !== null && !(d.expirationTime > t && E());) {
                var o = d.callback;
                if (typeof o == `function`) {
                  d.callback = null, f = d.priorityLevel;
                  var s = o(d.expirationTime <= t);
                  if (t = e.unstable_now(), typeof s == `function`) {
                    d.callback = s, b(t), i = true;
                    break t;
                  }
                  d === n(c) && r(c), b(t);
                } else r(c);
                d = n(c);
              }
              if (d !== null) i = true;else {
                var u = n(l);
                u !== null && j(x, u.startTime - t), i = false;
              }
            }
            break e;
          } finally {
            d = null, f = a, p = false;
          }
          i = void 0;
        }
      } finally {
        i ? O() : S = false;
      }
    }
  }
  var O;
  if (typeof y == `function`) O = function () {
    y(D);
  };else if (typeof MessageChannel < `u`) {
    var k = new MessageChannel(),
      A = k.port2;
    k.port1.onmessage = D, O = function () {
      A.postMessage(null);
    };
  } else O = function () {
    _(D, 0);
  };
  function j(t, n) {
    C = _(function () {
      t(e.unstable_now());
    }, n);
  }
  e.unstable_IdlePriority = 5, e.unstable_ImmediatePriority = 1, e.unstable_LowPriority = 4, e.unstable_NormalPriority = 3, e.unstable_Profiling = null, e.unstable_UserBlockingPriority = 2, e.unstable_cancelCallback = function (e) {
    e.callback = null;
  }, e.unstable_forceFrameRate = function (e) {
    0 > e || 125 < e ? console.error(`forceFrameRate takes a positive int between 0 and 125, forcing frame rates higher than 125 fps is not supported`) : w = 0 < e ? Math.floor(1e3 / e) : 5;
  }, e.unstable_getCurrentPriorityLevel = function () {
    return f;
  }, e.unstable_next = function (e) {
    switch (f) {
      case 1:
      case 2:
      case 3:
        var t = 3;
        break;
      default:
        t = f;
    }
    var n = f;
    f = t;
    try {
      return e();
    } finally {
      f = n;
    }
  }, e.unstable_requestPaint = function () {
    g = true;
  }, e.unstable_runWithPriority = function (e, t) {
    switch (e) {
      case 1:
      case 2:
      case 3:
      case 4:
      case 5:
        break;
      default:
        e = 3;
    }
    var n = f;
    f = e;
    try {
      return t();
    } finally {
      f = n;
    }
  }, e.unstable_scheduleCallback = function (r, i, a) {
    var o = e.unstable_now();
    switch (typeof a == `object` && a ? (a = a.delay, a = typeof a == `number` && 0 < a ? o + a : o) : a = o, r) {
      case 1:
        var s = -1;
        break;
      case 2:
        s = 250;
        break;
      case 5:
        s = 0x3fffffff;
        break;
      case 4:
        s = 1e4;
        break;
      default:
        s = 5e3;
    }
    return s = a + s, r = {
      id: u++,
      callback: i,
      priorityLevel: r,
      startTime: a,
      expirationTime: s,
      sortIndex: -1
    }, a > o ? (r.sortIndex = a, t(l, r), n(c) === null && r === n(l) && (h ? (v(C), C = -1) : h = true, j(x, a - o))) : (r.sortIndex = s, t(c, r), m || p || (m = true, S || (S = true, O()))), r;
  }, e.unstable_shouldYield = E, e.unstable_wrapCallback = function (e) {
    var t = f;
    return function () {
      var n = f;
      f = t;
      try {
        return e.apply(this, arguments);
      } finally {
        f = n;
      }
    };
  };
});
var Rm = createCommonJS((e, t) => {
  t.exports = Lm();
});
var zm = createCommonJS(e => {
  var t = requireReact();
  function n(e) {
    var t = `https://react.dev/errors/` + e;
    if (1 < arguments.length) {
      t += `?args[]=` + encodeURIComponent(arguments[1]);
      for (var n = 2; n < arguments.length; n++) t += `&args[]=` + encodeURIComponent(arguments[n]);
    }
    return `Minified React error #` + e + `; visit ` + t + ` for the full message or use the non-minified dev environment for full errors and additional helpful warnings.`;
  }
  function r() {}
  var i = {
      d: {
        f: r,
        r: function () {
          throw Error(n(522));
        },
        D: r,
        C: r,
        L: r,
        m: r,
        X: r,
        S: r,
        M: r
      },
      p: 0,
      findDOMNode: null
    },
    a = Symbol.for(`react.portal`);
  function o(e, t, n) {
    var r = 3 < arguments.length && arguments[3] !== void 0 ? arguments[3] : null;
    return {
      $$typeof: a,
      key: r == null ? null : `` + r,
      children: e,
      containerInfo: t,
      implementation: n
    };
  }
  var s = t.__CLIENT_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE;
  function c(e, t) {
    if (e === `font`) return ``;
    if (typeof t == `string`) return t === `use-credentials` ? t : ``;
  }
  e.__DOM_INTERNALS_DO_NOT_USE_OR_WARN_USERS_THEY_CANNOT_UPGRADE = i, e.createPortal = function (e, t) {
    var r = 2 < arguments.length && arguments[2] !== void 0 ? arguments[2] : null;
    if (!t || t.nodeType !== 1 && t.nodeType !== 9 && t.nodeType !== 11) throw Error(n(299));
    return o(e, t, null, r);
  }, e.flushSync = function (e) {
    var t = s.T,
      n = i.p;
    try {
      if (s.T = null, i.p = 2, e) return e();
    } finally {
      s.T = t, i.p = n, i.d.f();
    }
  }, e.preconnect = function (e, t) {
    typeof e == `string` && (t ? (t = t.crossOrigin, t = typeof t == `string` ? t === `use-credentials` ? t : `` : void 0) : t = null, i.d.C(e, t));
  }, e.prefetchDNS = function (e) {
    typeof e == `string` && i.d.D(e);
  }, e.preinit = function (e, t) {
    if (typeof e == `string` && t && typeof t.as == `string`) {
      var n = t.as,
        r = c(n, t.crossOrigin),
        a = typeof t.integrity == `string` ? t.integrity : void 0,
        o = typeof t.fetchPriority == `string` ? t.fetchPriority : void 0;
      n === `style` ? i.d.S(e, typeof t.precedence == `string` ? t.precedence : void 0, {
        crossOrigin: r,
        integrity: a,
        fetchPriority: o
      }) : n === `script` && i.d.X(e, {
        crossOrigin: r,
        integrity: a,
        fetchPriority: o,
        nonce: typeof t.nonce == `string` ? t.nonce : void 0
      });
    }
  }, e.preinitModule = function (e, t) {
    if (typeof e == `string`) {
      if (typeof t == `object` && t) {
        if (t.as == null || t.as === `script`) {
          var n = c(t.as, t.crossOrigin);
          i.d.M(e, {
            crossOrigin: n,
            integrity: typeof t.integrity == `string` ? t.integrity : void 0,
            nonce: typeof t.nonce == `string` ? t.nonce : void 0
          });
        }
      } else t ?? i.d.M(e);
    }
  }, e.preload = function (e, t) {
    if (typeof e == `string` && typeof t == `object` && t && typeof t.as == `string`) {
      var n = t.as,
        r = c(n, t.crossOrigin);
      i.d.L(e, n, {
        crossOrigin: r,
        integrity: typeof t.integrity == `string` ? t.integrity : void 0,
        nonce: typeof t.nonce == `string` ? t.nonce : void 0,
        type: typeof t.type == `string` ? t.type : void 0,
        fetchPriority: typeof t.fetchPriority == `string` ? t.fetchPriority : void 0,
        referrerPolicy: typeof t.referrerPolicy == `string` ? t.referrerPolicy : void 0,
        imageSrcSet: typeof t.imageSrcSet == `string` ? t.imageSrcSet : void 0,
        imageSizes: typeof t.imageSizes == `string` ? t.imageSizes : void 0,
        media: typeof t.media == `string` ? t.media : void 0
      });
    }
  }, e.preloadModule = function (e, t) {
    if (typeof e == `string`) {
      if (t) {
        var n = c(t.as, t.crossOrigin);
        i.d.m(e, {
          as: typeof t.as == `string` && t.as !== `script` ? t.as : void 0,
          crossOrigin: n,
          integrity: typeof t.integrity == `string` ? t.integrity : void 0
        });
      } else i.d.m(e);
    }
  }, e.requestFormReset = function (e) {
    i.d.r(e);
  }, e.unstable_batchedUpdates = function (e, t) {
    return e(t);
  }, e.useFormState = function (e, t, n) {
    return s.H.useFormState(e, t, n);
  }, e.useFormStatus = function () {
    return s.H.useHostTransitionStatus();
  }, e.version = `19.2.3`;
});
var cte = createCommonJS((e, t) => {
  function n() {
    if (typeof __REACT_DEVTOOLS_GLOBAL_HOOK__ < `u` && typeof __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE == `function`) try {
      __REACT_DEVTOOLS_GLOBAL_HOOK__.checkDCE(n);
    } catch (e) {
      console.error(e);
    }
  }
  n(), t.exports = zm();
});

export { ErrorBoundary, Mu, Qa, React, Rm, Za, ao, co, createErrorHandler, cte, eo, fo, ho, initSentry, io, lo, mo, oo, po, requireReact, ro, so };
