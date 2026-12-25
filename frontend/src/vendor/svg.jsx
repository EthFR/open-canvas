import { By, Cde, Cme, Eme, F1, Gy, Hy, I1, IOe, Jke, Jy, Ky, Lke, M1, MOe, N1, OOe, Oke, P1, Qke, SOe, Ske, Sme, Tde, UOe, Uy, Wke, _ke, _me, a1, bde, cke, createCommonJS, cv, dAe, defineExports, ike, j1, jme, lAe, lme, o1, ov, pme, qOe, rke, sme, sv, tke, toESModule, wde, wme, zy } from "../runtime.js";

var gAe = defineExports({
  description: () => vAe,
  fn: () => yAe,
  name: () => _Ae
});
var _Ae = `removeEmptyText`;
var vAe = `removes empty <text> elements`;
var yAe = (e, t) => {
  let {
    text: n = true,
    tspan: r = true,
    tref: i = true
  } = t;
  return {
    element: {
      enter: (e, t) => {
        n && e.name === `text` && e.children.length === 0 && M1(e, t), r && e.name === `tspan` && e.children.length === 0 && M1(e, t), i && e.name === `tref` && e.attributes[`xlink:href`] == null && M1(e, t);
      }
    }
  };
};
var bAe = defineExports({
  description: () => SAe,
  fn: () => wAe,
  name: () => xAe
});
var xAe = `convertShapeToPath`;
var SAe = `converts basic shapes to more compact path form`;
var CAe = /[-+]?(?:\d*\.\d+|\d+\.?)(?:[eE][-+]?\d+)?/g;
var wAe = (e, t) => {
  let {
    convertArcs: n = false,
    floatPrecision: r
  } = t;
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `rect` && e.attributes.width != null && e.attributes.height != null && e.attributes.rx == null && e.attributes.ry == null) {
          let t = Number(e.attributes.x || `0`),
            n = Number(e.attributes.y || `0`),
            i = Number(e.attributes.width),
            a = Number(e.attributes.height);
          if (Number.isNaN(t - n + i - a)) return;
          let o = [{
            command: `M`,
            args: [t, n]
          }, {
            command: `H`,
            args: [t + i]
          }, {
            command: `V`,
            args: [n + a]
          }, {
            command: `H`,
            args: [t]
          }, {
            command: `z`,
            args: []
          }];
          e.name = `path`, e.attributes.d = Jy({
            pathData: o,
            precision: r
          }), delete e.attributes.x, delete e.attributes.y, delete e.attributes.width, delete e.attributes.height;
        }
        if (e.name === `line`) {
          let t = Number(e.attributes.x1 || `0`),
            n = Number(e.attributes.y1 || `0`),
            i = Number(e.attributes.x2 || `0`),
            a = Number(e.attributes.y2 || `0`);
          if (Number.isNaN(t - n + i - a)) return;
          let o = [{
            command: `M`,
            args: [t, n]
          }, {
            command: `L`,
            args: [i, a]
          }];
          e.name = `path`, e.attributes.d = Jy({
            pathData: o,
            precision: r
          }), delete e.attributes.x1, delete e.attributes.y1, delete e.attributes.x2, delete e.attributes.y2;
        }
        if ((e.name === `polyline` || e.name === `polygon`) && e.attributes.points != null) {
          let n = (e.attributes.points.match(CAe) || []).map(Number);
          if (n.length < 4) {
            M1(e, t);
            return;
          }
          let i = [];
          for (let e = 0; e < n.length; e += 2) i.push({
            command: e === 0 ? `M` : `L`,
            args: n.slice(e, e + 2)
          });
          e.name === `polygon` && i.push({
            command: `z`,
            args: []
          }), e.name = `path`, e.attributes.d = Jy({
            pathData: i,
            precision: r
          }), delete e.attributes.points;
        }
        if (e.name === `circle` && n) {
          let t = Number(e.attributes.cx || `0`),
            n = Number(e.attributes.cy || `0`),
            i = Number(e.attributes.r || `0`);
          if (Number.isNaN(t - n + i)) return;
          let a = [{
            command: `M`,
            args: [t, n - i]
          }, {
            command: `A`,
            args: [i, i, 0, 1, 0, t, n + i]
          }, {
            command: `A`,
            args: [i, i, 0, 1, 0, t, n - i]
          }, {
            command: `z`,
            args: []
          }];
          e.name = `path`, e.attributes.d = Jy({
            pathData: a,
            precision: r
          }), delete e.attributes.cx, delete e.attributes.cy, delete e.attributes.r;
        }
        if (e.name === `ellipse` && n) {
          let t = Number(e.attributes.cx || `0`),
            n = Number(e.attributes.cy || `0`),
            i = Number(e.attributes.rx || `0`),
            a = Number(e.attributes.ry || `0`);
          if (Number.isNaN(t - n + i - a)) return;
          let o = [{
            command: `M`,
            args: [t, n - a]
          }, {
            command: `A`,
            args: [i, a, 0, 1, 0, t, n + a]
          }, {
            command: `A`,
            args: [i, a, 0, 1, 0, t, n - a]
          }, {
            command: `z`,
            args: []
          }];
          e.name = `path`, e.attributes.d = Jy({
            pathData: o,
            precision: r
          }), delete e.attributes.cx, delete e.attributes.cy, delete e.attributes.rx, delete e.attributes.ry;
        }
      }
    }
  };
};
var TAe = defineExports({
  description: () => DAe,
  fn: () => OAe,
  name: () => EAe
});
var EAe = `convertEllipseToCircle`;
var DAe = `converts non-eccentric <ellipse>s to <circle>s`;
var OAe = () => ({
  element: {
    enter: e => {
      if (e.name === `ellipse`) {
        let t = e.attributes.rx || `0`,
          n = e.attributes.ry || `0`;
        if (t === n || t === `auto` || n === `auto`) {
          e.name = `circle`;
          let r = t === `auto` ? n : t;
          delete e.attributes.rx, delete e.attributes.ry, e.attributes.r = r;
        }
      }
    }
  }
});
var kAe = defineExports({
  description: () => jAe,
  fn: () => MAe,
  name: () => AAe
});
var AAe = `moveElemsAttrsToGroup`;
var jAe = `Move common attributes of group children to the group`;
var MAe = e => {
  let t = false;
  return o1(e, {
    element: {
      enter: e => {
        e.name === `style` && (t = true);
      }
    }
  }), {
    element: {
      exit: e => {
        if (e.name !== `g` || e.children.length <= 1 || t) return;
        let n = new Map(),
          r = true,
          i = true;
        for (let t of e.children) if (t.type === `element`) {
          if (Cme.has(t.name) || (i = false), r) {
            r = false;
            for (let [e, r] of Object.entries(t.attributes)) I1.has(e) && n.set(e, r);
          } else for (let [e, r] of n) t.attributes[e] !== r && n.delete(e);
        }
        (e.attributes.filter != null || e.attributes[`clip-path`] != null || e.attributes.mask != null) && n.delete(`transform`), i && n.delete(`transform`);
        for (let [t, r] of n) t === `transform` ? e.attributes.transform == null ? e.attributes.transform = r : e.attributes.transform = `${e.attributes.transform} ${r}` : e.attributes[t] = r;
        for (let t of e.children) if (t.type === `element`) for (let [e] of n) delete t.attributes[e];
      }
    }
  };
};
var NAe = defineExports({
  description: () => FAe,
  fn: () => LAe,
  name: () => PAe
});
var PAe = `moveGroupAttrsToElems`;
var FAe = `moves some group attributes to the content elements`;
var IAe = [...Cme, `g`, `text`];
var LAe = () => ({
  element: {
    enter: e => {
      if (e.name === `g` && e.children.length !== 0 && e.attributes.transform != null && Object.entries(e.attributes).some(([e, t]) => F1.has(e) && Gy(t)) === false && e.children.every(e => e.type === `element` && IAe.includes(e.name) && e.attributes.id == null)) {
        for (let t of e.children) {
          let n = e.attributes.transform;
          t.type === `element` && (t.attributes.transform == null ? t.attributes.transform = n : t.attributes.transform = `${n} ${t.attributes.transform}`);
        }
        delete e.attributes.transform;
      }
    }
  }
});
var RAe = defineExports({
  description: () => BAe,
  fn: () => HAe,
  name: () => zAe
});
var zAe = `collapseGroups`;
var BAe = `collapses useless groups`;
var VAe = (e, t) => {
  if (e.type === `element`) {
    if (N1.animation.has(e.name) && e.attributes.attributeName === t) return true;
    for (let n of e.children) if (VAe(n, t)) return true;
  }
  return false;
};
var HAe = e => {
  let t = zy(e);
  return {
    element: {
      exit: (e, n) => {
        if (n.type !== `root` && n.name !== `switch` && e.name === `g` && e.children.length !== 0) {
          if (Object.keys(e.attributes).length !== 0 && e.children.length === 1) {
            let n = e.children[0],
              r = !!(e.attributes.filter || By(t, e).filter);
            if (n.type === `element` && n.attributes.id == null && !r && (e.attributes.class == null || n.attributes.class == null) && (e.attributes[`clip-path`] == null && e.attributes.mask == null || n.name === `g` && e.attributes.transform == null && n.attributes.transform == null)) {
              let t = {
                ...n.attributes
              };
              for (let [r, i] of Object.entries(e.attributes)) {
                if (VAe(n, r)) return;
                if (t[r] == null) t[r] = i;else if (r === `transform`) t[r] = i + ` ` + t[r];else if (t[r] === `inherit`) t[r] = i;else if (!I1.has(r) && t[r] !== i) return;
              }
              e.attributes = {}, n.attributes = t;
            }
          }
          if (Object.keys(e.attributes).length === 0) {
            for (let t of e.children) if (t.type === `element` && N1.animation.has(t.name)) return;
            let t = n.children.indexOf(e);
            n.children.splice(t, 1, ...e.children);
          }
        }
      }
    }
  };
};
var Yy;
var Xy = e => {
  if (e.pathJS) return e.pathJS;
  let t = [],
    n = lAe(e.attributes.d);
  for (let {
    command: e,
    args: r
  } of n) t.push({
    command: e,
    args: r
  });
  return t.length && t[0].command == `m` && (t[0].command = `M`), e.pathJS = t, t;
};
var UAe = e => {
  let t = [],
    n = [0, 0],
    r = [0, 0];
  for (let {
    command: i,
    args: a
  } of e) a = a.slice(), i === `m` && (a[0] += r[0], a[1] += r[1], i = `M`), i === `M` && (r[0] = a[0], r[1] = a[1], n[0] = r[0], n[1] = r[1]), i === `h` && (a[0] += r[0], i = `H`), i === `H` && (r[0] = a[0]), i === `v` && (a[0] += r[1], i = `V`), i === `V` && (r[1] = a[0]), i === `l` && (a[0] += r[0], a[1] += r[1], i = `L`), i === `L` && (r[0] = a[0], r[1] = a[1]), i === `c` && (a[0] += r[0], a[1] += r[1], a[2] += r[0], a[3] += r[1], a[4] += r[0], a[5] += r[1], i = `C`), i === `C` && (r[0] = a[4], r[1] = a[5]), i === `s` && (a[0] += r[0], a[1] += r[1], a[2] += r[0], a[3] += r[1], i = `S`), i === `S` && (r[0] = a[2], r[1] = a[3]), i === `q` && (a[0] += r[0], a[1] += r[1], a[2] += r[0], a[3] += r[1], i = `Q`), i === `Q` && (r[0] = a[2], r[1] = a[3]), i === `t` && (a[0] += r[0], a[1] += r[1], i = `T`), i === `T` && (r[0] = a[0], r[1] = a[1]), i === `a` && (a[5] += r[0], a[6] += r[1], i = `A`), i === `A` && (r[0] = a[5], r[1] = a[6]), (i === `z` || i === `Z`) && (r[0] = n[0], r[1] = n[1], i = `z`), t.push({
    command: i,
    args: a
  });
  return t;
};
var WAe = function (e, t, n) {
  e.pathJS = t;
  let r = [];
  for (let e of t) {
    if (r.length !== 0 && (e.command === `M` || e.command === `m`)) {
      let e = r[r.length - 1];
      (e.command === `M` || e.command === `m`) && r.pop();
    }
    r.push({
      command: e.command,
      args: e.args
    });
  }
  e.attributes.d = Jy({
    pathData: r,
    precision: n.floatPrecision,
    disableSpaceAfterFlags: n.noSpaceAfterFlags
  });
};
function Zy(e, t) {
  return e[0] = t[t.length - 2], e[1] = t[t.length - 1], e;
}

var GAe = function (e, t) {
  let n = JAe(UAe(e)),
    r = JAe(UAe(t));
  if (n.maxX <= r.minX || r.maxX <= n.minX || n.maxY <= r.minY || r.maxY <= n.minY || n.list.every(e => r.list.every(t => e.list[e.maxX][0] <= t.list[t.minX][0] || t.list[t.maxX][0] <= e.list[e.minX][0] || e.list[e.maxY][1] <= t.list[t.minY][1] || t.list[t.maxY][1] <= e.list[e.minY][1]))) return false;
  let i = n.list.map(YAe),
    a = r.list.map(YAe);
  return i.some(function (e) {
    return e.list.length < 3 ? false : a.some(function (t) {
      if (t.list.length < 3) return false;
      let n = [o(e, t, [1, 0])],
        r = Qy(n[0]),
        i = 1e4;
      for (;;) {
        if (i-- == 0) return console.error(`Error: infinite loop while processing mergePaths plugin.`), true;
        if (n.push(o(e, t, r)), e2(r, n[n.length - 1]) <= 0) return false;
        if (KAe(n, r)) return true;
      }
    });
  });
  function o(e, t, n) {
    return $y(s(e, n), s(t, Qy(n)));
  }
  function s(e, t) {
    let n = t[1] >= 0 ? t[0] < 0 ? e.maxY : e.maxX : t[0] < 0 ? e.minX : e.minY,
      r = -1 / 0,
      i;
    for (; (i = e2(e.list[n], t)) > r;) r = i, n = ++n % e.list.length;
    return e.list[(n || e.list.length) - 1];
  }
};
function KAe(e, t) {
  if (e.length == 2) {
    let n = e[1],
      r = e[0],
      i = Qy(e[1]),
      a = $y(r, n);
    e2(i, a) > 0 ? Zy(t, qAe(a, n)) : (Zy(t, i), e.shift());
  } else {
    let n = e[2],
      r = e[1],
      i = e[0],
      a = $y(r, n),
      o = $y(i, n),
      s = Qy(n),
      c = qAe(a, o),
      l = qAe(o, a);
    if (e2(c, s) > 0) e2(a, s) > 0 ? (Zy(t, c), e.shift()) : (Zy(t, s), e.splice(0, 2));else if (e2(l, s) > 0) e2(o, s) > 0 ? (Zy(t, l), e.splice(1, 1)) : (Zy(t, s), e.splice(0, 2));else return true;
  }
  return false;
}

function Qy(e) {
  return [-e[0], -e[1]];
}

function $y(e, t) {
  return [e[0] - t[0], e[1] - t[1]];
}

function e2(e, t) {
  return e[0] * t[0] + e[1] * t[1];
}

function qAe(e, t) {
  let n = [-e[1], e[0]];
  return e2(n, Qy(t)) < 0 ? Qy(n) : n;
}

function JAe(e) {
  let t = {
      list: [],
      minX: 0,
      minY: 0,
      maxX: 0,
      maxY: 0
    },
    n = (e, n) => {
      (!e.list.length || n[1] > e.list[e.maxY][1]) && (e.maxY = e.list.length, t.maxY = t.list.length ? Math.max(n[1], t.maxY) : n[1]), (!e.list.length || n[0] > e.list[e.maxX][0]) && (e.maxX = e.list.length, t.maxX = t.list.length ? Math.max(n[0], t.maxX) : n[0]), (!e.list.length || n[1] < e.list[e.minY][1]) && (e.minY = e.list.length, t.minY = t.list.length ? Math.min(n[1], t.minY) : n[1]), (!e.list.length || n[0] < e.list[e.minX][0]) && (e.minX = e.list.length, t.minX = t.list.length ? Math.min(n[0], t.minX) : n[0]), e.list.push(n);
    };
  for (let i = 0; i < e.length; i += 1) {
    let a = e[i],
      o = t.list.length === 0 ? {
        list: [],
        minX: 0,
        minY: 0,
        maxX: 0,
        maxY: 0
      } : t.list[t.list.length - 1],
      s = i === 0 ? null : e[i - 1],
      c = o.list.length === 0 ? null : o.list[o.list.length - 1],
      l = a.args,
      u = c,
      d = (e, t) => e + (c == null ? 0 : c[t % 2]);
    switch (a.command) {
      case `M`:
        o = {
          list: [],
          minX: 0,
          minY: 0,
          maxX: 0,
          maxY: 0
        }, t.list.push(o);
        break;
      case `H`:
        c != null && n(o, [l[0], c[1]]);
        break;
      case `V`:
        c != null && n(o, [c[0], l[0]]);
        break;
      case `Q`:
        n(o, l.slice(0, 2)), Yy = [l[2] - l[0], l[3] - l[1]];
        break;
      case `T`:
        c != null && s != null && (s.command == `Q` || s.command == `T`) && (u = [c[0] + Yy[0], c[1] + Yy[1]], n(o, u), Yy = [l[0] - u[0], l[1] - u[1]]);
        break;
      case `C`:
        c != null && n(o, [.5 * (c[0] + l[0]), .5 * (c[1] + l[1])]), n(o, [.5 * (l[0] + l[2]), .5 * (l[1] + l[3])]), n(o, [.5 * (l[2] + l[4]), .5 * (l[3] + l[5])]), Yy = [l[4] - l[2], l[5] - l[3]];
        break;
      case `S`:
        c != null && s != null && (s.command == `C` || s.command == `S`) && (n(o, [c[0] + .5 * Yy[0], c[1] + .5 * Yy[1]]), u = [c[0] + Yy[0], c[1] + Yy[1]]), u != null && n(o, [.5 * (u[0] + l[0]), .5 * (u[1] + l[1])]), n(o, [.5 * (l[0] + l[2]), .5 * (l[1] + l[3])]), Yy = [l[2] - l[0], l[3] - l[1]];
        break;
      case `A`:
        if (c != null) {
          let e = ZAe.apply(0, c.concat(l));
          for (var r; (r = e.splice(0, 6).map(d)).length;) c != null && n(o, [.5 * (c[0] + r[0]), .5 * (c[1] + r[1])]), n(o, [.5 * (r[0] + r[2]), .5 * (r[1] + r[3])]), n(o, [.5 * (r[2] + r[4]), .5 * (r[3] + r[5])]), e.length && n(o, c = r.slice(-2));
        }
    }
    l.length >= 2 && n(o, l.slice(-2));
  }
  return t;
}

function YAe(e) {
  e.list.sort(function (e, t) {
    return e[0] == t[0] ? e[1] - t[1] : e[0] - t[0];
  });
  let t = [],
    n = 0,
    r = 0;
  for (let i = 0; i < e.list.length; i++) {
    for (; t.length >= 2 && XAe(t[t.length - 2], t[t.length - 1], e.list[i]) <= 0;) t.pop();
    e.list[i][1] < e.list[n][1] && (n = i, r = t.length), t.push(e.list[i]);
  }
  let i = [],
    a = e.list.length - 1,
    o = 0;
  for (let t = e.list.length; t--;) {
    for (; i.length >= 2 && XAe(i[i.length - 2], i[i.length - 1], e.list[t]) <= 0;) i.pop();
    e.list[t][1] > e.list[a][1] && (a = t, o = i.length), i.push(e.list[t]);
  }
  i.pop(), t.pop();
  let s = t.concat(i);
  return {
    list: s,
    minX: 0,
    maxX: t.length,
    minY: r,
    maxY: (t.length + o) % s.length
  };
}

function XAe(e, t, n) {
  return (t[0] - e[0]) * (n[1] - e[1]) - (t[1] - e[1]) * (n[0] - e[0]);
}

