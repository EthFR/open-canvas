import { React, TooltipArrow, TooltipDelayGroup, TooltipPopup, TooltipPortal, TooltipPositioner, TooltipRoot, TooltipTrigger, classNames, dNt, jsxRuntime } from "../runtime.js";

var fNt = `0.1.94`;
var sentryRelease = `desktop@2.0.6`;
var apiHostName = `https://api.pencil.dev`;
var mNt = `ws://localhost:3011/editor`;
var $O = `https://pen.dev`;
var hNt = `https://app.pen.dev`;
var analyticsKey = `phc_2wPD6fAAVKHsNwHZW6VjSAYE9ZebYNUA8ybuPhXkGO2`;
var analyticsHost = `https://us.i.posthog.com`;
var sentryDsn = `https://908a8bdbc113924254b644219323ea6f@o4510271844122624.ingest.us.sentry.io/4510271928598528`;
var appName = typeof window > `u` ? `` : window.PENCIL_APP_NAME ?? ``;
function getEditorInitParams() {
  if (typeof window < `u`) return window.electronAPI?.initParams ? window.electronAPI.initParams : window.PENCIL_INIT_PARAMS;
}

var hostVersion = getEditorInitParams()?.hostVersion;
var editorVersion = `${fNt}`;
var tk = dNt.default.getParser(window.navigator.userAgent).getOS();
var SNt = tk.name === `iOS` || tk.name === `Android` || tk.name === `macOS` && window.navigator.maxTouchPoints > 1;
var CNt = typeof window < `u` && !window.vscodeapi && !window.electronAPI;
var wNt = !!window.electronAPI;
var TNt = !!window.vscodeapi;
var platform = {
  os: tk.name ?? `Unknown`,
  isMac: tk.name === `macOS` || tk.name === `iOS`,
  isMobileOS: SNt,
  productName: `OpenCanvas`,
  cmdKey: tk.name === `macOS` || tk.name === `iOS` ? `⌘` : `Ctrl`,
  altKey: tk.name === `macOS` || tk.name === `iOS` ? `⌥` : `Alt`,
  shiftKey: `⇧`,
  isBrowser: CNt,
  isElectron: wNt,
  isVSCode: TNt,
  hasNotificationAPI: typeof Notification < `u`,
  canSendToExternalIDEChat: !!window.vscodeapi && (appName === `Cursor` || appName.startsWith(`Visual Studio Code`)),
  isElectronMac: !(!window.electronAPI || window.vscodeapi) && (tk.name === `macOS` || tk.name === `iOS`),
  isElectronWindows: !(!window.electronAPI || window.vscodeapi) && tk.name === `Windows`,
  isElectronLinux: !(!window.electronAPI || window.vscodeapi) && tk.name === `Linux`,
  isAppleSilicon: !(!window.electronAPI || window.vscodeapi) && (tk.name === `macOS` || tk.name === `iOS`) && window.PENCIL_ARCH === `arm64`
};
var clientType = platform.isElectron ? `desktop` : TNt ? `extension` : `web`;
var ik = platform.isElectron ? 48 : 0;
var ak = `relative rounded-island island-shine bg-island shadow-island`;
var ok = platform.isBrowser ? 52 : ik + 8;
var ENt = `bg-primary text-primary-foreground pointer-events-none w-fit origin-[var(--transform-origin)] rounded-md px-3 py-1.5 text-xs text-balance shadow-md transition-[transform,scale,opacity] data-[starting-style]:scale-95 data-[starting-style]:opacity-0 data-[ending-style]:scale-95 data-[ending-style]:opacity-0 data-[instant]:duration-0`;
var DNt = `bg-inherit size-2 rotate-45 rounded-[2px] data-[side=top]:-bottom-1 data-[side=bottom]:-top-1 data-[side=left]:-right-1 data-[side=right]:-left-1`;
var ONt = `shrink-0 text-primary-foreground/50`;
var kNt = {
  x: 0,
  y: ik,
  width: 1 / 0,
  height: 1 / 0
};
function sk(e) {
  return typeof e == `string` ? e : platform.isMac ? e.join(``) : e.join(`+`);
}

function TooltipProvider({
  delay: e = 500,
  timeout: t = 400,
  children: n
}) {
  return <TooltipDelayGroup delay={e} timeout={t}>{n}</TooltipDelayGroup>;
}

function Tooltip({
  content: e,
  shortcut: t,
  side: n = `top`,
  align: r = `center`,
  sideOffset: i = 6,
  delay: a,
  disabled: o,
  className: s,
  arrowClassName: c,
  triggerProps: tp,
  children: l
}) {
  return e == null || e === `` ? l : <TooltipRoot disabled={o} disableHoverablePopup><TooltipTrigger delay={a} render={l} {...tp} onFocus={e => {
      e.preventBaseUIHandler();
    }} /><TooltipPortal><TooltipPositioner className="z-50" positionMethod="fixed" side={n} align={r} sideOffset={i} collisionBoundary={kNt} collisionPadding={8}><TooltipPopup className={classNames(ENt, t != null && `flex items-center gap-2.5`, s)}>{e}{t != null && <span className={ONt}>{sk(t)}</span>}<TooltipArrow className={classNames(DNt, c)} /></TooltipPopup></TooltipPositioner></TooltipPortal></TooltipRoot>;
}

function ControlledTooltip({
  open: e,
  instant: t = false,
  anchor: n,
  content: r,
  shortcut: i,
  side: a = `top`,
  sideOffset: o = 6
}) {
  return <TooltipRoot open={e} disableHoverablePopup><TooltipPortal><TooltipPositioner className="z-50" positionMethod="fixed" anchor={n} side={a} align="center" sideOffset={o} collisionBoundary={kNt} collisionPadding={8}><TooltipPopup role="tooltip" className={classNames(ENt, t && `duration-0`, `motion-reduce:transition-none`, i != null && `flex items-center gap-2.5`)}>{r}{i != null && <span className={ONt}>{sk(i)}</span>}<TooltipArrow className={DNt} /></TooltipPopup></TooltipPositioner></TooltipPortal></TooltipRoot>;
}

var AnalyticsContext = (0, React.createContext)(void 0);
function AnalyticsProvider({
  analytics: e,
  children: t
}) {
  return <AnalyticsContext.Provider value={e}>{t}</AnalyticsContext.Provider>;
}

function useAnalytics() {
  let e = React.useContext(AnalyticsContext);
  if (!e) throw Error(`useAnalytics must be used inside an AnalyticsProvider`);
  return e;
}

function PNt(e) {
  let t = useAnalytics();
  return React.useSyncExternalStore(t.onFeatureFlags, () => t.isFeatureEnabled(e));
}

var uk = typeof window < `u` ? window : void 0;
var dk = typeof globalThis < `u` ? globalThis : uk;
typeof self > `u` && (dk.self = dk), typeof File > `u` && (dk.File = function () {});
var fk = dk?.navigator;
var pk = dk?.document;
var mk = dk?.location;
var FNt = dk?.fetch;
var INt = dk != null && dk.XMLHttpRequest && `withCredentials` in new dk.XMLHttpRequest() ? dk.XMLHttpRequest : void 0;
var LNt = dk?.AbortController;
var RNt = dk?.CompressionStream;
var hk = fk?.userAgent;
var gk = uk ?? {};
var zNt = `1.383.2`;
var _k = {
  DEBUG: false,
  LIB_VERSION: zNt,
  LIB_NAME: `web`,
  JS_SDK_VERSION: zNt
};
function BNt(e, t, n, r, i, a, o) {
  try {
    var s = e[a](o),
      c = s.value;
  } catch (e) {
    n(e);
    return;
  }
  s.done ? t(c) : Promise.resolve(c).then(r, i);
}

function vk(e) {
  return function () {
    var t = this,
      n = arguments;
    return new Promise(function (r, i) {
      var a = e.apply(t, n);
      function o(e) {
        BNt(a, r, i, o, s, `next`, e);
      }
      function s(e) {
        BNt(a, r, i, o, s, `throw`, e);
      }
      o(void 0);
    });
  };
}

function yk() {
  return yk = Object.assign ? Object.assign.bind() : function (e) {
    for (var t = 1; arguments.length > t; t++) {
      var n = arguments[t];
      for (var r in n) ({}).hasOwnProperty.call(n, r) && (e[r] = n[r]);
    }
    return e;
  }, yk.apply(null, arguments);
}

function VNt(e, t) {
  if (e == null) return {};
  var n = {};
  for (var r in e) if ({}.hasOwnProperty.call(e, r)) {
    if (t.indexOf(r) !== -1) continue;
    n[r] = e[r];
  }
  return n;
}

var bk;
var HNt = function (e) {
  return e.GZipJS = `gzip-js`, e.Base64 = `base64`, e;
}({});
var UNt = [`$snapshot`, `$pageview`, `$pageleave`, `$set`, `survey dismissed`, `survey sent`, `survey shown`, `$identify`, `$groupidentify`, `$create_alias`, `$$client_ingestion_warning`, `$web_experiment_applied`, `$feature_enrollment_update`, `$feature_flag_called`];
var WNt = `NativeGzipValidationError`;
var GNt = e => e.length >= 2 && e[0] === 31 && e[1] === 139;
var KNt = e => !(!e || typeof e != `object`) && (`name` in e ? String(e.name) : ``) === `NotReadableError`;
var xk = e => {
  var t = Error(`Native gzip produced invalid output: ` + e);
  throw t.name = WNt, t;
};
var qNt = function () {
  var e = vk(function* (e, t) {
    18 > e.size && xk(`too-short`);
    var n = new Uint8Array(yield e.slice(0, 10).arrayBuffer());
    GNt(n) && n[2] === 8 || xk(`invalid-header`);
    var r = new DataView(yield e.slice(e.size - 8).arrayBuffer());
    r.getUint32(0, true) !== (e => {
      for (var t = (() => {
          if (bk) return bk;
          bk = [];
          for (var e = 0; 256 > e; e++) {
            for (var t = e, n = 0; 8 > n; n++) t = 1 & t ? 0xedb88320 ^ t >>> 1 : t >>> 1;
            bk[e] = t >>> 0;
          }
          return bk;
        })(), n = 0xffffffff, r = 0; e.length > r; r++) n = t[255 & (n ^ e[r])] ^ n >>> 8;
      return (0xffffffff ^ n) >>> 0;
    })(t) && xk(`invalid-crc`);
    var i = t.length >>> 0;
    r.getUint32(4, true) !== i && xk(`invalid-size`);
  });
  return function (t, n) {
    return e.apply(this, arguments);
  };
}();
function JNt() {
  return JNt = vk(function* (e, t, n) {
    t === void 0 && (t = true);
    try {
      var r = new TextEncoder().encode(e),
        i = new CompressionStream(`gzip`),
        a = i.writable.getWriter(),
        o = a.write(r).then(() => a.close()).catch(function () {
          var e = vk(function* (e) {
            try {
              yield a.abort(e);
            } catch {}
            throw e;
          });
          return function (t) {
            return e.apply(this, arguments);
          };
        }()),
        s = new Response(i.readable).blob(),
        [c] = yield Promise.all([s, o]);
      return yield qNt(c, r), c;
    } catch (e) {
      if (n != null && n.rethrow) throw e;
      return t && console.error(`Failed to gzip compress data`, e), null;
    }
  }), JNt.apply(this, arguments);
}

var YNt = `amazonbot,amazonproductbot,app.hypefactors.com,applebot,archive.org_bot,awariobot,backlinksextendedbot,baiduspider,bingbot,bingpreview,chrome-lighthouse,dataforseobot,deepscan,duckduckbot,facebookexternal,facebookcatalog,http://yandex.com/bots,hubspot,ia_archiver,leikibot,linkedinbot,meta-externalagent,mj12bot,msnbot,nessus,petalbot,pinterest,prerender,rogerbot,screaming frog,sebot-wa,sitebulb,slackbot,slurp,trendictionbot,turnitin,twitterbot,vercel-screenshot,vercelbot,yahoo! slurp,yandexbot,zoombot,bot.htm,bot.php,(bot;,bot/,crawler,ahrefsbot,ahrefssiteaudit,semrushbot,siteauditbot,splitsignalbot,gptbot,oai-searchbot,chatgpt-user,perplexitybot,better uptime bot,sentryuptimebot,uptimerobot,headlesschrome,cypress,google-hoteladsverifier,adsbot-google,apis-google,duplexweb-google,feedfetcher-google,google favicon,google web preview,google-read-aloud,googlebot,googleother,google-cloudvertexbot,googleweblight,mediapartners-google,storebot-google,google-inspectiontool,bytespider`.split(`,`);
var XNt = function (e, t) {
  if (t === void 0 && (t = []), !e) return false;
  var n = e.toLowerCase();
  return YNt.concat(t).some(e => {
    var t = e.toLowerCase();
    return n.indexOf(t) !== -1;
  });
};
function Sk(e, t) {
  return e.indexOf(t) !== -1;
}

var Ck = function (e) {
  return e.trim();
};
var ZNt = function (e) {
  return e.replace(/^\$/, ``);
};
var QNt = Object.prototype;
var $Nt = QNt.hasOwnProperty;
var wk = QNt.toString;
var Tk = Array.isArray || function (e) {
  return wk.call(e) === `[object Array]`;
};
var Ek = e => typeof e == `function`;
var Dk = e => e === Object(e) && !Tk(e);
var Ok = e => {
  if (Dk(e)) {
    for (var t in e) if ($Nt.call(e, t)) return false;
    return true;
  }
  return false;
};
var kk = e => e === void 0;
var Ak = e => wk.call(e) == `[object String]`;
var ePt = e => Ak(e) && e.trim().length === 0;
var jk = e => e === null;
var Mk = e => kk(e) || jk(e);
var Nk = e => wk.call(e) == `[object Number]` && e == e;
var Pk = e => Nk(e) && e > 0;
var Fk = e => wk.call(e) === `[object Boolean]`;
var tPt = e => e instanceof FormData;
var nPt = e => Sk(UNt, e);
function rPt(e) {
  return typeof e != `object` || !e;
}

function Ik(e, t) {
  return {}.toString.call(e) === `[object ` + t + `]`;
}

function iPt(e) {
  return typeof Event < `u` && function (e, t) {
    try {
      return e instanceof t;
    } catch {
      return false;
    }
  }(e, Event);
}

var aPt = [true, `true`, 1, `1`, `yes`];
var oPt = e => Sk(aPt, e);
var sPt = [false, `false`, 0, `0`, `no`];
function Lk(e, t, n, r, i) {
  return t > n && (r.warn(`min cannot be greater than max.`), t = n), Nk(e) ? e > n ? (r.warn(` cannot be  greater than max: ` + n + `. Using max value instead.`), n) : t > e ? (r.warn(` cannot be less than min: ` + t + `. Using min value instead.`), t) : e : (r.warn(` must be a number. using max or fallback. max: ` + n + `, fallback: ` + i), Lk(i || n, t, n, r));
}

var cPt = class {
  constructor(e) {
    this.$t = {}, this.zt = e.zt, this.Zt = Lk(e.bucketSize, 0, 100, e.Gt), this.Qt = Lk(e.refillRate, 0, this.Zt, e.Gt), this.Jt = Lk(e.refillInterval, 0, 864e5, e.Gt);
  }
  Kt(e, t) {
    var n = Math.floor((t - e.lastAccess) / this.Jt);
    n > 0 && (e.tokens = Math.min(e.tokens + n * this.Qt, this.Zt), e.lastAccess += n * this.Jt);
  }
  consumeRateLimit(e) {
    var t,
      n = Date.now(),
      r = String(e),
      i = this.$t[r];
    return i ? this.Kt(i, n) : this.$t[r] = i = {
      tokens: this.Zt,
      lastAccess: n
    }, i.tokens === 0 || (i.tokens--, i.tokens === 0 && ((t = this.zt) == null || t.call(this, e)), i.tokens === 0);
  }
  stop() {
    this.$t = {};
  }
};
var lPt;
var uPt;
var dPt;
var Rk = `Mobile`;
var zk = `iOS`;
var Bk = `Android`;
var Vk = `Tablet`;
var fPt = Bk + ` ` + Vk;
var pPt = `iPad`;
var mPt = `Apple`;
var hPt = mPt + ` Watch`;
var Hk = `Safari`;
var Uk = `BlackBerry`;
var gPt = `Samsung`;
var _Pt = gPt + `Browser`;
var vPt = gPt + ` Internet`;
var Wk = `Chrome`;
var yPt = Wk + ` OS`;
var bPt = Wk + ` ` + zk;
var xPt = `Internet Explorer`;
var SPt = xPt + ` ` + Rk;
var CPt = `Opera`;
var wPt = CPt + ` Mini`;
var TPt = `Edge`;
var EPt = `Microsoft ` + TPt;
var Gk = `Firefox`;
var DPt = Gk + ` ` + zk;
var Kk = `Nintendo`;
var qk = `PlayStation`;
var Jk = `Xbox`;
var OPt = Bk + ` ` + Rk;
var kPt = Rk + ` ` + Hk;
var Yk = `Windows`;
var APt = Yk + ` Phone`;
var jPt = `Nokia`;
var MPt = `Ouya`;
var NPt = `Generic`;
var PPt = NPt + ` ` + Rk.toLowerCase();
var FPt = NPt + ` ` + Vk.toLowerCase();
var IPt = `Konqueror`;
var LPt = `Oculus Browser`;
var Xk = `Vivaldi`;
var RPt = `Yandex`;
var Zk = `Whale`;
var zPt = `DuckDuckGo`;
var BPt = `Pale Moon`;
var Qk = `Waterfox`;
var $k = `Brave`;
var eA = `(\\d+(\\.\\d+)?)`;
var VPt = RegExp(`Version/` + eA);
var HPt = new RegExp(Jk, `i`);
var UPt = RegExp(qk + ` \\w+`, `i`);
var WPt = RegExp(Kk + ` \\w+`, `i`);
var GPt = RegExp(Uk + `|PlayBook|BB10`, `i`);
var KPt = {
  "NT3.51": `NT 3.11`,
  "NT4.0": `NT 4.0`,
  "5.0": `2000`,
  5.1: `XP`,
  5.2: `XP`,
  "6.0": `Vista`,
  6.1: `7`,
  6.2: `8`,
  6.3: `8.1`,
  6.4: `10`,
  "10.0": `10`
};
var qPt = function (e, t, n) {
  return t ||= ``, function (e) {
    return e != null && e.brave ? $k : null;
  }(n) || (Sk(e, ` OPR/`) && Sk(e, `Mini`) ? wPt : Sk(e, ` OPR/`) ? CPt : GPt.test(e) ? Uk : Sk(e, `IE` + Rk) || Sk(e, `WPDesktop`) ? SPt : Sk(e, `OculusBrowser`) ? LPt : Sk(e, _Pt) ? vPt : Sk(e, TPt) || Sk(e, `Edg/`) ? EPt : Sk(e, Xk + `/`) ? Xk : Sk(e, `YaBrowser/`) ? RPt : Sk(e, Zk + `/`) ? Zk : Sk(e, zPt + `/`) || Sk(e, `Ddg/`) ? zPt : Sk(e, `FBIOS`) ? `Facebook ` + Rk : Sk(e, `UCWEB`) || Sk(e, `UCBrowser`) ? `UC Browser` : Sk(e, `CriOS`) ? bPt : Sk(e, `CrMo`) || Sk(e, Wk) ? Wk : Sk(e, Bk) && Sk(e, Hk) ? OPt : Sk(e, `FxiOS`) ? DPt : Sk(e.toLowerCase(), IPt.toLowerCase()) ? IPt : Sk(e, $k + `/`) ? $k : ((e, t) => t && Sk(t, mPt) || function (e) {
    return Sk(e, Hk) && !Sk(e, Wk) && !Sk(e, Bk);
  }(e))(e, t) ? Sk(e, Rk) ? kPt : Hk : Sk(e, `PaleMoon/`) ? BPt : Sk(e, Qk + `/`) ? Qk : Sk(e, Gk) ? Gk : Sk(e, `MSIE`) || Sk(e, `Trident/`) ? xPt : Sk(e, `Gecko`) ? Gk : ``);
};
var JPt = {
  [SPt]: [RegExp(`rv:` + eA)],
  [EPt]: [RegExp(TPt + `?\\/` + eA)],
  [Wk]: [RegExp(`(` + Wk + `|CrMo)\\/` + eA)],
  [bPt]: [RegExp(`CriOS\\/` + eA)],
  "UC Browser": [RegExp(`(UCBrowser|UCWEB)\\/` + eA)],
  [Hk]: [VPt],
  [kPt]: [VPt],
  [CPt]: [RegExp(`(Opera|OPR)\\/` + eA)],
  [Gk]: [RegExp(Gk + `\\/` + eA)],
  [DPt]: [RegExp(`FxiOS\\/` + eA)],
  [IPt]: [RegExp(`Konqueror[:/]?` + eA, `i`)],
  [Uk]: [RegExp(Uk + ` ` + eA), VPt],
  [OPt]: [RegExp(`android\\s` + eA, `i`)],
  [vPt]: [RegExp(_Pt + `\\/` + eA)],
  [LPt]: [RegExp(`OculusBrowser\\/` + eA)],
  [Xk]: [RegExp(Xk + `\\/` + eA)],
  [RPt]: [RegExp(`YaBrowser\\/` + eA)],
  [Zk]: [RegExp(Zk + `\\/` + eA)],
  [$k]: [RegExp($k + `\\/` + eA)],
  [zPt]: [RegExp(`(DuckDuckGo|Ddg)\\/` + eA)],
  [BPt]: [RegExp(`PaleMoon\\/` + eA)],
  [Qk]: [RegExp(Qk + `\\/` + eA)],
  [xPt]: [RegExp(`(rv:|MSIE )` + eA)],
  Mozilla: [RegExp(`rv:` + eA)]
};
var YPt = function (e, t, n) {
  var r = JPt[qPt(e, t, n)];
  if (kk(r)) return null;
  for (var i = 0; r.length > i; i++) {
    var a = e.match(r[i]);
    if (a) return parseFloat(a[a.length - 2]);
  }
  return null;
};
var XPt = [[RegExp(Jk + `; ` + Jk + ` (.*?)[);]`, `i`), e => [Jk, e && e[1] || ``]], [new RegExp(Kk, `i`), [Kk, ``]], [new RegExp(qk, `i`), [qk, ``]], [GPt, [Uk, ``]], [new RegExp(Yk, `i`), (e, t) => {
  if (/Phone/.test(t) || /WPDesktop/.test(t)) return [APt, ``];
  if (new RegExp(Rk).test(t) && !/IEMobile\b/.test(t)) return [Yk + ` ` + Rk, ``];
  var n = /Windows NT ([0-9.]+)/i.exec(t);
  if (n && n[1]) {
    var r = KPt[n[1]] || ``;
    return /arm/i.test(t) && (r = `RT`), [Yk, r];
  }
  return [Yk, ``];
}], [/((iPhone|iPad|iPod).*?OS (\d+)_(\d+)_?(\d+)?|iPhone)/, e => e && e[3] ? [zk, [e[3], e[4], e[5] || `0`].join(`.`)] : [zk, ``]], [/(watch.*\/(\d+\.\d+\.\d+)|watch os,(\d+\.\d+),)/i, e => {
  var t = ``;
  return e && e.length >= 3 && (t = kk(e[2]) ? e[3] : e[2]), [`watchOS`, t];
}], [RegExp(`(` + Bk + ` (\\d+)\\.(\\d+)\\.?(\\d+)?|` + Bk + `)`, `i`), e => e && e[2] ? [Bk, [e[2], e[3], e[4] || `0`].join(`.`)] : [Bk, ``]], [/Mac OS X (\d+)[_.](\d+)[_.]?(\d+)?/i, e => {
  var t = [`Mac OS X`, ``];
  return e && e[1] && (t[1] = [e[1], e[2], e[3] || `0`].join(`.`)), t;
}], [/Mac/i, [`Mac OS X`, ``]], [/CrOS/, [yPt, ``]], [/Linux|debian/i, [`Linux`, ``]]];
var ZPt = function (e) {
  return WPt.test(e) ? Kk : UPt.test(e) ? qk : HPt.test(e) ? Jk : new RegExp(MPt, `i`).test(e) ? MPt : RegExp(`(` + APt + `|WPDesktop)`, `i`).test(e) ? APt : /iPad/.test(e) ? pPt : /iPod/.test(e) ? `iPod Touch` : /iPhone/.test(e) ? `iPhone` : /(watch)(?: ?os[,/]|\d,\d\/)[\d.]+/i.test(e) ? hPt : GPt.test(e) ? Uk : /(kobo)\s(ereader|touch)/i.test(e) ? `Kobo` : new RegExp(jPt, `i`).test(e) ? jPt : /(kf[a-z]{2}wi|aeo[c-r]{2})( bui|\))/i.test(e) || /(kf[a-z]+)( bui|\)).+silk\//i.test(e) ? `Kindle Fire` : /(Android|ZTE)/i.test(e) ? new RegExp(Rk).test(e) && !/(9138B|TB782B|Nexus [97]|pixel c|HUAWEISHT|BTV|noble nook|smart ultra 6)/i.test(e) || /pixel[\daxl ]{1,6}/i.test(e) && !/pixel c/i.test(e) || /(huaweimed-al00|tah-|APA|SM-G92|i980|zte|U304AA)/i.test(e) || /lmy47v/i.test(e) && !/QTAQZ3/i.test(e) ? Bk : fPt : RegExp(`(pda|` + Rk + `)`, `i`).test(e) ? PPt : new RegExp(Vk, `i`).test(e) && !RegExp(Vk + ` pc`, `i`).test(e) ? FPt : ``;
};
var QPt = e => e instanceof Error;
var $Pt = {
  trace: {
    text: `TRACE`,
    number: 1
  },
  debug: {
    text: `DEBUG`,
    number: 5
  },
  info: {
    text: `INFO`,
    number: 9
  },
  warn: {
    text: `WARN`,
    number: 13
  },
  error: {
    text: `ERROR`,
    number: 17
  },
  fatal: {
    text: `FATAL`,
    number: 21
  }
};
var eFt = $Pt.info;
function tFt(e) {
  if (Fk(e)) return {
    boolValue: e
  };
  if (typeof e == `number`) return Number.isFinite(e) ? Number.isInteger(e) ? {
    intValue: e
  } : {
    doubleValue: e
  } : {
    stringValue: String(e)
  };
  if (typeof e == `string`) return {
    stringValue: e
  };
  if (Tk(e)) return {
    arrayValue: {
      values: e.map(e => tFt(e))
    }
  };
  try {
    return {
      stringValue: JSON.stringify(e)
    };
  } catch {
    return {
      stringValue: String(e)
    };
  }
}

function nFt(e) {
  var t = [];
  for (var n in e) {
    var r = e[n];
    jk(r) || kk(r) || t.push({
      key: n,
      value: tFt(r)
    });
  }
  return t;
}

function rFt(e) {
  var t = globalThis._posthogChunkIds;
  if (t) {
    var n = Object.keys(t);
    return dPt && n.length === uPt || (uPt = n.length, dPt = n.reduce((n, r) => {
      lPt ||= {};
      var i = lPt[r];
      if (i) n[i[0]] = i[1];else for (var a = e(r), o = a.length - 1; o >= 0; o--) {
        var s = a[o]?.filename,
          c = t[r];
        if (s && c) {
          n[s] = c, lPt[r] = [s, c];
          break;
        }
      }
      return n;
    }, {})), dPt;
  }
}

var iFt = class {
  constructor(e, t, n) {
    n === void 0 && (n = []), this.coercers = e, this.stackParser = t, this.modifiers = n;
  }
  buildFromUnknown(e, t) {
    t === void 0 && (t = {});
    var n = t && t.mechanism || {
        handled: true,
        type: `generic`
      },
      r = this.buildCoercingContext(n, t, 0).apply(e),
      i = this.buildParsingContext(t),
      a = this.parseStacktrace(r, i);
    return {
      $exception_list: this.convertToExceptionList(a, n),
      $exception_level: `error`
    };
  }
  modifyFrames(e) {
    var t = this;
    return vk(function* () {
      for (var n of e) n.stacktrace && n.stacktrace.frames && Tk(n.stacktrace.frames) && (n.stacktrace.frames = yield t.applyModifiers(n.stacktrace.frames));
      return e;
    })();
  }
  coerceFallback(e) {
    return {
      type: `Error`,
      value: `Unknown error`,
      stack: e.syntheticException?.stack,
      synthetic: true
    };
  }
  parseStacktrace(e, t) {
    var n, r;
    return e.cause != null && (n = this.parseStacktrace(e.cause, t)), e.stack != `` && e.stack != null && (r = this.applyChunkIds(this.stackParser(e.stack, e.synthetic ? t.skipFirstLines : 0), t.chunkIdMap)), yk({}, e, {
      cause: n,
      stack: r
    });
  }
  applyChunkIds(e, t) {
    return e.map(e => (e.filename && t && (e.chunk_id = t[e.filename]), e));
  }
  applyCoercers(e, t) {
    for (var n of this.coercers) if (n.match(e)) return n.coerce(e, t);
    return this.coerceFallback(t);
  }
  applyModifiers(e) {
    var t = this;
    return vk(function* () {
      var n = e;
      for (var r of t.modifiers) n = yield r(n);
      return n;
    })();
  }
  convertToExceptionList(e, t) {
    var n,
      r,
      i = {
        type: e.type,
        value: e.value,
        mechanism: {
          type: t.type ?? `generic`,
          handled: (n = t.handled) == null || n,
          synthetic: (r = e.synthetic) != null && r
        }
      };
    e.stack && (i.stacktrace = {
      type: `raw`,
      frames: e.stack
    });
    var a = [i];
    return e.cause != null && a.push(...this.convertToExceptionList(e.cause, yk({}, t, {
      handled: true
    }))), a;
  }
  buildParsingContext(e) {
    return {
      chunkIdMap: rFt(this.stackParser),
      skipFirstLines: e.skipFirstLines ?? 1
    };
  }
  buildCoercingContext(e, t, n) {
    n === void 0 && (n = 0);
    var r = (n, r) => {
      if (4 >= r) {
        var i = this.buildCoercingContext(e, t, r);
        return this.applyCoercers(n, i);
      }
    };
    return yk({}, t, {
      syntheticException: n == 0 ? t.syntheticException : void 0,
      mechanism: e,
      apply: e => r(e, n),
      next: e => r(e, n + 1)
    });
  }
};
var tA = `?`;
function aFt(e, t, n, r, i) {
  var a = {
    platform: e,
    filename: t,
    function: n === `<anonymous>` ? tA : n,
    in_app: true
  };
  return kk(r) || (a.lineno = r), kk(i) || (a.colno = i), a;
}

var oFt = (e, t) => {
  var n = e.indexOf(`safari-extension`) !== -1,
    r = e.indexOf(`safari-web-extension`) !== -1;
  return n || r ? [e.indexOf(`@`) === -1 ? tA : e.split(`@`)[0], n ? `safari-extension:` + t : `safari-web-extension:` + t] : [e, t];
};
var sFt = /^\s*at (\S+?)(?::(\d+))(?::(\d+))\s*$/i;
var cFt = /^\s*at (?:(.+?\)(?: \[.+\])?|.*?) ?\((?:address at )?)?(?:async )?((?:<anonymous>|[-a-z]+:|.*bundle|\/)?.*?)(?::(\d+))?(?::(\d+))?\)?\s*$/i;
var lFt = /\((\S*)(?::(\d+))(?::(\d+))\)/;
var uFt = (e, t) => {
  var n = sFt.exec(e);
  if (n) {
    var [, r, i, a] = n;
    return aFt(t, r, tA, +i, +a);
  }
  var o = cFt.exec(e);
  if (o) {
    if (o[2] && o[2].indexOf(`eval`) === 0) {
      var s = lFt.exec(o[2]);
      s && (o[2] = s[1], o[3] = s[2], o[4] = s[3]);
    }
    var [c, l] = oFt(o[1] || tA, o[2]);
    return aFt(t, l, c, o[3] ? +o[3] : void 0, o[4] ? +o[4] : void 0);
  }
};
var dFt = /^\s*(.*?)(?:\((.*?)\))?(?:^|@)?((?:[-a-z]+)?:\/.*?|\[native code\]|[^@]*(?:bundle|\d+\.js)|\/[\w\-. /=]+)(?::(\d+))?(?::(\d+))?\s*$/i;
var fFt = /(\S+) line (\d+)(?: > eval line \d+)* > eval/i;
var pFt = (e, t) => {
  var n = dFt.exec(e);
  if (n) {
    if (n[3] && n[3].indexOf(` > eval`) > -1) {
      var r = fFt.exec(n[3]);
      r && (n[1] = n[1] || `eval`, n[3] = r[1], n[4] = r[2], n[5] = ``);
    }
    var i = n[3],
      a = n[1] || tA;
    return [a, i] = oFt(a, i), aFt(t, i, a, n[4] ? +n[4] : void 0, n[5] ? +n[5] : void 0);
  }
};
var mFt = /\(error: (.*)\)/;
var hFt = class {
  match(e) {
    return this.isDOMException(e) || this.isDOMError(e);
  }
  coerce(e, t) {
    var n = Ak(e.stack);
    return {
      type: this.getType(e),
      value: this.getValue(e),
      stack: n ? e.stack : void 0,
      cause: e.cause ? t.next(e.cause) : void 0,
      synthetic: false
    };
  }
  getType(e) {
    return this.isDOMError(e) ? `DOMError` : `DOMException`;
  }
  getValue(e) {
    var t = e.name || (this.isDOMError(e) ? `DOMError` : `DOMException`);
    return e.message ? t + `: ` + e.message : t;
  }
  isDOMException(e) {
    return Ik(e, `DOMException`);
  }
  isDOMError(e) {
    return Ik(e, `DOMError`);
  }
};
var gFt = class {
  match(e) {
    return (e => e instanceof Error)(e);
  }
  coerce(e, t) {
    return {
      type: this.getType(e),
      value: this.getMessage(e, t),
      stack: this.getStack(e),
      cause: e.cause ? t.next(e.cause) : void 0,
      synthetic: false
    };
  }
  getType(e) {
    return e.name || e.constructor.name;
  }
  getMessage(e, t) {
    var n = e.message;
    return String(n.error && typeof n.error.message == `string` ? n.error.message : n);
  }
  getStack(e) {
    return e.stacktrace || e.stack || void 0;
  }
};
var _Ft = class {
  constructor() {}
  match(e) {
    return Ik(e, `ErrorEvent`) && e.error != null;
  }
  coerce(e, t) {
    return t.apply(e.error) || {
      type: `ErrorEvent`,
      value: e.message,
      stack: t.syntheticException?.stack,
      synthetic: true
    };
  }
};
var vFt = /^(?:[Uu]ncaught (?:exception: )?)?(?:((?:Eval|Internal|Range|Reference|Syntax|Type|URI|)Error): )?(.*)$/i;
var yFt = class {
  match(e) {
    return typeof e == `string`;
  }
  coerce(e, t) {
    var [n, r] = this.getInfos(e);
    return {
      type: n ?? `Error`,
      value: r ?? e,
      stack: t.syntheticException?.stack,
      synthetic: true
    };
  }
  getInfos(e) {
    var t = `Error`,
      n = e,
      r = e.match(vFt);
    return r && (t = r[1], n = r[2]), [t, n];
  }
};
var bFt = [`fatal`, `error`, `warning`, `log`, `info`, `debug`];
function xFt(e, t) {
  t === void 0 && (t = 40);
  var n = Object.keys(e);
  if (n.sort(), !n.length) return `[object has no keys]`;
  for (var r = n.length; r > 0; r--) {
    var i = n.slice(0, r).join(`, `);
    if (t >= i.length) return r === n.length ? i : i.length > t ? i.slice(0, t) + `...` : i;
  }
  return ``;
}

var SFt = class {
  match(e) {
    return typeof e == `object` && !!e;
  }
  coerce(e, t) {
    var n = this.getErrorPropertyFromObject(e);
    return n ? t.apply(n) : {
      type: this.getType(e),
      value: this.getValue(e),
      stack: t.syntheticException?.stack,
      level: this.isSeverityLevel(e.level) ? e.level : `error`,
      synthetic: true
    };
  }
  getType(e) {
    return iPt(e) ? e.constructor.name : `Error`;
  }
  getValue(e) {
    if (`name` in e && typeof e.name == `string`) {
      var t = `'` + e.name + `' captured as exception`;
      return `message` in e && typeof e.message == `string` && (t += ` with message: '` + e.message + `'`), t;
    }
    if (`message` in e && typeof e.message == `string`) return e.message;
    var n = this.getObjectClassName(e);
    return (n && n !== `Object` ? `'` + n + `'` : `Object`) + ` captured as exception with keys: ` + xFt(e);
  }
  isSeverityLevel(e) {
    return Ak(e) && !ePt(e) && bFt.indexOf(e) >= 0;
  }
  getErrorPropertyFromObject(e) {
    for (var t in e) if ({}.hasOwnProperty.call(e, t)) {
      var n = e[t];
      if (QPt(n)) return n;
    }
  }
  getObjectClassName(e) {
    try {
      var t = Object.getPrototypeOf(e);
      return t ? t.constructor.name : void 0;
    } catch {
      return;
    }
  }
};
var CFt = class {
  match(e) {
    return iPt(e);
  }
  coerce(e, t) {
    var n = e.constructor.name;
    return {
      type: n,
      value: n + ` captured as exception with keys: ` + xFt(e),
      stack: t.syntheticException?.stack,
      synthetic: true
    };
  }
};
var wFt = class {
  match(e) {
    return rPt(e);
  }
  coerce(e, t) {
    return {
      type: `Error`,
      value: `Primitive value captured as exception: ` + String(e),
      stack: t.syntheticException?.stack,
      synthetic: true
    };
  }
};
var TFt = class {
  match(e) {
    return Ik(e, `PromiseRejectionEvent`) || this.isCustomEventWrappingRejection(e);
  }
  isCustomEventWrappingRejection(e) {
    if (!iPt(e)) return false;
    try {
      var t = e.detail;
      return typeof t == `object` && !!t && `reason` in t;
    } catch {
      return false;
    }
  }
  coerce(e, t) {
    var n = this.getUnhandledRejectionReason(e);
    return rPt(n) ? {
      type: `UnhandledRejection`,
      value: `Non-Error promise rejection captured with value: ` + String(n),
      stack: t.syntheticException?.stack,
      synthetic: true
    } : t.apply(n);
  }
  getUnhandledRejectionReason(e) {
    try {
      if (`reason` in e) return e.reason;
      if (`detail` in e && e.detail != null && typeof e.detail == `object` && `reason` in e.detail) return e.detail.reason;
    } catch {}
    return e;
  }
};
var nA = `$message`;
var rA = `$timestamp`;
var EFt = new Set([nA, rA]);
var DFt = {
  enabled: true,
  max_bytes: 32768
};
function iA(e) {
  return e ? {
    enabled: e.enabled ?? DFt.enabled,
    max_bytes: kFt(e.max_bytes, DFt.max_bytes)
  } : yk({}, DFt);
}

