import { Bm, React, createCommonJS, createHashHistory, cte, dte, toESModule, ute } from "../runtime.js";

function Vm(e, t) {
  if (e === false || e == null) throw Error(t);
}

function Hm(e, t) {
  if (!e) {
    typeof console < `u` && console.warn(t);
    try {
      throw Error(t);
    } catch {}
  }
}

function pte() {
  return Math.random().toString(36).substring(2, 10);
}

function mte(e, t) {
  return {
    usr: e.state,
    key: e.key,
    idx: t,
    masked: e.unstable_mask ? {
      pathname: e.pathname,
      search: e.search,
      hash: e.hash
    } : void 0
  };
}

function hte(e, t, n = null, r, i) {
  return {
    pathname: typeof e == `string` ? e : e.pathname,
    search: ``,
    hash: ``,
    ...(typeof t == `string` ? Wm(t) : t),
    state: n,
    key: t && t.key || r || pte(),
    unstable_mask: i
  };
}

function Um({
  pathname: e = `/`,
  search: t = ``,
  hash: n = ``
}) {
  return t && t !== `?` && (e += t.charAt(0) === `?` ? t : `?` + t), n && n !== `#` && (e += n.charAt(0) === `#` ? n : `#` + n), e;
}

function Wm(e) {
  let t = {};
  if (e) {
    let n = e.indexOf(`#`);
    n >= 0 && (t.hash = e.substring(n), e = e.substring(0, n));
    let r = e.indexOf(`?`);
    r >= 0 && (t.search = e.substring(r), e = e.substring(0, r)), e && (t.pathname = e);
  }
  return t;
}

function gte(e, t, n, r = {}) {
  let {
      window: i = document.defaultView,
      v5Compat: a = false
    } = r,
    o = i.history,
    s = `POP`,
    c = null,
    l = u();
  l ?? (l = 0, o.replaceState({
    ...o.state,
    idx: l
  }, ``));
  function u() {
    return (o.state || {
      idx: null
    }).idx;
  }
  function d() {
    s = `POP`;
    let e = u(),
      t = e == null ? null : e - l;
    l = e, c && c({
      action: s,
      location: h.location,
      delta: t
    });
  }
  function f(e, t) {
    s = `PUSH`;
    let r = Bm(e) ? e : hte(h.location, e, t);
    n && n(r, e), l = u() + 1;
    let d = mte(r, l),
      f = h.createHref(r.unstable_mask || r);
    try {
      o.pushState(d, ``, f);
    } catch (e) {
      if (e instanceof DOMException && e.name === `DataCloneError`) throw e;
      i.location.assign(f);
    }
    a && c && c({
      action: s,
      location: h.location,
      delta: 1
    });
  }
  function p(e, t) {
    s = `REPLACE`;
    let r = Bm(e) ? e : hte(h.location, e, t);
    n && n(r, e), l = u();
    let i = mte(r, l),
      d = h.createHref(r.unstable_mask || r);
    o.replaceState(i, ``, d), a && c && c({
      action: s,
      location: h.location,
      delta: 0
    });
  }
  function m(e) {
    return _te(e);
  }
  let h = {
    get action() {
      return s;
    },
    get location() {
      return e(i, o);
    },
    listen(e) {
      if (c) throw Error(`A history only accepts one active listener`);
      return i.addEventListener(dte, d), c = e, () => {
        i.removeEventListener(dte, d), c = null;
      };
    },
    createHref(e) {
      return t(i, e);
    },
    createURL: m,
    encodeLocation(e) {
      let t = m(e);
      return {
        pathname: t.pathname,
        search: t.search,
        hash: t.hash
      };
    },
    push: f,
    replace: p,
    go(e) {
      return o.go(e);
    }
  };
  return h;
}

function _te(e, t = false) {
  let n = `http://localhost`;
  typeof window < `u` && (n = window.location.origin === `null` ? window.location.href : window.location.origin), Vm(n, `No window.location.(origin|href) available to create URL`);
  let r = typeof e == `string` ? e : Um(e);
  return r = r.replace(/ $/, `%20`), !t && r.startsWith(`//`) && (r = n + r), new URL(r, n);
}

function vte(e, t, n = `/`) {
  return yte(e, t, n, false);
}

function yte(e, t, n, r) {
  let i = Km((typeof t == `string` ? Wm(t) : t).pathname || `/`, n);
  if (i == null) return null;
  let a = bte(e);
  Ste(a);
  let o = null;
  for (let e = 0; o == null && e < a.length; ++e) {
    let t = Pte(i);
    o = Mte(a[e], t, r);
  }
  return o;
}

function bte(e, t = [], n = [], r = ``, i = false) {
  let a = (e, a, o = i, s) => {
    let c = {
      relativePath: s === void 0 ? e.path || `` : s,
      caseSensitive: e.caseSensitive === true,
      childrenIndex: a,
      route: e
    };
    if (c.relativePath.startsWith(`/`)) {
      if (!c.relativePath.startsWith(r) && o) return;
      Vm(c.relativePath.startsWith(r), `Absolute route path "${c.relativePath}" nested under path "${r}" is not valid. An absolute child route path must start with the combined path of all its parent routes.`), c.relativePath = c.relativePath.slice(r.length);
    }
    let l = qm([r, c.relativePath]),
      u = n.concat(c);
    e.children && e.children.length > 0 && (Vm(e.index !== true, `Index routes must not have child routes. Please remove all child routes from route path "${l}".`), bte(e.children, t, u, l, o)), (e.path != null || e.index) && t.push({
      path: l,
      score: Ate(l, e.index),
      routesMeta: u
    });
  };
  return e.forEach((e, t) => {
    if (e.path === `` || !e.path?.includes(`?`)) a(e, t);else for (let n of xte(e.path)) a(e, t, true, n);
  }), t;
}

function xte(e) {
  let t = e.split(`/`);
  if (t.length === 0) return [];
  let [n, ...r] = t,
    i = n.endsWith(`?`),
    a = n.replace(/\?$/, ``);
  if (r.length === 0) return i ? [a, ``] : [a];
  let o = xte(r.join(`/`)),
    s = [];
  return s.push(...o.map(e => e === `` ? a : [a, e].join(`/`))), i && s.push(...o), s.map(t => e.startsWith(`/`) && t === `` ? `/` : t);
}

function Ste(e) {
  e.sort((e, t) => e.score === t.score ? jte(e.routesMeta.map(e => e.childrenIndex), t.routesMeta.map(e => e.childrenIndex)) : t.score - e.score);
}

var Cte = /^:[\w-]+$/;
var wte = 3;
var Tte = 2;
var Ete = 1;
var Dte = 10;
var Ote = -2;
var kte = e => e === `*`;
function Ate(e, t) {
  let n = e.split(`/`),
    r = n.length;
  return n.some(kte) && (r += Ote), t && (r += Tte), n.filter(e => !kte(e)).reduce((e, t) => e + (Cte.test(t) ? wte : t === `` ? Ete : Dte), r);
}

function jte(e, t) {
  return e.length === t.length && e.slice(0, -1).every((e, n) => e === t[n]) ? e[e.length - 1] - t[t.length - 1] : 0;
}

function Mte(e, t, n = false) {
  let {
      routesMeta: r
    } = e,
    i = {},
    a = `/`,
    o = [];
  for (let e = 0; e < r.length; ++e) {
    let s = r[e],
      c = e === r.length - 1,
      l = a === `/` ? t : t.slice(a.length) || `/`,
      u = Gm({
        path: s.relativePath,
        caseSensitive: s.caseSensitive,
        end: c
      }, l),
      d = s.route;
    if (!u && c && n && !r[r.length - 1].route.index && (u = Gm({
      path: s.relativePath,
      caseSensitive: s.caseSensitive,
      end: false
    }, l)), !u) return null;
    Object.assign(i, u.params), o.push({
      params: i,
      pathname: qm([a, u.pathname]),
      pathnameBase: Hte(qm([a, u.pathnameBase])),
      route: d
    }), u.pathnameBase !== `/` && (a = qm([a, u.pathnameBase]));
  }
  return o;
}

function Gm(e, t) {
  typeof e == `string` && (e = {
    path: e,
    caseSensitive: false,
    end: true
  });
  let [n, r] = Nte(e.path, e.caseSensitive, e.end),
    i = t.match(n);
  if (!i) return null;
  let a = i[0],
    o = a.replace(/(.)\/+$/, `$1`),
    s = i.slice(1);
  return {
    params: r.reduce((e, {
      paramName: t,
      isOptional: n
    }, r) => {
      if (t === `*`) {
        let e = s[r] || ``;
        o = a.slice(0, a.length - e.length).replace(/(.)\/+$/, `$1`);
      }
      let i = s[r];
      return e[t] = n && !i ? void 0 : (i || ``).replace(/%2F/g, `/`), e;
    }, {}),
    pathname: a,
    pathnameBase: o,
    pattern: e
  };
}