var ZAe = (e, t, n, r, i, a, o, s, c, l) => {
  let u = Math.PI * 120 / 180,
    d = Math.PI / 180 * (+i || 0),
    f = [],
    p = (e, t, n) => e * Math.cos(n) - t * Math.sin(n),
    m = (e, t, n) => e * Math.sin(n) + t * Math.cos(n);
  if (l) _ = l[0], v = l[1], h = l[2], g = l[3];else {
    e = p(e, t, -d), t = m(e, t, -d), s = p(s, c, -d), c = m(s, c, -d);
    let i = (e - s) / 2,
      l = (t - c) / 2,
      u = i * i / (n * n) + l * l / (r * r);
    u > 1 && (u = Math.sqrt(u), n = u * n, r = u * r);
    let f = n * n,
      y = r * r,
      b = (a == o ? -1 : 1) * Math.sqrt(Math.abs((f * y - f * l * l - y * i * i) / (f * l * l + y * i * i)));
    var h = b * n * l / r + (e + s) / 2,
      g = b * -r * i / n + (t + c) / 2,
      _ = Math.asin(Number(((t - g) / r).toFixed(9))),
      v = Math.asin(Number(((c - g) / r).toFixed(9)));
    _ = e < h ? Math.PI - _ : _, v = s < h ? Math.PI - v : v, _ < 0 && (_ = Math.PI * 2 + _), v < 0 && (v = Math.PI * 2 + v), o && _ > v && (_ -= Math.PI * 2), !o && v > _ && (v -= Math.PI * 2);
  }
  let y = v - _;
  if (Math.abs(y) > u) {
    let e = v,
      t = s,
      a = c;
    v = _ + u * (o && v > _ ? 1 : -1), s = h + n * Math.cos(v), c = g + r * Math.sin(v), f = ZAe(s, c, n, r, i, 0, o, t, a, [v, e, h, g]);
  }
  y = v - _;
  let b = Math.cos(_),
    x = Math.sin(_),
    S = Math.cos(v),
    C = Math.sin(v),
    w = Math.tan(y / 4),
    T = 4 / 3 * n * w,
    E = 4 / 3 * r * w,
    D = [-T * x, E * b, s + T * C - e, c - E * S - t, s - e, c - t];
  if (l) return D.concat(f);
  {
    f = D.concat(f);
    let e = [];
    for (let t = 0, n = f.length; t < n; t++) e[t] = t % 2 ? m(f[t - 1], f[t], d) : p(f[t], f[t + 1], d);
    return e;
  }
};
var QAe = new Set([`matrix`, `rotate`, `scale`, `skewX`, `skewY`, `translate`]);
var $Ae = /\s*(matrix|translate|scale|rotate|skewX|skewY)\s*\(\s*(.+?)\s*\)[\s,]*/;
var eje = /[-+]?(?:\d*\.\d+|\d+\.?)(?:[eE][-+]?\d+)?/g;
var tje = e => {
  let t = [],
    n = null;
  for (let r of e.split($Ae)) if (r) {
    if (QAe.has(r)) n = {
      name: r,
      data: []
    }, t.push(n);else {
      let e;
      for (; e = eje.exec(r);) e = Number(e), n?.data.push(e);
    }
  }
  return n == null || n.data.length == 0 ? [] : t;
};
var nje = e => {
  let t = e.map(e => e.name === `matrix` ? e.data : dje(e));
  return {
    name: `matrix`,
    data: t.length > 0 ? t.reduce(pje) : []
  };
};
var t2 = {
  rad: e => e * Math.PI / 180,
  deg: e => e * 180 / Math.PI,
  cos: e => Math.cos(t2.rad(e)),
  acos: (e, t) => Ky(t2.deg(Math.acos(e)), t),
  sin: e => Math.sin(t2.rad(e)),
  asin: (e, t) => Ky(t2.deg(Math.asin(e)), t),
  tan: e => Math.tan(t2.rad(e)),
  atan: (e, t) => Ky(t2.deg(Math.atan(e)), t)
};
var rje = e => {
  let t = [],
    n = ije(e),
    r = aje(e);
  return n && t.push(n), r && t.push(r), t;
};
var ije = e => {
  let [t, n, r, i, a, o] = e.data,
    s = t * i - n * r;
  if (s === 0) return;
  let c = Math.hypot(t, n);
  if (c === 0) return;
  let l = [],
    u = t / c;
  if ((a || o) && l.push({
    name: `translate`,
    data: [a, o]
  }), u !== 1) {
    let e = Math.acos(u);
    l.push({
      name: `rotate`,
      data: [t2.deg(n < 0 ? -e : e), 0, 0]
    });
  }
  let d = c,
    f = s / d;
  (d !== 1 || f !== 1) && l.push({
    name: `scale`,
    data: [d, f]
  });
  let p = t * r + n * i;
  return p && l.push({
    name: `skewX`,
    data: [t2.deg(Math.atan(p / (t * t + n * n)))]
  }), l;
};
var aje = e => {
  let [t, n, r, i, a, o] = e.data,
    s = t * i - n * r;
  if (s === 0) return;
  let c = Math.hypot(r, i);
  if (c === 0) return;
  let l = [];
  (a || o) && l.push({
    name: `translate`,
    data: [a, o]
  });
  let u = Math.PI / 2 - (i < 0 ? -1 : 1) * Math.acos(-r / c);
  l.push({
    name: `rotate`,
    data: [t2.deg(u), 0, 0]
  });
  let d = s / c,
    f = c;
  (d !== 1 || f !== 1) && l.push({
    name: `scale`,
    data: [d, f]
  });
  let p = t * r + n * i;
  return p && l.push({
    name: `skewY`,
    data: [t2.deg(Math.atan(p / (r * r + i * i)))]
  }), l;
};
var oje = (e, t, n) => {
  let r = t2.rad(n),
    i = 1 - Math.cos(r),
    a = Math.sin(r),
    o = (i * t + a * e) / (i * i + a * a);
  return {
    name: `rotate`,
    data: [n, (e - a * o) / i, o]
  };
};
var sje = e => {
  switch (e.name) {
    case `rotate`:
    case `skewX`:
    case `skewY`:
      return e.data[0] === 0;
    case `scale`:
      return e.data[0] === 1 && e.data[1] === 1;
    case `translate`:
      return e.data[0] === 0 && e.data[1] === 0;
  }
  return false;
};
var cje = (e, t) => {
  let n = [];
  for (let r = 0; r < e.length; r++) {
    let i = e[r];
    if (sje(i)) continue;
    let a = i.data;
    switch (i.name) {
      case `rotate`:
        switch (a[0]) {
          case 180:
          case -180:
            {
              let t = e[r + 1];
              t && t.name === `scale` ? (n.push(lje(t.data.map(e => -e))), r++) : n.push({
                name: `scale`,
                data: [-1]
              });
            }
            continue;
        }
        n.push({
          name: `rotate`,
          data: a.slice(0, a[1] || a[2] ? 3 : 1)
        });
        break;
      case `scale`:
        n.push(lje(a));
        break;
      case `skewX`:
      case `skewY`:
        n.push({
          name: i.name,
          data: [a[0]]
        });
        break;
      case `translate`:
        {
          let i = e[r + 1];
          if (i && i.name === `rotate` && i.data[0] !== 180 && i.data[0] !== -180 && i.data[0] !== 0 && i.data[1] === 0 && i.data[2] === 0) {
            let e = t[r].data;
            n.push(oje(e[0], e[1], t[r + 1].data[0])), r++;
            continue;
          }
        }
        n.push({
          name: `translate`,
          data: a.slice(0, a[1] ? 2 : 1)
        });
    }
  }
  return n.length ? n : [{
    name: `scale`,
    data: [1]
  }];
};
var lje = e => ({
  name: `scale`,
  data: e.slice(0, e[0] === e[1] ? 1 : 2)
});
var uje = (e, t) => {
  let n = rje(e),
    r,
    i = Number.MAX_VALUE;
  for (let e of n) {
    let n = cje(e.map(e => n2({
        name: e.name,
        data: [...e.data]
      }, t)), e),
      a = r2(n, t).length;
    a < i && (r = n, i = a);
  }
  return r ?? [e];
};
var dje = e => {
  if (e.name === `matrix`) return e.data;
  switch (e.name) {
    case `translate`:
      return [1, 0, 0, 1, e.data[0], e.data[1] || 0];
    case `scale`:
      return [e.data[0], 0, 0, e.data[1] ?? e.data[0], 0, 0];
    case `rotate`:
      var t = t2.cos(e.data[0]),
        n = t2.sin(e.data[0]),
        r = e.data[1] || 0,
        i = e.data[2] || 0;
      return [t, n, -n, t, (1 - t) * r + n * i, (1 - t) * i - n * r];
    case `skewX`:
      return [1, 0, t2.tan(e.data[0]), 1, 0, 0];
    case `skewY`:
      return [1, t2.tan(e.data[0]), 0, 1, 0, 0];
    default:
      throw Error(`Unknown transform ${e.name}`);
  }
};
var fje = (e, t, n) => {
  let r = t[5] - e[0],
    i = t[6] - e[1],
    a = t[0],
    o = t[1],
    s = t[2] * Math.PI / 180,
    c = Math.cos(s),
    l = Math.sin(s);
  if (a > 0 && o > 0) {
    let e = (r * c + i * l) ** 2 / (4 * a * a) + (i * c - r * l) ** 2 / (4 * o * o);
    e > 1 && (e = Math.sqrt(e), a *= e, o *= e);
  }
  let u = pje(n, [a * c, a * l, -o * l, o * c, 0, 0]),
    d = u[2] * u[2] + u[3] * u[3],
    f = u[0] * u[0] + u[1] * u[1] + d,
    p = Math.hypot(u[0] - u[3], u[1] + u[2]) * Math.hypot(u[0] + u[3], u[1] - u[2]);
  if (!p) t[0] = t[1] = Math.sqrt(f / 2), t[2] = 0;else {
    let e = (f + p) / 2,
      n = (f - p) / 2,
      r = Math.abs(e - d) > 1e-6,
      i = (r ? e : n) - d,
      a = u[0] * u[2] + u[1] * u[3],
      o = u[0] * i + u[2] * a,
      s = u[1] * i + u[3] * a;
    t[0] = Math.sqrt(e), t[1] = Math.sqrt(n), t[2] = ((r ? s < 0 : o > 0) ? -1 : 1) * Math.acos((r ? o : s) / Math.hypot(o, s)) * 180 / Math.PI;
  }
  return n[0] < 0 != n[3] < 0 && (t[4] = 1 - t[4]), t;
};
var pje = (e, t) => [e[0] * t[0] + e[2] * t[1], e[1] * t[0] + e[3] * t[1], e[0] * t[2] + e[2] * t[3], e[1] * t[2] + e[3] * t[3], e[0] * t[4] + e[2] * t[5] + e[4], e[1] * t[4] + e[3] * t[5] + e[5]];
var n2 = (e, t) => {
  switch (e.name) {
    case `translate`:
      e.data = hje(e.data, t);
      break;
    case `rotate`:
      e.data = [...mje(e.data.slice(0, 1), t), ...hje(e.data.slice(1), t)];
      break;
    case `skewX`:
    case `skewY`:
      e.data = mje(e.data, t);
      break;
    case `scale`:
      e.data = gje(e.data, t);
      break;
    case `matrix`:
      e.data = [...gje(e.data.slice(0, 4), t), ...hje(e.data.slice(4), t)];
  }
  return e;
};
var mje = (e, t) => t.degPrecision != null && t.degPrecision >= 1 && t.floatPrecision < 20 ? vje(t.degPrecision, e) : _je(e);
var hje = (e, t) => t.floatPrecision >= 1 && t.floatPrecision < 20 ? vje(t.floatPrecision, e) : _je(e);
var gje = (e, t) => t.transformPrecision >= 1 && t.floatPrecision < 20 ? vje(t.transformPrecision, e) : _je(e);
var _je = e => e.map(Math.round);
var vje = (e, t) => {
  for (let n = t.length, r = +(.1 ** e).toFixed(e); n--;) if (Ky(t[n], e) !== t[n]) {
    let i = +t[n].toFixed(e - 1);
    t[n] = +Math.abs(i - t[n]).toFixed(e + 1) >= r ? +t[n].toFixed(e) : i;
  }
  return t;
};
var r2 = (e, t) => e.map(e => (n2(e, t), `${e.name}(${Hy(e.data, t)})`)).join(``);
var yje = /[-+]?(\d*\.\d+|\d+\.?)(?:[eE][-+]?\d+)?/g;
var bje = (e, t) => {
  let n = zy(e);
  return {
    element: {
      enter: e => {
        if (e.attributes.d == null || e.attributes.id != null || e.attributes.transform == null || e.attributes.transform === `` || e.attributes.style != null || Object.entries(e.attributes).some(([e, t]) => F1.has(e) && Gy(t))) return;
        let r = By(n, e),
          i = r.transform;
        if (i.type === `static` && i.value !== e.attributes.transform) return;
        let a = nje(tje(e.attributes.transform)),
          o = r.stroke?.type === `static` ? r.stroke.value : null,
          s = r[`stroke-width`]?.type === `static` ? r[`stroke-width`].value : null,
          c = t.transformPrecision;
        if (r.stroke?.type === `dynamic` || r[`stroke-width`]?.type === `dynamic`) return;
        let l = Number(Math.hypot(a.data[0], a.data[1]).toFixed(c));
        if (o && o != `none`) {
          if (!t.applyTransformsStroked || (a.data[0] !== a.data[3] || a.data[1] !== -a.data[2]) && (a.data[0] !== -a.data[3] || a.data[1] !== a.data[2])) return;
          l !== 1 && e.attributes[`vector-effect`] !== `non-scaling-stroke` && (e.attributes[`stroke-width`] = (s || wme.presentation[`stroke-width`]).trim().replace(yje, e => Uy(Number(e) * l)), e.attributes[`stroke-dashoffset`] != null && (e.attributes[`stroke-dashoffset`] = e.attributes[`stroke-dashoffset`].trim().replace(yje, e => Uy(Number(e) * l))), e.attributes[`stroke-dasharray`] != null && (e.attributes[`stroke-dasharray`] = e.attributes[`stroke-dasharray`].trim().replace(yje, e => Uy(Number(e) * l))));
        }
        xje(Xy(e), a.data), delete e.attributes.transform;
      }
    }
  };
};
var i2 = (e, t, n) => [e[0] * t + e[2] * n + e[4], e[1] * t + e[3] * n + e[5]];
var a2 = (e, t, n) => [e[0] * t + e[2] * n, e[1] * t + e[3] * n];
var xje = (e, t) => {
  let n = [0, 0],
    r = [0, 0];
  for (let i of e) {
    let {
      command: e,
      args: a
    } = i;
    if (e === `M`) {
      r[0] = a[0], r[1] = a[1], n[0] = r[0], n[1] = r[1];
      let [e, i] = i2(t, a[0], a[1]);
      a[0] = e, a[1] = i;
    }
    if (e === `m`) {
      r[0] += a[0], r[1] += a[1], n[0] = r[0], n[1] = r[1];
      let [e, i] = a2(t, a[0], a[1]);
      a[0] = e, a[1] = i;
    }
    if (e === `H` && (e = `L`, a = [a[0], r[1]]), e === `h` && (e = `l`, a = [a[0], 0]), e === `V` && (e = `L`, a = [r[0], a[0]]), e === `v` && (e = `l`, a = [0, a[0]]), e === `L`) {
      r[0] = a[0], r[1] = a[1];
      let [e, n] = i2(t, a[0], a[1]);
      a[0] = e, a[1] = n;
    }
    if (e === `l`) {
      r[0] += a[0], r[1] += a[1];
      let [e, n] = a2(t, a[0], a[1]);
      a[0] = e, a[1] = n;
    }
    if (e === `C`) {
      r[0] = a[4], r[1] = a[5];
      let [e, n] = i2(t, a[0], a[1]),
        [i, o] = i2(t, a[2], a[3]),
        [s, c] = i2(t, a[4], a[5]);
      a[0] = e, a[1] = n, a[2] = i, a[3] = o, a[4] = s, a[5] = c;
    }
    if (e === `c`) {
      r[0] += a[4], r[1] += a[5];
      let [e, n] = a2(t, a[0], a[1]),
        [i, o] = a2(t, a[2], a[3]),
        [s, c] = a2(t, a[4], a[5]);
      a[0] = e, a[1] = n, a[2] = i, a[3] = o, a[4] = s, a[5] = c;
    }
    if (e === `S`) {
      r[0] = a[2], r[1] = a[3];
      let [e, n] = i2(t, a[0], a[1]),
        [i, o] = i2(t, a[2], a[3]);
      a[0] = e, a[1] = n, a[2] = i, a[3] = o;
    }
    if (e === `s`) {
      r[0] += a[2], r[1] += a[3];
      let [e, n] = a2(t, a[0], a[1]),
        [i, o] = a2(t, a[2], a[3]);
      a[0] = e, a[1] = n, a[2] = i, a[3] = o;
    }
    if (e === `Q`) {
      r[0] = a[2], r[1] = a[3];
      let [e, n] = i2(t, a[0], a[1]),
        [i, o] = i2(t, a[2], a[3]);
      a[0] = e, a[1] = n, a[2] = i, a[3] = o;
    }
    if (e === `q`) {
      r[0] += a[2], r[1] += a[3];
      let [e, n] = a2(t, a[0], a[1]),
        [i, o] = a2(t, a[2], a[3]);
      a[0] = e, a[1] = n, a[2] = i, a[3] = o;
    }
    if (e === `T`) {
      r[0] = a[0], r[1] = a[1];
      let [e, n] = i2(t, a[0], a[1]);
      a[0] = e, a[1] = n;
    }
    if (e === `t`) {
      r[0] += a[0], r[1] += a[1];
      let [e, n] = a2(t, a[0], a[1]);
      a[0] = e, a[1] = n;
    }
    if (e === `A`) {
      if (fje(r, a, t), r[0] = a[5], r[1] = a[6], Math.abs(a[2]) > 80) {
        let e = a[0],
          t = a[2];
        a[0] = a[1], a[1] = e, a[2] = t + (t > 0 ? -90 : 90);
      }
      let [e, n] = i2(t, a[5], a[6]);
      a[5] = e, a[6] = n;
    }
    if (e === `a`) {
      if (fje([0, 0], a, t), r[0] += a[5], r[1] += a[6], Math.abs(a[2]) > 80) {
        let e = a[0],
          t = a[2];
        a[0] = a[1], a[1] = e, a[2] = t + (t > 0 ? -90 : 90);
      }
      let [e, n] = a2(t, a[5], a[6]);
      a[5] = e, a[6] = n;
    }
    (e === `z` || e === `Z`) && (r[0] = n[0], r[1] = n[1]), i.command = e, i.args = a;
  }
};
var Sje = defineExports({
  description: () => wje,
  fn: () => Dje,
  name: () => Cje
});
var Cje = `convertPathData`;
var wje = `optimizes path data: writes in shorter form, applies transformations`;
var o2;
var s2;
var c2;
var Tje;
var Eje;
var Dje = (e, t) => {
  let {
      applyTransforms: n = true,
      applyTransformsStroked: r = true,
      makeArcs: i = {
        threshold: 2.5,
        tolerance: .5
      },
      straightCurves: a = true,
      convertToQ: o = true,
      lineShorthands: s = true,
      convertToZ: c = true,
      curveSmoothShorthands: l = true,
      floatPrecision: u = 3,
      transformPrecision: d = 5,
      smartArcRounding: f = true,
      removeUseless: p = true,
      collapseRepeated: m = true,
      utilizeAbsolute: h = true,
      leadingZero: g = true,
      negativeExtraSpace: _ = true,
      noSpaceAfterFlags: v = false,
      forceAbsolutePath: y = false
    } = t,
    b = {
      applyTransforms: n,
      applyTransformsStroked: r,
      makeArcs: i,
      straightCurves: a,
      convertToQ: o,
      lineShorthands: s,
      convertToZ: c,
      curveSmoothShorthands: l,
      floatPrecision: u,
      transformPrecision: d,
      smartArcRounding: f,
      removeUseless: p,
      collapseRepeated: m,
      utilizeAbsolute: h,
      leadingZero: g,
      negativeExtraSpace: _,
      noSpaceAfterFlags: v,
      forceAbsolutePath: y
    };
  n && o1(e, bje(e, {
    transformPrecision: d,
    applyTransformsStroked: r
  }));
  let x = zy(e);
  return {
    element: {
      enter: e => {
        if (Cme.has(e.name) && e.attributes.d != null) {
          let t = By(x, e);
          s2 = u, c2 = s2 === false ? .01 : +(.1 ** s2).toFixed(s2), o2 = s2 && s2 > 0 && s2 < 20 ? Nje : Pje, i && (Tje = i.threshold, Eje = i.tolerance);
          let n = t[`marker-mid`] != null,
            r = t.stroke && (t.stroke.type === `dynamic` || t.stroke.value !== `none`),
            a = t[`stroke-linecap`] && (t[`stroke-linecap`].type === `dynamic` || t[`stroke-linecap`].value !== `butt`),
            o = r && a,
            s = !r || t[`stroke-linecap`]?.type === `static` && t[`stroke-linecap`].value === `round` && t[`stroke-linejoin`]?.type === `static` && t[`stroke-linejoin`].value === `round`,
            c = Xy(e);
          if (c.length) {
            let t = c.some(e => e.command !== `m` && e.command !== `M`);
            Oje(c), c = kje(c, b, {
              isSafeToUseZ: s,
              maybeHasStrokeAndLinecap: o,
              hasMarkerMid: n
            }), h && (c = Aje(c, b)), (e.attributes[`marker-start`] != null || e.attributes[`marker-end`] != null) && t && c.every(e => e.command === `m` || e.command === `M`) && c.push({
              command: `z`,
              args: []
            }), WAe(e, c, b);
          }
        }
      }
    }
  };
};
var Oje = e => {
  let t = [0, 0],
    n = [0, 0],
    r = [0, 0];
  for (let i = 0; i < e.length; i += 1) {
    let a = e[i],
      {
        command: o,
        args: s
      } = a;
    o === `m` ? (n[0] += s[0], n[1] += s[1], t[0] = n[0], t[1] = n[1]) : o === `M` ? (i !== 0 && (o = `m`), s[0] -= n[0], s[1] -= n[1], n[0] += s[0], n[1] += s[1], t[0] = n[0], t[1] = n[1]) : o === `l` ? (n[0] += s[0], n[1] += s[1]) : o === `L` ? (o = `l`, s[0] -= n[0], s[1] -= n[1], n[0] += s[0], n[1] += s[1]) : o === `h` ? n[0] += s[0] : o === `H` ? (o = `h`, s[0] -= n[0], n[0] += s[0]) : o === `v` ? n[1] += s[0] : o === `V` ? (o = `v`, s[0] -= n[1], n[1] += s[0]) : o === `c` ? (n[0] += s[4], n[1] += s[5]) : o === `C` ? (o = `c`, s[0] -= n[0], s[1] -= n[1], s[2] -= n[0], s[3] -= n[1], s[4] -= n[0], s[5] -= n[1], n[0] += s[4], n[1] += s[5]) : o === `s` ? (n[0] += s[2], n[1] += s[3]) : o === `S` ? (o = `s`, s[0] -= n[0], s[1] -= n[1], s[2] -= n[0], s[3] -= n[1], n[0] += s[2], n[1] += s[3]) : o === `q` ? (n[0] += s[2], n[1] += s[3]) : o === `Q` ? (o = `q`, s[0] -= n[0], s[1] -= n[1], s[2] -= n[0], s[3] -= n[1], n[0] += s[2], n[1] += s[3]) : o === `t` ? (n[0] += s[0], n[1] += s[1]) : o === `T` ? (o = `t`, s[0] -= n[0], s[1] -= n[1], n[0] += s[0], n[1] += s[1]) : o === `a` ? (n[0] += s[5], n[1] += s[6]) : o === `A` ? (o = `a`, s[5] -= n[0], s[6] -= n[1], n[0] += s[5], n[1] += s[6]) : (o === `Z` || o === `z`) && (n[0] = t[0], n[1] = t[1]), a.command = o, a.args = s, a.base = r, a.coords = [n[0], n[1]], r = a.coords;
  }
  return e;
};
function kje(e, t, {
  isSafeToUseZ: n,
  maybeHasStrokeAndLinecap: r,
  hasMarkerMid: i
}) {
  let a = Wje.bind(null, t),
    o = [0, 0],
    s = [0, 0],
    c = {},
    l;
  return e = e.filter(function (e, u, d) {
    let f = l,
      p = e.command,
      m = e.args,
      h = d[u + 1];
    if (p !== `Z` && p !== `z`) {
      let l = m,
        _;
      if (p === `s`) {
        l = [0, 0].concat(m);
        let e = c.args,
          t = e.length;
        l[0] = e[t - 2] - e[t - 4], l[1] = e[t - 1] - e[t - 3];
      }
      if (t.makeArcs && (p == `c` || p == `s`) && jje(l) && (_ = Bje(l))) {
        let t = o2([_.radius])[0],
          n = Uje(l, _),
          r = +(l[5] * l[0] - l[4] * l[1] > 0),
          i = {
            command: `a`,
            args: [t, t, 0, 0, r, l[4], l[5]],
            coords: e.coords.slice(),
            base: e.base
          },
          s = [i],
          f = [_.center[0] - l[4], _.center[1] - l[5]],
          v = {
            center: f,
            radius: _.radius
          },
          y = [e],
          b = 0,
          x = ``,
          S;
        if (c.command == `c` && jje(c.args) && Hje(c.args, _) || c.command == `a` && c.sdata && Hje(c.sdata, _)) {
          y.unshift(c), i.base = c.base, i.args[5] = i.coords[0] - i.base[0], i.args[6] = i.coords[1] - i.base[1];
          let e = c.command == `a` ? c.sdata : c.args,
            t = Uje(e, {
              center: [e[4] + _.center[0], e[5] + _.center[1]],
              radius: _.radius
            });
          n += t, n > Math.PI && (i.args[3] = 1), b = 1;
        }
        for (var g = u; (h = d[++g]) && (h.command === `c` || h.command === `s`);) {
          let e = h.args;
          if (h.command == `s` && (S = l2({
            command: `s`,
            args: h.args.slice()
          }, d[g - 1].args), e = S.args, S.args = e.slice(0, 2), x = a([S])), jje(e) && Vje(e, v)) {
            if (n += Uje(e, v), n - 2 * Math.PI > .001) break;
            if (n > Math.PI && (i.args[3] = 1), y.push(h), 2 * Math.PI - n > .001) i.coords = h.coords, i.args[5] = i.coords[0] - i.base[0], i.args[6] = i.coords[1] - i.base[1];else {
              i.args[5] = 2 * (v.center[0] - e[4]), i.args[6] = 2 * (v.center[1] - e[5]), i.coords = [i.base[0] + i.args[5], i.base[1] + i.args[6]], i = {
                command: `a`,
                args: [t, t, 0, 0, r, h.coords[0] - i.coords[0], h.coords[1] - i.coords[1]],
                coords: h.coords,
                base: i.coords
              }, s.push(i), g++;
              break;
            }
            f[0] -= e[4], f[1] -= e[5];
          } else break;
        }
        if ((a(s) + x).length < a(y).length) {
          if (d[g] && d[g].command == `s` && l2(d[g], d[g - 1].args), b) {
            let t = s.shift();
            o2(t.args), o[0] += t.args[5] - c.args[c.args.length - 2], o[1] += t.args[6] - c.args[c.args.length - 1], c.command = `a`, c.args = t.args, e.base = c.coords = t.coords;
          }
          if (i = s.shift(), y.length == 1 ? e.sdata = l.slice() : y.length - 1 - b > 0 && d.splice(u + 1, y.length - 1 - b, ...s), !i) return false;
          p = `a`, m = i.args, e.coords = i.coords;
        }
      }
      if (s2 !== false) {
        if (p === `m` || p === `l` || p === `t` || p === `q` || p === `s` || p === `c`) for (let t = m.length; t--;) m[t] += e.base[t % 2] - o[t % 2];else p == `h` ? m[0] += e.base[0] - o[0] : p == `v` ? m[0] += e.base[1] - o[1] : p == `a` && (m[5] += e.base[0] - o[0], m[6] += e.base[1] - o[1]);
        o2(m), p == `h` ? o[0] += m[0] : p == `v` ? o[1] += m[0] : (o[0] += m[m.length - 2], o[1] += m[m.length - 1]), o2(o), (p === `M` || p === `m`) && (s[0] = o[0], s[1] = o[1]);
      }
      let v = p === `a` ? Ije(m) : void 0;
      if (t.smartArcRounding && v !== void 0 && s2) for (let e = s2; e >= 0; e--) {
        let t = Ky(m[0], e),
          n = Ije([t, t, ...m.slice(2)]);
        if (Math.abs(v - n) < c2) m[0] = t, m[1] = t;else break;
      }
      if (t.straightCurves && (p === `c` && Fje(m) || p === `s` && Fje(l) ? (h && h.command == `s` && l2(h, m), p = `l`, m = m.slice(-2)) : p === `q` && Fje(m) ? (h && h.command == `t` && l2(h, m), p = `l`, m = m.slice(-2)) : (p === `t` && c.command !== `q` && c.command !== `t` || p === `a` && (m[0] === 0 || m[1] === 0 || v !== void 0 && v < c2)) && (p = `l`, m = m.slice(-2))), t.convertToQ && p == `c`) {
        let n = .75 * (e.base[0] + m[0]) - .25 * e.base[0],
          r = .75 * (e.base[0] + m[2]) - .25 * (e.base[0] + m[4]);
        if (Math.abs(n - r) < c2 * 2) {
          let i = .75 * (e.base[1] + m[1]) - .25 * e.base[1],
            a = .75 * (e.base[1] + m[3]) - .25 * (e.base[1] + m[5]);
          if (Math.abs(i - a) < c2 * 2) {
            let o = m.slice();
            o.splice(0, 4, n + r - e.base[0], i + a - e.base[1]), o2(o);
            let s = Hy(m, t).length;
            Hy(o, t).length < s && (p = `q`, m = o, h && h.command == `s` && l2(h, m));
          }
        }
      }
      if (t.lineShorthands && p === `l` && (m[1] === 0 ? (p = `h`, m.pop()) : m[0] === 0 && (p = `v`, m.shift())), t.collapseRepeated && i === false && (p === `m` || p === `h` || p === `v`) && c.command && p == c.command.toLowerCase() && (p != `h` && p != `v` || c.args[0] >= 0 == m[0] >= 0)) return c.args[0] += m[0], p != `h` && p != `v` && (c.args[1] += m[1]), c.coords = e.coords, d[u] = c, false;
      if (t.curveSmoothShorthands && c.command) {
        if (p === `c`) (c.command === `c` && Math.abs(m[0] - -(c.args[2] - c.args[4])) < c2 && Math.abs(m[1] - -(c.args[3] - c.args[5])) < c2 || c.command === `s` && Math.abs(m[0] - -(c.args[0] - c.args[2])) < c2 && Math.abs(m[1] - -(c.args[1] - c.args[3])) < c2 || c.command !== `c` && c.command !== `s` && Math.abs(m[0]) < c2 && Math.abs(m[1]) < c2) && (p = `s`, m = m.slice(2));else if (p === `q`) {
          if (c.command === `q` && Math.abs(m[0] - (c.args[2] - c.args[0])) < c2 && Math.abs(m[1] - (c.args[3] - c.args[1])) < c2) p = `t`, m = m.slice(2);else if (c.command === `t`) {
            let t = Rje(f, e.base),
              n = [m[0] + e.base[0], m[1] + e.base[1]];
            Math.abs(t[0] - n[0]) < c2 && Math.abs(t[1] - n[1]) < c2 && (p = `t`, m = m.slice(2));
          }
        }
      }
      if (t.removeUseless && !r && ((p === `l` || p === `h` || p === `v` || p === `q` || p === `t` || p === `c` || p === `s`) && m.every(function (e) {
        return e === 0;
      }) || p === `a` && m[5] === 0 && m[6] === 0)) return d[u] = c, false;
      t.convertToZ && (n || h?.command === `Z` || h?.command === `z`) && (p === `l` || p === `h` || p === `v`) && Math.abs(s[0] - e.coords[0]) < c2 && Math.abs(s[1] - e.coords[1]) < c2 && (p = `z`, m = []), e.command = p, e.args = m;
    } else if (o[0] = s[0], o[1] = s[1], c.command === `Z` || c.command === `z`) return false;
    return (p === `Z` || p === `z`) && t.removeUseless && n && Math.abs(e.base[0] - e.coords[0]) < c2 / 10 && Math.abs(e.base[1] - e.coords[1]) < c2 / 10 ? false : (l = p === `q` ? [m[0] + e.base[0], m[1] + e.base[1]] : p === `t` ? f ? Rje(f, e.base) : e.coords : void 0, c = e, true);
  }), e;
}