var OFt = class {
  constructor(e) {
    this.Yt = [], this.Xt = 0, this.qt = iA(e);
  }
  setConfig(e) {
    this.qt = iA(e), this.er();
  }
  add(e) {
    var t = function (e) {
      var t = function (e) {
        var t = new WeakSet();
        try {
          return JSON.stringify(e, (e, n) => {
            if (typeof n == `bigint`) return n.toString();
            if (typeof n != `function` && typeof n != `symbol`) {
              if (n instanceof Date) return n.toISOString();
              if (n instanceof Error) return {
                name: n.name,
                message: n.message,
                stack: n.stack
              };
              if (n && typeof n == `object`) {
                if (t.has(n)) return `[Circular]`;
                t.add(n);
              }
              return n;
            }
          });
        } catch {
          return;
        }
      }(e);
      if (t) try {
        var n = JSON.parse(t);
        if (!Dk(n)) return;
        var r = n,
          i = r[nA],
          a = r[rA];
        return !Ak(i) || i.trim().length === 0 || !Ak(a) && !Nk(a) ? void 0 : {
          step: r,
          json: t
        };
      } catch {
        return;
      }
    }(e);
    if (t) {
      var n = function (e) {
        if (typeof TextEncoder < `u`) return new TextEncoder().encode(e).length;
        for (var t = encodeURIComponent(e), n = 0, r = 0; t.length > r; r++) t[r] === `%` ? (n += 1, r += 2) : n += 1;
        return n;
      }(t.json);
      n > this.qt.max_bytes || (this.Yt.push({
        step: t.step,
        bytes: n
      }), this.Xt += n, this.er());
    }
  }
  getAttachable() {
    return this.Yt.map(e => e.step);
  }
  clear() {
    this.Yt = [], this.Xt = 0;
  }
  size() {
    return this.Yt.length;
  }
  er() {
    for (; this.Xt > this.qt.max_bytes && this.Yt.length > 0;) {
      var e = this.Yt.shift();
      e && (this.Xt -= e.bytes);
    }
  }
};
function kFt(e, t) {
  if (!Nk(e) || e === 1 / 0 || e === -1 / 0) return t;
  var n = Math.floor(e);
  return 0 > n ? t : n;
}

var AFt = function (e, t) {
  var {
      debugEnabled: n
    } = t === void 0 ? {} : t,
    r = {
      k(t) {
        if (uk && (_k.DEBUG || gk.POSTHOG_DEBUG || n) && !kk(uk.console) && uk.console) {
          for (var r = (`__rrweb_original__` in uk.console[t]) ? uk.console[t].__rrweb_original__ : uk.console[t], i = arguments.length, a = Array(i > 1 ? i - 1 : 0), o = 1; i > o; o++) a[o - 1] = arguments[o];
          r(e, ...a);
        }
      },
      debug() {
        for (var e = arguments.length, t = Array(e), n = 0; e > n; n++) t[n] = arguments[n];
        r.k(`debug`, ...t);
      },
      info() {
        for (var e = arguments.length, t = Array(e), n = 0; e > n; n++) t[n] = arguments[n];
        r.k(`log`, ...t);
      },
      warn() {
        for (var e = arguments.length, t = Array(e), n = 0; e > n; n++) t[n] = arguments[n];
        r.k(`warn`, ...t);
      },
      error() {
        for (var e = arguments.length, t = Array(e), n = 0; e > n; n++) t[n] = arguments[n];
        r.k(`error`, ...t);
      },
      critical() {
        for (var t = arguments.length, n = Array(t), r = 0; t > r; r++) n[r] = arguments[r];
        console.error(e, ...n);
      },
      uninitializedWarning(e) {
        r.error(`You must initialize PostHog before calling ` + e);
      },
      createLogger: (t, n) => AFt(e + ` ` + t, n)
    };
  return r;
};
var aA = AFt(`[PostHog.js]`);
var oA = aA.createLogger;
var jFt = oA(`[ExternalScriptsLoader]`);
var MFt = (e, t, n) => {
  if (e.config.disable_external_dependency_loading) return jFt.warn(t + ` was requested but loading of external scripts is disabled.`), n(`Loading of external scripts is disabled`);
  var r = pk?.querySelectorAll(`script`);
  if (r) {
    for (var i, a = function () {
        if (r[o].src === t) {
          var e = r[o];
          return e.__posthog_loading_callback_fired ? {
            v: n()
          } : (e.addEventListener(`load`, t => {
            e.__posthog_loading_callback_fired = true, n(void 0, t);
          }), e.onerror = e => n(e), {
            v: void 0
          });
        }
      }, o = 0; r.length > o; o++) if (i = a()) return i.v;
  }
  var s = () => {
    if (!pk) return n(`document not found`);
    var r = pk.createElement(`script`);
    if (r.type = `text/javascript`, r.crossOrigin = `anonymous`, r.src = t, r.onload = e => {
      r.__posthog_loading_callback_fired = true, n(void 0, e);
    }, r.onerror = e => n(e), e.config.prepare_external_dependency_script && (r = e.config.prepare_external_dependency_script(r)), !r) return n(`prepare_external_dependency_script returned null`);
    if (e.config.external_scripts_inject_target === `head`) pk.head.appendChild(r);else {
      var i,
        a = pk.querySelectorAll(`body > script`);
      a.length > 0 ? (i = a[0].parentNode) == null || i.insertBefore(r, a[0]) : pk.body.appendChild(r);
    }
  };
  pk != null && pk.body ? s() : pk?.addEventListener(`DOMContentLoaded`, s);
};
gk.__PosthogExtensions__ = gk.__PosthogExtensions__ || {}, gk.__PosthogExtensions__.loadExternalDependency = (e, t, n) => {
  if (t !== `remote-config`) {
    var r;
    if (e.config.__preview_external_dependency_versioned_paths) r = e.requestRouter.endpointFor(`assets`, `/static/` + e.version + `/` + t + `.js`);else {
      var i = `/static/` + t + `.js?v=` + e.version;
      if (t === `toolbar`) {
        var a = 3e5;
        i = i + `&t=` + Math.floor(Date.now() / a) * a;
      }
      r = e.requestRouter.endpointFor(`assets`, i);
    }
    MFt(e, r, n);
  } else MFt(e, e.requestRouter.endpointFor(`assets`, `/array/` + e.config.token + `/config.js`), n);
}, gk.__PosthogExtensions__.loadSiteApp = (e, t, n) => {
  MFt(e, e.requestRouter.endpointFor(`api`, t), n);
};
var NFt = `$people_distinct_id`;
var sA = `$device_id`;
var cA = `__alias`;
var lA = `__timers`;
var PFt = `$autocapture_disabled_server_side`;
var FFt = `$heatmaps_enabled_server_side`;
var IFt = `$exception_capture_enabled_server_side`;
var LFt = `$error_tracking_suppression_rules`;
var RFt = `$error_tracking_capture_extension_exceptions`;
var zFt = `$web_vitals_enabled_server_side`;
var BFt = `$dead_clicks_enabled_server_side`;
var VFt = `$product_tours_enabled_server_side`;
var HFt = `$web_vitals_allowed_metrics`;
var uA = `$session_recording_remote_config`;
var UFt = `$replay_override_sampling`;
var WFt = `$replay_override_linked_flag`;
var GFt = `$replay_override_url_trigger`;
var KFt = `$replay_override_event_trigger`;
var dA = `$sesid`;
var qFt = `$session_is_sampled`;
var fA = `$enabled_feature_flags`;
var pA = `$active_feature_flags`;
var mA = `$early_access_features`;
var JFt = `$feature_flag_details`;
var YFt = `$feature_flag_payloads`;
var XFt = `$feature_flag_request_id`;
var hA = `$override_feature_flags`;
var gA = `$override_feature_flag_payloads`;
var _A = `$stored_person_properties`;
var vA = `$stored_group_properties`;
var ZFt = `$surveys`;
var QFt = `$surveys_loaded_at`;
var $Ft = `$surveys_activated`;
var yA = `ph_product_tours`;
var bA = `$flag_call_reported`;
var eIt = `$flag_call_reported_session_id`;
var tIt = `$feature_flag_errors`;
var xA = `$feature_flag_evaluated_at`;
var SA = `$user_state`;
var nIt = `$client_session_props`;
var rIt = `$capture_rate_limit`;
var iIt = `$initial_campaign_params`;
var aIt = `$initial_referrer_info`;
var CA = `$initial_person_info`;
var wA = `$epp`;
var oIt = `__POSTHOG_TOOLBAR__`;
var TA = `$posthog_cookieless`;
var sIt = `$sdk_debug_extensions_init_method`;
var cIt = `$sdk_debug_extensions_init_time_ms`;
var lIt = `$sdk_debug_recording_script_not_loaded`;
var uIt = `PostHog loadExternalDependency extension not found.`;
var EA = `on_reject`;
var DA = `always`;
var OA = `anonymous`;
var kA = `identified`;
var dIt = `identified_only`;
var AA = `visibilitychange`;
var jA = `beforeunload`;
var MA = `$pageview`;
var fIt = `$pageleave`;
var pIt = `$identify`;
var mIt = `$groupidentify`;
function NA(e, t) {
  Tk(e) && e.forEach(t);
}

function PA(e, t) {
  if (!Mk(e)) {
    if (Tk(e)) e.forEach(t);else if (tPt(e)) e.forEach((e, n) => t(e, n));else for (var n in e) $Nt.call(e, n) && t(e[n], n);
  }
}

var FA = function (e) {
  for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; t > r; r++) n[r - 1] = arguments[r];
  for (var i of n) for (var a in i) i[a] !== void 0 && (e[a] = i[a]);
  return e;
};
function IA(e) {
  for (var t = Object.keys(e), n = t.length, r = Array(n); n--;) r[n] = [t[n], e[t[n]]];
  return r;
}

var hIt = function (e) {
  try {
    return e();
  } catch {
    return;
  }
};
var gIt = function (e) {
  return function () {
    try {
      for (var t = arguments.length, n = Array(t), r = 0; t > r; r++) n[r] = arguments[r];
      return e.apply(this, n);
    } catch (e) {
      aA.critical(`Implementation error. Please turn on debug mode and open a ticket on https://app.posthog.com/home#panel=support%3Asupport%3A.`), aA.critical(e);
    }
  };
};
var _It = function (e) {
  var t = {};
  return PA(e, function (e, n) {
    (Ak(e) && e.length > 0 || Nk(e)) && (t[n] = e);
  }), t;
};
var vIt = [`herokuapp.com`, `vercel.app`, `netlify.app`];
function yIt(e) {
  var t = e?.hostname;
  if (!Ak(t)) return false;
  var n = t.split(`.`).slice(-2).join(`.`);
  for (var r of vIt) if (n === r) return false;
  return true;
}

function LA(e, t, n, r) {
  var {
    capture: i = false,
    passive: a = true
  } = r ?? {};
  e?.addEventListener(t, n, {
    capture: i,
    passive: a
  });
}

function bIt(e) {
  return e.name === `ph_toolbar_internal`;
}

Math.trunc || (Math.trunc = function (e) {
  return 0 > e ? Math.ceil(e) : Math.floor(e);
}), Number.isInteger || (Number.isInteger = function (e) {
  return Nk(e) && isFinite(e) && Math.floor(e) === e;
});
var xIt = class e {
  constructor(e) {
    if (this.bytes = e, e.length !== 16) throw TypeError(`not 128-bit length`);
  }
  static fromFieldsV7(t, n, r, i) {
    if (!Number.isInteger(t) || !Number.isInteger(n) || !Number.isInteger(r) || !Number.isInteger(i) || 0 > t || 0 > n || 0 > r || 0 > i || t > 0xffffffffffff || n > 4095 || r > 0x3fffffff || i > 0xffffffff) throw RangeError(`invalid field value`);
    var a = new Uint8Array(16);
    return a[0] = t / 2 ** 40, a[1] = t / 2 ** 32, a[2] = t / 2 ** 24, a[3] = t / 2 ** 16, a[4] = t / 256, a[5] = t, a[6] = 112 | n >>> 8, a[7] = n, a[8] = 128 | r >>> 24, a[9] = r >>> 16, a[10] = r >>> 8, a[11] = r, a[12] = i >>> 24, a[13] = i >>> 16, a[14] = i >>> 8, a[15] = i, new e(a);
  }
  toString() {
    for (var e = ``, t = 0; this.bytes.length > t; t++) e = e + (this.bytes[t] >>> 4).toString(16) + (15 & this.bytes[t]).toString(16), t !== 3 && t !== 5 && t !== 7 && t !== 9 || (e += `-`);
    if (e.length !== 36) throw Error(`Invalid UUIDv7 was generated`);
    return e;
  }
  clone() {
    return new e(this.bytes.slice(0));
  }
  equals(e) {
    return this.compareTo(e) === 0;
  }
  compareTo(e) {
    for (var t = 0; 16 > t; t++) {
      var n = this.bytes[t] - e.bytes[t];
      if (n !== 0) return Math.sign(n);
    }
    return 0;
  }
};
var SIt = class {
  constructor() {
    this.S = 0, this.C = 0, this.I = new TIt();
  }
  generate() {
    var e = this.generateOrAbort();
    if (kk(e)) {
      this.S = 0;
      var t = this.generateOrAbort();
      if (kk(t)) throw Error(`Could not generate UUID after timestamp reset`);
      return t;
    }
    return e;
  }
  generateOrAbort() {
    var e = Date.now();
    if (e > this.S) this.S = e, this.T();else {
      if (this.S >= e + 1e4) return;
      this.C++, this.C > 0x3ffffffffff && (this.S++, this.T());
    }
    return xIt.fromFieldsV7(this.S, Math.trunc(this.C / 2 ** 30), this.C & 2 ** 30 - 1, this.I.nextUint32());
  }
  T() {
    this.C = 1024 * this.I.nextUint32() + (1023 & this.I.nextUint32());
  }
};
var CIt;
var wIt = e => {
  if (typeof UUIDV7_DENY_WEAK_RNG < `u` && UUIDV7_DENY_WEAK_RNG) throw Error(`no cryptographically strong RNG available`);
  for (var t = 0; e.length > t; t++) e[t] = 65536 * Math.trunc(65536 * Math.random()) + Math.trunc(65536 * Math.random());
  return e;
};
uk && !kk(uk.crypto) && crypto.getRandomValues && (wIt = e => crypto.getRandomValues(e));
var TIt = class {
  constructor() {
    this.M = new Uint32Array(8), this.R = 1 / 0;
  }
  nextUint32() {
    return this.M.length > this.R || (wIt(this.M), this.R = 0), this.M[this.R++];
  }
};
var RA = () => EIt().toString();
var EIt = () => (CIt ||= new SIt()).generate();
var zA = ``;
var DIt = /[a-z0-9][a-z0-9-]+\.[a-z]{2,}$/i;
var BA = {
  O: () => !!pk,
  D(e) {
    aA.error(`cookieStore error: ` + e);
  },
  A(e) {
    if (pk) {
      try {
        for (var t = e + `=`, n = pk.cookie.split(`;`).filter(e => e.length), r = 0; n.length > r; r++) {
          for (var i = n[r]; i.charAt(0) == ` `;) i = i.substring(1, i.length);
          if (i.indexOf(t) === 0) return decodeURIComponent(i.substring(t.length, i.length));
        }
      } catch {}
      return null;
    }
  },
  F(e) {
    var t;
    try {
      t = JSON.parse(BA.A(e)) || {};
    } catch {}
    return t;
  },
  N(e, t, n, r, i) {
    if (!pk) return false;
    try {
      var a = ``,
        o = ``,
        s = function (e, t) {
          if (t) {
            var n = function (e, t) {
              if (t === void 0 && (t = pk), zA) return zA;
              if (!t || [`localhost`, `127.0.0.1`].includes(e)) return ``;
              for (var n = e.split(`.`), r = Math.min(n.length, 8), i = `dmn_chk_` + RA(); !zA && r--;) {
                var a = n.slice(r).join(`.`),
                  o = i + `=1;domain=.` + a + `;path=/`;
                t.cookie = o + `;max-age=3`, t.cookie.includes(i) && (t.cookie = o + `;max-age=0`, zA = a);
              }
              return zA;
            }(e);
            if (!n) {
              var r = (e => {
                var t = e.match(DIt);
                return t ? t[0] : ``;
              })(e);
              r !== n && aA.info(`Warning: cookie subdomain discovery mismatch`, r, n), n = r;
            }
            return n ? `; domain=.` + n : ``;
          }
          return ``;
        }(pk.location.hostname, r);
      if (n) {
        var c = new Date();
        c.setTime(c.getTime() + 864e5 * n), a = `; expires=` + c.toUTCString();
      }
      i && (o = `; secure`);
      var l = e + `=` + encodeURIComponent(JSON.stringify(t)) + a + `; SameSite=Lax; path=/` + s + o;
      return l.length > 3686.4 && aA.warn(`cookieStore warning: large cookie, len=` + l.length), pk.cookie = l, true;
    } catch {
      return false;
    }
  },
  q(e, t) {
    if (pk != null && pk.cookie) try {
      BA.N(e, ``, -1, t);
    } catch {
      return;
    }
  }
};
var OIt = null;
var VA = {
  O() {
    if (!jk(OIt)) return OIt;
    var e = true;
    if (kk(uk)) e = false;else try {
      var t = `__mplssupport__`;
      VA.N(t, `xyz`), VA.A(t) !== `"xyz"` && (e = false), VA.q(t);
    } catch {
      e = false;
    }
    return e || aA.error(`localStorage unsupported; falling back to cookie store`), OIt = e, e;
  },
  D(e) {
    aA.error(`localStorage error: ` + e);
  },
  A(e) {
    try {
      return uk?.localStorage.getItem(e);
    } catch (e) {
      VA.D(e);
    }
    return null;
  },
  F(e) {
    try {
      return JSON.parse(VA.A(e)) || {};
    } catch {}
    return null;
  },
  N(e, t) {
    try {
      return uk?.localStorage.setItem(e, JSON.stringify(t)), true;
    } catch (e) {
      VA.D(e);
    }
    return false;
  },
  q(e) {
    try {
      uk?.localStorage.removeItem(e);
    } catch (e) {
      VA.D(e);
    }
  }
};
var kIt = [sA, `distinct_id`, dA, qFt, wA, CA, SA];
var HA = {};
var AIt = {
  O: () => true,
  D(e) {
    aA.error(`memoryStorage error: ` + e);
  },
  A: e => HA[e] || null,
  F: e => HA[e] || null,
  N: (e, t) => (HA[e] = t, true),
  q(e) {
    delete HA[e];
  }
};
var UA = null;
var WA = {
  O() {
    if (!jk(UA)) return UA;
    if (UA = true, kk(uk)) UA = false;else try {
      var e = `__support__`;
      WA.N(e, `xyz`), WA.A(e) !== `"xyz"` && (UA = false), WA.q(e);
    } catch {
      UA = false;
    }
    return UA;
  },
  D(e) {
    aA.error(`sessionStorage error: `, e);
  },
  A(e) {
    try {
      return uk?.sessionStorage.getItem(e);
    } catch (e) {
      WA.D(e);
    }
    return null;
  },
  F(e) {
    try {
      return JSON.parse(WA.A(e)) || null;
    } catch {}
    return null;
  },
  N(e, t) {
    try {
      return uk?.sessionStorage.setItem(e, JSON.stringify(t)), true;
    } catch (e) {
      WA.D(e);
    }
    return false;
  },
  q(e) {
    try {
      uk?.sessionStorage.removeItem(e);
    } catch (e) {
      WA.D(e);
    }
  }
};
var jIt = class {
  constructor(e) {
    this._instance = e;
  }
  get qt() {
    return this._instance.config;
  }
  get consent() {
    return this.rr() ? 0 : this.ir;
  }
  isOptedOut() {
    return this.qt.cookieless_mode === DA || this.isRejected() || this.consent === -1 && this.qt.cookieless_mode === EA;
  }
  isOptedIn() {
    return !this.isOptedOut();
  }
  isExplicitlyOptedOut() {
    return this.consent === 0;
  }
  isRejected() {
    return this.consent === 0 || this.consent === -1 && this.qt.opt_out_capturing_by_default;
  }
  optInOut(e) {
    this.nr.N(this.sr, +!!e, this.qt.cookie_expiration, this.qt.cross_subdomain_cookie, this.qt.secure_cookie);
  }
  reset() {
    this.nr.q(this.sr, this.qt.cross_subdomain_cookie);
  }
  get sr() {
    var {
      token: e,
      opt_out_capturing_cookie_prefix: t,
      consent_persistence_name: n
    } = this._instance.config;
    return n || (t ? t + e : `__ph_opt_in_out_` + e);
  }
  get ir() {
    var e = this.nr.A(this.sr);
    return oPt(e) ? 1 : Sk(sPt, e) ? 0 : -1;
  }
  get nr() {
    var e = this.qt.opt_out_capturing_persistence_type,
      t = e === `localStorage` ? VA : BA;
    if (!this.ar || this.ar !== t) {
      this.ar = t;
      var n = e === `localStorage` ? BA : VA;
      n.A(this.sr) && (this.ar.A(this.sr) || this.optInOut(oPt(n.A(this.sr))), n.q(this.sr, this.qt.cross_subdomain_cookie));
    }
    return this.ar;
  }
  rr() {
    return !!this.qt.respect_dnt && [fk?.doNotTrack, fk?.msDoNotTrack, gk.doNotTrack].some(e => oPt(e));
  }
};
var MIt = 1;
var NIt = 3;
var PIt = 11;
function FIt(e) {
  return e instanceof Element && (e.id === oIt || !(e.closest == null || !e.closest(`.toolbar-global-fade-container`)));
}

function GA(e) {
  return !!e && e.nodeType === MIt;
}

function KA(e, t) {
  return !!e && !!e.tagName && e.tagName.toLowerCase() === t.toLowerCase();
}

function IIt(e) {
  return !!e && e.nodeType === NIt;
}

function LIt(e) {
  return !!e && e.nodeType === PIt && GA(e.host);
}

function RIt(e) {
  return e ? Ck(e).split(/\s+/) : [];
}

function zIt(e) {
  var t = uk?.location.href;
  return !!(t && e && e.some(e => t.match(e)));
}

function qA(e) {
  var t = ``;
  switch (typeof e.className) {
    case `string`:
      t = e.className;
      break;
    case `object`:
      t = (e.className && `baseVal` in e.className ? e.className.baseVal : null) || e.getAttribute(`class`) || ``;
      break;
    default:
      t = ``;
  }
  return RIt(t);
}

function BIt(e) {
  return Mk(e) ? null : Ck(e).split(/(\s+)/).filter(e => YA(e)).join(``).replace(/[\r\n]/g, ` `).replace(/[ ]+/g, ` `).substring(0, 255);
}

function JA(e) {
  var t = ``;
  return $It(e) && !eLt(e) && e.childNodes && e.childNodes.length && PA(e.childNodes, function (e) {
    IIt(e) && e.textContent && (t += BIt(e.textContent) ?? ``);
  }), Ck(t);
}

function VIt(e) {
  return kk(e.target) ? e.srcElement || null : (t = e.target) != null && t.shadowRoot ? e.composedPath()[0] || null : e.target || null;
  var t;
}

var HIt = [`a`, `button`, `form`, `input`, `select`, `textarea`, `label`];
function UIt(e, t) {
  if (kk(t)) return true;
  var n,
    r = function (e) {
      if (t.some(t => e.matches(t))) return {
        v: true
      };
    };
  for (var i of e) if (n = r(i)) return n.v;
  return false;
}

function WIt(e) {
  var t = e.parentNode;
  return !(!t || !GA(t)) && t;
}

var GIt = [`next`, `previous`, `prev`, `>`, `<`];
var KIt = [...GIt, `+`, `-`, `−`, `–`];
var qIt = (e, t) => /[a-z0-9]/i.test(t) ? e.includes(t) : e === t;
var JIt = [`.ph-no-rageclick`, `.ph-no-capture`];
var YIt = [``, `text`, `search`, `email`, `password`, `url`, `tel`, `number`];
function XIt(e, t) {
  if (!uk || ZIt(e)) return false;
  var n, r, i, a;
  if (Fk(t) ? (n = !!t && JIt, r = void 0, i = false) : (n = t?.css_selector_ignorelist ?? JIt, r = t?.content_ignorelist, i = (a = t?.ignore_text_selection) != null && a), false === n || i && function (e) {
    return !(!e || !GA(e)) && (!!KA(e, `textarea`) || (KA(e, `input`) ? Sk(YIt, (e.getAttribute(`type`) || ``).toLowerCase()) : function (e) {
      if (e.isContentEditable) return true;
      var t = e.getAttribute == null ? void 0 : e.getAttribute(`contenteditable`);
      return t === `true` || t === ``;
    }(e)));
  }(e)) return false;
  var {
    targetElementList: o
  } = QIt(e, false);
  return !function (e, t) {
    if (false === e || kk(e)) return false;
    var n;
    if (true === e) n = GIt;else {
      if (!Tk(e)) return false;
      if (e.length > 10) return aA.error(`[PostHog] content_ignorelist array cannot exceed 10 items. Use css_selector_ignorelist for more complex matching.`), false;
      n = e.map(e => e.toLowerCase());
    }
    return t.some(e => {
      var {
        safeText: t,
        ariaLabel: r
      } = e;
      return n.some(e => qIt(t, e) || qIt(r, e));
    });
  }(r, o.map(e => ({
    safeText: JA(e).toLowerCase(),
    ariaLabel: e.getAttribute(`aria-label`)?.toLowerCase().trim() || ``
  }))) && !UIt(o, n);
}

var ZIt = e => !e || KA(e, `html`) || !GA(e);
var QIt = (e, t) => {
  if (!uk || ZIt(e)) return {
    parentIsUsefulElement: false,
    targetElementList: []
  };
  for (var n = false, r = [e], i = e; i.parentNode && !KA(i, `body`);) if (LIt(i.parentNode)) r.push(i.parentNode.host), i = i.parentNode.host;else {
    var a = WIt(i);
    if (!a) break;
    if (t || HIt.indexOf(a.tagName.toLowerCase()) > -1) n = true;else {
      var o = uk.getComputedStyle(a);
      o && o.getPropertyValue(`cursor`) === `pointer` && (n = true);
    }
    r.push(a), i = a;
  }
  return {
    parentIsUsefulElement: n,
    targetElementList: r
  };
};
function $It(e) {
  for (var t = e; t.parentNode && !KA(t, `body`); t = t.parentNode) {
    var n = qA(t);
    if (Sk(n, `ph-sensitive`) || Sk(n, `ph-no-capture`)) return false;
  }
  if (Sk(qA(e), `ph-include`)) return true;
  var r = e.type || ``;
  if (Ak(r)) switch (r.toLowerCase()) {
    case `hidden`:
    case `password`:
      return false;
  }
  var i = e.name || e.id || ``;
  return !Ak(i) || !/^cc|cardnum|ccnum|creditcard|csc|cvc|cvv|exp|pass|pwd|routing|seccode|securitycode|securitynum|socialsec|socsec|ssn/i.test(i.replace(/[^a-zA-Z0-9]/g, ``));
}

function eLt(e) {
  return !!(KA(e, `input`) && ![`button`, `checkbox`, `submit`, `reset`].includes(e.type) || KA(e, `select`) || KA(e, `textarea`) || e.getAttribute(`contenteditable`) === `true`);
}

var tLt = `(4[0-9]{12}(?:[0-9]{3})?)|(5[1-5][0-9]{14})|(6(?:011|5[0-9]{2})[0-9]{12})|(3[47][0-9]{13})|(3(?:0[0-5]|[68][0-9])[0-9]{11})|((?:2131|1800|35[0-9]{3})[0-9]{11})`;
var nLt = RegExp(`^(?:` + tLt + `)$`);
var rLt = new RegExp(tLt);
var iLt = `\\d{3}-?\\d{2}-?\\d{4}`;
var aLt = RegExp(`^(` + iLt + `)$`);
var oLt = RegExp(`(` + iLt + `)`);
function YA(e, t) {
  return t === void 0 && (t = true), !(Mk(e) || Ak(e) && (e = Ck(e), (t ? nLt : rLt).test((e || ``).replace(/[- ]/g, ``)) || (t ? aLt : oLt).test(e)));
}

function sLt(e) {
  var t = JA(e);
  return YA(t = (t + ` ` + cLt(e)).trim()) ? t : ``;
}

function cLt(e) {
  var t = ``;
  return e && e.childNodes && e.childNodes.length && PA(e.childNodes, function (e) {
    if (e && e.tagName?.toLowerCase() === `span`) try {
      var n = JA(e);
      t = (t + ` ` + n).trim(), e.childNodes && e.childNodes.length && (t = (t + ` ` + cLt(e)).trim());
    } catch (e) {
      aA.error(`[AutoCapture]`, e);
    }
  }), t;
}

function lLt(e) {
  return e.replace(/"|\\"/g, `\\"`);
}

function uLt(e) {
  var t = e.attr__class;
  return t ? Tk(t) ? t : RIt(t) : void 0;
}

var XA = oA(`[Dead Clicks]`);
var dLt = () => true;
var fLt = e => {
  var t,
    n = !((t = e.instance.persistence) == null || !t.get_property(BFt)),
    r = e.instance.config.capture_dead_clicks;
  return Fk(r) ? r : !!Dk(r) || n;
};
var pLt = class {
  get lazyLoadedDeadClicksAutocapture() {
    return this.ur;
  }
  constructor(e, t, n) {
    this.instance = e, this.isEnabled = t, this.onCapture = n, this.startIfEnabledOrStop();
  }
  onRemoteConfig(e) {
    `captureDeadClicks` in e && (this.instance.persistence && this.instance.persistence.register({
      [BFt]: e.captureDeadClicks
    }), this.startIfEnabledOrStop());
  }
  startIfEnabledOrStop() {
    this.isEnabled(this) ? this.lr(() => {
      this.hr();
    }) : this.stop();
  }
  lr(e) {
    var t, n;
    (t = gk.__PosthogExtensions__) != null && t.initDeadClicksAutocapture && e(), (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this.instance, `dead-clicks-autocapture`, t => {
      t ? XA.error(`failed to load script`, t) : e();
    });
  }
  hr() {
    var e;
    if (pk) {
      if (!this.ur && (e = gk.__PosthogExtensions__) != null && e.initDeadClicksAutocapture) {
        var t = Dk(this.instance.config.capture_dead_clicks) ? this.instance.config.capture_dead_clicks : {};
        t.__onCapture = this.onCapture, this.ur = gk.__PosthogExtensions__.initDeadClicksAutocapture(this.instance, t), this.ur.start(pk), XA.info(`starting...`);
      }
    } else XA.error("`document` not found. Cannot start.");
  }
  stop() {
    this.ur && (this.ur.stop(), this.ur = void 0, XA.info(`stopping...`));
  }
};
var mLt = oA(`[SegmentIntegration]`);
var hLt = `posthog-js`;
function gLt(e, t) {
  var {
    organization: n,
    projectId: r,
    prefix: i,
    severityAllowList: a = [`error`],
    sendExceptionsToPostHog: o = true
  } = t === void 0 ? {} : t;
  return t => {
    if (a !== `*` && !a.includes(t.level) || !e.__loaded) return t;
    t.tags ||= {};
    var s = e.requestRouter.endpointFor(`ui`, `/project/` + e.config.token + `/person/` + e.get_distinct_id());
    t.tags[`PostHog Person URL`] = s, e.sessionRecordingStarted() && (t.tags[`PostHog Recording URL`] = e.get_session_replay_url({
      withTimestamp: true
    }));
    var c,
      l = t.exception?.values || [],
      u = l.map(e => yk({}, e, {
        stacktrace: e.stacktrace ? yk({}, e.stacktrace, {
          type: `raw`,
          frames: (e.stacktrace.frames || []).map(e => yk({}, e, {
            platform: `web:javascript`
          }))
        }) : void 0
      })),
      d = {
        $exception_message: l[0]?.value || t.message,
        $exception_type: l[0]?.type,
        $exception_level: t.level,
        $exception_list: u,
        $sentry_event_id: t.event_id,
        $sentry_exception: t.exception,
        $sentry_exception_message: l[0]?.value || t.message,
        $sentry_exception_type: l[0]?.type,
        $sentry_tags: t.tags
      };
    return n && r && (d.$sentry_url = (i || `https://sentry.io/organizations/`) + n + `/issues/?project=` + r + `&query=` + t.event_id), o && ((c = e.exceptions) == null || c.sendExceptionEvent(d)), t;
  };
}

var _Lt = class {
  constructor(e, t, n, r, i, a) {
    this.name = hLt, this.setupOnce = function (o) {
      o(gLt(e, {
        organization: t,
        projectId: n,
        prefix: r,
        severityAllowList: i,
        sendExceptionsToPostHog: a == null || a
      }));
    };
  }
};
var vLt = class {
  constructor(e) {
    this.cr = (e, t, n) => {
      n && (n.noSessionId || n.activityTimeout || n.sessionPastMaximumLength) && (aA.info(`[PageViewManager] Session rotated, clearing pageview state`, {
        sessionId: e,
        changeReason: n
      }), this.dr = void 0, this._instance.scrollManager.resetContext());
    }, this._instance = e, this.vr();
  }
  vr() {
    this.pr = this._instance.sessionManager?.onSessionId(this.cr);
  }
  destroy() {
    var e;
    (e = this.pr) == null || e.call(this), this.pr = void 0;
  }
  doPageView(e, t) {
    var n = this.gr(e, t);
    return this.dr = {
      pathname: uk?.location.pathname ?? ``,
      pageViewId: t,
      timestamp: e
    }, this._instance.scrollManager.resetContext(), n;
  }
  doPageLeave(e) {
    return this.gr(e, this.dr?.pageViewId);
  }
  doEvent() {
    return {
      $pageview_id: this.dr?.pageViewId
    };
  }
  gr(e, t) {
    var n = this.dr;
    if (!n) return {
      $pageview_id: t
    };
    var r = {
        $pageview_id: t,
        $prev_pageview_id: n.pageViewId
      },
      i = this._instance.scrollManager.getContext();
    if (i && !this._instance.config.disable_scroll_properties) {
      var {
        maxScrollHeight: a,
        lastScrollY: o,
        maxScrollY: s,
        maxContentHeight: c,
        lastContentY: l,
        maxContentY: u
      } = i;
      if (!(kk(a) || kk(o) || kk(s) || kk(c) || kk(l) || kk(u))) {
        a = Math.ceil(a), o = Math.ceil(o), s = Math.ceil(s), c = Math.ceil(c), l = Math.ceil(l), u = Math.ceil(u);
        var d = a > 1 ? Lk(o / a, 0, 1, aA) : 1,
          f = a > 1 ? Lk(s / a, 0, 1, aA) : 1,
          p = c > 1 ? Lk(l / c, 0, 1, aA) : 1,
          m = c > 1 ? Lk(u / c, 0, 1, aA) : 1;
        r = FA(r, {
          $prev_pageview_last_scroll: o,
          $prev_pageview_last_scroll_percentage: d,
          $prev_pageview_max_scroll: s,
          $prev_pageview_max_scroll_percentage: f,
          $prev_pageview_last_content: l,
          $prev_pageview_last_content_percentage: p,
          $prev_pageview_max_content: u,
          $prev_pageview_max_content_percentage: m
        });
      }
    }
    return n.pathname && (r.$prev_pageview_pathname = n.pathname), n.timestamp && (r.$prev_pageview_duration = (e.getTime() - n.timestamp.getTime()) / 1e3), r;
  }
};
var ZA = [`flags`, `surveys`];
var yLt = {
  [NFt]: {
    exposure: `hidden`
  },
  [cA]: {
    exposure: `hidden`
  },
  __cmpns: {
    exposure: `hidden`
  },
  [lA]: {
    exposure: `hidden`
  },
  [PFt]: {
    exposure: `event`
  },
  [FFt]: {
    exposure: `hidden`
  },
  [IFt]: {
    exposure: `event`
  },
  [LFt]: {
    exposure: `hidden`
  },
  [RFt]: {
    exposure: `event`
  },
  [zFt]: {
    exposure: `event`
  },
  [BFt]: {
    exposure: `event`
  },
  [VFt]: {
    exposure: `hidden`
  },
  [HFt]: {
    exposure: `event`
  },
  [uA]: {
    exposure: `hidden`
  },
  $session_recording_enabled_server_side: {
    exposure: `hidden`
  },
  [dA]: {
    exposure: `hidden`
  },
  [qFt]: {
    exposure: `event`
  },
  $session_past_minimum_duration: {
    exposure: `event`
  },
  $session_recording_url_trigger_activated_session: {
    exposure: `event`
  },
  $session_recording_event_trigger_activated_session: {
    exposure: `event`
  },
  $debug_first_full_snapshot_timestamp: {
    exposure: `event`
  },
  [fA]: {
    exposure: `derived`,
    storageGroup: `flags`,
    shouldSkipFromEventProperties: (e, t) => t(),
    transformToEventProperties(e) {
      if (!Dk(e)) return {};
      for (var t = {}, n = Object.keys(e), r = 0; n.length > r; r++) t[`$feature/` + n[r]] = e[n[r]];
      return t;
    }
  },
  [pA]: {
    exposure: `event`,
    storageGroup: `flags`
  },
  [mA]: {
    exposure: `hidden`
  },
  [JFt]: {
    exposure: `hidden`,
    storageGroup: `flags`
  },
  [YFt]: {
    exposure: `event`,
    storageGroup: `flags`
  },
  [XFt]: {
    exposure: `event`,
    storageGroup: `flags`
  },
  [hA]: {
    exposure: `event`
  },
  [gA]: {
    exposure: `hidden`
  },
  [_A]: {
    exposure: `hidden`
  },
  [vA]: {
    exposure: `hidden`
  },
  [ZFt]: {
    exposure: `hidden`,
    storageGroup: `surveys`
  },
  [QFt]: {
    exposure: `hidden`,
    storageGroup: `surveys`
  },
  [$Ft]: {
    exposure: `event`
  },
  [yA]: {
    exposure: `hidden`
  },
  $product_tours_activated: {
    exposure: `hidden`
  },
  $conversations_widget_session_id: {
    exposure: `event`
  },
  $conversations_ticket_id: {
    exposure: `event`
  },
  $conversations_widget_state: {
    exposure: `event`
  },
  $conversations_user_traits: {
    exposure: `event`
  },
  [bA]: {
    exposure: `hidden`
  },
  [eIt]: {
    exposure: `hidden`
  },
  [tIt]: {
    exposure: `hidden`
  },
  [xA]: {
    exposure: `hidden`,
    storageGroup: `flags`
  },
  [SA]: {
    exposure: `hidden`
  },
  [nIt]: {
    exposure: `hidden`
  },
  [rIt]: {
    exposure: `hidden`
  },
  [iIt]: {
    exposure: `hidden`
  },
  [aIt]: {
    exposure: `hidden`
  },
  [CA]: {
    exposure: `hidden`
  },
  [wA]: {
    exposure: `hidden`
  },
  [UFt]: {
    exposure: `event`
  },
  [WFt]: {
    exposure: `event`
  },
  [GFt]: {
    exposure: `event`
  },
  [KFt]: {
    exposure: `event`
  },
  [sIt]: {
    exposure: `event`
  },
  [cIt]: {
    exposure: `event`
  },
  [lIt]: {
    exposure: `event`
  },
  $sdk_debug_replay_event_trigger_status: {
    exposure: `event`
  },
  $sdk_debug_replay_linked_flag_trigger_status: {
    exposure: `event`
  },
  $sdk_debug_replay_matched_recording_trigger_groups: {
    exposure: `event`
  },
  $sdk_debug_replay_remote_trigger_matching_config: {
    exposure: `event`
  },
  $sdk_debug_replay_trigger_groups_count: {
    exposure: `event`
  },
  $sdk_debug_replay_url_trigger_status: {
    exposure: `event`
  },
  $session_recording_start_reason: {
    exposure: `event`
  }
};
var bLt = [[`$posthog_sr_group_event_trigger_`, {
  exposure: `hidden`
}], [`$posthog_sr_group_url_trigger_`, {
  exposure: `hidden`
}], [`$posthog_sr_group_sampling_`, {
  exposure: `hidden`
}]];
var QA = e => {
  var t = yLt[e];
  if (t) return t;
  for (var [n, r] of bLt) if (e.indexOf(n) === 0) return r;
};
var $A = e => {
  var t = pk?.createElement(`a`);
  return kk(t) ? null : (t.href = e, t);
};
var ej = function (e, t) {
  for (var n, r = ((e.split(`#`)[0] || ``).split(/\?(.*)/)[1] || ``).replace(/^\?+/g, ``).split(`&`), i = 0; r.length > i; i++) {
    var a = r[i].split(`=`);
    if (a[0] === t) {
      n = a;
      break;
    }
  }
  if (!Tk(n) || 2 > n.length) return ``;
  var o = n[1];
  try {
    o = decodeURIComponent(o);
  } catch {
    aA.error(`Skipping decoding for malformed query param: ` + o);
  }
  return o.replace(/\+/g, ` `);
};
var tj = function (e, t, n) {
  if (!e || !t || !t.length) return e;
  for (var r = e.split(`#`), i = r[1], a = (r[0] || ``).split(`?`), o = a[1], s = a[0], c = (o || ``).split(`&`), l = [], u = 0; c.length > u; u++) {
    var d = c[u].split(`=`);
    Tk(d) && (t.includes(d[0]) ? l.push(d[0] + `=` + n) : l.push(c[u]));
  }
  var f = s;
  return o != null && (f += `?` + l.join(`&`)), i != null && (f += `#` + i), f;
};
var nj = function (e, t) {
  var n = e.match(RegExp(t + `=([^&]*)`));
  return n ? n[1] : null;
};
var rj = `https?://(.*)`;
var ij = [`gclid`, `gclsrc`, `dclid`, `gbraid`, `wbraid`, `fbclid`, `msclkid`, `twclid`, `li_fat_id`, `igshid`, `ttclid`, `rdt_cid`, `epik`, `qclid`, `sccid`, `irclid`, `_kx`];
var xLt = [`utm_source`, `utm_medium`, `utm_campaign`, `utm_content`, `utm_term`, `gad_source`, `mc_cid`, ...ij];
var aj = `<masked>`;
var SLt = [`li_fat_id`];
function CLt(e, t, n) {
  if (!pk) return {};
  var r,
    i = t ? [...ij, ...(n || [])] : [],
    a = wLt(tj(pk.URL, i, aj), e);
  return FA((r = {}, PA(SLt, function (e) {
    var t = BA.A(e);
    r[e] = t || null;
  }), r), a);
}