function Nte(e, t = false, n = true) {
  Hm(e === `*` || !e.endsWith(`*`) || e.endsWith(`/*`), `Route path "${e}" will be treated as if it were "${e.replace(/\*$/, `/*`)}" because the \`*\` character must always follow a \`/\` in the pattern. To get rid of this warning, please change the route path to "${e.replace(/\*$/, `/*`)}".`);
  let r = [],
    i = `^` + e.replace(/\/*\*?$/, ``).replace(/^\/*/, `/`).replace(/[\\.*+^${}|()[\]]/g, `\\$&`).replace(/\/:([\w-]+)(\?)?/g, (e, t, n, i, a) => {
      if (r.push({
        paramName: t,
        isOptional: n != null
      }), n) {
        let t = a.charAt(i + e.length);
        return t && t !== `/` ? `/([^\\/]*)` : `(?:/([^\\/]*))?`;
      }
      return `/([^\\/]+)`;
    }).replace(/\/([\w-]+)\?(\/|$)/g, `(/$1)?$2`);
  return e.endsWith(`*`) ? (r.push({
    paramName: `*`
  }), i += e === `*` || e === `/*` ? `(.*)$` : `(?:\\/(.+)|\\/*)$`) : n ? i += `\\/*$` : e !== `` && e !== `/` && (i += `(?:(?=\\/|$))`), [new RegExp(i, t ? void 0 : `i`), r];
}