function Aje(e, t) {
  let n = e[0];
  return e = e.filter(function (e, r) {
    if (r == 0) return true;
    if (e.command === `Z` || e.command === `z`) return n = e, true;
    let i = e.command,
      a = e.args,
      o = a.slice(),
      s = a.slice();
    if (i === `m` || i === `l` || i === `t` || i === `q` || i === `s` || i === `c`) for (let t = o.length; t--;) o[t] += e.base[t % 2];else i == `h` ? o[0] += e.base[0] : i == `v` ? o[0] += e.base[1] : i == `a` && (o[5] += e.base[0], o[6] += e.base[1]);
    o2(o), o2(s);
    let c = Hy(o, t),
      l = Hy(s, t);
    return (t.forceAbsolutePath || c.length < l.length && !(t.negativeExtraSpace && i == n.command && n.command.charCodeAt(0) > 96 && c.length == l.length - 1 && (a[0] < 0 || Math.floor(a[0]) === 0 && !Number.isInteger(a[0]) && n.args[n.args.length - 1] % 1))) && (e.command = i.toUpperCase(), e.args = o), n = e, true;
  }), e;
}

function jje(e) {
  let t = Mje([0, 0, e[2], e[3], e[0], e[1], e[4], e[5]]);
  return t != null && e[2] < t[0] == t[0] < 0 && e[3] < t[1] == t[1] < 0 && e[4] < t[0] == t[0] < e[0] && e[5] < t[1] == t[1] < e[1];
}

function Mje(e) {
  let t = e[1] - e[3],
    n = e[2] - e[0],
    r = e[0] * e[3] - e[2] * e[1],
    i = e[5] - e[7],
    a = e[6] - e[4],
    o = e[4] * e[7] - e[5] * e[6],
    s = t * a - i * n;
  if (!s) return;
  let c = [(n * o - a * r) / s, (t * o - i * r) / -s];
  if (!isNaN(c[0]) && !isNaN(c[1]) && isFinite(c[0]) && isFinite(c[1])) return c;
}

function Nje(e) {
  let t = s2 || 0;
  for (let n = e.length; n-- > 0;) {
    let r = Ky(e[n], t);
    if (r !== e[n]) {
      let i = Ky(e[n], t - 1);
      e[n] = Ky(Math.abs(i - e[n]), t + 1) >= c2 ? r : i;
    }
  }
  return e;
}

function Pje(e) {
  for (let t = e.length; t-- > 0;) e[t] = Math.round(e[t]);
  return e;
}

function Fje(e) {
  let t = e.length - 2,
    n = -e[t + 1],
    r = e[t],
    i = 1 / (n * n + r * r);
  if (t <= 1 || !isFinite(i)) return false;
  for (; (t -= 2) >= 0;) if (Math.sqrt((n * e[t] + r * e[t + 1]) ** 2 * i) > c2) return false;
  return true;
}

function Ije(e) {
  if (e[3] === 1) return;
  let [t, n] = e;
  if (Math.abs(t - n) > c2) return;
  let r = Math.hypot(e[5], e[6]);
  if (!(r > t * 2)) return t - Math.sqrt(t ** 2 - .25 * r ** 2);
}

function l2(e, t) {
  switch (e.command) {
    case `s`:
      e.command = `c`;
      break;
    case `t`:
      e.command = `q`;
  }
  return e.args.unshift(t[t.length - 2] - t[t.length - 4], t[t.length - 1] - t[t.length - 3]), e;
}

function Lje(e, t) {
  return Math.hypot(e[0] - t[0], e[1] - t[1]);
}

function Rje(e, t) {
  return [2 * t[0] - e[0], 2 * t[1] - e[1]];
}

function zje(e, t) {
  let n = t * t,
    r = n * t,
    i = 1 - t,
    a = i * i;
  return [3 * a * t * e[0] + 3 * i * n * e[2] + r * e[4], 3 * a * t * e[1] + 3 * i * n * e[3] + r * e[5]];
}

function Bje(e) {
  let t = zje(e, .5),
    n = [t[0] / 2, t[1] / 2],
    r = [(t[0] + e[4]) / 2, (t[1] + e[5]) / 2],
    i = Mje([n[0], n[1], n[0] + n[1], n[1] - n[0], r[0], r[1], r[0] + (r[1] - t[1]), r[1] - (r[0] - t[0])]),
    a = i && Lje([0, 0], i),
    o = Math.min(Tje * c2, Eje * a / 100);
  if (i && a < 1e15 && [.25, .75].every(function (t) {
    return Math.abs(Lje(zje(e, t), i) - a) <= o;
  })) return {
    center: i,
    radius: a
  };
}

function Vje(e, t) {
  let n = Math.min(Tje * c2, Eje * t.radius / 100);
  return [0, .25, .5, .75, 1].every(function (r) {
    return Math.abs(Lje(zje(e, r), t.center) - t.radius) <= n;
  });
}

function Hje(e, t) {
  return Vje(e, {
    center: [t.center[0] + e[4], t.center[1] + e[5]],
    radius: t.radius
  });
}

function Uje(e, t) {
  let n = -t.center[0],
    r = -t.center[1],
    i = e[4] - t.center[0],
    a = e[5] - t.center[1];
  return Math.acos((n * i + r * a) / Math.sqrt((n * n + r * r) * (i * i + a * a)));
}

function Wje(e, t) {
  return t.reduce(function (t, n) {
    let r = ``;
    return n.args && (r = Hy(o2(n.args.slice()), e)), t + n.command + r;
  }, ``);
}

var Gje = defineExports({
  description: () => qje,
  fn: () => Jje,
  name: () => Kje
});
var Kje = `convertTransform`;
var qje = `collapses multiple transformations and optimizes it`;
var Jje = (e, t) => {
  let {
      convertToShorts: n = true,
      degPrecision: r,
      floatPrecision: i = 3,
      transformPrecision: a = 5,
      matrixToTransform: o = true,
      shortTranslate: s = true,
      shortScale: c = true,
      shortRotate: l = true,
      removeUseless: u = true,
      collapseIntoOne: d = true,
      leadingZero: f = true,
      negativeExtraSpace: p = false
    } = t,
    m = {
      convertToShorts: n,
      degPrecision: r,
      floatPrecision: i,
      transformPrecision: a,
      matrixToTransform: o,
      shortTranslate: s,
      shortScale: c,
      shortRotate: l,
      removeUseless: u,
      collapseIntoOne: d,
      leadingZero: f,
      negativeExtraSpace: p
    };
  return {
    element: {
      enter: e => {
        e.attributes.transform != null && Yje(e, `transform`, m), e.attributes.gradientTransform != null && Yje(e, `gradientTransform`, m), e.attributes.patternTransform != null && Yje(e, `patternTransform`, m);
      }
    }
  };
};
var Yje = (e, t, n) => {
  let r = tje(e.attributes[t]);
  n = Xje(r, n), n.collapseIntoOne && r.length > 1 && (r = [nje(r)]), n.convertToShorts ? r = Qje(r, n) : r.forEach(e => n2(e, n)), n.removeUseless && (r = $je(r)), r.length ? e.attributes[t] = r2(r, n) : delete e.attributes[t];
};
var Xje = (e, {
  ...t
}) => {
  let n = [];
  for (let t of e) t.name == `matrix` && n.push(...t.data.slice(0, 4));
  let r = t.transformPrecision;
  return n.length && (t.transformPrecision = Math.min(t.transformPrecision, Math.max.apply(Math, n.map(Zje)) || t.transformPrecision), r = Math.max.apply(Math, n.map(e => e.toString().replace(/\D+/g, ``).length))), t.degPrecision ??= Math.max(0, Math.min(t.floatPrecision, r - 2)), t;
};
var Zje = e => {
  let t = e.toString();
  return t.slice(t.indexOf(`.`)).length - 1;
};
var Qje = (e, t) => {
  for (let n = 0; n < e.length; n++) {
    let r = e[n];
    if (t.matrixToTransform && r.name === `matrix`) {
      let i = uje(r, t);
      r2(i, t).length <= r2([r], t).length && e.splice(n, 1, ...i), r = e[n];
    }
    n2(r, t), t.shortTranslate && r.name === `translate` && r.data.length === 2 && !r.data[1] && r.data.pop(), t.shortScale && r.name === `scale` && r.data.length === 2 && r.data[0] === r.data[1] && r.data.pop(), t.shortRotate && e[n - 2]?.name === `translate` && e[n - 1].name === `rotate` && e[n].name === `translate` && e[n - 2].data[0] === -e[n].data[0] && e[n - 2].data[1] === -e[n].data[1] && (e.splice(n - 2, 3, {
      name: `rotate`,
      data: [e[n - 1].data[0], e[n - 2].data[0], e[n - 2].data[1]]
    }), n -= 2);
  }
  return e;
};
var $je = e => e.filter(e => !([`translate`, `rotate`, `skewX`, `skewY`].indexOf(e.name) > -1 && (e.data.length == 1 || e.name == `rotate`) && !e.data[0] || e.name == `translate` && !e.data[0] && !e.data[1] || e.name == `scale` && e.data[0] == 1 && (e.data.length < 2 || e.data[1] == 1) || e.name == `matrix` && e.data[0] == 1 && e.data[3] == 1 && !(e.data[1] || e.data[2] || e.data[4] || e.data[5])));
var eMe = defineExports({
  description: () => nMe,
  fn: () => rMe,
  name: () => tMe
});
var tMe = `removeEmptyAttrs`;
var nMe = `removes empty attributes`;
var rMe = () => ({
  element: {
    enter: e => {
      for (let [t, n] of Object.entries(e.attributes)) n === `` && !P1.conditionalProcessing.has(t) && delete e.attributes[t];
    }
  }
});
var iMe = defineExports({
  description: () => oMe,
  fn: () => sMe,
  name: () => aMe
});
var aMe = `removeEmptyContainers`;
var oMe = `removes empty container elements`;
var sMe = e => {
  let t = zy(e),
    n = new Set(),
    r = new Map();
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `use`) for (let [n, i] of Object.entries(e.attributes)) {
          let a = rke(n, i);
          for (let n of a) {
            let i = r.get(n);
            i === void 0 && (i = [], r.set(n, i)), i.push({
              node: e,
              parent: t
            });
          }
        }
      },
      exit: (e, r) => {
        e.name === `svg` || !N1.container.has(e.name) || e.children.length !== 0 || e.name === `pattern` && Object.keys(e.attributes).length !== 0 || e.name === `mask` && e.attributes.id != null || r.type === `element` && r.name === `switch` || e.name === `g` && (e.attributes.filter != null || By(t, e).filter) || (M1(e, r), e.attributes.id && n.add(e.attributes.id));
      }
    },
    root: {
      exit: () => {
        for (let e of n) {
          let t = r.get(e);
          if (t) for (let e of t) M1(e.node, e.parent);
        }
      }
    }
  };
};
var cMe = defineExports({
  description: () => uMe,
  fn: () => fMe,
  name: () => lMe
});
var lMe = `mergePaths`;
var uMe = `merges multiple paths in one if possible`;
function dMe(e, t) {
  let n = e[t];
  return n?.type === `static` && Gy(n.value);
}