function wLt(e, t) {
  var n = xLt.concat(t || []),
    r = {};
  return PA(n, function (t) {
    r[t] = ej(e, t) || null;
  }), r;
}

function TLt(e) {
  var t = function (e) {
      return e ? e.search(rj + `google.([^/?]*)`) === 0 ? `google` : e.search(rj + `bing.com`) === 0 ? `bing` : e.search(rj + `yahoo.com`) === 0 ? `yahoo` : e.search(rj + `duckduckgo.com`) === 0 ? `duckduckgo` : null : null;
    }(e),
    n = t == `yahoo` ? `p` : `q`,
    r = {};
  if (!jk(t)) {
    r.$search_engine = t;
    var i = pk ? ej(pk.referrer, n) : ``;
    i.length && (r.ph_keyword = i);
  }
  return r;
}

function ELt() {
  return navigator.language || navigator.userLanguage;
}

var oj = `$direct`;
function DLt() {
  return pk?.referrer || oj;
}

function OLt(e, t) {
  var n = e ? [...ij, ...(t || [])] : [],
    r = mk?.href.substring(0, 1e3);
  return {
    r: DLt().substring(0, 1e3),
    u: r ? tj(r, n, aj) : void 0
  };
}

function kLt(e) {
  var {
      r: t,
      u: n
    } = e,
    r = {
      $referrer: t,
      $referring_domain: t == null ? void 0 : t == oj ? oj : $A(t)?.host
    };
  if (n) {
    r.$current_url = n;
    var i = $A(n);
    r.$host = i?.host, r.$pathname = i?.pathname, FA(r, wLt(n));
  }
  return t && FA(r, TLt(t)), r;
}

function ALt() {
  try {
    return Intl.DateTimeFormat().resolvedOptions().timeZone;
  } catch {
    return;
  }
}

function jLt() {
  try {
    return new Date().getTimezoneOffset();
  } catch {
    return;
  }
}

