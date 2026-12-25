const __vite__mapDeps = (i, m = __vite__mapDeps, d = m.f || (m.f = ["./ffi.js", "./dist.js", "./module-ES6BEMUI.js", "./chunk-V2S4ZYJR.js", "./module-asyncify-2EFITU5U.js"])) => i.map(i => d[i]);
(function () {
  try {
    var e = typeof window < `u` ? window : typeof global < `u` ? global : typeof globalThis < `u` ? globalThis : typeof self < `u` ? self : {};
    e.SENTRY_RELEASE = {
      id: `desktop@2.0.6`
    };
    var t = new e.Error().stack;
    t && (e._sentryDebugIds = e._sentryDebugIds || {}, e._sentryDebugIds[t] = `dbb2fc7f-2e3e-47a0-8b21-c3341cf41f45`, e._sentryDebugIdIdentifier = `sentry-dbid-dbb2fc7f-2e3e-47a0-8b21-c3341cf41f45`);
  } catch {}
})();
var createObject = Object.create;
var defineProperty = Object.defineProperty;
var getDescriptor = Object.getOwnPropertyDescriptor;
var getOwnNames = Object.getOwnPropertyNames;
var getPrototype = Object.getPrototypeOf;
var hasOwn = Object.prototype.hasOwnProperty;
var createCommonJS = (e, t) => () => (t || (e((t = {
  exports: {}
}).exports, t, t.exports), e = null), t.exports);
var defineExports = (e, n) => {
  let r = Object.setPrototypeOf({}, null);
  for (var i in e) defineProperty(r, i, {
    get: e[i],
    enumerable: true
  });
  return n & 1 || defineProperty(r, Symbol.toStringTag, {
    value: `Module`
  }), n & 2 ? r : Object.preventExtensions(r);
};
var copyProperties = (e, i, o, s) => {
  if (i && typeof i == `object` || typeof i == `function`) for (let c of getOwnNames(i)) !hasOwn.call(e, c) && c !== o && (s = getDescriptor(i, c), defineProperty(e, c, {
    get: s && s.get && !s.configurable ? s.get : () => i[c],
    enumerable: !s || s.enumerable
  }));
  return e;
};
var toESModule = (n, r, o) => (o = n == null ? {} : createObject(getPrototype(n)), copyProperties(r || !n || !n.__esModule || !hasOwn.call(n, `default`) ? defineProperty(o, `default`, {
  value: n,
  enumerable: true
}) : o, n));
var dynamicRequire = (e => typeof require < `u` ? require : typeof Proxy < `u` ? new Proxy(e, {
  get: (e, t) => (typeof require < `u` ? require : e)[t]
}) : e)(function (e) {
  if (typeof require < `u`) return require.apply(this, arguments);
  throw Error('Calling `require` for "' + e + "\" in an environment that doesn't expose the `require` function. See https://rolldown.rs/in-depth/bundling-cjs#require-external-modules for more details.");
});
(function () {
  let e = document.createElement(`link`).relList;
  if (e && e.supports && e.supports(`modulepreload`)) return;
  for (let e of document.querySelectorAll(`link[rel="modulepreload"]`)) n(e);
  new MutationObserver(e => {
    for (let t of e) if (t.type === `childList`) for (let e of t.addedNodes) e.tagName === `LINK` && e.rel === `modulepreload` && n(e);
  }).observe(document, {
    childList: true,
    subtree: true
  });
  function t(e) {
    let t = {};
    return e.integrity && (t.integrity = e.integrity), e.referrerPolicy && (t.referrerPolicy = e.referrerPolicy), t.credentials = e.crossOrigin === `use-credentials` ? `include` : e.crossOrigin === `anonymous` ? `omit` : `same-origin`, t;
  }
  function n(e) {
    if (e.ep) return;
    e.ep = true;
    let n = t(e);
    fetch(e.href, n);
  }
})();
function clamp(e, t, n) {
  return Math.min(Math.max(t, e), n);
}

function easeOutCubic(e) {
  return 1 - (1 - e) ** 3;
}

function p(e, t, n, r) {
  let i = r * r * r,
    a = i * r,
    o = a * r;
  return (1 - 10 * i + 15 * a - 6 * o) * e + (r - 6 * i + 8 * a - 3 * o) * t + (10 * i - 15 * a + 6 * o) * n;
}