var fMe = (e, t) => {
  let {
      force: n = false,
      floatPrecision: r = 3,
      noSpaceAfterFlags: i = false
    } = t,
    a = zy(e);
  return {
    element: {
      enter: e => {
        if (e.children.length <= 1) return;
        let t = [],
          o = e.children[0],
          s = null,
          c = (e, t) => {
            WAe(e, t, {
              floatPrecision: r,
              noSpaceAfterFlags: i
            }), s = null;
          };
        for (let r = 1; r < e.children.length; r++) {
          let i = e.children[r];
          if (o.type !== `element` || o.name !== `path` || o.children.length !== 0 || o.attributes.d == null) {
            s && o.type === `element` && c(o, s), o = i;
            continue;
          }
          if (i.type !== `element` || i.name !== `path` || i.children.length !== 0 || i.attributes.d == null) {
            s && c(o, s), o = i;
            continue;
          }
          let l = By(a, i);
          if (l[`marker-start`] || l[`marker-mid`] || l[`marker-end`] || l[`clip-path`] || l.mask || l[`mask-image`] || [`fill`, `filter`, `stroke`].some(e => dMe(l, e))) {
            s && c(o, s), o = i;
            continue;
          }
          let u = Object.keys(i.attributes);
          if (u.length !== Object.keys(o.attributes).length || u.some(e => e !== `d` && o.type === `element` && o.attributes[e] !== i.attributes[e])) {
            s && c(o, s), o = i;
            continue;
          }
          let d = s != null,
            f = Xy(i);
          s ??= Xy(o), n || !GAe(s, f) ? (s.push(...f), t.push(i)) : (d && c(o, s), o = i, s = null);
        }
        s && o.type === `element` && c(o, s), e.children = e.children.filter(e => !t.includes(e));
      }
    }
  };
};
var pMe = defineExports({
  description: () => hMe,
  fn: () => gMe,
  name: () => mMe
});
var mMe = `removeUnusedNS`;
var hMe = `removes unused namespaces declaration`;
var gMe = () => {
  let e = new Set();
  return {
    element: {
      enter: (t, n) => {
        if (t.name === `svg` && n.type === `root`) {
          for (let n of Object.keys(t.attributes)) if (n.startsWith(`xmlns:`)) {
            let t = n.slice(6);
            e.add(t);
          }
        }
        if (e.size !== 0) {
          if (t.name.includes(`:`)) {
            let [n] = t.name.split(`:`);
            e.has(n) && e.delete(n);
          }
          for (let n of Object.keys(t.attributes)) if (n.includes(`:`)) {
            let [t] = n.split(`:`);
            e.delete(t);
          }
        }
      },
      exit: (t, n) => {
        if (t.name === `svg` && n.type === `root`) for (let n of e) delete t.attributes[`xmlns:${n}`];
      }
    }
  };
};
var _Me = defineExports({
  description: () => yMe,
  fn: () => bMe,
  name: () => vMe
});
var vMe = `sortAttrs`;
var yMe = `Sort element attributes for better compression`;
var bMe = (e, t) => {
  let {
      order: n = [`id`, `width`, `height`, `x`, `x1`, `x2`, `y`, `y1`, `y2`, `cx`, `cy`, `r`, `fill`, `stroke`, `marker`, `d`, `points`],
      xmlnsOrder: r = `front`
    } = t,
    i = e => {
      if (r === `front`) {
        if (e === `xmlns`) return 3;
        if (e.startsWith(`xmlns:`)) return 2;
      }
      return +!!e.includes(`:`);
    },
    a = ([e], [t]) => {
      let r = i(e),
        a = i(t) - r;
      if (a !== 0) return a;
      let [o] = e.split(`-`),
        [s] = t.split(`-`);
      if (o !== s) {
        let e = +!!n.includes(o),
          t = +!!n.includes(s);
        if (e === 1 && t === 1) return n.indexOf(o) - n.indexOf(s);
        let r = t - e;
        if (r !== 0) return r;
      }
      return e < t ? -1 : 1;
    };
  return {
    element: {
      enter: e => {
        let t = Object.entries(e.attributes);
        t.sort(a);
        let n = {};
        for (let [e, r] of t) n[e] = r;
        e.attributes = n;
      }
    }
  };
};
var xMe = defineExports({
  description: () => CMe,
  fn: () => wMe,
  name: () => SMe
});
var SMe = `sortDefsChildren`;
var CMe = `Sorts children of <defs> to improve compression`;
var wMe = () => ({
  element: {
    enter: e => {
      if (e.name === `defs`) {
        let t = new Map();
        for (let n of e.children) if (n.type === `element`) {
          let e = t.get(n.name);
          e == null ? t.set(n.name, 1) : t.set(n.name, e + 1);
        }
        e.children.sort((e, n) => {
          if (e.type !== `element` || n.type !== `element`) return 0;
          let r = t.get(e.name),
            i = t.get(n.name);
          if (r != null && i != null) {
            let e = i - r;
            if (e !== 0) return e;
          }
          let a = n.name.length - e.name.length;
          return a === 0 ? e.name === n.name ? 0 : e.name > n.name ? -1 : 1 : a;
        });
      }
    }
  }
});
var TMe = defineExports({
  description: () => DMe,
  fn: () => kMe,
  name: () => EMe
});
var EMe = `removeDesc`;
var DMe = `removes <desc>`;
var OMe = /^(Created with|Created using)/;
var kMe = (e, t) => {
  let {
    removeAny: n = false
  } = t;
  return {
    element: {
      enter: (e, t) => {
        e.name === `desc` && (n || e.children.length === 0 || e.children[0].type === `text` && OMe.test(e.children[0].value)) && M1(e, t);
      }
    }
  };
};
var AMe = Tde({
  name: `preset-default`,
  plugins: [lme, pme, _me, SOe, OOe, MOe, IOe, UOe, qOe, ike, cke, _ke, Ske, Oke, Lke, Wke, Jke, Qke, dAe, gAe, bAe, TAe, kAe, NAe, RAe, Sje, Gje, eMe, iMe, cMe, pMe, _Me, xMe, TMe]
});
var jMe = defineExports({
  description: () => NMe,
  fn: () => FMe,
  name: () => MMe
});
var MMe = `addAttributesToSVGElement`;
var NMe = `adds attributes to an outer <svg> element`;
var PMe = `Error in plugin "addAttributesToSVGElement": absent parameters.
It should have a list of "attributes" or one "attribute".
Config example:

plugins: [
  {
    name: 'addAttributesToSVGElement',
    params: {
      attribute: "mySvg"
    }
  }
]

plugins: [
  {
    name: 'addAttributesToSVGElement',
    params: {
      attributes: ["mySvg", "size-big"]
    }
  }
]

plugins: [
  {
    name: 'addAttributesToSVGElement',
    params: {
      attributes: [
        {
          focusable: false
        },
        {
          'data-image': icon
        }
      ]
    }
  }
]
`;
var FMe = (e, t) => {
  if (!Array.isArray(t.attributes) && !t.attribute) return console.error(PMe), null;
  let n = t.attributes || [t.attribute];
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `svg` && t.type === `root`) {
          for (let t of n) if (typeof t == `string` && (e.attributes[t] ?? (e.attributes[t] = void 0)), typeof t == `object`) for (let n of Object.keys(t)) e.attributes[n] ?? (e.attributes[n] = t[n]);
        }
      }
    }
  };
};
var IMe = defineExports({
  description: () => RMe,
  fn: () => BMe,
  name: () => LMe
});
var LMe = `addClassesToSVGElement`;
var RMe = `adds classnames to an outer <svg> element`;
var zMe = `Error in plugin "addClassesToSVGElement": absent parameters.
It should have a list of classes in "classNames" or one "className".
Config example:

plugins: [
  {
    name: "addClassesToSVGElement",
    params: {
      className: "mySvg"
    }
  }
]

plugins: [
  {
    name: "addClassesToSVGElement",
    params: {
      classNames: ["mySvg", "size-big"]
    }
  }
]
`;
var BMe = (e, t, n) => {
  if (!(Array.isArray(t.classNames) && t.classNames.length !== 0) && !t.className) return console.error(zMe), null;
  let r = t.classNames || [t.className];
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `svg` && t.type === `root`) {
          let t = new Set(e.attributes.class == null ? null : e.attributes.class.split(` `));
          for (let i of r) if (i != null) {
            let r = typeof i == `string` ? i : i(e, n);
            t.add(r);
          }
          e.attributes.class = Array.from(t).join(` `);
        }
      }
    }
  };
};
var VMe = defineExports({
  description: () => UMe,
  fn: () => qMe,
  name: () => HMe
});
var HMe = `cleanupListOfValues`;
var UMe = `rounds list of values to the fixed precision`;
var WMe = /^([-+]?\d*\.?\d+([eE][-+]?\d+)?)(px|pt|pc|mm|cm|m|in|ft|em|ex|%)?$/;
var GMe = /\s+,?\s*|,\s*/;
var KMe = {
  cm: 96 / 2.54,
  mm: 96 / 25.4,
  in: 96,
  pt: 4 / 3,
  pc: 16,
  px: 1
};
var qMe = (e, t) => {
  let {
      floatPrecision: n = 3,
      leadingZero: r = true,
      defaultPx: i = true,
      convertToPx: a = true
    } = t,
    o = e => {
      let t = [];
      for (let o of e.split(GMe)) {
        let e = o.match(WMe),
          s = o.match(/new/);
        if (e) {
          let o = Number(Number(e[1]).toFixed(n)),
            s = e[3] || ``;
          if (a && s && s in KMe) {
            let t = Number((KMe[s] * Number(e[1])).toFixed(n));
            t.toString().length < e[0].length && (o = t, s = `px`);
          }
          let c;
          c = r ? Uy(o) : o.toString(), i && s === `px` && (s = ``), t.push(c + s);
        } else s ? t.push(`new`) : o && t.push(o);
      }
      return t.join(` `);
    };
  return {
    element: {
      enter: e => {
        e.attributes.points != null && (e.attributes.points = o(e.attributes.points)), e.attributes[`enable-background`] != null && (e.attributes[`enable-background`] = o(e.attributes[`enable-background`])), e.attributes.viewBox != null && (e.attributes.viewBox = o(e.attributes.viewBox)), e.attributes[`stroke-dasharray`] != null && (e.attributes[`stroke-dasharray`] = o(e.attributes[`stroke-dasharray`])), e.attributes.dx != null && (e.attributes.dx = o(e.attributes.dx)), e.attributes.dy != null && (e.attributes.dy = o(e.attributes.dy)), e.attributes.x != null && (e.attributes.x = o(e.attributes.x)), e.attributes.y != null && (e.attributes.y = o(e.attributes.y));
      }
    }
  };
};
var JMe = defineExports({
  description: () => XMe,
  fn: () => ZMe,
  name: () => YMe
});
var YMe = `convertOneStopGradients`;
var XMe = `converts one-stop (single color) gradients to a plain color`;
var ZMe = e => {
  let t = zy(e),
    n = new Set(),
    r = new Map(),
    i = new Map(),
    a = 0;
  return {
    element: {
      enter: (o, s) => {
        if (o.attributes[`xlink:href`] != null && a++, o.name === `defs`) {
          r.set(o, s);
          return;
        }
        if (o.name !== `linearGradient` && o.name !== `radialGradient`) return;
        let c = o.children.filter(e => e.type === `element` && e.name === `stop`),
          l = o.attributes[`xlink:href`] || o.attributes.href,
          u = c.length === 0 && l != null && l.startsWith(`#`) ? sme(e, l) : o;
        if (u == null || u.type !== `element`) {
          i.set(o, s);
          return;
        }
        let d = u.children.filter(e => e.type === `element` && e.name === `stop`);
        if (d.length !== 1 || d[0].type !== `element`) return;
        s.type === `element` && s.name === `defs` && n.add(s), i.set(o, s);
        let f,
          p = By(t, d[0])[`stop-color`];
        p != null && p.type === `static` && (f = p.value);
        let m = `url(#${o.attributes.id})`,
          h = j1(e, [...jme].map(e => `[${e}="${m}"]`).join(`,`));
        for (let e of h) if (e.type === `element`) for (let t of jme) e.attributes[t] === m && (f == null ? delete e.attributes[t] : e.attributes[t] = f);
        let g = j1(e, `[style*=${m}]`);
        for (let e of g) e.type === `element` && (e.attributes.style = e.attributes.style.replace(m, f || wme.presentation[`stop-color`]));
      },
      exit: e => {
        if (e.name === `svg`) {
          for (let [e, t] of i.entries()) e.attributes[`xlink:href`] != null && a--, M1(e, t);
          a === 0 && delete e.attributes[`xmlns:xlink`];
          for (let [e, t] of r.entries()) n.has(e) && e.children.length === 0 && M1(e, t);
        }
      }
    }
  };
};
var QMe = defineExports({
  description: () => eNe,
  fn: () => sNe,
  name: () => $Me
});
var $Me = `convertStyleToAttrs`;
var eNe = `converts style to attributes`;
var u2 = (...e) => `(?:` + e.join(`|`) + `)`;
var tNe = P1.presentation;
var d2 = `\\\\(?:[0-9a-f]{1,6}\\s?|\\r\\n|.)`;
var nNe = `\\s*(` + u2(`[^:;\\\\]`, d2) + `*?)\\s*`;
var f2 = `'(?:[^'\\n\\r\\\\]|` + d2 + `)*?(?:'|$)`;
var p2 = `"(?:[^"\\n\\r\\\\]|` + d2 + `)*?(?:"|$)`;
var rNe = RegExp(`^` + u2(f2, p2) + `$`);
var iNe = `\\s*(` + u2(`[^!'"();\\\\]+?`, d2, f2, p2, `\\(` + u2(`[^'"()\\\\]+`, d2, f2, p2) + `*?\\)`, `[^;]*?`) + `*?)`;
var aNe = RegExp(nNe + `:` + iNe + `(\\s*!important(?![-(\\w]))?\\s*(?:;\\s*|$)`, `ig`);
var oNe = new RegExp(u2(d2, f2, p2, `/\\*[^]*?\\*/`), `ig`);
var sNe = (e, t) => {
  let {
    keepImportant: n = false
  } = t;
  return {
    element: {
      enter: e => {
        if (e.attributes.style != null) {
          let r = [],
            i = {},
            a = e.attributes.style.replace(oNe, e => e[0] == `/` ? `` : e[0] == `\\` && /[-g-z]/i.test(e[1]) ? e[1] : e);
          aNe.lastIndex = 0;
          for (var t; t = aNe.exec(a);) n && t[3] || r.push([t[1], t[2]]);
          r.length && (r = r.filter(function (e) {
            if (e[0]) {
              let t = e[0].toLowerCase(),
                n = e[1];
              if (rNe.test(n) && (n = n.slice(1, -1)), tNe.has(t)) return i[t] = n, false;
            }
            return true;
          }), Object.assign(e.attributes, i), r.length ? e.attributes.style = r.map(e => e.join(`:`)).join(`;`) : delete e.attributes.style);
        }
      }
    }
  };
};
var cNe = defineExports({
  description: () => uNe,
  fn: () => gNe,
  name: () => lNe
});
var lNe = `prefixIds`;
var uNe = `prefix IDs`;
var dNe = e => {
  let t = /[/\\]?([^/\\]+)$/.exec(e);
  return t ? t[1] : ``;
};
var fNe = e => e.replace(/[. ]/g, `_`);
var pNe = e => e.startsWith(`"`) && e.endsWith(`"`) || e.startsWith(`'`) && e.endsWith(`'`) ? e.slice(1, -1) : e;
var m2 = (e, t) => {
  let n = e(t);
  return t.startsWith(n) ? t : n + t;
};
var mNe = (e, t) => t.startsWith(`#`) ? `#` + m2(e, t.slice(1)) : null;
var hNe = (e, t, n, r, i, a) => {
  if (typeof r == `function`) {
    let o = a.get(e);
    return o ?? (o = r(t, n) + i, a.set(e, o)), o;
  }
  return typeof r == `string` ? r + i : r === false ? `` : n.path != null && n.path.length > 0 ? fNe(dNe(n.path)) + i : `prefix` + i;
};
var gNe = (e, t, n) => {
  let {
      delim: r = `__`,
      prefix: i,
      prefixIds: a = true,
      prefixClassNames: o = true
    } = t,
    s = new Map();
  return {
    element: {
      enter: e => {
        let t = t => hNe(t, e, n, i, r, s);
        if (e.name === `style`) {
          if (e.children.length === 0) return;
          for (let n of e.children) {
            if (n.type !== `text` && n.type !== `cdata`) continue;
            let e = n.value,
              r;
            try {
              r = ov(e, {
                parseValue: true,
                parseCustomProperty: false
              });
            } catch {
              return;
            }
            cv(r, e => {
              if (a && e.type === `IdSelector` || o && e.type === `ClassSelector`) e.name = m2(t, e.name);else if (e.type === `Url` && e.value.length > 0) {
                let n = mNe(t, pNe(e.value));
                n != null && (e.value = n);
              }
            }), n.value = sv(r);
          }
        }
        a && e.attributes.id != null && e.attributes.id.length !== 0 && (e.attributes.id = m2(t, e.attributes.id)), o && e.attributes.class != null && e.attributes.class.length !== 0 && (e.attributes.class = e.attributes.class.split(/\s+/).map(e => m2(t, e)).join(` `));
        for (let n of [`href`, `xlink:href`]) if (e.attributes[n] != null && e.attributes[n].length !== 0) {
          let r = mNe(t, e.attributes[n]);
          r != null && (e.attributes[n] = r);
        }
        for (let n of F1) e.attributes[n] != null && e.attributes[n].length !== 0 && (e.attributes[n] = e.attributes[n].replace(/\burl\((["'])?(#.+?)\1\)/gi, (e, n, r) => {
          let i = mNe(t, r);
          return i == null ? e : `url(${i})`;
        }));
        for (let n of [`begin`, `end`]) if (e.attributes[n] != null && e.attributes[n].length !== 0) {
          let r = e.attributes[n].split(/\s*;\s+/).map(e => {
            if (e.endsWith(`.end`) || e.endsWith(`.start`)) {
              let [n, r] = e.split(`.`);
              return `${m2(t, n)}.${r}`;
            }
            return e;
          });
          e.attributes[n] = r.join(`; `);
        }
      }
    }
  };
};
var _Ne = defineExports({
  description: () => yNe,
  fn: () => bNe,
  name: () => vNe
});
var vNe = `removeAttributesBySelector`;
var yNe = `removes attributes of elements that match a css selector`;
var bNe = (e, t) => {
  let n = Array.isArray(t.selectors) ? t.selectors : [t];
  for (let {
    selector: t,
    attributes: r
  } of n) {
    let n = j1(e, t);
    for (let e of n) if (e.type === `element`) {
      if (Array.isArray(r)) for (let t of r) delete e.attributes[t];else delete e.attributes[r];
    }
  }
  return {};
};
var xNe = defineExports({
  description: () => CNe,
  fn: () => ENe,
  name: () => SNe
});
var SNe = `removeAttrs`;
var CNe = `removes specified attributes`;
var wNe = `:`;
var TNe = `Warning: The plugin "removeAttrs" requires the "attrs" parameter.
It should have a pattern to remove, otherwise the plugin is a noop.
Config example:

plugins: [
  {
    name: "removeAttrs",
    params: {
      attrs: "(fill|stroke)"
    }
  }
]
`;
var ENe = (e, t) => {
  if (t.attrs === void 0) return console.warn(TNe), null;
  let n = typeof t.elemSeparator == `string` ? t.elemSeparator : wNe,
    r = typeof t.preserveCurrentColor == `boolean` && t.preserveCurrentColor,
    i = Array.isArray(t.attrs) ? t.attrs : [t.attrs];
  return {
    element: {
      enter: e => {
        for (let t of i) {
          t.includes(n) ? t.split(n).length < 3 && (t = [t, `.*`].join(n)) : t = [`.*`, t, `.*`].join(n);
          let i = t.split(n).map(e => (e === `*` && (e = `.*`), new RegExp([`^`, e, `$`].join(``), `i`)));
          if (i[0].test(e.name)) for (let [t, n] of Object.entries(e.attributes)) {
            let a = n.toLowerCase() === `currentcolor`;
            !(r && t == `fill` && a) && !(r && t == `stroke` && a) && i[1].test(t) && i[2].test(n) && delete e.attributes[t];
          }
        }
      }
    }
  };
};
var DNe = defineExports({
  description: () => kNe,
  fn: () => ANe,
  name: () => ONe
});
var ONe = `removeDimensions`;
var kNe = `removes width and height in presence of viewBox (opposite to removeViewBox)`;
var ANe = () => ({
  element: {
    enter: e => {
      if (e.name === `svg`) {
        if (e.attributes.viewBox != null) delete e.attributes.width, delete e.attributes.height;else if (e.attributes.width != null && e.attributes.height != null && Number.isNaN(Number(e.attributes.width)) === false && Number.isNaN(Number(e.attributes.height)) === false) {
          let t = Number(e.attributes.width),
            n = Number(e.attributes.height);
          e.attributes.viewBox = `0 0 ${t} ${n}`, delete e.attributes.width, delete e.attributes.height;
        }
      }
    }
  }
});
var jNe = defineExports({
  description: () => NNe,
  fn: () => PNe,
  name: () => MNe
});
var MNe = `removeElementsByAttr`;
var NNe = `removes arbitrary elements by ID or className`;
var PNe = (e, t) => {
  let n = t.id == null ? [] : Array.isArray(t.id) ? t.id : [t.id],
    r = t.class == null ? [] : Array.isArray(t.class) ? t.class : [t.class];
  return {
    element: {
      enter: (e, t) => {
        if (e.attributes.id != null && n.length !== 0 && n.includes(e.attributes.id) && M1(e, t), e.attributes.class && r.length !== 0) {
          let n = e.attributes.class.split(` `);
          for (let i of r) if (n.includes(i)) {
            M1(e, t);
            break;
          }
        }
      }
    }
  };
};
var FNe = defineExports({
  description: () => LNe,
  fn: () => RNe,
  name: () => INe
});
var INe = `removeOffCanvasPaths`;
var LNe = `removes elements that are drawn outside of the viewBox`;
var RNe = () => {
  let e = null;
  return {
    element: {
      enter: (t, n) => {
        if (t.name === `svg` && n.type === `root`) {
          let n = ``;
          t.attributes.viewBox == null ? t.attributes.height != null && t.attributes.width != null && (n = `0 0 ${t.attributes.width} ${t.attributes.height}`) : n = t.attributes.viewBox, n = n.replace(/[,+]|px/g, ` `).replace(/\s+/g, ` `).replace(/^\s*|\s*$/g, ``);
          let r = /^(-?\d*\.?\d+) (-?\d*\.?\d+) (\d*\.?\d+) (\d*\.?\d+)$/.exec(n);
          if (r == null) return;
          let i = Number.parseFloat(r[1]),
            a = Number.parseFloat(r[2]),
            o = Number.parseFloat(r[3]),
            s = Number.parseFloat(r[4]);
          e = {
            left: i,
            top: a,
            right: i + o,
            bottom: a + s,
            width: o,
            height: s
          };
        }
        if (t.attributes.transform != null) return a1;
        if (t.name === `path` && t.attributes.d != null && e != null) {
          let r = lAe(t.attributes.d),
            i = false;
          for (let t of r) if (t.command === `M`) {
            let [n, r] = t.args;
            n >= e.left && n <= e.right && r >= e.top && r <= e.bottom && (i = true);
          }
          if (i) return;
          r.length === 2 && r.push({
            command: `z`,
            args: []
          });
          let {
            left: a,
            top: o,
            width: s,
            height: c
          } = e;
          GAe([{
            command: `M`,
            args: [a, o]
          }, {
            command: `h`,
            args: [s]
          }, {
            command: `v`,
            args: [c]
          }, {
            command: `H`,
            args: [a]
          }, {
            command: `z`,
            args: []
          }], r) === false && M1(t, n);
        }
      }
    }
  };
};
var zNe = defineExports({
  description: () => VNe,
  fn: () => HNe,
  name: () => BNe
});
var BNe = `removeRasterImages`;
var VNe = `removes raster images`;
var HNe = () => ({
  element: {
    enter: (e, t) => {
      e.name === `image` && e.attributes[`xlink:href`] != null && /(\.|image\/)(jpe?g|png|gif)/.test(e.attributes[`xlink:href`]) && M1(e, t);
    }
  }
});
var UNe = defineExports({
  description: () => GNe,
  fn: () => qNe,
  name: () => WNe
});
var WNe = `removeScripts`;
var GNe = `removes scripts`;
var KNe = [...P1.animationEvent, ...P1.documentEvent, ...P1.documentElementEvent, ...P1.globalEvent, ...P1.graphicalEvent];
var qNe = () => ({
  element: {
    enter: (e, t) => {
      if (e.name === `script`) M1(e, t);else for (let t of KNe) e.attributes[t] != null && delete e.attributes[t];
    },
    exit: (e, t) => {
      if (e.name === `a`) {
        for (let n of Object.keys(e.attributes)) if (n === `href` || n.endsWith(`:href`)) {
          if (e.attributes[n] == null || !e.attributes[n].trimStart().startsWith(`javascript:`)) continue;
          let r = t.children.indexOf(e),
            i = e.children.filter(e => e.type !== `text`);
          t.children.splice(r, 1, ...i);
        }
      }
    }
  }
});
var JNe = defineExports({
  description: () => XNe,
  fn: () => ZNe,
  name: () => YNe
});
var YNe = `removeStyleElement`;
var XNe = `removes <style> element`;
var ZNe = () => ({
  element: {
    enter: (e, t) => {
      e.name === `style` && M1(e, t);
    }
  }
});
var QNe = defineExports({
  description: () => ePe,
  fn: () => tPe,
  name: () => $Ne
});
var $Ne = `removeTitle`;
var ePe = `removes <title>`;
var tPe = () => ({
  element: {
    enter: (e, t) => {
      e.name === `title` && M1(e, t);
    }
  }
});
var nPe = defineExports({
  description: () => iPe,
  fn: () => oPe,
  name: () => rPe
});
var rPe = `removeViewBox`;
var iPe = `removes viewBox attribute when possible`;
var aPe = new Set([`pattern`, `svg`, `symbol`]);
var oPe = () => ({
  element: {
    enter: (e, t) => {
      if (aPe.has(e.name) && e.attributes.viewBox != null && e.attributes.width != null && e.attributes.height != null) {
        if (e.name === `svg` && t.type !== `root`) return;
        let n = e.attributes.viewBox.split(/[ ,]+/g);
        n[0] === `0` && n[1] === `0` && e.attributes.width.replace(/px$/, ``) === n[2] && e.attributes.height.replace(/px$/, ``) === n[3] && delete e.attributes.viewBox;
      }
    }
  }
});
var sPe = defineExports({
  description: () => lPe,
  fn: () => mPe,
  name: () => cPe
});
var cPe = `removeXlink`;
var lPe = `remove xlink namespace and replaces attributes with the SVG 2 equivalent where applicable`;
var uPe = `http://www.w3.org/1999/xlink`;
var dPe = {
  new: `_blank`,
  replace: `_self`
};
var fPe = new Set([`cursor`, `filter`, `font-face-uri`, `glyphRef`, `tref`]);
var pPe = (e, t, n) => t.map(e => `${e}:${n}`).filter(t => e.attributes[t] != null);
var mPe = (e, t) => {
  let {
      includeLegacy: n
    } = t,
    r = [],
    i = [],
    a = [];
  return {
    element: {
      enter: e => {
        for (let [t, n] of Object.entries(e.attributes)) if (t.startsWith(`xmlns:`)) {
          let e = t.split(`:`, 2)[1];
          if (n === uPe) {
            r.push(e);
            continue;
          }
          r.includes(e) && i.push(e);
        }
        if (i.some(e => r.includes(e))) return;
        let t = pPe(e, r, `show`),
          o = e.attributes.target != null;
        for (let n = t.length - 1; n >= 0; n--) {
          let r = t[n],
            i = dPe[e.attributes[r]];
          o || i == null ? delete e.attributes[r] : (i !== Eme[e.name]?.defaults?.target && (e.attributes.target = i), delete e.attributes[r], o = true);
        }
        let s = pPe(e, r, `title`);
        for (let t = s.length - 1; t >= 0; t--) {
          let n = s[t],
            r = e.attributes[n];
          if (e.children.filter(e => e.type === `element` && e.name === `title`).length > 0) {
            delete e.attributes[n];
            continue;
          }
          let i = {
            type: `element`,
            name: `title`,
            attributes: {},
            children: [{
              type: `text`,
              value: r
            }]
          };
          Object.defineProperty(i, "parentNode", {
            writable: true,
            value: e
          }), e.children.unshift(i), delete e.attributes[n];
        }
        let c = pPe(e, r, `href`);
        if (c.length > 0 && fPe.has(e.name) && !n) c.map(e => e.split(`:`, 1)[0]).forEach(e => a.push(e));else for (let t = c.length - 1; t >= 0; t--) {
          let n = c[t],
            r = e.attributes[n];
          e.attributes.href ?? (e.attributes.href = r), delete e.attributes[n];
        }
      },
      exit: e => {
        for (let [t, o] of Object.entries(e.attributes)) {
          let [s, c] = t.split(`:`, 2);
          if (r.includes(s) && !i.includes(s) && !a.includes(s) && !n) delete e.attributes[t];else if (t.startsWith(`xmlns:`) && !a.includes(c)) {
            if (o === uPe) {
              let n = r.indexOf(c);
              r.splice(n, 1), delete e.attributes[t];
              continue;
            }
            if (i.includes(s)) {
              let e = i.indexOf(c);
              i.splice(e, 1);
            }
          }
        }
      }
    }
  };
};
var hPe = defineExports({
  description: () => _Pe,
  fn: () => vPe,
  name: () => gPe
});
var gPe = `removeXMLNS`;
var _Pe = `removes xmlns attribute (for inline svg)`;
var vPe = () => ({
  element: {
    enter: e => {
      e.name === `svg` && delete e.attributes.xmlns;
    }
  }
});
var yPe = defineExports({
  description: () => xPe,
  fn: () => SPe,
  name: () => bPe
});
var bPe = `reusePaths`;
var xPe = `Finds <path> elements with the same d, fill, and stroke, and converts them to <use> elements referencing a single <path> def.`;
var SPe = e => {
  let t = zy(e),
    n = new Map(),
    r,
    i = new Set();
  return {
    element: {
      enter: (e, t) => {
        if (e.name === `path` && e.attributes.d != null) {
          let t = e.attributes.d,
            r = e.attributes.fill || ``,
            i = e.attributes.stroke || ``,
            a = t + `;s:` + i + `;f:` + r,
            o = n.get(a);
          o ?? (o = [], n.set(a, o)), o.push(e);
        }
        if (r == null && e.name === `defs` && t.type === `element` && t.name === `svg` && (r = e), e.name === `use`) for (let t of [`href`, `xlink:href`]) {
          let n = e.attributes[t];
          n != null && n.startsWith(`#`) && n.length > 1 && i.add(n.slice(1));
        }
      },
      exit: (e, a) => {
        if (e.name === `svg` && a.type === `root`) {
          let a = r;
          a ??= {
            type: `element`,
            name: `defs`,
            attributes: {},
            children: []
          };
          let o = 0;
          for (let r of n.values()) if (r.length > 1) {
            let n = {
              type: `element`,
              name: `path`,
              attributes: {},
              children: []
            };
            for (let e of [`fill`, `stroke`, `d`]) r[0].attributes[e] != null && (n.attributes[e] = r[0].attributes[e]);
            let s = r[0].attributes.id;
            s == null || i.has(s) || t.rules.some(e => e.selector === `#${s}`) ? n.attributes.id = `reuse-` + o++ : (n.attributes.id = s, delete r[0].attributes.id), a.children.push(n);
            for (let t of r) {
              if (delete t.attributes.d, delete t.attributes.stroke, delete t.attributes.fill, a.children.includes(t) && t.children.length === 0) {
                if (Object.keys(t.attributes).length === 0) {
                  M1(t, a);
                  continue;
                }
                if (Object.keys(t.attributes).length === 1 && t.attributes.id != null) {
                  M1(t, a);
                  let r = `[xlink\\:href=#${t.attributes.id}], [href=#${t.attributes.id}]`;
                  for (let t of j1(e, r)) if (t.type === `element`) for (let e of [`href`, `xlink:href`]) t.attributes[e] != null && (t.attributes[e] = `#` + n.attributes.id);
                  continue;
                }
              }
              t.name = `use`, t.attributes[`xlink:href`] = `#` + n.attributes.id;
            }
          }
          a.children.length !== 0 && (e.attributes[`xmlns:xlink`] ?? (e.attributes[`xmlns:xlink`] = `http://www.w3.org/1999/xlink`), r ?? e.children.unshift(a));
        }
      }
    }
  };
};
var CPe = Object.freeze([AMe, jMe, IMe, IOe, Qke, cke, VMe, Ske, RAe, Oke, TAe, JMe, Sje, bAe, QMe, Gje, qOe, cMe, UOe, ike, kAe, NAe, cNe, _Ne, xNe, _me, SOe, TMe, DNe, lme, MOe, jNe, eMe, iMe, gAe, dAe, OOe, Wke, FNe, zNe, UNe, JNe, QNe, Lke, pMe, _ke, Jke, nPe, sPe, hPe, pme, yPe, _Me, xMe]);
var wPe = toESModule(createCommonJS((e, t, n) => {
  (function (e) {
    e.parser = function (e, t) {
      return new n(e, t);
    }, e.SAXParser = n, e.SAXStream = u, e.createStream = c, e.MAX_BUFFER_LENGTH = 65536;
    var t = [`comment`, `sgmlDecl`, `textNode`, `tagName`, `doctype`, `procInstName`, `procInstBody`, `entity`, `attribName`, `attribValue`, `cdata`, `script`];
    e.EVENTS = [`text`, `processinginstruction`, `sgmldeclaration`, `doctype`, `comment`, `opentagstart`, `attribute`, `opentag`, `closetag`, `opencdata`, `cdata`, `closecdata`, `error`, `end`, `ready`, `script`, `opennamespace`, `closenamespace`];
    function n(t, r) {
      if (!(this instanceof n)) return new n(t, r);
      var a = this;
      i(a), a.q = a.c = ``, a.bufferCheckPosition = e.MAX_BUFFER_LENGTH, a.encoding = null, a.opt = r || {}, a.opt.lowercase = a.opt.lowercase || a.opt.lowercasetags, a.looseCase = a.opt.lowercase ? `toLowerCase` : `toUpperCase`, a.opt.maxEntityCount = a.opt.maxEntityCount || 512, a.opt.maxEntityDepth = a.opt.maxEntityDepth || 4, a.entityCount = a.entityDepth = 0, a.tags = [], a.closed = a.closedRoot = a.sawRoot = false, a.tag = a.error = null, a.strict = !!t, a.noscript = !!(t || a.opt.noscript), a.state = T.BEGIN, a.strictEntities = a.opt.strictEntities, a.ENTITIES = a.strictEntities ? Object.create(e.XML_ENTITIES) : Object.create(e.ENTITIES), a.attribList = [], a.opt.xmlns && (a.ns = Object.create(h)), a.opt.unquotedAttributeValues === void 0 && (a.opt.unquotedAttributeValues = !t), a.trackPosition = a.opt.position !== false, a.trackPosition && (a.position = a.line = a.column = 0), D(a, `onready`);
    }
    Object.create || (Object.create = function (e) {
      function t() {}
      return t.prototype = e, new t();
    }), Object.keys || (Object.keys = function (e) {
      var t = [];
      for (var n in e) e.hasOwnProperty(n) && t.push(n);
      return t;
    });
    function r(n) {
      for (var r = Math.max(e.MAX_BUFFER_LENGTH, 10), i = 0, a = 0, o = t.length; a < o; a++) {
        var s = n[t[a]].length;
        if (s > r) switch (t[a]) {
          case `textNode`:
            N(n);
            break;
          case `cdata`:
            M(n, `oncdata`, n.cdata), n.cdata = ``;
            break;
          case `script`:
            M(n, `onscript`, n.script), n.script = ``;
            break;
          default:
            F(n, `Max buffer length exceeded: ` + t[a]);
        }
        i = Math.max(i, s);
      }
      n.bufferCheckPosition = e.MAX_BUFFER_LENGTH - i + n.position;
    }
    function i(e) {
      for (var n = 0, r = t.length; n < r; n++) e[t[n]] = ``;
    }
    function a(e) {
      N(e), e.cdata !== `` && (M(e, `oncdata`, e.cdata), e.cdata = ``), e.script !== `` && (M(e, `onscript`, e.script), e.script = ``);
    }
    n.prototype = {
      end: function () {
        I(this);
      },
      write: ce,
      resume: function () {
        return this.error = null, this;
      },
      close: function () {
        return this.write(null);
      },
      flush: function () {
        a(this);
      }
    };
    var o;
    try {
      o = bde().Stream;
    } catch {
      o = function () {};
    }
    o ||= function () {};
    var s = e.EVENTS.filter(function (e) {
      return e !== `error` && e !== `end`;
    });
    function c(e, t) {
      return new u(e, t);
    }
    function l(e, t) {
      if (e.length >= 2) {
        if (e[0] === 255 && e[1] === 254) return `utf-16le`;
        if (e[0] === 254 && e[1] === 255) return `utf-16be`;
      }
      return e.length >= 3 && e[0] === 239 && e[1] === 187 && e[2] === 191 ? `utf8` : e.length >= 4 ? e[0] === 60 && e[1] === 0 && e[2] === 63 && e[3] === 0 ? `utf-16le` : e[0] === 0 && e[1] === 60 && e[2] === 0 && e[3] === 63 ? `utf-16be` : `utf8` : t ? `utf8` : null;
    }
    function u(e, t) {
      if (!(this instanceof u)) return new u(e, t);
      o.apply(this), this._parser = new n(e, t), this.writable = true, this.readable = true;
      var r = this;
      this._parser.onend = function () {
        r.emit(`end`);
      }, this._parser.onerror = function (e) {
        r.emit(`error`, e), r._parser.error = null;
      }, this._decoder = null, this._decoderBuffer = null, s.forEach(function (e) {
        Object.defineProperty(r, `on` + e, {
          get: function () {
            return r._parser[`on` + e];
          },
          set: function (t) {
            if (!t) return r.removeAllListeners(e), r._parser[`on` + e] = t, t;
            r.on(e, t);
          },
          enumerable: true,
          configurable: false
        });
      });
    }
    u.prototype = Object.create(o.prototype, {
      constructor: {
        value: u
      }
    }), u.prototype._decodeBuffer = function (e, t) {
      if (this._decoderBuffer &&= (e = Buffer.concat([this._decoderBuffer, e]), null), !this._decoder) {
        var n = l(e, t);
        if (!n) return this._decoderBuffer = e, ``;
        this._parser.encoding = n, this._decoder = new TextDecoder(n);
      }
      return this._decoder.decode(e, {
        stream: !t
      });
    }, u.prototype.write = function (e) {
      if (typeof Buffer == `function` && typeof Buffer.isBuffer == `function` && Buffer.isBuffer(e)) e = this._decodeBuffer(e, false);else if (this._decoderBuffer) {
        var t = this._decodeBuffer(Buffer.alloc(0), true);
        t && (this._parser.write(t), this.emit(`data`, t));
      }
      return this._parser.write(e.toString()), this.emit(`data`, e), true;
    }, u.prototype.end = function (e) {
      if (e && e.length && this.write(e), this._decoderBuffer) {
        var t = this._decodeBuffer(Buffer.alloc(0), true);
        t && (this._parser.write(t), this.emit(`data`, t));
      } else if (this._decoder) {
        var n = this._decoder.decode();
        n && (this._parser.write(n), this.emit(`data`, n));
      }
      return this._parser.end(), true;
    }, u.prototype.on = function (e, t) {
      var n = this;
      return !n._parser[`on` + e] && s.indexOf(e) !== -1 && (n._parser[`on` + e] = function () {
        var t = arguments.length === 1 ? [arguments[0]] : Array.apply(null, arguments);
        t.splice(0, 0, e), n.emit.apply(n, t);
      }), o.prototype.on.call(n, e, t);
    };
    var d = /^\[CDATA\[$/i,
      f = /^DOCTYPE$/i,
      p = `http://www.w3.org/XML/1998/namespace`,
      m = `http://www.w3.org/2000/xmlns/`,
      h = {
        xml: p,
        xmlns: m
      },
      g = /[:_A-Za-z\u00C0-\u00D6\u00D8-\u00F6\u00F8-\u02FF\u0370-\u037D\u037F-\u1FFF\u200C-\u200D\u2070-\u218F\u2C00-\u2FEF\u3001-\uD7FF\uF900-\uFDCF\uFDF0-\uFFFD]/,
      _ = /[:_A-Za-z\u00C0-\u00D6\u00D8-\u00F6\u00F8-\u02FF\u0370-\u037D\u037F-\u1FFF\u200C-\u200D\u2070-\u218F\u2C00-\u2FEF\u3001-\uD7FF\uF900-\uFDCF\uFDF0-\uFFFD\u00B7\u0300-\u036F\u203F-\u2040.\d-]/,
      v = /[#:_A-Za-z\u00C0-\u00D6\u00D8-\u00F6\u00F8-\u02FF\u0370-\u037D\u037F-\u1FFF\u200C-\u200D\u2070-\u218F\u2C00-\u2FEF\u3001-\uD7FF\uF900-\uFDCF\uFDF0-\uFFFD]/,
      y = /[#:_A-Za-z\u00C0-\u00D6\u00D8-\u00F6\u00F8-\u02FF\u0370-\u037D\u037F-\u1FFF\u200C-\u200D\u2070-\u218F\u2C00-\u2FEF\u3001-\uD7FF\uF900-\uFDCF\uFDF0-\uFFFD\u00B7\u0300-\u036F\u203F-\u2040.\d-]/;
    function b(e) {
      return e === ` ` || e === `
` || e === `\r` || e === `	`;
    }
    function x(e) {
      return e === `"` || e === `'`;
    }
    function S(e) {
      return e === `>` || b(e);
    }
    function C(e, t) {
      return e.test(t);
    }
    function w(e, t) {
      return !C(e, t);
    }
    var T = 0;
    for (var E in e.STATE = {
      BEGIN: T++,
      BEGIN_WHITESPACE: T++,
      TEXT: T++,
      TEXT_ENTITY: T++,
      OPEN_WAKA: T++,
      SGML_DECL: T++,
      SGML_DECL_QUOTED: T++,
      DOCTYPE: T++,
      DOCTYPE_QUOTED: T++,
      DOCTYPE_DTD: T++,
      DOCTYPE_DTD_QUOTED: T++,
      COMMENT_STARTING: T++,
      COMMENT: T++,
      COMMENT_ENDING: T++,
      COMMENT_ENDED: T++,
      CDATA: T++,
      CDATA_ENDING: T++,
      CDATA_ENDING_2: T++,
      PROC_INST: T++,
      PROC_INST_BODY: T++,
      PROC_INST_ENDING: T++,
      OPEN_TAG: T++,
      OPEN_TAG_SLASH: T++,
      ATTRIB: T++,
      ATTRIB_NAME: T++,
      ATTRIB_NAME_SAW_WHITE: T++,
      ATTRIB_VALUE: T++,
      ATTRIB_VALUE_QUOTED: T++,
      ATTRIB_VALUE_CLOSED: T++,
      ATTRIB_VALUE_UNQUOTED: T++,
      ATTRIB_VALUE_ENTITY_Q: T++,
      ATTRIB_VALUE_ENTITY_U: T++,
      CLOSE_TAG: T++,
      CLOSE_TAG_SAW_WHITE: T++,
      SCRIPT: T++,
      SCRIPT_ENDING: T++
    }, e.XML_ENTITIES = Object.assign(Object.create(null), {
      amp: `&`,
      gt: `>`,
      lt: `<`,
      quot: `"`,
      apos: `'`
    }), e.ENTITIES = Object.assign(Object.create(null), {
      amp: `&`,
      gt: `>`,
      lt: `<`,
      quot: `"`,
      apos: `'`,
      AElig: 198,
      Aacute: 193,
      Acirc: 194,
      Agrave: 192,
      Aring: 197,
      Atilde: 195,
      Auml: 196,
      Ccedil: 199,
      ETH: 208,
      Eacute: 201,
      Ecirc: 202,
      Egrave: 200,
      Euml: 203,
      Iacute: 205,
      Icirc: 206,
      Igrave: 204,
      Iuml: 207,
      Ntilde: 209,
      Oacute: 211,
      Ocirc: 212,
      Ograve: 210,
      Oslash: 216,
      Otilde: 213,
      Ouml: 214,
      THORN: 222,
      Uacute: 218,
      Ucirc: 219,
      Ugrave: 217,
      Uuml: 220,
      Yacute: 221,
      aacute: 225,
      acirc: 226,
      aelig: 230,
      agrave: 224,
      aring: 229,
      atilde: 227,
      auml: 228,
      ccedil: 231,
      eacute: 233,
      ecirc: 234,
      egrave: 232,
      eth: 240,
      euml: 235,
      iacute: 237,
      icirc: 238,
      igrave: 236,
      iuml: 239,
      ntilde: 241,
      oacute: 243,
      ocirc: 244,
      ograve: 242,
      oslash: 248,
      otilde: 245,
      ouml: 246,
      szlig: 223,
      thorn: 254,
      uacute: 250,
      ucirc: 251,
      ugrave: 249,
      uuml: 252,
      yacute: 253,
      yuml: 255,
      copy: 169,
      reg: 174,
      nbsp: 160,
      iexcl: 161,
      cent: 162,
      pound: 163,
      curren: 164,
      yen: 165,
      brvbar: 166,
      sect: 167,
      uml: 168,
      ordf: 170,
      laquo: 171,
      not: 172,
      shy: 173,
      macr: 175,
      deg: 176,
      plusmn: 177,
      sup1: 185,
      sup2: 178,
      sup3: 179,
      acute: 180,
      micro: 181,
      para: 182,
      middot: 183,
      cedil: 184,
      ordm: 186,
      raquo: 187,
      frac14: 188,
      frac12: 189,
      frac34: 190,
      iquest: 191,
      times: 215,
      divide: 247,
      OElig: 338,
      oelig: 339,
      Scaron: 352,
      scaron: 353,
      Yuml: 376,
      fnof: 402,
      circ: 710,
      tilde: 732,
      Alpha: 913,
      Beta: 914,
      Gamma: 915,
      Delta: 916,
      Epsilon: 917,
      Zeta: 918,
      Eta: 919,
      Theta: 920,
      Iota: 921,
      Kappa: 922,
      Lambda: 923,
      Mu: 924,
      Nu: 925,
      Xi: 926,
      Omicron: 927,
      Pi: 928,
      Rho: 929,
      Sigma: 931,
      Tau: 932,
      Upsilon: 933,
      Phi: 934,
      Chi: 935,
      Psi: 936,
      Omega: 937,
      alpha: 945,
      beta: 946,
      gamma: 947,
      delta: 948,
      epsilon: 949,
      zeta: 950,
      eta: 951,
      theta: 952,
      iota: 953,
      kappa: 954,
      lambda: 955,
      mu: 956,
      nu: 957,
      xi: 958,
      omicron: 959,
      pi: 960,
      rho: 961,
      sigmaf: 962,
      sigma: 963,
      tau: 964,
      upsilon: 965,
      phi: 966,
      chi: 967,
      psi: 968,
      omega: 969,
      thetasym: 977,
      upsih: 978,
      piv: 982,
      ensp: 8194,
      emsp: 8195,
      thinsp: 8201,
      zwnj: 8204,
      zwj: 8205,
      lrm: 8206,
      rlm: 8207,
      ndash: 8211,
      mdash: 8212,
      lsquo: 8216,
      rsquo: 8217,
      sbquo: 8218,
      ldquo: 8220,
      rdquo: 8221,
      bdquo: 8222,
      dagger: 8224,
      Dagger: 8225,
      bull: 8226,
      hellip: 8230,
      permil: 8240,
      prime: 8242,
      Prime: 8243,
      lsaquo: 8249,
      rsaquo: 8250,
      oline: 8254,
      frasl: 8260,
      euro: 8364,
      image: 8465,
      weierp: 8472,
      real: 8476,
      trade: 8482,
      alefsym: 8501,
      larr: 8592,
      uarr: 8593,
      rarr: 8594,
      darr: 8595,
      harr: 8596,
      crarr: 8629,
      lArr: 8656,
      uArr: 8657,
      rArr: 8658,
      dArr: 8659,
      hArr: 8660,
      forall: 8704,
      part: 8706,
      exist: 8707,
      empty: 8709,
      nabla: 8711,
      isin: 8712,
      notin: 8713,
      ni: 8715,
      prod: 8719,
      sum: 8721,
      minus: 8722,
      lowast: 8727,
      radic: 8730,
      prop: 8733,
      infin: 8734,
      ang: 8736,
      and: 8743,
      or: 8744,
      cap: 8745,
      cup: 8746,
      int: 8747,
      there4: 8756,
      sim: 8764,
      cong: 8773,
      asymp: 8776,
      ne: 8800,
      equiv: 8801,
      le: 8804,
      ge: 8805,
      sub: 8834,
      sup: 8835,
      nsub: 8836,
      sube: 8838,
      supe: 8839,
      oplus: 8853,
      otimes: 8855,
      perp: 8869,
      sdot: 8901,
      lceil: 8968,
      rceil: 8969,
      lfloor: 8970,
      rfloor: 8971,
      lang: 9001,
      rang: 9002,
      loz: 9674,
      spades: 9824,
      clubs: 9827,
      hearts: 9829,
      diams: 9830
    }), Object.keys(e.ENTITIES).forEach(function (t) {
      var n = e.ENTITIES[t],
        r = typeof n == `number` ? String.fromCharCode(n) : n;
      e.ENTITIES[t] = r;
    }), e.STATE) e.STATE[e.STATE[E]] = E;
    T = e.STATE;
    function D(e, t, n) {
      e[t] && e[t](n);
    }
    function O(e) {
      var t = e && e.match(/(?:^|\s)encoding\s*=\s*(['"])([^'"]+)\1/i);
      return t ? t[2] : null;
    }
    function k(e) {
      return e ? e.toLowerCase().replace(/[^a-z0-9]/g, ``) : null;
    }
    function A(e, t) {
      let n = k(e),
        r = k(t);
      return !n || !r ? true : r === `utf16` ? n === `utf16le` || n === `utf16be` : n === r;
    }
    function j(e, t) {
      if (e.strict && e.encoding && t && t.name === `xml`) {
        var n = O(t.body);
        n && !A(e.encoding, n) && L(e, `XML declaration encoding ` + n + ` does not match detected stream encoding ` + e.encoding.toUpperCase());
      }
    }
    function M(e, t, n) {
      e.textNode && N(e), D(e, t, n);
    }
    function N(e) {
      e.textNode = P(e.opt, e.textNode), e.textNode && D(e, `ontext`, e.textNode), e.textNode = ``;
    }
    function P(e, t) {
      return e.trim && (t = t.trim()), e.normalize && (t = t.replace(/\s+/g, ` `)), t;
    }
    function F(e, t) {
      return N(e), e.trackPosition && (t += `
Line: ` + e.line + `
Column: ` + e.column + `
Char: ` + e.c), t = Error(t), e.error = t, D(e, `onerror`, t), e;
    }
    function I(e) {
      return e.sawRoot && !e.closedRoot && L(e, `Unclosed root tag`), e.state !== T.BEGIN && e.state !== T.BEGIN_WHITESPACE && e.state !== T.TEXT && F(e, `Unexpected end`), N(e), e.c = ``, e.closed = true, D(e, `onend`), n.call(e, e.strict, e.opt), e;
    }
    function L(e, t) {
      if (typeof e != `object` || !(e instanceof n)) throw Error(`bad call to strictFail`);
      e.strict && F(e, t);
    }
    function ee(e) {
      e.strict || (e.tagName = e.tagName[e.looseCase]());
      var t = e.tags[e.tags.length - 1] || e,
        n = e.tag = {
          name: e.tagName,
          attributes: {}
        };
      e.opt.xmlns && (n.ns = t.ns), e.attribList.length = 0, M(e, `onopentagstart`, n);
    }
    function te(e, t) {
      var n = e.indexOf(`:`) < 0 ? [``, e] : e.split(`:`),
        r = n[0],
        i = n[1];
      return t && e === `xmlns` && (r = `xmlns`, i = ``), {
        prefix: r,
        local: i
      };
    }
    function R(e) {
      if (e.strict || (e.attribName = e.attribName[e.looseCase]()), e.attribList.indexOf(e.attribName) !== -1 || e.tag.attributes.hasOwnProperty(e.attribName)) e.attribName = e.attribValue = ``;else {
        if (e.opt.xmlns) {
          var t = te(e.attribName, true),
            n = t.prefix,
            r = t.local;
          if (n === `xmlns`) {
            if (r === `xml` && e.attribValue !== p) L(e, `xml: prefix must be bound to ` + p + `
Actual: ` + e.attribValue);else if (r === `xmlns` && e.attribValue !== m) L(e, `xmlns: prefix must be bound to ` + m + `
Actual: ` + e.attribValue);else {
              var i = e.tag,
                a = e.tags[e.tags.length - 1] || e;
              i.ns === a.ns && (i.ns = Object.create(a.ns)), i.ns[r] = e.attribValue;
            }
          }
          e.attribList.push([e.attribName, e.attribValue]);
        } else e.tag.attributes[e.attribName] = e.attribValue, M(e, `onattribute`, {
          name: e.attribName,
          value: e.attribValue
        });
        e.attribName = e.attribValue = ``;
      }
    }
    function ne(e, t) {
      if (e.opt.xmlns) {
        var n = e.tag,
          r = te(e.tagName);
        n.prefix = r.prefix, n.local = r.local, n.uri = n.ns[r.prefix] || ``, n.prefix && !n.uri && (L(e, `Unbound namespace prefix: ` + JSON.stringify(e.tagName)), n.uri = r.prefix);
        var i = e.tags[e.tags.length - 1] || e;
        n.ns && i.ns !== n.ns && Object.keys(n.ns).forEach(function (t) {
          M(e, `onopennamespace`, {
            prefix: t,
            uri: n.ns[t]
          });
        });
        for (var a = 0, o = e.attribList.length; a < o; a++) {
          var s = e.attribList[a],
            c = s[0],
            l = s[1],
            u = te(c, true),
            d = u.prefix,
            f = u.local,
            p = d === `` ? `` : n.ns[d] || ``,
            m = {
              name: c,
              value: l,
              prefix: d,
              local: f,
              uri: p
            };
          d && d !== `xmlns` && !p && (L(e, `Unbound namespace prefix: ` + JSON.stringify(d)), m.uri = d), e.tag.attributes[c] = m, M(e, `onattribute`, m);
        }
        e.attribList.length = 0;
      }
      e.tag.isSelfClosing = !!t, e.sawRoot = true, e.tags.push(e.tag), M(e, `onopentag`, e.tag), t || (e.state = !e.noscript && e.tagName.toLowerCase() === `script` ? T.SCRIPT : T.TEXT, e.tag = null, e.tagName = ``), e.attribName = e.attribValue = ``, e.attribList.length = 0;
    }
    function re(e) {
      if (!e.tagName) L(e, `Weird empty close tag.`), e.textNode += `</>`, e.state = T.TEXT;else {
        if (e.script) {
          if (e.tagName !== `script`) {
            e.script += `</` + e.tagName + `>`, e.tagName = ``, e.state = T.SCRIPT;
            return;
          }
          M(e, `onscript`, e.script), e.script = ``;
        }
        var t = e.tags.length,
          n = e.tagName;
        e.strict || (n = n[e.looseCase]());
        for (var r = n; t-- && e.tags[t].name !== r;) L(e, `Unexpected close tag`);
        if (t < 0) L(e, `Unmatched closing tag: ` + e.tagName), e.textNode += `</` + e.tagName + `>`, e.state = T.TEXT;else {
          e.tagName = n;
          for (var i = e.tags.length; i-- > t;) {
            var a = e.tag = e.tags.pop();
            e.tagName = e.tag.name, M(e, `onclosetag`, e.tagName);
            var o = {};
            for (var s in a.ns) o[s] = a.ns[s];
            var c = e.tags[e.tags.length - 1] || e;
            e.opt.xmlns && a.ns !== c.ns && Object.keys(a.ns).forEach(function (t) {
              M(e, `onclosenamespace`, {
                prefix: t,
                uri: a.ns[t]
              });
            });
          }
          t === 0 && (e.closedRoot = true), e.tagName = e.attribValue = e.attribName = ``, e.attribList.length = 0, e.state = T.TEXT;
        }
      }
    }
    function ie(e) {
      var t = e.entity,
        n = t.toLowerCase(),
        r,
        i = ``;
      return e.ENTITIES[t] ? e.ENTITIES[t] : e.ENTITIES[n] ? e.ENTITIES[n] : (t = n, t.charAt(0) === `#` && (t.charAt(1) === `x` ? (t = t.slice(2), r = parseInt(t, 16), i = r.toString(16)) : (t = t.slice(1), r = parseInt(t, 10), i = r.toString(10))), t = t.replace(/^0+/, ``), isNaN(r) || i.toLowerCase() !== t || r < 0 || r > 1114111 || !ae(r) ? (L(e, `Invalid character entity`), `&` + e.entity + `;`) : String.fromCodePoint(r));
    }
    function ae(e) {
      return e === 9 || e === 10 || e === 13 || e >= 32 && e <= 55295 || e >= 57344 && e <= 65533 || e >= 65536 && e <= 1114111;
    }
    function oe(e, t) {
      t === `<` ? (e.state = T.OPEN_WAKA, e.startTagPosition = e.position) : b(t) || (L(e, `Non-whitespace before first tag.`), e.textNode = t, e.state = T.TEXT);
    }
    function se(e, t) {
      var n = ``;
      return t < e.length && (n = e.charAt(t)), n;
    }
    function ce(t) {
      var n = this;
      if (this.error) throw this.error;
      if (n.closed) return F(n, `Cannot write after close. Assign an onready handler.`);
      if (t === null) return I(n);
      typeof t == `object` && (t = t.toString());
      for (var i = 0, a = ``; a = se(t, i++), n.c = a, a;) switch (n.trackPosition && (n.position++, a === `
` ? (n.line++, n.column = 0) : n.column++), n.state) {
        case T.BEGIN:
          if (n.state = T.BEGIN_WHITESPACE, a === `﻿`) continue;
          oe(n, a);
          continue;
        case T.BEGIN_WHITESPACE:
          oe(n, a);
          continue;
        case T.TEXT:
          if (n.sawRoot && !n.closedRoot) {
            for (var o = i - 1; a && a !== `<` && a !== `&`;) a = se(t, i++), a && n.trackPosition && (n.position++, a === `
` ? (n.line++, n.column = 0) : n.column++);
            n.textNode += t.substring(o, i - 1);
          }
          a === `<` && !(n.sawRoot && n.closedRoot && !n.strict) ? (n.state = T.OPEN_WAKA, n.startTagPosition = n.position) : (b(a) || n.sawRoot && !n.closedRoot || L(n, `Text data outside of root node.`), a === `&` ? n.state = T.TEXT_ENTITY : n.textNode += a);
          continue;
        case T.SCRIPT:
          a === `<` ? n.state = T.SCRIPT_ENDING : n.script += a;
          continue;
        case T.SCRIPT_ENDING:
          a === `/` ? n.state = T.CLOSE_TAG : (n.script += `<` + a, n.state = T.SCRIPT);
          continue;
        case T.OPEN_WAKA:
          if (a === `!`) n.state = T.SGML_DECL, n.sgmlDecl = ``;else if (!b(a)) {
            if (C(g, a)) n.state = T.OPEN_TAG, n.tagName = a;else if (a === `/`) n.state = T.CLOSE_TAG, n.tagName = ``;else if (a === `?`) n.state = T.PROC_INST, n.procInstName = n.procInstBody = ``;else {
              if (L(n, `Unencoded <`), n.startTagPosition + 1 < n.position) {
                var s = n.position - n.startTagPosition;
                a = Array(s).join(` `) + a;
              }
              n.textNode += `<` + a, n.state = T.TEXT;
            }
          }
          continue;
        case T.SGML_DECL:
          if (n.sgmlDecl + a === `--`) {
            n.state = T.COMMENT, n.comment = ``, n.sgmlDecl = ``;
            continue;
          }
          n.doctype && n.doctype !== true && n.sgmlDecl ? (n.state = T.DOCTYPE_DTD, n.doctype += `<!` + n.sgmlDecl + a, n.sgmlDecl = ``) : d.test(n.sgmlDecl + a) ? (M(n, `onopencdata`), n.state = T.CDATA, n.sgmlDecl = ``, n.cdata = ``) : f.test(n.sgmlDecl + a) ? (n.state = T.DOCTYPE, (n.doctype || n.sawRoot) && L(n, `Inappropriately located doctype declaration`), n.doctype = ``, n.sgmlDecl = ``) : a === `>` ? (M(n, `onsgmldeclaration`, n.sgmlDecl), n.sgmlDecl = ``, n.state = T.TEXT) : (x(a) && (n.state = T.SGML_DECL_QUOTED), n.sgmlDecl += a);
          continue;
        case T.SGML_DECL_QUOTED:
          a === n.q && (n.state = T.SGML_DECL, n.q = ``), n.sgmlDecl += a;
          continue;
        case T.DOCTYPE:
          a === `>` ? (n.state = T.TEXT, M(n, `ondoctype`, n.doctype), n.doctype = true) : (n.doctype += a, a === `[` ? n.state = T.DOCTYPE_DTD : x(a) && (n.state = T.DOCTYPE_QUOTED, n.q = a));
          continue;
        case T.DOCTYPE_QUOTED:
          n.doctype += a, a === n.q && (n.q = ``, n.state = T.DOCTYPE);
          continue;
        case T.DOCTYPE_DTD:
          a === `]` ? (n.doctype += a, n.state = T.DOCTYPE) : a === `<` ? (n.state = T.OPEN_WAKA, n.startTagPosition = n.position) : x(a) ? (n.doctype += a, n.state = T.DOCTYPE_DTD_QUOTED, n.q = a) : n.doctype += a;
          continue;
        case T.DOCTYPE_DTD_QUOTED:
          n.doctype += a, a === n.q && (n.state = T.DOCTYPE_DTD, n.q = ``);
          continue;
        case T.COMMENT:
          a === `-` ? n.state = T.COMMENT_ENDING : n.comment += a;
          continue;
        case T.COMMENT_ENDING:
          a === `-` ? (n.state = T.COMMENT_ENDED, n.comment = P(n.opt, n.comment), n.comment && M(n, `oncomment`, n.comment), n.comment = ``) : (n.comment += `-` + a, n.state = T.COMMENT);
          continue;
        case T.COMMENT_ENDED:
          a === `>` ? n.state = n.doctype && n.doctype !== true ? T.DOCTYPE_DTD : T.TEXT : (L(n, `Malformed comment`), n.comment += `--` + a, n.state = T.COMMENT);
          continue;
        case T.CDATA:
          for (var o = i - 1; a && a !== `]`;) a = se(t, i++), a && n.trackPosition && (n.position++, a === `
` ? (n.line++, n.column = 0) : n.column++);
          n.cdata += t.substring(o, i - 1), a === `]` && (n.state = T.CDATA_ENDING);
          continue;
        case T.CDATA_ENDING:
          a === `]` ? n.state = T.CDATA_ENDING_2 : (n.cdata += `]` + a, n.state = T.CDATA);
          continue;
        case T.CDATA_ENDING_2:
          a === `>` ? (n.cdata && M(n, `oncdata`, n.cdata), M(n, `onclosecdata`), n.cdata = ``, n.state = T.TEXT) : a === `]` ? n.cdata += `]` : (n.cdata += `]]` + a, n.state = T.CDATA);
          continue;
        case T.PROC_INST:
          a === `?` ? n.state = T.PROC_INST_ENDING : b(a) ? n.state = T.PROC_INST_BODY : n.procInstName += a;
          continue;
        case T.PROC_INST_BODY:
          if (!n.procInstBody && b(a)) continue;
          a === `?` ? n.state = T.PROC_INST_ENDING : n.procInstBody += a;
          continue;
        case T.PROC_INST_ENDING:
          if (a === `>`) {
            let e = {
              name: n.procInstName,
              body: n.procInstBody
            };
            j(n, e), M(n, `onprocessinginstruction`, e), n.procInstName = n.procInstBody = ``, n.state = T.TEXT;
          } else n.procInstBody += `?` + a, n.state = T.PROC_INST_BODY;
          continue;
        case T.OPEN_TAG:
          C(_, a) ? n.tagName += a : (ee(n), a === `>` ? ne(n) : a === `/` ? n.state = T.OPEN_TAG_SLASH : (b(a) || L(n, `Invalid character in tag name`), n.state = T.ATTRIB));
          continue;
        case T.OPEN_TAG_SLASH:
          a === `>` ? (ne(n, true), re(n)) : (L(n, `Forward-slash in opening tag not followed by >`), n.state = T.ATTRIB);
          continue;
        case T.ATTRIB:
          if (b(a)) continue;
          a === `>` ? ne(n) : a === `/` ? n.state = T.OPEN_TAG_SLASH : C(g, a) ? (n.attribName = a, n.attribValue = ``, n.state = T.ATTRIB_NAME) : L(n, `Invalid attribute name`);
          continue;
        case T.ATTRIB_NAME:
          a === `=` ? n.state = T.ATTRIB_VALUE : a === `>` ? (L(n, `Attribute without value`), n.attribValue = n.attribName, R(n), ne(n)) : b(a) ? n.state = T.ATTRIB_NAME_SAW_WHITE : C(_, a) ? n.attribName += a : L(n, `Invalid attribute name`);
          continue;
        case T.ATTRIB_NAME_SAW_WHITE:
          if (a === `=`) n.state = T.ATTRIB_VALUE;else if (b(a)) continue;else L(n, `Attribute without value`), n.tag.attributes[n.attribName] = ``, n.attribValue = ``, M(n, `onattribute`, {
            name: n.attribName,
            value: ``
          }), n.attribName = ``, a === `>` ? ne(n) : C(g, a) ? (n.attribName = a, n.state = T.ATTRIB_NAME) : (L(n, `Invalid attribute name`), n.state = T.ATTRIB);
          continue;
        case T.ATTRIB_VALUE:
          if (b(a)) continue;
          x(a) ? (n.q = a, n.state = T.ATTRIB_VALUE_QUOTED) : (n.opt.unquotedAttributeValues || F(n, `Unquoted attribute value`), n.state = T.ATTRIB_VALUE_UNQUOTED, n.attribValue = a);
          continue;
        case T.ATTRIB_VALUE_QUOTED:
          if (a !== n.q) {
            a === `&` ? n.state = T.ATTRIB_VALUE_ENTITY_Q : n.attribValue += a;
            continue;
          }
          R(n), n.q = ``, n.state = T.ATTRIB_VALUE_CLOSED;
          continue;
        case T.ATTRIB_VALUE_CLOSED:
          b(a) ? n.state = T.ATTRIB : a === `>` ? ne(n) : a === `/` ? n.state = T.OPEN_TAG_SLASH : C(g, a) ? (L(n, `No whitespace between attributes`), n.attribName = a, n.attribValue = ``, n.state = T.ATTRIB_NAME) : L(n, `Invalid attribute name`);
          continue;
        case T.ATTRIB_VALUE_UNQUOTED:
          if (!S(a)) {
            a === `&` ? n.state = T.ATTRIB_VALUE_ENTITY_U : n.attribValue += a;
            continue;
          }
          R(n), a === `>` ? ne(n) : n.state = T.ATTRIB;
          continue;
        case T.CLOSE_TAG:
          if (n.tagName) a === `>` ? re(n) : C(_, a) ? n.tagName += a : n.script ? (n.script += `</` + n.tagName + a, n.tagName = ``, n.state = T.SCRIPT) : (b(a) || L(n, `Invalid tagname in closing tag`), n.state = T.CLOSE_TAG_SAW_WHITE);else {
            if (b(a)) continue;
            w(g, a) ? n.script ? (n.script += `</` + a, n.state = T.SCRIPT) : L(n, `Invalid tagname in closing tag.`) : n.tagName = a;
          }
          continue;
        case T.CLOSE_TAG_SAW_WHITE:
          if (b(a)) continue;
          a === `>` ? re(n) : L(n, `Invalid characters in closing tag`);
          continue;
        case T.TEXT_ENTITY:
        case T.ATTRIB_VALUE_ENTITY_Q:
        case T.ATTRIB_VALUE_ENTITY_U:
          var c, l;
          switch (n.state) {
            case T.TEXT_ENTITY:
              c = T.TEXT, l = `textNode`;
              break;
            case T.ATTRIB_VALUE_ENTITY_Q:
              c = T.ATTRIB_VALUE_QUOTED, l = `attribValue`;
              break;
            case T.ATTRIB_VALUE_ENTITY_U:
              c = T.ATTRIB_VALUE_UNQUOTED, l = `attribValue`;
          }
          if (a === `;`) {
            var u = ie(n);
            n.opt.unparsedEntities && !Object.values(e.XML_ENTITIES).includes(u) ? ((n.entityCount += 1) > n.opt.maxEntityCount && F(n, `Parsed entity count exceeds max entity count`), (n.entityDepth += 1) > n.opt.maxEntityDepth && F(n, `Parsed entity depth exceeds max entity depth`), n.entity = ``, n.state = c, n.write(u), --n.entityDepth) : (n[l] += u, n.entity = ``, n.state = c);
          } else C(n.entity.length ? y : v, a) ? n.entity += a : (L(n, `Invalid character in entity name`), n[l] += `&` + n.entity + a, n.entity = ``, n.state = c);
          continue;
        default:
          throw Error(n, `Unknown state: ` + n.state);
      }
      return n.position >= n.bufferCheckPosition && r(n), n;
    }
    String.fromCodePoint || function () {
      var e = String.fromCharCode,
        t = Math.floor,
        n = function () {
          var n = 16384,
            r = [],
            i,
            a,
            o = -1,
            s = arguments.length;
          if (!s) return ``;
          for (var c = ``; ++o < s;) {
            var l = Number(arguments[o]);
            if (!isFinite(l) || l < 0 || l > 1114111 || t(l) !== l) throw RangeError(`Invalid code point: ` + l);
            l <= 65535 ? r.push(l) : (l -= 65536, i = (l >> 10) + 55296, a = l % 1024 + 56320, r.push(i, a)), (o + 1 === s || r.length > n) && (c += e.apply(null, r), r.length = 0);
          }
          return c;
        };
      Object.defineProperty ? Object.defineProperty(String, "fromCodePoint", {
        value: n,
        configurable: true,
        writable: true
      }) : String.fromCodePoint = n;
    }();
  })(e === void 0 ? n.sax = {} : e);
})(), 1);
var TPe = class e extends Error {
  constructor(t, n, r, i, a) {
    super(t), this.name = `SvgoParserError`, this.message = `${a || `<input>`}:${n}:${r}: ${t}`, this.reason = t, this.line = n, this.column = r, this.source = i, Error.captureStackTrace && Error.captureStackTrace(this, e);
  }
  toString() {
    let e = this.source.split(/\r?\n/),
      t = Math.max(this.line - 3, 0),
      n = Math.min(this.line + 2, e.length),
      r = String(n).length,
      i = Math.max(this.column - 54, 0),
      a = Math.max(this.column + 20, 80),
      o = e.slice(t, n).map((e, n) => {
        let o = e.slice(i, a),
          s = ``,
          c = ``;
        i !== 0 && (s = i > e.length - 1 ? ` ` : `…`), a < e.length - 1 && (c = `…`);
        let l = t + 1 + n,
          u = ` ${l.toString().padStart(r)} | `;
        if (l === this.line) {
          let t = u.replace(/[^|]/g, ` `) + (s + e.slice(i, this.column - 1)).replace(/[^\t]/g, ` `);
          return `>${u}${s}${o}${c}\n ${t}^`;
        }
        return ` ${u}${s}${o}${c}`;
      }).join(`
`);
    return `${this.name}: ${this.message}\n\n${o}\n`;
  }
};
var EPe = /<!ENTITY\s+(\S+)\s+(?:'([^']+)'|"([^"]+)")\s*>/g;
var DPe = {
  strict: true,
  trim: false,
  normalize: false,
  lowercase: true,
  xmlns: true,
  position: true,
  unparsedEntities: true
};
var OPe = (e, t) => {
  let n = wPe.default.parser(DPe.strict, DPe),
    r = {
      type: `root`,
      children: []
    },
    i = r,
    a = [r],
    o = e => {
      i.children.push(e);
    };
  return n.ondoctype = t => {
    o({
      type: `doctype`,
      name: `svg`,
      data: {
        doctype: t
      }
    });
    let r = t.indexOf(`[`);
    if (r >= 0) {
      EPe.lastIndex = r;
      let t = EPe.exec(e);
      for (; t != null;) n.ENTITIES[t[1]] = t[2] || t[3], t = EPe.exec(e);
    }
  }, n.onprocessinginstruction = e => {
    let t = {
      type: `instruction`,
      name: e.name,
      value: e.body
    };
    o(t);
  }, n.oncomment = e => {
    let t = {
      type: `comment`,
      value: e.trim()
    };
    o(t);
  }, n.oncdata = e => {
    o({
      type: `cdata`,
      value: e
    });
  }, n.onopentag = e => {
    let t = {
      type: `element`,
      name: e.name,
      attributes: {},
      children: []
    };
    for (let [n, r] of Object.entries(e.attributes)) t.attributes[n] = r.value;
    o(t), i = t, a.push(t);
  }, n.ontext = e => {
    if (i.type === `element`) {
      if (Sme.has(i.name)) o({
        type: `text`,
        value: e
      });else {
        let t = e.trim();
        t !== `` && o({
          type: `text`,
          value: t
        });
      }
    }
  }, n.onclosetag = () => {
    a.pop(), i = a[a.length - 1];
  }, n.onerror = r => {
    let i = new TPe(r.message.split(`
`)[0], n.line + 1, n.column, e, t);
    if (r.message.indexOf(`Unexpected end`) === -1) throw i;
  }, n.write(e).close(), r;
};
var h2 = {
  doctypeStart: `<!DOCTYPE`,
  doctypeEnd: `>`,
  procInstStart: `<?`,
  procInstEnd: `?>`,
  tagOpenStart: `<`,
  tagOpenEnd: `>`,
  tagCloseStart: `</`,
  tagCloseEnd: `>`,
  tagShortStart: `<`,
  tagShortEnd: `/>`,
  attrStart: `="`,
  attrEnd: `"`,
  commentStart: `<!--`,
  commentEnd: `-->`,
  cdataStart: `<![CDATA[`,
  cdataEnd: `]]>`,
  textStart: ``,
  textEnd: ``,
  indent: 4,
  regEntities: /[&'"<>]/g,
  regValEntities: /[&"<>]/g,
  encodeEntity: e => kPe[e],
  pretty: false,
  useShortTags: true,
  eol: `lf`,
  finalNewline: false
};
var kPe = {
  "&": `&amp;`,
  "'": `&apos;`,
  '"': `&quot;`,
  ">": `&gt;`,
  "<": `&lt;`
};
var APe = (e, t = {}) => {
  let n = {
      ...h2,
      ...t
    },
    r = n.indent,
    i = `    `;
  typeof r == `number` && Number.isNaN(r) === false ? i = r < 0 ? `	` : ` `.repeat(r) : typeof r == `string` && (i = r);
  let a = {
      indent: i,
      textContext: null,
      indentLevel: 0
    },
    o = n.eol === `crlf` ? `\r
` : `
`;
  n.pretty && (n.doctypeEnd += o, n.procInstEnd += o, n.commentEnd += o, n.cdataEnd += o, n.tagShortEnd += o, n.tagOpenEnd += o, n.tagCloseEnd += o, n.textEnd += o);
  let s = jPe(e, n, a);
  return n.finalNewline && s.length > 0 && !s.endsWith(`
`) && (s += o), s;
};
var jPe = (e, t, n) => {
  let r = ``;
  n.indentLevel++;
  for (let i of e.children) switch (i.type) {
    case `element`:
      r += IPe(i, t, n);
      break;
    case `text`:
      r += RPe(i, t, n);
      break;
    case `doctype`:
      r += MPe(i, t);
      break;
    case `instruction`:
      r += NPe(i, t);
      break;
    case `comment`:
      r += PPe(i, t);
      break;
    case `cdata`:
      r += FPe(i, t, n);
  }
  return n.indentLevel--, r;
};
var g2 = (e, t) => {
  let n = ``;
  return e.pretty && t.textContext == null && (n = t.indent.repeat(t.indentLevel - 1)), n;
};
var MPe = (e, t) => t.doctypeStart + e.data.doctype + t.doctypeEnd;
var NPe = (e, t) => t.procInstStart + e.name + ` ` + e.value + t.procInstEnd;
var PPe = (e, t) => t.commentStart + e.value + t.commentEnd;
var FPe = (e, t, n) => g2(t, n) + t.cdataStart + e.value + t.cdataEnd;
var IPe = (e, t, n) => {
  if (e.children.length === 0) return t.useShortTags ? g2(t, n) + t.tagShortStart + e.name + LPe(e, t) + t.tagShortEnd : g2(t, n) + t.tagShortStart + e.name + LPe(e, t) + t.tagOpenEnd + t.tagCloseStart + e.name + t.tagCloseEnd;
  let r = t.tagOpenStart,
    i = t.tagOpenEnd,
    a = t.tagCloseStart,
    o = t.tagCloseEnd,
    s = g2(t, n),
    c = g2(t, n);
  n.textContext ? (r = h2.tagOpenStart, i = h2.tagOpenEnd, a = h2.tagCloseStart, o = h2.tagCloseEnd, s = ``) : Sme.has(e.name) && (i = h2.tagOpenEnd, a = h2.tagCloseStart, c = ``, n.textContext = e);
  let l = jPe(e, t, n);
  return n.textContext === e && (n.textContext = null), s + r + e.name + LPe(e, t) + i + l + c + a + e.name + o;
};
var LPe = (e, t) => {
  let n = ``;
  for (let [r, i] of Object.entries(e.attributes)) if (n += ` ` + r, i !== void 0) {
    let e = i.toString().replace(t.regValEntities, t.encodeEntity);
    n += t.attrStart + e + t.attrEnd;
  }
  return n;
};
var RPe = (e, t, n) => g2(t, n) + t.textStart + e.value.replace(t.regEntities, t.encodeEntity) + (n.textContext ? `` : t.textEnd);
var zPe = new Map();
for (let e of CPe) zPe.set(e.name, e);
function BPe(e) {
  return e === `removeScriptElement` ? (console.warn(`Warning: removeScriptElement has been renamed to removeScripts, please update your SVGO config`), zPe.get(`removeScripts`)) : zPe.get(e);
}

var VPe = e => {
  if (typeof e == `string`) {
    let t = BPe(e);
    if (t == null) throw Error(`Unknown builtin plugin "${e}" specified.`);
    return {
      name: e,
      params: {},
      fn: t.fn
    };
  }
  if (typeof e == `object` && e) {
    if (e.name == null) throw Error(`Plugin name must be specified`);
    let t = e.fn;
    if (t == null) {
      let n = BPe(e.name);
      if (n == null) throw Error(`Unknown builtin plugin "${e.name}" specified.`);
      t = n.fn;
    }
    return {
      name: e.name,
      params: e.params,
      fn: t
    };
  }
  return null;
};
var HPe = (e, t) => {
  if (t ??= {}, typeof t != `object`) throw Error(`Config should be an object`);
  let n = t.multipass ? 10 : 1,
    r = 1 / 0,
    i = ``,
    a = {};
  t.path != null && (a.path = t.path);
  for (let o = 0; o < n; o += 1) {
    a.multipassCount = o;
    let n = OPe(e, t.path),
      s = t.plugins || [`preset-default`];
    if (!Array.isArray(s)) throw Error("malformed config, `plugins` property must be an array.\nSee more info here: https://github.com/svg/svgo#configuration");
    let c = s.filter(e => e != null).map(VPe);
    c.length < s.length && console.warn(`Warning: plugins list includes null or undefined elements, these will be ignored.`);
    let l = {};
    if (t.floatPrecision != null && (l.floatPrecision = t.floatPrecision), wde(n, a, c, null, l), i = APe(n, t.js2svg), i.length < r) e = i, r = i.length;else break;
  }
  return t.datauri && (i = tke(i, t.datauri)), {
    data: i
  };
};
var UPe = (e, t) => {
  if (t ??= {}, typeof t != `object`) throw Error(`Config should be an object`);
  return HPe(e, {
    ...t,
    js2svg: {
      eol: Cde.default.EOL === `\r
` ? `crlf` : `lf`,
      ...t.js2svg
    }
  });
};
var WPe = createCommonJS((e, t) => {
  var n = {
      a: 7,
      c: 6,
      h: 1,
      l: 2,
      m: 2,
      r: 4,
      q: 4,
      s: 4,
      t: 2,
      v: 1,
      z: 0
    },
    r = [5760, 6158, 8192, 8193, 8194, 8195, 8196, 8197, 8198, 8199, 8200, 8201, 8202, 8239, 8287, 12288, 65279];
  function i(e) {
    return e === 10 || e === 13 || e === 8232 || e === 8233 || e === 32 || e === 9 || e === 11 || e === 12 || e === 160 || e >= 5760 && r.indexOf(e) >= 0;
  }
  function a(e) {
    switch (e | 32) {
      case 109:
      case 122:
      case 108:
      case 104:
      case 118:
      case 99:
      case 115:
      case 113:
      case 116:
      case 97:
      case 114:
        return true;
    }
    return false;
  }
  function o(e) {
    return (e | 32) == 97;
  }
  function s(e) {
    return e >= 48 && e <= 57;
  }
  function c(e) {
    return e >= 48 && e <= 57 || e === 43 || e === 45 || e === 46;
  }
  function l(e) {
    this.index = 0, this.path = e, this.max = e.length, this.result = [], this.param = 0, this.err = ``, this.segmentStart = 0, this.data = [];
  }
  function u(e) {
    for (; e.index < e.max && i(e.path.charCodeAt(e.index));) e.index++;
  }
  function d(e) {
    var t = e.path.charCodeAt(e.index);
    t === 48 ? (e.param = 0, e.index++) : t === 49 ? (e.param = 1, e.index++) : e.err = `SvgPath: arc flag can be 0 or 1 only (at pos ` + e.index + `)`;
  }
  function f(e) {
    var t = e.index,
      n = t,
      r = e.max,
      i = false,
      a = false,
      o = false,
      c = false,
      l;
    if (n >= r) e.err = `SvgPath: missed param (at pos ` + n + `)`;else if (l = e.path.charCodeAt(n), (l === 43 || l === 45) && (n++, l = n < r ? e.path.charCodeAt(n) : 0), !s(l) && l !== 46) e.err = "SvgPath: param should start with 0..9 or `.` (at pos " + n + `)`;else {
      if (l !== 46) {
        if (i = l === 48, n++, l = n < r ? e.path.charCodeAt(n) : 0, i && n < r && l && s(l)) {
          e.err = "SvgPath: numbers started with `0` such as `09` are illegal (at pos " + t + `)`;
          return;
        }
        for (; n < r && s(e.path.charCodeAt(n));) n++, a = true;
        l = n < r ? e.path.charCodeAt(n) : 0;
      }
      if (l === 46) {
        for (c = true, n++; s(e.path.charCodeAt(n));) n++, o = true;
        l = n < r ? e.path.charCodeAt(n) : 0;
      }
      if (l === 101 || l === 69) {
        if (c && !a && !o) {
          e.err = `SvgPath: invalid float exponent (at pos ` + n + `)`;
          return;
        }
        if (n++, l = n < r ? e.path.charCodeAt(n) : 0, (l === 43 || l === 45) && n++, n < r && s(e.path.charCodeAt(n))) for (; n < r && s(e.path.charCodeAt(n));) n++;else {
          e.err = `SvgPath: invalid float exponent (at pos ` + n + `)`;
          return;
        }
      }
      e.index = n, e.param = parseFloat(e.path.slice(t, n)) + 0;
    }
  }
  function p(e) {
    var t = e.path[e.segmentStart],
      r = t.toLowerCase(),
      i = e.data;
    if (r === `m` && i.length > 2 && (e.result.push([t, i[0], i[1]]), i = i.slice(2), r = `l`, t = t === `m` ? `l` : `L`), r === `r`) e.result.push([t].concat(i));else for (; i.length >= n[r] && (e.result.push([t].concat(i.splice(0, n[r]))), n[r]););
  }
  function m(e) {
    var t = e.max,
      r,
      i,
      s,
      l,
      m;
    if (e.segmentStart = e.index, r = e.path.charCodeAt(e.index), i = o(r), !a(r)) e.err = `SvgPath: bad command ` + e.path[e.index] + ` (at pos ` + e.index + `)`;else if (l = n[e.path[e.index].toLowerCase()], e.index++, u(e), e.data = [], !l) p(e);else {
      for (s = false;;) {
        for (m = l; m > 0; m--) {
          if (i && (m === 3 || m === 4) ? d(e) : f(e), e.err.length) {
            p(e);
            return;
          }
          e.data.push(e.param), u(e), s = false, e.index < t && e.path.charCodeAt(e.index) === 44 && (e.index++, u(e), s = true);
        }
        if (!s && (e.index >= e.max || !c(e.path.charCodeAt(e.index)))) break;
      }
      p(e);
    }
  }
  t.exports = function (e) {
    var t = new l(e),
      n = t.max;
    for (u(t); t.index < n && !t.err.length;) m(t);
    return t.result.length && (`mM`.indexOf(t.result[0][0]) < 0 ? (t.err = "SvgPath: string should start with `M` or `m`", t.result = []) : t.result[0][0] = `M`), {
      err: t.err,
      segments: t.result
    };
  };
});
var GPe = createCommonJS((e, t) => {
  function n(e, t) {
    return [e[0] * t[0] + e[2] * t[1], e[1] * t[0] + e[3] * t[1], e[0] * t[2] + e[2] * t[3], e[1] * t[2] + e[3] * t[3], e[0] * t[4] + e[2] * t[5] + e[4], e[1] * t[4] + e[3] * t[5] + e[5]];
  }
  function r() {
    if (!(this instanceof r)) return new r();
    this.queue = [], this.cache = null;
  }
  r.prototype.matrix = function (e) {
    return e[0] === 1 && e[1] === 0 && e[2] === 0 && e[3] === 1 && e[4] === 0 && e[5] === 0 || (this.cache = null, this.queue.push(e)), this;
  }, r.prototype.translate = function (e, t) {
    return (e !== 0 || t !== 0) && (this.cache = null, this.queue.push([1, 0, 0, 1, e, t])), this;
  }, r.prototype.scale = function (e, t) {
    return (e !== 1 || t !== 1) && (this.cache = null, this.queue.push([e, 0, 0, t, 0, 0])), this;
  }, r.prototype.rotate = function (e, t, n) {
    var r, i, a;
    return e !== 0 && (this.translate(t, n), r = e * Math.PI / 180, i = Math.cos(r), a = Math.sin(r), this.queue.push([i, a, -a, i, 0, 0]), this.cache = null, this.translate(-t, -n)), this;
  }, r.prototype.skewX = function (e) {
    return e !== 0 && (this.cache = null, this.queue.push([1, 0, Math.tan(e * Math.PI / 180), 1, 0, 0])), this;
  }, r.prototype.skewY = function (e) {
    return e !== 0 && (this.cache = null, this.queue.push([1, Math.tan(e * Math.PI / 180), 0, 1, 0, 0])), this;
  }, r.prototype.toArray = function () {
    if (this.cache) return this.cache;
    if (!this.queue.length) return this.cache = [1, 0, 0, 1, 0, 0], this.cache;
    if (this.cache = this.queue[0], this.queue.length === 1) return this.cache;
    for (var e = 1; e < this.queue.length; e++) this.cache = n(this.cache, this.queue[e]);
    return this.cache;
  }, r.prototype.calc = function (e, t, n) {
    var r;
    return this.queue.length ? (this.cache ||= this.toArray(), r = this.cache, [e * r[0] + t * r[2] + (n ? 0 : r[4]), e * r[1] + t * r[3] + (n ? 0 : r[5])]) : [e, t];
  }, t.exports = r;
});
var KPe = createCommonJS((e, t) => {
  var n = GPe(),
    r = {
      matrix: true,
      scale: true,
      rotate: true,
      translate: true,
      skewX: true,
      skewY: true
    },
    i = /\s*(matrix|translate|scale|rotate|skewX|skewY)\s*\(\s*(.+?)\s*\)[\s,]*/,
    a = /[\s,]+/;
  t.exports = function (e) {
    var t = new n(),
      o,
      s;
    return e.split(i).forEach(function (e) {
      if (e.length) {
        if (r[e] !== void 0) o = e;else switch (s = e.split(a).map(function (e) {
          return +e || 0;
        }), o) {
          case `matrix`:
            s.length === 6 && t.matrix(s);
            return;
          case `scale`:
            s.length === 1 ? t.scale(s[0], s[0]) : s.length === 2 && t.scale(s[0], s[1]);
            return;
          case `rotate`:
            s.length === 1 ? t.rotate(s[0], 0, 0) : s.length === 3 && t.rotate(s[0], s[1], s[2]);
            return;
          case `translate`:
            s.length === 1 ? t.translate(s[0], 0) : s.length === 2 && t.translate(s[0], s[1]);
            return;
          case `skewX`:
            s.length === 1 && t.skewX(s[0]);
            return;
          case `skewY`:
            s.length === 1 && t.skewY(s[0]);
            return;
        }
      }
    }), t;
  };
});
var qPe = createCommonJS((e, t) => {
  var n = Math.PI * 2;
  function r(e, t, n, r) {
    var i = e * r - t * n < 0 ? -1 : 1,
      a = e * n + t * r;
    return a > 1 && (a = 1), a < -1 && (a = -1), i * Math.acos(a);
  }
  function i(e, t, i, a, o, s, c, l, u, d) {
    var f = d * (e - i) / 2 + u * (t - a) / 2,
      p = -u * (e - i) / 2 + d * (t - a) / 2,
      m = c * c,
      h = l * l,
      g = f * f,
      _ = p * p,
      v = m * h - m * _ - h * g;
    v < 0 && (v = 0), v /= m * _ + h * g, v = Math.sqrt(v) * (o === s ? -1 : 1);
    var y = v * c / l * p,
      b = v * -l / c * f,
      x = d * y - u * b + (e + i) / 2,
      S = u * y + d * b + (t + a) / 2,
      C = (f - y) / c,
      w = (p - b) / l,
      T = (-f - y) / c,
      E = (-p - b) / l,
      D = r(1, 0, C, w),
      O = r(C, w, T, E);
    return s === 0 && O > 0 && (O -= n), s === 1 && O < 0 && (O += n), [x, S, D, O];
  }
  function a(e, t) {
    var n = 4 / 3 * Math.tan(t / 4),
      r = Math.cos(e),
      i = Math.sin(e),
      a = Math.cos(e + t),
      o = Math.sin(e + t);
    return [r, i, r - i * n, i + r * n, a + o * n, o - a * n, a, o];
  }
  t.exports = function (e, t, r, o, s, c, l, u, d) {
    var f = Math.sin(d * n / 360),
      p = Math.cos(d * n / 360),
      m = p * (e - r) / 2 + f * (t - o) / 2,
      h = -f * (e - r) / 2 + p * (t - o) / 2;
    if (m === 0 && h === 0 || l === 0 || u === 0) return [];
    l = Math.abs(l), u = Math.abs(u);
    var g = m * m / (l * l) + h * h / (u * u);
    g > 1 && (l *= Math.sqrt(g), u *= Math.sqrt(g));
    var _ = i(e, t, r, o, s, c, l, u, f, p),
      v = [],
      y = _[2],
      b = _[3],
      x = Math.max(Math.ceil(Math.abs(b) / (n / 4)), 1);
    b /= x;
    for (var S = 0; S < x; S++) v.push(a(y, b)), y += b;
    return v.map(function (e) {
      for (var t = 0; t < e.length; t += 2) {
        var n = e[t + 0],
          r = e[t + 1];
        n *= l, r *= u;
        var i = p * n - f * r,
          a = f * n + p * r;
        e[t + 0] = i + _[0], e[t + 1] = a + _[1];
      }
      return e;
    });
  };
});
var JPe = createCommonJS((e, t) => {
  var n = 1e-10,
    r = Math.PI / 180;
  function i(e, t, n) {
    if (!(this instanceof i)) return new i(e, t, n);
    this.rx = e, this.ry = t, this.ax = n;
  }
  i.prototype.transform = function (e) {
    var t = Math.cos(this.ax * r),
      i = Math.sin(this.ax * r),
      a = [this.rx * (e[0] * t + e[2] * i), this.rx * (e[1] * t + e[3] * i), this.ry * (-e[0] * i + e[2] * t), this.ry * (-e[1] * i + e[3] * t)],
      o = a[0] * a[0] + a[2] * a[2],
      s = a[1] * a[1] + a[3] * a[3],
      c = ((a[0] - a[3]) * (a[0] - a[3]) + (a[2] + a[1]) * (a[2] + a[1])) * ((a[0] + a[3]) * (a[0] + a[3]) + (a[2] - a[1]) * (a[2] - a[1])),
      l = (o + s) / 2;
    if (c < n * l) return this.rx = this.ry = Math.sqrt(l), this.ax = 0, this;
    var u = a[0] * a[1] + a[2] * a[3];
    c = Math.sqrt(c);
    var d = l + c / 2,
      f = l - c / 2;
    return this.ax = Math.abs(u) < n && Math.abs(d - s) < n ? 90 : Math.atan(Math.abs(u) > Math.abs(d - s) ? (d - o) / u : u / (d - s)) * 180 / Math.PI, this.ax >= 0 ? (this.rx = Math.sqrt(d), this.ry = Math.sqrt(f)) : (this.ax += 90, this.rx = Math.sqrt(f), this.ry = Math.sqrt(d)), this;
  }, i.prototype.isDegenerate = function () {
    return this.rx < n * this.ry || this.ry < n * this.rx;
  }, t.exports = i;
});
var YPe = createCommonJS((e, t) => {
  var n = WPe(),
    r = KPe(),
    i = GPe(),
    a = qPe(),
    o = JPe();
  function s(e) {
    if (!(this instanceof s)) return new s(e);
    var t = n(e);
    this.segments = t.segments, this.err = t.err, this.__stack = [];
  }
  s.from = function (e) {
    if (typeof e == `string`) return new s(e);
    if (e instanceof s) {
      var t = new s(``);
      return t.err = e.err, t.segments = e.segments.map(function (e) {
        return e.slice();
      }), t.__stack = e.__stack.map(function (e) {
        return i().matrix(e.toArray());
      }), t;
    }
    throw Error(`SvgPath.from: invalid param type ` + e);
  }, s.prototype.__matrix = function (e) {
    var t = this,
      n;
    e.queue.length && this.iterate(function (r, i, a, s) {
      var c, l, u, d;
      switch (r[0]) {
        case `v`:
          c = e.calc(0, r[1], true), l = c[0] === 0 ? [`v`, c[1]] : [`l`, c[0], c[1]];
          break;
        case `V`:
          c = e.calc(a, r[1], false), l = c[0] === e.calc(a, s, false)[0] ? [`V`, c[1]] : [`L`, c[0], c[1]];
          break;
        case `h`:
          c = e.calc(r[1], 0, true), l = c[1] === 0 ? [`h`, c[0]] : [`l`, c[0], c[1]];
          break;
        case `H`:
          c = e.calc(r[1], s, false), l = c[1] === e.calc(a, s, false)[1] ? [`H`, c[0]] : [`L`, c[0], c[1]];
          break;
        case `a`:
        case `A`:
          var f = e.toArray(),
            p = o(r[1], r[2], r[3]).transform(f);
          if (f[0] * f[3] - f[1] * f[2] < 0 && (r[5] = r[5] ? `0` : `1`), c = e.calc(r[6], r[7], r[0] === `a`), r[0] === `A` && r[6] === a && r[7] === s || r[0] === `a` && r[6] === 0 && r[7] === 0) {
            l = [r[0] === `a` ? `l` : `L`, c[0], c[1]];
            break;
          }
          l = p.isDegenerate() ? [r[0] === `a` ? `l` : `L`, c[0], c[1]] : [r[0], p.rx, p.ry, p.ax, r[4], r[5], c[0], c[1]];
          break;
        case `m`:
          d = i > 0, c = e.calc(r[1], r[2], d), l = [`m`, c[0], c[1]];
          break;
        default:
          for (u = r[0], l = [u], d = u.toLowerCase() === u, n = 1; n < r.length; n += 2) c = e.calc(r[n], r[n + 1], d), l.push(c[0], c[1]);
      }
      t.segments[i] = l;
    }, true);
  }, s.prototype.__evaluateStack = function () {
    var e, t;
    if (this.__stack.length) {
      if (this.__stack.length === 1) this.__matrix(this.__stack[0]), this.__stack = [];else {
        for (e = i(), t = this.__stack.length; --t >= 0;) e.matrix(this.__stack[t].toArray());
        this.__matrix(e), this.__stack = [];
      }
    }
  }, s.prototype.toString = function () {
    var e = ``,
      t = ``,
      n = false;
    this.__evaluateStack();
    for (var r = 0, i = this.segments.length; r < i; r++) {
      var a = this.segments[r],
        o = a[0];
      o !== t || o === `m` || o === `M` ? (o === `m` && t === `z` && (e += ` `), e += o, n = false) : n = true;
      for (var s = 1; s < a.length; s++) {
        var c = a[s];
        s === 1 ? n && c >= 0 && (e += ` `) : c >= 0 && (e += ` `), e += c;
      }
      t = o;
    }
    return e;
  }, s.prototype.translate = function (e, t) {
    return this.__stack.push(i().translate(e, t || 0)), this;
  }, s.prototype.scale = function (e, t) {
    return this.__stack.push(i().scale(e, !t && t !== 0 ? e : t)), this;
  }, s.prototype.rotate = function (e, t, n) {
    return this.__stack.push(i().rotate(e, t || 0, n || 0)), this;
  }, s.prototype.skewX = function (e) {
    return this.__stack.push(i().skewX(e)), this;
  }, s.prototype.skewY = function (e) {
    return this.__stack.push(i().skewY(e)), this;
  }, s.prototype.matrix = function (e) {
    return this.__stack.push(i().matrix(e)), this;
  }, s.prototype.transform = function (e) {
    return e.trim() && this.__stack.push(r(e)), this;
  }, s.prototype.round = function (e) {
    var t = 0,
      n = 0,
      r = 0,
      i = 0,
      a;
    return e ||= 0, this.__evaluateStack(), this.segments.forEach(function (o) {
      var s = o[0].toLowerCase() === o[0];
      switch (o[0]) {
        case `H`:
        case `h`:
          s && (o[1] += r), r = o[1] - o[1].toFixed(e), o[1] = +o[1].toFixed(e);
          return;
        case `V`:
        case `v`:
          s && (o[1] += i), i = o[1] - o[1].toFixed(e), o[1] = +o[1].toFixed(e);
          return;
        case `Z`:
        case `z`:
          r = t, i = n;
          return;
        case `M`:
        case `m`:
          s && (o[1] += r, o[2] += i), r = o[1] - o[1].toFixed(e), i = o[2] - o[2].toFixed(e), t = r, n = i, o[1] = +o[1].toFixed(e), o[2] = +o[2].toFixed(e);
          return;
        case `A`:
        case `a`:
          s && (o[6] += r, o[7] += i), r = o[6] - o[6].toFixed(e), i = o[7] - o[7].toFixed(e), o[1] = +o[1].toFixed(e), o[2] = +o[2].toFixed(e), o[3] = +o[3].toFixed(e + 2), o[6] = +o[6].toFixed(e), o[7] = +o[7].toFixed(e);
          return;
        default:
          a = o.length, s && (o[a - 2] += r, o[a - 1] += i), r = o[a - 2] - o[a - 2].toFixed(e), i = o[a - 1] - o[a - 1].toFixed(e), o.forEach(function (t, n) {
            n && (o[n] = +o[n].toFixed(e));
          });
          return;
      }
    }), this;
  }, s.prototype.iterate = function (e, t) {
    var n = this.segments,
      r = {},
      i = false,
      a = 0,
      o = 0,
      s = 0,
      c = 0,
      l,
      u,
      d;
    if (t || this.__evaluateStack(), n.forEach(function (t, n) {
      var l = e(t, n, a, o);
      Array.isArray(l) && (r[n] = l, i = true);
      var u = t[0] === t[0].toLowerCase();
      switch (t[0]) {
        case `m`:
        case `M`:
          a = t[1] + (u ? a : 0), o = t[2] + (u ? o : 0), s = a, c = o;
          return;
        case `h`:
        case `H`:
          a = t[1] + (u ? a : 0);
          return;
        case `v`:
        case `V`:
          o = t[1] + (u ? o : 0);
          return;
        case `z`:
        case `Z`:
          a = s, o = c;
          return;
        default:
          a = t[t.length - 2] + (u ? a : 0), o = t[t.length - 1] + (u ? o : 0);
      }
    }), !i) return this;
    for (d = [], l = 0; l < n.length; l++) if (r[l] !== void 0) for (u = 0; u < r[l].length; u++) d.push(r[l][u]);else d.push(n[l]);
    return this.segments = d, this;
  }, s.prototype.abs = function () {
    return this.iterate(function (e, t, n, r) {
      var i = e[0],
        a = i.toUpperCase(),
        o;
      if (i !== a) switch (e[0] = a, i) {
        case `v`:
          e[1] += r;
          return;
        case `a`:
          e[6] += n, e[7] += r;
          return;
        default:
          for (o = 1; o < e.length; o++) e[o] += o % 2 ? n : r;
      }
    }, true), this;
  }, s.prototype.rel = function () {
    return this.iterate(function (e, t, n, r) {
      var i = e[0],
        a = i.toLowerCase(),
        o;
      if (i !== a && (t !== 0 || i !== `M`)) switch (e[0] = a, i) {
        case `V`:
          e[1] -= r;
          return;
        case `A`:
          e[6] -= n, e[7] -= r;
          return;
        default:
          for (o = 1; o < e.length; o++) e[o] -= o % 2 ? n : r;
      }
    }, true), this;
  }, s.prototype.unarc = function () {
    return this.iterate(function (e, t, n, r) {
      var i,
        o,
        s,
        c = [],
        l = e[0];
      return l !== `A` && l !== `a` ? null : (l === `a` ? (o = n + e[6], s = r + e[7]) : (o = e[6], s = e[7]), i = a(n, r, o, s, e[4], e[5], e[1], e[2], e[3]), i.length === 0 ? [[e[0] === `a` ? `l` : `L`, e[6], e[7]]] : (i.forEach(function (e) {
        c.push([`C`, e[2], e[3], e[4], e[5], e[6], e[7]]);
      }), c));
    }), this;
  }, s.prototype.unshort = function () {
    var e = this.segments,
      t,
      n,
      r,
      i,
      a;
    return this.iterate(function (o, s, c, l) {
      var u = o[0],
        d = u.toUpperCase(),
        f;
      s && (d === `T` ? (f = u === `t`, r = e[s - 1], r[0] === `Q` ? (t = r[1] - c, n = r[2] - l) : r[0] === `q` ? (t = r[1] - r[3], n = r[2] - r[4]) : (t = 0, n = 0), i = -t, a = -n, f || (i += c, a += l), e[s] = [f ? `q` : `Q`, i, a, o[1], o[2]]) : d === `S` && (f = u === `s`, r = e[s - 1], r[0] === `C` ? (t = r[3] - c, n = r[4] - l) : r[0] === `c` ? (t = r[3] - r[5], n = r[4] - r[6]) : (t = 0, n = 0), i = -t, a = -n, f || (i += c, a += l), e[s] = [f ? `c` : `C`, i, a, o[1], o[2], o[3], o[4]]));
    }), this;
  }, t.exports = s;
});
var _2 = toESModule(createCommonJS((e, t) => {
  t.exports = YPe();
})());
var XPe = null;
function ZPe(e) {
  XPe = e;
}

function v2(e) {
  XPe && XPe(e);
}

var {
  getOwnPropertyNames: QPe,
  getOwnPropertySymbols: $Pe
} = Object;
var {
  hasOwnProperty: eFe
} = Object.prototype;
function y2(e, t) {
  return function (n, r, i) {
    return e(n, r, i) && t(n, r, i);
  };
}

function b2(e) {
  return function (t, n, r) {
    if (!t || !n || typeof t != `object` || typeof n != `object`) return e(t, n, r);
    let {
        cache: i
      } = r,
      a = i.get(t),
      o = i.get(n);
    if (a && o) return a === n && o === t;
    i.set(t, n), i.set(n, t);
    let s = e(t, n, r);
    return i.delete(t), i.delete(n), s;
  };
}

function tFe(e) {
  return e?.[Symbol.toStringTag];
}

function nFe(e) {
  return QPe(e).concat($Pe(e));
}

var rFe = Object.hasOwn || ((e, t) => eFe.call(e, t));
function x2(e, t) {
  return e === t || !e && !t && e !== e && t !== t;
}

var iFe = `__v`;
var aFe = `__o`;
var oFe = `_owner`;
var sFe = typeof Float16Array < `u`;
var {
  getOwnPropertyDescriptor: cFe,
  keys: lFe
} = Object;
function uFe(e, t) {
  return e.byteLength === t.byteLength && C2(new Uint8Array(e), new Uint8Array(t));
}

function dFe(e, t, n) {
  let r = e.length;
  if (t.length !== r) return false;
  for (; r-- > 0;) if (!n.equals(e[r], t[r], r, r, e, t, n)) return false;
  return true;
}

function fFe(e, t) {
  return e.byteLength === t.byteLength && C2(new Uint8Array(e.buffer, e.byteOffset, e.byteLength), new Uint8Array(t.buffer, t.byteOffset, t.byteLength));
}

function pFe(e, t) {
  return x2(e.getTime(), t.getTime());
}

function mFe(e, t, n) {
  return e.name === t.name && e.message === t.message && e.stack === t.stack && n.equals(e.cause, t.cause, `cause`, `cause`, e, t, n);
}

function hFe(e, t) {
  return e === t;
}

function gFe(e, t, n) {
  let r = e.size;
  if (r !== t.size) return false;
  if (!r) return true;
  let i = Array(r),
    a = e.entries(),
    o,
    s,
    c = 0;
  for (; (o = a.next()) && !o.done;) {
    let r = t.entries(),
      a = false,
      l = 0;
    for (; (s = r.next()) && !s.done;) {
      if (i[l]) {
        l++;
        continue;
      }
      let r = o.value,
        u = s.value;
      if (n.equals(r[0], u[0], c, l, e, t, n) && n.equals(r[1], u[1], r[0], u[0], e, t, n)) {
        a = i[l] = true;
        break;
      }
      l++;
    }
    if (!a) return false;
    c++;
  }
  return true;
}

var _Fe = x2;
function vFe(e, t, n) {
  let r = lFe(e),
    i = r.length;
  if (lFe(t).length !== i) return false;
  for (; i-- > 0;) if (!TFe(e, t, n, r[i])) return false;
  return true;
}

function S2(e, t, n) {
  let r = nFe(e),
    i = r.length;
  if (nFe(t).length !== i) return false;
  let a, o, s;
  for (; i-- > 0;) if (a = r[i], !TFe(e, t, n, a) || (o = cFe(e, a), s = cFe(t, a), (o || s) && (!o || !s || o.configurable !== s.configurable || o.enumerable !== s.enumerable || o.writable !== s.writable))) return false;
  return true;
}

function yFe(e, t) {
  return x2(e.valueOf(), t.valueOf());
}

function bFe(e, t) {
  return e.source === t.source && e.flags === t.flags;
}

function xFe(e, t, n) {
  let r = e.size;
  if (r !== t.size) return false;
  if (!r) return true;
  let i = Array(r),
    a = e.values(),
    o,
    s;
  for (; (o = a.next()) && !o.done;) {
    let r = t.values(),
      a = false,
      c = 0;
    for (; (s = r.next()) && !s.done;) {
      if (!i[c] && n.equals(o.value, s.value, o.value, s.value, e, t, n)) {
        a = i[c] = true;
        break;
      }
      c++;
    }
    if (!a) return false;
  }
  return true;
}

function C2(e, t) {
  let n = e.length;
  if (t.length !== n || e.byteOffset !== t.byteOffset) return false;
  if (e instanceof Float64Array || e instanceof Float32Array || sFe && e instanceof Float16Array) {
    for (; n-- > 0;) if (e[n] !== t[n] && (e[n] === e[n] || t[n] === t[n])) return false;
    return true;
  }
  for (; n-- > 0;) if (e[n] !== t[n]) return false;
  return true;
}

function SFe(e, t) {
  return e.href === t.href || e.protocol === t.protocol && e.username === t.username && e.password === t.password && e.host === t.host && e.pathname === t.pathname && e.hash === t.hash && CFe(e.searchParams, t.searchParams);
}

function CFe(e, t) {
  let n = e.toString(),
    r = t.toString();
  return n === r || wFe(n) === wFe(r);
}

function wFe(e) {
  return e.split(`&`).sort().join(`&`);
}

function TFe(e, t, n, r) {
  return (r === oFe || r === aFe || r === iFe) && (e.$$typeof || t.$$typeof) ? true : rFe(t, r) && n.equals(e[r], t[r], r, r, e, t, n);
}

var EFe = `[object ArrayBuffer]`;
var DFe = `[object Arguments]`;
var OFe = `[object Boolean]`;
var kFe = `[object DataView]`;
var AFe = `[object Date]`;
var jFe = `[object Error]`;
var MFe = `[object Map]`;
var NFe = `[object Number]`;
var PFe = `[object Object]`;
var FFe = `[object RegExp]`;
var IFe = `[object Set]`;
var LFe = `[object String]`;
var RFe = {
  "[object Int8Array]": true,
  "[object Uint8Array]": true,
  "[object Uint8ClampedArray]": true,
  "[object Int16Array]": true,
  "[object Uint16Array]": true,
  "[object Int32Array]": true,
  "[object Uint32Array]": true,
  "[object Float16Array]": true,
  "[object Float32Array]": true,
  "[object Float64Array]": true,
  "[object BigInt64Array]": true,
  "[object BigUint64Array]": true
};
var zFe = `[object URL]`;
var BFe = Object.prototype.toString;
function VFe({
  areArrayBuffersEqual: e,
  areArraysEqual: t,
  areDataViewsEqual: n,
  areDatesEqual: r,
  areErrorsEqual: i,
  areFunctionsEqual: a,
  areMapsEqual: o,
  areNumbersEqual: s,
  areObjectsEqual: c,
  arePrimitiveWrappersEqual: l,
  areRegExpsEqual: u,
  areSetsEqual: d,
  areTypedArraysEqual: f,
  areUrlsEqual: p,
  unknownTagComparators: m
}) {
  return function (h, g, _) {
    if (h === g) return true;
    if (h == null || g == null) return false;
    let v = typeof h;
    if (v !== typeof g) return false;
    if (v !== `object`) return v === `number` ? s(h, g, _) : v === `function` && a(h, g, _);
    let y = h.constructor;
    if (y !== g.constructor) return false;
    if (y === Object) return c(h, g, _);
    if (Array.isArray(h)) return t(h, g, _);
    if (y === Date) return r(h, g, _);
    if (y === RegExp) return u(h, g, _);
    if (y === Map) return o(h, g, _);
    if (y === Set) return d(h, g, _);
    if (y == null) return c(h, g, _);
    let b = BFe.call(h);
    if (b === AFe) return r(h, g, _);
    if (b === FFe) return u(h, g, _);
    if (b === MFe) return o(h, g, _);
    if (b === IFe) return d(h, g, _);
    if (b === PFe) return typeof h.then != `function` && typeof g.then != `function` && c(h, g, _);
    if (b === zFe) return p(h, g, _);
    if (b === jFe) return i(h, g, _);
    if (b === DFe) return c(h, g, _);
    if (RFe[b]) return f(h, g, _);
    if (b === EFe) return e(h, g, _);
    if (b === kFe) return n(h, g, _);
    if (b === OFe || b === NFe || b === LFe) return l(h, g, _);
    if (m) {
      let e = m[b];
      if (!e) {
        let t = tFe(h);
        t && (e = m[t]);
      }
      if (e) return e(h, g, _);
    }
    return false;
  };
}

function HFe({
  circular: e,
  createCustomConfig: t,
  strict: n
}) {
  let r = {
    areArrayBuffersEqual: uFe,
    areArraysEqual: n ? S2 : dFe,
    areDataViewsEqual: fFe,
    areDatesEqual: pFe,
    areErrorsEqual: n ? y2(mFe, S2) : y2(mFe, vFe),
    areFunctionsEqual: hFe,
    areMapsEqual: n ? y2(gFe, S2) : gFe,
    areNumbersEqual: _Fe,
    areObjectsEqual: n ? S2 : vFe,
    arePrimitiveWrappersEqual: yFe,
    areRegExpsEqual: bFe,
    areSetsEqual: n ? y2(xFe, S2) : xFe,
    areTypedArraysEqual: n ? y2(C2, S2) : C2,
    areUrlsEqual: SFe,
    unknownTagComparators: void 0
  };
  if (t && (r = Object.assign({}, r, t(r))), e) {
    let e = b2(r.areArraysEqual),
      t = b2(r.areErrorsEqual),
      n = b2(r.areMapsEqual),
      i = b2(r.areObjectsEqual),
      a = b2(r.areSetsEqual);
    r = Object.assign({}, r, {
      areArraysEqual: e,
      areErrorsEqual: t,
      areMapsEqual: n,
      areObjectsEqual: i,
      areSetsEqual: a
    });
  }
  return r;
}

function UFe(e) {
  return function (t, n, r, i, a, o, s) {
    return e(t, n, s);
  };
}

function WFe({
  circular: e,
  comparator: t,
  createState: n,
  equals: r,
  strict: i
}) {
  if (n) return function (a, o) {
    let {
      cache: s = e ? new WeakMap() : void 0,
      meta: c
    } = n();
    return t(a, o, {
      cache: s,
      equals: r,
      meta: c,
      strict: i
    });
  };
  if (e) return function (e, n) {
    return t(e, n, {
      cache: new WeakMap(),
      equals: r,
      meta: void 0,
      strict: i
    });
  };
  let a = {
    cache: void 0,
    equals: r,
    meta: void 0,
    strict: i
  };
  return function (e, n) {
    return t(e, n, a);
  };
}

var w2 = T2();
T2({
  strict: true
}), T2({
  circular: true
}), T2({
  circular: true,
  strict: true
}), T2({
  createInternalComparator: () => x2
}), T2({
  strict: true,
  createInternalComparator: () => x2
}), T2({
  circular: true,
  createInternalComparator: () => x2
}), T2({
  circular: true,
  createInternalComparator: () => x2,
  strict: true
});
function T2(e = {}) {
  let {
      circular: t = false,
      createInternalComparator: n,
      createState: r,
      strict: i = false
    } = e,
    a = VFe(HFe(e));
  return WFe({
    circular: t,
    comparator: a,
    createState: r,
    equals: n ? n(a) : UFe(a),
    strict: i
  });
}

var GFe = class {
  constructor(e, t, n, r = true) {
    this.node = e, this.parent = t, this.childIndex = n, this.updateInstances = r, this.parentPage = t.page;
  }
  perform(e, t) {
    e.scenegraph.unsafeInsertNode(this.node, this.parent, this.childIndex, t, this.updateInstances, true);
  }
  pageAfter() {
    return this.node.isPage ? this.node : this.parentPage;
  }
  pageBefore() {
    return this.node.isPage ? void 0 : this.parentPage;
  }
};
var KFe = class {
  constructor(e, t = true) {
    this.node = e, this.updateInstances = t;
  }
  perform(e, t) {
    e.scenegraph.unsafeRemoveNode(this.node, t, true, this.updateInstances);
  }
  pageAfter() {
    return XFe(this.node);
  }
  pageBefore() {
    return this.node.page;
  }
};
var qFe = class {
  constructor(e, t, n, r = true) {
    this.node = e, this.parent = t, this.childIndex = n, this.updateInstances = r, this.parentPage = t?.page;
  }
  perform(e, t) {
    let n = this.parent;
    if (this.node.destroyed || n?.destroyed) return;
    let r = this.childIndex;
    n != null && r != null && (r = Math.min(r, n.children.length)), e.scenegraph.components.unsafeChangeParent(this.node, n, r, t, this.updateInstances);
  }
  pageAfter() {
    if (!this.node.isPage) return this.parentPage ?? this.node.page;
  }
  pageBefore() {
    return XFe(this.node);
  }
};
var JFe = class {
  constructor(e, t) {
    this.variable = e, this.value = t;
  }
  perform(e, t) {
    this.variable.unsafeSetValues(this.value, t);
  }
  pageAfter() {}
  pageBefore() {}
};
var E2 = class {
  constructor(e, t) {
    this.action = e, this.node = t;
  }
  perform(e, t) {
    this.action(e, t);
  }
  pageAfter() {
    return this.node == null ? void 0 : XFe(this.node);
  }
  pageBefore() {
    return this.pageAfter();
  }
};
var YFe = class {
  constructor(e, t) {
    this.page = e, this.shownInstead = t;
  }
  perform(e, t) {
    e.activePage === this.shownInstead && e.canBeActive(this.page) && e.setActivePage(this.page);
  }
  pageAfter() {}
  pageBefore() {}
};
function XFe(e) {
  return e.isPage ? void 0 : e.page;
}

function D2(e, t) {
  let n = e.props.tooltip;
  if (!n) return;
  let r = e.getNodeBounds().clone();
  return r.transform(t), {
    anchor: r,
    content: n
  };
}

var ZFe = `variant`;
function O2(e) {
  return e.schemaType === `variants`;
}

function k2(e) {
  return e.reusable || O2(e) || e.children.some(k2);
}

function A2(e) {
  for (; e; e = e.parent) if (O2(e)) return e;else if (e.reusable || e.prototype) return;
}

function j2(e) {
  return e.reusable && !O2(e) ? A2(e.parent) : void 0;
}

function QFe(e, t, n) {
  if (!(O2(e) || n?.components.isLeavingVariants(e))) {
    if (e.reusable) t.push(e);else if (!e.prototype) for (let r of e.children) QFe(r, t, n);
  }
}

function M2(e) {
  let t = [],
    n = e.scenegraph;
  for (let r of e.children) QFe(r, t, n);
  return t;
}

function $Fe(e) {
  return O2(e) ? M2(e).length !== 0 : e.reusable && e.parent !== null && (j2(e) !== void 0 || A2(e.parent) === void 0 && (!e.parent.prototype || e.parent.prototype.childrenOverridden));
}

function N2(e) {
  let t = e.prototype?.node;
  return t !== void 0 && O2(t) && e.id !== t.id;
}

function P2(e) {
  for (let t = e;;) {
    let e = t.prototype?.node;
    if (!e) return;
    if (O2(e)) return t.id === e.id ? void 0 : e;
    t = e;
  }
}

function F2(e) {
  let t = P2(e);
  return t && J2(t, e.properties.variant);
}

function I2(e) {
  let t = e.prototype?.node;
  if (!t) return false;
  if (O2(t)) return e.id !== t.id;
  if (e.properties.variant === t.properties.variant) return false;
  let n = P2(t);
  if (!n) return false;
  let r = M2(n),
    i = J2(n, e.properties.variant, r);
  return i !== void 0 && i !== J2(n, t.properties.variant, r);
}

function L2(e) {
  let t = e.prototype?.node;
  return t && I2(e) ? F2(e) : t;
}

function R2(e) {
  let t = e.prototype;
  return t !== void 0 && (t.childrenOverridden || R2(t.node));
}

function z2(e) {
  let t = e.prototype?.node;
  return t && R2(t) ? t : L2(e);
}

function eIe(e) {
  return e?.prototype ? eIe(z2(e)) : e;
}

function tIe(e, t) {
  return e.prototype !== void 0 && !e.prototype.childrenOverridden && e.resolvedPrototype === t && e.canHaveChildren;
}

function B2(e) {
  return [...e.instances, ...e.resolvedInstances].filter(t => tIe(t, e));
}

function nIe(e) {
  return rIe(e) !== void 0 || N2(e);
}

function rIe(e) {
  for (let t = e; t; t = t.parent) {
    let e = t.prototype?.node;
    if (!e) return;
    let n = t.id !== e.id;
    if (!(n && O2(e)) && I2(t)) return t;
    if (n) return;
  }
}

function V2(e, t = e => e) {
  let n = [],
    r = e => {
      for (let i of e.children.map(t)) n.push(i), (!i.isInstanceBoundary || H2(i)) && r(i);
    };
  return r(e), n;
}

function H2(e) {
  return e.prototype?.childrenOverridden === true || !e.isUnique && H2(e.prototype.node);
}

function iIe(e) {
  let t = e.uniqueSource.overriddenChild;
  return t && (iIe(t) ?? t);
}

function aIe(e) {
  return e.isUnique ? e.overriddenChild !== void 0 : e.prototype?.childrenOverridden === true;
}

function oIe(e) {
  return aIe(e) ? e : e.isUnique ? void 0 : oIe(e.prototype.node);
}

function U2(e, t) {
  let n = new Map(),
    r = j2(t);
  if (!r) return n;
  let i = V2(t),
    a = new Map();
  for (let t = e; t && !t.isDescendandOf(r) && P2(t) === r; t = t.prototype?.node) {
    let e = uIe(t);
    for (let o of V2(t)) {
      let t = aIe(o);
      if (!t) {
        let e = o.isUnique ? void 0 : oIe(o);
        if (e && !a.has(e) && a.set(e, o), !o.prototype?.overriddenProperties?.size) continue;
      }
      let s = t && iIe(o) || o,
        c = i.find(e => e.id === s.id);
      if (!c) {
        let t = W2(s, r);
        if (t !== void 0 && G2(e, t, r).length === 1) {
          let e = G2(i, t, r);
          c = e.length === 1 ? e[0] : void 0;
        }
      }
      c && t && !n.has(c) && n.set(c, a.get(o) ?? o);
    }
  }
  return n;
}

function sIe(e, t) {
  return t && t !== e && !R2(e) ? U2(e, t) : void 0;
}

function cIe(e, ...t) {
  let n = e.resolvedPrototype,
    r = e.prototype?.node;
  if (!n || !r || n === r) return true;
  let i = t.length === 0 ? sIe(r, n) : t[0],
    a = (e, t) => e.children.length === t.children.length && t.children.every((t, n) => {
      let r = i?.get(t) ?? t,
        o = e.children[n],
        s = o.prototype;
      return !s || o.id !== s.node.id ? o.overriddenNode === r : s.node === r ? s.childrenOverridden || o.children.length === 0 && r.children.length === 0 || r.isInstanceBoundary && !R2(r) || a(o, r) : false;
    });
  return a(e, n);
}

function W2(e, t) {
  return lIe(e, t).properties.name;
}

function lIe(e, t) {
  let n = e;
  for (;;) {
    for (; !n.isUnique && !n.isDescendandOf(t) && n.prototype;) n = n.prototype.node;
    let e = n.isUnique ? n.innerNodeOverride ?? n.overriddenChild : void 0;
    if (!e) return n;
    n = e;
  }
}

function G2(e, t, n) {
  return e.filter(e => W2(e, n) === t);
}

function uIe(e) {
  return V2(e).filter(t => {
    for (let n = t.parent; n && n !== e; n = n.parent) if (n.isUnique) return false;
    return true;
  });
}

function dIe(e, t, n, r, i, a) {
  let o = r.getNodeByPath(e);
  if (o && o !== r) return [o];
  let s = P2(r);
  if (!s || s !== P2(n)) return [];
  let c = lIe(t, s),
    l = c.properties.name;
  if (a?.(s, l ?? c), l === void 0) return [];
  let u = G2(uIe(r), l, s),
    d = G2(i ? fIe(r, n) : uIe(n), l, s);
  return u.length !== 1 || d.length !== 1 ? [] : u.filter(e => {
    let t = n.getNodeByPath(e.id);
    return !t || t === n;
  });
}

function fIe(e, t) {
  let n = t.resolvedPrototype;
  if (!n) return V2(t);
  let r = U2(e, n),
    i = [],
    a = e => {
      for (let t of e.children) {
        i.push(t);
        let e = r.get(t) ?? t;
        e === t ? (!t.isInstanceBoundary || H2(t)) && a(t) : (!e.isInstanceBoundary || H2(e)) && i.push(...V2(e));
      }
    };
  return a(n), i;
}

function pIe(e, t, n, r, i) {
  if (e === t) return [n];
  let a = [[t, n]];
  for (let n of e.getPath(t).split(`/`)) {
    let e = a[0][0].getNodeByPath(n);
    if (!e || e === a[0][0] || (a = a.flatMap(([t, a]) => dIe(n, e, t, a, r, i).map(t => [e, t])), a.length === 0)) return [];
  }
  return a.map(([, e]) => e);
}

function mIe(e, t, n) {
  return pIe(e, t, n, false)[0];
}

function hIe(e, t, n) {
  let r = [],
    i = P2(t);
  for (let a = t.prototype?.node; a && (!i || !a.isDescendandOf(i)); a = a.prototype?.node) {
    let i = pIe(e, t, a, true, n);
    if (r.push(...i), i.some(e => gIe(e, a))) break;
  }
  return r;
}

function gIe(e, t) {
  for (let n = e; n && n !== t; n = n.parent) if (n.isUnique || n.parent?.prototype?.childrenOverridden) return true;
  return false;
}

function K2(e, t) {
  let n = new Map();
  for (let [r, i] of t ?? []) e.get(r)?.includes(i) && n.set(r, i);
  return n;
}

function q2(e, t) {
  let n = new Map();
  for (let [r, i] of e) {
    let e = t?.get(r);
    e !== void 0 && i.includes(e) ? n.set(r, e) : i.length !== 0 && n.set(r, i[0]);
  }
  return n;
}

function _Ie(e, t, n) {
  for (let [r, i] of t ?? []) if (e.get(r)?.includes(i) && n.get(r) !== i) return false;
  return true;
}

function J2(e, t, n = M2(e)) {
  let r = e.variants;
  if (!r) return;
  let i = q2(r, t);
  return n.find(e => _Ie(r, e.variantClause, i)) ?? n[0];
}

function vIe(e) {
  let t = e.variants,
    n = M2(e);
  if (!t || n.length === 0) return [];
  let r = [];
  for (let [e, i] of t) {
    let t = new Set();
    for (let r of n) {
      let n = r.variantClause?.get(e);
      n !== void 0 && i.includes(n) && t.add(n);
    }
    let a = [...t],
      o = i.find(e => !t.has(e));
    o !== void 0 && a.push(o), a.length !== 0 && r.push([e, a]);
  }
  let i = new Set(n),
    a = new Map(),
    o = e => {
      if (e === r.length) return i.delete(n.find(e => _Ie(t, e.variantClause, a)) ?? n[0]), i.size === 0;
      let [s, c] = r[e];
      for (let t of c) if (a.set(s, t), o(e + 1)) return true;
      return false;
    };
  return o(0), n.filter(e => i.has(e));
}

function Y2(e) {
  return e ? new Map(Object.entries(e)) : void 0;
}

function yIe(e) {
  return new Map(Object.entries(e ?? {}).map(([e, t]) => [e, [...new Set(t)]]));
}

function bIe(e, t, n) {
  for (let r of M2(t)) {
    let t = r.variantClause;
    if (t) {
      let i = n(t);
      r.setVariantClause(e.rollback, i.size === 0 ? void 0 : i);
    }
  }
  let r = t => {
    let i = t.properties.variant;
    if (i && t.prototype?.overriddenProperties?.has(`variant`)) {
      let r = n(i);
      e.update(t, {
        variant: r.size === 0 ? void 0 : r
      });
    }
    for (let e of t.instances) r(e);
  };
  for (let e of [...t.instances]) N2(e) && r(e);
}

function X2(e, t, n) {
  e.changeVariants([t], () => {
    e.setVariants(t, n), bIe(e, t, e => K2(n, e));
  });
}

function xIe(e, t, n, r) {
  e.changeVariants([t], () => {
    let i = t.variants;
    if (i?.has(n) && n !== r) {
      if (i.has(r)) throw Error(`'${t.id}' already has a variant axis '${r}'!`);
      e.setVariants(t, new Map([...i].map(([e, t]) => [e === n ? r : e, t]))), bIe(e, t, e => new Map([...e].map(([e, t]) => [e === n ? r : e, t])));
    }
  });
}

function SIe(e, t, n, r, i) {
  e.changeVariants([t], () => {
    let a = t.variants?.get(n);
    if (a?.includes(r) && r !== i) {
      if (a.includes(i)) throw Error(`Variant axis '${n}' already has a value '${i}'!`);
      e.setVariants(t, new Map(t.variants).set(n, a.map(e => e === r ? i : e))), bIe(e, t, e => new Map([...e].map(([e, t]) => [e, e === n && t === r ? i : t])));
    }
  });
}

function Z2(e, t) {
  if (e.isUnique) return e.id;
  for (let n = e.parent; n && n !== t; n = n.parent) if (n.isUnique) return `${n.id}/${Z2(e, n)}`;else if (TIe(n, e.prototype.node)) return `${Z2(n, t)}/${Z2(e.prototype.node, n.resolvedPrototype)}`;
  let n = t?.resolvedPrototype,
    r = e.prototype.node;
  return n ? Z2(r, CIe(r, t, n)) : e.id;
}

function CIe(e, t, n) {
  if (e.isUnique || e.isDescendandOf(n)) return n;
  let r = new Set();
  for (let e = t.prototype?.node; e && !r.has(e); e = e.prototype?.node) r.add(e);
  for (let t = e.parent; t; t = t.parent) if (r.has(t)) return t;
  return n;
}

var Q2 = class {
  constructor() {
    this.paths = new Map(), this.contexts = new Map();
  }
  of(e) {
    let t = this.paths.get(e);
    return t === void 0 && (t = e.isUnique ? e.id : this.childPath(e.parent, e.prototype.node), this.paths.set(e, t)), t;
  }
  childPath(e, t) {
    let n = this.context(e);
    for (; !n.isUnique && !TIe(n, t);) n = this.context(n.parent);
    let r = n.resolvedPrototype;
    return `${n.isUnique ? n.id : this.of(n)}/${r ? this.relative(t, CIe(t, n, r)) : t.id}`;
  }
  relative(e, t) {
    let n = this.of(e),
      r = `${this.of(t)}/`;
    return n.startsWith(r) ? n.substring(r.length) : n;
  }
  context(e) {
    if (e.isUnique || wIe(e)) return e;
    let t = this.contexts.get(e);
    return t || (t = this.context(e.parent), this.contexts.set(e, t)), t;
  }
};
function wIe(e) {
  return e.prototype !== void 0 && e.resolvedPrototype !== e.prototype.node;
}

function TIe(e, t) {
  return wIe(e) && t.isDescendandOf(e.resolvedPrototype);
}

function EIe(e, t, n) {
  let r = [];
  for (let e = n; e; e = e.parent) r.push(e);
  let i = t,
    a = e,
    o = (e, t) => e?.prototype?.node === t || e !== null && I2(e) && e.resolvedPrototype === t;
  for (; i && !r.includes(i);) {
    if (!o(a, i) || a?.isUnique) return;
    i = i.parent, a = a.parent;
  }
  if (!i || !o(a, i)) return;
  let s = a;
  for (let e = r.indexOf(i) - 1; e >= 0; e--) {
    let t = r[e],
      n = s.children[t.parent.childIndex(t)];
    if (n?.prototype?.node !== t) return;
    s = n;
  }
  return s;
}

function DIe(e, t = () => true) {
  let n = new Q2(),
    r = `${n.of(e)}/`,
    i = new Map(),
    a = e => {
      if (!e.prototype.childrenOverridden && t(e)) for (let t of e.children) {
        let o = n.childPath(e, t.isUnique ? t.innerNodeOverride ?? t.overriddenChild ?? t : t.prototype.node);
        i.set(o.startsWith(r) ? o.substring(r.length) : o, t), t.isUnique || a(t);
      }
    };
  return a(e), i;
}

var $2 = new Uint8Array(65536);
for (let e = 1; e < 256; e++) for (let t = 0; t < 256; t++) $2[e << 8 | t] = Math.min(255, Math.round(t * 255 / e));
var OIe = function (e) {
  return e[e.Decode = 0] = `Decode`, e[e.Transcode = 1] = `Transcode`, e;
}({});
var kIe = function (e) {
  return e[e.PremultipliedBgra = 0] = `PremultipliedBgra`, e;
}({});
var e4 = function (e) {
  return e[e.PNG = 0] = `PNG`, e[e.JPEG = 1] = `JPEG`, e[e.WEBP = 2] = `WEBP`, e;
}({});
var t4 = {
  premultiplyAlpha: `premultiply`,
  colorSpaceConversion: `default`
};
function n4(e, t, n, r) {
  let i = Math.max(e, t),
    a = Math.min(Math.max(i, n), r) / i;
  return {
    width: Math.max(1, Math.round(e * a)),
    height: Math.max(1, Math.round(t * a))
  };
}

function AIe(e, t) {
  let n = Math.max(e, t);
  for (; n > 512;) n /= 2;
  return n;
}

function jIe(e) {
  e.base != null && (e.base.close(), e.base = void 0), e.detail != null && (e.detail.close(), e.detail = void 0);
}

async function MIe(e, t) {
  return t.width === e.width && t.height === e.height ? e : createImageBitmap(e, {
    ...t4,
    resizeWidth: t.width,
    resizeHeight: t.height,
    resizeQuality: `high`
  });
}

async function NIe(e) {
  let t = e.format.type === `raw` ? await IIe(e.bytes, e.format) : await createImageBitmap(new Blob([e.bytes]), t4),
    n = {
      width: t.width,
      height: t.height
    },
    r = Math.max(t.width, t.height),
    i = AIe(t.width, t.height),
    a = Math.min(r, e.detailMaxDimension),
    o = !e.wantBase || a > i && e.requestedDimension > i,
    s = t;
  try {
    o && (n.detail = await MIe(t, n4(t.width, t.height, 0, a)), n.detail !== t && (t.close(), s = n.detail)), e.wantBase && (n.base = await MIe(s, n4(s.width, s.height, 0, i)), n.base === n.detail && (n.detail = void 0));
  } catch (e) {
    let t = n.base,
      r = n.detail;
    throw jIe(n), s !== t && s !== r && s.close(), e;
  }
  return s !== n.base && s !== n.detail && s.close(), n;
}

function PIe(e) {
  switch (e) {
    case 0:
      return `image/png`;
    case 1:
      return `image/jpeg`;
    case 2:
      return `image/webp`;
    default:
      throw Error(`Unsupported transcode format ${e}`);
  }
}

async function FIe(e) {
  let t = await createImageBitmap(new Blob([e.bytes]), t4),
    n = n4(t.width, t.height, e.minDimension, e.maxDimension),
    r = t;
  try {
    r = await MIe(t, n), r !== t && t.close();
    let i = new OffscreenCanvas(n.width, n.height),
      a = i.getContext(`2d`);
    if (a == null) throw Error(`Failed to create a 2d context for the resized image`);
    a.drawImage(r, 0, 0);
    let o;
    return e.quality != null && (o = e.quality / 100), {
      bytes: await (await i.convertToBlob({
        type: PIe(e.format),
        quality: o
      })).arrayBuffer(),
      width: n.width,
      height: n.height
    };
  } finally {
    r.close();
  }
}

async function IIe(e, t) {
  switch (t.pixelFormat) {
    case 0:
      {
        let t = new Uint32Array(e);
        for (let e = 0; e < t.length; e++) {
          let n = t[e],
            r = n >>> 24;
          if (r === 0 || r === 255) t[e] = n & 0xff00ff00 | (n & 0xff0000) >>> 16 | (n & 255) << 16;else {
            let i = r << 8,
              a = $2[i | n >>> 16 & 255],
              o = $2[i | n >>> 8 & 255],
              s = $2[i | n & 255];
            t[e] = (r << 24 | s << 16 | o << 8 | a) >>> 0;
          }
        }
        break;
      }
    default:
      {
        let e = t.pixelFormat;
        throw Error(`Unsupported pixel format: ${e}`);
      }
  }
  let n = new OffscreenCanvas(t.width, t.height),
    r = n.getContext(`2d`, {
      colorSpace: t.colorSpace
    });
  if (!r) throw Error(`Failed to create 2d context for raw bitmap`);
  return r.putImageData(new ImageData(new Uint8ClampedArray(e), t.width, t.height, {
    colorSpace: t.colorSpace
  }), 0, 0), createImageBitmap(n, t4);
}

var LIe = {
  name: `image-decode`,
  handlers: {
    0: {
      run: NIe,
      transferParams: e => [e.bytes],
      transferResult: e => {
        let t = [];
        return e.base != null && t.push(e.base), e.detail != null && t.push(e.detail), t;
      }
    },
    1: {
      run: FIe,
      transferParams: e => [e.bytes],
      transferResult: e => [e.bytes]
    }
  }
};
var r4 = 4096;
var RIe = UIe(512);
var zIe = WIe(2);
var BIe = WIe(1);
var VIe = [`bmp`, `gif`, `ico`, `jpg`, `png`, `webp`];
var HIe = `pencil:pending-image-`;
function UIe(e) {
  return e * 1024 * 1024;
}

function WIe(e) {
  return e * 1024 * 1024 * 1024;
}

var i4 = function (e) {
  return e[e.Unresolved = 0] = `Unresolved`, e[e.Resolved = 1] = `Resolved`, e[e.Unavailable = 2] = `Unavailable`, e;
}({});
var a4 = function (e) {
  return e[e.NotLoaded = 0] = `NotLoaded`, e[e.Loading = 1] = `Loading`, e[e.Decoded = 2] = `Decoded`, e[e.Ready = 3] = `Ready`, e;
}({});
var GIe = class {
  constructor() {
    this.state = 0, this.lastUsedFrame = 0, this.image = void 0, this.pendingUpload = void 0;
  }
  unload() {
    this.image != null && (this.image.delete(), this.image = void 0), this.pendingUpload != null && (this.pendingUpload.close(), this.pendingUpload = void 0), this.state = 0;
  }
};
var o4 = function (e) {
  return e[e.Loading = 0] = `Loading`, e[e.Ready = 1] = `Ready`, e[e.Unavailable = 2] = `Unavailable`, e;
}({});
var KIe = {
  status: 0
};
var qIe = {
  status: 2
};
var JIe = class {
  constructor() {
    this.state = 0, this.thumbnail = void 0;
  }
  unload() {
    this.thumbnail != null && URL.revokeObjectURL(this.thumbnail.url), this.thumbnail = void 0, this.state = 0;
  }
};
var s4 = function (e) {
  return e[e.Canvas = 0] = `Canvas`, e[e.Tile = 1] = `Tile`, e[e.RasterExport = 2] = `RasterExport`, e[e.PdfExport = 3] = `PdfExport`, e;
}({});
var YIe = class {
  constructor() {
    this.dimension = 0, this.distanceSquared = 1 / 0, this.optional = false, this.nodes = [];
  }
};
var XIe = class {
  constructor(e, t) {
    this.worldBounds = void 0, this.demands = new Map(), this.kind = e, this.worldBounds = t;
  }
};
var c4 = function (e) {
  return e[e.Import = 0] = `Import`, e[e.Generate = 1] = `Generate`, e;
}({});
var l4 = function (e) {
  return e[e.Url = 0] = `Url`, e[e.Producer = 1] = `Producer`, e;
}({});
var u4 = class {
  constructor(e) {
    this.status = {
      kind: 0
    }, this.source = {
      kind: 0
    }, this.destroyed = false, this.base = new GIe(), this.detail = new GIe(), this.pdf = new GIe(), this.thumbnail = new JIe(), this.loadFailed = false, this.optional = false, this.unwatchFile = void 0, this.texturesDemanded = false, this.pdfDemanded = false, this.exportDemanded = false, this.thumbnailDemanded = false, this.demandDimension = 0, this.demandDistanceSquared = 1 / 0, this.lastDemandedFrame = 0, this.url = e;
  }
  get isDemanded() {
    return this.texturesDemanded || this.pdfDemanded;
  }
  get isLoading() {
    return this.base.state === 1 || this.detail.state === 1 || this.pdf.state === 1 || this.thumbnail.state === 1;
  }
  baseTextureBytes() {
    switch (this.status.kind) {
      case 1:
        {
          let {
              width: e,
              height: t
            } = this.status,
            n = AIe(e, t) / Math.max(e, t);
          return e * n * t * n * 4;
        }
      case 0:
      case 2:
        return 1048576;
      default:
        {
          let e = this.status;
          throw Error(`Unhandled asset status ${e}`);
        }
    }
  }
  detailTextureBytes() {
    switch (this.status.kind) {
      case 1:
        {
          let {
              width: e,
              height: t
            } = this.status,
            n = Math.min(1, r4 / Math.max(e, t));
          return e * n * t * n * 4;
        }
      case 0:
      case 2:
        return r4 * r4 * 4;
      default:
        {
          let e = this.status;
          throw Error(`Unhandled asset status ${e}`);
        }
    }
  }
};
function d4(e, t) {
  return new Promise((n, r) => {
    e.then(e => {
      t.aborted || n(e);
    }, e => {
      t.aborted || r(e);
    });
  });
}

async function* ZIe(e, t) {
  try {
    for await (let n of e) t.aborted && (await new Promise(() => {})), yield n;
  } catch (e) {
    throw t.aborted && (await new Promise(() => {})), e;
  }
}


export { $2, $Fe, A2, AIe, B2, BIe, D2, DIe, E2, EIe, F2, GFe, HIe, I2, J2, JFe, K2, KFe, KIe, L2, LIe, M2, N2, O2, OIe, P2, Q2, R2, RIe, SIe, T2, U2, UPe, V2, VIe, W2, X2, XIe, Y2, YFe, YIe, Z2, ZFe, ZIe, ZPe, _2, a4, c4, cIe, d4, e4, eIe, hIe, i4, iIe, j2, jIe, k2, kIe, l4, mIe, n4, nIe, o4, q2, qFe, qIe, r4, rIe, s4, sIe, tIe, u4, v2, vIe, w2, xIe, yIe, z2, zIe };