var MLt = {
  flags: xA,
  surveys: QFt
};
var NLt = [`cookie`, `localstorage`, `localstorage+cookie`, `sessionstorage`, `memory`];
var sj = `main`;
var PLt = class {
  constructor(e, t, n) {
    if (n === void 0 && (n = true), this.mr = {}, this.yr = false, this.br = false, this.qt = e, this._r = n, this.props = {}, this.wr = false, this.Sr = (e => {
      var t = ``;
      return e.token && (t = e.token.replace(/\+/g, `PL`).replace(/\//g, `SL`).replace(/=/g, `EQ`)), e.persistence_name ? `ph_` + e.persistence_name : `ph_` + t + `_posthog`;
    })(e), this.nr = this.kr(e), this.br = this.Cr(e), this.load(), e.debug && aA.info(`Persistence loaded`, e.persistence, yk({}, this.props)), this.update_config(e, e, t), this.save(), uk) {
      var r = () => this.flush();
      LA(uk, `beforeunload`, r, {
        capture: false
      }), LA(uk, `pagehide`, r, {
        capture: false
      });
    }
  }
  Ir() {
    var e = this.qt?.persistence_save_debounce_ms;
    return Nk(e) && e > 0 ? e : 0;
  }
  isDisabled() {
    return !!this.Tr;
  }
  kr(e) {
    NLt.indexOf(e.persistence.toLowerCase()) === -1 && (aA.critical(`Unknown persistence type ` + e.persistence + `; falling back to localStorage+cookie`), e.persistence = `localStorage+cookie`);
    var t,
      n = function (e, t) {
        e === void 0 && (e = []), t === void 0 && (t = false);
        var n = [...kIt, ...e];
        return yk({}, VA, {
          F(e) {
            try {
              var n = {};
              try {
                n = BA.F(e) || {};
              } catch {}
              var r,
                i = JSON.parse(VA.A(e) || `{}`);
              if (t) {
                var a = {};
                for (var o in n) {
                  var s = n[o];
                  jk(s) || s === `` || (a[o] = s);
                }
                r = FA(i, a);
              } else r = FA(n, i);
              return VA.N(e, r), r;
            } catch {}
            return null;
          },
          N(e, t, r, i, a, o) {
            var s = VA.N(e, t, void 0, void 0, o);
            try {
              var c = {};
              n.forEach(e => {
                t[e] && (c[e] = t[e]);
              }), Object.keys(c).length && BA.N(e, c, r, i, a, o);
            } catch (e) {
              VA.D(e);
            }
            return s;
          },
          q(e, t) {
            try {
              uk?.localStorage.removeItem(e), BA.q(e, t);
            } catch (e) {
              VA.D(e);
            }
          }
        });
      }(e.cookie_persisted_properties || [], e.__preview_cookie_wins_on_conflict || false),
      r = false,
      i = e.persistence.toLowerCase();
    return i === `localstorage` && VA.O() ? (t = VA, r = true) : i === `localstorage+cookie` && n.O() ? (t = n, r = true) : i === `sessionstorage` && WA.O() ? t = WA : i === `memory` ? t = AIt : i === `cookie` ? t = BA : n.O() ? (t = n, r = true) : t = BA, this.yr = r, t;
  }
  Er(e) {
    return this.Sr + `__` + e;
  }
  Cr(e) {
    return this.yr && !!e.split_storage;
  }
  Mr(e) {
    var t = e ?? this.qt.feature_flag_cache_ttl_ms;
    if (!t || 0 >= t) return false;
    var n = this.props[xA];
    return !n || typeof n != `number` || Date.now() - n > t;
  }
  properties() {
    var e = {};
    return PA(this.props, (t, n) => {
      var r = QA(n);
      if (r?.exposure === `derived`) {
        if (r.shouldSkipFromEventProperties != null && r.shouldSkipFromEventProperties(t, n === fA ? () => this.Mr() : () => false)) return;
        r.transformToEventProperties && FA(e, r.transformToEventProperties(t));
      } else r && r.exposure !== `event` || (e[n] = t);
    }), e;
  }
  load() {
    if (!this.Tr) {
      var e = this.nr.F(this.Sr);
      e && (this.props = FA({}, e)), this.br && this.Rr();
    }
  }
  Rr() {
    for (var e of ZA) {
      var t = VA.F(this.Er(e));
      if (t && !Ok(t)) {
        var n = this.Pr(e);
        n.persisted = true, this.Or(e) || (n.fingerprint = this.Lr(t, e)), this.Fr(e, t) || FA(this.props, t);
      }
    }
  }
  Or(e) {
    return Object.keys(this.props).some(t => QA(t)?.storageGroup === e);
  }
  Fr(e, t) {
    var n = MLt[e];
    if (!n) return false;
    var r = t[n],
      i = this.props[n];
    return Nk(r) && Nk(i) && i > r;
  }
  refreshKey(e) {
    if (!this.Tr) {
      var t = this.br ? QA(e)?.storageGroup : void 0,
        n = t ? VA.F(this.Er(t)) : this.nr.F(this.Sr);
      if (n && e in n) this.Ar(e, n[e]);else {
        if (t) {
          var r = this.nr.F(this.Sr);
          if (r && e in r) return void this.Ar(e, r[e]);
        }
        this.Nr(e);
      }
    }
  }
  save() {
    if (!this.Tr) {
      var e = this.Ir();
      e > 0 ? kk(this.Dr) && (this.Dr = setTimeout(() => {
        this.Dr = void 0, this.$r();
      }, e)) : this.$r();
    }
  }
  flush() {
    kk(this.Dr) || (clearTimeout(this.Dr), this.Dr = void 0, this.$r());
  }
  $r() {
    this.Tr || (this.br ? this.qr() : this.jr(this.nr, this.Sr, this.props, sj));
  }
  qr() {
    var {
      main: e,
      groups: t
    } = this.Hr();
    for (var n of (this.jr(this.nr, this.Sr, e, sj), ZA)) {
      var r,
        i = t[n];
      (!Ok(i) || (r = this.mr[n]) != null && r.persisted) && this.jr(VA, this.Er(n), i, n);
    }
  }
  Hr() {
    var e = {},
      t = {};
    for (var n of ZA) t[n] = {};
    return PA(this.props, (n, r) => {
      var i = QA(r)?.storageGroup;
      i ? t[i][r] = n : e[r] = n;
    }), {
      main: e,
      groups: t
    };
  }
  Lr(e, t) {
    var n = JSON.stringify(e);
    return t === sj ? n + `|` + this.Ur + `|` + this.Br + `|` + this.zr : n;
  }
  jr(e, t, n, r) {
    var i = this.Pr(r);
    if (r === sj || i.dirty || kk(i.fingerprint)) {
      var a;
      try {
        if ((a = this.Lr(n, r)) === i.fingerprint) return void (i.dirty = false);
      } catch {
        a = void 0;
      }
      e.N(t, n, this.Ur, this.Br, this.zr, this.qt.debug) ? (i.dirty = false, r !== sj && (i.persisted = true), kk(a) || (i.fingerprint = a)) : this.qt.debug && aA.warn(`failed to persist storage entry "` + t + `"; will retry on next save`);
    }
  }
  remove(e) {
    var {
      keepGroupEntries: t = false
    } = e === void 0 ? {} : e;
    if (kk(this.Dr) || (clearTimeout(this.Dr), this.Dr = void 0), this.nr.q(this.Sr, false), this.nr.q(this.Sr, true), !t && this._r) for (var n of ZA) VA.q(this.Er(n));
    t ? delete this.mr[sj] : this.mr = {};
  }
  clear() {
    this.remove(), this.props = {};
  }
  register_once(e, t, n) {
    if (Dk(e)) {
      kk(t) && (t = `None`), this.Ur = kk(n) ? this.Vr : n;
      var r = false;
      if (PA(e, (e, n) => {
        this.props.hasOwnProperty(n) && this.props[n] !== t || (this.Ar(n, e), r = true);
      }), r) return this.save(), true;
    }
    return false;
  }
  register(e, t) {
    if (Dk(e)) {
      this.Ur = kk(t) ? this.Vr : t;
      var n = false;
      if (PA(e, (t, r) => {
        e.hasOwnProperty(r) && this.props[r] !== t && (this.Ar(r, t), n = true);
      }), n) return this.save(), true;
    }
    return false;
  }
  unregister(e) {
    e in this.props && (this.Nr(e), this.save());
  }
  update_campaign_params() {
    if (!this.wr) {
      var e = CLt(this.qt.custom_campaign_params, this.qt.mask_personal_data_properties, this.qt.custom_personal_data_properties);
      Ok(_It(e)) || this.register(e), this.wr = true;
    }
  }
  update_search_keyword() {
    var e;
    this.register((e = pk?.referrer) ? TLt(e) : {});
  }
  update_referrer_info() {
    this.register_once({
      $referrer: DLt(),
      $referring_domain: pk != null && pk.referrer && $A(pk.referrer)?.host || oj
    }, void 0);
  }
  set_initial_person_info() {
    this.props[iIt] || this.props[aIt] || this.register_once({
      [CA]: OLt(this.qt.mask_personal_data_properties, this.qt.custom_personal_data_properties)
    }, void 0);
  }
  get_initial_props() {
    var e = {};
    PA([aIt, iIt], t => {
      var n = this.props[t];
      n && PA(n, function (t, n) {
        e[`$initial_` + ZNt(n)] = t;
      });
    });
    var t,
      n,
      r = this.props[CA];
    return r && FA(e, (t = kLt(r), n = {}, PA(t, function (e, t) {
      n[`$initial_` + ZNt(t)] = e;
    }), n)), e;
  }
  safe_merge(e) {
    return PA(this.props, function (t, n) {
      n in e || (e[n] = t);
    }), e;
  }
  update_config(e, t, n) {
    this.Vr = this.Ur = e.cookie_expiration, this.set_disabled(e.disable_persistence || !!n), this.set_cross_subdomain(e.cross_subdomain_cookie), this.set_secure(e.secure_cookie);
    var r = e.persistence !== t.persistence || !((e, t) => {
        if (e.length !== t.length) return false;
        var n = [...e].sort(),
          r = [...t].sort();
        return n.every((e, t) => e === r[t]);
      })(e.cookie_persisted_properties || [], t.cookie_persisted_properties || []),
      i = r ? this.kr(e) : this.nr,
      a = this.Cr(e);
    if (r || a !== this.br) {
      var o = this.props;
      this.clear(), this.nr = i, this.br = a, this.props = o, this.save();
    }
  }
  set_disabled(e) {
    this.Tr = e, this.Tr ? this.remove() : this.save();
  }
  set_cross_subdomain(e) {
    e !== this.Br && (this.Br = e, this.remove({
      keepGroupEntries: true
    }), this.save());
  }
  set_secure(e) {
    e !== this.zr && (this.zr = e, this.remove({
      keepGroupEntries: true
    }), this.save());
  }
  set_event_timer(e, t) {
    var n = this.props[lA] || {};
    n[e] = t, this.Ar(lA, n), this.save();
  }
  remove_event_timer(e) {
    var t = this.props[lA] || {},
      n = t[e];
    return kk(n) || (delete t[e], this.Ar(lA, t), this.save()), n;
  }
  get_property(e) {
    return this.props[e];
  }
  set_property(e, t) {
    this.Ar(e, t), this.save();
  }
  Ar(e, t) {
    this.props[e] = t, this.Wr(e);
  }
  Nr(e) {
    delete this.props[e], this.Wr(e);
  }
  Wr(e) {
    var t = QA(e)?.storageGroup;
    t && (this.Pr(t).dirty = true);
  }
  Pr(e) {
    return this.mr[e] || (this.mr[e] = {});
  }
};
var cj = {
  Activation: `events`,
  Cancellation: `cancelEvents`
};
var FLt = {
  Popover: `popover`,
  API: `api`,
  Widget: `widget`,
  ExternalSurvey: `external_survey`
};
var lj = {
  SHOWN: `survey shown`,
  DISMISSED: `survey dismissed`,
  SENT: `survey sent`,
  ABANDONED: `survey abandoned`
};
var ILt = {
  SURVEY_ID: `$survey_id`,
  SURVEY_NAME: `$survey_name`,
  SURVEY_RESPONSE: `$survey_response`,
  SURVEY_ITERATION: `$survey_iteration`,
  SURVEY_ITERATION_START_DATE: `$survey_iteration_start_date`,
  SURVEY_PARTIALLY_COMPLETED: `$survey_partially_completed`,
  SURVEY_SUBMISSION_ID: `$survey_submission_id`,
  SURVEY_QUESTIONS: `$survey_questions`,
  SURVEY_COMPLETED: `$survey_completed`,
  PRODUCT_TOUR_ID: `$product_tour_id`,
  SURVEY_LAST_SEEN_DATE: `$survey_last_seen_date`,
  SURVEY_LANGUAGE: `$survey_language`
};
var LLt = {
  Popover: `popover`,
  Inline: `inline`
};
var RLt = {
  SHOWN: `product tour shown`,
  DISMISSED: `product tour dismissed`,
  COMPLETED: `product tour completed`,
  STEP_SHOWN: `product tour step shown`,
  STEP_COMPLETED: `product tour step completed`,
  BUTTON_CLICKED: `product tour button clicked`,
  STEP_SELECTOR_FAILED: `product tour step selector failed`,
  BANNER_CONTAINER_SELECTOR_FAILED: `product tour banner container selector failed`,
  BANNER_ACTION_CLICKED: `product tour banner action clicked`
};
var zLt = {
  TOUR_ID: `$product_tour_id`,
  TOUR_NAME: `$product_tour_name`,
  TOUR_ITERATION: `$product_tour_iteration`,
  TOUR_RENDER_REASON: `$product_tour_render_reason`,
  TOUR_STEP_ID: `$product_tour_step_id`,
  TOUR_STEP_ORDER: `$product_tour_step_order`,
  TOUR_STEP_TYPE: `$product_tour_step_type`,
  TOUR_DISMISS_REASON: `$product_tour_dismiss_reason`,
  TOUR_BUTTON_TEXT: `$product_tour_button_text`,
  TOUR_BUTTON_ACTION: `$product_tour_button_action`,
  TOUR_BUTTON_LINK: `$product_tour_button_link`,
  TOUR_BUTTON_TOUR_ID: `$product_tour_button_tour_id`,
  TOUR_STEPS_COUNT: `$product_tour_steps_count`,
  TOUR_STEP_SELECTOR: `$product_tour_step_selector`,
  TOUR_STEP_SELECTOR_FOUND: `$product_tour_step_selector_found`,
  TOUR_STEP_ELEMENT_TAG: `$product_tour_step_element_tag`,
  TOUR_STEP_ELEMENT_ID: `$product_tour_step_element_id`,
  TOUR_STEP_ELEMENT_CLASSES: `$product_tour_step_element_classes`,
  TOUR_STEP_ELEMENT_TEXT: `$product_tour_step_element_text`,
  TOUR_ERROR: `$product_tour_error`,
  TOUR_MATCHES_COUNT: `$product_tour_matches_count`,
  TOUR_FAILURE_PHASE: `$product_tour_failure_phase`,
  TOUR_WAITED_FOR_ELEMENT: `$product_tour_waited_for_element`,
  TOUR_WAIT_DURATION_MS: `$product_tour_wait_duration_ms`,
  TOUR_BANNER_SELECTOR: `$product_tour_banner_selector`,
  TOUR_LINKED_SURVEY_ID: `$product_tour_linked_survey_id`,
  USE_MANUAL_SELECTOR: `$use_manual_selector`,
  INFERENCE_DATA_PRESENT: `$inference_data_present`,
  TOUR_LAST_SEEN_DATE: `$product_tour_last_seen_date`,
  TOUR_TYPE: `$product_tour_type`
};
var BLt = oA(`[RateLimiter]`);
var VLt = class {
  constructor(e) {
    this.serverLimits = {}, this.lastEventRateLimited = false, this.checkForLimiting = e => {
      var t = e.text;
      if (t && t.length) try {
        (JSON.parse(t).quota_limited || []).forEach(e => {
          BLt.info((e || `events`) + ` is quota limited.`), this.serverLimits[e] = new Date().getTime() + 6e4;
        });
      } catch (e) {
        BLt.warn(`could not rate limit - continuing. Error: "` + e?.message + `"`, {
          text: t
        });
        return;
      }
    }, this.instance = e, this.lastEventRateLimited = this.clientRateLimitContext(true).isRateLimited;
  }
  get captureEventsPerSecond() {
    return this.instance.config.rate_limiting?.events_per_second || 10;
  }
  get captureEventsBurstLimit() {
    return Math.max(this.instance.config.rate_limiting?.events_burst_limit || 10 * this.captureEventsPerSecond, this.captureEventsPerSecond);
  }
  clientRateLimitContext(e) {
    var t;
    e === void 0 && (e = false);
    var {
        captureEventsBurstLimit: n,
        captureEventsPerSecond: r
      } = this,
      i = new Date().getTime(),
      a = this.instance.persistence?.get_property(rIt) ?? {
        tokens: n,
        last: i
      };
    a.tokens += (i - a.last) / 1e3 * r, a.last = i, a.tokens > n && (a.tokens = n);
    var o = 1 > a.tokens;
    return o || e || (a.tokens = Math.max(0, a.tokens - 1)), !o || this.lastEventRateLimited || e || this.instance.capture(`$$client_ingestion_warning`, {
      $$client_ingestion_warning_message: `posthog-js client rate limited. Config is set to ` + r + ` events per second and ` + n + ` events burst limit.`
    }, {
      skip_client_rate_limiting: true
    }), this.lastEventRateLimited = o, (t = this.instance.persistence) == null || t.set_property(rIt, a), {
      isRateLimited: o,
      remainingTokens: a.tokens
    };
  }
  isServerRateLimited(e) {
    var t = this.serverLimits[e || `events`] || false;
    return false !== t && new Date().getTime() < t;
  }
};
var uj = oA(`[RemoteConfig]`);
var HLt = class {
  constructor(e) {
    this._instance = e;
  }
  get remoteConfig() {
    var e;
    return (e = gk._POSTHOG_REMOTE_CONFIG) == null || (e = e[this._instance.config.token]) == null ? void 0 : e.config;
  }
  Zr(e) {
    var t, n;
    (t = gk.__PosthogExtensions__) != null && t.loadExternalDependency ? (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this._instance, `remote-config`, () => e(this.remoteConfig)) : e();
  }
  Gr(e) {
    this._instance._send_request({
      method: `GET`,
      url: this._instance.requestRouter.endpointFor(`assets`, `/array/` + this._instance.config.token + `/config`),
      callback(t) {
        e(t.json);
      }
    });
  }
  load() {
    try {
      if (this.remoteConfig) return uj.info(`Using preloaded remote config`, this.remoteConfig), this.Qr(this.remoteConfig), void this.Jr();
      if (this._instance.Kr()) return void uj.warn(`Remote config is disabled. Falling back to local config.`);
      this.Zr(e => {
        if (!e) return uj.info(`No config found after loading remote JS config. Falling back to JSON.`), void this.Gr(e => {
          this.Qr(e), this.Jr();
        });
        this.Qr(e), this.Jr();
      });
    } catch (e) {
      uj.error(`Error loading remote config`, e);
    }
  }
  stop() {
    this.Yr &&= (clearInterval(this.Yr), void 0);
  }
  refresh() {
    !this._instance.Kr() && pk && pk.visibilityState !== `hidden` && this._instance.reloadFeatureFlags();
  }
  Jr() {
    if (!this.Yr) {
      var e = this._instance.config.remote_config_refresh_interval_ms ?? 3e5;
      e !== 0 && (this.Yr = setInterval(() => {
        this.refresh();
      }, e));
    }
  }
  Qr(e) {
    var t;
    e || uj.error(`Failed to fetch remote config from PostHog.`), this._instance.Qr(e ?? {}), false !== e?.hasFeatureFlags && (this._instance.config.advanced_disable_feature_flags_on_first_load || (t = this._instance.featureFlags) == null || t.ensureFlagsLoaded());
  }
};
var dj = {
  GZipJS: `gzip-js`,
  Base64: `base64`
};
var fj = Uint8Array;
var pj = Uint16Array;
var mj = Uint32Array;
var ULt = new fj([0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0, 0, 0, 0]);
var WLt = new fj([0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 0, 0]);
var GLt = new fj([16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]);
var KLt = function (e, t) {
  for (var n = new pj(31), r = 0; 31 > r; ++r) n[r] = t += 1 << e[r - 1];
  var i = new mj(n[30]);
  for (r = 1; 30 > r; ++r) for (var a = n[r]; n[r + 1] > a; ++a) i[a] = a - n[r] << 5 | r;
  return [n, i];
};
var qLt = KLt(ULt, 2);
var JLt = qLt[1];
qLt[0][28] = 258, JLt[258] = 28;
for (var YLt = KLt(WLt, 0)[1], XLt = new pj(32768), hj = 0; 32768 > hj; ++hj) {
  var gj = (43690 & hj) >>> 1 | (21845 & hj) << 1;
  XLt[hj] = ((65280 & (gj = (61680 & (gj = (52428 & gj) >>> 2 | (13107 & gj) << 2)) >>> 4 | (3855 & gj) << 4)) >>> 8 | (255 & gj) << 8) >>> 1;
}
var _j = function (e, t, n) {
  for (var r = e.length, i = 0, a = new pj(t); r > i; ++i) ++a[e[i] - 1];
  var o,
    s = new pj(t);
  for (i = 0; t > i; ++i) s[i] = s[i - 1] + a[i - 1] << 1;
  if (n) {
    o = new pj(1 << t);
    var c = 15 - t;
    for (i = 0; r > i; ++i) if (e[i]) for (var l = i << 4 | e[i], u = t - e[i], d = s[e[i] - 1]++ << u, f = d | (1 << u) - 1; f >= d; ++d) o[XLt[d] >>> c] = l;
  } else for (o = new pj(r), i = 0; r > i; ++i) o[i] = XLt[s[e[i] - 1]++] >>> 15 - e[i];
  return o;
};
var vj = new fj(288);
for (hj = 0; 144 > hj; ++hj) vj[hj] = 8;
for (hj = 144; 256 > hj; ++hj) vj[hj] = 9;
for (hj = 256; 280 > hj; ++hj) vj[hj] = 7;
for (hj = 280; 288 > hj; ++hj) vj[hj] = 8;
var yj = new fj(32);
for (hj = 0; 32 > hj; ++hj) yj[hj] = 5;
var ZLt = _j(vj, 9, 0);
var QLt = _j(yj, 5, 0);
var $Lt = function (e) {
  return (e / 8 | 0) + (7 & e && 1);
};
var eRt = function (e, t, n) {
  (n == null || n > e.length) && (n = e.length);
  var r = new (e instanceof pj ? pj : e instanceof mj ? mj : fj)(n - t);
  return r.set(e.subarray(t, n)), r;
};
var bj = function (e, t, n) {
  var r = t / 8 | 0;
  e[r] |= n <<= 7 & t, e[r + 1] |= n >>> 8;
};
var xj = function (e, t, n) {
  var r = t / 8 | 0;
  e[r] |= n <<= 7 & t, e[r + 1] |= n >>> 8, e[r + 2] |= n >>> 16;
};
var tRt = function (e, t) {
  for (var n = [], r = 0; e.length > r; ++r) e[r] && n.push({
    s: r,
    f: e[r]
  });
  var i = n.length,
    a = n.slice();
  if (!i) return [new fj(0), 0];
  if (i == 1) {
    var o = new fj(n[0].s + 1);
    return o[n[0].s] = 1, [o, 1];
  }
  n.sort(function (e, t) {
    return e.f - t.f;
  }), n.push({
    s: -1,
    f: 25001
  });
  var s = n[0],
    c = n[1],
    l = 0,
    u = 1,
    d = 2;
  for (n[0] = {
    s: -1,
    f: s.f + c.f,
    l: s,
    r: c
  }; u != i - 1;) s = n[n[d].f > n[l].f ? l++ : d++], c = n[l != u && n[d].f > n[l].f ? l++ : d++], n[u++] = {
    s: -1,
    f: s.f + c.f,
    l: s,
    r: c
  };
  var f = a[0].s;
  for (r = 1; i > r; ++r) a[r].s > f && (f = a[r].s);
  var p = new pj(f + 1),
    m = nRt(n[u - 1], p, 0);
  if (m > t) {
    r = 0;
    var h = 0,
      g = m - t,
      _ = 1 << g;
    for (a.sort(function (e, t) {
      return p[t.s] - p[e.s] || e.f - t.f;
    }); i > r; ++r) {
      var v = a[r].s;
      if (t >= p[v]) break;
      h += _ - (1 << m - p[v]), p[v] = t;
    }
    for (h >>>= g; h > 0;) {
      var y = a[r].s;
      t > p[y] ? h -= 1 << t - p[y]++ - 1 : ++r;
    }
    for (; r >= 0 && h; --r) {
      var b = a[r].s;
      p[b] == t && (--p[b], ++h);
    }
    m = t;
  }
  return [new fj(p), m];
};
var nRt = function (e, t, n) {
  return e.s == -1 ? Math.max(nRt(e.l, t, n + 1), nRt(e.r, t, n + 1)) : t[e.s] = n;
};
var rRt = function (e) {
  for (var t = e.length; t && !e[--t];);
  for (var n = new pj(++t), r = 0, i = e[0], a = 1, o = function (e) {
      n[r++] = e;
    }, s = 1; t >= s; ++s) if (e[s] == i && s != t) ++a;else {
    if (!i && a > 2) {
      for (; a > 138; a -= 138) o(32754);
      a > 2 && (o(a > 10 ? a - 11 << 5 | 28690 : a - 3 << 5 | 12305), a = 0);
    } else if (a > 3) {
      for (o(i), --a; a > 6; a -= 6) o(8304);
      a > 2 && (o(a - 3 << 5 | 8208), a = 0);
    }
    for (; a--;) o(i);
    a = 1, i = e[s];
  }
  return [n.subarray(0, r), t];
};
var Sj = function (e, t) {
  for (var n = 0, r = 0; t.length > r; ++r) n += e[r] * t[r];
  return n;
};
var iRt = function (e, t, n) {
  var r = n.length,
    i = $Lt(t + 2);
  e[i] = 255 & r, e[i + 1] = r >>> 8, e[i + 2] = 255 ^ e[i], e[i + 3] = 255 ^ e[i + 1];
  for (var a = 0; r > a; ++a) e[i + a + 4] = n[a];
  return 8 * (i + 4 + r);
};
var aRt = function (e, t, n, r, i, a, o, s, c, l, u) {
  bj(t, u++, n), ++i[256];
  for (var d = tRt(i, 15), f = d[0], p = d[1], m = tRt(a, 15), h = m[0], g = m[1], _ = rRt(f), v = _[0], y = _[1], b = rRt(h), x = b[0], S = b[1], C = new pj(19), w = 0; v.length > w; ++w) C[31 & v[w]]++;
  for (w = 0; x.length > w; ++w) C[31 & x[w]]++;
  for (var T = tRt(C, 7), E = T[0], D = T[1], O = 19; O > 4 && !E[GLt[O - 1]]; --O);
  var k,
    A,
    j,
    M,
    N = l + 5 << 3,
    P = Sj(i, vj) + Sj(a, yj) + o,
    F = Sj(i, f) + Sj(a, h) + o + 14 + 3 * O + Sj(C, E) + (2 * C[16] + 3 * C[17] + 7 * C[18]);
  if (P >= N && F >= N) return iRt(t, u, e.subarray(c, c + l));
  if (bj(t, u, 1 + (P > F)), u += 2, P > F) {
    k = _j(f, p, 0), A = f, j = _j(h, g, 0), M = h;
    var I = _j(E, D, 0);
    for (bj(t, u, y - 257), bj(t, u + 5, S - 1), bj(t, u + 10, O - 4), u += 14, w = 0; O > w; ++w) bj(t, u + 3 * w, E[GLt[w]]);
    u += 3 * O;
    for (var L = [v, x], ee = 0; 2 > ee; ++ee) {
      var te = L[ee];
      for (w = 0; te.length > w; ++w) bj(t, u, I[R = 31 & te[w]]), u += E[R], R > 15 && (bj(t, u, te[w] >>> 5 & 127), u += te[w] >>> 12);
    }
  } else k = ZLt, A = vj, j = QLt, M = yj;
  for (w = 0; s > w; ++w) if (r[w] > 255) {
    var R;
    xj(t, u, k[257 + (R = r[w] >>> 18 & 31)]), u += A[R + 257], R > 7 && (bj(t, u, r[w] >>> 23 & 31), u += ULt[R]);
    var ne = 31 & r[w];
    xj(t, u, j[ne]), u += M[ne], ne > 3 && (xj(t, u, r[w] >>> 5 & 8191), u += WLt[ne]);
  } else xj(t, u, k[r[w]]), u += A[r[w]];
  return xj(t, u, k[256]), u + A[256];
};
var oRt = new mj([65540, 131080, 131088, 131104, 262176, 1048704, 1048832, 2114560, 2117632]);
var sRt = function () {
  for (var e = new mj(256), t = 0; 256 > t; ++t) {
    for (var n = t, r = 9; --r;) n = (1 & n && 0xedb88320) ^ n >>> 1;
    e[t] = n;
  }
  return e;
}();
var cRt = function (e, t, n) {
  for (; n; ++t) e[t] = n, n >>>= 8;
};
function lRt(e, t) {
  t === void 0 && (t = {});
  var n = function () {
      var e = 0xffffffff;
      return {
        p(t) {
          for (var n = e, r = 0; t.length > r; ++r) n = sRt[255 & n ^ t[r]] ^ n >>> 8;
          e = n;
        },
        d() {
          return 0xffffffff ^ e;
        }
      };
    }(),
    r = e.length;
  n.p(e);
  var i,
    a,
    o,
    s,
    c,
    l = (s = 10 + ((i = t).filename && i.filename.length + 1 || 0), c = 8, function (e, t, n, r, i, a) {
      var o = e.length,
        s = new fj(r + o + 5 * (1 + Math.floor(o / 7e3)) + i),
        c = s.subarray(r, s.length - i),
        l = 0;
      if (!t || 8 > o) for (var u = 0; o >= u; u += 65535) {
        var d = u + 65535;
        o > d ? l = iRt(c, l, e.subarray(u, d)) : (c[u] = true, l = iRt(c, l, e.subarray(u, o)));
      } else {
        for (var f = oRt[t - 1], p = f >>> 13, m = 8191 & f, h = (1 << n) - 1, g = new pj(32768), _ = new pj(h + 1), v = Math.ceil(n / 3), y = 2 * v, b = function (t) {
            return (e[t] ^ e[t + 1] << v ^ e[t + 2] << y) & h;
          }, x = new mj(25e3), S = new pj(288), C = new pj(32), w = 0, T = 0, E = (u = 0, 0), D = 0, O = 0; o > u; ++u) {
          var k = b(u),
            A = 32767 & u,
            j = _[k];
          if (g[A] = j, _[k] = A, u >= D) {
            var M = o - u;
            if ((w > 7e3 || E > 24576) && M > 423) {
              l = aRt(e, c, 0, x, S, C, T, E, O, u - O, l), E = w = T = 0, O = u;
              for (var N = 0; 286 > N; ++N) S[N] = 0;
              for (N = 0; 30 > N; ++N) C[N] = 0;
            }
            var P = 2,
              F = 0,
              I = m,
              L = A - j & 32767;
            if (M > 2 && k == b(u - L)) for (var ee = Math.min(p, M) - 1, te = Math.min(32767, u), R = Math.min(258, M); te >= L && --I && A != j;) {
              if (e[u + P] == e[u + P - L]) {
                for (var ne = 0; R > ne && e[u + ne] == e[u + ne - L]; ++ne);
                if (ne > P) {
                  if (P = ne, F = L, ne > ee) break;
                  var re = Math.min(L, ne - 2),
                    ie = 0;
                  for (N = 0; re > N; ++N) {
                    var ae = u - L + N + 32768 & 32767,
                      oe = ae - g[ae] + 32768 & 32767;
                    oe > ie && (ie = oe, j = ae);
                  }
                }
              }
              L += (A = j) - (j = g[A]) + 32768 & 32767;
            }
            if (F) {
              x[E++] = 268435456 | JLt[P] << 18 | YLt[F];
              var se = 31 & JLt[P],
                ce = 31 & YLt[F];
              T += ULt[se] + WLt[ce], ++S[257 + se], ++C[ce], D = u + P, ++w;
            } else x[E++] = e[u], ++S[e[u]];
          }
        }
        l = aRt(e, c, true, x, S, C, T, E, O, u - O, l);
      }
      return eRt(s, 0, r + $Lt(l) + i);
    }(a = e, (o = t).level == null ? 6 : o.level, o.mem == null ? Math.ceil(1.5 * Math.max(8, Math.min(13, Math.log(a.length)))) : 12 + o.mem, s, c)),
    u = l.length;
  return function (e, t) {
    var n = t.filename;
    if (e[0] = 31, e[1] = 139, e[2] = 8, e[8] = 2 > t.level ? 4 : t.level == 9 ? 2 : 0, e[9] = 3, t.mtime != 0 && cRt(e, 4, Math.floor(new Date(t.mtime || Date.now()) / 1e3)), n) {
      e[3] = 8;
      for (var r = 0; n.length >= r; ++r) e[r + 10] = n.charCodeAt(r);
    }
  }(l, t), cRt(l, u - 8, n.d()), cRt(l, u - 4, r), l;
}

var uRt = !!INt || !!FNt;
var dRt = `text/plain`;
var Cj = false;
var fRt = (e, t) => {
  var [n, r] = e.split(`#`),
    [i, a] = n.split(`?`);
  if (!a) return e;
  var o = a.split(`&`).filter(e => e.split(`=`)[0] !== t).join(`&`);
  return i + (o ? `?` + o : ``) + (r ? `#` + r : ``);
};
var wj = function (e, t, n) {
  n === void 0 && (n = true);
  var [r, i] = e.split(`?`),
    a = yk({}, t),
    o = i?.split(`&`).map(e => {
      var t,
        [r, i] = e.split(`=`),
        o = n && (t = a[r]) != null ? t : i;
      return delete a[r], r + `=` + o;
    }) ?? [],
    s = function (e, t) {
      var n, r;
      t === void 0 && (t = `&`);
      var i = [];
      return PA(e, function (e, t) {
        kk(e) || kk(t) || t === `undefined` || (n = encodeURIComponent((e => e instanceof File)(e) ? e.name : e.toString()), r = encodeURIComponent(t), i[i.length] = r + `=` + n);
      }), i.join(t);
    }(a);
  return s && o.push(s), r + `?` + o.join(`&`);
};
var Tj = (e, t) => JSON.stringify(e, (e, t) => typeof t == `bigint` ? t.toString() : t, t);
var pRt = e => {
  if (e.tr) return e.tr;
  var {
    data: t,
    compression: n
  } = e;
  if (t) {
    if (n === dj.GZipJS) {
      var r = lRt(function (e, t) {
        var n = e.length;
        if (typeof TextEncoder < `u`) return new TextEncoder().encode(e);
        for (var r = new fj(e.length + (e.length >>> 1)), i = 0, a = function (e) {
            r[i++] = e;
          }, o = 0; n > o; ++o) {
          if (i + 5 > r.length) {
            var s = new fj(i + 8 + (n - o << 1));
            s.set(r), r = s;
          }
          var c = e.charCodeAt(o);
          128 > c ? a(c) : 2048 > c ? (a(192 | c >>> 6), a(128 | 63 & c)) : c > 55295 && 57344 > c ? (a(240 | (c = 65536 + (0xffc00 & c) | 1023 & e.charCodeAt(++o)) >>> 18), a(128 | c >>> 12 & 63), a(128 | c >>> 6 & 63), a(128 | 63 & c)) : (a(224 | c >>> 12), a(128 | c >>> 6 & 63), a(128 | 63 & c));
        }
        return eRt(r, 0, i);
      }(Tj(t)), {
        mtime: 0
      });
      return {
        contentType: dRt,
        body: r.buffer.slice(r.byteOffset, r.byteOffset + r.byteLength),
        estimatedSize: r.byteLength
      };
    }
    if (n === dj.Base64) {
      var i = (e => `data=` + encodeURIComponent(typeof e == `string` ? e : Tj(e)))(function (e) {
        return e && btoa(encodeURIComponent(e).replace(/%([0-9A-F]{2})/g, (e, t) => String.fromCharCode(parseInt(t, 16))));
      }(Tj(t)));
      return {
        contentType: `application/x-www-form-urlencoded`,
        body: i,
        estimatedSize: new Blob([i]).size
      };
    }
    var a = Tj(t);
    return {
      contentType: `application/json`,
      body: a,
      estimatedSize: new Blob([a]).size
    };
  }
};
var mRt = e => {
  var t,
    n,
    r,
    i = pRt(e);
  return !i || (n = e.compression, r = ej(e.url, `compression`), n !== HNt.GZipJS && r !== HNt.GZipJS && r !== `gzip`) || ((t = i.body) instanceof ArrayBuffer ? GNt(new Uint8Array(t)) : ArrayBuffer.isView(t) && GNt(new Uint8Array(t.buffer, t.byteOffset, t.byteLength))) ? {
    url: e.url,
    encodedBody: i
  } : (Cj = true, {
    url: fRt(e.url, `compression`),
    encodedBody: pRt(yk({}, e, {
      compression: void 0,
      tr: void 0
    }))
  });
};
var hRt = function () {
  var e = vk(function* (e) {
    var t = yield function (e, t, n) {
      return JNt.apply(this, arguments);
    }(Tj(e.data), _k.DEBUG, {
      rethrow: true
    });
    if (!t) return e;
    var n = yield t.arrayBuffer();
    return yk({}, e, {
      tr: {
        contentType: dRt,
        body: n,
        estimatedSize: n.byteLength
      }
    });
  });
  return function (t) {
    return e.apply(this, arguments);
  };
}();
var gRt = (e, t) => wj(e, {
  _: new Date().getTime().toString(),
  ver: _k.JS_SDK_VERSION,
  compression: t
});
var Ej = [];
FNt && Ej.push({
  transport: `fetch`,
  method(e) {
    var {
        url: t,
        encodedBody: n
      } = mRt(e),
      {
        contentType: r,
        body: i,
        estimatedSize: a
      } = n ?? {},
      o = new Headers();
    PA(e.headers, function (e, t) {
      o.append(t, e);
    }), r && o.append(`Content-Type`, r);
    var s = null;
    if (LNt) {
      var c = new LNt();
      s = {
        signal: c.signal,
        timeout: setTimeout(() => c.abort(), e.timeout)
      };
    }
    FNt(t, yk({
      method: e?.method || `GET`,
      headers: o,
      keepalive: e.method === `POST` && 52428.8 > (a || 0),
      body: i,
      signal: s?.signal
    }, e.fetchOptions)).then(t => t.text().then(n => {
      var r = {
        statusCode: t.status,
        text: n
      };
      if (t.status === 200) try {
        r.json = JSON.parse(n);
      } catch (e) {
        aA.error(e);
      }
      e.callback == null || e.callback(r);
    })).catch(t => {
      aA.error(t), e.callback == null || e.callback({
        statusCode: 0,
        error: t
      });
    }).finally(() => s ? clearTimeout(s.timeout) : null);
  }
}), INt && Ej.push({
  transport: `XHR`,
  method(e) {
    var t = new INt(),
      {
        url: n,
        encodedBody: r
      } = mRt(e);
    t.open(e.method || `GET`, n, true);
    var {
      contentType: i,
      body: a
    } = r ?? {};
    PA(e.headers, function (e, n) {
      t.setRequestHeader(n, e);
    }), i && t.setRequestHeader(`Content-Type`, i), e.timeout && (t.timeout = e.timeout), e.disableXHRCredentials || (t.withCredentials = true), t.onreadystatechange = () => {
      if (t.readyState === 4) {
        var n = {
          statusCode: t.status,
          text: t.responseText
        };
        if (t.status === 200) try {
          n.json = JSON.parse(t.responseText);
        } catch {}
        e.callback == null || e.callback(n);
      }
    }, t.send(a);
  }
}), fk != null && fk.sendBeacon && Ej.push({
  transport: `sendBeacon`,
  method(e) {
    try {
      var {
          url: t,
          encodedBody: n
        } = mRt(e),
        r = wj(t, {
          beacon: `1`
        }),
        {
          contentType: i,
          body: a
        } = n ?? {};
      if (!a) return;
      var o = a instanceof Blob ? a : new Blob([a], {
        type: i
      });
      fk.sendBeacon(r, o);
    } catch {}
  }
});
var _Rt = 3e3;
var vRt = class {
  constructor(e, t) {
    this.Xr = true, this.ei = [], this.ti = Lk(t?.flush_interval_ms || _Rt, 250, 5e3, aA.createLogger(`flush interval`), _Rt), this.ri = e;
  }
  enqueue(e) {
    this.ei.push(e), this.ii || this.ni();
  }
  unload() {
    this.si();
    var e = this.ei.length > 0 ? this.oi() : {},
      t = Object.values(e);
    [...t.filter(e => e.url.indexOf(`/e`) === 0), ...t.filter(e => e.url.indexOf(`/e`) !== 0)].map(e => {
      this.ri(yk({}, e, {
        transport: `sendBeacon`
      }));
    });
  }
  enable() {
    this.Xr = false, this.ni();
  }
  ni() {
    var e = this;
    this.Xr || (this.ii = setTimeout(() => {
      if (this.si(), this.ei.length > 0) {
        var t = this.oi(),
          n = function () {
            var n = t[r],
              i = new Date().getTime();
            n.data && Tk(n.data) && PA(n.data, e => {
              e.offset = Math.abs(e.timestamp - i), delete e.timestamp;
            }), e.ri(n);
          };
        for (var r in t) n();
      }
    }, this.ti));
  }
  si() {
    clearTimeout(this.ii), this.ii = void 0;
  }
  oi() {
    var e = {};
    return PA(this.ei, t => {
      var n,
        r = t,
        i = (r ? r.batchKey : null) || r.url;
      kk(e[i]) && (e[i] = yk({}, r, {
        data: []
      })), (n = e[i].data) == null || n.push(r.data);
    }), this.ei = [], e;
  }
};
var yRt = [`retriesPerformedSoFar`];
var bRt = class {
  constructor(e) {
    this.ai = false, this.ui = 3e3, this.ei = [], this._instance = e, this.ei = [], this.li = true, !kk(uk) && `onLine` in uk.navigator && (this.li = uk.navigator.onLine, this.hi = () => {
      this.li = true, this.ci();
    }, this.di = () => {
      this.li = false;
    }, LA(uk, `online`, this.hi), LA(uk, `offline`, this.di));
  }
  get length() {
    return this.ei.length;
  }
  retriableRequest(e) {
    var {
        retriesPerformedSoFar: t
      } = e,
      n = VNt(e, yRt);
    Pk(t) && (n.url = wj(n.url, {
      retry_count: t
    })), this._instance._send_request(yk({}, n, {
      callback: e => {
        e.statusCode === 200 || e.statusCode >= 400 && 500 > e.statusCode || (t ?? 0) >= 10 ? n.callback == null || n.callback(e) : this.vi(yk({
          retriesPerformedSoFar: t
        }, n));
      }
    }));
  }
  vi(e) {
    var t = e.retriesPerformedSoFar || 0;
    e.retriesPerformedSoFar = t + 1;
    var n = function (e) {
        var t = 3e3 * 2 ** e,
          n = t / 2,
          r = Math.min(18e5, t),
          i = Math.random() - .5;
        return Math.ceil(r + i * (r - n));
      }(t),
      r = Date.now() + n;
    this.ei.push({
      retryAt: r,
      requestOptions: e
    });
    var i = `Enqueued failed request for retry in ` + n;
    navigator.onLine || (i += ` (Browser is offline)`), aA.warn(i), this.ai || (this.ai = true, this.fi());
  }
  fi() {
    if (this.pi && clearTimeout(this.pi), this.ei.length === 0) return this.ai = false, void (this.pi = void 0);
    this.pi = setTimeout(() => {
      this.li && this.ei.length > 0 && this.ci(), this.fi();
    }, this.ui);
  }
  ci() {
    var e = Date.now(),
      t = [],
      n = this.ei.filter(n => e > n.retryAt || (t.push(n), false));
    if (this.ei = t, n.length > 0) for (var {
      requestOptions: r
    } of n) this.retriableRequest(r);
  }
  unload() {
    for (var {
      requestOptions: e
    } of (this.pi &&= (clearTimeout(this.pi), void 0), this.ai = false, kk(uk) || (this.hi &&= (uk.removeEventListener(`online`, this.hi), void 0), this.di &&= (uk.removeEventListener(`offline`, this.di), void 0)), this.ei)) try {
      this._instance._send_request(yk({}, e, {
        transport: `sendBeacon`
      }));
    } catch (e) {
      aA.error(e);
    }
    this.ei = [];
  }
};
var xRt = class {
  constructor(e) {
    this.gi = () => {
      this.mi ||= {};
      var e = this.scrollElement(),
        t = this.scrollY(),
        n = e ? Math.max(0, e.scrollHeight - e.clientHeight) : 0,
        r = t + (e?.clientHeight || 0),
        i = e?.scrollHeight || 0;
      this.mi.lastScrollY = Math.ceil(t), this.mi.maxScrollY = Math.max(t, this.mi.maxScrollY ?? 0), this.mi.maxScrollHeight = Math.max(n, this.mi.maxScrollHeight ?? 0), this.mi.lastContentY = r, this.mi.maxContentY = Math.max(r, this.mi.maxContentY ?? 0), this.mi.maxContentHeight = Math.max(i, this.mi.maxContentHeight ?? 0);
    }, this._instance = e;
  }
  get yi() {
    return this._instance.config.scroll_root_selector;
  }
  getContext() {
    return this.mi;
  }
  resetContext() {
    var e = this.mi;
    return setTimeout(this.gi, 0), e;
  }
  startMeasuringScrollPosition() {
    LA(uk, `scroll`, this.gi, {
      capture: true
    }), LA(uk, `scrollend`, this.gi, {
      capture: true
    }), LA(uk, `resize`, this.gi);
  }
  scrollElement() {
    if (!this.yi) return uk?.document.documentElement;
    for (var e of Tk(this.yi) ? this.yi : [this.yi]) {
      var t = uk?.document.querySelector(e);
      if (t) return t;
    }
  }
  bi(e) {
    var t = e === `y` ? `scrollTop` : `scrollLeft`;
    if (this.yi) {
      var n = this.scrollElement();
      return n && n[t] || 0;
    }
    return uk ? e === `y` ? uk.scrollY || uk.pageYOffset || uk.document.documentElement.scrollTop || 0 : uk.scrollX || uk.pageXOffset || uk.document.documentElement.scrollLeft || 0 : 0;
  }
  scrollY() {
    return this.bi(`y`);
  }
  scrollX() {
    return this.bi(`x`);
  }
};
var SRt = e => OLt(e?.config.mask_personal_data_properties, e?.config.custom_personal_data_properties);
var CRt = class {
  constructor(e, t, n, r) {
    this.wi = e => {
      var t = this.xi();
      if (!t || t.sessionId !== e) {
        var n = {
          sessionId: e,
          props: this.Si(this._instance)
        };
        this.ki.register({
          [nIt]: n
        });
      }
    }, this._instance = e, this.Ci = t, this.ki = n, this.Si = r || SRt, this.Ci.onSessionId(this.wi);
  }
  xi() {
    return this.ki.props[nIt];
  }
  getSetOnceProps() {
    var e = this.xi()?.props;
    return e ? `r` in e ? kLt(e) : {
      $referring_domain: e.referringDomain,
      $pathname: e.initialPathName,
      utm_source: e.utm_source,
      utm_campaign: e.utm_campaign,
      utm_medium: e.utm_medium,
      utm_content: e.utm_content,
      utm_term: e.utm_term
    } : {};
  }
  getSessionProps() {
    var e = {};
    return PA(_It(this.getSetOnceProps()), (t, n) => {
      n === `$current_url` && (n = `url`), e[`$session_entry_` + ZNt(n)] = t;
    }), e;
  }
};
var wRt = class {
  constructor() {
    this.Ii = {};
  }
  on(e, t) {
    return this.Ii[e] || (this.Ii[e] = []), this.Ii[e].push(t), () => {
      this.Ii[e] = this.Ii[e].filter(e => e !== t);
    };
  }
  emit(e, t) {
    for (var n of this.Ii[e] || []) n(t);
    for (var r of this.Ii[`*`] || []) r(e, t);
  }
};
var TRt = oA(`[SessionId]`);
var ERt = class {
  on(e, t) {
    return this.Ti.on(e, t);
  }
  constructor(e, t, n) {
    var r;
    if (this.Ei = null, this.Mi = [], this.Ri = void 0, this.Ti = new wRt(), this.Pi = (e, t) => !(!Pk(e) || !Pk(t)) && Math.abs(e - t) > this.sessionTimeoutMs, !e.persistence) throw Error(`SessionIdManager requires a PostHogPersistence instance`);
    if (e.config.cookieless_mode === DA) throw Error(`SessionIdManager cannot be used with cookieless_mode="always"`);
    this.qt = e.config, this.ki = e.persistence, this.Oi = void 0, this.Li = void 0, this._sessionStartTimestamp = null, this._sessionActivityTimestamp = null, this.Fi = t || RA, this.Ai = n || RA;
    var i = this.qt.persistence_name || this.qt.token;
    if (this._sessionTimeoutMs = 1e3 * Lk(this.qt.session_idle_timeout_seconds || 1800, 60, 36e3, TRt.createLogger(`session_idle_timeout_seconds`), 1800), e.register({
      $configured_session_timeout_ms: this._sessionTimeoutMs
    }), this.Ni(), this.Di = `ph_` + i + `_window_id`, this.$i = `ph_` + i + `_primary_window_exists`, this.qi()) {
      var a = WA.F(this.Di),
        o = WA.F(this.$i);
      a && !o ? this.Oi = a : WA.q(this.Di), WA.N(this.$i, true);
    }
    if ((r = this.qt.bootstrap) != null && r.sessionID) try {
      var s = (e => {
        var t = this.qt.bootstrap.sessionID.replace(/-/g, ``);
        if (t.length !== 32) throw Error(`Not a valid UUID`);
        if (t[12] !== `7`) throw Error(`Not a UUIDv7`);
        return parseInt(t.substring(0, 12), 16);
      })();
      this.ji(this.qt.bootstrap.sessionID, new Date().getTime(), s);
    } catch (e) {
      TRt.error(`Invalid sessionID in bootstrap`, e);
    }
    this.Hi();
  }
  get sessionTimeoutMs() {
    return this._sessionTimeoutMs;
  }
  onSessionId(e) {
    return kk(this.Mi) && (this.Mi = []), this.Mi.push(e), this.Li && e(this.Li, this.Oi), () => {
      this.Mi = this.Mi.filter(t => t !== e);
    };
  }
  qi() {
    return this.qt.persistence !== `memory` && !this.ki.Tr && WA.O();
  }
  Ui(e) {
    e !== this.Oi && (this.Oi = e, this.qi() && WA.N(this.Di, e));
  }
  Bi() {
    return this.Oi ? this.Oi : this.qi() ? WA.F(this.Di) : null;
  }
  zi(e) {
    var t = this.Ei;
    return !jk(t) && !jk(e) && 5e3 > Math.abs(e - t);
  }
  ji(e, t, n) {
    var r = t !== this._sessionActivityTimestamp,
      i = e === this.Li && n === this._sessionStartTimestamp;
    this._sessionStartTimestamp = n, this._sessionActivityTimestamp = t, this.Li = e, i && !r || i && this.zi(t) || (this.Ei = t, this.ki.register({
      [dA]: [t, e, n]
    }));
  }
  Vi() {
    var e = this.qt?.persistence_save_debounce_ms;
    return Pk(e) && e > 0;
  }
  Wi() {
    if (!jk(this._sessionActivityTimestamp) && this._sessionActivityTimestamp !== this.Ei) {
      this.Vi() ? this.ki.refreshKey(dA) : (this.ki.flush(), this.ki.load());
      var [, e, t] = this.Zi();
      e === this.Li && t === this._sessionStartTimestamp && (this.Ei = this._sessionActivityTimestamp, this.ki.register({
        [dA]: [this._sessionActivityTimestamp, this.Li ?? null, this._sessionStartTimestamp]
      }), this.ki.flush());
    }
  }
  Gi() {
    var [e] = this.Zi(),
      t = Pk(e) ? e : 0,
      n = Pk(this._sessionActivityTimestamp) ? this._sessionActivityTimestamp : 0;
    return Math.max(t, n);
  }
  Zi() {
    var e = this.ki.props[dA];
    return Tk(e) && e.length === 2 && e.push(e[0]), e || [0, null, 0];
  }
  resetSessionId() {
    this.Ei = null, clearTimeout(this.Qi), this.Qi = void 0, this.ji(null, null, null);
  }
  destroy() {
    this.Wi(), clearTimeout(this.Qi), this.Qi = void 0, this.Ri && uk && (uk.removeEventListener(jA, this.Ri, {
      capture: false
    }), this.Ri = void 0), this.Mi = [];
  }
  Hi() {
    this.Ri = () => {
      this.Wi(), this.qi() && WA.q(this.$i);
    }, LA(uk, jA, this.Ri, {
      capture: false
    });
  }
  checkAndGetSessionAndWindowId(e, t) {
    if (e === void 0 && (e = false), t === void 0 && (t = null), this.qt.cookieless_mode === DA) throw Error(`checkAndGetSessionAndWindowId should not be called with cookieless_mode="always"`);
    var n = t || new Date().getTime(),
      [, r, i] = this.Zi(),
      a = this.Gi(),
      o = this.Bi(),
      s = Pk(i) && Math.abs(n - i) > 864e5,
      c = false,
      l = !r,
      u = !l && !e && this.Pi(n, a);
    l || u || s ? (r = this.Fi(), o = this.Ai(), TRt.info(`new session ID generated`, {
      sessionId: r,
      windowId: o,
      changeReason: {
        noSessionId: l,
        activityTimeout: u,
        sessionPastMaximumLength: s
      }
    }), i = n, c = true) : o || (o = this.Ai(), c = true);
    var d = Pk(a) && e && !s ? a : n,
      f = Pk(i) ? i : new Date().getTime();
    return this.Ui(o), this.ji(r, d, f), e || this.Ni(), c && this.Mi.forEach(e => e(r, o, c ? {
      noSessionId: l,
      activityTimeout: u,
      sessionPastMaximumLength: s
    } : void 0)), {
      sessionId: r,
      windowId: o,
      sessionStartTimestamp: f,
      changeReason: c ? {
        noSessionId: l,
        activityTimeout: u,
        sessionPastMaximumLength: s
      } : void 0,
      lastActivityTimestamp: a
    };
  }
  Ni() {
    clearTimeout(this.Qi), this.Qi = setTimeout(() => {
      var e = this.Gi();
      if (this.Pi(new Date().getTime(), e)) {
        var t = this.Li;
        this.resetSessionId(), this.Ti.emit(`forcedIdleReset`, {
          idleSessionId: t
        });
      }
    }, 1.1 * this.sessionTimeoutMs);
  }
};
var DRt = function (e, t) {
  if (!e) return false;
  var n = e.userAgent;
  if (n && XNt(n, t)) return true;
  try {
    var r = e?.userAgentData;
    if (r != null && r.brands && r.brands.some(e => XNt(e?.brand, t))) return true;
  } catch {}
  return !!e.webdriver;
};
var Dj = function (e, t) {
  if (!function (e) {
    try {
      new RegExp(e);
    } catch {
      return false;
    }
    return true;
  }(t)) return false;
  try {
    return new RegExp(t).test(e);
  } catch {
    return false;
  }
};
function ORt(e, t, n) {
  return Tj({
    distinct_id: e,
    userPropertiesToSet: t,
    userPropertiesToSetOnce: n
  });
}

var kRt = {
  exact: (e, t) => t.some(t => e.some(e => t === e)),
  is_not: (e, t) => t.every(t => e.every(e => t !== e)),
  regex: (e, t) => t.some(t => e.some(e => Dj(t, e))),
  not_regex: (e, t) => t.every(t => e.every(e => !Dj(t, e))),
  icontains: (e, t) => t.map(Oj).some(t => e.map(Oj).some(e => t.includes(e))),
  not_icontains: (e, t) => t.map(Oj).every(t => e.map(Oj).every(e => !t.includes(e))),
  gt: (e, t) => t.some(t => {
    var n = parseFloat(t);
    return !isNaN(n) && e.some(e => n > parseFloat(e));
  }),
  lt: (e, t) => t.some(t => {
    var n = parseFloat(t);
    return !isNaN(n) && e.some(e => n < parseFloat(e));
  })
};
var Oj = e => e.toLowerCase();
function ARt(e, t) {
  return !e || Object.entries(e).every(e => {
    var [n, r] = e,
      i = t?.[n];
    if (kk(i) || jk(i)) return false;
    var a = [String(i)],
      o = kRt[r.operator];
    return !!o && o(r.values, a);
  });
}

var jRt = `custom`;
var MRt = `i.posthog.com`;
var NRt = /^\/static\//;
var PRt = class {
  constructor(e) {
    this.Ji = {}, this.instance = e;
  }
  get apiHost() {
    var e = this.instance.config.api_host.trim().replace(/\/$/, ``);
    return e === `https://app.posthog.com` ? `https://us.i.posthog.com` : e;
  }
  get flagsApiHost() {
    var e = this.instance.config.flags_api_host;
    return e ? e.trim().replace(/\/$/, ``) : this.apiHost;
  }
  get uiHost() {
    var e = this.instance.config.ui_host?.replace(/\/$/, ``);
    return e ||= this.apiHost.replace(`.` + MRt, `.posthog.com`), e === `https://app.posthog.com` ? `https://us.posthog.com` : e;
  }
  get region() {
    return this.Ji[this.apiHost] || (this.Ji[this.apiHost] = /https:\/\/(app|us|us-assets)(\.i)?\.posthog\.com/i.test(this.apiHost) ? `us` : /https:\/\/(eu|eu-assets)(\.i)?\.posthog\.com/i.test(this.apiHost) ? `eu` : jRt), this.Ji[this.apiHost];
  }
  Ki(e) {
    var t = this.instance.config.__preview_external_dependency_versioned_paths;
    if (typeof t == `string` && NRt.test(e)) return t.trim().replace(/\/$/, ``) || void 0;
  }
  endpointFor(e, t) {
    if (t === void 0 && (t = ``), t &&= t[0] === `/` ? t : `/` + t, e === `ui`) return this.uiHost + t;
    if (e === `flags`) return this.flagsApiHost + t;
    if (e === `assets`) {
      var n = this.Ki(t);
      if (n) return `` + n + t;
    }
    if (this.region === jRt) return this.apiHost + t;
    var r = MRt + t;
    switch (e) {
      case `assets`:
        return `https://` + this.region + `-assets.` + r;
      case `api`:
        return `https://` + this.region + `.` + r;
    }
  }
};
var kj = oA(`[Surveys]`);
var FRt = `seenSurvey_`;
var IRt = [FLt.Popover, FLt.Widget, FLt.API];
var LRt = {
  ignoreConditions: false,
  ignoreDelay: false,
  displayType: LLt.Popover
};
var RRt = oA(`[PostHog ExternalIntegrations]`);
var zRt = {
  intercom: `intercom-integration`,
  crispChat: `crisp-chat-integration`
};
var BRt = class {
  constructor(e) {
    this._instance = e;
  }
  lr(e, t) {
    var n;
    (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this._instance, e, e => {
      if (e) return RRt.error(`failed to load script`, e);
      t();
    });
  }
  startIfEnabledOrStop() {
    var e = this,
      t = function (t) {
        var n, i, a;
        !r || (n = gk.__PosthogExtensions__) != null && (n = n.integrations) != null && n[t] || e.lr(zRt[t], () => {
          var n;
          (n = gk.__PosthogExtensions__) == null || (n = n.integrations) == null || (n = n[t]) == null || n.start(e._instance);
        }), !r && (i = gk.__PosthogExtensions__) != null && (i = i.integrations) != null && i[t] && ((a = gk.__PosthogExtensions__) == null || (a = a.integrations) == null || (a = a[t]) == null || a.stop());
      };
    for (var [n, r] of Object.entries((i = this._instance.config.integrations) ?? {})) {
      var i;
      t(n);
    }
  }
};
var Aj;
var jj = {};
var VRt = 0;
var HRt = () => {};
var URt = `Consent opt in/out is not valid with cookieless_mode="always" and will be ignored`;
var Mj = `Surveys module not available`;
var WRt = `sanitize_properties is deprecated. Use before_send instead`;
var GRt = `Invalid value for property_denylist config: `;
var Nj = `posthog`;
var KRt = !uRt && hk?.indexOf(`MSIE`) === -1 && hk?.indexOf(`Mozilla`) === -1;
var qRt = e => {
  var t;
  return yk({
    api_host: `https://us.i.posthog.com`,
    flags_api_host: null,
    ui_host: null,
    token: ``,
    autocapture: true,
    cross_subdomain_cookie: yIt(pk?.location),
    persistence: `localStorage+cookie`,
    persistence_name: ``,
    cookie_persisted_properties: [],
    loaded: HRt,
    save_campaign_params: true,
    custom_campaign_params: [],
    custom_blocked_useragents: [],
    save_referrer: true,
    capture_pageleave: `if_capture_pageview`,
    defaults: e ?? `unset`,
    __preview_deferred_init_extensions: false,
    __preview_external_dependency_versioned_paths: false,
    __preview_cookie_wins_on_conflict: false,
    debug: mk && Ak(mk?.search) && mk.search.indexOf(`__posthog_debug=true`) !== -1 || false,
    cookie_expiration: 365,
    upgrade: false,
    disable_session_recording: false,
    disable_persistence: false,
    disable_web_experiments: true,
    disable_surveys: false,
    disable_surveys_automatic_display: false,
    disable_conversations: false,
    disable_product_tours: false,
    disable_external_dependency_loading: false,
    enable_recording_console_log: void 0,
    secure_cookie: (uk == null || (t = uk.location) == null ? void 0 : t.protocol) === `https:`,
    ip: false,
    opt_out_capturing_by_default: false,
    opt_out_persistence_by_default: false,
    opt_out_useragent_filter: false,
    opt_out_capturing_persistence_type: `localStorage`,
    consent_persistence_name: null,
    opt_out_capturing_cookie_prefix: null,
    opt_in_site_apps: false,
    property_denylist: [],
    respect_dnt: false,
    sanitize_properties: null,
    request_headers: {},
    request_batching: true,
    properties_string_max_length: 65535,
    mask_all_element_attributes: false,
    mask_all_text: false,
    mask_personal_data_properties: false,
    custom_personal_data_properties: [],
    advanced_disable_flags: false,
    advanced_disable_decide: false,
    advanced_disable_feature_flags: false,
    advanced_disable_feature_flags_on_first_load: false,
    advanced_only_evaluate_survey_feature_flags: false,
    advanced_feature_flags_dedup_per_session: false,
    advanced_enable_surveys: false,
    advanced_disable_toolbar_metrics: false,
    feature_flag_request_timeout_ms: 3e3,
    surveys_request_timeout_ms: 1e4,
    on_request_error(e) {
      aA.error(`Bad HTTP status: ` + e.statusCode + ` ` + e.text);
    },
    get_device_id: e => e,
    capture_performance: void 0,
    name: `posthog`,
    bootstrap: {},
    disable_compression: false,
    session_idle_timeout_seconds: 1800,
    person_profiles: dIt,
    before_send: void 0,
    request_queue_config: {
      flush_interval_ms: _Rt
    },
    error_tracking: {},
    _onCapture: HRt,
    __preview_eager_load_replay: false
  }, (e => ({
    rageclick: e && e >= `2026-05-30` ? {
      content_ignorelist: KIt,
      ignore_text_selection: true
    } : !e || `2025-11-30` > e || {
      content_ignorelist: true
    },
    capture_pageview: !e || `2025-05-24` > e || `history_change`,
    session_recording: e && e >= `2025-11-30` ? {
      strictMinimumDuration: true
    } : {},
    external_scripts_inject_target: e && e >= `2026-01-30` ? `head` : `body`,
    internal_or_test_user_hostname: e && e >= `2026-01-30` ? /^(localhost|127\.0\.0\.1)$/ : void 0,
    persistence_save_debounce_ms: e && e >= `2026-05-30` ? 250 : 0,
    split_storage: !(!e || `2026-05-30` > e)
  }))(e));
};
var JRt = [[`process_person`, `person_profiles`], [`xhr_headers`, `request_headers`], [`cookie_name`, `persistence_name`], [`disable_cookie`, `disable_persistence`], [`store_google`, `save_campaign_params`], [`verbose`, `debug`]];
var YRt = e => {
  var t = {};
  for (var [n, r] of JRt) kk(e[n]) || (t[r] = e[n]);
  var i = FA({}, t, e);
  return Tk(e.property_blacklist) && (kk(e.property_denylist) ? i.property_denylist = e.property_blacklist : Tk(e.property_denylist) ? i.property_denylist = [...e.property_blacklist, ...e.property_denylist] : aA.error(GRt + e.property_denylist)), i;
};
var XRt = class {
  constructor() {
    this.__forceAllowLocalhost = false;
  }
  get Yi() {
    return this.__forceAllowLocalhost;
  }
  set Yi(e) {
    aA.error("WebPerformanceObserver is deprecated and has no impact on network capture. Use `_forceAllowLocalhostNetworkCapture` on `posthog.sessionRecording`"), this.__forceAllowLocalhost = e;
  }
};
var Pj = class e {
  Xi(e, t) {
    if (e) {
      var n = this.en.indexOf(e);
      n !== -1 && this.en.splice(n, 1);
    }
    return this.en.push(t), t.initialize == null || t.initialize(), t;
  }
  tn() {
    return this.config.cookieless_mode === DA || this.config.cookieless_mode === EA && this.consent.isRejected();
  }
  get decideEndpointWasHit() {
    var e;
    return (e = this.featureFlags?.hasLoadedFlags) != null && e;
  }
  get flagsEndpointWasHit() {
    var e;
    return (e = this.featureFlags?.hasLoadedFlags) != null && e;
  }
  constructor() {
    this.webPerformance = new XRt(), this.rn = false, this.version = _k.LIB_VERSION, this.nn = new wRt(), this.en = [], this._calculate_event_properties = this.calculateEventProperties.bind(this), this.config = qRt(), this.SentryIntegration = _Lt, this.sentryIntegration = e => function (e, t) {
      var n = gLt(e, t);
      return {
        name: hLt,
        processEvent: e => n(e)
      };
    }(this, e), this.__request_queue = [], this.__loaded = false, this.analyticsDefaultEndpoint = `/e/`, this.sn = false, this.an = null, this.un = null, this.ln = null, this.scrollManager = new xRt(this), this.pageViewManager = new vLt(this), this.rateLimiter = new VLt(this), this.requestRouter = new PRt(this), this.consent = new jIt(this), this.externalIntegrations = new BRt(this);
    var t = e.__defaultExtensionClasses ?? {};
    this.featureFlags = t.featureFlags && new t.featureFlags(this), this.toolbar = t.toolbar && new t.toolbar(this), this.surveys = t.surveys && new t.surveys(this), this.conversations = t.conversations && new t.conversations(this), this.logs = t.logs && new t.logs(this), this.experiments = t.experiments && new t.experiments(this), this.exceptions = t.exceptions && new t.exceptions(this), this.people = {
      set: (e, t, n) => {
        var r = Ak(e) ? {
          [e]: t
        } : e;
        this.setPersonProperties(r), n?.({});
      },
      set_once: (e, t, n) => {
        var r = Ak(e) ? {
          [e]: t
        } : e;
        this.setPersonProperties(void 0, r), n?.({});
      }
    }, this.on(`eventCaptured`, e => aA.info(`send "` + e?.event + `"`, e));
  }
  init(t, n, r) {
    if (r && r !== Nj) {
      var i = jj[r] ?? new e();
      return i._init(t, n, r), jj[r] = i, jj[Nj][r] = i, i;
    }
    return this._init(t, n, r);
  }
  _init(e, t, n) {
    var r;
    t === void 0 && (t = {});
    var i = Ak(e) ? e.trim() : ``;
    if (!i) return aA.critical(`PostHog was initialized without a token. This likely indicates a misconfiguration. Please check the first argument passed to posthog.init()`), this;
    if (this.__loaded) return console.warn(`[PostHog.js]`, `You have already initialized PostHog! Re-initializing is a no-op`), this;
    this.__loaded = true, this.config = {}, t.debug = this.hn(t.debug), this.cn = t, this.dn = [], t.person_profiles ? this.un = t.person_profiles : t.process_person && (this.un = t.process_person);
    var a = qRt(t.defaults),
      o = YRt(t),
      s = FA({}, a, o, {
        name: n,
        token: i
      });
    Dk(a.rageclick) && Dk(o.rageclick) && (s.rageclick = FA({}, a.rageclick, o.rageclick)), this.set_config(s), this.config.on_xhr_error && aA.error(`on_xhr_error is deprecated. Use on_request_error instead`), this.compression = t.disable_compression ? void 0 : dj.GZipJS;
    var c = this.vn();
    this.persistence = new PLt(this.config, c), this.sessionPersistence = this.config.persistence === `sessionStorage` || this.config.persistence === `memory` ? this.persistence : new PLt(yk({}, this.config, {
      persistence: `sessionStorage`
    }), c, false);
    var l = yk({}, this.persistence.props),
      u = yk({}, this.sessionPersistence.props);
    this.register({
      $initialization_time: new Date().toISOString()
    }), this.fn = new vRt(e => this.pn(e), this.config.request_queue_config), this.gn = new bRt(this), this.__request_queue = [];
    var d = this.tn();
    if (d || (this.sessionManager = new ERt(this), this.sessionPropsManager = new CRt(this, this.sessionManager, this.persistence)), this.config.__preview_deferred_init_extensions ? (aA.info(`Deferring extension initialization to improve startup performance`), setTimeout(() => {
      this.mn(d);
    }, 0)) : (aA.info(`Initializing extensions synchronously`), this.mn(d)), _k.DEBUG = _k.DEBUG || this.config.debug, _k.DEBUG && aA.info(`Starting in debug mode`, {
      this: this,
      config: t,
      thisC: yk({}, this.config),
      p: l,
      s: u
    }), !this.config.identity_distinct_id || (r = t.bootstrap) != null && r.distinctID || (t.bootstrap = yk({}, t.bootstrap, {
      distinctID: this.config.identity_distinct_id,
      isIdentifiedID: true
    })), t.bootstrap?.distinctID !== void 0) {
      var f = t.bootstrap.distinctID,
        p = this.get_distinct_id(),
        m = this.persistence.get_property(SA);
      if (t.bootstrap.isIdentifiedID && p != null && p !== f && m === OA) this.identify(f);else if (t.bootstrap.isIdentifiedID && p != null && p !== f && m === kA) aA.warn(`Bootstrap distinctID differs from an already-identified user. The existing identity is preserved. Call reset() before reinitializing if you intend to switch users.`);else {
        var h = this.config.get_device_id(RA()),
          g = t.bootstrap.isIdentifiedID ? h : f;
        this.persistence.set_property(SA, t.bootstrap.isIdentifiedID ? kA : OA), this.register({
          distinct_id: f,
          $device_id: g
        });
      }
    }
    if (d) this.register_once({
      distinct_id: TA,
      $device_id: null
    }, ``);else if (!this.get_distinct_id()) {
      var _ = this.config.get_device_id(RA());
      this.register_once({
        distinct_id: _,
        $device_id: _
      }, ``), this.persistence.set_property(SA, OA);
    }
    return LA(uk, `onpagehide` in self ? `pagehide` : `unload`, this._handle_unload.bind(this), {
      passive: false
    }), t.segment ? function (e, t) {
      var n = e.config.segment;
      if (!n) return t();
      (function (e, t) {
        var n = e.config.segment;
        if (!n) return t();
        var r = n => {
            var r = () => n.anonymousId() || RA();
            e.config.get_device_id = r, n.id() && (e.register({
              distinct_id: n.id(),
              $device_id: r()
            }), e.persistence.set_property(SA, kA)), t();
          },
          i = n.user();
        `then` in i && Ek(i.then) ? i.then(r) : r(i);
      })(e, () => {
        n.register((e => {
          Promise && Promise.resolve || mLt.warn(`This browser does not have Promise support, and can not use the segment integration`);
          var t = (t, n) => {
            if (!n) return t;
            t.event.userId || t.event.anonymousId === e.get_distinct_id() || (mLt.info(`No userId set, resetting PostHog`), e.reset()), t.event.userId && t.event.userId !== e.get_distinct_id() && (mLt.info(`UserId set, identifying with PostHog`), e.identify(t.event.userId));
            var r = e.calculateEventProperties(n, t.event.properties);
            return t.event.properties = Object.assign({}, r, t.event.properties), t;
          };
          return {
            name: `PostHog JS`,
            type: `enrichment`,
            version: `1.0.0`,
            isLoaded: () => true,
            load: () => Promise.resolve(),
            track: e => t(e, e.event.event),
            page: e => t(e, MA),
            identify: e => t(e, pIt),
            screen: e => t(e, `$screen`)
          };
        })(e)).then(() => {
          t();
        });
      });
    }(this, () => this.yn()) : this.yn(), Ek(this.config._onCapture) && this.config._onCapture !== HRt && (aA.warn("onCapture is deprecated. Please use `before_send` instead"), this.on(`eventCaptured`, e => this.config._onCapture(e.event, e))), this.config.ip && aA.warn('The `ip` config option has NO EFFECT AT ALL and has been deprecated. Use a custom transformation or "Discard IP data" project setting instead. See https://posthog.com/tutorials/web-redact-properties#hiding-customer-ip-address for more information.'), this;
  }
  mn(t) {
    var n = performance.now(),
      r = yk({}, e.__defaultExtensionClasses, this.config.__extensionClasses),
      i = [];
    r.featureFlags && this.en.push(this.featureFlags = this.featureFlags ?? new r.featureFlags(this)), r.exceptions && this.en.push(this.exceptions = this.exceptions ?? new r.exceptions(this)), r.historyAutocapture && this.en.push(this.historyAutocapture = new r.historyAutocapture(this)), r.tracingHeaders && this.en.push(this.tracingHeaders = new r.tracingHeaders(this)), r.siteApps && this.en.push(this.siteApps = new r.siteApps(this)), r.sessionRecording && !t && this.en.push(this.sessionRecording = new r.sessionRecording(this)), this.config.disable_scroll_properties || i.push(() => {
      this.scrollManager.startMeasuringScrollPosition();
    }), r.autocapture && this.en.push(this.autocapture = new r.autocapture(this)), r.surveys && this.en.push(this.surveys = this.surveys ?? new r.surveys(this)), r.logs && this.en.push(this.logs = this.logs ?? new r.logs(this)), r.conversations && this.en.push(this.conversations = this.conversations ?? new r.conversations(this)), r.productTours && this.en.push(this.productTours = new r.productTours(this)), r.heatmaps && this.en.push(this.heatmaps = new r.heatmaps(this)), r.webVitalsAutocapture && this.en.push(this.webVitalsAutocapture = new r.webVitalsAutocapture(this)), r.exceptionObserver && this.en.push(this.exceptionObserver = new r.exceptionObserver(this)), r.deadClicksAutocapture && this.en.push(this.deadClicksAutocapture = new r.deadClicksAutocapture(this, fLt)), r.toolbar && this.en.push(this.toolbar = this.toolbar ?? new r.toolbar(this)), r.experiments && this.en.push(this.experiments = this.experiments ?? new r.experiments(this)), this.en.forEach(e => {
      e.initialize && i.push(() => {
        e.initialize == null || e.initialize();
      });
    }), i.push(() => {
      if (this.bn) {
        var e = this.bn;
        this.bn = void 0, this.Qr(e);
      }
    }), this._n(i, n);
  }
  _n(e, t) {
    for (; e.length > 0;) {
      if (this.config.__preview_deferred_init_extensions && performance.now() - t >= 30 && e.length > 0) return void setTimeout(() => {
        this._n(e, t);
      }, 0);
      var n = e.shift();
      if (n) try {
        n();
      } catch (e) {
        aA.error(`Error initializing extension:`, e);
      }
    }
    var r = Math.round(performance.now() - t);
    this.register_for_session({
      [sIt]: this.config.__preview_deferred_init_extensions ? `deferred` : `synchronous`,
      [cIt]: r
    }), this.config.__preview_deferred_init_extensions && aA.info(`PostHog extensions initialized (` + r + `ms)`);
  }
  Qr(e) {
    var t;
    if (!pk || !pk.body) return aA.info(`document not ready yet, trying again in 500 milliseconds...`), void setTimeout(() => {
      this.Qr(e);
    }, 500);
    this.config.__preview_deferred_init_extensions && (this.bn = e), this.wn = e, this.compression = void 0, e.supportedCompression && !this.config.disable_compression && (this.compression = Sk(e.supportedCompression, dj.GZipJS) ? dj.GZipJS : Sk(e.supportedCompression, dj.Base64) ? dj.Base64 : void 0), (t = e.analytics) != null && t.endpoint && (this.analyticsDefaultEndpoint = e.analytics.endpoint), this.set_config({
      person_profiles: this.un ? this.un : dIt
    }), this.en.forEach(t => t.onRemoteConfig == null ? void 0 : t.onRemoteConfig(e));
  }
  yn() {
    try {
      this.config.loaded(this);
    } catch (e) {
      aA.critical("`loaded` function failed", e);
    }
    if (this.xn(), this.config.internal_or_test_user_hostname && mk != null && mk.hostname) {
      var e = mk.hostname,
        t = this.config.internal_or_test_user_hostname;
      (typeof t == `string` ? e === t : t.test(e)) && this.setInternalOrTestUser();
    }
    this.config.capture_pageview && setTimeout(() => {
      (this.consent.isOptedIn() || this.tn()) && this.Sn();
    }, 1), this.kn = new HLt(this), this.kn.load();
  }
  xn() {
    var e;
    this.is_capturing() && this.config.request_batching && ((e = this.fn) == null || e.enable());
  }
  _dom_loaded() {
    this.is_capturing() && NA(this.__request_queue, e => this.pn(e)), this.__request_queue = [], this.xn();
  }
  _handle_unload() {
    var e, t, n, r;
    (e = this.surveys) == null || e.handlePageUnload(), this.config.request_batching ? (this.Cn() && this.capture(fIt), (t = this.logs) == null || t.flushLogs(`sendBeacon`), (n = this.fn) == null || n.unload(), (r = this.gn) == null || r.unload()) : this.Cn() && this.capture(fIt, null, {
      transport: `sendBeacon`
    });
  }
  _send_request(e) {
    this.__loaded && (KRt ? this.__request_queue.push(e) : this.rateLimiter.isServerRateLimited(e.batchKey) || (e.transport = e.transport || this.config.api_transport, e.url = wj(e.url, {
      ip: +!!this.config.ip
    }), e.headers = yk({}, this.config.request_headers, e.headers), e.compression = e.compression === `best-available` ? this.compression : e.compression, e.disableXHRCredentials = this.config.__preview_disable_xhr_credentials, this.config.__preview_disable_beacon && (e.disableTransport = [`sendBeacon`]), e.fetchOptions = e.fetchOptions || this.config.fetch_options, (e => {
      var t = yk({}, e);
      t.timeout = t.timeout || 6e4, t.url = gRt(t.url, t.compression);
      var n = t.transport ?? `fetch`,
        r = Ej.filter(e => !t.disableTransport || !e.transport || !t.disableTransport.includes(e.transport)),
        i = function (e, t) {
          for (var r = 0; e.length > r; r++) if (e[r].transport === n) return e[r];
        }(r)?.method ?? r[0].method;
      if (!i) throw Error(`No available transport method`);
      n !== `sendBeacon` && t.data && t.compression === dj.GZipJS && RNt && !Cj ? hRt(t).then(e => {
        i(e);
      }).catch(n => {
        if (KNt(n)) return Cj = true, void i(yk({}, t, {
          compression: void 0,
          url: gRt(e.url, void 0)
        }));
        (e => {
          if (!e || typeof e != `object`) return false;
          var t = `name` in e ? String(e.name) : ``;
          return KNt(e) || t === WNt;
        })(n) && (Cj = true), i(t);
      }) : i(t);
    })(yk({}, e, {
      callback: t => {
        var n, r;
        this.rateLimiter.checkForLimiting(t), 400 > t.statusCode || (n = (r = this.config).on_request_error) == null || n.call(r, t), e.callback == null || e.callback(t);
      }
    }))));
  }
  pn(e) {
    this.gn ? this.gn.retriableRequest(e) : this._send_request(e);
  }
  _execute_array(e) {
    VRt++;
    try {
      var t,
        n = [],
        r = [],
        i = [];
      NA(e, e => {
        if (e) {
          if (Tk(t = e[0])) i.push(e);else if (Ek(e)) try {
            e.call(this);
          } catch (t) {
            aA.error(`Error executing queued PostHog call`, e, t);
          } else Tk(e) && t === `alias` ? n.push(e) : Tk(e) && t.indexOf(`capture`) !== -1 && Ek(this[t]) ? i.push(e) : r.push(e);
        }
      });
      var a = function (e, t) {
        NA(e, function (e) {
          try {
            if (Tk(e[0])) {
              var n = t;
              PA(e, function (e) {
                n = n[e[0]].apply(n, e.slice(1));
              });
            } else t[e[0]].apply(t, e.slice(1));
          } catch (t) {
            aA.error(`Error executing queued PostHog call`, e, t);
          }
        });
      };
      a(n, this), a(r, this), a(i, this);
    } finally {
      VRt--;
    }
  }
  push(t) {
    if (VRt > 0 && Tk(t) && Ak(t[0])) {
      var n = e.prototype[t[0]];
      Ek(n) && n.apply(this, t.slice(1));
    } else this._execute_array([t]);
  }
  capture(e, t, n) {
    var r, i, a, o;
    if (this.__loaded && this.persistence && this.sessionPersistence && this.fn) {
      if (this.is_capturing()) {
        if (!kk(e) && Ak(e)) {
          var s = !this.config.opt_out_useragent_filter && this._is_bot();
          if (!s || this.config.__preview_capture_bot_pageviews) {
            var c = n != null && n.skip_client_rate_limiting ? void 0 : this.rateLimiter.clientRateLimitContext();
            if (c == null || !c.isRateLimited) {
              t != null && t.$current_url && !Ak(t?.$current_url) && (aA.error("Invalid `$current_url` property provided to `posthog.capture`. Input must be a string. Ignoring provided value."), t == null || delete t.$current_url), e !== `$exception` || n != null && n.In || aA.warn("Using `posthog.capture('$exception')` is unreliable because it does not attach required metadata. Use `posthog.captureException(error)` instead, which attaches required metadata automatically."), this.sessionPersistence.update_search_keyword(), this.config.save_campaign_params && this.sessionPersistence.update_campaign_params(), this.config.save_referrer && this.sessionPersistence.update_referrer_info(), (this.config.save_campaign_params || this.config.save_referrer) && this.persistence.set_initial_person_info();
              var l = new Date(),
                u = n?.timestamp || l,
                d = n?.uuid || RA(),
                f = {
                  uuid: d,
                  event: e,
                  properties: this.calculateEventProperties(e, t || {}, u, d)
                };
              e === MA && this.config.__preview_capture_bot_pageviews && s && (f.event = `$bot_pageview`, f.properties.$browser_type = `bot`), c && (f.properties.$lib_rate_limit_remaining_tokens = c.remainingTokens), n != null && n.$set && (f.$set = n?.$set);
              var p,
                m,
                h,
                g = this.Tn(n?.$set_once, e !== mIt, e === pIt);
              if (g && (f.$set_once = g), n != null && n._noTruncate || (r = this.config.properties_string_max_length, i = f, a = e => Ak(e) ? e.slice(0, r) : e, o = new Set(), f = function e(t, n) {
                return t === Object(t) ? o.has(t) ? void 0 : (o.add(t), Tk(t) ? (r = [], NA(t, t => {
                  r.push(e(t));
                })) : (r = {}, PA(t, (t, n) => {
                  o.has(t) || (r[n] = e(t, n));
                })), r) : a ? a(t) : t;
                var r;
              }(i)), f.timestamp = u, kk(n?.timestamp) || (f.properties.$event_time_override_provided = true, f.properties.$event_time_override_system_time = l), e === lj.DISMISSED || e === lj.SENT) {
                var _ = t?.[ILt.SURVEY_ID],
                  v = t?.[ILt.SURVEY_ITERATION];
                (e => {
                  try {
                    var t = (e => ((e, t) => {
                      var n = `` + FRt + t.id;
                      return t.current_iteration && t.current_iteration > 0 && (n = `` + FRt + t.id + `_` + t.current_iteration), n;
                    })(0, e))(e);
                    if (localStorage.getItem(t)) return;
                    localStorage.setItem(t, `true`);
                  } catch (e) {
                    kj.error(`Failed to persist survey seen state`, e);
                  }
                })({
                  id: _,
                  current_iteration: v
                }), f.$set = yk({}, f.$set, {
                  [(p = {
                    id: _,
                    current_iteration: v
                  }, m = e === lj.SENT ? `responded` : `dismissed`, h = `$survey_` + m + `/` + p.id, p.current_iteration && p.current_iteration > 0 && (h = `$survey_` + m + `/` + p.id + `/` + p.current_iteration), h)]: true
                });
              } else e === lj.SHOWN && (f.$set = yk({}, f.$set, {
                [ILt.SURVEY_LAST_SEEN_DATE]: new Date().toISOString()
              }));
              if (e === RLt.SHOWN) {
                var y = t?.[zLt.TOUR_TYPE];
                y && (f.$set = yk({}, f.$set, {
                  [zLt.TOUR_LAST_SEEN_DATE + `/` + y]: new Date().toISOString()
                }));
              }
              var b = yk({}, f.properties.$set, f.$set);
              if (Ok(b) || this.setPersonPropertiesForFlags(b), !Mk(this.config.before_send)) {
                var x = this.En(f);
                if (!x) return;
                f = x;
              }
              this.nn.emit(`eventCaptured`, f);
              var S = {
                method: `POST`,
                url: n?._url ?? this.requestRouter.endpointFor(`api`, this.analyticsDefaultEndpoint),
                data: f,
                compression: `best-available`,
                batchKey: n?._batchKey,
                transport: n?.transport
              };
              return !this.config.request_batching || n && (n == null || !n._batchKey) || n != null && n.send_instantly ? this.pn(S) : this.fn.enqueue(S), f;
            }
            aA.critical(`This capture call is ignored due to client rate limiting.`);
          }
        } else aA.error(`No event name provided to posthog.capture`);
      }
    } else aA.uninitializedWarning(`posthog.capture`);
  }
  _addCaptureHook(e) {
    return this.on(`eventCaptured`, t => e(t.event, t));
  }
  calculateEventProperties(e, t, n, r, i) {
    if (n ||= new Date(), !this.persistence || !this.sessionPersistence) return t;
    var a = i ? void 0 : this.persistence.remove_event_timer(e),
      o = yk({}, t);
    if (o.token = this.config.token, o.$config_defaults = this.config.defaults, this.tn() && (o.$cookieless_mode = true), e === `$snapshot`) {
      var s = yk({}, this.persistence.properties(), this.sessionPersistence.properties());
      return o.distinct_id = s.distinct_id, (!Ak(o.distinct_id) && !Nk(o.distinct_id) || ePt(o.distinct_id)) && aA.error(`Invalid distinct_id for replay event. This indicates a bug in your implementation`), o;
    }
    var c,
      l = function (e, t) {
        var n, r, i;
        if (!hk) return {};
        var a,
          o,
          s,
          c,
          l,
          u = e ? [...ij, ...(t || [])] : [],
          [d, f] = function (e) {
            for (var t = 0; XPt.length > t; t++) {
              var [n, r] = XPt[t],
                i = n.exec(e),
                a = i && (Ek(r) ? r(i, e) : r);
              if (a) return a;
            }
            return [``, ``];
          }(hk),
          p = (a = typeof navigator < `u` ? navigator : void 0) != null && a.brave ? {
            brave: true
          } : {},
          m = FA(_It({
            $os: d,
            $os_version: f,
            $browser: qPt(hk, navigator.vendor, p),
            $device: ZPt(hk),
            $device_type: (s = hk, c = {
              userAgentDataPlatform: (n = navigator) == null || (n = n.userAgentData) == null ? void 0 : n.platform,
              maxTouchPoints: navigator?.maxTouchPoints,
              screenWidth: uk == null || (r = uk.screen) == null ? void 0 : r.width,
              screenHeight: uk == null || (i = uk.screen) == null ? void 0 : i.height,
              devicePixelRatio: uk?.devicePixelRatio
            }, l = ZPt(s), l === pPt || l === fPt || l === `Kobo` || l === `Kindle Fire` || l === FPt ? Vk : l === Kk || l === Jk || l === qk || l === MPt ? `Console` : l === hPt ? `Wearable` : l ? Rk : c?.userAgentDataPlatform === `Android` && (c?.maxTouchPoints ?? 0) > 0 ? 600 > Math.min(c?.screenWidth ?? 0, c?.screenHeight ?? 0) / (c?.devicePixelRatio ?? 1) ? Rk : Vk : `Desktop`),
            $timezone: ALt(),
            $timezone_offset: jLt()
          }), {
            $current_url: tj(mk?.href, u, aj),
            $host: mk?.host,
            $pathname: mk?.pathname,
            $raw_user_agent: hk.length > 1e3 ? hk.substring(0, 997) + `...` : hk,
            $browser_version: YPt(hk, navigator.vendor, p),
            $browser_language: ELt(),
            $browser_language_prefix: (o = ELt(), typeof o == `string` ? o.split(`-`)[0] : void 0),
            $screen_height: uk?.screen.height,
            $screen_width: uk?.screen.width,
            $viewport_height: uk?.innerHeight,
            $viewport_width: uk?.innerWidth,
            $lib: _k.LIB_NAME,
            $lib_version: _k.LIB_VERSION,
            $insert_id: Math.random().toString(36).substring(2, 10) + Math.random().toString(36).substring(2, 10),
            $time: Date.now() / 1e3
          });
        return _k.SDK_DIST_CHANNEL && (m.$sdk_dist_channel = _k.SDK_DIST_CHANNEL), m;
      }(this.config.mask_personal_data_properties, this.config.custom_personal_data_properties);
    if (this.sessionManager) {
      var {
        sessionId: u,
        windowId: d
      } = this.sessionManager.checkAndGetSessionAndWindowId(i, n.getTime());
      o.$session_id = u, o.$window_id = d;
    }
    this.sessionPropsManager && FA(o, this.sessionPropsManager.getSessionProps());
    try {
      this.sessionRecording && FA(o, this.sessionRecording.sdkDebugProperties), o.$sdk_debug_retry_queue_size = this.gn?.length;
    } catch (e) {
      o.$sdk_debug_error_capturing_properties = String(e);
    }
    if (this.requestRouter.region === jRt && (o.$lib_custom_api_host = this.config.api_host), c = e !== MA || i ? e !== fIt || i ? this.pageViewManager.doEvent() : this.pageViewManager.doPageLeave(n) : this.pageViewManager.doPageView(n, r), o = FA(o, c), e === MA && pk && (o.title = pk.title), !kk(a)) {
      var f = n.getTime() - a;
      o.$duration = parseFloat((f / 1e3).toFixed(3));
    }
    hk && this.config.opt_out_useragent_filter && (o.$browser_type = this._is_bot() ? `bot` : `browser`), (o = FA({}, l, this.persistence.properties(), this.sessionPersistence.properties(), o)).$is_identified = this._isIdentified(), Tk(this.config.property_denylist) ? PA(this.config.property_denylist, function (e) {
      delete o[e];
    }) : aA.error(GRt + this.config.property_denylist + ` or property_blacklist config: ` + this.config.property_blacklist);
    var p = this.config.sanitize_properties;
    p && (aA.error(WRt), o = p(o, e));
    var m = this.Mn();
    return o.$process_person_profile = m, m && !i && this.Rn(`_calculate_event_properties`), o;
  }
  Tn(e, t, n) {
    if (t === void 0 && (t = true), n === void 0 && (n = false), !this.persistence || !this.Mn() || this.rn && !n) return e;
    var r = FA({}, this.persistence.get_initial_props(), this.sessionPropsManager?.getSetOnceProps() || {}, e || {}),
      i = this.config.sanitize_properties;
    return i && (aA.error(WRt), r = i(r, `$set_once`)), t && (this.rn = true), Ok(r) ? void 0 : r;
  }
  register(e, t) {
    var n;
    (n = this.persistence) == null || n.register(e, t);
  }
  register_once(e, t, n) {
    var r;
    (r = this.persistence) == null || r.register_once(e, t, n);
  }
  register_for_session(e) {
    var t;
    (t = this.sessionPersistence) == null || t.register(e);
  }
  unregister(e) {
    var t;
    (t = this.persistence) == null || t.unregister(e);
  }
  unregister_for_session(e) {
    var t;
    (t = this.sessionPersistence) == null || t.unregister(e);
  }
  Pn(e, t) {
    this.register({
      [e]: t
    });
  }
  getFeatureFlag(e, t) {
    return this.featureFlags?.getFeatureFlag(e, t);
  }
  getFeatureFlagPayload(e) {
    return this.featureFlags?.getFeatureFlagPayload(e);
  }
  getFeatureFlagResult(e, t) {
    return this.featureFlags?.getFeatureFlagResult(e, t);
  }
  isFeatureEnabled(e, t) {
    return this.featureFlags?.isFeatureEnabled(e, t);
  }
  reloadFeatureFlags() {
    var e;
    (e = this.featureFlags) == null || e.reloadFeatureFlags();
  }
  updateFlags(e, t, n) {
    var r;
    (r = this.featureFlags) == null || r.updateFlags(e, t, n);
  }
  updateEarlyAccessFeatureEnrollment(e, t, n) {
    var r;
    (r = this.featureFlags) == null || r.updateEarlyAccessFeatureEnrollment(e, t, n);
  }
  getEarlyAccessFeatures(e, t, n) {
    return t === void 0 && (t = false), this.featureFlags?.getEarlyAccessFeatures(e, t, n);
  }
  on(e, t) {
    return this.nn.on(e, t);
  }
  onFeatureFlags(e) {
    return this.featureFlags ? this.featureFlags.onFeatureFlags(e) : (e([], {}, {
      errorsLoading: true
    }), () => {});
  }
  onSurveysLoaded(e) {
    return this.surveys ? this.surveys.onSurveysLoaded(e) : (e([], {
      isLoaded: false,
      error: Mj
    }), () => {});
  }
  onSessionId(e) {
    return this.sessionManager?.onSessionId(e) ?? (() => {});
  }
  getSurveys(e, t) {
    t === void 0 && (t = false), this.surveys ? this.surveys.getSurveys(e, t) : e([], {
      isLoaded: false,
      error: Mj
    });
  }
  getActiveMatchingSurveys(e, t) {
    t === void 0 && (t = false), this.surveys ? this.surveys.getActiveMatchingSurveys(e, t) : e([], {
      isLoaded: false,
      error: Mj
    });
  }
  renderSurvey(e, t) {
    var n;
    (n = this.surveys) == null || n.renderSurvey(e, t);
  }
  displaySurvey(e, t) {
    var n;
    t === void 0 && (t = LRt), (n = this.surveys) == null || n.displaySurvey(e, t);
  }
  cancelPendingSurvey(e) {
    var t;
    (t = this.surveys) == null || t.cancelPendingSurvey(e);
  }
  canRenderSurvey(e) {
    return this.surveys?.canRenderSurvey(e) ?? {
      visible: false,
      disabledReason: Mj
    };
  }
  canRenderSurveyAsync(e, t) {
    return t === void 0 && (t = false), this.surveys?.canRenderSurveyAsync(e, t) ?? Promise.resolve({
      visible: false,
      disabledReason: Mj
    });
  }
  On(e) {
    return !e || ePt(e) ? (aA.critical(`Unique user id has not been set in posthog.identify`), false) : e === TA ? (aA.critical(`The string "` + e + `" was set in posthog.identify which indicates an error. This ID is only used as a sentinel value.`), false) : ![`distinct_id`, `distinctid`].includes(e.toLowerCase()) && ![`undefined`, `null`].includes(e.toLowerCase()) || (aA.critical(`The string "` + e + `" was set in posthog.identify which indicates an error. This ID should be unique to the user and not a hardcoded string.`), false);
  }
  identify(e, t, n) {
    if (!this.__loaded || !this.persistence) return aA.uninitializedWarning(`posthog.identify`);
    if (Nk(e) && (e = e.toString(), aA.warn(`The first argument to posthog.identify was a number, but it should be a string. It has been converted to a string.`)), this.On(e) && this.Rn(`posthog.identify`)) {
      var r = this.get_distinct_id();
      this.register({
        $user_id: e
      }), this.get_property(sA) || this.register_once({
        $had_persisted_distinct_id: true,
        $device_id: r
      }, ``), e !== r && e !== this.get_property(cA) && (this.unregister(cA), this.register({
        distinct_id: e
      }));
      var i,
        a = (this.persistence.get_property(SA) || OA) === OA;
      e !== r && a ? (this.persistence.set_property(SA, kA), this.setPersonPropertiesForFlags({
        $set: t || {},
        $set_once: n || {}
      }, false), this.capture(pIt, {
        distinct_id: e,
        $anon_distinct_id: r
      }, {
        $set: t || {},
        $set_once: n || {}
      }), this.ln = ORt(e, t, n), (i = this.featureFlags) == null || i.setAnonymousDistinctId(r)) : (t || n) && this.setPersonProperties(t, n), e !== r && (this.reloadFeatureFlags(), this.unregister(bA));
    }
  }
  setPersonProperties(e, t) {
    if ((e || t) && this.Rn(`posthog.setPersonProperties`)) {
      var n = ORt(this.get_distinct_id(), e, t);
      this.ln === n ? aA.info(`A duplicate setPersonProperties call was made with the same properties. It has been ignored.`) : (this.setPersonPropertiesForFlags({
        $set: e || {},
        $set_once: t || {}
      }, true), this.capture(`$set`, {
        $set: e || {},
        $set_once: t || {}
      }), this.ln = n);
    }
  }
  group(e, t, n) {
    if (e && t) {
      var r = this.getGroups(),
        i = r[e] !== t;
      if (i && this.resetGroupPropertiesForFlags(e), this.register({
        $groups: yk({}, r, {
          [e]: t
        })
      }), i || n) {
        var a = {
          $group_type: e,
          $group_key: t
        };
        n && (a.$group_set = n), this.capture(mIt, a);
      }
      n && this.setGroupPropertiesForFlags({
        [e]: n
      }), i && !n && this.reloadFeatureFlags();
    } else aA.error(`posthog.group requires a group type and group key`);
  }
  resetGroups() {
    this.register({
      $groups: {}
    }), this.resetGroupPropertiesForFlags(), this.reloadFeatureFlags();
  }
  setPersonPropertiesForFlags(e, t) {
    var n;
    t === void 0 && (t = true), (n = this.featureFlags) == null || n.setPersonPropertiesForFlags(e, t);
  }
  resetPersonPropertiesForFlags() {
    var e;
    (e = this.featureFlags) == null || e.resetPersonPropertiesForFlags();
  }
  setGroupPropertiesForFlags(e, t) {
    var n;
    t === void 0 && (t = true), this.Rn(`posthog.setGroupPropertiesForFlags`) && ((n = this.featureFlags) == null || n.setGroupPropertiesForFlags(e, t));
  }
  resetGroupPropertiesForFlags(e) {
    var t;
    (t = this.featureFlags) == null || t.resetGroupPropertiesForFlags(e);
  }
  reset(e) {
    var t, n, r, i, a, o, s, c;
    if (aA.info(`reset`), !this.__loaded) return aA.uninitializedWarning(`posthog.reset`);
    var l,
      u = this.get_property(sA),
      d = this.get_property(uA);
    if (this.consent.reset(), (t = this.persistence) == null || t.clear(), (n = this.sessionPersistence) == null || n.clear(), kk(d) || (l = this.persistence) == null || l.register({
      [uA]: d
    }), (r = this.surveys) == null || r.reset(), (i = this.kn) == null || i.stop(), (a = this.featureFlags) == null || a.reset(), (o = this.conversations) == null || o.reset(), (s = this.persistence) == null || s.set_property(SA, OA), (c = this.sessionManager) == null || c.resetSessionId(), this.ln = null, this.config.cookieless_mode === DA) this.register_once({
      distinct_id: TA,
      $device_id: null
    }, ``);else {
      var f = this.config.get_device_id(RA());
      this.register_once({
        distinct_id: f,
        $device_id: e ? f : u
      }, ``);
    }
    this.register({
      $last_posthog_reset: new Date().toISOString()
    }, 1), delete this.config.identity_distinct_id, delete this.config.identity_hash, this.reloadFeatureFlags();
  }
  setIdentity(e, t) {
    var n;
    this.config.identity_distinct_id = e, this.config.identity_hash = t, this.alias(e), (n = this.conversations) == null || n.Ln();
  }
  clearIdentity() {
    var e;
    delete this.config.identity_distinct_id, delete this.config.identity_hash, (e = this.conversations) == null || e.Fn();
  }
  get_distinct_id() {
    return this.get_property(`distinct_id`);
  }
  getGroups() {
    return this.get_property(`$groups`) || {};
  }
  get_session_id() {
    return this.sessionManager?.checkAndGetSessionAndWindowId(true).sessionId ?? ``;
  }
  get_session_replay_url(e) {
    if (!this.sessionManager) return ``;
    var {
        sessionId: t,
        sessionStartTimestamp: n
      } = this.sessionManager.checkAndGetSessionAndWindowId(true),
      r = this.requestRouter.endpointFor(`ui`, `/project/` + this.config.token + `/replay/` + t);
    if (e != null && e.withTimestamp && n) {
      var i = e.timestampLookBack ?? 10;
      if (!n) return r;
      r += `?t=` + Math.max(Math.floor((new Date().getTime() - n) / 1e3) - i, 0);
    }
    return r;
  }
  alias(e, t) {
    return e === this.get_property(NFt) ? (aA.critical(`Attempting to create alias for existing People user - aborting.`), -2) : this.Rn(`posthog.alias`) ? (kk(t) && (t = this.get_distinct_id()), e === t ? (aA.warn(`alias matches current distinct_id - skipping api call.`), this.identify(e), -1) : (this.Pn(cA, e), this.capture(`$create_alias`, {
      alias: e,
      distinct_id: t
    }))) : void 0;
  }
  set_config(e) {
    var t = yk({}, this.config);
    if (Dk(e)) {
      var n, r, i, a, o, s, c, l, u, d, f;
      FA(this.config, YRt(e));
      var p = this.vn();
      (n = this.persistence) == null || n.update_config(this.config, t, p), this.sessionPersistence = this.config.persistence === `sessionStorage` || this.config.persistence === `memory` ? this.persistence : new PLt(yk({}, this.config, {
        persistence: `sessionStorage`
      }), p, false);
      var m = this.hn(this.config.debug);
      Fk(m) && (this.config.debug = m), Fk(this.config.debug) && (this.config.debug ? (_k.DEBUG = true, VA.O() && VA.N(`ph_debug`, true), aA.info(`set_config`, {
        config: e,
        oldConfig: t,
        newConfig: yk({}, this.config)
      })) : (_k.DEBUG = false, VA.O() && VA.q(`ph_debug`))), (r = this.exceptionObserver) == null || r.onConfigChange(), (i = this.exceptions) == null || i.onConfigChange(), (a = this.sessionRecording) == null || a.startIfEnabledOrStop(), (o = this.tracingHeaders) == null || o.startIfEnabledOrStop(), (s = this.autocapture) == null || s.startIfEnabled(), (c = this.heatmaps) == null || c.startIfEnabled(), (l = this.exceptionObserver) == null || l.startIfEnabledOrStop(), (u = this.deadClicksAutocapture) == null || u.startIfEnabledOrStop(), (d = this.surveys) == null || d.loadIfEnabled(), this.An(), (f = this.externalIntegrations) == null || f.startIfEnabledOrStop();
    }
  }
  _overrideSDKInfo(e, t) {
    _k.LIB_NAME = e, _k.LIB_VERSION = t;
  }
  startSessionRecording(e) {
    var t,
      n,
      r,
      i,
      a,
      o = true === e,
      s = {
        sampling: o || !(e == null || !e.sampling),
        linked_flag: o || !(e == null || !e.linked_flag),
        url_trigger: o || !(e == null || !e.url_trigger),
        event_trigger: o || !(e == null || !e.event_trigger)
      };
    Object.values(s).some(Boolean) && ((t = this.sessionManager) == null || t.checkAndGetSessionAndWindowId(), s.sampling && ((n = this.sessionRecording) == null || n.overrideSampling()), s.linked_flag && ((r = this.sessionRecording) == null || r.overrideLinkedFlag()), s.url_trigger && ((i = this.sessionRecording) == null || i.overrideTrigger(`url`)), s.event_trigger && ((a = this.sessionRecording) == null || a.overrideTrigger(`event`))), this.set_config({
      disable_session_recording: false
    });
  }
  stopSessionRecording() {
    this.set_config({
      disable_session_recording: true
    });
  }
  sessionRecordingStarted() {
    var e;
    return !((e = this.sessionRecording) == null || !e.started);
  }
  captureException(e, t) {
    if (this.exceptions) {
      var n = Error(`PostHog syntheticException`),
        r = this.exceptions.buildProperties(e, {
          handled: true,
          syntheticException: n
        });
      return this.exceptions.sendExceptionEvent(yk({}, r, t));
    }
  }
  addExceptionStep(e, t) {
    var n;
    (n = this.exceptions) == null || n.addExceptionStep(e, t);
  }
  captureLog(e) {
    var t;
    (t = this.logs) == null || t.captureLog(e);
  }
  get logger() {
    return this.logs?.logger ?? e.Nn;
  }
  startExceptionAutocapture(e) {
    this.set_config({
      capture_exceptions: e == null || e
    });
  }
  stopExceptionAutocapture() {
    this.set_config({
      capture_exceptions: false
    });
  }
  loadToolbar(e) {
    var t;
    return (t = this.toolbar?.loadToolbar(e)) != null && t;
  }
  get_property(e) {
    return this.persistence?.props[e];
  }
  getSessionProperty(e) {
    return this.sessionPersistence?.props[e];
  }
  toString() {
    var e = this.config.name ?? Nj;
    return e !== Nj && (e = Nj + `.` + e), e;
  }
  _isIdentified() {
    return this.persistence?.get_property(SA) === kA || this.sessionPersistence?.get_property(SA) === kA;
  }
  Mn() {
    var e, t;
    return !(this.config.person_profiles === `never` || this.config.person_profiles === dIt && !this._isIdentified() && Ok(this.getGroups()) && ((e = this.persistence) == null || (e = e.props) == null || !e[cA]) && ((t = this.persistence) == null || (t = t.props) == null || !t[wA]));
  }
  Cn() {
    return true === this.config.capture_pageleave || this.config.capture_pageleave === `if_capture_pageview` && (true === this.config.capture_pageview || this.config.capture_pageview === `history_change`);
  }
  createPersonProfile() {
    this.Mn() || this.Rn(`posthog.createPersonProfile`) && this.setPersonProperties({}, {});
  }
  setInternalOrTestUser() {
    this.Rn(`posthog.setInternalOrTestUser`) && this.setPersonProperties({
      $internal_or_test_user: true
    });
  }
  Rn(e) {
    return this.config.person_profiles === `never` ? (aA.error(e + ` was called, but process_person is set to "never". This call will be ignored.`), false) : (this.Pn(wA, true), true);
  }
  vn() {
    if (this.config.cookieless_mode === `always`) return true;
    var e = this.consent.isOptedOut();
    return this.config.disable_persistence || e && !(!this.config.opt_out_persistence_by_default && this.config.cookieless_mode !== EA);
  }
  An() {
    var e,
      t,
      n = this.vn();
    return this.persistence?.Tr !== n && ((e = this.persistence) == null || e.set_disabled(n)), this.sessionPersistence?.Tr !== n && ((t = this.sessionPersistence) == null || t.set_disabled(n)), n;
  }
  opt_in_capturing(t) {
    var n;
    if (this.config.cookieless_mode !== DA) {
      if (this.tn()) {
        var r, i;
        this.reset(true), (r = this.sessionManager) == null || r.destroy(), (i = this.pageViewManager) == null || i.destroy(), this.sessionManager = new ERt(this), this.pageViewManager = new vLt(this), this.persistence && (this.sessionPropsManager = new CRt(this, this.sessionManager, this.persistence));
        var a,
          o = this.config.__extensionClasses?.sessionRecording ?? e.__defaultExtensionClasses?.sessionRecording;
        o && (this.sessionRecording = this.Xi(this.sessionRecording, new o(this)), this.wn && ((a = this.sessionRecording) == null || a.onRemoteConfig == null || a.onRemoteConfig(this.wn)));
      }
      var s;
      this.consent.optInOut(true), this.An(), this.xn(), (n = this.sessionRecording) == null || n.startIfEnabledOrStop(), this.config.cookieless_mode == EA && ((s = this.surveys) == null || s.loadIfEnabled()), (kk(t?.captureEventName) || t != null && t.captureEventName) && this.capture(t?.captureEventName ?? `$opt_in`, t?.captureProperties, {
        send_instantly: true
      }), this.config.capture_pageview && this.Sn();
    } else aA.warn(URt);
  }
  opt_out_capturing() {
    var e, t, n;
    this.config.cookieless_mode === DA ? aA.warn(URt) : (this.config.cookieless_mode === EA && this.consent.isOptedIn() && this.reset(true), this.consent.optInOut(false), this.An(), this.config.cookieless_mode === EA && (this.register({
      distinct_id: TA,
      $device_id: null
    }), (e = this.sessionRecording) == null || e.stopRecording(), this.sessionRecording = void 0, (t = this.sessionManager) == null || t.destroy(), (n = this.pageViewManager) == null || n.destroy(), this.sessionManager = void 0, this.sessionPropsManager = void 0, this.config.capture_pageview && this.Sn(), this.xn()));
  }
  has_opted_in_capturing() {
    return this.consent.isOptedIn();
  }
  has_opted_out_capturing() {
    return this.consent.isOptedOut();
  }
  get_explicit_consent_status() {
    var e = this.consent.consent;
    return e === 1 ? `granted` : e === 0 ? `denied` : `pending`;
  }
  is_capturing() {
    return this.config.cookieless_mode === DA || (this.config.cookieless_mode === EA ? this.consent.isRejected() || this.consent.isOptedIn() : !this.has_opted_out_capturing());
  }
  clear_opt_in_out_capturing() {
    this.consent.reset(), this.An();
  }
  _is_bot() {
    return fk ? DRt(fk, this.config.custom_blocked_useragents) : void 0;
  }
  Sn() {
    pk && (pk.visibilityState === `visible` ? this.sn || (this.sn = true, this.capture(MA, {
      title: pk.title
    }, {
      send_instantly: true
    }), this.an &&= (pk.removeEventListener(AA, this.an), null)) : this.an || (this.an = this.Sn.bind(this), LA(pk, AA, this.an)));
  }
  debug(e) {
    false === e ? (uk?.console.log(`You've disabled debug mode.`), this.set_config({
      debug: false
    })) : (uk?.console.log("You're now in debug mode. All calls to PostHog will be logged in your console.\nYou can disable this with `posthog.debug(false)`."), this.set_config({
      debug: true
    }));
  }
  Kr() {
    var e,
      t,
      n,
      r,
      i,
      a,
      o = this.cn || {};
    return `advanced_disable_flags` in o ? !!o.advanced_disable_flags : false === this.config.advanced_disable_flags ? true === this.config.advanced_disable_decide ? (aA.warn(`Config field 'advanced_disable_decide' is deprecated. Please use 'advanced_disable_flags' instead. The old field will be removed in a future major version.`), true) : (n = `advanced_disable_decide`, r = aA, i = (t = `advanced_disable_flags`) in (e = o) && !Mk(e[t]), a = n in e && !Mk(e[n]), i ? e[t] : !!a && (r && r.warn(`Config field '` + n + `' is deprecated. Please use '` + t + `' instead. The old field will be removed in a future major version.`), e[n])) : !!this.config.advanced_disable_flags;
  }
  En(e) {
    if (Mk(this.config.before_send)) return e;
    var t = Tk(this.config.before_send) ? this.config.before_send : [this.config.before_send],
      n = e;
    for (var r of t) {
      if (n = r(n), Mk(n)) {
        var i = `Event '` + e.event + `' was rejected in beforeSend function`;
        return nPt(e.event) ? aA.warn(i + `. This can cause unexpected behavior.`) : aA.info(i), null;
      }
      n.properties && !Ok(n.properties) || aA.warn(`Event '` + e.event + `' has no properties after beforeSend function, this is likely an error.`);
    }
    return n;
  }
  getPageViewId() {
    return this.pageViewManager.dr?.pageViewId;
  }
  captureTraceFeedback(e, t) {
    this.capture(`$ai_feedback`, {
      $ai_trace_id: String(e),
      $ai_feedback_text: t
    });
  }
  captureTraceMetric(e, t, n) {
    this.capture(`$ai_metric`, {
      $ai_trace_id: String(e),
      $ai_metric_name: t,
      $ai_metric_value: String(n)
    });
  }
  hn(e) {
    var t = Fk(e) && !e,
      n = VA.O() && VA.A(`ph_debug`) === `true`;
    return !t && (!!n || e);
  }
};
Pj.__defaultExtensionClasses = {}, Pj.Nn = {
  trace: Aj = () => {},
  debug: Aj,
  info: Aj,
  warn: Aj,
  error: Aj,
  fatal: Aj
}, function (e, t) {
  for (var n = 0; t.length > n; n++) e.prototype[t[n]] = gIt(e.prototype[t[n]]);
}(Pj, [`identify`]);
var ZRt = class {
  constructor(e) {
    this.disabled = false === e;
    var t = Dk(e) ? e : {};
    this.thresholdPx = t.threshold_px || 30, this.timeoutMs = t.timeout_ms || 1e3, this.clickCount = t.click_count || 3, this.clicks = [];
  }
  isRageClick(e, t, n) {
    if (this.disabled) return false;
    var r = this.clicks[this.clicks.length - 1];
    if (r && Math.abs(e - r.x) + Math.abs(t - r.y) < this.thresholdPx && this.timeoutMs > n - r.timestamp) {
      if (this.clicks.push({
        x: e,
        y: t,
        timestamp: n
      }), this.clicks.length === this.clickCount) return true;
    } else this.clicks = [{
      x: e,
      y: t,
      timestamp: n
    }];
    return false;
  }
};
var QRt = `$copy_autocapture`;
var $Rt = oA(`[AutoCapture]`);
function ezt(e, t) {
  return t.length > e ? t.slice(0, e) + `...` : t;
}

function tzt(e) {
  if (e.previousElementSibling) return e.previousElementSibling;
  var t = e;
  do t = t.previousSibling; while (t && !GA(t));
  return t;
}

function nzt(e, t) {
  var n,
    {
      e: r,
      maskAllElementAttributes: i,
      maskAllText: a,
      elementAttributeIgnoreList: o,
      elementsChainAsString: s
    } = t;
  if (!GA(e)) return {
    props: {}
  };
  for (var c = [e], l = e; l.parentNode && !KA(l, `body`);) if (LIt(l.parentNode)) c.push(l.parentNode.host), l = l.parentNode.host;else {
    if (!GA(l.parentNode)) break;
    c.push(l.parentNode), l = l.parentNode;
  }
  var u,
    d,
    f = [],
    p = {},
    m = false,
    h = false;
  if (PA(c, e => {
    var t = $It(e);
    if (KA(e, `a`)) {
      var n = e.getAttribute(`href`);
      m = t && !!n && YA(n) && n;
    }
    Sk(qA(e), `ph-no-capture`) && (h = true), f.push(function (e, t, n, r) {
      var i = e.tagName.toLowerCase(),
        a = {
          tag_name: i
        };
      HIt.indexOf(i) > -1 && !n && (a.$el_text = i.toLowerCase() === `a` || i.toLowerCase() === `button` ? ezt(1024, sLt(e)) : ezt(1024, JA(e)));
      var o = qA(e);
      o.length > 0 && (a.classes = o.filter(function (e) {
        return e !== ``;
      })), PA(e.attributes, function (n) {
        var i;
        if ((!eLt(e) || [`name`, `id`, `class`, `aria-label`].indexOf(n.name) !== -1) && (r == null || !r.includes(n.name)) && !t && YA(n.value) && (!Ak(i = n.name) || i.substring(0, 10) !== `_ngcontent` && i.substring(0, 7) !== `_nghost`)) {
          var o = n.value;
          n.name === `class` && (o = RIt(o).join(` `)), a[`attr__` + n.name] = ezt(1024, o);
        }
      });
      for (var s = 1, c = 1, l = e; l = tzt(l);) s++, l.tagName === e.tagName && c++;
      return a.nth_child = s, a.nth_of_type = c, a;
    }(e, i, a, o)), FA(p, function (e) {
      if (!$It(e)) return {};
      var t = {};
      return PA(e.attributes, function (e) {
        if (e.name && e.name.indexOf(`data-ph-capture-attribute`) === 0) {
          var n = e.name.replace(`data-ph-capture-attribute-`, ``),
            r = e.value;
          n && r && YA(r) && (t[n] = r);
        }
      }), t;
    }(e));
  }), h) return {
    props: {},
    explicitNoCapture: h
  };
  if (a || (f[0].$el_text = KA(e, `a`) || KA(e, `button`) ? sLt(e) : JA(e)), m) {
    var g;
    f[0].attr__href = m;
    var _ = $A(m)?.host,
      v = uk == null || (g = uk.location) == null ? void 0 : g.host;
    _ && v && _ !== v && (u = m);
  }
  return {
    props: FA({
      $event_type: r.type,
      $ce_version: 1
    }, s ? {} : {
      $elements: f
    }, {
      $elements_chain: (d = f, function (e) {
        return e.map(e => {
          var t = ``;
          if (e.tag_name && (t += e.tag_name), e.attr_class) for (var n of (e.attr_class.sort(), e.attr_class)) t += `.` + n.replace(/"/g, ``);
          var r = yk({}, e.text ? {
              text: e.text
            } : {}, {
              "nth-child": e.nth_child ?? 0,
              "nth-of-type": e.nth_of_type ?? 0
            }, e.href ? {
              href: e.href
            } : {}, e.attr_id ? {
              attr_id: e.attr_id
            } : {}, e.attributes),
            i = {};
          return IA(r).sort((e, t) => {
            var [n] = e,
              [r] = t;
            return n.localeCompare(r);
          }).forEach(e => {
            var [t, n] = e;
            return i[lLt(t.toString())] = lLt(n.toString());
          }), (t += `:`) + IA(i).map(e => {
            var [t, n] = e;
            return t + `="` + n + `"`;
          }).join(``);
        }).join(`;`);
      }(function (e) {
        return e.map(e => {
          var t = {
            text: e.$el_text?.slice(0, 400),
            tag_name: e.tag_name,
            href: e.attr__href?.slice(0, 2048),
            attr_class: uLt(e),
            attr_id: e.attr__id,
            nth_child: e.nth_child,
            nth_of_type: e.nth_of_type,
            attributes: {}
          };
          return IA(e).filter(e => {
            var [t] = e;
            return t.indexOf(`attr__`) === 0;
          }).forEach(e => {
            var [n, r] = e;
            return t.attributes[n] = r;
          }), t;
        });
      }(d)))
    }, (n = f[0]) != null && n.$el_text ? {
      $el_text: f[0]?.$el_text
    } : {}, u && r.type === `click` ? {
      $external_click_url: u
    } : {}, p)
  };
}

var Fj = oA(`[ExceptionAutocapture]`);
var rzt = oA(`[TracingHeaders]`);
var Ij = oA(`[Web Vitals]`);
var izt = 9e5;
var azt = `disabled`;
var ozt = `lazy_loading`;
var Lj = `awaiting_config`;
var Rj = `missing_config`;
oA(`[SessionRecording]`), oA(`[SessionRecording]`);
var szt = `[SessionRecording]`;
var zj = oA(szt);
var czt = oA(`[Heatmaps]`);
function lzt(e) {
  return Dk(e) && `clientX` in e && `clientY` in e && Nk(e.clientX) && Nk(e.clientY);
}

var uzt = oA(`[Product Tours]`);
var dzt = [`$set_once`, `$set`];
var Bj = oA(`[SiteApps]`);
var fzt = `Error while initializing PostHog app with config id `;
function Vj(e, t, n) {
  if (Mk(e)) return false;
  switch (n) {
    case `exact`:
      return e === t;
    case `contains`:
      var r = t.replace(/[.*+?^${}()|[\]\\]/g, `\\$&`).replace(/_/g, `.`).replace(/%/g, `.*`);
      return new RegExp(r, `i`).test(e);
    case `regex`:
      try {
        return new RegExp(t).test(e);
      } catch {
        return false;
      }
    default:
      return false;
  }
}

var pzt = class {
  constructor(e) {
    this.Dn = new wRt(), this.$n = (e, t) => this.qn(e, t) && this.jn(e, t) && this.Hn(e, t) && this.Un(e, t), this.qn = (e, t) => t == null || !t.event || e?.event === t?.event, this._instance = e, this.Bn = new Set(), this.zn = new Set();
  }
  init() {
    var e;
    kk(this._instance?._addCaptureHook) || (e = this._instance) == null || e._addCaptureHook((e, t) => {
      this.on(e, t);
    });
  }
  register(e) {
    var t;
    if (!kk(this._instance?._addCaptureHook) && (e.forEach(e => {
      var t, n;
      (t = this.zn) == null || t.add(e), (n = e.steps) == null || n.forEach(e => {
        var t;
        (t = this.Bn) == null || t.add(e?.event || ``);
      });
    }), (t = this._instance) != null && t.autocapture)) {
      var n,
        r = new Set();
      e.forEach(e => {
        var t;
        (t = e.steps) == null || t.forEach(e => {
          e != null && e.selector && r.add(e?.selector);
        });
      }), (n = this._instance) == null || n.autocapture.setElementSelectors(r);
    }
  }
  on(e, t) {
    t != null && e.length != 0 && (this.Bn.has(e) || this.Bn.has(t?.event)) && this.zn && this.zn?.size > 0 && this.zn.forEach(e => {
      this.Vn(t, e) && this.Dn.emit(`actionCaptured`, e.name);
    });
  }
  Wn(e) {
    this.onAction(`actionCaptured`, t => e(t));
  }
  Vn(e, t) {
    if (t?.steps == null) return false;
    for (var n of t.steps) if (this.$n(e, n)) return true;
    return false;
  }
  onAction(e, t) {
    return this.Dn.on(e, t);
  }
  jn(e, t) {
    if (t != null && t.url) {
      var n,
        r = e == null || (n = e.properties) == null ? void 0 : n.$current_url;
      if (!r || typeof r != `string` || !Vj(r, t.url, t.url_matching || `contains`)) return false;
    }
    return true;
  }
  Hn(e, t) {
    return !!this.Zn(e, t) && !!this.Gn(e, t) && !!this.Qn(e, t);
  }
  Zn(e, t) {
    var n;
    if (t == null || !t.href) return true;
    var r = this.Jn(e);
    if (r.length > 0) return r.some(e => Vj(e.href, t.href, t.href_matching || `exact`));
    var i,
      a = (e == null || (n = e.properties) == null ? void 0 : n.$elements_chain) || ``;
    return !!a && Vj((i = a.match(/(?::|")href="(.*?)"/)) ? i[1] : ``, t.href, t.href_matching || `exact`);
  }
  Gn(e, t) {
    var n;
    if (t == null || !t.text) return true;
    var r = this.Jn(e);
    if (r.length > 0) return r.some(e => Vj(e.text, t.text, t.text_matching || `exact`) || Vj(e.$el_text, t.text, t.text_matching || `exact`));
    var i,
      a,
      o,
      s = (e == null || (n = e.properties) == null ? void 0 : n.$elements_chain) || ``;
    return !!s && (i = function (e) {
      for (var t, n = [], r = /(?::|")text="(.*?)"/g; !Mk(t = r.exec(e));) n.includes(t[1]) || n.push(t[1]);
      return n;
    }(s), a = t.text, o = t.text_matching || `exact`, i.some(e => Vj(e, a, o)));
  }
  Qn(e, t) {
    var n, r;
    if (t == null || !t.selector) return true;
    var i = e == null || (n = e.properties) == null ? void 0 : n.$element_selectors;
    if (i != null && i.includes(t.selector)) return true;
    var a = (e == null || (r = e.properties) == null ? void 0 : r.$elements_chain) || ``;
    if (t.selector_regex && a) try {
      return new RegExp(t.selector_regex).test(a);
    } catch {
      return false;
    }
    return false;
  }
  Jn(e) {
    var t;
    return (e == null || (t = e.properties) == null ? void 0 : t.$elements) == null ? [] : e?.properties.$elements;
  }
  Un(e, t) {
    return t == null || !t.properties || t.properties.length === 0 || ARt(t.properties.reduce((e, t) => {
      var n = Tk(t.value) ? t.value.map(String) : t.value == null ? [] : [String(t.value)];
      return e[t.key] = {
        values: n,
        operator: t.operator || `exact`
      }, e;
    }, {}), e?.properties);
  }
};
var mzt = class {
  constructor(e) {
    this._instance = e, this.Kn = new Map(), this.Yn = new Map(), this.Xn = new Map();
  }
  es(e, t) {
    return !!e && ARt(e.propertyFilters, t?.properties);
  }
  ts(e, t) {
    var n = new Map();
    return e.forEach(e => {
      var r;
      (r = e.conditions) == null || (r = r[t]) == null || (r = r.values) == null || r.forEach(t => {
        if (t != null && t.name) {
          var r = n.get(t.name) || [];
          r.push(e.id), n.set(t.name, r);
        }
      });
    }), n;
  }
  rs(e, t, n) {
    var r = (n === cj.Activation ? this.Kn : this.Yn).get(e),
      i = [];
    return this.ns(e => {
      i = e.filter(e => r?.includes(e.id));
    }), i.filter(r => {
      var i,
        a = (i = r.conditions) == null || (i = i[n]) == null || (i = i.values) == null ? void 0 : i.find(t => t.name === e);
      return this.es(a, t);
    });
  }
  register(e) {
    kk(this._instance?._addCaptureHook) || (this.ss(e), this.os(e));
  }
  os(e) {
    var t = e.filter(e => {
      var t;
      return e.conditions?.actions && ((t = e.conditions) == null || (t = t.actions) == null || (t = t.values) == null ? void 0 : t.length) > 0;
    });
    t.length !== 0 && (this.us ?? (this.us = new pzt(this._instance), this.us.init(), this.us.Wn(e => {
      this.onAction(e);
    })), t.forEach(e => {
      var t, n, r, i, a;
      e.conditions && (t = e.conditions) != null && t.actions && (n = e.conditions) != null && (n = n.actions) != null && n.values && ((r = e.conditions) == null || (r = r.actions) == null || (r = r.values) == null ? void 0 : r.length) > 0 && ((i = this.us) == null || i.register(e.conditions.actions.values), (a = e.conditions) == null || (a = a.actions) == null || (a = a.values) == null || a.forEach(t => {
        if (t && t.name) {
          var n = this.Xn.get(t.name);
          n && n.push(e.id), this.Xn.set(t.name, n || [e.id]);
        }
      }));
    }));
  }
  ss(e) {
    var t,
      n = e.filter(e => {
        var t;
        return e.conditions?.events && ((t = e.conditions) == null || (t = t.events) == null || (t = t.values) == null ? void 0 : t.length) > 0;
      }),
      r = e.filter(e => {
        var t;
        return e.conditions?.cancelEvents && ((t = e.conditions) == null || (t = t.cancelEvents) == null || (t = t.values) == null ? void 0 : t.length) > 0;
      });
    n.length === 0 && r.length === 0 || ((t = this._instance) == null || t._addCaptureHook((e, t) => {
      this.onEvent(e, t);
    }), this.Kn = this.ts(e, cj.Activation), this.Yn = this.ts(e, cj.Cancellation));
  }
  onEvent(e, t) {
    var n,
      r = this.le(),
      i = this.ls(),
      a = this.hs(),
      o = ((n = this._instance) == null || (n = n.persistence) == null ? void 0 : n.props[i]) || [];
    if (a === e && t && o.length > 0) {
      var s, c;
      r.info(`event matched, removing item from activated items`, {
        event: e,
        eventPayload: t,
        existingActivatedItems: o
      });
      var l = (t == null || (s = t.properties) == null ? void 0 : s.$survey_id) || (t == null || (c = t.properties) == null ? void 0 : c.$product_tour_id);
      if (l) {
        var u = o.indexOf(l);
        0 > u || (o.splice(u, 1), this.cs(o));
      }
    } else {
      if (this.Yn.has(e)) {
        var d = this.rs(e, t, cj.Cancellation);
        d.length > 0 && (r.info(`cancel event matched, cancelling items`, {
          event: e,
          itemsToCancel: d.map(e => e.id)
        }), d.forEach(e => {
          var t = o.indexOf(e.id);
          0 > t || o.splice(t, 1), this.ds(e.id);
        }), this.cs(o));
      }
      if (this.Kn.has(e)) {
        r.info(`event name matched`, {
          event: e,
          eventPayload: t,
          items: this.Kn.get(e)
        });
        var f = this.rs(e, t, cj.Activation);
        this.cs(o.concat(f.map(e => e.id) || []));
      }
    }
  }
  onAction(e) {
    var t,
      n = this.ls(),
      r = ((t = this._instance) == null || (t = t.persistence) == null ? void 0 : t.props[n]) || [];
    this.Xn.has(e) && this.cs(r.concat(this.Xn.get(e) || []));
  }
  cs(e) {
    var t = this.le(),
      n = [...new Set(e)].filter(e => !this.vs(e));
    t.info(`updating activated items`, {
      activatedItems: n
    }), this.fs(n);
  }
  getActivatedIds() {
    var e,
      t = this.ls();
    return ((e = this._instance) == null || (e = e.persistence) == null ? void 0 : e.props[t]) || [];
  }
  getEventToItemsMap() {
    return this.Kn;
  }
  ps() {
    return this.us;
  }
};
var hzt = class extends mzt {
  constructor(e) {
    super(e);
  }
  ls() {
    return $Ft;
  }
  hs() {
    return lj.SHOWN;
  }
  ns(e) {
    var t;
    (t = this._instance) == null || t.getSurveys(e);
  }
  ds(e) {
    var t;
    (t = this._instance) == null || t.cancelPendingSurvey(e);
  }
  le() {
    return kj;
  }
  fs(e) {
    var t;
    (t = this._instance) == null || (t = t.persistence) == null || t.register({
      [$Ft]: e
    });
  }
  vs() {
    return false;
  }
  getSurveys() {
    return this.getActivatedIds();
  }
  getEventToSurveys() {
    return this.getEventToItemsMap();
  }
};
var gzt = `SDK is not enabled or survey functionality is not yet loaded`;
var _zt = `Disabled. Not loading surveys.`;
var vzt = uk != null && uk.location ? nj(uk.location.hash, `__posthog`) || nj(location.hash, `state`) : null;
var yzt = `_postHogToolbarParams`;
var bzt = oA(`[Toolbar]`);
var Hj = oA(`[FeatureFlags]`);
var Uj = oA(`[FeatureFlags]`, {
  debugEnabled: true
});
var xzt = `" failed. Feature flags didn't load in time.`;
var Szt = e => {
  for (var t = {}, n = 0; e.length > n; n++) t[e[n]] = true;
  return t;
};
var Czt = e => {
  var t = {};
  for (var [n, r] of IA(e || {})) r && (t[n] = r);
  return t;
};
var Wj = oA(`[Error tracking]`);
var wzt = `Refusing to render web experiment since the viewer is a likely bot`;
var Tzt = {
  icontains: (e, t) => !!uk && t.href.toLowerCase().indexOf(e.toLowerCase()) > -1,
  not_icontains: (e, t) => !!uk && t.href.toLowerCase().indexOf(e.toLowerCase()) === -1,
  regex: (e, t) => !!uk && Dj(t.href, e),
  not_regex: (e, t) => !!uk && !Dj(t.href, e),
  exact: (e, t) => t.href === e,
  is_not: (e, t) => t.href !== e
};
var Ezt = class e {
  get qt() {
    return this._instance.config;
  }
  constructor(t) {
    var n = this;
    this.getWebExperimentsAndEvaluateDisplayLogic = function (t) {
      t === void 0 && (t = false), n.getWebExperiments(t => {
        e.gs(`retrieved web experiments from the server`), n.ys = new Map(), t.forEach(t => {
          if (t.feature_flag_key) {
            var r;
            n.ys && (e.gs(`setting flag key `, t.feature_flag_key, ` to web experiment `, t), (r = n.ys) == null || r.set(t.feature_flag_key, t));
            var i = n._instance.getFeatureFlag(t.feature_flag_key);
            Ak(i) && t.variants[i] && n.bs(t.name, i, t.variants[i].transforms);
          } else if (t.variants) for (var a in t.variants) {
            var o = t.variants[a];
            e._s(o) && n.bs(t.name, a, o.transforms);
          }
        });
      }, t);
    }, this._instance = t, this._instance.onFeatureFlags(e => {
      this.onFeatureFlags(e);
    });
  }
  initialize() {}
  onFeatureFlags(t) {
    if (this._is_bot()) e.gs(wzt);else if (!this.qt.disable_web_experiments) {
      if (Mk(this.ys)) return this.ys = new Map(), this.loadIfEnabled(), void this.previewWebExperiment();
      e.gs(`applying feature flags`, t), t.forEach(e => {
        var t;
        if (this.ys && (t = this.ys) != null && t.has(e)) {
          var n = this._instance.getFeatureFlag(e),
            r = this.ys?.get(e);
          n && r != null && r.variants[n] && this.bs(r.name, n, r.variants[n].transforms);
        }
      });
    }
  }
  previewWebExperiment() {
    var t = e.getWindowLocation();
    if (t != null && t.search) {
      var n = ej(t?.search, `__experiment_id`),
        r = ej(t?.search, `__experiment_variant`);
      n && r && (e.gs(`previewing web experiments ` + n + ` && ` + r), this.getWebExperiments(e => {
        this.ws(parseInt(n), r, e);
      }, false, true));
    }
  }
  loadIfEnabled() {
    this.qt.disable_web_experiments || this.getWebExperimentsAndEvaluateDisplayLogic();
  }
  getWebExperiments(e, t, n) {
    if (this.qt.disable_web_experiments && !n) return e([]);
    var r = this._instance.get_property(`$web_experiments`);
    if (r && !t) return e(r);
    this._instance._send_request({
      url: this._instance.requestRouter.endpointFor(`api`, `/api/web_experiments/?token=` + this.qt.token),
      method: `GET`,
      callback: t => e(t.statusCode === 200 && t.json && t.json.experiments || [])
    });
  }
  ws(t, n, r) {
    var i = r.filter(e => e.id === t);
    i && i.length > 0 && (e.gs(`Previewing web experiment [` + i[0].name + `] with variant [` + n + `]`), this.bs(i[0].name, n, i[0].variants[n].transforms));
  }
  static _s(t) {
    return !Mk(t.conditions) && e.xs(t) && e.Ss(t);
  }
  static xs(t) {
    if (Mk(t.conditions) || Mk(t.conditions?.url)) return true;
    var n,
      r = e.getWindowLocation();
    return !!r && ((n = t.conditions) == null || !n.url || Tzt[t.conditions?.urlMatchType ?? `icontains`](t.conditions.url, r));
  }
  static getWindowLocation() {
    return uk?.location;
  }
  static Ss(e) {
    if (Mk(e.conditions) || Mk(e.conditions?.utm)) return true;
    var t = CLt();
    if (t.utm_source) {
      var n,
        r,
        i,
        a,
        o,
        s,
        c,
        l,
        u = (n = e.conditions) == null || (n = n.utm) == null || !n.utm_campaign || ((r = e.conditions) == null || (r = r.utm) == null ? void 0 : r.utm_campaign) == t.utm_campaign,
        d = (i = e.conditions) == null || (i = i.utm) == null || !i.utm_source || ((a = e.conditions) == null || (a = a.utm) == null ? void 0 : a.utm_source) == t.utm_source,
        f = (o = e.conditions) == null || (o = o.utm) == null || !o.utm_medium || ((s = e.conditions) == null || (s = s.utm) == null ? void 0 : s.utm_medium) == t.utm_medium,
        p = (c = e.conditions) == null || (c = c.utm) == null || !c.utm_term || ((l = e.conditions) == null || (l = l.utm) == null ? void 0 : l.utm_term) == t.utm_term;
      return u && f && p && d;
    }
    return false;
  }
  static gs(e) {
    for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; t > r; r++) n[r - 1] = arguments[r];
    aA.info(`[WebExperiments] ` + e, n);
  }
  bs(t, n, r) {
    this._is_bot() ? e.gs(wzt) : n === `control` ? e.gs(`Control variants leave the page unmodified.`) : r.forEach(r => {
      r.selector && (e.gs(`applying transform of variant ` + n + ` for experiment ` + t + ` `, r), document?.querySelectorAll(r.selector)?.forEach(e => {
        var t = e;
        r.html && (t.innerHTML = r.html), r.css && t.setAttribute(`style`, r.css);
      }));
    });
  }
  _is_bot() {
    return fk && this._instance ? DRt(fk, this.qt.custom_blocked_useragents) : void 0;
  }
};
var Gj = oA(`[Conversations]`);
var Kj = `Conversations not available yet.`;
var qj = {
  featureFlags: class {
    constructor(e) {
      this.ks = false, this.Cs = false, this.Is = false, this.Ts = false, this.Es = false, this.Ms = false, this.Rs = false, this.Ps = false, this._instance = e, this.featureFlagEventHandlers = [];
    }
    get qt() {
      return this._instance.config;
    }
    get ki() {
      return this._instance.persistence;
    }
    Os(e) {
      return this._instance.get_property(e);
    }
    Ls() {
      var e;
      return (e = this.ki?.Mr(this.qt.feature_flag_cache_ttl_ms)) != null && e;
    }
    Fs() {
      return !!this.Ls() && (this.Ps || this.Is || (this.Ps = true, Hj.warn(`Feature flag cache is stale, triggering refresh...`), this.reloadFeatureFlags()), true);
    }
    As() {
      var e = this.qt.evaluation_contexts ?? this.qt.evaluation_environments;
      return !this.qt.evaluation_environments || this.qt.evaluation_contexts || this.Rs || (Hj.warn(`evaluation_environments is deprecated. Use evaluation_contexts instead. evaluation_environments will be removed in a future version.`), this.Rs = true), e != null && e.length ? e.filter(e => {
        var t = e && typeof e == `string` && e.trim().length > 0;
        return t || Hj.error(`Invalid evaluation context found:`, e, `Expected non-empty string`), t;
      }) : [];
    }
    Ns() {
      return this.As().length > 0;
    }
    Ds() {
      var e = this.qt.flag_keys;
      if (!kk(e)) {
        if (Tk(e)) return e.filter(e => {
          var t = e && typeof e == `string` && e.trim().length > 0;
          return t || Hj.error(`Invalid flag key found:`, e, `Expected non-empty string`), t;
        });
        Hj.error(`Invalid flag_keys found:`, e, `Expected array of non-empty strings`);
      }
    }
    initialize() {
      var {
          config: e
        } = this._instance,
        t = e.bootstrap?.featureFlags ?? {};
      if (Object.keys(t).length) {
        var n = e.bootstrap?.featureFlagPayloads ?? {},
          r = Object.keys(t).filter(e => !!t[e]).reduce((e, n) => (e[n] = t[n] || false, e), {}),
          i = Object.keys(n).filter(e => r[e]).reduce((e, t) => (n[t] && (e[t] = n[t]), e), {});
        this.receivedFeatureFlags({
          featureFlags: r,
          featureFlagPayloads: i
        });
      }
    }
    updateFlags(e, t, n) {
      var r = n != null && n.merge ? this.getFlagVariants() : {},
        i = n != null && n.merge ? this.getFlagPayloads() : {},
        a = yk({}, r, e),
        o = yk({}, i, t),
        s = {};
      for (var [c, l] of Object.entries(a)) {
        var u = typeof l == `string`;
        s[c] = {
          key: c,
          enabled: !!u || !!l,
          variant: u ? l : void 0,
          reason: void 0,
          metadata: kk(o?.[c]) ? void 0 : {
            id: 0,
            version: void 0,
            description: void 0,
            payload: o[c]
          }
        };
      }
      this.receivedFeatureFlags({
        flags: s
      });
    }
    get hasLoadedFlags() {
      return this.Cs;
    }
    getFlags() {
      return Object.keys(this.getFlagVariants());
    }
    getFlagsWithDetails() {
      var e = this.Os(JFt),
        t = this.Os(hA),
        n = this.Os(gA);
      if (!n && !t) return e || {};
      var r = FA({}, e || {});
      for (var i of [...new Set([...Object.keys(n || {}), ...Object.keys(t || {})])]) {
        var a,
          o,
          s = r[i],
          c = t?.[i],
          l = kk(c) ? (a = s?.enabled) != null && a : !!c,
          u = kk(c) ? s.variant : typeof c == `string` ? c : void 0,
          d = n?.[i],
          f = yk({}, s, {
            enabled: l,
            variant: l ? u ?? s?.variant : void 0
          });
        l !== s?.enabled && (f.original_enabled = s?.enabled), u !== s?.variant && (f.original_variant = s?.variant), d && (f.metadata = yk({}, s?.metadata, {
          payload: d,
          original_payload: s == null || (o = s.metadata) == null ? void 0 : o.payload
        })), r[i] = f;
      }
      return this.ks ||= (Hj.warn(` Overriding feature flag details!`, {
        flagDetails: e,
        overriddenPayloads: n,
        finalDetails: r
      }), true), r;
    }
    getFlagVariants() {
      var e = this.Os(fA),
        t = this.Os(hA);
      if (!t) return e || {};
      for (var n = FA({}, e), r = Object.keys(t), i = 0; r.length > i; i++) n[r[i]] = t[r[i]];
      return this.ks ||= (Hj.warn(` Overriding feature flags!`, {
        enabledFlags: e,
        overriddenFlags: t,
        finalFlags: n
      }), true), n;
    }
    getFlagPayloads() {
      var e = this.Os(YFt),
        t = this.Os(gA);
      if (!t) return e || {};
      for (var n = FA({}, e || {}), r = Object.keys(t), i = 0; r.length > i; i++) n[r[i]] = t[r[i]];
      return this.ks ||= (Hj.warn(` Overriding feature flag payloads!`, {
        flagPayloads: e,
        overriddenPayloads: t,
        finalPayloads: n
      }), true), n;
    }
    reloadFeatureFlags() {
      this.Ts || this.qt.advanced_disable_feature_flags || this.$s || (this._instance.nn.emit(`featureFlagsReloading`, true), this.$s = setTimeout(() => {
        this.qs();
      }, 5));
    }
    js() {
      clearTimeout(this.$s), this.$s = void 0;
    }
    ensureFlagsLoaded() {
      this.Cs || this.Is || this.$s || this.reloadFeatureFlags();
    }
    setAnonymousDistinctId(e) {
      this.$anon_distinct_id = e;
    }
    setReloadingPaused(e) {
      this.Ts = e;
    }
    qs(e) {
      if (this.js(), !this._instance.Kr()) {
        if (this.Is) this.Es = true;else {
          var t = this.qt.token,
            n = this.Os(sA),
            r = {
              token: t,
              distinct_id: this._instance.get_distinct_id(),
              groups: this._instance.getGroups(),
              $anon_distinct_id: this.$anon_distinct_id,
              person_properties: yk({}, this.ki?.get_initial_props() || {}, this.Os(_A) || {}),
              group_properties: this.Os(vA),
              timezone: ALt()
            };
          jk(n) || kk(n) || (r.$device_id = n), (e != null && e.disableFlags || this.qt.advanced_disable_feature_flags) && (r.disable_flags = true), this.Ns() && (r.evaluation_contexts = this.As());
          var i = this.Ds();
          kk(i) || (r.flag_keys = i);
          var a = !!this.qt.advanced_only_evaluate_survey_feature_flags,
            o = this._instance.requestRouter.endpointFor(`flags`, `/flags/?v=2` + (this.qt.advanced_only_evaluate_survey_feature_flags ? `&only_evaluate_survey_feature_flags=true` : ``));
          this.Is = true, this._instance._send_request({
            method: `POST`,
            url: o,
            data: r,
            compression: this.qt.disable_compression ? void 0 : dj.Base64,
            timeout: this.qt.feature_flag_request_timeout_ms,
            callback: e => {
              var t,
                n,
                i,
                o = true;
              if (e.statusCode === 200 && (this.Es || (this.$anon_distinct_id = void 0), o = false), this.Is = false, !r.disable_flags || this.Es) {
                this.Ms = !o;
                var s = [];
                e.error ? e.error instanceof Error ? s.push(e.error.name === `AbortError` ? `timeout` : `connection_error`) : s.push(`unknown_error`) : e.statusCode !== 200 && s.push(`api_error_` + e.statusCode), (t = e.json) != null && t.errorsWhileComputingFlags && s.push(`errors_while_computing_flags`);
                var c = !((n = e.json) == null || (n = n.quotaLimited) == null || !n.includes(`feature_flags`));
                c && s.push(`quota_limited`), (i = this.ki) == null || i.register({
                  [tIt]: s
                }), c ? Hj.warn(`You have hit your feature flags quota limit, and will not be able to load feature flags until the quota is reset.  Please visit https://posthog.com/docs/billing/limits-alerts to learn more.`) : (r.disable_flags || this.receivedFeatureFlags(e.json ?? {}, o, {
                  partialResponse: a
                }), this.Es && (this.Es = false, this.qs()));
              }
            }
          });
        }
      }
    }
    getFeatureFlag(e, t) {
      if (t === void 0 && (t = {}), !t.fresh || this.Ms) {
        if (this.Cs || this.getFlags() && this.getFlags().length > 0) {
          if (!this.Fs()) {
            var n = this.getFeatureFlagResult(e, t);
            return n?.variant ?? n?.enabled;
          }
        } else Hj.warn(`getFeatureFlag for key "` + e + xzt);
      }
    }
    getFeatureFlagDetails(e) {
      return this.getFlagsWithDetails()[e];
    }
    getFeatureFlagPayload(e) {
      return this.getFeatureFlagResult(e, {
        send_event: false
      })?.payload;
    }
    getFeatureFlagResult(e, t) {
      if (t === void 0 && (t = {}), !t.fresh || this.Ms) {
        if (this.Cs || this.getFlags() && this.getFlags().length > 0) {
          if (!this.Fs()) {
            var n = this.getFlagVariants(),
              r = e in n,
              i = n[e],
              a = this.getFlagPayloads()[e],
              o = String(i),
              s = this.Os(XFt) || void 0,
              c = this.Os(xA) || void 0,
              l = this.Os(bA) || {};
            if (this.qt.advanced_feature_flags_dedup_per_session) {
              var u,
                d = this._instance.get_session_id(),
                f = this.Os(eIt);
              d && d !== f && (l = {}, (u = this.ki) == null || u.register({
                [bA]: l,
                [eIt]: d
              }));
            }
            if ((t.send_event || !(`send_event` in t)) && (!(e in l) || !l[e].includes(o))) {
              var p, m, h, g, _, v, y, b;
              Tk(l[e]) ? l[e].push(o) : l[e] = [o], (p = this.ki) == null || p.register({
                [bA]: l
              });
              var x = this.getFeatureFlagDetails(e),
                S = [...(this.Os(tIt) ?? [])];
              kk(i) && S.push(`flag_missing`);
              var C = {
                $feature_flag: e,
                $feature_flag_response: i,
                $feature_flag_payload: a || null,
                $feature_flag_request_id: s,
                $feature_flag_evaluated_at: c,
                $feature_flag_bootstrapped_response: ((m = this.qt.bootstrap) == null || (m = m.featureFlags) == null ? void 0 : m[e]) || null,
                $feature_flag_bootstrapped_payload: ((h = this.qt.bootstrap) == null || (h = h.featureFlagPayloads) == null ? void 0 : h[e]) || null,
                $used_bootstrap_value: !this.Ms
              };
              kk(x == null || (g = x.metadata) == null ? void 0 : g.version) || (C.$feature_flag_version = x.metadata.version);
              var w,
                T = (x == null || (_ = x.reason) == null ? void 0 : _.description) ?? (x == null || (v = x.reason) == null ? void 0 : v.code);
              T && (C.$feature_flag_reason = T), x != null && (y = x.metadata) != null && y.id && (C.$feature_flag_id = x.metadata.id), kk(x?.original_variant) && kk(x?.original_enabled) || (C.$feature_flag_original_response = kk(x.original_variant) ? x.original_enabled : x.original_variant), x != null && (b = x.metadata) != null && b.original_payload && (C.$feature_flag_original_payload = x == null || (w = x.metadata) == null ? void 0 : w.original_payload), S.length && (C.$feature_flag_error = S.join(`,`)), this._instance.capture(`$feature_flag_called`, C);
            }
            if (r) {
              var E = a;
              if (!kk(a)) try {
                E = JSON.parse(a);
              } catch {}
              return {
                key: e,
                enabled: !!i,
                variant: typeof i == `string` ? i : void 0,
                payload: E
              };
            }
          }
        } else Hj.warn(`getFeatureFlagResult for key "` + e + xzt);
      }
    }
    getRemoteConfigPayload(e, t) {
      var n = this.qt.token,
        r = {
          distinct_id: this._instance.get_distinct_id(),
          token: n
        };
      this.Ns() && (r.evaluation_contexts = this.As());
      var i = this.Ds();
      kk(i) || (r.flag_keys = i), this._instance._send_request({
        method: `POST`,
        url: this._instance.requestRouter.endpointFor(`flags`, `/flags/?v=2`),
        data: r,
        compression: this.qt.disable_compression ? void 0 : dj.Base64,
        timeout: this.qt.feature_flag_request_timeout_ms,
        callback(n) {
          t(n.json?.featureFlagPayloads?.[e] || void 0);
        }
      });
    }
    isFeatureEnabled(e, t) {
      if (t === void 0 && (t = {}), !t.fresh || this.Ms) {
        if (this.Cs || this.getFlags() && this.getFlags().length > 0) {
          var n = this.getFeatureFlag(e, t);
          return kk(n) ? void 0 : !!n;
        }
        Hj.warn(`isFeatureEnabled for key "` + e + xzt);
      }
    }
    addFeatureFlagsHandler(e) {
      this.featureFlagEventHandlers.push(e);
    }
    removeFeatureFlagsHandler(e) {
      this.featureFlagEventHandlers = this.featureFlagEventHandlers.filter(t => t !== e);
    }
    receivedFeatureFlags(e, t, n) {
      if (this.ki) {
        this.Cs = true;
        var r = this.getFlagVariants(),
          i = this.getFlagPayloads(),
          a = this.getFlagsWithDetails();
        (function (e, t, n, r, i, a) {
          n === void 0 && (n = {}), r === void 0 && (r = {}), i === void 0 && (i = {});
          var o = (e => {
              var t = e.flags;
              return t ? (e.featureFlags = Object.fromEntries(Object.keys(t).map(e => [e, t[e].variant ?? t[e].enabled])), e.featureFlagPayloads = Object.fromEntries(Object.keys(t).filter(e => t[e].enabled).filter(e => t[e].metadata?.payload).map(e => [e, t[e].metadata?.payload]))) : Hj.warn(`Using an older version of the feature flags endpoint. Please upgrade your PostHog server to the latest version`), e;
            })(e),
            s = o.flags,
            c = o.featureFlags,
            l = o.featureFlagPayloads;
          if (c) {
            var u = e.requestId,
              d = e.evaluatedAt;
            if (Tk(c)) {
              Hj.warn(`v1 of the feature flags endpoint is deprecated. Please use the latest version.`);
              var f = {};
              if (c) for (var p = 0; c.length > p; p++) f[c[p]] = true;
              t && t.register({
                [pA]: c,
                [fA]: f
              });
            } else {
              var m = c,
                h = l,
                g = s;
              if (a != null && a.partialResponse) m = yk({}, n, m), h = yk({}, r, h), g = yk({}, i, g);else if (e.errorsWhileComputingFlags) {
                if (s) {
                  var _ = new Set(Object.keys(s).filter(e => {
                    var t;
                    return !((t = s[e]) != null && t.failed);
                  }));
                  m = yk({}, n, Object.fromEntries(Object.entries(m).filter(e => {
                    var [t] = e;
                    return _.has(t);
                  }))), h = yk({}, r, Object.fromEntries(Object.entries(h || {}).filter(e => {
                    var [t] = e;
                    return _.has(t);
                  }))), g = yk({}, i, Object.fromEntries(Object.entries(g || {}).filter(e => {
                    var [t] = e;
                    return _.has(t);
                  })));
                } else m = yk({}, n, m), h = yk({}, r, h), g = yk({}, i, g);
              }
              t && t.register(yk({
                [pA]: Object.keys(Czt(m)),
                [fA]: m || {},
                [YFt]: h || {},
                [JFt]: g || {}
              }, u ? {
                [XFt]: u
              } : {}, d ? {
                [xA]: d
              } : {}));
            }
          }
        })(e, this.ki, r, i, a, n), t || (this.Ps = false), this.Hs(t);
      }
    }
    override(e, t) {
      t === void 0 && (t = false), Hj.warn(`override is deprecated. Please use overrideFeatureFlags instead.`), this.overrideFeatureFlags({
        flags: e,
        suppressWarning: t
      });
    }
    overrideFeatureFlags(e) {
      if (!this._instance.__loaded || !this.ki) return Hj.uninitializedWarning(`posthog.featureFlags.overrideFeatureFlags`);
      if (false === e) return this.ki.unregister(hA), this.ki.unregister(gA), this.Hs(), Uj.info(`All overrides cleared`);
      if (Tk(e)) {
        var t = Szt(e);
        return this.ki.register({
          [hA]: t
        }), this.Hs(), Uj.info(`Flag overrides set`, {
          flags: e
        });
      }
      if (e && typeof e == `object` && (`flags` in e || `payloads` in e)) {
        var n,
          r = e;
        if (this.ks = !!((n = r.suppressWarning) != null && n), `flags` in r) {
          if (false === r.flags) this.ki.unregister(hA), Uj.info(`Flag overrides cleared`);else if (r.flags) {
            if (Tk(r.flags)) {
              var i = Szt(r.flags);
              this.ki.register({
                [hA]: i
              });
            } else this.ki.register({
              [hA]: r.flags
            });
            Uj.info(`Flag overrides set`, {
              flags: r.flags
            });
          }
        }
        `payloads` in r && (false === r.payloads ? (this.ki.unregister(gA), Uj.info(`Payload overrides cleared`)) : r.payloads && (this.ki.register({
          [gA]: r.payloads
        }), Uj.info(`Payload overrides set`, {
          payloads: r.payloads
        }))), this.Hs();
      } else {
        if (e && typeof e == `object`) return this.ki.register({
          [hA]: e
        }), this.Hs(), Uj.info(`Flag overrides set`, {
          flags: e
        });
        Hj.warn(`Invalid overrideOptions provided to overrideFeatureFlags`, {
          overrideOptions: e
        });
      }
    }
    onFeatureFlags(e) {
      if (this.addFeatureFlagsHandler(e), this.Cs) {
        var {
          flags: t,
          flagVariants: n
        } = this.Us();
        e(t, n);
      }
      return () => this.removeFeatureFlagsHandler(e);
    }
    updateEarlyAccessFeatureEnrollment(e, t, n) {
      var r,
        i = (this.Os(mA) || []).find(t => t.flagKey === e),
        a = {
          [`$feature_enrollment/` + e]: t
        },
        o = {
          $feature_flag: e,
          $feature_enrollment: t,
          $set: a
        };
      i && (o.$early_access_feature_name = i.name), n && (o.$feature_enrollment_stage = n), this._instance.capture(`$feature_enrollment_update`, o), this.setPersonPropertiesForFlags(a, false);
      var s = yk({}, this.getFlagVariants(), {
        [e]: t
      });
      (r = this.ki) == null || r.register({
        [pA]: Object.keys(Czt(s)),
        [fA]: s
      }), this.Hs();
    }
    getEarlyAccessFeatures(e, t, n) {
      t === void 0 && (t = false);
      var r = this.Os(mA),
        i = n ? `&` + n.map(e => `stage=` + e).join(`&`) : ``;
      if (r && !t) return e(r);
      this._instance._send_request({
        url: this._instance.requestRouter.endpointFor(`api`, `/api/early_access_features/?token=` + this.qt.token + i),
        method: `GET`,
        callback: t => {
          var n, r;
          if (t.json) {
            var i = t.json.earlyAccessFeatures;
            return (n = this.ki) == null || n.unregister(mA), (r = this.ki) == null || r.register({
              [mA]: i
            }), e(i);
          }
        }
      });
    }
    Us() {
      var e = this.getFlags(),
        t = this.getFlagVariants();
      return {
        flags: e.filter(e => t[e]),
        flagVariants: Object.keys(t).filter(e => t[e]).reduce((e, n) => (e[n] = t[n], e), {})
      };
    }
    Hs(e) {
      var {
        flags: t,
        flagVariants: n
      } = this.Us();
      this.featureFlagEventHandlers.forEach(r => r(t, n, {
        errorsLoading: e
      }));
    }
    setPersonPropertiesForFlags(e, t) {
      t === void 0 && (t = true);
      var n = this.Os(_A) || {},
        r = e?.$set || (e != null && e.$set_once ? {} : e),
        i = e?.$set_once,
        a = {};
      if (i) for (var o in i) ({}).hasOwnProperty.call(i, o) && (o in n || (a[o] = i[o]));
      this._instance.register({
        [_A]: yk({}, n, a, r)
      }), t && this._instance.reloadFeatureFlags();
    }
    resetPersonPropertiesForFlags() {
      this._instance.unregister(_A);
    }
    setGroupPropertiesForFlags(e, t) {
      t === void 0 && (t = true);
      var n = this.Os(vA) || {};
      Object.keys(n).length !== 0 && Object.keys(n).forEach(t => {
        n[t] = yk({}, n[t], e[t]), delete e[t];
      }), this._instance.register({
        [vA]: yk({}, n, e)
      }), t && this._instance.reloadFeatureFlags();
    }
    resetGroupPropertiesForFlags(e) {
      if (e) {
        var t = this.Os(vA) || {};
        this._instance.register({
          [vA]: yk({}, t, {
            [e]: {}
          })
        });
      } else this._instance.unregister(vA);
    }
    reset() {
      this.Cs = false, this.Is = false, this.Ts = false, this.Es = false, this.Ms = false, this.$anon_distinct_id = void 0, this.js(), this.ks = false;
    }
  }
};
var Dzt = {
  sessionRecording: class {
    get qt() {
      return this._instance.config;
    }
    get ki() {
      return this._instance.persistence;
    }
    get started() {
      var e;
      return !((e = this.Bs) == null || !e.isStarted);
    }
    get status() {
      return this.zs === Lj || this.zs === Rj ? this.zs : this.Bs?.status ?? this.zs;
    }
    constructor(e) {
      if (this._forceAllowLocalhostNetworkCapture = false, this.zs = azt, this.Vs = void 0, this._instance = e, !this._instance.sessionManager) throw zj.error(`started without valid sessionManager`), Error(szt + ` started without valid sessionManager. This is a bug.`);
      if (this.qt.cookieless_mode === DA) throw Error(szt + ` cannot be used with cookieless_mode="always"`);
    }
    initialize() {
      this.startIfEnabledOrStop();
    }
    get Ws() {
      var e,
        t = !((e = this._instance.get_property(uA)) == null || !e.enabled),
        n = !this.qt.disable_session_recording,
        r = this.qt.disable_session_recording || this._instance.consent.isOptedOut();
      return uk && t && n && !r;
    }
    startIfEnabledOrStop(e) {
      var t;
      if (!this.Ws || (t = this.Bs) == null || !t.isStarted) {
        var n = !kk(Object.assign) && !kk(Array.from);
        this.Ws && n ? (this.Zs(e), zj.info(`starting`)) : (this.zs = azt, this.stopRecording());
      }
    }
    Zs(e) {
      var t, n, r;
      this.Ws && (this.zs !== Lj && this.zs !== Rj && (this.zs = ozt), gk != null && (t = gk.__PosthogExtensions__) != null && (t = t.rrweb) != null && t.record && (n = gk.__PosthogExtensions__) != null && n.initSessionRecording ? this.Gs(e) : (r = gk.__PosthogExtensions__) == null || r.loadExternalDependency == null || r.loadExternalDependency(this._instance, this.Qs, t => {
        if (t) return zj.error(`could not load recorder`, t);
        this.Gs(e);
      }));
    }
    stopRecording() {
      var e, t;
      (e = this.Vs) == null || e.call(this), this.Vs = void 0, (t = this.Bs) == null || t.stop();
    }
    Js() {
      var e, t;
      (e = this.Vs) == null || e.call(this), this.Vs = void 0, (t = this.Bs) == null || t.discard();
    }
    Ks() {
      var e;
      (e = this.ki) == null || e.unregister(qFt);
    }
    Ys(e, t) {
      if (Mk(e)) return null;
      var n,
        r = Nk(e) ? e : parseFloat(e);
      return typeof (n = r) != `number` || !Number.isFinite(n) || 0 > n || n > 1 ? (zj.warn(t + ` must be between 0 and 1. Ignoring invalid value:`, e), null) : r;
    }
    Xs(e) {
      if (this.ki) {
        var t,
          n = this.ki,
          r = () => {
            var t = false === e.sessionRecording ? void 0 : e.sessionRecording,
              r = this.Ys(this.qt.session_recording?.sampleRate, `session_recording.sampleRate`),
              i = this.Ys(t?.sampleRate, `remote config sampleRate`),
              a = r ?? i;
            Mk(a) && this.Ks();
            var o = t?.minimumDurationMilliseconds;
            n.register({
              [uA]: yk({
                cache_timestamp: Date.now(),
                enabled: !!t
              }, t, {
                networkPayloadCapture: yk({
                  capturePerformance: e.capturePerformance
                }, t?.networkPayloadCapture),
                canvasRecording: {
                  enabled: t?.recordCanvas,
                  fps: t?.canvasFps,
                  quality: t?.canvasQuality
                },
                sampleRate: a,
                minimumDurationMilliseconds: kk(o) ? null : o,
                endpoint: t?.endpoint,
                triggerMatchType: t?.triggerMatchType,
                masking: t?.masking,
                urlTriggers: t?.urlTriggers,
                version: t?.version,
                triggerGroups: t?.triggerGroups
              })
            });
          };
        r(), (t = this.Vs) == null || t.call(this), this.Vs = this._instance.sessionManager?.onSessionId(r);
      }
    }
    onRemoteConfig(e) {
      `sessionRecording` in e ? false === e.sessionRecording ? (this.Xs(e), this.Js()) : (this.Xs(e), this.startIfEnabledOrStop()) : (this.zs === Lj && (this.zs = Rj, zj.warn(`config refresh failed, recording will not start until page reload`)), this.startIfEnabledOrStop());
    }
    log(e, t) {
      var n;
      t === void 0 && (t = `log`), (n = this.Bs) != null && n.log ? this.Bs.log(e, t) : zj.warn(`log called before recorder was ready`);
    }
    get Qs() {
      var e,
        t,
        n = (e = this._instance) == null || (e = e.persistence) == null ? void 0 : e.get_property(uA);
      return (n == null || (t = n.scriptConfig) == null ? void 0 : t.script) || `lazy-recorder`;
    }
    eo() {
      var e,
        t = this._instance.get_property(uA);
      if (!t) return false;
      try {
        e = typeof t == `object` ? t : JSON.parse(t);
      } catch (e) {
        return zj.warn(`persisted remote config for session recording is invalid and will be ignored`, e), false;
      }
      var n = e.cache_timestamp ?? Date.now();
      return 36e5 >= Date.now() - n;
    }
    Gs(e) {
      var t;
      if ((t = gk.__PosthogExtensions__) == null || !t.initSessionRecording) return zj.warn(`Called on script loaded before session recording is available. This can be caused by adblockers.`), void this._instance.register_for_session({
        [lIt]: true
      });
      if (this.Bs || (this.Bs = gk.__PosthogExtensions__?.initSessionRecording(this._instance), this.Bs._forceAllowLocalhostNetworkCapture = this._forceAllowLocalhostNetworkCapture), !this.eo()) {
        if (this.zs === Rj || this.zs === Lj) return;
        this.zs = Lj, zj.info(`persisted remote config is stale, requesting fresh config before starting`), new HLt(this._instance).load();
      } else this.zs = ozt, this.Bs.start(e);
    }
    onRRwebEmit(e) {
      var t;
      (t = this.Bs) == null || t.onRRwebEmit == null || t.onRRwebEmit(e);
    }
    overrideLinkedFlag() {
      var e, t;
      this.Bs || (t = this.ki) == null || t.register({
        [WFt]: true
      }), (e = this.Bs) == null || e.overrideLinkedFlag();
    }
    overrideSampling() {
      var e, t;
      this.Bs || (t = this.ki) == null || t.register({
        [UFt]: true
      }), (e = this.Bs) == null || e.overrideSampling();
    }
    overrideTrigger(e) {
      var t, n;
      this.Bs || (n = this.ki) == null || n.register({
        [e === `url` ? GFt : KFt]: true
      }), (t = this.Bs) == null || t.overrideTrigger(e);
    }
    get sdkDebugProperties() {
      return this.Bs?.sdkDebugProperties || {
        $recording_status: this.status
      };
    }
    tryAddCustomEvent(e, t) {
      var n;
      return !((n = this.Bs) == null || !n.tryAddCustomEvent(e, t));
    }
  }
};
var Ozt = {
  autocapture: class {
    constructor(e) {
      this.ro = false, this.io = null, this.no = false, this.instance = e, this.rageclicks = new ZRt(e.config.rageclick), this.so = null;
    }
    initialize() {
      this.startIfEnabled();
    }
    get qt() {
      var e = Dk(this.instance.config.autocapture) ? this.instance.config.autocapture : {};
      return e.url_allowlist = e.url_allowlist?.map(e => new RegExp(e)), e.url_ignorelist = e.url_ignorelist?.map(e => new RegExp(e)), e;
    }
    oo() {
      if (this.isBrowserSupported()) {
        if (uk && pk) {
          var e = e => {
            e ||= uk?.event;
            try {
              this.ao(e);
            } catch (e) {
              $Rt.error(`Failed to capture event`, e);
            }
          };
          if (LA(pk, `submit`, e, {
            capture: true
          }), LA(pk, `change`, e, {
            capture: true
          }), LA(pk, `click`, e, {
            capture: true
          }), this.qt.capture_copied_text) {
            var t = e => {
              e ||= uk?.event;
              try {
                this.ao(e, QRt);
              } catch (e) {
                $Rt.error(`Failed to capture copy/cut event`, e);
              }
            };
            LA(pk, `copy`, t, {
              capture: true
            }), LA(pk, `cut`, t, {
              capture: true
            });
          }
        }
      } else $Rt.info(`Disabling Automatic Event Collection because this browser is not supported`);
    }
    startIfEnabled() {
      this.isEnabled && !this.ro && (this.oo(), this.ro = true);
    }
    onRemoteConfig(e) {
      e.elementsChainAsString && (this.no = e.elementsChainAsString), this.instance.persistence && this.instance.persistence.register({
        [PFt]: !!e.autocapture_opt_out
      }), this.io = !!e.autocapture_opt_out, this.startIfEnabled();
    }
    setElementSelectors(e) {
      this.so = e;
    }
    getElementSelectors(e) {
      var t,
        n = [];
      return (t = this.so) == null || t.forEach(t => {
        pk?.querySelectorAll(t)?.forEach(r => {
          e === r && n.push(t);
        });
      }), n;
    }
    get isEnabled() {
      var e = this.instance.persistence?.props[PFt];
      if (jk(this.io) && !Fk(e) && !this.instance.Kr()) return false;
      var t = this.io ?? !!e;
      return !!this.instance.config.autocapture && !t;
    }
    ao(e, t) {
      if (t === void 0 && (t = `$autocapture`), this.isEnabled) {
        var n,
          r = VIt(e);
        IIt(r) && (r = r.parentNode || null), t === `$autocapture` && e.type === `click` && e instanceof MouseEvent && this.instance.config.rageclick && (n = this.rageclicks) != null && n.isRageClick(e.clientX, e.clientY, e.timeStamp || new Date().getTime()) && XIt(r, this.instance.config.rageclick) && this.ao(e, `$rageclick`);
        var i = t === QRt;
        if (r && function (e, t, n, r, i) {
          var a, o, s;
          if (n === void 0 && (n = void 0), !uk || ZIt(e) || (a = n) != null && a.url_allowlist && !zIt(n.url_allowlist) || (o = n) != null && o.url_ignorelist && zIt(n.url_ignorelist)) return false;
          if ((s = n) != null && s.dom_event_allowlist) {
            var c = n.dom_event_allowlist;
            if (c && !c.some(e => t.type === e)) return false;
          }
          var {
            parentIsUsefulElement: l,
            targetElementList: u
          } = QIt(e, r);
          if (!function (e, t) {
            var n = t?.element_allowlist;
            if (kk(n)) return true;
            var r,
              i = function (e) {
                if (n.some(t => e.tagName.toLowerCase() === t)) return {
                  v: true
                };
              };
            for (var a of e) if (r = i(a)) return r.v;
            return false;
          }(u, n) || !UIt(u, n?.css_selector_allowlist)) return false;
          var d = uk.getComputedStyle(e);
          if (d && d.getPropertyValue(`cursor`) === `pointer` && t.type === `click`) return true;
          var f = e.tagName.toLowerCase();
          switch (f) {
            case `html`:
              return false;
            case `form`:
              return (i || [`submit`]).indexOf(t.type) >= 0;
            case `input`:
            case `select`:
            case `textarea`:
              return (i || [`change`, `click`]).indexOf(t.type) >= 0;
            default:
              return l ? (i || [`click`]).indexOf(t.type) >= 0 : (i || [`click`]).indexOf(t.type) >= 0 && (HIt.indexOf(f) > -1 || e.getAttribute(`contenteditable`) === `true`);
          }
        }(r, e, this.qt, i, i ? [`copy`, `cut`] : void 0)) {
          var {
            props: a,
            explicitNoCapture: o
          } = nzt(r, {
            e,
            maskAllElementAttributes: this.instance.config.mask_all_element_attributes,
            maskAllText: this.instance.config.mask_all_text,
            elementAttributeIgnoreList: this.qt.element_attribute_ignorelist,
            elementsChainAsString: this.no
          });
          if (o) return false;
          var s = this.getElementSelectors(r);
          if (s && s.length > 0 && (a.$element_selectors = s), t === QRt) {
            var c,
              l = BIt(uk == null || (c = uk.getSelection()) == null ? void 0 : c.toString()),
              u = e.type || `clipboard`;
            if (!l) return false;
            a.$selected_content = l, a.$copy_type = u;
          }
          return this.instance.capture(t, a), true;
        }
      }
    }
    isBrowserSupported() {
      return Ek(pk?.querySelectorAll);
    }
  },
  historyAutocapture: class {
    constructor(e) {
      var t;
      this._instance = e, this.uo = (uk == null || (t = uk.location) == null ? void 0 : t.pathname) || ``;
    }
    initialize() {
      this.startIfEnabled();
    }
    get isEnabled() {
      return this._instance.config.capture_pageview === `history_change`;
    }
    startIfEnabled() {
      this.isEnabled && (aA.info(`History API monitoring enabled, starting...`), this.monitorHistoryChanges());
    }
    stop() {
      this.lo && this.lo(), this.lo = void 0, aA.info(`History API monitoring stopped`);
    }
    monitorHistoryChanges() {
      uk && uk.history && (this.ho(`pushState`), this.ho(`replaceState`), this.co());
    }
    ho(e) {
      var t;
      if (uk && ((t = uk.history[e]) == null || !t.__posthog_wrapped__)) {
        var n = this;
        (function (e, t, n) {
          try {
            if (!(t in e)) return () => {};
            var r = e[t],
              i = n(r);
            return Ek(i) && (i.prototype = i.prototype || {}, Object.defineProperties(i, {
              __posthog_wrapped__: {
                enumerable: false,
                value: true
              }
            })), e[t] = i, () => {
              e[t] === i && (e[t] = r);
            };
          } catch {
            return () => {};
          }
        })(uk.history, e, t => function (r, i, a) {
          t.call(this, r, i, a), n.do(e);
        });
      }
    }
    do(e) {
      try {
        var t,
          n = uk == null || (t = uk.location) == null ? void 0 : t.pathname;
        if (!n) return;
        n !== this.uo && this.isEnabled && this._instance.capture(MA, {
          navigation_type: e
        }), this.uo = n;
      } catch (t) {
        aA.error(`Error capturing ` + e + ` pageview`, t);
      }
    }
    co() {
      if (!this.lo) {
        var e = () => {
          this.do(`popstate`);
        };
        LA(uk, `popstate`, e), this.lo = () => {
          uk && uk.removeEventListener(`popstate`, e);
        };
      }
    }
  },
  heatmaps: class {
    get qt() {
      return this.instance.config;
    }
    constructor(e) {
      var t;
      this.vo = false, this.ro = false, this.fo = null, this.instance = e, this.vo = !((t = this.instance.persistence) == null || !t.props[FFt]), this.rageclicks = new ZRt(e.config.rageclick);
    }
    initialize() {
      this.startIfEnabled();
    }
    get flushIntervalMilliseconds() {
      var e = 5e3;
      return Dk(this.qt.capture_heatmaps) && this.qt.capture_heatmaps.flush_interval_milliseconds && (e = this.qt.capture_heatmaps.flush_interval_milliseconds), e;
    }
    get isEnabled() {
      return Mk(this.qt.capture_heatmaps) ? Mk(this.qt.enable_heatmaps) ? this.vo : this.qt.enable_heatmaps : false !== this.qt.capture_heatmaps;
    }
    startIfEnabled() {
      if (this.isEnabled) {
        if (this.ro) return;
        czt.info(`starting...`), this.po(), this.At();
      } else clearInterval(this.fo ?? void 0), this.mo(), this.getAndClearBuffer();
    }
    onRemoteConfig(e) {
      if (`heatmaps` in e) {
        var t = !!e.heatmaps;
        this.instance.persistence && this.instance.persistence.register({
          [FFt]: t
        }), this.vo = t, this.startIfEnabled();
      }
    }
    getAndClearBuffer() {
      var e = this.M;
      return this.M = void 0, e;
    }
    yo(e) {
      this.Mt(e.originalEvent, `deadclick`);
    }
    At() {
      this.fo && clearInterval(this.fo), this.fo = pk?.visibilityState === `visible` ? setInterval(this.ci.bind(this), this.flushIntervalMilliseconds) : null;
    }
    po() {
      uk && pk && (this.bo = this.ci.bind(this), LA(uk, jA, this.bo), this._o = e => this.Mt(e || uk?.event), LA(pk, `click`, this._o, {
        capture: true
      }), this.wo = e => this.xo(e || uk?.event), LA(pk, `mousemove`, this.wo, {
        capture: true
      }), this.So = new pLt(this.instance, dLt, this.yo.bind(this)), this.So.startIfEnabledOrStop(), this.ko = this.At.bind(this), LA(pk, AA, this.ko), this.ro = true);
    }
    mo() {
      var e;
      uk && pk && (this.bo && uk.removeEventListener(jA, this.bo), this._o && pk.removeEventListener(`click`, this._o, {
        capture: true
      }), this.wo && pk.removeEventListener(`mousemove`, this.wo, {
        capture: true
      }), this.ko && pk.removeEventListener(AA, this.ko), clearTimeout(this.Co), (e = this.So) == null || e.stop(), this.ro = false);
    }
    Io(e, t) {
      var n = this.instance.scrollManager.scrollY(),
        r = this.instance.scrollManager.scrollX(),
        i = this.instance.scrollManager.scrollElement(),
        a = function (e, t, n) {
          for (var r = e; r && GA(r) && !KA(r, `body`);) {
            if (r === n) return false;
            if (Sk(t, uk?.getComputedStyle(r).position)) return true;
            r = WIt(r);
          }
          return false;
        }(VIt(e), [`fixed`, `sticky`], i);
      return {
        x: e.clientX + (a ? 0 : r),
        y: e.clientY + (a ? 0 : n),
        target_fixed: a,
        type: t
      };
    }
    Mt(e, t) {
      var n;
      if (t === void 0 && (t = `click`), !FIt(e.target) && lzt(e)) {
        var r = this.Io(e, t);
        (n = this.rageclicks) != null && n.isRageClick(e.clientX, e.clientY, new Date().getTime()) && XIt(VIt(e), this.instance.config.rageclick) && this.To(yk({}, r, {
          type: `rageclick`
        })), this.To(r);
      }
    }
    xo(e) {
      !FIt(e.target) && lzt(e) && (clearTimeout(this.Co), this.Co = setTimeout(() => {
        this.To(this.Io(e, `mousemove`));
      }, 500));
    }
    To(e) {
      if (uk) {
        var t = uk.location.href,
          n = this.qt.custom_personal_data_properties,
          r = tj(t, this.qt.mask_personal_data_properties ? [...ij, ...(n || [])] : [], aj);
        this.M = this.M || {}, this.M[r] || (this.M[r] = []), this.M[r].push(e);
      }
    }
    ci() {
      this.M && !Ok(this.M) && this.instance.capture(`$$heatmap`, {
        $heatmap_data: this.getAndClearBuffer()
      });
    }
  },
  deadClicksAutocapture: pLt,
  webVitalsAutocapture: class {
    constructor(e) {
      var t;
      this.vo = false, this.ro = false, this.M = {
        url: void 0,
        metrics: [],
        firstMetricTimestamp: void 0
      }, this.Eo = () => {
        clearTimeout(this.Mo), this.M.metrics.length !== 0 && (this._instance.capture(`$web_vitals`, this.M.metrics.reduce((e, t) => yk({}, e, {
          [`$web_vitals_` + t.name + `_event`]: yk({}, t),
          [`$web_vitals_` + t.name + `_value`]: t.value
        }), {})), this.M = {
          url: void 0,
          metrics: [],
          firstMetricTimestamp: void 0
        });
      }, this.dt = e => {
        this.M = this.M || {
          url: void 0,
          metrics: [],
          firstMetricTimestamp: void 0
        };
        var t = this.Ro();
        if (!kk(t)) {
          if (Mk(e?.name) || Mk(e?.value)) Ij.error(`Invalid metric received`, e);else if (!this.Po || this.Po > e.value) {
            this.M.url !== t && (this.Eo(), this.Mo = setTimeout(this.Eo, this.flushToCaptureTimeoutMs)), kk(this.M.url) && (this.M.url = t), this.M.firstMetricTimestamp = kk(this.M.firstMetricTimestamp) ? Date.now() : this.M.firstMetricTimestamp, e.attribution && e.attribution.interactionTargetElement && (e.attribution.interactionTargetElement = void 0);
            var n = this._instance.sessionManager?.checkAndGetSessionAndWindowId(true),
              r = yk({}, e, {
                $current_url: t,
                timestamp: Date.now()
              });
            kk(n) || (r.$session_id = n.sessionId, r.$window_id = n.windowId), this.M.metrics.push(r), this.M.metrics.length === this.allowedMetrics.length && this.Eo();
          } else Ij.error(`Ignoring metric with value >= ` + this.Po, e);
        }
      }, this.Oo = () => {
        if (!this.ro) {
          var e,
            t,
            n,
            r,
            i = gk.__PosthogExtensions__;
          kk(i) || kk(i.postHogWebVitalsCallbacks) || ({
            onLCP: e,
            onCLS: t,
            onFCP: n,
            onINP: r
          } = i.postHogWebVitalsCallbacks), e && t && n && r ? (this.allowedMetrics.indexOf(`LCP`) > -1 && e(this.dt.bind(this)), this.allowedMetrics.indexOf(`CLS`) > -1 && t(this.dt.bind(this)), this.allowedMetrics.indexOf(`FCP`) > -1 && n(this.dt.bind(this)), this.allowedMetrics.indexOf(`INP`) > -1 && r(this.dt.bind(this)), this.ro = true) : Ij.error(`web vitals callbacks not loaded - not starting`);
        }
      }, this._instance = e, this.vo = !((t = this._instance.persistence) == null || !t.props[zFt]), this.startIfEnabled();
    }
    get Lo() {
      return this._instance.config.capture_performance;
    }
    get allowedMetrics() {
      var e = Dk(this.Lo) ? this.Lo?.web_vitals_allowed_metrics : void 0;
      return Mk(e) ? this._instance.persistence?.props[HFt] || [`CLS`, `FCP`, `INP`, `LCP`] : e;
    }
    get flushToCaptureTimeoutMs() {
      return (Dk(this.Lo) ? this.Lo.web_vitals_delayed_flush_ms : void 0) || 5e3;
    }
    get useAttribution() {
      var e = Dk(this.Lo) ? this.Lo.web_vitals_attribution : void 0;
      return e != null && e;
    }
    get Po() {
      var e = Dk(this.Lo) && Nk(this.Lo.__web_vitals_max_value) ? this.Lo.__web_vitals_max_value : izt;
      return e > 0 && 6e4 >= e ? izt : e;
    }
    get isEnabled() {
      var e = mk?.protocol;
      if (e !== `http:` && e !== `https:`) return Ij.info(`Web Vitals are disabled on non-http/https protocols`), false;
      var t = Dk(this.Lo) ? this.Lo.web_vitals : Fk(this.Lo) ? this.Lo : void 0;
      return Fk(t) ? t : this.vo;
    }
    startIfEnabled() {
      this.isEnabled && !this.ro && (Ij.info(`enabled, starting...`), this.lr(this.Oo));
    }
    onRemoteConfig(e) {
      if (`capturePerformance` in e) {
        var t = Dk(e.capturePerformance) && !!e.capturePerformance.web_vitals,
          n = Dk(e.capturePerformance) ? e.capturePerformance.web_vitals_allowed_metrics : void 0;
        this._instance.persistence && (this._instance.persistence.register({
          [zFt]: t
        }), this._instance.persistence.register({
          [HFt]: n
        })), this.vo = t, this.startIfEnabled();
      }
    }
    lr(e) {
      var t, n;
      (t = gk.__PosthogExtensions__) != null && t.postHogWebVitalsCallbacks ? e() : (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this._instance, this.useAttribution ? `web-vitals-with-attribution` : `web-vitals`, t => {
        t ? Ij.error(`failed to load script`, t) : e();
      });
    }
    Ro() {
      var e = uk ? uk.location.href : void 0;
      if (e) {
        var t = this._instance.config.custom_personal_data_properties;
        return tj(e, this._instance.config.mask_personal_data_properties ? [...ij, ...(t || [])] : [], aj);
      }
      Ij.error(`Could not determine current URL`);
    }
  }
};
var kzt = {
  exceptionObserver: class {
    constructor(e) {
      var t;
      this.Oo = () => {
        var e;
        if (uk && this.isEnabled && (e = gk.__PosthogExtensions__) != null && e.errorWrappingFunctions) {
          var t = gk.__PosthogExtensions__.errorWrappingFunctions.wrapOnError,
            n = gk.__PosthogExtensions__.errorWrappingFunctions.wrapUnhandledRejection,
            r = gk.__PosthogExtensions__.errorWrappingFunctions.wrapConsoleError;
          try {
            !this.Fo && this.qt.capture_unhandled_errors && (this.Fo = t(this.captureException.bind(this))), !this.Ao && this.qt.capture_unhandled_rejections && (this.Ao = n(this.captureException.bind(this))), !this.No && this.qt.capture_console_errors && (this.No = r(this.captureException.bind(this)));
          } catch (e) {
            Fj.error(`failed to start`, e), this.Do();
          }
        }
      }, this._instance = e, this.$o = !((t = this._instance.persistence) == null || !t.props[IFt]), this.qo = new cPt({
        refillRate: this._instance.config.error_tracking.__exceptionRateLimiterRefillRate ?? 1,
        bucketSize: this._instance.config.error_tracking.__exceptionRateLimiterBucketSize ?? 10,
        refillInterval: 1e4,
        Gt: Fj
      }), this.qt = this.jo(), this.startIfEnabledOrStop();
    }
    jo() {
      var e = this._instance.config.capture_exceptions,
        t = {
          capture_unhandled_errors: false,
          capture_unhandled_rejections: false,
          capture_console_errors: false
        };
      return Dk(e) ? t = yk({}, t, e) : (kk(e) ? this.$o : e) && (t = yk({}, t, {
        capture_unhandled_errors: true,
        capture_unhandled_rejections: true
      })), t;
    }
    get isEnabled() {
      return this.qt.capture_console_errors || this.qt.capture_unhandled_errors || this.qt.capture_unhandled_rejections;
    }
    startIfEnabledOrStop() {
      this.isEnabled ? (Fj.info(`enabled`), this.Do(), this.lr(this.Oo)) : this.Do();
    }
    lr(e) {
      var t, n;
      (t = gk.__PosthogExtensions__) != null && t.errorWrappingFunctions && e(), (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this._instance, `exception-autocapture`, t => {
        if (t) return Fj.error(`failed to load script`, t);
        e();
      });
    }
    Do() {
      var e, t, n;
      (e = this.Fo) == null || e.call(this), this.Fo = void 0, (t = this.Ao) == null || t.call(this), this.Ao = void 0, (n = this.No) == null || n.call(this), this.No = void 0;
    }
    onRemoteConfig(e) {
      `autocaptureExceptions` in e && (this.$o = !!e.autocaptureExceptions || false, this._instance.persistence && this._instance.persistence.register({
        [IFt]: this.$o
      }), this.qt = this.jo(), this.startIfEnabledOrStop());
    }
    onConfigChange() {
      this.qt = this.jo();
    }
    captureException(e) {
      var t,
        n,
        r = (e == null || (t = e.$exception_list) == null || (t = t[0]) == null ? void 0 : t.type) ?? `Exception`;
      this.qo.consumeRateLimit(r) ? Fj.info(`Skipping exception capture because of client rate limiting.`, {
        exception: r
      }) : (n = this._instance.exceptions) == null || n.sendExceptionEvent(e);
    }
  },
  exceptions: class {
    constructor(e) {
      this.Ho = [], this.Uo = new iFt([new hFt(), new TFt(), new _Ft(), new gFt(), new CFt(), new SFt(), new yFt(), new wFt()], function (e) {
        for (var t = arguments.length, n = Array(t > 1 ? t - 1 : 0), r = 1; t > r; r++) n[r - 1] = arguments[r];
        return function (t, r) {
          r === void 0 && (r = 0);
          for (var i = [], a = t.split(`
`), o = r; a.length > o; o++) {
            var s = a[o];
            if (1024 >= s.length) {
              var c = mFt.test(s) ? s.replace(mFt, `$1`) : s;
              if (!c.match(/\S*Error: /)) {
                for (var l of n) {
                  var u = l(c, e);
                  if (u) {
                    i.push(u);
                    break;
                  }
                }
                if (i.length >= 50) break;
              }
            }
          }
          return function (e) {
            if (!e.length) return [];
            var t = Array.from(e);
            return t.reverse(), t.slice(0, 50).map(e => {
              return yk({}, e, {
                filename: e.filename || (n = t, n[n.length - 1] || {}).filename,
                function: e.function || tA
              });
              var n;
            });
          }(i);
        };
      }(`web:javascript`, uFt, pFt)), this._instance = e, this.Ho = this._instance.persistence?.get_property(LFt) ?? [], this.Bo = iA(this.zo()), this.Vo = new OFt(this.Bo);
    }
    onConfigChange() {
      this.Bo = iA(this.zo()), this.Vo.setConfig(this.Bo);
    }
    onRemoteConfig(e) {
      if (`errorTracking` in e) {
        var t = e.errorTracking?.suppressionRules ?? [],
          n = e.errorTracking?.captureExtensionExceptions;
        this.Ho = t, this._instance.persistence && this._instance.persistence.register({
          [LFt]: this.Ho,
          [RFt]: n
        });
      }
    }
    get Wo() {
      var e,
        t = !!this._instance.get_property(RFt);
      return (e = this._instance.config.error_tracking.captureExtensionExceptions ?? t) != null && e;
    }
    buildProperties(e, t) {
      return this.Uo.buildFromUnknown(e, {
        syntheticException: t?.syntheticException,
        mechanism: {
          handled: t?.handled
        }
      });
    }
    addExceptionStep(e, t) {
      if (this.Bo.enabled) try {
        if (!Ak(e) || e.trim().length === 0) return void Wj.warn(`Ignoring exception step because message must be a non-empty string`);
        var {
          sanitizedProperties: n,
          droppedKeys: r
        } = function (e) {
          if (!e) return {
            sanitizedProperties: {},
            droppedKeys: []
          };
          var t = [];
          return {
            sanitizedProperties: Object.keys(e).reduce((n, r) => EFt.has(r) ? (t.push(r), n) : (n[r] = e[r], n), {}),
            droppedKeys: t
          };
        }(this.Zo(t));
        r.length > 0 && Wj.warn(`Ignoring reserved exception step fields`, {
          droppedKeys: r
        }), this.Vo.add(yk({
          [nA]: e,
          [rA]: new Date().toISOString()
        }, n));
      } catch (e) {
        Wj.error(`Failed to add exception step. Ignoring breadcrumb.`, e);
      }
    }
    sendExceptionEvent(e) {
      try {
        var t = e.$exception_list;
        if (this.Go(t)) {
          if (this.Qo(t)) return this.Jo(`Exception dropped: matched a suppression rule`), void Wj.info(`Skipping exception capture because a suppression rule matched`);
          if (!this.Wo && this.Ko(t)) return this.Jo(`Exception dropped: thrown by a browser extension`), void Wj.info(`Skipping exception capture because it was thrown by an extension`);
          if (!this._instance.config.error_tracking.__capturePostHogExceptions && this.Yo(t)) return this.Jo(`Exception dropped: thrown by the PostHog SDK`), void Wj.info(`Skipping exception capture because it was thrown by the PostHog SDK`);
        }
        var n = this.Bo.enabled && Mk(e.$exception_steps) ? this.Xo(e) : e;
        try {
          var r = this._instance.capture(`$exception`, n, {
            _noTruncate: true,
            _batchKey: `exceptionEvent`,
            In: true
          });
          return r && this.Vo.clear(), r;
        } catch (e) {
          Wj.error(`Failed to capture exception event. Dropping this exception.`, e), this.Vo.clear();
          return;
        }
      } catch (e) {
        Wj.error(`Failed to process exception event. Ignoring this exception.`, e);
        return;
      }
    }
    Xo(e) {
      try {
        var t = this.Vo.getAttachable();
        return t.length === 0 ? e : yk({}, e, {
          $exception_steps: t
        });
      } catch (t) {
        return Wj.error(`Failed to read buffered exception steps. Capturing exception without steps.`, t), e;
      }
    }
    Jo(e) {
      this.Bo.enabled && this.Vo.add({
        [nA]: e,
        [rA]: new Date().toISOString()
      });
    }
    Zo(e) {
      return Dk(e) ? yk({}, e) : {};
    }
    zo() {
      return this._instance.config.error_tracking?.exception_steps ?? {};
    }
    Qo(e) {
      if (e.length === 0) return false;
      var t = e.reduce((e, t) => {
        var {
          type: n,
          value: r
        } = t;
        return Ak(n) && n.length > 0 && e.$exception_types.push(n), Ak(r) && r.length > 0 && e.$exception_values.push(r), e;
      }, {
        $exception_types: [],
        $exception_values: []
      });
      return this.Ho.some(e => {
        var n = e.values.map(e => {
          var n = kRt[e.operator],
            r = Tk(e.value) ? e.value : [e.value],
            i = t[e.key] ?? [];
          return r.length > 0 && n(r, i);
        });
        return e.type === `OR` ? n.some(Boolean) : n.every(Boolean);
      });
    }
    Ko(e) {
      return e.flatMap(e => e.stacktrace?.frames ?? []).some(e => e.filename && e.filename.startsWith(`chrome-extension://`));
    }
    Yo(e) {
      if (e.length > 0) {
        var t,
          n,
          r = e[0].stacktrace?.frames ?? [],
          i = r[r.length - 1];
        return (t = i == null || (n = i.filename) == null ? void 0 : n.includes(`posthog.com/static`)) != null && t;
      }
      return false;
    }
    Go(e) {
      return !Mk(e) && Tk(e);
    }
  }
};
var Azt = yk({
  productTours: class {
    get ki() {
      return this._instance.persistence;
    }
    constructor(e) {
      this.ea = null, this.ta = null, this._instance = e;
    }
    initialize() {
      this.loadIfEnabled();
    }
    onRemoteConfig(e) {
      `productTours` in e && (this.ki && this.ki.register({
        [VFt]: !!e.productTours
      }), this.loadIfEnabled());
    }
    loadIfEnabled() {
      var e, t;
      this.ea || (e = this._instance).config.disable_product_tours || (t = e.persistence) == null || !t.get_property(VFt) || this.lr(() => this.ra());
    }
    lr(e) {
      var t, n;
      (t = gk.__PosthogExtensions__) != null && t.generateProductTours ? e() : (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this._instance, `product-tours`, t => {
        t ? uzt.error(`Could not load product tours script`, t) : e();
      });
    }
    ra() {
      var e;
      !this.ea && (e = gk.__PosthogExtensions__) != null && e.generateProductTours && (this.ea = gk.__PosthogExtensions__.generateProductTours(this._instance, true));
    }
    getProductTours(e, t) {
      if (t === void 0 && (t = false), !Tk(this.ta) || t) {
        var n = this.ki;
        if (n) {
          var r = n.props[yA];
          if (Tk(r) && !t) return this.ta = r, void e(r, {
            isLoaded: true
          });
        }
        this._instance._send_request({
          url: this._instance.requestRouter.endpointFor(`api`, `/api/product_tours/?token=` + this._instance.config.token),
          method: `GET`,
          callback: t => {
            var r = t.statusCode;
            if (r !== 200 || !t.json) {
              var i = `Product Tours API could not be loaded, status: ` + r;
              uzt.error(i), e([], {
                isLoaded: false,
                error: i
              });
            } else {
              var a = Tk(t.json.product_tours) ? t.json.product_tours : [];
              this.ta = a, n && n.register({
                [yA]: a
              }), e(a, {
                isLoaded: true
              });
            }
          }
        });
      } else e(this.ta, {
        isLoaded: true
      });
    }
    getActiveProductTours(e) {
      Mk(this.ea) ? e([], {
        isLoaded: false,
        error: `Product tours not loaded`
      }) : this.ea.getActiveProductTours(e);
    }
    showProductTour(e) {
      var t;
      (t = this.ea) == null || t.showTourById(e);
    }
    previewTour(e) {
      this.ea ? this.ea.previewTour(e) : this.lr(() => {
        var t;
        this.ra(), (t = this.ea) == null || t.previewTour(e);
      });
    }
    dismissProductTour() {
      var e;
      (e = this.ea) == null || e.dismissTour(`user_clicked_skip`);
    }
    nextStep() {
      var e;
      (e = this.ea) == null || e.nextStep();
    }
    previousStep() {
      var e;
      (e = this.ea) == null || e.previousStep();
    }
    clearCache() {
      var e;
      this.ta = null, (e = this.ki) == null || e.unregister(yA);
    }
    resetTour(e) {
      var t;
      (t = this.ea) == null || t.resetTour(e);
    }
    resetAllTours() {
      var e;
      (e = this.ea) == null || e.resetAllTours();
    }
    cancelPendingTour(e) {
      var t;
      (t = this.ea) == null || t.cancelPendingTour(e);
    }
  }
}, qj);
var jzt = {
  siteApps: class {
    constructor(e) {
      this._instance = e, this.ia = [], this.apps = {};
    }
    get isEnabled() {
      return !!this._instance.config.opt_in_site_apps;
    }
    na(e, t) {
      if (t) {
        var n = this.globalsForEvent(t);
        this.ia.push(n), this.ia.length > 1e3 && (this.ia = this.ia.slice(10));
      }
    }
    get siteAppLoaders() {
      var e;
      return (e = gk._POSTHOG_REMOTE_CONFIG) == null || (e = e[this._instance.config.token]) == null ? void 0 : e.siteApps;
    }
    initialize() {
      if (this.isEnabled) {
        var e = this._instance._addCaptureHook(this.na.bind(this));
        this.sa = () => {
          e(), this.ia = [], this.sa = void 0;
        };
      }
    }
    globalsForEvent(e) {
      if (!e) throw Error(`Event payload is required`);
      var t = {},
        n = this._instance.get_property(`$groups`) || [],
        r = this._instance.get_property(`$stored_group_properties`) || {};
      for (var [i, a] of Object.entries(r)) t[i] = {
        id: n[i],
        type: i,
        properties: a
      };
      var {
        $set_once: o,
        $set: s
      } = e;
      return {
        event: yk({}, VNt(e, dzt), {
          properties: yk({}, e.properties, s ? {
            $set: yk({}, e.properties?.$set ?? {}, s)
          } : {}, o ? {
            $set_once: yk({}, e.properties?.$set_once ?? {}, o)
          } : {}),
          elements_chain: e.properties?.$elements_chain ?? ``,
          distinct_id: e.properties?.distinct_id
        }),
        person: {
          properties: this._instance.get_property(`$stored_person_properties`)
        },
        groups: t
      };
    }
    setupSiteApp(e) {
      var t = this.apps[e.id],
        n = () => {
          var n;
          !t.errored && this.ia.length && (Bj.info(`Processing ` + this.ia.length + ` events for site app with id ` + e.id), this.ia.forEach(e => t.processEvent == null ? void 0 : t.processEvent(e)), t.processedBuffer = true), Object.values(this.apps).every(e => e.processedBuffer || e.errored) && ((n = this.sa) == null || n.call(this));
        },
        r = false,
        i = i => {
          t.errored = !i, t.loaded = true, Bj.info(`Site app with id ` + e.id + ` ` + (i ? `loaded` : `errored`)), r && n();
        };
      try {
        var {
          processEvent: a
        } = e.init({
          posthog: this._instance,
          callback(e) {
            i(e);
          }
        });
        a && (t.processEvent = a), r = true;
      } catch (t) {
        Bj.error(fzt + e.id, t), i(false);
      }
      if (r && t.loaded) try {
        n();
      } catch (n) {
        Bj.error(`Error while processing buffered events PostHog app with config id ` + e.id, n), t.errored = true;
      }
    }
    oa() {
      var e = this.siteAppLoaders || [];
      for (var t of e) this.apps[t.id] = {
        id: t.id,
        loaded: false,
        errored: false,
        processedBuffer: false
      };
      for (var n of e) this.setupSiteApp(n);
    }
    aa(e) {
      if (Object.keys(this.apps).length !== 0) {
        var t = this.globalsForEvent(e);
        for (var n of Object.values(this.apps)) try {
          n.processEvent == null || n.processEvent(t);
        } catch (t) {
          Bj.error(`Error while processing event ` + e.event + ` for site app ` + n.id, t);
        }
      }
    }
    onRemoteConfig(e) {
      var t,
        n,
        r,
        i = this;
      if ((t = this.siteAppLoaders) != null && t.length) return this.isEnabled ? (this.oa(), void this._instance.on(`eventCaptured`, e => this.aa(e))) : void Bj.error(`PostHog site apps are disabled. Enable the "opt_in_site_apps" config to proceed.`);
      if ((n = this.sa) == null || n.call(this), (r = e.siteApps) != null && r.length) {
        if (this.isEnabled) {
          var a = function (e) {
            var t;
            gk[`__$$ph_site_app_` + e] = i._instance, (t = gk.__PosthogExtensions__) == null || t.loadSiteApp == null || t.loadSiteApp(i._instance, s, t => {
              if (t) return Bj.error(fzt + e, t);
            });
          };
          for (var {
            id: o,
            url: s
          } of e.siteApps) a(o);
        } else Bj.error(`PostHog site apps are disabled. Enable the "opt_in_site_apps" config to proceed.`);
      }
    }
  }
};
var Mzt = {
  tracingHeaders: class {
    constructor(e) {
      this.ua = void 0, this.la = void 0, this.ha = void 0, this.Oo = () => {
        var e,
          t,
          n = this.ca();
        n ? (kk(this.ua) && (this.ua = (e = gk.__PosthogExtensions__) == null || (e = e.tracingHeadersPatchFns) == null ? void 0 : e._patchXHR(n, () => this._instance.get_distinct_id(), this._instance.sessionManager)), kk(this.la) && (this.la = (t = gk.__PosthogExtensions__) == null || (t = t.tracingHeadersPatchFns) == null ? void 0 : t._patchFetch(n, () => this._instance.get_distinct_id(), this._instance.sessionManager))) : this.Do();
      }, this._instance = e;
    }
    initialize() {
      this.startIfEnabledOrStop();
    }
    lr(e) {
      var t, n;
      (t = gk.__PosthogExtensions__) != null && t.tracingHeadersPatchFns ? e() : (n = gk.__PosthogExtensions__) == null || n.loadExternalDependency == null || n.loadExternalDependency(this._instance, `tracing-headers`, t => {
        if (t) return rzt.error(`failed to load script`, t);
        e();
      });
    }
    da() {
      return this._instance.config.tracing_headers ?? this._instance.config.addTracingHeaders ?? this._instance.config.__add_tracing_headers;
    }
    ca() {
      var e = this.da();
      return Tk(e) ? (Tk(this.ha) ? this.ha.splice(0, this.ha.length, ...e) : this.ha = [...e], e.length > 0 ? this.ha : void 0) : (Tk(this.ha) && this.ha.splice(0), this.ha = e || void 0, this.ha);
    }
    Do() {
      var e, t;
      (e = this.ua) == null || e.call(this), (t = this.la) == null || t.call(this), this.ua = void 0, this.la = void 0;
    }
    startIfEnabledOrStop() {
      this.ca() ? this.lr(this.Oo) : this.Do();
    }
  }
};
var Nzt = yk({
  surveys: class {
    get qt() {
      return this._instance.config;
    }
    constructor(e) {
      this.va = void 0, this._surveyManager = null, this.fa = false, this.pa = [], this.ga = null, this._instance = e, this._surveyEventReceiver = null;
    }
    initialize() {
      this.loadIfEnabled();
    }
    onRemoteConfig(e) {
      if (!this.qt.disable_surveys) {
        var t = e.surveys;
        if (Mk(t)) return kj.warn(`Flags not loaded yet. Not loading surveys.`);
        var n = Tk(t);
        this.va = n ? t.length > 0 : t, kj.info(`flags response received, isSurveysEnabled: ` + this.va), this.loadIfEnabled();
      }
    }
    reset() {
      localStorage.removeItem(`lastSeenSurveyDate`);
      for (var e = [], t = 0; t < localStorage.length; t++) {
        var n = localStorage.key(t);
        (n != null && n.startsWith(FRt) || n != null && n.startsWith(`inProgressSurvey_`)) && e.push(n);
      }
      e.forEach(e => localStorage.removeItem(e));
    }
    loadIfEnabled() {
      if (!this._surveyManager) {
        if (this.fa) kj.info(`Already initializing surveys, skipping...`);else if (this.qt.disable_surveys) kj.info(_zt);else if (this.qt.cookieless_mode && this._instance.consent.isOptedOut()) kj.info(`Not loading surveys in cookieless mode without consent.`);else {
          var e = gk?.__PosthogExtensions__;
          if (e) {
            if (!kk(this.va) || this.qt.advanced_enable_surveys) {
              var t = this.va || this.qt.advanced_enable_surveys;
              this.fa = true;
              try {
                var n = e.generateSurveys;
                if (n) return void this.ma(n, t);
                var r = e.loadExternalDependency;
                if (!r) return void this.ya(uIt);
                r(this._instance, `surveys`, n => {
                  n || !e.generateSurveys ? this.ya(`Could not load surveys script`, n) : this.ma(e.generateSurveys, t);
                });
              } catch (e) {
                throw this.ya(`Error initializing surveys`, e), e;
              } finally {
                this.fa = false;
              }
            }
          } else kj.error(`PostHog Extensions not found.`);
        }
      }
    }
    ma(e, t) {
      this._surveyManager = e(this._instance, t), this._surveyEventReceiver = new hzt(this._instance), kj.info(`Surveys loaded successfully`), this.ba({
        isLoaded: true
      });
    }
    ya(e, t) {
      kj.error(e, t), this.ba({
        isLoaded: false,
        error: e
      });
    }
    onSurveysLoaded(e) {
      return this.pa.push(e), this._surveyManager && this.ba({
        isLoaded: true
      }), () => {
        this.pa = this.pa.filter(t => t !== e);
      };
    }
    getSurveys(e, t) {
      if (t === void 0 && (t = false), this.qt.disable_surveys) return kj.info(_zt), e([]);
      var n,
        r = this._instance.get_property(ZFt);
      if (r && !t) return e(r, {
        isLoaded: true
      });
      typeof Promise < `u` && this.ga ? this.ga.then(t => {
        var {
          surveys: n,
          context: r
        } = t;
        return e(n, r);
      }) : (typeof Promise < `u` && (this.ga = new Promise(e => {
        n = e;
      })), this._instance._send_request({
        url: this._instance.requestRouter.endpointFor(`api`, `/api/surveys/?token=` + this.qt.token),
        method: `GET`,
        timeout: this.qt.surveys_request_timeout_ms,
        callback: t => {
          var r;
          this.ga = null;
          var i = t.statusCode;
          if (i !== 200 || !t.json) {
            var a = `Surveys API could not be loaded, status: ` + i;
            kj.error(a);
            var o = {
              isLoaded: false,
              error: a
            };
            e([], o), n?.({
              surveys: [],
              context: o
            });
          } else {
            var s,
              c = t.json.surveys || [],
              l = c.filter(e => function (e) {
                return !(!e.start_date || e.end_date);
              }(e) && (function (e) {
                var t;
                return !((t = e.conditions) == null || (t = t.events) == null || (t = t.values) == null || !t.length);
              }(e) || function (e) {
                var t;
                return !((t = e.conditions) == null || (t = t.actions) == null || (t = t.values) == null || !t.length);
              }(e)));
            l.length > 0 && ((s = this._surveyEventReceiver) == null || s.register(l)), (r = this._instance.persistence) == null || r.register({
              [ZFt]: c,
              [QFt]: Date.now()
            });
            var u = {
              isLoaded: true
            };
            e(c, u), n?.({
              surveys: c,
              context: u
            });
          }
        }
      }));
    }
    ba(e) {
      for (var t of this.pa) try {
        if (!e.isLoaded) return t([], e);
        this.getSurveys(t);
      } catch (e) {
        kj.error(`Error in survey callback`, e);
      }
    }
    getActiveMatchingSurveys(e, t) {
      if (t === void 0 && (t = false), !Mk(this._surveyManager)) return this._surveyManager.getActiveMatchingSurveys(e, t);
      kj.warn(`init was not called`);
    }
    _a(e) {
      var t = null;
      return this.getSurveys(n => {
        t = n.find(t => t.id === e) ?? null;
      }), t;
    }
    wa(e) {
      if (Mk(this._surveyManager)) return {
        eligible: false,
        reason: gzt
      };
      var t = typeof e == `string` ? this._a(e) : e;
      return t ? this._surveyManager.checkSurveyEligibility(t) : {
        eligible: false,
        reason: `Survey not found`
      };
    }
    canRenderSurvey(e) {
      if (Mk(this._surveyManager)) return kj.warn(`init was not called`), {
        visible: false,
        disabledReason: gzt
      };
      var t = this.wa(e);
      return {
        visible: t.eligible,
        disabledReason: t.reason
      };
    }
    canRenderSurveyAsync(e, t) {
      return Mk(this._surveyManager) ? (kj.warn(`init was not called`), Promise.resolve({
        visible: false,
        disabledReason: gzt
      })) : new Promise(n => {
        this.getSurveys(t => {
          var r = t.find(t => t.id === e) ?? null;
          if (r) {
            var i = this.wa(r);
            n({
              visible: i.eligible,
              disabledReason: i.reason
            });
          } else n({
            visible: false,
            disabledReason: `Survey not found`
          });
        }, t);
      });
    }
    renderSurvey(e, t, n) {
      var r;
      if (Mk(this._surveyManager)) kj.warn(`init was not called`);else {
        var i = typeof e == `string` ? this._a(e) : e;
        if (i != null && i.id) {
          if (IRt.includes(i.type)) {
            var a = pk?.querySelector(t);
            if (a) return (r = i.appearance) != null && r.surveyPopupDelaySeconds ? (kj.info(`Rendering survey ` + i.id + ` with delay of ` + i.appearance.surveyPopupDelaySeconds + ` seconds`), void setTimeout(() => {
              var e;
              kj.info(`Rendering survey ` + i.id + ` with delay of ` + i.appearance?.surveyPopupDelaySeconds + ` seconds`), (e = this._surveyManager) == null || e.renderSurvey(i, a, n), kj.info(`Survey ` + i.id + ` rendered`);
            }, 1e3 * i.appearance.surveyPopupDelaySeconds)) : void this._surveyManager.renderSurvey(i, a, n);
            kj.warn(`Survey element not found`);
          } else kj.warn(`Surveys of type ` + i.type + ` cannot be rendered in the app`);
        } else kj.warn(`Survey not found`);
      }
    }
    displaySurvey(e, t) {
      var n;
      if (Mk(this._surveyManager)) kj.warn(`init was not called`);else {
        var r = this._a(e);
        if (r) {
          var i = r;
          if ((n = r.appearance) != null && n.surveyPopupDelaySeconds && t.ignoreDelay && (i = yk({}, r, {
            appearance: yk({}, r.appearance, {
              surveyPopupDelaySeconds: 0
            })
          })), t.displayType !== LLt.Popover && t.initialResponses && kj.warn(`initialResponses is only supported for popover surveys. prefill will not be applied.`), false === t.ignoreConditions) {
            var a = this.canRenderSurvey(r);
            if (!a.visible) return void kj.warn(`Survey is not eligible to be displayed: `, a.disabledReason);
          }
          t.displayType === LLt.Inline ? this.renderSurvey(i, t.selector, t.properties) : this._surveyManager.handlePopoverSurvey(i, t);
        } else kj.warn(`Survey not found`);
      }
    }
    cancelPendingSurvey(e) {
      Mk(this._surveyManager) ? kj.warn(`init was not called`) : this._surveyManager.cancelSurvey(e);
    }
    handlePageUnload() {
      var e;
      (e = this._surveyManager) == null || e.handlePageUnload();
    }
  }
}, qj);
var Pzt = {
  toolbar: class {
    constructor(e) {
      this.instance = e;
    }
    xa(e) {
      gk.ph_toolbar_state = e;
    }
    Sa() {
      return gk.ph_toolbar_state ?? 0;
    }
    initialize() {
      return this.maybeLoadToolbar();
    }
    maybeLoadToolbar(e, t, n) {
      if (e === void 0 && (e = void 0), t === void 0 && (t = void 0), n === void 0 && (n = void 0), bIt(this.instance.config) || !uk || !pk) return false;
      e ??= uk.location, n ??= uk.history;
      try {
        if (!t) {
          try {
            uk.localStorage.setItem(`test`, `test`), uk.localStorage.removeItem(`test`);
          } catch {
            return false;
          }
          t = uk?.localStorage;
        }
        var r,
          i = vzt || nj(e.hash, `__posthog`) || nj(e.hash, `state`),
          a = i ? hIt(() => JSON.parse(atob(decodeURIComponent(i)))) || hIt(() => JSON.parse(decodeURIComponent(i))) : null;
        return a && a.action === `ph_authorize` ? ((r = a).source = `url`, r && Object.keys(r).length > 0 && (a.desiredHash ? e.hash = a.desiredHash : n ? n.replaceState(n.state, ``, e.pathname + e.search) : e.hash = ``)) : ((r = JSON.parse(t.getItem(yzt) || `{}`)).source = `localstorage`, delete r.userIntent), !(!r.token || this.instance.config.token !== r.token || (this.loadToolbar(r), 0));
      } catch {
        return false;
      }
    }
    ka(e) {
      var t = gk.ph_load_toolbar || gk.ph_load_editor;
      !Mk(t) && Ek(t) ? t(e, this.instance) : bzt.warn(`No toolbar load function found`);
    }
    loadToolbar(e) {
      var t = !(pk == null || !pk.getElementById(oIt));
      if (!uk || t) return false;
      var n = this.instance.requestRouter.region === `custom` && this.instance.config.advanced_disable_toolbar_metrics,
        r = yk({
          token: this.instance.config.token
        }, e, {
          apiURL: this.instance.requestRouter.endpointFor(`ui`)
        }, n ? {
          instrument: false
        } : {});
      if (uk.localStorage.setItem(yzt, JSON.stringify(yk({}, r, {
        source: void 0
      }))), this.Sa() === 2) this.ka(r);else if (this.Sa() === 0) {
        var i;
        this.xa(1), (i = gk.__PosthogExtensions__) == null || i.loadExternalDependency == null || i.loadExternalDependency(this.instance, `toolbar`, e => {
          if (e) return bzt.error(`[Toolbar] Failed to load`, e), void this.xa(0);
          this.xa(2), this.ka(r);
        }), LA(uk, `turbolinks:load`, () => {
          this.xa(0), this.loadToolbar(r);
        });
      }
      return true;
    }
    Ca(e) {
      return this.loadToolbar(e);
    }
    maybeLoadEditor(e, t, n) {
      return e === void 0 && (e = void 0), t === void 0 && (t = void 0), n === void 0 && (n = void 0), this.maybeLoadToolbar(e, t, n);
    }
  }
};
var Fzt = yk({
  experiments: Ezt
}, qj);
var Izt = yk({}, qj, Dzt, Ozt, kzt, Azt, jzt, Nzt, Mzt, Pzt, Fzt, {
  conversations: class {
    constructor(e) {
      this.Ia = void 0, this._conversationsManager = null, this.Ta = false, this.Ea = null, this._instance = e;
    }
    initialize() {
      this.loadIfEnabled();
    }
    onRemoteConfig(e) {
      if (!this._instance.config.disable_conversations) {
        var t = e.conversations;
        Mk(t) || (Fk(t) ? this.Ia = t : (this.Ia = t.enabled, this.Ea = t), this.loadIfEnabled());
      }
    }
    reset() {
      var e;
      (e = this._conversationsManager) == null || e.reset(), this._conversationsManager = null, this.Ia = void 0, this.Ea = null;
    }
    loadIfEnabled() {
      if (!(this._conversationsManager || this.Ta || this._instance.config.disable_conversations || bIt(this._instance.config) || this._instance.config.cookieless_mode && this._instance.consent.isOptedOut())) {
        var e = gk?.__PosthogExtensions__;
        if (e && !kk(this.Ia) && this.Ia) {
          if (this.Ea && this.Ea.token) {
            this.Ta = true;
            try {
              var t = e.initConversations;
              if (t) return this.Ma(t), void (this.Ta = false);
              var n = e.loadExternalDependency;
              if (!n) return void this.Ra(uIt);
              n(this._instance, `conversations`, t => {
                t || !e.initConversations ? this.Ra(`Could not load conversations script`, t) : this.Ma(e.initConversations), this.Ta = false;
              });
            } catch (e) {
              this.Ra(`Error initializing conversations`, e), this.Ta = false;
            }
          } else Gj.error(`Conversations enabled but missing token in remote config.`);
        }
      }
    }
    Ma(e) {
      if (this.Ea) try {
        this._conversationsManager = e(this.Ea, this._instance), Gj.info(`Conversations loaded successfully`);
      } catch (e) {
        this.Ra(`Error completing conversations initialization`, e);
      } else Gj.error(`Cannot complete initialization: remote config is null`);
    }
    Ra(e, t) {
      Gj.error(e, t), this._conversationsManager = null, this.Ta = false;
    }
    show() {
      this._conversationsManager ? this._conversationsManager.show() : Gj.warn(`Conversations not loaded yet.`);
    }
    hide() {
      this._conversationsManager && this._conversationsManager.hide();
    }
    isAvailable() {
      return true === this.Ia && !jk(this._conversationsManager);
    }
    isVisible() {
      var e;
      return (e = this._conversationsManager?.isVisible()) != null && e;
    }
    sendMessage(e, t, n) {
      var r = this;
      return vk(function* () {
        return r._conversationsManager ? r._conversationsManager.sendMessage(e, t, n) : (Gj.warn(Kj), null);
      })();
    }
    getMessages(e, t) {
      var n = this;
      return vk(function* () {
        return n._conversationsManager ? n._conversationsManager.getMessages(e, t) : (Gj.warn(Kj), null);
      })();
    }
    markAsRead(e) {
      var t = this;
      return vk(function* () {
        return t._conversationsManager ? t._conversationsManager.markAsRead(e) : (Gj.warn(Kj), null);
      })();
    }
    getTickets(e) {
      var t = this;
      return vk(function* () {
        return t._conversationsManager ? t._conversationsManager.getTickets(e) : (Gj.warn(Kj), null);
      })();
    }
    requestRestoreLink(e) {
      var t = this;
      return vk(function* () {
        return t._conversationsManager ? t._conversationsManager.requestRestoreLink(e) : (Gj.warn(Kj), null);
      })();
    }
    restoreFromToken(e) {
      var t = this;
      return vk(function* () {
        return t._conversationsManager ? t._conversationsManager.restoreFromToken(e) : (Gj.warn(Kj), null);
      })();
    }
    restoreFromUrlToken() {
      var e = this;
      return vk(function* () {
        return e._conversationsManager ? e._conversationsManager.restoreFromUrlToken() : (Gj.warn(Kj), null);
      })();
    }
    getCurrentTicketId() {
      return this._conversationsManager?.getCurrentTicketId() ?? null;
    }
    getWidgetSessionId() {
      return this._conversationsManager?.getWidgetSessionId() ?? null;
    }
    Ln() {
      var e;
      (e = this._conversationsManager) == null || e.setIdentity();
    }
    Fn() {
      var e;
      (e = this._conversationsManager) == null || e.clearIdentity();
    }
  }
}, {
  logs: class {
    constructor(e) {
      var t;
      this.Pa = false, this.Oa = false, this.Gt = oA(`[logs]`), this.La = [], this.Fa = 0, this.Aa = 0, this.Na = false, this._instance = e, this._instance && (t = this._instance.config.logs) != null && t.captureConsoleLogs && (this.Pa = true);
    }
    initialize() {
      this.loadIfEnabled();
    }
    onRemoteConfig(e) {
      var t = e.logs?.captureConsoleLogs;
      !Mk(t) && t && (this.Pa = true, this.loadIfEnabled());
    }
    reset() {
      this.La = [], this.ii &&= (clearTimeout(this.ii), void 0), this.Fa = 0, this.Aa = 0, this.Na = false;
    }
    loadIfEnabled() {
      if (this.Pa && !this.Oa) {
        var e = gk?.__PosthogExtensions__;
        if (e) {
          var t = e.loadExternalDependency;
          t ? t(this._instance, `logs`, t => {
            var n;
            t || (n = e.logs) == null || !n.initializeLogs ? this.Gt.error(`Could not load logs script`, t) : (e.logs.initializeLogs(this._instance), this.Oa = true);
          }) : this.Gt.error(uIt);
        } else this.Gt.error(`PostHog Extensions not found.`);
      }
    }
    captureLog(e) {
      if (this._instance.is_capturing()) {
        if (e && e.body) {
          var t = this._instance.config.logs?.flushIntervalMs ?? 3e3,
            n = this._instance.config.logs?.maxLogsPerInterval ?? 1e3,
            r = Date.now();
          if (t > r - this.Aa || (this.Aa = r, this.Fa = 0, this.Na = false), n > this.Fa) {
            this.Fa++;
            var i = function (e, t) {
              var {
                  text: n,
                  number: r
                } = $Pt[e.level || `info`] || eFt,
                i = String(Date.now()) + `000000`,
                a = {};
              t.distinctId && (a.posthogDistinctId = t.distinctId), t.sessionId && (a.sessionId = t.sessionId), t.currentUrl && (a[`url.full`] = t.currentUrl), t.screenName && (a[`screen.name`] = t.screenName), t.appState && (a[`app.state`] = t.appState), t.activeFeatureFlags && t.activeFeatureFlags.length > 0 && (a.feature_flags = t.activeFeatureFlags);
              var o = yk({}, a, e.attributes || {}),
                s = {
                  timeUnixNano: i,
                  observedTimeUnixNano: i,
                  severityNumber: r,
                  severityText: n,
                  body: {
                    stringValue: e.body
                  },
                  attributes: nFt(o)
                };
              return e.trace_id && (s.traceId = e.trace_id), e.span_id && (s.spanId = e.span_id), kk(e.trace_flags) || (s.flags = e.trace_flags), s;
            }(e, this.Da());
            this.La.push({
              record: i
            }), (this._instance.config.logs?.maxBufferSize ?? 100) > this.La.length ? this.$a() : this.flushLogs();
          } else this.Na ||= (this.Gt.warn(`captureLog dropping logs: exceeded ` + n + ` logs per ` + t + `ms`), true);
        } else this.Gt.warn(`captureLog requires a body`);
      }
    }
    get logger() {
      return this.qa ||= {
        trace: (e, t) => this.captureLog({
          body: e,
          level: `trace`,
          attributes: t
        }),
        debug: (e, t) => this.captureLog({
          body: e,
          level: `debug`,
          attributes: t
        }),
        info: (e, t) => this.captureLog({
          body: e,
          level: `info`,
          attributes: t
        }),
        warn: (e, t) => this.captureLog({
          body: e,
          level: `warn`,
          attributes: t
        }),
        error: (e, t) => this.captureLog({
          body: e,
          level: `error`,
          attributes: t
        }),
        fatal: (e, t) => this.captureLog({
          body: e,
          level: `fatal`,
          attributes: t
        })
      }, this.qa;
    }
    flushLogs(e) {
      if (this.ii &&= (clearTimeout(this.ii), void 0), this.La.length !== 0) {
        var t = this.La;
        this.La = [];
        var n = this._instance.config.logs,
          r = yk({
            "service.name": n?.serviceName || `unknown_service`
          }, n?.environment && {
            "deployment.environment": n.environment
          }, n?.serviceVersion && {
            "service.version": n.serviceVersion
          }, n?.resourceAttributes),
          i = function (e, t, n, r) {
            return {
              resourceLogs: [{
                resource: {
                  attributes: nFt(t)
                },
                scopeLogs: [{
                  scope: {
                    name: n,
                    version: r
                  },
                  logRecords: e
                }]
              }]
            };
          }(t.map(e => e.record), r, _k.LIB_NAME, _k.LIB_VERSION),
          a = this._instance.requestRouter.endpointFor(`api`, `/i/v1/logs`) + `?token=` + encodeURIComponent(this._instance.config.token);
        this._instance.pn({
          method: `POST`,
          url: a,
          data: i,
          compression: `best-available`,
          batchKey: `logs`,
          transport: e
        });
      }
    }
    $a() {
      this.ii ||= setTimeout(() => {
        this.ii = void 0, this.flushLogs();
      }, this._instance.config.logs?.flushIntervalMs ?? 3e3);
    }
    Da() {
      var e,
        t = {};
      if (t.distinctId = this._instance.get_distinct_id(), this._instance.sessionManager) {
        var {
          sessionId: n
        } = this._instance.sessionManager.checkAndGetSessionAndWindowId(true);
        t.sessionId = n;
      }
      if (gk != null && (e = gk.location) != null && e.href && (t.currentUrl = gk.location.href), this._instance.featureFlags) {
        var r = this._instance.featureFlags.getFlags();
        r && r.length > 0 && (t.activeFeatureFlags = r);
      }
      return t;
    }
  }
});
Pj.__defaultExtensionClasses = yk({}, Izt);
var Lzt = function () {
  _k.SDK_DIST_CHANNEL = `npm`;
  var e = jj[Nj] = new Pj();
  return function () {
    function e() {
      e.done || (e.done = true, KRt = false, PA(jj, function (e) {
        e._dom_loaded();
      }));
    }
    pk != null && pk.addEventListener ? pk.readyState === `complete` ? e() : LA(pk, `DOMContentLoaded`, e, {
      capture: false
    }) : uk && aA.error("Browser doesn't support `document.addEventListener` so PostHog couldn't be initialized");
  }(), e;
}();

export { $O, AnalyticsProvider, ControlledTooltip, Lzt, PNt, Tooltip, TooltipProvider, ak, analyticsHost, analyticsKey, apiHostName, appName, clientType, editorVersion, getEditorInitParams, hNt, hostVersion, ik, mNt, ok, platform, sentryDsn, sentryRelease, sk, useAnalytics };