function m(e, t, n, r) {
  let i = r * r,
    a = i * r,
    o = a * r;
  return (-30 * i + 60 * a - 30 * o) * e + (1 - 18 * i + 32 * a - 15 * o) * t + (30 * i - 60 * a + 30 * o) * n;
}

function h(e) {
  let t = 1 - e;
  return 16 * e * e * t * t;
}

function g(e) {
  return 32 * e * (1 - e) * (1 - 2 * e);
}

function _(e, t, n, r, i) {
  let a = Math.exp(-r * i),
    o = e.x - t,
    s = (e.velocityX + r * o) * i;
  e.x = t + (o + s) * a, e.velocityX = (e.velocityX - r * s) * a;
  let c = e.y - n,
    l = (e.velocityY + r * c) * i;
  e.y = n + (c + l) * a, e.velocityY = (e.velocityY - r * l) * a;
}

function v(e, t, n, r, i) {
  return Math.abs(e.x - t) < r && Math.abs(e.y - n) < r && Math.abs(e.velocityX) < i && Math.abs(e.velocityY) < i;
}

var cursorPath = `M4.037 4.688a.495.495 0 0 1 .651-.651l16 6.5a.5.5 0 0 1-.063.947l-6.124 1.58a2 2 0 0 0-1.438 1.435l-1.579 6.126a.5.5 0 0 1-.947.063z`;
var b = `M4.42 4.58C8.14 6.48 12.08 7.54 16.03 9.06C19.71 10.69 20.47 14.49 16.98 17.98C13.49 21.47 9.69 20.71 8.06 17.03C6.54 13.08 5.48 9.14 3.58 5.42L10.55 12.39L11.39 11.55ZM13.94 11.91C13.11 11.07 11.75 11.07 10.91 11.91C10.07 12.75 10.07 14.11 10.91 14.94C11.75 15.78 13.11 15.78 13.94 14.94C14.78 14.11 14.78 12.75 13.94 11.91Z`;
var cursorColor = `#607dff`;
var S = `#ffffff`;
var C = `#ffffff`;
var w = `#00000047`;
var T = `Inter`;
var E = .25;
function D(e) {
  let t = Number.parseInt(e.slice(1, 3), 16) / 255,
    n = Number.parseInt(e.slice(3, 5), 16) / 255,
    r = Number.parseInt(e.slice(5, 7), 16) / 255;
  if (k(t, n, r) <= E) return e;
  let i = Math.max(t, n, r),
    a = Math.min(t, n, r),
    o = i - a,
    s = 0;
  o > 0 && i === t ? s = 60 * (((n - r) / o + 6) % 6) : o > 0 && i === n ? s = 60 * ((r - t) / o + 2) : o > 0 && (s = 60 * ((t - n) / o + 4));
  let c = (i + a) / 2,
    l = o === 0 ? 0 : o / (1 - Math.abs(2 * c - 1)),
    u = 0,
    d = c;
  for (let e = 0; e < 16; e++) {
    let e = (u + d) / 2;
    k(O(0, s, l, e), O(8, s, l, e), O(4, s, l, e)) > E ? d = e : u = e;
  }
  return `#${j(O(0, s, l, u))}${j(O(8, s, l, u))}${j(O(4, s, l, u))}`;
}

function O(e, t, n, r) {
  let i = (e + t / 30) % 12;
  return r - n * Math.min(r, 1 - r) * Math.max(-1, Math.min(i - 3, 9 - i, 1));
}

function k(e, t, n) {
  return .2126 * A(e) + .7152 * A(t) + .0722 * A(n);
}

function A(e) {
  return e <= .04045 ? e / 12.92 : ((e + .055) / 1.055) ** 2.4;
}

function j(e) {
  return Math.round(clamp(0, e, 1) * 255).toString(16).padStart(2, `0`);
}

function M(e) {
  let t = e / 24;
  return {
    size: e,
    tipOffsetX: 4 * t,
    tipOffsetY: 5 * t,
    outlineWidth: 1.5 * t,
    shadowOffset: +t,
    shadowBlur: 3 * t,
    labelOffsetX: 17 * t,
    labelOffsetY: 19.5 * t,
    labelPadding: [2.875 * t, 8 * t, 4.125 * t, 8 * t],
    labelGap: 4 * t,
    fontSize: 11 * t
  };
}