function Pte(e) {
  try {
    return e.split(`/`).map(e => decodeURIComponent(e).replace(/\//g, `%2F`)).join(`/`);
  } catch (t) {
    return Hm(false, `The URL path "${e}" could not be decoded because it is a malformed URL segment. This is probably due to a bad percent encoding (${t}).`), e;
  }
}

function Km(e, t) {
  if (t === `/`) return e;
  if (!e.toLowerCase().startsWith(t.toLowerCase())) return null;
  let n = t.endsWith(`/`) ? t.length - 1 : t.length,
    r = e.charAt(n);
  return r && r !== `/` ? null : e.slice(n) || `/`;
}

var Fte = /^(?:[a-z][a-z0-9+.-]*:|\/\/)/i;
function Ite(e, t = `/`) {
  let {
      pathname: n,
      search: r = ``,
      hash: i = ``
    } = typeof e == `string` ? Wm(e) : e,
    a;
  return n ? (n = n.replace(/\/\/+/g, `/`), a = n.startsWith(`/`) ? Lte(n.substring(1), `/`) : Lte(n, t)) : a = t, {
    pathname: a,
    search: Ute(r),
    hash: Wte(i)
  };
}

function Lte(e, t) {
  let n = t.replace(/\/+$/, ``).split(`/`);
  return e.split(`/`).forEach(e => {
    e === `..` ? n.length > 1 && n.pop() : e !== `.` && n.push(e);
  }), n.length > 1 ? n.join(`/`) : `/`;
}

function Rte(e, t, n, r) {
  return `Cannot include a '${e}' character in a manually specified \`to.${t}\` field [${JSON.stringify(r)}].  Please separate it out to the \`to.${n}\` field. Alternatively you may provide the full path as a string in <Link to="..."> and the router will parse it for you.`;
}

function zte(e) {
  return e.filter((e, t) => t === 0 || e.route.path && e.route.path.length > 0);
}

function Bte(e) {
  let t = zte(e);
  return t.map((e, n) => n === t.length - 1 ? e.pathname : e.pathnameBase);
}

function Vte(e, t, n, r = false) {
  let i;
  typeof e == `string` ? i = Wm(e) : (i = {
    ...e
  }, Vm(!i.pathname || !i.pathname.includes(`?`), Rte(`?`, `pathname`, `search`, i)), Vm(!i.pathname || !i.pathname.includes(`#`), Rte(`#`, `pathname`, `hash`, i)), Vm(!i.search || !i.search.includes(`#`), Rte(`#`, `search`, `hash`, i)));
  let a = e === `` || i.pathname === ``,
    o = a ? `/` : i.pathname,
    s;
  if (o == null) s = n;else {
    let e = t.length - 1;
    if (!r && o.startsWith(`..`)) {
      let t = o.split(`/`);
      for (; t[0] === `..`;) t.shift(), --e;
      i.pathname = t.join(`/`);
    }
    s = e >= 0 ? t[e] : `/`;
  }
  let c = Ite(i, s),
    l = o && o !== `/` && o.endsWith(`/`),
    u = (a || o === `.`) && n.endsWith(`/`);
  return !c.pathname.endsWith(`/`) && (l || u) && (c.pathname += `/`), c;
}

var qm = e => e.join(`/`).replace(/\/\/+/g, `/`);
var Hte = e => e.replace(/\/+$/, ``).replace(/^\/*/, `/`);
var Ute = e => !e || e === `?` ? `` : e.startsWith(`?`) ? e : `?` + e;
var Wte = e => !e || e === `#` ? `` : e.startsWith(`#`) ? e : `#` + e;
var Gte = class {
  constructor(e, t, n, r = false) {
    this.status = e, this.statusText = t || ``, this.internal = r, n instanceof Error ? (this.data = n.toString(), this.error = n) : this.data = n;
  }
};
function Kte(e) {
  return e != null && typeof e.status == `number` && typeof e.statusText == `string` && typeof e.internal == `boolean` && `data` in e;
}

function qte(e) {
  return e.map(e => e.route.path).filter(Boolean).join(`/`).replace(/\/\/*/g, `/`) || `/`;
}

var Jte = typeof window < `u` && window.document !== void 0 && window.document.createElement !== void 0;
function Yte(e, t) {
  let n = e;
  if (typeof n != `string` || !Fte.test(n)) return {
    absoluteURL: void 0,
    isExternal: false,
    to: n
  };
  let r = n,
    i = false;
  if (Jte) try {
    let e = new URL(window.location.href),
      r = n.startsWith(`//`) ? new URL(e.protocol + n) : new URL(n),
      a = Km(r.pathname, t);
    r.origin === e.origin && a != null ? n = a + r.search + r.hash : i = true;
  } catch {
    Hm(false, `<Link to="${n}"> contains an invalid URL which will probably break when clicked - please update to a valid URL path.`);
  }
  return {
    absoluteURL: r,
    isExternal: i,
    to: n
  };
}

Object.getOwnPropertyNames(Object.prototype).sort().join(`\0`);
var Xte = [`POST`, `PUT`, `PATCH`, `DELETE`];
new Set(Xte);
var Zte = [`GET`, ...Xte];
new Set(Zte);
var Jm = React.createContext(null);
Jm.displayName = `DataRouter`;
var Ym = React.createContext(null);
Ym.displayName = `DataRouterState`;
var Qte = React.createContext(false);
var $te = React.createContext({
  isTransitioning: false
});
$te.displayName = `ViewTransition`;
var ene = React.createContext(new Map());
ene.displayName = `Fetchers`;
var tne = React.createContext(null);
tne.displayName = `Await`;
var Xm = React.createContext(null);
Xm.displayName = `Navigation`;
var Zm = React.createContext(null);
Zm.displayName = `Location`;
var Qm = React.createContext({
  outlet: null,
  matches: [],
  isDataRoute: false
});
Qm.displayName = `Route`;
var nne = React.createContext(null);
nne.displayName = `RouteError`;
var rne = `REACT_ROUTER_ERROR`;
var ine = `REDIRECT`;
var ane = `ROUTE_ERROR_RESPONSE`;
function one(e) {
  if (e.startsWith(`${rne}:${ine}:{`)) try {
    let t = JSON.parse(e.slice(28));
    if (typeof t == `object` && t && typeof t.status == `number` && typeof t.statusText == `string` && typeof t.location == `string` && typeof t.reloadDocument == `boolean` && typeof t.replace == `boolean`) return t;
  } catch {}
}

function sne(e) {
  if (e.startsWith(`${rne}:${ane}:{`)) try {
    let t = JSON.parse(e.slice(40));
    if (typeof t == `object` && t && typeof t.status == `number` && typeof t.statusText == `string`) return new Gte(t.status, t.statusText, t.data);
  } catch {}
}

function cne(e, {
  relative: t
} = {}) {
  Vm($m(), `useHref() may be used only in the context of a <Router> component.`);
  let {
      basename: n,
      navigator: r
    } = React.useContext(Xm),
    {
      hash: i,
      pathname: a,
      search: o
    } = th(e, {
      relative: t
    }),
    s = a;
  return n !== `/` && (s = a === `/` ? n : qm([n, a])), r.createHref({
    pathname: s,
    search: o,
    hash: i
  });
}

function $m() {
  return React.useContext(Zm) != null;
}

function eh() {
  return Vm($m(), `useLocation() may be used only in the context of a <Router> component.`), React.useContext(Zm).location;
}

var lne = `You should call navigate() in a React.useEffect(), not when your component is first rendered.`;
function une(e) {
  React.useContext(Xm).static || React.useLayoutEffect(e);
}

function dne() {
  let {
    isDataRoute: e
  } = React.useContext(Qm);
  return e ? kne() : fne();
}

function fne() {
  Vm($m(), `useNavigate() may be used only in the context of a <Router> component.`);
  let e = React.useContext(Jm),
    {
      basename: t,
      navigator: n
    } = React.useContext(Xm),
    {
      matches: r
    } = React.useContext(Qm),
    {
      pathname: i
    } = eh(),
    a = JSON.stringify(Bte(r)),
    o = React.useRef(false);
  return une(() => {
    o.current = true;
  }), React.useCallback((r, s = {}) => {
    if (Hm(o.current, lne), !o.current) return;
    if (typeof r == `number`) {
      n.go(r);
      return;
    }
    let c = Vte(r, JSON.parse(a), i, s.relative === `path`);
    e == null && t !== `/` && (c.pathname = c.pathname === `/` ? t : qm([t, c.pathname])), (s.replace ? n.replace : n.push)(c, s.state, s);
  }, [t, n, a, i, e]);
}

React.createContext(null);
function th(e, {
  relative: t
} = {}) {
  let {
      matches: n
    } = React.useContext(Qm),
    {
      pathname: r
    } = eh(),
    i = JSON.stringify(Bte(n));
  return React.useMemo(() => Vte(e, JSON.parse(i), r, t === `path`), [e, i, r, t]);
}

function pne(e, t) {
  return mne(e, t);
}

function mne(e, t, n) {
  Vm($m(), `useRoutes() may be used only in the context of a <Router> component.`);
  let {
      navigator: r
    } = React.useContext(Xm),
    {
      matches: i
    } = React.useContext(Qm),
    a = i[i.length - 1],
    o = a ? a.params : {},
    s = a ? a.pathname : `/`,
    c = a ? a.pathnameBase : `/`,
    l = a && a.route;
  {
    let e = l && l.path || ``;
    jne(s, !l || e.endsWith(`*`) || e.endsWith(`*?`), `You rendered descendant <Routes> (or called \`useRoutes()\`) at "${s}" (under <Route path="${e}">) but the parent route path has no trailing "*". This means if you navigate deeper, the parent won't match anymore and therefore the child routes will never render.

Please change the parent <Route path="${e}"> to <Route path="${e === `/` ? `*` : `${e}/*`}">.`);
  }
  let u = eh(),
    d;
  if (t) {
    let e = typeof t == `string` ? Wm(t) : t;
    Vm(c === `/` || e.pathname?.startsWith(c), `When overriding the location using \`<Routes location>\` or \`useRoutes(routes, location)\`, the location pathname must begin with the portion of the URL pathname that was matched by all parent routes. The current pathname base is "${c}" but pathname "${e.pathname}" was given in the \`location\` prop.`), d = e;
  } else d = u;
  let f = d.pathname || `/`,
    p = f;
  if (c !== `/`) {
    let e = c.replace(/^\//, ``).split(`/`);
    p = `/` + f.replace(/^\//, ``).split(`/`).slice(e.length).join(`/`);
  }
  let m = vte(e, {
    pathname: p
  });
  Hm(l || m != null, `No routes matched location "${d.pathname}${d.search}${d.hash}" `), Hm(m == null || m[m.length - 1].route.element !== void 0 || m[m.length - 1].route.Component !== void 0 || m[m.length - 1].route.lazy !== void 0, `Matched leaf route at location "${d.pathname}${d.search}${d.hash}" does not have an element or Component. This means it will render an <Outlet /> with a null value by default resulting in an "empty" page.`);
  let h = xne(m && m.map(e => Object.assign({}, e, {
    params: Object.assign({}, o, e.params),
    pathname: qm([c, r.encodeLocation ? r.encodeLocation(e.pathname.replace(/\?/g, `%3F`).replace(/#/g, `%23`)).pathname : e.pathname]),
    pathnameBase: e.pathnameBase === `/` ? c : qm([c, r.encodeLocation ? r.encodeLocation(e.pathnameBase.replace(/\?/g, `%3F`).replace(/#/g, `%23`)).pathname : e.pathnameBase])
  })), i, n);
  return t && h ? React.createElement(Zm.Provider, {
    value: {
      location: {
        pathname: `/`,
        search: ``,
        hash: ``,
        state: null,
        key: `default`,
        unstable_mask: void 0,
        ...d
      },
      navigationType: `POP`
    }
  }, h) : h;
}

function hne() {
  let e = One(),
    t = Kte(e) ? `${e.status} ${e.statusText}` : e instanceof Error ? e.message : JSON.stringify(e),
    n = e instanceof Error ? e.stack : null,
    r = `rgba(200,200,200, 0.5)`,
    i = {
      padding: `0.5rem`,
      backgroundColor: r
    },
    a = {
      padding: `2px 4px`,
      backgroundColor: r
    },
    o = null;
  return console.error(`Error handled by React Router default ErrorBoundary:`, e), o = React.createElement(React.Fragment, null, React.createElement(`p`, null, `💿 Hey developer 👋`), React.createElement(`p`, null, `You can provide a way better UX than this when your app throws errors by providing your own `, React.createElement(`code`, {
    style: a
  }, `ErrorBoundary`), ` or`, ` `, React.createElement(`code`, {
    style: a
  }, `errorElement`), ` prop on your route.`)), React.createElement(React.Fragment, null, React.createElement(`h2`, null, `Unexpected Application Error!`), React.createElement(`h3`, {
    style: {
      fontStyle: `italic`
    }
  }, t), n ? React.createElement(`pre`, {
    style: i
  }, n) : null, o);
}

var gne = React.createElement(hne, null);
var _ne = class extends React.Component {
  constructor(e) {
    super(e), this.state = {
      location: e.location,
      revalidation: e.revalidation,
      error: e.error
    };
  }
  static getDerivedStateFromError(e) {
    return {
      error: e
    };
  }
  static getDerivedStateFromProps(e, t) {
    return t.location !== e.location || t.revalidation !== `idle` && e.revalidation === `idle` ? {
      error: e.error,
      location: e.location,
      revalidation: e.revalidation
    } : {
      error: e.error === void 0 ? t.error : e.error,
      location: t.location,
      revalidation: e.revalidation || t.revalidation
    };
  }
  componentDidCatch(e, t) {
    this.props.onError ? this.props.onError(e, t) : console.error(`React Router caught the following error during render`, e);
  }
  render() {
    let e = this.state.error;
    if (this.context && typeof e == `object` && e && `digest` in e && typeof e.digest == `string`) {
      let t = sne(e.digest);
      t && (e = t);
    }
    let t = e === void 0 ? this.props.children : React.createElement(Qm.Provider, {
      value: this.props.routeContext
    }, React.createElement(nne.Provider, {
      value: e,
      children: this.props.component
    }));
    return this.context ? React.createElement(yne, {
      error: e
    }, t) : t;
  }
};
_ne.contextType = Qte;
var vne = new WeakMap();
function yne({
  children: e,
  error: t
}) {
  let {
    basename: n
  } = React.useContext(Xm);
  if (typeof t == `object` && t && `digest` in t && typeof t.digest == `string`) {
    let e = one(t.digest);
    if (e) {
      let r = vne.get(t);
      if (r) throw r;
      let i = Yte(e.location, n);
      if (Jte && !vne.get(t)) {
        if (i.isExternal || e.reloadDocument) window.location.href = i.absoluteURL || i.to;else {
          let n = Promise.resolve().then(() => window.__reactRouterDataRouter.navigate(i.to, {
            replace: e.replace
          }));
          throw vne.set(t, n), n;
        }
      }
      return React.createElement(`meta`, {
        httpEquiv: `refresh`,
        content: `0;url=${i.absoluteURL || i.to}`
      });
    }
  }
  return e;
}

function bne({
  routeContext: e,
  match: t,
  children: n
}) {
  let r = React.useContext(Jm);
  return r && r.static && r.staticContext && (t.route.errorElement || t.route.ErrorBoundary) && (r.staticContext._deepestRenderedBoundaryId = t.route.id), React.createElement(Qm.Provider, {
    value: e
  }, n);
}

function xne(e, t = [], n) {
  let r = n?.state;
  if (e == null) {
    if (!r) return null;
    if (r.errors) e = r.matches;else if (t.length === 0 && !r.initialized && r.matches.length > 0) e = r.matches;else return null;
  }
  let i = e,
    a = r?.errors;
  if (a != null) {
    let e = i.findIndex(e => e.route.id && a?.[e.route.id] !== void 0);
    Vm(e >= 0, `Could not find a matching route for errors on route IDs: ${Object.keys(a).join(`,`)}`), i = i.slice(0, Math.min(i.length, e + 1));
  }
  let o = false,
    s = -1;
  if (n && r) {
    o = r.renderFallback;
    for (let e = 0; e < i.length; e++) {
      let t = i[e];
      if ((t.route.HydrateFallback || t.route.hydrateFallbackElement) && (s = e), t.route.id) {
        let {
            loaderData: e,
            errors: a
          } = r,
          c = t.route.loader && !e.hasOwnProperty(t.route.id) && (!a || a[t.route.id] === void 0);
        if (t.route.lazy || c) {
          n.isStatic && (o = true), i = s >= 0 ? i.slice(0, s + 1) : [i[0]];
          break;
        }
      }
    }
  }
  let c = n?.onError,
    l = r && c ? (e, t) => {
      c(e, {
        location: r.location,
        params: r.matches?.[0]?.params ?? {},
        unstable_pattern: qte(r.matches),
        errorInfo: t
      });
    } : void 0;
  return i.reduceRight((e, n, c) => {
    let u,
      d = false,
      f = null,
      p = null;
    r && (u = a && n.route.id ? a[n.route.id] : void 0, f = n.route.errorElement || gne, o && (s < 0 && c === 0 ? (jne(`route-fallback`, false, "No `HydrateFallback` element provided to render during initial hydration"), d = true, p = null) : s === c && (d = true, p = n.route.hydrateFallbackElement || null)));
    let m = t.concat(i.slice(0, c + 1)),
      h = () => {
        let t;
        return t = u ? f : d ? p : n.route.Component ? React.createElement(n.route.Component, null) : n.route.element ? n.route.element : e, React.createElement(bne, {
          match: n,
          routeContext: {
            outlet: e,
            matches: m,
            isDataRoute: r != null
          },
          children: t
        });
      };
    return r && (n.route.ErrorBoundary || n.route.errorElement || c === 0) ? React.createElement(_ne, {
      location: r.location,
      revalidation: r.revalidation,
      component: f,
      error: u,
      children: h(),
      routeContext: {
        outlet: null,
        matches: m,
        isDataRoute: true
      },
      onError: l
    }) : h();
  }, null);
}

function Sne(e) {
  return `${e} must be used within a data router.  See https://reactrouter.com/en/main/routers/picking-a-router.`;
}

function Cne(e) {
  let t = React.useContext(Jm);
  return Vm(t, Sne(e)), t;
}

function wne(e) {
  let t = React.useContext(Ym);
  return Vm(t, Sne(e)), t;
}

function Tne(e) {
  let t = React.useContext(Qm);
  return Vm(t, Sne(e)), t;
}

function Ene(e) {
  let t = Tne(e),
    n = t.matches[t.matches.length - 1];
  return Vm(n.route.id, `${e} can only be used on routes that contain a unique "id"`), n.route.id;
}

function Dne() {
  return Ene(`useRouteId`);
}

function One() {
  let e = React.useContext(nne),
    t = wne(`useRouteError`),
    n = Ene(`useRouteError`);
  return e === void 0 ? t.errors?.[n] : e;
}

function kne() {
  let {
      router: e
    } = Cne(`useNavigate`),
    t = Ene(`useNavigate`),
    n = React.useRef(false);
  return une(() => {
    n.current = true;
  }), React.useCallback(async (r, i = {}) => {
    Hm(n.current, lne), n.current && (typeof r == `number` ? await e.navigate(r) : await e.navigate(r, {
      fromRouteId: t,
      ...i
    }));
  }, [e, t]);
}

var Ane = {};
function jne(e, t, n) {
  !t && !Ane[e] && (Ane[e] = true, Hm(false, n));
}

React.memo(Mne);
function Mne({
  routes: e,
  future: t,
  state: n,
  isStatic: r,
  onError: i
}) {
  return mne(e, void 0, {
    state: n,
    isStatic: r,
    onError: i,
    future: t
  });
}

function Route(e) {
  Vm(false, `A <Route> is only ever to be used as the child of <Routes> element, never rendered directly. Please wrap your <Route> in a <Routes>.`);
}

function Nne({
  basename: e = `/`,
  children: t = null,
  location: n,
  navigationType: r = `POP`,
  navigator: i,
  static: a = false,
  unstable_useTransitions: o
}) {
  Vm(!$m(), `You cannot render a <Router> inside another <Router>. You should never have more than one in your app.`);
  let s = e.replace(/^\/*/, `/`),
    c = React.useMemo(() => ({
      basename: s,
      navigator: i,
      static: a,
      unstable_useTransitions: o,
      future: {}
    }), [s, i, a, o]);
  typeof n == `string` && (n = Wm(n));
  let {
      pathname: l = `/`,
      search: u = ``,
      hash: d = ``,
      state: f = null,
      key: p = `default`,
      unstable_mask: m
    } = n,
    h = React.useMemo(() => {
      let e = Km(l, s);
      return e == null ? null : {
        location: {
          pathname: e,
          search: u,
          hash: d,
          state: f,
          key: p,
          unstable_mask: m
        },
        navigationType: r
      };
    }, [s, l, u, d, f, p, r, m]);
  return Hm(h != null, `<Router basename="${s}"> is not able to match the URL "${l}${u}${d}" because it does not start with the basename, so the <Router> won't render anything.`), h == null ? null : React.createElement(Xm.Provider, {
    value: c
  }, React.createElement(Zm.Provider, {
    children: t,
    value: h
  }));
}

function Routes({
  children: e,
  location: t
}) {
  return pne(Fne(e), t);
}

React.Component;
function Fne(e, t = []) {
  let n = [];
  return React.Children.forEach(e, (e, r) => {
    if (!React.isValidElement(e)) return;
    let i = [...t, r];
    if (e.type === React.Fragment) {
      n.push.apply(n, Fne(e.props.children, i));
      return;
    }
    Vm(e.type === Route, `[${typeof e.type == `string` ? e.type : e.type.name}] is not a <Route> component. All component children of <Routes> must be a <Route> or <React.Fragment>`), Vm(!e.props.index || !e.props.children, `An index route cannot have child routes.`);
    let a = {
      id: e.props.id || i.join(`-`),
      caseSensitive: e.props.caseSensitive,
      element: e.props.element,
      Component: e.props.Component,
      index: e.props.index,
      path: e.props.path,
      middleware: e.props.middleware,
      loader: e.props.loader,
      action: e.props.action,
      hydrateFallbackElement: e.props.hydrateFallbackElement,
      HydrateFallback: e.props.HydrateFallback,
      errorElement: e.props.errorElement,
      ErrorBoundary: e.props.ErrorBoundary,
      hasErrorBoundary: e.props.hasErrorBoundary === true || e.props.ErrorBoundary != null || e.props.errorElement != null,
      shouldRevalidate: e.props.shouldRevalidate,
      handle: e.props.handle,
      lazy: e.props.lazy
    };
    e.props.children && (a.children = Fne(e.props.children, i)), n.push(a);
  }), n;
}

var rh = `get`;
var ih = `application/x-www-form-urlencoded`;
function ah(e) {
  return typeof HTMLElement < `u` && e instanceof HTMLElement;
}

function Ine(e) {
  return ah(e) && e.tagName.toLowerCase() === `button`;
}

function Lne(e) {
  return ah(e) && e.tagName.toLowerCase() === `form`;
}

function Rne(e) {
  return ah(e) && e.tagName.toLowerCase() === `input`;
}

function zne(e) {
  return !!(e.metaKey || e.altKey || e.ctrlKey || e.shiftKey);
}

function Bne(e, t) {
  return e.button === 0 && (!t || t === `_self`) && !zne(e);
}

var oh = null;
function Vne() {
  if (oh === null) try {
    new FormData(document.createElement(`form`), 0), oh = false;
  } catch {
    oh = true;
  }
  return oh;
}

var Hne = new Set([`application/x-www-form-urlencoded`, `multipart/form-data`, `text/plain`]);
function Une(e) {
  return e != null && !Hne.has(e) ? (Hm(false, `"${e}" is not a valid \`encType\` for \`<Form>\`/\`<fetcher.Form>\` and will default to "${ih}"`), null) : e;
}

function Wne(e, t) {
  let n, r, i, a, o;
  if (Lne(e)) {
    let o = e.getAttribute(`action`);
    r = o ? Km(o, t) : null, n = e.getAttribute(`method`) || rh, i = Une(e.getAttribute(`enctype`)) || ih, a = new FormData(e);
  } else if (Ine(e) || Rne(e) && (e.type === `submit` || e.type === `image`)) {
    let o = e.form;
    if (o == null) throw Error(`Cannot submit a <button> or <input type="submit"> without a <form>`);
    let s = e.getAttribute(`formaction`) || o.getAttribute(`action`);
    if (r = s ? Km(s, t) : null, n = e.getAttribute(`formmethod`) || o.getAttribute(`method`) || rh, i = Une(e.getAttribute(`formenctype`)) || Une(o.getAttribute(`enctype`)) || ih, a = new FormData(o, e), !Vne()) {
      let {
        name: t,
        type: n,
        value: r
      } = e;
      if (n === `image`) {
        let e = t ? `${t}.` : ``;
        a.append(`${e}x`, `0`), a.append(`${e}y`, `0`);
      } else t && a.append(t, r);
    }
  } else if (ah(e)) throw Error(`Cannot submit element that is not <form>, <button>, or <input type="submit|image">`);else n = rh, r = null, i = ih, o = e;
  return a && i === `text/plain` && (o = a, a = void 0), {
    action: r,
    method: n.toLowerCase(),
    encType: i,
    formData: a,
    body: o
  };
}

Object.getOwnPropertyNames(Object.prototype).sort().join(`\0`);
function Gne(e, t) {
  if (e === false || e == null) throw Error(t);
}

function Kne(e, t, n, r) {
  let i = typeof e == `string` ? new URL(e, typeof window > `u` ? `server://singlefetch/` : window.location.origin) : e;
  return i.pathname = n ? i.pathname.endsWith(`/`) ? `${i.pathname}_.${r}` : `${i.pathname}.${r}` : i.pathname === `/` ? `_root.${r}` : t && Km(i.pathname, t) === `/` ? `${t.replace(/\/$/, ``)}/_root.${r}` : `${i.pathname.replace(/\/$/, ``)}.${r}`, i;
}

async function qne(e, t) {
  if (e.id in t) return t[e.id];
  try {
    let n = await import(e.module);
    return t[e.id] = n, n;
  } catch (t) {
    return console.error(`Error loading route module \`${e.module}\`, reloading page...`), console.error(t), window.__reactRouterContext && window.__reactRouterContext.isSpaMode, window.location.reload(), new Promise(() => {});
  }
}

function Jne(e) {
  return e != null && typeof e.page == `string`;
}

function Yne(e) {
  return e == null ? false : e.href == null ? e.rel === `preload` && typeof e.imageSrcSet == `string` && typeof e.imageSizes == `string` : typeof e.rel == `string` && typeof e.href == `string`;
}

async function Xne(e, t, n) {
  return tre((await Promise.all(e.map(async e => {
    let r = t.routes[e.route.id];
    if (r) {
      let e = await qne(r, n);
      return e.links ? e.links() : [];
    }
    return [];
  }))).flat(1).filter(Yne).filter(e => e.rel === `stylesheet` || e.rel === `preload`).map(e => e.rel === `stylesheet` ? {
    ...e,
    rel: `prefetch`,
    as: `style`
  } : {
    ...e,
    rel: `prefetch`
  }));
}

function Zne(e, t, n, r, i, a) {
  let o = (e, t) => !n[t] || e.route.id !== n[t].route.id,
    s = (e, t) => n[t].pathname !== e.pathname || n[t].route.path?.endsWith(`*`) && n[t].params[`*`] !== e.params[`*`];
  return a === `assets` ? t.filter((e, t) => o(e, t) || s(e, t)) : a === `data` ? t.filter((t, a) => {
    let c = r.routes[t.route.id];
    if (!c || !c.hasLoader) return false;
    if (o(t, a) || s(t, a)) return true;
    if (t.route.shouldRevalidate) {
      let r = t.route.shouldRevalidate({
        currentUrl: new URL(i.pathname + i.search + i.hash, window.origin),
        currentParams: n[0]?.params || {},
        nextUrl: new URL(e, window.origin),
        nextParams: t.params,
        defaultShouldRevalidate: true
      });
      if (typeof r == `boolean`) return r;
    }
    return true;
  }) : [];
}

function Qne(e, t, {
  includeHydrateFallback: n
} = {}) {
  return $ne(e.map(e => {
    let r = t.routes[e.route.id];
    if (!r) return [];
    let i = [r.module];
    return r.clientActionModule && (i = i.concat(r.clientActionModule)), r.clientLoaderModule && (i = i.concat(r.clientLoaderModule)), n && r.hydrateFallbackModule && (i = i.concat(r.hydrateFallbackModule)), r.imports && (i = i.concat(r.imports)), i;
  }).flat(1));
}

function $ne(e) {
  return [...new Set(e)];
}

function ere(e) {
  let t = {},
    n = Object.keys(e).sort();
  for (let r of n) t[r] = e[r];
  return t;
}

function tre(e, t) {
  let n = new Set(),
    r = new Set(t);
  return e.reduce((e, i) => {
    if (t && !Jne(i) && i.as === `script` && i.href && r.has(i.href)) return e;
    let a = JSON.stringify(ere(i));
    return n.has(a) || (n.add(a), e.push({
      key: a,
      link: i
    })), e;
  }, []);
}

function nre() {
  let e = React.useContext(Jm);
  return Gne(e, `You must render this element inside a <DataRouterContext.Provider> element`), e;
}

function rre() {
  let e = React.useContext(Ym);
  return Gne(e, `You must render this element inside a <DataRouterStateContext.Provider> element`), e;
}

var ire = React.createContext(void 0);
ire.displayName = `FrameworkContext`;
function are() {
  let e = React.useContext(ire);
  return Gne(e, `You must render this element inside a <HydratedRouter> element`), e;
}

function ore(e, t) {
  let n = React.useContext(ire),
    [r, i] = React.useState(false),
    [a, o] = React.useState(false),
    {
      onFocus: s,
      onBlur: c,
      onMouseEnter: l,
      onMouseLeave: u,
      onTouchStart: d
    } = t,
    f = React.useRef(null);
  React.useEffect(() => {
    if (e === `render` && o(true), e === `viewport`) {
      let e = new IntersectionObserver(e => {
        e.forEach(e => {
          o(e.isIntersecting);
        });
      }, {
        threshold: .5
      });
      return f.current && e.observe(f.current), () => {
        e.disconnect();
      };
    }
  }, [e]), React.useEffect(() => {
    if (r) {
      let e = setTimeout(() => {
        o(true);
      }, 100);
      return () => {
        clearTimeout(e);
      };
    }
  }, [r]);
  let p = () => {
      i(true);
    },
    m = () => {
      i(false), o(false);
    };
  return n ? e === `intent` ? [a, f, {
    onFocus: sh(s, p),
    onBlur: sh(c, m),
    onMouseEnter: sh(l, p),
    onMouseLeave: sh(u, m),
    onTouchStart: sh(d, p)
  }] : [a, f, {}] : [false, f, {}];
}

function sh(e, t) {
  return n => {
    e && e(n), n.defaultPrevented || t(n);
  };
}

function sre({
  page: e,
  ...t
}) {
  let {
      router: n
    } = nre(),
    r = React.useMemo(() => vte(n.routes, e, n.basename), [n.routes, e, n.basename]);
  return r ? React.createElement(lre, {
    page: e,
    matches: r,
    ...t
  }) : null;
}

function cre(e) {
  let {
      manifest: t,
      routeModules: n
    } = are(),
    [r, i] = React.useState([]);
  return React.useEffect(() => {
    let r = false;
    return Xne(e, t, n).then(e => {
      r || i(e);
    }), () => {
      r = true;
    };
  }, [e, t, n]), r;
}

function lre({
  page: e,
  matches: t,
  ...n
}) {
  let r = eh(),
    {
      future: i,
      manifest: a,
      routeModules: o
    } = are(),
    {
      basename: s
    } = nre(),
    {
      loaderData: c,
      matches: l
    } = rre(),
    u = React.useMemo(() => Zne(e, t, l, a, r, `data`), [e, t, l, a, r]),
    d = React.useMemo(() => Zne(e, t, l, a, r, `assets`), [e, t, l, a, r]),
    f = React.useMemo(() => {
      if (e === r.pathname + r.search + r.hash) return [];
      let n = new Set(),
        l = false;
      if (t.forEach(e => {
        let t = a.routes[e.route.id];
        t && t.hasLoader && (!u.some(t => t.route.id === e.route.id) && e.route.id in c && o[e.route.id]?.shouldRevalidate || t.hasClientLoader ? l = true : n.add(e.route.id));
      }), n.size === 0) return [];
      let d = Kne(e, s, i.unstable_trailingSlashAwareDataRequests, `data`);
      return l && n.size > 0 && d.searchParams.set(`_routes`, t.filter(e => n.has(e.route.id)).map(e => e.route.id).join(`,`)), [d.pathname + d.search];
    }, [s, i.unstable_trailingSlashAwareDataRequests, c, r, a, u, t, e, o]),
    p = React.useMemo(() => Qne(d, a), [d, a]),
    m = cre(d);
  return React.createElement(React.Fragment, null, f.map(e => React.createElement(`link`, {
    key: e,
    rel: `prefetch`,
    as: `fetch`,
    href: e,
    ...n
  })), p.map(e => React.createElement(`link`, {
    key: e,
    rel: `modulepreload`,
    href: e,
    ...n
  })), m.map(({
    key: e,
    link: t
  }) => React.createElement(`link`, {
    key: e,
    nonce: n.nonce,
    ...t,
    crossOrigin: t.crossOrigin ?? n.crossOrigin
  })));
}

function ure(...e) {
  return t => {
    e.forEach(e => {
      typeof e == `function` ? e(t) : e != null && (e.current = t);
    });
  };
}

React.Component;
var dre = typeof window < `u` && window.document !== void 0 && window.document.createElement !== void 0;
try {
  dre && (window.__reactRouterVersion = `7.13.1`);
} catch {}
function HashRouter({
  basename: e,
  children: t,
  unstable_useTransitions: n,
  window: r
}) {
  let i = React.useRef();
  i.current ??= createHashHistory({
    window: r,
    v5Compat: true
  });
  let a = i.current,
    [o, s] = React.useState({
      action: a.action,
      location: a.location
    }),
    c = React.useCallback(e => {
      n === false ? s(e) : React.startTransition(() => s(e));
    }, [n]);
  return React.useLayoutEffect(() => a.listen(c), [a, c]), React.createElement(Nne, {
    basename: e,
    children: t,
    location: o.location,
    navigationType: o.action,
    navigator: a,
    unstable_useTransitions: n
  });
}

var pre = /^(?:[a-z][a-z0-9+.-]*:|\/\/)/i;
var mre = React.forwardRef(function ({
  onClick: e,
  discover: t = `render`,
  prefetch: n = `none`,
  relative: r,
  reloadDocument: i,
  replace: a,
  unstable_mask: o,
  state: s,
  target: c,
  to: l,
  preventScrollReset: u,
  viewTransition: d,
  unstable_defaultShouldRevalidate: f,
  ...p
}, m) {
  let {
      basename: h,
      navigator: g,
      unstable_useTransitions: _
    } = React.useContext(Xm),
    v = typeof l == `string` && pre.test(l),
    y = Yte(l, h);
  l = y.to;
  let b = cne(l, {
      relative: r
    }),
    x = eh(),
    S = null;
  if (o) {
    let e = Vte(o, [], x.unstable_mask ? x.unstable_mask.pathname : `/`, true);
    h !== `/` && (e.pathname = e.pathname === `/` ? h : qm([h, e.pathname])), S = g.createHref(e);
  }
  let [C, w, T] = ore(n, p),
    E = yre(l, {
      replace: a,
      unstable_mask: o,
      state: s,
      target: c,
      preventScrollReset: u,
      relative: r,
      viewTransition: d,
      unstable_defaultShouldRevalidate: f,
      unstable_useTransitions: _
    });
  function D(t) {
    e && e(t), t.defaultPrevented || E(t);
  }
  let O = !(y.isExternal || i),
    k = React.createElement(`a`, {
      ...p,
      ...T,
      href: (O ? S : void 0) || y.absoluteURL || b,
      onClick: O ? D : e,
      ref: ure(m, w),
      target: c,
      "data-discover": !v && t === `render` ? `true` : void 0
    });
  return C && !v ? React.createElement(React.Fragment, null, k, React.createElement(sre, {
    page: b
  })) : k;
});
mre.displayName = `Link`;
var hre = React.forwardRef(function ({
  "aria-current": e = `page`,
  caseSensitive: t = false,
  className: n = ``,
  end: r = false,
  style: i,
  to: a,
  viewTransition: o,
  children: s,
  ...c
}, l) {
  let u = th(a, {
      relative: c.relative
    }),
    d = eh(),
    f = React.useContext(Ym),
    {
      navigator: p,
      basename: m
    } = React.useContext(Xm),
    h = f != null && wre(u) && o === true,
    g = p.encodeLocation ? p.encodeLocation(u).pathname : u.pathname,
    _ = d.pathname,
    v = f && f.navigation && f.navigation.location ? f.navigation.location.pathname : null;
  t || (_ = _.toLowerCase(), v = v ? v.toLowerCase() : null, g = g.toLowerCase()), v && m && (v = Km(v, m) || v);
  let y = g !== `/` && g.endsWith(`/`) ? g.length - 1 : g.length,
    b = _ === g || !r && _.startsWith(g) && _.charAt(y) === `/`,
    x = v != null && (v === g || !r && v.startsWith(g) && v.charAt(g.length) === `/`),
    S = {
      isActive: b,
      isPending: x,
      isTransitioning: h
    },
    C = b ? e : void 0,
    w;
  w = typeof n == `function` ? n(S) : [n, b ? `active` : null, x ? `pending` : null, h ? `transitioning` : null].filter(Boolean).join(` `);
  let T = typeof i == `function` ? i(S) : i;
  return React.createElement(mre, {
    ...c,
    "aria-current": C,
    className: w,
    ref: l,
    style: T,
    to: a,
    viewTransition: o
  }, typeof s == `function` ? s(S) : s);
});
hre.displayName = `NavLink`;
var gre = React.forwardRef(({
  discover: e = `render`,
  fetcherKey: t,
  navigate: n,
  reloadDocument: r,
  replace: i,
  state: a,
  method: o = rh,
  action: s,
  onSubmit: c,
  relative: l,
  preventScrollReset: u,
  viewTransition: d,
  unstable_defaultShouldRevalidate: f,
  ...p
}, m) => {
  let {
      unstable_useTransitions: h
    } = React.useContext(Xm),
    g = Sre(),
    _ = Cre(s, {
      relative: l
    }),
    v = o.toLowerCase() === `get` ? `get` : `post`,
    y = typeof s == `string` && pre.test(s);
  return React.createElement(`form`, {
    ref: m,
    method: v,
    action: _,
    onSubmit: r ? c : e => {
      if (c && c(e), e.defaultPrevented) return;
      e.preventDefault();
      let r = e.nativeEvent.submitter,
        s = r?.getAttribute(`formmethod`) || o,
        p = () => g(r || e.currentTarget, {
          fetcherKey: t,
          method: s,
          navigate: n,
          replace: i,
          state: a,
          relative: l,
          preventScrollReset: u,
          viewTransition: d,
          unstable_defaultShouldRevalidate: f
        });
      h && n !== false ? React.startTransition(() => p()) : p();
    },
    ...p,
    "data-discover": !y && e === `render` ? `true` : void 0
  });
});
gre.displayName = `Form`;
function _re(e) {
  return `${e} must be used within a data router.  See https://reactrouter.com/en/main/routers/picking-a-router.`;
}

function vre(e) {
  let t = React.useContext(Jm);
  return Vm(t, _re(e)), t;
}

function yre(e, {
  target: t,
  replace: n,
  unstable_mask: r,
  state: i,
  preventScrollReset: a,
  relative: o,
  viewTransition: s,
  unstable_defaultShouldRevalidate: c,
  unstable_useTransitions: l
} = {}) {
  let u = dne(),
    d = eh(),
    f = th(e, {
      relative: o
    });
  return React.useCallback(p => {
    if (Bne(p, t)) {
      p.preventDefault();
      let t = n === void 0 ? Um(d) === Um(f) : n,
        m = () => u(e, {
          replace: t,
          unstable_mask: r,
          state: i,
          preventScrollReset: a,
          relative: o,
          viewTransition: s,
          unstable_defaultShouldRevalidate: c
        });
      l ? React.startTransition(() => m()) : m();
    }
  }, [d, u, f, n, r, i, t, e, a, o, s, c, l]);
}

var bre = 0;
var xre = () => `__${String(++bre)}__`;
function Sre() {
  let {
      router: e
    } = vre(`useSubmit`),
    {
      basename: t
    } = React.useContext(Xm),
    n = Dne(),
    r = e.fetch,
    i = e.navigate;
  return React.useCallback(async (e, a = {}) => {
    let {
      action: o,
      method: s,
      encType: c,
      formData: l,
      body: u
    } = Wne(e, t);
    if (a.navigate === false) {
      let e = a.fetcherKey || xre();
      await r(e, n, a.action || o, {
        unstable_defaultShouldRevalidate: a.unstable_defaultShouldRevalidate,
        preventScrollReset: a.preventScrollReset,
        formData: l,
        body: u,
        formMethod: a.method || s,
        formEncType: a.encType || c,
        flushSync: a.flushSync
      });
    } else await i(a.action || o, {
      unstable_defaultShouldRevalidate: a.unstable_defaultShouldRevalidate,
      preventScrollReset: a.preventScrollReset,
      formData: l,
      body: u,
      formMethod: a.method || s,
      formEncType: a.encType || c,
      replace: a.replace,
      state: a.state,
      fromRouteId: n,
      flushSync: a.flushSync,
      viewTransition: a.viewTransition
    });
  }, [r, i, t, n]);
}

function Cre(e, {
  relative: t
} = {}) {
  let {
      basename: n
    } = React.useContext(Xm),
    r = React.useContext(Qm);
  Vm(r, `useFormAction must be used inside a RouteContext`);
  let [i] = r.matches.slice(-1),
    a = {
      ...th(e || `.`, {
        relative: t
      })
    },
    o = eh();
  if (e == null) {
    a.search = o.search;
    let e = new URLSearchParams(a.search),
      t = e.getAll(`index`);
    if (t.some(e => e === ``)) {
      e.delete(`index`), t.filter(e => e).forEach(t => e.append(`index`, t));
      let n = e.toString();
      a.search = n ? `?${n}` : ``;
    }
  }
  return (!e || e === `.`) && i.route.index && (a.search = a.search ? a.search.replace(/^\?/, `?index&`) : `?index`), n !== `/` && (a.pathname = a.pathname === `/` ? n : qm([n, a.pathname])), Um(a);
}

function wre(e, {
  relative: t
} = {}) {
  let n = React.useContext($te);
  Vm(n != null, "`useViewTransitionState` must be used within `react-router-dom`'s `RouterProvider`.  Did you accidentally import `RouterProvider` from `react-router`?");
  let {
      basename: r
    } = vre(`useViewTransitionState`),
    i = th(e, {
      relative: t
    });
  if (!n.isTransitioning) return false;
  let a = Km(n.currentLocation.pathname, r) || n.currentLocation.pathname,
    o = Km(n.nextLocation.pathname, r) || n.nextLocation.pathname;
  return Gm(i.pathname, o) != null || Gm(i.pathname, a) != null;
}

var Tre = {};
function ch(e, t) {
  let n = React.useRef(Tre);
  return n.current === Tre && (n.current = e(t)), n;
}

var Ere = [];
var Dre = void 0;
function Ore() {
  return Dre;
}

function kre(e) {
  Ere.push(e);
}

function lh(e) {
  let t = (t, n) => {
    let r = ch(jre).current,
      i;
    try {
      Dre = r;
      for (let e of Ere) e.before(r);
      i = e(t, n);
      for (let e of Ere) e.after(r);
      r.didInitialize = true;
    } finally {
      Dre = void 0;
    }
    return i;
  };
  return t.displayName = e.displayName || e.name, t;
}

function Are(e) {
  return React.forwardRef(lh(e));
}

function jre() {
  return {
    didInitialize: false
  };
}

function uh() {}

var dh = Object.freeze([]);
var fh = Object.freeze({});
var ph = typeof document < `u` ? React.useLayoutEffect : () => {};
function Mre(e, t) {
  return function (n, ...r) {
    let i = new URL(e);
    return i.searchParams.set(`code`, n.toString()), r.forEach(e => i.searchParams.append(`args[]`, e)), `${t} error #${n}; visit ${i} for the full message.`;
  };
}

var mh = Mre(`https://base-ui.com/production-error`, `Base UI`);
var RouterContext = React.createContext(void 0);
function hh(e) {
  let t = React.useContext(RouterContext);
  if (t === void 0 && !e) throw Error(mh(72));
  return t;
}

function Pre(e) {
  React.useEffect(e, dh);
}

var gh = 0;
var _h = class e {
  static create() {
    return new e();
  }
  currentId = gh;
  start(e, t) {
    this.clear(), this.currentId = setTimeout(() => {
      this.currentId = gh, t();
    }, e);
  }
  isStarted() {
    return this.currentId !== gh;
  }
  clear = () => {
    this.currentId !== gh && (clearTimeout(this.currentId), this.currentId = gh);
  };
  disposeEffect = () => this.clear;
};
function vh() {
  let e = ch(_h.create).current;
  return Pre(e.disposeEffect), e;
}

function Fre() {
  return typeof navigator > `u` ? {
    userAgent: ``,
    platform: ``,
    maxTouchPoints: 0
  } : {
    userAgent: navigator.userAgent,
    platform: navigator.platform ?? ``,
    maxTouchPoints: navigator.maxTouchPoints ?? 0
  };
}

var {
  userAgent: Ire,
  platform: Lre,
  maxTouchPoints: Rre
} = Fre();
var yh = Ire.toLowerCase();
var bh = Lre.toLowerCase();
var xh = /^i(os$|p)/.test(bh) || bh === `macintel` && Rre > 1;
var zre = `android`;
var Sh = bh === zre || yh.includes(zre);
var Bre = !xh && bh.startsWith(`mac`);
bh.startsWith(`win`), !Sh && /^(linux|chrome os)/.test(bh);
var Vre = Bre || xh;
var Ch = typeof CSS < `u` && !!CSS.supports?.(`-webkit-backdrop-filter:none`);
var Hre = !Ch && yh.includes(`firefox`);
!Ch && yh.includes(`chrom`);
var Ure = Vre;
var Wre = /jsdom|happydom/.test(yh);
function wh(e) {
  e.preventDefault(), e.stopPropagation();
}

function Gre(e) {
  return `nativeEvent` in e;
}

function Th(e) {
  return e.pointerType === `` && e.isTrusted ? true : Sh && e.pointerType ? e.type === `click` && e.buttons === 1 : e.detail === 0 && !e.pointerType;
}

function Kre(e) {
  return Wre ? false : !Sh && e.width === 0 && e.height === 0 || Sh && e.width === 1 && e.height === 1 && e.pressure === 0 && e.detail === 0 && e.pointerType === `mouse` || e.width < 1 && e.height < 1 && e.pressure === 0 && e.detail === 0 && e.pointerType === `touch`;
}

function Eh(e, t) {
  let n = [`mouse`, `pen`];
  return t || n.push(``, void 0), n.includes(e);
}

function qre(e) {
  let t = e.type;
  return t === `click` || t === `mousedown` || t === `keydown` || t === `keyup`;
}

var Dh = toESModule(cte(), 1);
var ReactDOMClient = ute();
function Oh() {
  return typeof window < `u`;
}

function kh(e) {
  return Yre(e) ? (e.nodeName || ``).toLowerCase() : `#document`;
}

function Ah(e) {
  var t;
  return (e == null || (t = e.ownerDocument) == null ? void 0 : t.defaultView) || window;
}

function jh(e) {
  return ((Yre(e) ? e.ownerDocument : e.document) || window.document)?.documentElement;
}

function Yre(e) {
  return Oh() ? e instanceof Node || e instanceof Ah(e).Node : false;
}

function Mh(e) {
  return Oh() ? e instanceof Element || e instanceof Ah(e).Element : false;
}

function Nh(e) {
  return Oh() ? e instanceof HTMLElement || e instanceof Ah(e).HTMLElement : false;
}

function Ph(e) {
  return !Oh() || typeof ShadowRoot > `u` ? false : e instanceof ShadowRoot || e instanceof Ah(e).ShadowRoot;
}

function Fh(e) {
  let {
    overflow: t,
    overflowX: n,
    overflowY: r,
    display: i
  } = zh(e);
  return /auto|scroll|overlay|hidden|clip/.test(t + r + n) && i !== `inline` && i !== `contents`;
}

function Xre(e) {
  return /^(table|td|th)$/.test(kh(e));
}

function Ih(e) {
  try {
    if (e.matches(`:popover-open`)) return true;
  } catch {}
  try {
    return e.matches(`:modal`);
  } catch {
    return false;
  }
}

var Zre = /transform|translate|scale|rotate|perspective|filter/;
var Qre = /paint|layout|strict|content/;
var Lh = e => !!e && e !== `none`;
var $re;
function eie(e) {
  let t = Mh(e) ? zh(e) : e;
  return Lh(t.transform) || Lh(t.translate) || Lh(t.scale) || Lh(t.rotate) || Lh(t.perspective) || !nie() && (Lh(t.backdropFilter) || Lh(t.filter)) || Zre.test(t.willChange || ``) || Qre.test(t.contain || ``);
}

function tie(e) {
  let t = Vh(e);
  for (; Nh(t) && !Rh(t);) {
    if (eie(t)) return t;
    if (Ih(t)) return null;
    t = Vh(t);
  }
  return null;
}

function nie() {
  return $re ??= typeof CSS < `u` && CSS.supports && CSS.supports(`-webkit-backdrop-filter`, `none`), $re;
}

function Rh(e) {
  return /^(html|body|#document)$/.test(kh(e));
}

function zh(e) {
  return Ah(e).getComputedStyle(e);
}

function Bh(e) {
  return Mh(e) ? {
    scrollLeft: e.scrollLeft,
    scrollTop: e.scrollTop
  } : {
    scrollLeft: e.scrollX,
    scrollTop: e.scrollY
  };
}

function Vh(e) {
  if (kh(e) === `html`) return e;
  let t = e.assignedSlot || e.parentNode || Ph(e) && e.host || jh(e);
  return Ph(t) ? t.host : t;
}

function rie(e) {
  let t = Vh(e);
  return Rh(t) ? (e.ownerDocument || e).body : Nh(t) && Fh(t) ? t : rie(t);
}

function Hh(e, t, n) {
  t === void 0 && (t = []), n === void 0 && (n = true);
  let r = rie(e),
    i = r === e.ownerDocument?.body,
    a = Ah(r);
  if (i) {
    let e = iie(a);
    return t.concat(a, a.visualViewport || [], Fh(r) ? r : [], e && n ? Hh(e) : []);
  }
  return t.concat(r, Hh(r, [], n));
}

function iie(e) {
  return e.parent && Object.getPrototypeOf(e.parent) ? e.frameElement : null;
}

function Uh(e) {
  let t = e.activeElement;
  for (; t?.shadowRoot?.activeElement != null;) t = t.shadowRoot.activeElement;
  return t;
}

function Wh(e, t) {
  if (!e || !t) return false;
  let n = t.getRootNode?.();
  if (e.contains(t)) return true;
  if (n && Ph(n)) {
    let n = t;
    for (; n;) {
      if (e === n) return true;
      n = n.parentNode || n.host;
    }
  }
  return false;
}

function Gh(e) {
  return `composedPath` in e ? e.composedPath()[0] ?? e.target : e.target;
}

var aie = `data-base-ui-focusable`;
var oie = `input:not([type='hidden']):not([disabled]),[contenteditable]:not([contenteditable='false']),textarea:not([disabled])`;
var sie = `ArrowLeft`;
var cie = `ArrowRight`;
var lie = `ArrowUp`;
var uie = `ArrowDown`;
var die = `data-starting-style`;
var fie = `data-ending-style`;
var pie = {
  [die]: ``
};
var mie = {
  [fie]: ``
};
var Kh = {
  transitionStatus(e) {
    return e === `starting` ? pie : e === `ending` ? mie : null;
  }
};
var hie = `data-open`;
var gie = `data-closed`;
var _ie = `data-anchor-hidden`;
var vie = `data-popup-open`;
var yie = `data-pressed`;
var bie = {
  [vie]: ``
};
var xie = {
  [vie]: ``,
  [yie]: ``
};
var Sie = {
  [hie]: ``
};
var Cie = {
  [gie]: ``
};
var wie = {
  [_ie]: ``
};
var qh = {
  open(e) {
    return e ? bie : null;
  }
};
var Jh = {
  open(e) {
    return e ? xie : null;
  }
};
var Yh = {
  open(e) {
    return e ? Sie : Cie;
  },
  anchorHidden(e) {
    return e ? wie : null;
  }
};
var Tie = {
  ...Yh,
  ...Kh
};
var Eie = `data-trigger-disabled`;
function Xh(e, t) {
  if (!Mh(e)) return false;
  let n = e;
  if (t.hasElement(n)) return !n.hasAttribute(Eie);
  for (let [, e] of t.entries()) if (Wh(e, n)) return !e.hasAttribute(Eie);
  return false;
}

function Die(e, t) {
  if (t == null) return false;
  if (`composedPath` in e) return e.composedPath().includes(t);
  let n = e;
  return n.target != null && t.contains(n.target);
}

function Oie(e) {
  return e.matches(`html,body`);
}

function Zh(e) {
  return Nh(e) && e.matches(`input:not([type='hidden']):not([disabled]),[contenteditable]:not([contenteditable='false']),textarea:not([disabled])`);
}

function kie(e) {
  return e?.closest(`button,a[href],[role="button"],select,[tabindex]:not([tabindex="-1"]),${oie}`) != null;
}

function Aie(e) {
  return e ? e.getAttribute(`role`) === `combobox` && Zh(e) : false;
}

function jie(e) {
  if (!e || Wre) return true;
  try {
    return e.matches(`:focus-visible`);
  } catch {
    return true;
  }
}

function Qh(e) {
  return e ? e.hasAttribute(`data-base-ui-focusable`) ? e : e.querySelector(`[data-base-ui-focusable]`) || e : null;
}

function Mie(e, t) {
  return t != null && !Eh(t) ? 0 : typeof e == `function` ? e() : e;
}

function $h(e, t, n) {
  let r = Mie(e, n);
  return typeof r == `number` ? r : r?.[t];
}

function Nie(e) {
  return typeof e == `function` ? e() : e;
}

function Pie(e, t) {
  return t || e === `click` || e === `mousedown`;
}

function Fie(e) {
  return e?.includes(`mouse`) && e !== `mousedown`;
}

var eg = `none`;
var tg = `trigger-press`;
var ng = `trigger-hover`;
var Iie = `trigger-focus`;
var Lie = `outside-press`;
var rg = `item-press`;
var Rie = `close-press`;
var ig = `input-change`;
var ag = `input-clear`;
var zie = `input-press`;
var og = `focus-out`;
var Bie = `escape-key`;
var Vie = `list-navigation`;
var Hie = `keyboard`;
var Uie = `pointer`;
var sg = `cancel-open`;
var Wie = `sibling-open`;
var Gie = `disabled`;
var cg = `imperative-action`;
var Kie = `window-resize`;
function lg(e, t, n, r) {
  let i = false,
    a = false,
    o = r ?? fh;
  return {
    reason: e,
    event: t ?? new Event(`base-ui`),
    cancel() {
      i = true;
    },
    allowPropagation() {
      a = true;
    },
    get isCanceled() {
      return i;
    },
    get isPropagationAllowed() {
      return a;
    },
    trigger: n,
    ...o
  };
}

function qie(e, t, n) {
  let r = n ?? fh;
  return {
    reason: e,
    event: t ?? new Event(`base-ui`),
    ...r
  };
}

var Jie = createCommonJS(e => {
  var t = Symbol.for(`react.transitional.element`),
    n = Symbol.for(`react.fragment`);
  function r(e, n, r) {
    var i = null;
    if (r !== void 0 && (i = `` + r), n.key !== void 0 && (i = `` + n.key), `key` in n) for (var a in r = {}, n) a !== `key` && (r[a] = n[a]);else r = n;
    return n = r.ref, {
      $$typeof: t,
      type: e,
      key: i,
      ref: n === void 0 ? null : n,
      props: r
    };
  }
  e.Fragment = n, e.jsx = r, e.jsxs = r;
});
var requireJsxRuntime = createCommonJS((e, t) => {
  t.exports = Jie();
});
var jsxRuntime = requireJsxRuntime();

export { $h, Ah, Aie, Are, Bh, Bie, Bre, Ch, Dh, Die, Eh, Eie, Fh, Fie, Gh, Gie, Gre, HashRouter, Hh, Hie, Hm, Hre, Ih, Iie, Jh, Kh, Kie, Kre, Lie, Mh, Nh, Nie, Oie, Ore, Ph, Pie, Pre, Qh, ReactDOMClient, Rh, Rie, Route, RouterContext, Routes, Sh, Th, Tie, Uh, Uie, Um, Ure, Vh, Vie, Wh, Wie, Wm, Wre, Xh, Xre, Yh, Yre, Zh, _h, ag, aie, cg, ch, cie, dh, die, eg, eie, fh, gte, hh, hte, ig, iie, jh, jie, jsxRuntime, kh, kie, kre, lg, lh, lie, mh, ng, nie, og, ph, qh, qie, qre, requireJsxRuntime, rg, sg, sie, tg, tie, uh, uie, vh, wh, xh, zh, zie };