var N = 200;
var P = 5e3;
var F = 1500;
var I = 6500;
var L = .1;
var ee = .24;
var te = .08;
var R = .85;
var ne = .15;
var re = .07;
var ie = .025;
var ae = 28;
var oe = 24;
var se = 60;
var ce = .78;
var le = .13;
var ue = .05;
var de = 800;
var fe = 2500;
var pe = 7;
var me = 10;
var he = 5;
var ge = .25;
var _e = 30;
var ve = .05;
var ye = .5;
var be = 120;
var xe = .15;
var Se = 28;
var Ce = 6;
var we = function (e) {
  return e[e.Glide = 0] = `Glide`, e[e.Trace = 1] = `Trace`, e;
}({});
var Te = class {
  style;
  x = 0;
  y = 0;
  velocityX = 0;
  velocityY = 0;
  targetX = 0;
  targetY = 0;
  appearTime;
  lastActivityTime;
  startX = 0;
  startY = 0;
  startVelocityX = 0;
  startVelocityY = 0;
  endX = 0;
  endY = 0;
  arcX = 0;
  arcY = 0;
  elapsed = 0;
  duration = 0;
  correctionPending = false;
  screenScale = 1;
  wanderStepAt = 0;
  wanderGoalX = 0;
  wanderGoalY = 0;
  wander = {
    x: 0,
    y: 0,
    velocityX: 0,
    velocityY: 0
  };
  handedness = Math.random() < .5 ? -1 : 1;
  constructor(e, t) {
    this.style = t, this.lastActivityTime = e;
  }
  isFadedOut(e) {
    return this.appearTime == null || e - this.lastActivityTime > I;
  }
  isRetired(e, t) {
    return !t && this.appearTime != null && e - this.lastActivityTime > I;
  }
  isGliding() {
    return this.elapsed < this.duration;
  }
  needsFrame(e, t) {
    let n = false;
    switch (this.style) {
      case 0:
        {
          let e = this.wander;
          n = this.isGliding() || e.x !== this.wanderGoalX || e.y !== this.wanderGoalY || e.velocityX !== 0 || e.velocityY !== 0;
          break;
        }
      case 1:
        n = !v(this, this.targetX, this.targetY, ve / this.screenScale, ye / this.screenScale);
    }
    let r = e - this.lastActivityTime,
      i = !t && r > P && r < I,
      a = this.appearTime != null && e - this.appearTime < N;
    return n || i || a;
  }
  nextWakeTime(e) {
    return e ? this.wanderStepAt === 0 ? 1 / 0 : this.wanderStepAt : this.lastActivityTime + P;
  }
  activate(e, t, n, r) {
    let i = this.isFadedOut(n);
    if (this.targetX = e, this.targetY = t, this.lastActivityTime = n, this.screenScale = r > 0 ? r : 1, i) this.appearTime = n, this.settle();else switch (this.style) {
      case 0:
        this.planGlide();
    }
    return i;
  }
  settle() {
    this.x = this.targetX, this.y = this.targetY, this.velocityX = 0, this.velocityY = 0, this.elapsed = 0, this.duration = 0, this.correctionPending = false, this.restWander();
  }
  opacity(e, t) {
    let n = e - (this.appearTime ?? e),
      r = t ? 0 : e - this.lastActivityTime;
    return n < N ? easeOutCubic(clamp(0, n / N, 1)) : r > P ? 1 - easeOutCubic(clamp(0, (r - P) / F, 1)) : 1;
  }
  advance(e, t, n, r) {
    let i = Math.min(L, Math.max(0, e));
    switch (this.screenScale = r > 0 ? r : 1, this.style) {
      case 0:
        this.isGliding() ? (this.advanceGlide(i), this.isGliding() || this.advanceWander(0, t, n)) : this.advanceWander(i, t, n);
        break;
      case 1:
        _(this, this.targetX, this.targetY, _e, i), v(this, this.targetX, this.targetY, ve / this.screenScale, ye / this.screenScale) && this.settle();
    }
  }
  planGlide() {
    let e = this.targetX - this.x,
      t = this.targetY - this.y,
      n = Math.hypot(e, t) * this.screenScale,
      r = this.targetX,
      i = this.targetY;
    if (this.correctionPending = false, n > se) {
      let n = -.06 * Math.random(),
        a = ie * (2 * Math.random() - 1),
        o = ae / this.screenScale;
      r += clamp(-o, e * n - t * a, o), i += clamp(-o, t * n + e * a, o), this.correctionPending = true;
    }
    this.planSegment(r, i, ee, te, 1 + ne * (2 * Math.random() - 1), re * Math.random());
  }
  planSegment(e, t, n, r, i, a) {
    let o = e - this.x,
      s = t - this.y,
      c = Math.log2(1 + Math.hypot(o, s) * this.screenScale / oe);
    this.duration = Math.min(R, n + r * c) * i, this.elapsed = 0, this.restWander(), this.startX = this.x, this.startY = this.y, this.startVelocityX = this.velocityX, this.startVelocityY = this.velocityY, this.endX = e, this.endY = t;
    let l = this.handedness * a;
    this.arcX = -s * l, this.arcY = o * l;
  }
  advanceGlide(e) {
    if (this.correctionPending && this.elapsed + e >= this.duration * ce && (this.correctionPending = false, this.planSegment(this.targetX, this.targetY, le, ue, 1, 0)), this.elapsed += e, this.elapsed >= this.duration) {
      this.settle();
      return;
    }
    let t = this.duration,
      n = this.elapsed / t,
      r = h(n),
      i = g(n);
    this.x = p(this.startX, this.startVelocityX * t, this.endX, n) + r * this.arcX, this.y = p(this.startY, this.startVelocityY * t, this.endY, n) + r * this.arcY, this.velocityX = (m(this.startX, this.startVelocityX * t, this.endX, n) + i * this.arcX) / t, this.velocityY = (m(this.startY, this.startVelocityY * t, this.endY, n) + i * this.arcY) / t;
  }
  restWander() {
    this.wanderStepAt = 0, this.wanderGoalX = 0, this.wanderGoalY = 0, this.wander.x = 0, this.wander.y = 0, this.wander.velocityX = 0, this.wander.velocityY = 0;
  }
  advanceWander(e, t, n) {
    if (!t) this.wanderStepAt = 0, this.wanderGoalX = 0, this.wanderGoalY = 0;else if (this.wanderStepAt === 0) this.wanderStepAt = n + de;else if (n >= this.wanderStepAt) {
      this.wanderStepAt = n + fe * (.6 + .8 * Math.random());
      let e = Math.random() * Math.PI * 2,
        t = pe * Math.random(),
        r = this.wanderGoalX + Math.cos(e) * t,
        i = this.wanderGoalY + Math.sin(e) * t,
        a = Math.hypot(r, i);
      a > me && (r *= me / a, i *= me / a), this.wanderGoalX = r, this.wanderGoalY = i;
    }
    let r = this.wander;
    _(r, this.wanderGoalX, this.wanderGoalY, he, e), v(r, this.wanderGoalX, this.wanderGoalY, ge, ye) && (r.x = this.wanderGoalX, r.y = this.wanderGoalY, r.velocityX = 0, r.velocityY = 0), this.x = this.targetX + r.x / this.screenScale, this.y = this.targetY + r.y / this.screenScale, this.velocityX = r.velocityX / this.screenScale, this.velocityY = r.velocityY / this.screenScale;
  }
  static pickTarget(e, t) {
    if (e.width * t < be && e.height * t < be) return {
      x: e.x + e.width * (.5 + xe * (2 * Math.random() - 1)),
      y: e.y + e.height * (.5 + xe * (2 * Math.random() - 1))
    };
    let n = Se / t,
      r = Ce / t,
      i = e.x + Math.min(n, e.width * .5) + r * (2 * Math.random() - 1),
      a = e.y + Math.min(n, e.height * .5) + r * (2 * Math.random() - 1);
    return {
      x: clamp(e.x, i, e.x + e.width),
      y: clamp(e.y, a, e.y + e.height)
    };
  }
};

export { C, D, M, S, T, Te, __vite__mapDeps, b, createCommonJS, cursorColor, cursorPath, defineExports, dynamicRequire, toESModule, w, we };
