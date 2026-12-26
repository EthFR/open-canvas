import {
  Hx,
  Ie,
  Je,
  Logger,
  Qe,
  Qn,
  Re,
  SceneGraph,
  Sde,
  UBe,
  UPe,
  Xe,
  Xn,
  _2,
  _3,
  _We,
  an,
  b3,
  c6,
  cr,
  d3,
  e8,
  f3,
  gr,
  hn,
  ir,
  ke,
  l3,
  l6,
  lr,
  o3,
  on,
  q,
  r6,
  rb,
  ro,
  rr,
  sr,
  t6,
  u6,
  w6,
  yx,
  ze,
} from "../runtime.js";

var svgFilterLogger = new Logger(`pencil-editor:svg-filter`);
var OT = (function (arg1) {
  arg1[(arg1.Source = 0)] = `Source`;
  arg1[(arg1.DropShadow = 1)] = `DropShadow`;
  arg1[(arg1.InnerShadow = 2)] = `InnerShadow`;
  arg1[(arg1.Flood = 3)] = `Flood`;
  arg1[(arg1.InverseShadow = 4)] = `InverseShadow`;
  return arg1;
})({});
var kT = class extends Error {};
var AT = 1e-4;
var cxt = /^[+-]?(?:\d+\.?\d*|\.\d+)(?:e[+-]?\d+)?$/i;
function lxt(arg1, arg2, arg3) {
  if (arg1 != null && arg1 !== `none`)
    try {
      let value = arg1.match(/^url\(\s*['"]?#([^'")\s]+)['"]?\s*\)$/)?.[1],
        value2 = value == null ? void 0 : arg2.get(value);
      if (value2 == null) throw new kT(`not a reference to a <filter>`);
      if (value2.attributes.primitiveUnits === `objectBoundingBox`)
        throw new kT(`objectBoundingBox primitive units`);
      let options = {
        previous: void 0,
        results: new Map(),
        currentColor: arg3,
        linearRgb: value2.attributes[`color-interpolation-filters`] !== `sRGB`,
      };
      for (let value4 of value2.children) {
        let result = uxt(value4, options);
        value4.attributes.result && options.results.set(value4.attributes.result, result);
        options.previous = result;
      }
      let value3 = options.previous ?? [];
      dxt(value3);
      return value3;
    } catch (error) {
      if (error instanceof kT) {
        svgFilterLogger.debug(`Left out SVG filter '${arg1}': ${error.message}`);
        return;
      }
      throw error;
    }
}

function uxt(arg1, arg2) {
  let attributes = arg1.attributes;
  switch (arg1.name) {
    case `feGaussianBlur`: {
      let result = jT(attributes.in, arg2),
        result2 = Cxt(attributes.stdDeviation),
        value = result2[0] ?? 0,
        value2 = result2[1] ?? value;
      return result2.length > 2 || value < 0 || value2 < 0 ? result : _xt(result, value, value2);
    }
    case `feOffset`:
      return gxt(jT(attributes.in, arg2), RT(attributes.dx, 0), RT(attributes.dy, 0));
    case `feDropShadow`: {
      let result = jT(attributes.in, arg2),
        result2 = Cxt(attributes.stdDeviation ?? `2`),
        result3 = Math.max(0, result2[0] ?? 0),
        result4 = Math.max(0, result2[1] ?? result3);
      return IT(
        vxt(
          pxt(Sxt(arg1, arg2)),
          gxt(_xt(hxt(result), result3, result4), RT(attributes.dx, 2), RT(attributes.dy, 2)),
        ),
        result,
      );
    }
    case `feFlood`:
      return pxt(Sxt(arg1, arg2));
    case `feMerge`: {
      let items = [];
      for (let value of arg1.children) items = IT(items, jT(value.attributes.in, arg2));
      return items;
    }
    case `feBlend`: {
      let value = attributes.mode ?? `normal`;
      if (value !== `normal`) throw new kT(`feBlend mode '${value}'`);
      return IT(jT(attributes.in2, arg2), jT(attributes.in, arg2));
    }
    case `feComposite`: {
      let result = jT(attributes.in, arg2),
        result2 = jT(attributes.in2, arg2);
      switch (attributes.operator ?? `over`) {
        case `over`:
          return IT(result2, result);
        case `in`:
          return vxt(result, result2);
        case `out`:
          return yxt(result, result2);
        case `arithmetic`:
          return bxt(
            result,
            result2,
            RT(attributes.k1, 0),
            RT(attributes.k2, 0),
            RT(attributes.k3, 0),
            RT(attributes.k4, 0),
          );
        default:
          throw new kT(`feComposite operator '${attributes.operator}'`);
      }
    }
    case `feColorMatrix`: {
      if ((attributes.type ?? `matrix`) !== `matrix`)
        throw new kT(`feColorMatrix type '${attributes.type}'`);
      let result = jT(attributes.in, arg2),
        result2 = Cxt(attributes.values);
      if (result2.length !== 20) return result;
      let value = attributes[`color-interpolation-filters`];
      return xxt(result, result2, value == null ? arg2.linearRgb : value !== `sRGB`);
    }
    default:
      throw new kT(`<${arg1.name}>`);
  }
}

function jT(arg1, arg2) {
  switch (arg1) {
    case `SourceGraphic`:
      return fxt();
    case `SourceAlpha`:
      return [MT(1, [0, 0, 0, 1])];
    case `BackgroundImage`:
    case `BackgroundAlpha`:
    case `FillPaint`:
    case `StrokePaint`:
      throw new kT(`in="${arg1}"`);
    default:
      return (arg1 ? arg2.results.get(arg1) : void 0) ?? arg2.previous ?? fxt();
  }
}

function dxt(arg1) {
  let value = false;
  for (let value2 of arg1)
    switch (value2.kind) {
      case 0:
        value = true;
        break;
      case 1:
        if (value) throw new kT(`a shadow over the source graphic`);
        break;
      case 2:
        if (!value) throw new kT(`an inner shadow under the shape`);
        break;
      case 3:
      case 4:
        throw new kT(`paint outside the source graphic`);
      default: {
        let kind = value2.kind;
        throw Error(`Unhandled SVG filter layer: ${kind}`);
      }
    }
  if (arg1.length > 0 && !value) throw new kT(`a result without the source graphic`);
}

function MT(arg1, arg2) {
  return {
    kind: arg1,
    dx: 0,
    dy: 0,
    sigmaX: 0,
    sigmaY: 0,
    red: arg2[0],
    green: arg2[1],
    blue: arg2[2],
    alpha: arg2[3],
  };
}

function fxt() {
  return [MT(0, [0, 0, 0, 1])];
}

function pxt(arg1) {
  return arg1[3] <= 0 ? [] : [MT(3, arg1)];
}

function NT(arg1) {
  for (let value of arg1) if (value.kind === 0) return value;
}

function PT(arg1) {
  if (arg1.length === 1 && arg1[0].kind !== 0) return arg1[0];
}

function FT(arg1) {
  let value = arg1.length === 1 ? arg1[0] : void 0;
  return value == null || value.sigmaX !== 0 || value.sigmaY !== 0
    ? false
    : value.kind === 0 ||
        (value.kind === 1 && value.dx === 0 && value.dy === 0 && value.alpha >= 0.9999 && mxt(value));
}

function mxt(arg1) {
  return arg1.red < AT && arg1.green < AT && arg1.blue < AT;
}

function hxt(arg1) {
  let value = arg1.length === 1 ? NT(arg1) : void 0;
  if (value == null) throw new kT(`the alpha of a composited image`);
  let result = MT(1, [0, 0, 0, 1]);
  result.sigmaX = value.sigmaX;
  result.sigmaY = value.sigmaY;
  return [result];
}

function gxt(arg1, arg2, arg3) {
  if (arg2 === 0 && arg3 === 0) return arg1;
  let result = PT(arg1);
  if (result == null) throw new kT(`an offset of the source graphic`);
  let options = {
    ...result,
  };
  result.kind !== 3 && ((options.dx += arg2), (options.dy += arg3));
  return [options];
}

function _xt(arg1, arg2, arg3) {
  if (arg2 === 0 && arg3 === 0) return arg1;
  let value = NT(arg1) ?? PT(arg1);
  if (value == null) throw new kT(`a blur of several shadows`);
  let items = [];
  for (let value2 of arg1) {
    let options = {
      ...value2,
    };
    value2 === value &&
      value2.kind !== 3 &&
      ((options.sigmaX = Math.hypot(value2.sigmaX, arg2)),
      (options.sigmaY = Math.hypot(value2.sigmaY, arg3)));
    items.push(options);
  }
  return items;
}

function IT(arg1, arg2) {
  if (arg1.length === 0) return arg2;
  if (arg2.length === 0) return arg1;
  let result = NT(arg1),
    result2 = NT(arg2);
  if (result != null && result2 != null) throw new kT(`the source graphic painted twice`);
  let value = result ?? result2;
  if (value != null && (value.sigmaX !== 0 || value.sigmaY !== 0))
    throw new kT(`a blurred source graphic with shadows`);
  return arg1.concat(arg2);
}

function vxt(arg1, arg2) {
  if (arg1.length === 0 || arg2.length === 0) return [];
  let result = PT(arg1),
    result2 = PT(arg2);
  if (FT(arg2)) {
    if (FT(arg1) || result?.kind === 2) return arg1;
    if (result?.kind === 4) {
      let options = {
        ...result,
      };
      options.kind = 2;
      return [options];
    }
  }
  if (result2?.kind === 3 && result != null) {
    let options = {
      ...result,
    };
    options.alpha *= result2.alpha;
    return [options];
  }
  if (result?.kind === 3 && result2 != null) {
    let options = {
      ...result2,
    };
    options.red = result.red;
    options.green = result.green;
    options.blue = result.blue;
    options.alpha = result.alpha * result2.alpha;
    return [options];
  }
  throw new kT(`a composite 'in' of two shapes`);
}

function yxt(arg1, arg2) {
  if (arg1.length === 0 || arg2.length === 0) return arg1;
  let result = PT(arg1),
    result2 = PT(arg2);
  if (FT(arg2) && result?.kind === 1) return arg1;
  if (result?.kind === 3 && result2?.kind === 1 && result2.alpha >= 0.9999) {
    let options = {
      ...result2,
    };
    options.kind = 4;
    options.red = result.red;
    options.green = result.green;
    options.blue = result.blue;
    options.alpha = result.alpha;
    return [options];
  }
  throw new kT(`a composite 'out' of two shapes`);
}

function bxt(arg1, arg2, arg3, arg4, arg5, arg6) {
  let result = PT(arg1);
  if (
    f3(arg3, 0, AT) &&
    f3(arg4, -1, AT) &&
    f3(arg5, 1, AT) &&
    f3(arg6, 0, AT) &&
    PT(arg2) != null &&
    FT(arg2) &&
    result?.kind === 1 &&
    result.alpha >= 0.9999 &&
    mxt(result)
  ) {
    let options = {
      ...result,
    };
    options.kind = 2;
    return [options];
  }
  throw new kT(`an arithmetic composite`);
}

function xxt(arg1, arg2, arg3) {
  let result = PT(arg1);
  if (result == null) throw new kT(`a color matrix on the source graphic`);
  let value = arg3 ? l6(result.red) : result.red,
    value2 = arg3 ? l6(result.green) : result.green,
    value3 = arg3 ? l6(result.blue) : result.blue,
    value4 = result.kind === 3 ? result.alpha : 0;
  if (
    result.kind !== 3 &&
    (!f3(arg2[3], 0, AT) ||
      !f3(arg2[8], 0, AT) ||
      !f3(arg2[13], 0, AT) ||
      !f3(LT(arg2, 15, value, value2, value3, 0), 0, AT))
  )
    throw new kT(`a color matrix that reshapes a shadow`);
  let value5 = arg2[18] * result.alpha;
  if (value5 > 1.0001 && (result.sigmaX > 0 || result.sigmaY > 0))
    throw new kT(`a color matrix that hardens a blur`);
  let options = {
    ...result,
  };
  options.red = LT(arg2, 0, value, value2, value3, value4);
  options.green = LT(arg2, 5, value, value2, value3, value4);
  options.blue = LT(arg2, 10, value, value2, value3, value4);
  options.alpha =
    result.kind === 3 ? LT(arg2, 15, value, value2, value3, result.alpha) : d3(0, value5, 1);
  arg3 &&
    ((options.red = c6(options.red)),
    (options.green = c6(options.green)),
    (options.blue = c6(options.blue)));
  return [options];
}

function LT(arg1, arg2, arg3, arg4, arg5, arg6) {
  return d3(
    0,
    arg1[arg2] * arg3 +
      arg1[arg2 + 1] * arg4 +
      arg1[arg2 + 2] * arg5 +
      arg1[arg2 + 3] * arg6 +
      arg1[arg2 + 4],
    1,
  );
}

function Sxt(arg1, arg2) {
  let attributes = arg1.attributes,
    value = attributes[`flood-color`] ?? `black`,
    result = Hx(value === `currentColor` ? arg2.currentColor : value);
  if (result == null) throw new kT(`flood-color '${value}'`);
  result[3] *= d3(0, RT(attributes[`flood-opacity`], 1), 1);
  return result;
}

function RT(arg1, arg2) {
  let value = arg1?.trim();
  return value == null || !cxt.test(value) ? arg2 : Number.parseFloat(value);
}

function Cxt(arg1) {
  let items = [];
  if (arg1 == null) return items;
  for (let value of arg1.trim().split(/[\s,]+/))
    if (value !== ``) {
      if (!cxt.test(value)) return [];
      items.push(Number.parseFloat(value));
    }
  return items;
}

var svgLogger = new Logger(`pencil-editor:svg`);
function wxt(arg1) {
  let value = arg1;
  for (let result = value.lastIndexOf(`var(`); result !== -1; ) {
    let number = 1,
      value2 = -1,
      value3 = result + 4;
    for (; value3 < value.length && number > 0; ) {
      let value5 = value[value3];
      value5 === `(`
        ? number++
        : value5 === `)`
          ? number--
          : value5 === `,` && number === 1 && value2 === -1 && (value2 = value3);
      value3++;
    }
    if (number > 0) return value;
    let value4 = value2 === -1 ? `` : value.slice(value2 + 1, value3 - 1).trim();
    value = value.slice(0, result) + value4 + value.slice(value3);
    result = value.lastIndexOf(`var(`);
  }
  return value;
}

function Txt(arg1) {
  return arg1.includes(`var(`)
    ? arg1.replace(/style\s*=\s*("[^"]*"|'[^']*')/gi, (arg12, arg2) => {
        if (!arg2.includes(`var(`)) return arg12;
        let value = arg2[0];
        return `style=${value}${wxt(arg2.slice(1, -1))}${value}`;
      })
    : arg1;
}

function Ext(arg1) {
  return UPe(Txt(arg1), {
    multipass: true,
    plugins: [
      {
        name: `preset-default`,
        params: {
          overrides: {
            convertShapeToPath: false,
            inlineStyles: {
              onlyMatchedOnce: false,
            },
            convertColors: {
              currentColor: false,
              names2hex: true,
              rgb2hex: true,
              convertCase: false,
              shorthex: true,
              shortname: false,
            },
          },
        },
      },
      {
        name: `convertTransform`,
        params: {
          convertToShorts: false,
          floatPrecision: 3,
          transformPrecision: 5,
          matrixToTransform: false,
          shortTranslate: false,
          shortScale: false,
          shortRotate: false,
          removeUseless: true,
          collapseIntoOne: true,
        },
      },
      `convertStyleToAttrs`,
    ],
  }).data;
}

var Dxt = new WeakSet();
function Oxt(arg1) {
  return arg1;
}

function kxt(arg1, arg2, arg3) {
  if (arg2 === 1 && arg3 === 1) return;
  let result = Math.sqrt(Math.abs(arg2 * arg3));
  if (
    (arg1.x != null && (arg1.x *= arg2),
    arg1.y != null && (arg1.y *= arg3),
    arg1.width != null && (arg1.width *= arg2),
    arg1.height != null && (arg1.height *= arg3),
    arg1.strokeWidth != null &&
      !arg1.nonScalingStroke &&
      !Dxt.has(arg1) &&
      ((arg1.strokeWidth *= result), arg1.strokeDash != null))
  )
    for (let number = 0; number < arg1.strokeDash.length; number++) arg1.strokeDash[number] *= result;
  if (
    (arg1.cornerRadius != null && (arg1.cornerRadius *= result),
    arg1.fontSize != null && (arg1.fontSize *= result),
    Array.isArray(arg1.effect))
  )
    for (let value of arg1.effect) Axt(value, arg2, arg3, result);
  else arg1.effect != null && Axt(arg1.effect, arg2, arg3, result);
  for (let value of arg1.children ?? []) kxt(value, arg2, arg3);
}

function Axt(arg1, arg2, arg3, arg4) {
  switch (arg1.type) {
    case `shadow`:
      (typeof arg1.blur == `number` && (arg1.blur *= arg4),
        arg1.offset != null && typeof arg1.offset.x == `number` && (arg1.offset.x *= arg2),
        arg1.offset != null && typeof arg1.offset.y == `number` && (arg1.offset.y *= arg3));
      break;
    case `blur`:
    case `background_blur`:
      typeof arg1.radius == `number` && (arg1.radius *= arg4);
      break;
    case `glass`:
      (typeof arg1.refraction == `number` && (arg1.refraction *= arg4),
        typeof arg1.depth == `number` && (arg1.depth *= arg4),
        typeof arg1.blur == `number` && (arg1.blur *= arg4));
      break;
    case `shader`:
      break;
    default:
      throw Error(`Unhandled effect: ${arg1}`);
  }
}

function jxt(arg1) {
  delete arg1.nonScalingStroke;
  Dxt.delete(arg1);
  for (let value of arg1.children ?? []) jxt(value);
}

function BT(arg1) {
  if (!arg1) return;
  let result = parseFloat(arg1);
  if (!Number.isNaN(result))
    return arg1.trimEnd().endsWith(`%`) ? d3(0, result / 100, 1) : d3(0, result, 1);
}

function VT(arg1) {
  if (!arg1) return;
  let result = parseFloat(arg1);
  if (!Number.isNaN(result)) return result;
}

var Mxt = {
  "alignment-baseline": {
    inherits: false,
    initial: `auto`,
  },
  "baseline-shift": {
    inherits: false,
    initial: `baseline`,
  },
  color: {
    inherits: true,
    initial: `currentColor`,
  },
  "color-interpolation": {
    inherits: true,
    initial: `sRGB`,
  },
  "color-rendering": {
    inherits: true,
    initial: `auto`,
  },
  direction: {
    inherits: true,
    initial: `ltr`,
  },
  display: {
    inherits: false,
    initial: `inline`,
  },
  "dominant-baseline": {
    inherits: true,
    initial: `auto`,
  },
  fill: {
    inherits: true,
    initial: `black`,
  },
  "fill-opacity": {
    inherits: true,
    initial: `1`,
  },
  "fill-rule": {
    inherits: true,
    initial: `nonzero`,
  },
  "font-variant": {
    inherits: true,
    initial: `normal`,
  },
  "glyph-orientation-vertical": {
    inherits: true,
    initial: `auto`,
  },
  "image-rendering": {
    inherits: true,
    initial: `auto`,
  },
  "line-height": {
    inherits: true,
    initial: `normal`,
  },
  marker: {
    inherits: true,
    initial: `none`,
  },
  "marker-end": {
    inherits: true,
    initial: `none`,
  },
  "marker-mid": {
    inherits: true,
    initial: `none`,
  },
  "marker-start": {
    inherits: true,
    initial: `none`,
  },
  opacity: {
    inherits: false,
    initial: `1`,
  },
  overflow: {
    inherits: false,
    initial: `visible`,
  },
  "paint-order": {
    inherits: true,
    initial: `normal`,
  },
  "pointer-events": {
    inherits: true,
    initial: `visiblePainted`,
  },
  "shape-rendering": {
    inherits: true,
    initial: `auto`,
  },
  "stop-color": {
    inherits: false,
    initial: `black`,
  },
  "stop-opacity": {
    inherits: false,
    initial: `1`,
  },
  stroke: {
    inherits: true,
    initial: `none`,
  },
  "stroke-dasharray": {
    inherits: true,
    initial: `none`,
  },
  "stroke-dashoffset": {
    inherits: true,
    initial: `0`,
  },
  "stroke-linecap": {
    inherits: true,
    initial: `butt`,
  },
  "stroke-linejoin": {
    inherits: true,
    initial: `miter`,
  },
  "stroke-miterlimit": {
    inherits: true,
    initial: `4`,
  },
  "stroke-opacity": {
    inherits: true,
    initial: `1`,
  },
  "stroke-width": {
    inherits: true,
    initial: `1`,
  },
  "text-anchor": {
    inherits: true,
    initial: `start`,
  },
  "text-decoration": {
    inherits: false,
    initial: `none`,
  },
  "text-rendering": {
    inherits: true,
    initial: `auto`,
  },
  "vector-effect": {
    inherits: false,
    initial: `none`,
  },
  visibility: {
    inherits: true,
    initial: `visible`,
  },
  "white-space": {
    inherits: true,
    initial: `normal`,
  },
  "writing-mode": {
    inherits: false,
    initial: `lr-tb`,
  },
  "font-size": {
    inherits: true,
    initial: `16`,
  },
  "font-family": {
    inherits: true,
    initial: void 0,
  },
  "font-weight": {
    inherits: true,
    initial: `400`,
  },
  "font-style": {
    inherits: true,
    initial: `normal`,
  },
  "stroke-alignment": {
    inherits: true,
    initial: `center`,
  },
};
function HT(arg1, arg2) {
  return arg1[arg2] ?? Mxt[arg2]?.initial;
}

function Nxt(arg1) {
  let options = {};
  for (let [value, value2] of Object.entries(arg1)) Mxt[value]?.inherits && (options[value] = value2);
  return options;
}

function UT(arg1, arg2) {
  let result = Nxt(arg1);
  for (let value in arg2) {
    let value2 = arg2[value];
    if (value2 === `inherit`) {
      let value3 = arg1[value];
      value3 != null && (result[value] = value3);
    } else result[value] = value2;
  }
  return result;
}

function Pxt(arg1) {
  switch (arg1) {
    case `defs`:
    case `clipPath`:
    case `mask`:
    case `pattern`:
    case `symbol`:
    case `marker`:
      return true;
    default:
      return false;
  }
}

function Fxt(arg1) {
  switch (arg1) {
    case `path`:
    case `polygon`:
    case `polyline`:
    case `rect`:
    case `circle`:
    case `ellipse`:
    case `line`:
      return true;
    default:
      return false;
  }
}

function Ixt(arg1) {
  switch (arg1) {
    case `svg`:
    case `g`:
    case `a`:
      return true;
    default:
      return false;
  }
}

var Lxt = {
  px: 1,
  in: 96,
  pc: 16,
  pt: 96 / 72,
  cm: 96 / 2.54,
  mm: 96 / 25.4,
  q: 96 / 25.4 / 4,
};
var Rxt = /[a-zA-Z]+$/;
function zxt(arg1, arg2) {
  let [value, value2, value3, value4] = i5t(arg1.viewBox),
    result = GT(arg1.width, arg2, 0),
    result2 = GT(arg1.height, arg2, 1);
  value3 > 0 &&
    value4 > 0 &&
    (result == null && result2 != null
      ? (result = (value3 / value4) * result2)
      : result2 == null && result != null && (result2 = (value4 / value3) * result));
  let value5 = result ?? value3,
    value6 = result2 ?? value4;
  return {
    box: {
      x: value,
      y: value2,
      width: value3,
      height: value4,
    },
    width: value5,
    height: value6,
    explicitWidth: result,
    explicitHeight: result2,
    viewport: {
      width: value3 > 0 ? value3 : value5,
      height: value4 > 0 ? value4 : value6,
    },
    matrix: Hxt(value, value2, value3, value4, value5, value6, arg1.preserveAspectRatio),
  };
}

function Bxt(arg1, arg2) {
  return {
    x: WT(arg1.x, arg2, 0) ?? 0,
    y: WT(arg1.y, arg2, 1) ?? 0,
    width: WT(arg1.width, arg2, 0) ?? arg2.width,
    height: WT(arg1.height, arg2, 1) ?? arg2.height,
  };
}

function WT(arg1, arg2, arg3) {
  if (!arg1) return;
  let result = parseFloat(arg1);
  if (Number.isNaN(result)) return;
  let result2 = arg1.trimEnd();
  if (!result2.endsWith(`%`)) {
    let value = Rxt.exec(result2)?.[0];
    if (value == null) return result;
    let value2 = Lxt[value.toLowerCase()];
    if (value2 == null) {
      svgLogger.warn(`Unsupported SVG unit '${value}'`);
      return;
    }
    return result * value2;
  }
  switch (arg3) {
    case 0:
      return (result / 100) * arg2.width;
    case 1:
      return (result / 100) * arg2.height;
    case 2: {
      let result3 = Math.sqrt((arg2.width * arg2.width + arg2.height * arg2.height) / 2);
      return (result / 100) * result3;
    }
  }
}

function GT(arg1, arg2, arg3) {
  if (!(arg1?.trimEnd().endsWith(`%`) && (arg3 === 0 ? arg2.width : arg2.height) <= 0))
    return WT(arg1, arg2, arg3);
}

function Vxt(arg1) {
  let result = (arg1 ?? ``).trim().split(/\s+/).filter(Boolean);
  result[0] === `defer` && result.shift();
  let value = result[0] ?? `xMidYMid`;
  if (value === `none`) return;
  let result2 = value.match(/^x(Min|Mid|Max)Y(Min|Mid|Max)$/),
    handleAction = (arg12) => (arg12 === `Min` ? 0 : arg12 === `Max` ? 1 : 0.5);
  return {
    alignX: handleAction(result2?.[1]),
    alignY: handleAction(result2?.[2]),
    slice: result[1] === `slice`,
  };
}

function Hxt(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  let value = new w6();
  if (arg3 <= 0 || arg4 <= 0 || arg5 < 0 || arg6 < 0) return value;
  let value2 = arg5 / arg3,
    value3 = arg6 / arg4,
    number = 0,
    number2 = 0,
    result = Vxt(arg7);
  if (result && Math.abs(value2 - value3) > 1e-6) {
    let value4 = result.slice ? Math.max(value2, value3) : Math.min(value2, value3);
    number = (arg5 - arg3 * value4) * result.alignX;
    number2 = (arg6 - arg4 * value4) * result.alignY;
    value2 = value4;
    value3 = value4;
  }
  value.translate(-arg1, -arg2);
  value.scale(value2, value3);
  value.translate(number, number2);
  return value;
}

function Uxt(arg1) {
  switch (arg1) {
    case `butt`:
      return `butt`;
    case `round`:
      return `round`;
    case `square`:
      return `square`;
  }
  return `butt`;
}

function Wxt(arg1, arg2, arg3) {
  if (arg1 == null) return;
  let result = arg1.trim();
  if (result === `` || result === `none`) return;
  let items = [];
  for (let value of result.split(/\s*,\s*|\s+/)) {
    let result2 = WT(value, arg2, 2);
    if (result2 == null || result2 < 0) return;
    items.push(result2 * arg3);
  }
  return items;
}

function Gxt(arg1) {
  switch (arg1) {
    case `miter`:
      return `miter`;
    case `round`:
      return `round`;
    case `bevel`:
      return `bevel`;
  }
  return `miter`;
}

function Kxt(arg1) {
  switch (arg1) {
    case `center`:
      return `center`;
    case `inner`:
      return `inner`;
    case `outer`:
      return `outer`;
  }
  return `center`;
}

function KT(arg1, value = `#000000`) {
  if (arg1 === `currentColor`) return value;
  if (typeof arg1 != `string`) return;
  if (arg1.startsWith(`#`)) return arg1;
  let result = Hx(arg1);
  if (result == null) arg1.includes(`(`) && svgLogger.warn(`Invalid color '${arg1}'`);
  else return t6(result);
}

function qxt(arg1, arg2) {
  if (!arg2) return;
  let fontForFamily = arg1.getFontForFamily(arg2);
  if (fontForFamily) return fontForFamily.name;
}

function Jxt(arg1) {
  if (
    arg1 &&
    ((arg1 = arg1.toLowerCase()),
    [`normal`, `bold`, `100`, `200`, `300`, `400`, `500`, `600`, `700`, `800`, `900`, `950`].includes(
      arg1,
    ))
  )
    return arg1;
}

function Yxt(arg1) {
  let value = new w6(),
    items = [...arg1.matchAll(/(\w+)\s*\(([^)]+)\)/g)];
  for (let value2 of items) {
    let value3 = value2[1],
      result = value2[2].split(/[\s,]+/).map(parseFloat);
    switch (value3) {
      case `translate`:
        value.append(new w6().set(1, 0, 0, 1, result[0] || 0, result[1] || 0));
        break;
      case `rotate`: {
        let result2 = l3(result[0] || 0),
          result3 = Math.cos(result2),
          result4 = Math.sin(result2),
          value4 = result[1] || 0,
          value5 = result[2] || 0;
        value.append(new w6().set(1, 0, 0, 1, value4, value5));
        value.append(new w6().set(result3, result4, -result4, result3, 0, 0));
        value.append(new w6().set(1, 0, 0, 1, -value4, -value5));
        break;
      }
      case `scale`: {
        let value4 = result[0] ?? 1,
          value5 = result[1] ?? value4;
        value.append(new w6().set(value4, 0, 0, value5, 0, 0));
        break;
      }
      case `skewX`:
        value.append(new w6().set(1, 0, Math.tan(l3(result[0])), 1, 0, 0));
        break;
      case `skewY`:
        value.append(new w6().set(1, Math.tan(l3(result[0])), 0, 1, 0, 0));
        break;
      case `matrix`:
        value.append(new w6().set(result[0], result[1], result[2], result[3], result[4], result[5]));
    }
  }
  return value;
}

function Xxt(arg1) {
  let { x, y, width, height, radiusX, radiusY } = arg1;
  if (radiusX > 0 && radiusY > 0) {
    let value = width - 2 * radiusX,
      value2 = height - 2 * radiusY,
      text = `a${radiusX} ${radiusY} 0 0 1`;
    return `M${x + radiusX} ${y}h${value}${text} ${radiusX} ${radiusY}v${value2}${text} ${-radiusX} ${radiusY}h${-value}${text} ${-radiusX} ${-radiusY}v${-value2}${text} ${radiusX} ${-radiusY}z`;
  }
  return `M${x} ${y}h${width}v${height}h${-width}z`;
}

function Zxt(arg1) {
  let { centerX, centerY, radiusX, radiusY } = arg1;
  return `M${centerX - radiusX} ${centerY}a${radiusX} ${radiusY} 0 1 0 ${2 * radiusX} 0a${radiusX} ${radiusY} 0 1 0 ${-2 * radiusX} 0z`;
}

function qT(arg1) {
  let result = Math.hypot(arg1.a, arg1.b),
    result2 = Math.hypot(arg1.c, arg1.d),
    result3 = _3(arg1.a, arg1.b, arg1.c, arg1.d);
  return Math.abs(result3) > 1e-6 * result * result2;
}

function JT(arg1, arg2, arg3, arg4, arg5) {
  let result = arg1.apply({
      x: arg2,
      y: arg3,
    }),
    result2 = e8(new w6().set(arg1.a, arg1.b, arg1.c, arg1.d, result.x, result.y)),
    result3 = Math.hypot(arg1.a, arg1.b),
    result4 = Math.hypot(arg1.c, arg1.d),
    value = new w6();
  value.rotate(result2.rotation);
  value.translate(result.x, result.y);
  value.invert();
  value.append(arg1);
  return {
    x: result2.x,
    y: result2.y,
    rotation: result2.rotation,
    flipX: result2.flipX,
    flipY: result2.flipY,
    width: arg4 * result3,
    height: arg5 * result4,
    scale: Math.sqrt(Math.abs(b3(arg1))),
    matrix: value,
    bounds: {
      x: arg2,
      y: arg3,
      width: arg4,
      height: arg5,
    },
  };
}

function YT(arg1, arg2) {
  arg1.x = arg2.x;
  arg1.y = arg2.y;
  let result = rb(arg2.rotation);
  result !== 0 && (arg1.rotation = result);
  arg2.flipX && (arg1.flipX = true);
  arg2.flipY && (arg1.flipY = true);
}

function Qxt(arg1) {
  if (arg1 != null) return /^url\(\s*['"]?#([^'")\s]+)['"]?\s*\)/.exec(arg1)?.[1];
}

function $xt(arg1, arg2) {
  let items = [arg2];
  for (let number = 0; number < 8; number++) {
    let value = items[items.length - 1],
      value2 = value.attributes.href ?? value.attributes[`xlink:href`] ?? ``;
    if (!value2.startsWith(`#`)) break;
    let result = arg1.get(value2.slice(1));
    if (!result || items.includes(result)) break;
    items.push(result);
  }
  return items;
}

function e5t(arg1, arg2) {
  for (let value of arg1) {
    let value2 = value.attributes[arg2];
    if (value2 != null) return value2;
  }
}

function t5t(arg1, arg2) {
  if (!arg1) return arg2;
  let result = parseFloat(arg1);
  return Number.isNaN(result) ? arg2 : arg1.trimEnd().endsWith(`%`) ? result / 100 : result;
}

function XT(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = e5t(arg1, arg2) ?? arg3;
  return arg4 ? (WT(value, arg5, arg6) ?? 0) : t5t(value, 0);
}

function n5t(arg1) {
  let items = [],
    value;
  for (let value2 of arg1) {
    for (let value3 of value2.children)
      if (value3.name === `stop`) {
        value = value2;
        break;
      }
    if (value) break;
  }
  if (!value) return items;
  for (let value2 of value.children) {
    if (value2.name !== `stop`) continue;
    let value3 = KT(value2.attributes[`stop-color`]) ?? `#000000`,
      result = BT(value2.attributes[`stop-opacity`]);
    result != null && (value3 = r6(value3, result));
    items.push({
      color: value3,
      position: d3(0, t5t(value2.attributes.offset, 0), 1),
    });
  }
  return items;
}

function r5t(arg1, arg2, arg3, arg4) {
  let result = $xt(arg1.gradients, arg2),
    result2 = n5t(result);
  if (result2.length === 0) return;
  let viewport = arg1.viewport,
    value = e5t(result, `gradientUnits`) === `userSpaceOnUse`,
    result3 = arg4.matrix.clone();
  if (!value) {
    let bounds = arg4.bounds;
    result3.append(new w6().set(bounds.width, 0, 0, bounds.height, bounds.x, bounds.y));
  }
  let result4 = e5t(result, `gradientTransform`);
  result4 && result3.append(Yxt(result4));
  let width = arg4.width,
    height = arg4.height,
    options = {
      type: `gradient`,
      gradientType: `linear`,
      colors: result2,
    };
  arg3 != null && arg3 < 1 && (options.opacity = arg3);
  let color = result2[result2.length - 1].color;
  switch (arg2.name) {
    case `radialGradient`: {
      let result5 = XT(result, `cx`, `50%`, value, viewport, 0),
        result6 = XT(result, `cy`, `50%`, value, viewport, 1),
        result7 = XT(result, `r`, `50%`, value, viewport, 2);
      if (result7 <= 0) return arg3 == null ? color : r6(color, arg3);
      let result8 = result3.apply({
          x: result5,
          y: result6,
        }),
        result9 = result3.apply({
          x: result5 + result7,
          y: result6,
        }),
        result10 = result3.apply({
          x: result5,
          y: result6 + result7,
        }),
        options2 = {
          x: o3(result8.x, width),
          y: o3(result8.y, height),
        },
        options3 = {
          x: o3(result9.x, width) - options2.x,
          y: o3(result9.y, height) - options2.y,
        },
        options4 = {
          x: o3(result10.x, width) - options2.x,
          y: o3(result10.y, height) - options2.y,
        };
      options.gradientType = `radial`;
      options.center = options2;
      options.size = {
        width: 2 * Math.hypot(options3.x, options3.y),
        height: 2 * Math.hypot(options4.x, options4.y),
      };
      options.rotation = rb(Math.atan2(options3.y, options3.x));
      return options;
    }
    case `linearGradient`: {
      let result5 = result3.apply({
          x: XT(result, `x1`, `0%`, value, viewport, 0),
          y: XT(result, `y1`, `0%`, value, viewport, 1),
        }),
        result6 = result3.apply({
          x: XT(result, `x2`, `100%`, value, viewport, 0),
          y: XT(result, `y2`, `0%`, value, viewport, 1),
        }),
        options2 = {
          x: o3(result5.x, width),
          y: o3(result5.y, height),
        },
        options3 = {
          x: o3(result6.x, width),
          y: o3(result6.y, height),
        },
        options4 = {
          x: (options2.x + options3.x) / 2,
          y: (options2.y + options3.y) / 2,
        },
        options5 = {
          x: options3.x - options4.x,
          y: options3.y - options4.y,
        },
        result7 = Math.hypot(options5.x, options5.y);
      return result7 === 0
        ? arg3 == null
          ? color
          : r6(color, arg3)
        : ((options.center = options4),
          (options.size = {
            height: 2 * result7,
          }),
          (options.rotation = rb(Math.atan2(options5.x, -options5.y))),
          options);
    }
  }
  svgLogger.error(`Unhandled SVG gradient '${arg2.name}'`);
}

function i5t(arg1) {
  let [value, value2, value3, value4] = arg1?.split(/[\s,]+/).map(parseFloat) ?? [];
  return !(value3 > 0) || !(value4 > 0) ? [0, 0, 0, 0] : [value, value2, value3, value4];
}

function a5t(arg1, arg2) {
  let result = WT(arg1.width, arg2, 0),
    result2 = WT(arg1.height, arg2, 1);
  if (result == null || result2 == null || result <= 0 || result2 <= 0) return;
  let result3 = WT(arg1.rx, arg2, 0),
    result4 = WT(arg1.ry, arg2, 1);
  (result3 == null || result3 < 0) && (result3 = result4);
  (result4 == null || result4 < 0) && (result4 = result3);
  return {
    x: WT(arg1.x, arg2, 0) ?? 0,
    y: WT(arg1.y, arg2, 1) ?? 0,
    width: result,
    height: result2,
    radiusX: Math.min(Math.max(0, result3 ?? 0), result / 2),
    radiusY: Math.min(Math.max(0, result4 ?? 0), result2 / 2),
  };
}

function o5t(arg1, arg2) {
  let result = WT(arg1.r, arg2, 2),
    value = WT(arg1.rx, arg2, 0) ?? result,
    value2 = WT(arg1.ry, arg2, 1) ?? result;
  if (
    ((value ??= value2),
    (value2 ??= value),
    !(value == null || value2 == null || value <= 0 || value2 <= 0))
  )
    return {
      centerX: WT(arg1.cx, arg2, 0) ?? 0,
      centerY: WT(arg1.cy, arg2, 1) ?? 0,
      radiusX: value,
      radiusY: value2,
    };
}

function s5t(arg1, arg2) {
  return [
    WT(arg1.x1, arg2, 0) ?? 0,
    WT(arg1.y1, arg2, 1) ?? 0,
    WT(arg1.x2, arg2, 0) ?? 0,
    WT(arg1.y2, arg2, 1) ?? 0,
  ];
}

function c5t(arg1, arg2, arg3) {
  let value = arg3 ?? new Map(),
    id2 = arg1.attributes.id;
  id2 && !value.has(id2) && value.set(id2, arg1);
  let result = JT(new w6(), arg2.x, arg2.y, arg2.width, arg2.height);
  return r5t(
    {
      gradients: value,
      viewport: arg2,
    },
    arg1,
    void 0,
    result,
  );
}

function l5t(arg1, arg2, arg3, arg4) {
  $T(
    arg1,
    arg2,
    {
      gradients: arg3,
      viewport: arg4.bounds,
    },
    arg4,
  );
}

function u5t(arg1, arg2, arg3, arg4, arg5) {
  return nE(arg1, arg2, arg5, {
    gradients: arg3,
    viewport: arg4,
  });
}

function ZT(arg1) {
  let value = Math.round(arg1 * 1e4) / 1e4;
  return Object.is(value, -0) ? 0 : value;
}

function QT(arg1) {
  let value = arg1?.attributes.href ?? arg1?.attributes[`xlink:href`] ?? ``;
  return value && !value.startsWith(`[object`) ? value : void 0;
}

function d5t(arg1, arg2) {
  for (let value of arg2.children) {
    let value2 =
      value.name === `image`
        ? QT(value)
        : value.name === `use`
          ? QT(arg1.images?.get((QT(value) ?? ``).replace(/^#/, ``)))
          : void 0;
    if (value2)
      return {
        type: `image`,
        url: value2,
        mode: `cover`,
      };
  }
  svgLogger.debug(`Unhandled SVG pattern '${arg2.attributes.id ?? `?`}' without image`);
}

function f5t(arg1, arg2, arg3, arg4, arg5) {
  if (!arg2 || arg2 === `none`) return;
  let result = Qxt(arg2);
  if (result != null) {
    let result3 = arg1.gradients.get(result);
    if (result3) return r5t(arg1, result3, arg3, arg4);
    let value = arg1.patterns?.get(result);
    if (value) return d5t(arg1, value);
    svgLogger.debug(`Unknown SVG paint reference '${arg2}'`);
    return;
  }
  let result2 = KT(arg2, arg5);
  if (result2) return arg3 == null ? result2 : r6(result2, arg3);
}

function p5t(arg1, arg2) {
  let d = arg1.d,
    result = h5t(HT(arg1, `clip-path`), arg2);
  if (!d || !result) return false;
  let handleAction = (arg12) => _We(new _2.default(arg12).unarc().toString()),
    value;
  try {
    value = handleAction(d);
  } catch {
    return false;
  }
  let items = [...result.children];
  for (; items.length > 0; ) {
    let result2 = items.pop();
    if (Ixt(result2.name)) items.push(...result2.children);
    else if (result2.name === `path` && result2.attributes.d)
      try {
        if (handleAction(result2.attributes.d) === value) return true;
      } catch {}
  }
  return false;
}

function $T(arg1, arg2, arg3, arg4) {
  let value = KT(HT(arg2, `color`)) ?? `#000000`;
  arg1.fill = f5t(arg3, HT(arg2, `fill`), BT(HT(arg2, `fill-opacity`)), arg4, value) ?? [];
  let result = f5t(arg3, HT(arg2, `stroke`), BT(HT(arg2, `stroke-opacity`)), arg4, value);
  if (result != null) {
    arg1.stroke = result;
    let value2 = HT(arg2, `vector-effect`) === `non-scaling-stroke`;
    arg1.strokeWidth = (WT(HT(arg2, `stroke-width`), arg3.viewport, 2) ?? 1) * (value2 ? 1 : arg4.scale);
    value2 && Dxt.add(arg1);
    arg1.strokeLinecap = Uxt(HT(arg2, `stroke-linecap`));
    arg1.strokeLinejoin = Gxt(HT(arg2, `stroke-linejoin`));
    arg1.strokeDash = Wxt(HT(arg2, `stroke-dasharray`), arg3.viewport, value2 ? 1 : arg4.scale);
    p5t(arg2, arg3)
      ? ((arg1.strokeAlignment = `inner`), (arg1.strokeWidth /= 2))
      : (arg1.strokeAlignment = Kxt(HT(arg2, `stroke-alignment`)));
  }
  eE(arg1, arg2);
}

function eE(arg1, arg2) {
  let result = BT(HT(arg2, `opacity`));
  result != null && (arg1.opacity = result);
}

function m5t(arg1, arg2) {
  let id2 = arg1.attributes.id;
  if (id2)
    switch (arg1.name) {
      case `symbol`:
        arg2.symbols.set(id2, arg1);
        break;
      case `clipPath`:
        arg2.clipPaths.set(id2, arg1);
        break;
      case `linearGradient`:
      case `radialGradient`:
        arg2.gradients.set(id2, arg1);
        break;
      case `pattern`:
        arg2.patterns.set(id2, arg1);
        break;
      case `filter`:
        arg2.filters.set(id2, arg1);
        break;
      case `image`:
        arg2.images.set(id2, arg1);
    }
  for (let value of arg1.children) m5t(value, arg2);
}

function h5t(arg1, arg2) {
  let value = arg1?.match(/url\(\s*#([^)\s]+)\s*\)/)?.[1];
  return value ? arg2.clipPaths?.get(value) : void 0;
}

function g5t(arg1) {
  let value = 1 / 0,
    value2 = 1 / 0,
    value3 = -1 / 0,
    value4 = -1 / 0;
  for (let value5 of arg1) {
    let { x, y, width, height } = value5;
    typeof width == `number` &&
      typeof height == `number` &&
      ((value = Math.min(value, x ?? 0)),
      (value2 = Math.min(value2, y ?? 0)),
      (value3 = Math.max(value3, (x ?? 0) + width)),
      (value4 = Math.max(value4, (y ?? 0) + height)));
  }
  return value3 > value && value4 > value2
    ? {
        left: value,
        top: value2,
        right: value3,
        bottom: value4,
      }
    : void 0;
}

function _5t(arg1, arg2, arg3, arg4) {
  let result = h5t(arg1, arg4),
    value = result && v5t(result, arg4);
  if (!result || !value || arg2.length === 0) return;
  let result2 = tE(arg3, result.attributes);
  result2 = tE(result2, value.outline.attributes);
  let result3 = q.Path.MakeFromSVGString(new _2.default(value.data).unarc().toString());
  if (!result3) return;
  let result4 = result3.makeTransformed(result2.toArray(new Float32Array(9)));
  result3.delete();
  let [value2, value3, value4, value5] = result4.computeTightBounds();
  if ((result4.delete(), value4 <= value2 || value5 <= value3)) return;
  let result5 = g5t(arg2),
    number = 0.5;
  if (
    !(
      !result5 ||
      (result5.left >= value2 - number &&
        result5.top >= value3 - number &&
        result5.right <= value4 + number &&
        result5.bottom <= value5 + number)
    )
  ) {
    for (let value6 of arg2)
      (typeof value6.x == `number` && (value6.x -= value2),
        typeof value6.y == `number` && (value6.y -= value3));
    return {
      id: SceneGraph.createUniqueID(),
      type: `frame`,
      layout: `none`,
      clip: true,
      x: value2,
      y: value3,
      width: value4 - value2,
      height: value5 - value3,
      children: arg2,
    };
  }
}

function v5t(arg1, arg2) {
  for (let value of arg1.children) {
    if (value.name === `path` && value.attributes.d)
      return {
        data: value.attributes.d,
        outline: value,
      };
    if (value.name === `rect`) {
      let viewport = arg2.viewport,
        result = WT(value.attributes.width, viewport, 0),
        result2 = WT(value.attributes.height, viewport, 1);
      if (result == null || result2 == null || result <= 0 || result2 <= 0) continue;
      return {
        data: `M${WT(value.attributes.x, viewport, 0) ?? 0} ${WT(value.attributes.y, viewport, 1) ?? 0}h${result}v${result2}h${-result}z`,
        outline: value,
      };
    }
  }
}

function y5t(arg1, arg2) {
  for (let value of arg1) {
    let value2 = value;
    arg2.width = Math.max(arg2.width, (value2.x ?? 0) + (value2.width ?? 0));
    arg2.height = Math.max(arg2.height, (value2.y ?? 0) + (value2.height ?? 0));
    value2.children != null && y5t(value2.children, arg2);
  }
}

function tE(arg1, arg2) {
  let transform = arg2.transform;
  if (!transform) return arg1;
  let result = arg1.clone();
  result.append(Yxt(transform));
  return result;
}

async function b5t(arg1, arg2, arg3, arg4, arg5, arg6) {
  let items = [];
  for (let value of arg3.children) {
    let result = UT(arg4, value.attributes),
      result2 = tE(arg5, result),
      value2 = await C5t(arg1, arg2, value, result, result2, arg6);
    value2 != null && x5t(value2, result, result2, arg6) && items.push(value2);
  }
  return items;
}

function x5t(arg1, arg2, arg3, arg4) {
  let result = lxt(arg2.filter, arg4.filters, KT(HT(arg2, `color`)) ?? `#000000`);
  if (result == null) return true;
  if (result.length === 0) return false;
  let value = typeof arg1.rotation == `number` ? l3(arg1.rotation) : 0,
    items = [];
  for (let value2 of result) {
    let value3;
    switch (value2.kind) {
      case OT.DropShadow:
        value3 = `outer`;
        break;
      case OT.InnerShadow:
        value3 = `inner`;
        break;
      case OT.Source: {
        let result3 = S5t(arg3, value2.sigmaX, value2.sigmaY);
        result3 > 0 &&
          items.push({
            type: `blur`,
            radius: ZT(2 * result3),
          });
        continue;
      }
      case OT.Flood:
      case OT.InverseShadow:
        continue;
      default: {
        let kind = value2.kind;
        throw Error(`Unhandled SVG filter layer: ${kind}`);
      }
    }
    if (value2.alpha <= 0) continue;
    let result2 = UBe(
      arg3.a * value2.dx + arg3.c * value2.dy,
      arg3.b * value2.dx + arg3.d * value2.dy,
      value,
    );
    items.push({
      type: `shadow`,
      shadowType: value3,
      offset: {
        x: ZT(arg1.flipX === true ? -result2.x : result2.x),
        y: ZT(arg1.flipY === true ? -result2.y : result2.y),
      },
      blur: ZT(2 * S5t(arg3, value2.sigmaX, value2.sigmaY)),
      color: t6([value2.red, value2.green, value2.blue, value2.alpha]),
    });
  }
  items.length === 1 ? (arg1.effect = items[0]) : items.length > 1 && (arg1.effect = items);
  return true;
}

function S5t(arg1, arg2, arg3) {
  let value = (arg1.a * arg1.a + arg1.b * arg1.b) * arg2 * arg2,
    value2 = (arg1.c * arg1.c + arg1.d * arg1.d) * arg3 * arg3;
  return Math.sqrt((value + value2) / 2);
}

function nE(arg1, arg2, arg3, arg4, arg5) {
  let result = q.Path.MakeFromSVGString(new _2.default(arg1).unarc().toString());
  if (!result) return null;
  let result2 = result.computeTightBounds(),
    value = new Float32Array(9),
    result3 = result.makeTransformed(arg3.toArray(value));
  result.delete();
  let result4 = result3.computeTightBounds(),
    result5 = new w6().set(1, 0, 0, 1, -result4[0], -result4[1]),
    result6 = result3.makeTransformed(result5.toArray(value));
  result3.delete();
  result5.append(arg3);
  let options = {
      x: result4[0],
      y: result4[1],
      width: result4[2] - result4[0],
      height: result4[3] - result4[1],
      rotation: 0,
      flipX: false,
      flipY: false,
      scale: Math.sqrt(Math.abs(b3(arg3))),
      matrix: result5,
      bounds: {
        x: result2[0],
        y: result2[1],
        width: result2[2] - result2[0],
        height: result2[3] - result2[1],
      },
    },
    options2 = {
      id: SceneGraph.createUniqueID(),
      type: `path`,
      x: options.x,
      y: options.y,
      width: options.width,
      height: options.height,
      geometry: _We(result6.toSVGString()),
    };
  result6.delete();
  HT(arg2, `fill-rule`) === `evenodd` && (options2.fillRule = `evenodd`);
  $T(options2, arg2, arg4, options);
  arg5 !== void 0 && (options2.fill = arg5);
  return {
    node: options2,
    placement: options,
  };
}

async function C5t(arg1, arg2, arg3, arg4, arg5, arg6) {
  switch (arg3.name) {
    case `svg`: {
      let viewport = arg6.viewport,
        options = {
          id: SceneGraph.createUniqueID(),
          type: `frame`,
          layout: `none`,
          x: GT(arg4.x, viewport, 0) ?? 0,
          y: GT(arg4.y, viewport, 1) ?? 0,
        },
        overflow = arg4.overflow;
      overflow !== `visible` && overflow !== `auto` && (options.clip = true);
      arg2 && (options.name = arg2);
      let result = zxt(arg3.attributes, viewport),
        width = result.box.width,
        height = result.box.height;
      options.width = result.width;
      options.height = result.height;
      let matrix = result.matrix;
      arg6.viewport = result.viewport;
      try {
        options.children = await b5t(arg1, arg2, arg3, arg4, matrix, arg6);
      } finally {
        arg6.viewport = viewport;
      }
      let value = result.explicitWidth == null && width <= 0,
        value2 = result.explicitHeight == null && height <= 0;
      if (value || value2) {
        let options2 = {
          width: 0,
          height: 0,
        };
        y5t(options.children, options2);
        value && (options.width = Math.ceil(options2.width));
        value2 && (options.height = Math.ceil(options2.height));
      }
      return options;
    }
    case `defs`:
    case `symbol`:
    case `clipPath`:
    case `linearGradient`:
    case `radialGradient`:
    case `pattern`:
    case `filter`:
    case `style`:
    case `title`:
    case `desc`:
      return null;
    case `rect`: {
      let result = a5t(arg4, arg6.viewport);
      if (result == null) return null;
      let { x, y, width, height, radiusX, radiusY } = result;
      if (qT(arg5)) return nE(Xxt(result), arg4, arg5, arg6)?.node ?? null;
      let result2 = JT(arg5, x, y, width, height),
        result3 = Math.min(radiusX, radiusY),
        options = {
          id: SceneGraph.createUniqueID(),
          type: `rectangle`,
          width: result2.width,
          height: result2.height,
          cornerRadius: result3 * result2.scale,
        };
      YT(options, result2);
      $T(options, arg4, arg6, result2);
      return options;
    }
    case `a`:
    case `g`: {
      let value = await b5t(arg1, arg2, arg3, arg4, arg5, arg6),
        result = _5t(arg4[`clip-path`] ?? arg3.attributes[`clip-path`], value, arg5, arg6);
      if (result) return (eE(result, arg4), result);
      let options = {
        id: SceneGraph.createUniqueID(),
        type: `group`,
        x: 0,
        y: 0,
        children: value,
      };
      eE(options, arg4);
      return options;
    }
    case `use`: {
      let value = arg4.href || arg4[`xlink:href`];
      if (!value) return null;
      let result = arg6.symbols.get(value.replace(`#`, ``));
      if (!result) return null;
      let options = {
        id: SceneGraph.createUniqueID(),
        type: `group`,
        x: 0,
        y: 0,
      };
      eE(options, arg4);
      let result2 = arg5.clone();
      result2.append(
        new w6().set(1, 0, 0, 1, WT(arg4.x, arg6.viewport, 0) ?? 0, WT(arg4.y, arg6.viewport, 1) ?? 0),
      );
      let [value2, value3, value4, value5] = result.attributes.viewBox
        ?.trim()
        .split(/[\s,]+/)
        .map(parseFloat) ?? [0, 0, 0, 0];
      if (value4 > 0 && value5 > 0) {
        let value6 = WT(arg4.width, arg6.viewport, 0) ?? arg6.viewport.width,
          value7 = WT(arg4.height, arg6.viewport, 1) ?? arg6.viewport.height;
        result2.append(
          Hxt(
            value2,
            value3,
            value4,
            value5,
            value6 > 0 ? value6 : value4,
            value7 > 0 ? value7 : value5,
            result.attributes.preserveAspectRatio ?? arg4.preserveAspectRatio,
          ),
        );
      }
      options.children = await b5t(arg1, arg2, result, UT(arg4, result.attributes), result2, arg6);
      return options;
    }
    case `circle`:
    case `ellipse`: {
      let result = o5t(arg4, arg6.viewport);
      if (result == null) return null;
      let { centerX, centerY, radiusX, radiusY } = result;
      if (qT(arg5)) return nE(Zxt(result), arg4, arg5, arg6)?.node ?? null;
      let result2 = JT(arg5, centerX - radiusX, centerY - radiusY, radiusX * 2, radiusY * 2),
        options = {
          id: SceneGraph.createUniqueID(),
          type: `ellipse`,
          width: result2.width,
          height: result2.height,
        };
      YT(options, result2);
      $T(options, arg4, arg6, result2);
      return options;
    }
    case `line`: {
      let [value, value2, value3, value4] = s5t(arg4, arg6.viewport);
      return nE(`M${value} ${value2}L${value3} ${value4}`, arg4, arg5, arg6)?.node ?? null;
    }
    case `polygon`:
    case `polyline`: {
      let value = arg4.points?.trim();
      return value
        ? (nE(`M${value}${arg3.name === `polygon` ? `Z` : ``}`, arg4, arg5, arg6)?.node ?? null)
        : null;
    }
    case `path`: {
      let d = arg3.attributes.d;
      return d ? (nE(d, arg4, arg5, arg6)?.node ?? null) : null;
    }
    case `image`: {
      let result = h5t(arg4[`clip-path`], arg6),
        value = result ? v5t(result, arg6) : void 0,
        result2 = QT(arg3);
      if ((result2?.startsWith(`data:`) && (result2 = await arg6.resolveImageUrl?.(result2)), !value)) {
        let viewport = arg6.viewport,
          result4 = WT(arg4.width, viewport, 0),
          result5 = WT(arg4.height, viewport, 1);
        if (!result2 || result4 == null || result5 == null || !(result4 * result5 > 0))
          return (svgLogger.debug(`Unhandled <image> without a size or source`), null);
        let value3 = WT(arg4.x, viewport, 0) ?? 0,
          value4 = WT(arg4.y, viewport, 1) ?? 0,
          result6 = Vxt(arg4.preserveAspectRatio),
          value5 = result6 ? (result6.slice ? `cover` : `contain`) : `stretch`;
        return (
          nE(`M${value3} ${value4}h${result4}v${result5}h${-result4}z`, arg4, arg5, arg6, {
            type: `image`,
            url: result2,
            mode: value5,
          })?.node ?? null
        );
      }
      let value2 = result2
          ? {
              type: `image`,
              url: result2,
              mode: `cover`,
            }
          : (KT(HT(arg4, `color`)) ?? `#000000`),
        result3 = tE(arg5, result?.attributes ?? {});
      result3 = tE(result3, value.outline.attributes);
      return nE(value.data, arg4, result3, arg6, value2)?.node ?? null;
    }
    case `text`: {
      let viewport = arg6.viewport,
        items = [],
        options = {
          x: WT(arg4.x, viewport, 0) ?? 0,
          y: WT(arg4.y, viewport, 1) ?? 0,
        };
      async function handleAction(arg12, arg22) {
        for (let value of arg12.children)
          if (value.type === `text`) {
            let result = w5t(value.value).trim();
            if (!result) continue;
            let value2 = VT(HT(arg22, `font-size`)) ?? 16,
              result2 = qxt(arg1, HT(arg22, `font-family`)),
              result3 = Jxt(HT(arg22, `font-weight`)),
              result4 = HT(arg22, `text-anchor`),
              result5 = HT(arg22, `dominant-baseline`),
              value3 = await E5t(arg1, result, value2, result2, result3),
              x = options.x;
            switch (result4) {
              case `middle`:
                x = options.x - value3.width / 2;
                break;
              case `end`:
                x = options.x - value3.width;
            }
            let value4 = options.y - value3.ascent;
            switch (result5) {
              case `middle`:
                value4 = options.y - value3.height / 2;
                break;
              case `hanging`:
              case `text-top`:
                value4 = options.y;
                break;
              case `text-bottom`:
                value4 = options.y - value3.height;
            }
            let result6 = JT(arg5, x, value4, value3.width, value3.height),
              options3 = {
                id: SceneGraph.createUniqueID(),
                type: `text`,
                content: result,
                fontSize: value2 * result6.scale,
                fontFamily: result2,
                fontWeight: result3,
              };
            YT(options3, result6);
            $T(options3, arg22, arg6, result6);
            items.push(options3);
            options.x += value3.width;
          } else if (value.name === `tspan`) {
            let result = UT(arg22, value.attributes);
            options.x += VT(value.attributes.dx) ?? 0;
            options.y += VT(value.attributes.dy) ?? 0;
            value.attributes.x && (options.x = VT(value.attributes.x) ?? options.x);
            value.attributes.y && (options.y = VT(value.attributes.y) ?? options.y);
            await handleAction(value, result);
          }
      }
      if ((await handleAction(arg3, arg4), items.length === 1)) return items[0];
      let options2 = {
        id: SceneGraph.createUniqueID(),
        type: `group`,
        x: 0,
        y: 0,
        children: items,
      };
      eE(options2, arg4);
      return options2;
    }
    default:
      svgLogger.debug(`Unhandled SVG node '${arg3.name}'`);
  }
  return null;
}

function w5t(arg1) {
  return arg1
    .replace(/&amp;/g, `&`)
    .replace(/&lt;/g, `<`)
    .replace(/&gt;/g, `>`)
    .replace(/&quot;/g, `"`)
    .replace(/&#039;/g, `'`);
}

async function T5t(arg1, arg2, arg3, value = `#000000`, arg5) {
  let result = Ext(arg3);
  if (result.trim().length === 0) return null;
  let result2 = Sde.parseSync(result),
    options = {
      resolveImageUrl: arg5,
      symbols: new Map(),
      gradients: new Map(),
      patterns: new Map(),
      images: new Map(),
      clipPaths: new Map(),
      filters: new Map(),
      viewport: {
        width: 0,
        height: 0,
      },
    };
  m5t(result2, options);
  let options2 = {
    ...result2.attributes,
  };
  (options2.color == null || options2.color === `currentColor` || options2.color === `inherit`) &&
    (options2.color = value);
  let value2 = await C5t(arg1, arg2, result2, options2, new w6(), options);
  if (value2?.type === `frame`) value2.metadata = { type: `svg` };
  return value2 == null || !x5t(value2, options2, new w6(), options) ? null : value2;
}

async function E5t(arg1, arg2, value = 16, value2 = `Inter`, value3 = `normal`) {
  let options = {
      fontFamily: value2,
      fontSize: value,
      fontWeight: value3,
      textAlign: `left`,
    },
    value4 = new yx(arg1);
  try {
    let value5;
    do
      ((value5 = value4.build(arg2, options)),
        value4.isWaitingForFonts && (await value4.waitForFonts()));
    while (value4.isWaitingForFonts);
    value5.layout(999999);
    return {
      width: value5.getMaxIntrinsicWidth(),
      height: value5.getHeight(),
      ascent: value5.getAlphabeticBaseline(),
    };
  } finally {
    value4.delete();
  }
}

function D5t(arg1, arg2) {
  if (!arg2.options.includeMetadata) return;
  let value = arg1.dataset ?? {};
  if (Object.keys(value).length === 0 && !arg1.htmlId && !arg1.href) return;
  let options = {
    ...value,
    type: `dom-import`,
    sourceUrl: arg2.url,
    tag: arg1.tag,
  };
  arg1.htmlId && (options.htmlId = arg1.htmlId);
  arg1.href && (options.href = arg1.href);
  return options;
}

function O5t(arg1) {
  return arg1.dataset?.pencilName;
}

function rE(arg1) {
  return Math.round(arg1 * 100) / 100;
}

function iE(arg1) {
  return arg1?.includes(`flex`) ?? false;
}

function k5t(arg1) {
  return Array.isArray(arg1)
    ? arg1.some(k5t)
    : typeof arg1 == `object` && !!arg1 && arg1.type === `image`;
}

function aE(arg1, arg2) {
  if (!iE(arg1.display)) return;
  let value = (arg1.flexDirection ?? `row`) === `column`;
  return (arg2 === `vertical` ? value : !value)
    ? (arg1.justifyContent ?? `flex-start`)
    : (arg1.alignItems ?? `stretch`);
}

function oE(arg1) {
  return arg1 === `absolute` || arg1 === `fixed`;
}

function sE(arg1) {
  if (!arg1 || arg1 === `auto` || arg1 === `normal` || arg1 === `none`) return;
  let result = Number.parseFloat(arg1);
  return Number.isFinite(result) ? result : void 0;
}

function A5t(arg1) {
  if (!arg1) return;
  let result = arg1.trim();
  if (!result.endsWith(`px`)) return;
  let result2 = Number.parseFloat(result);
  return Number.isFinite(result2) && result2 > 0 ? result2 : void 0;
}

function j5t(arg1) {
  return [
    sE(arg1.paddingTop) ?? 0,
    sE(arg1.paddingRight) ?? 0,
    sE(arg1.paddingBottom) ?? 0,
    sE(arg1.paddingLeft) ?? 0,
  ];
}

function cE(arg1) {
  return (sE(arg1.paddingLeft) ?? 0) + (sE(arg1.paddingRight) ?? 0);
}

function lE(arg1) {
  return (sE(arg1.paddingTop) ?? 0) + (sE(arg1.paddingBottom) ?? 0);
}

function uE(arg1) {
  if (typeof arg1 == `number`) return [arg1, arg1, arg1, arg1];
  if (Array.isArray(arg1) && arg1.every((item) => typeof item == `number`)) {
    if (arg1.length === 2) return [arg1[0], arg1[1], arg1[0], arg1[1]];
    if (arg1.length === 4) return [arg1[0], arg1[1], arg1[2], arg1[3]];
  }
  return [0, 0, 0, 0];
}

function M5t(arg1) {
  let handleAction = (arg12) => sE(arg1[arg12]) ?? 0;
  return {
    top: handleAction(`paddingTop`) + handleAction(`borderTopWidth`),
    right: handleAction(`paddingRight`) + handleAction(`borderRightWidth`),
    bottom: handleAction(`paddingBottom`) + handleAction(`borderBottomWidth`),
    left: handleAction(`paddingLeft`) + handleAction(`borderLeftWidth`),
  };
}

function dE(arg1) {
  if (!arg1 || arg1 === `transparent` || arg1 === `none`) return;
  let result = KT(arg1.trim());
  if (!(!result || u6(result)[3] <= 0)) return result;
}

function N5t(arg1) {
  return (arg1.backgroundClip ?? arg1.webkitBackgroundClip ?? ``)
    .split(`,`)
    .some((item) => item.trim() === `text`);
}

function P5t(arg1) {
  return arg1.kind === `empty` ? void 0 : arg1.rect;
}

function F5t(arg1) {
  let style = arg1.style,
    backgroundImage = style.backgroundImage;
  if (N5t(style) && !arg1.isTextLeaf) {
    if (backgroundImage && backgroundImage !== `none`) {
      let result = gE(arg1),
        result2 = ke(backgroundImage).map(
          (item, index) =>
            P5t(L5t(style, index, result)) ?? {
              x: 0,
              y: 0,
              width: result.width,
              height: result.height,
            },
        ),
        handleAction = (arg12) => {
          let style2 = arg12.style,
            backgroundImage2 = style2.backgroundImage;
          if (
            arg12.isTextLeaf &&
            (!backgroundImage2 || backgroundImage2 === `none`) &&
            dE(style2.webkitTextFillColor ?? style2.color) === void 0
          ) {
            let value = arg12.rect.x - arg1.rect.x,
              value2 = arg12.rect.y - arg1.rect.y;
            style2.backgroundImage = backgroundImage;
            style2.backgroundClip = `text`;
            style2.backgroundSize = result2.map((item) => `${item.width}px ${item.height}px`).join(`, `);
            style2.backgroundPosition = result2
              .map((item) => `${item.x - value}px ${item.y - value2}px`)
              .join(`, `);
          }
          arg12.children.forEach(handleAction);
        };
      arg1.children.forEach(handleAction);
    }
    style.backgroundImage = `none`;
    style.backgroundColor = `rgba(0, 0, 0, 0)`;
  }
}

function fE(arg1, arg2) {
  let style = arg1.style,
    backgroundImage = style.backgroundImage,
    items = [];
  if (backgroundImage && backgroundImage !== `none`) {
    let result2 = ke(backgroundImage);
    for (let [value, value2] of result2.entries())
      if (value2 !== `none`) {
        if (value2.includes(`gradient(`)) {
          let result3 = gE(arg1),
            result4 = L5t(style, value, result3);
          if (result4.kind !== `fill`) continue;
          let result5 = V5t(value2, arg2, result3, result4.rect);
          result5 && items.push(result5);
        } else if (value2.includes(`url(`)) {
          let result3 = Ie(value2);
          if (result3) {
            if (ze(result3)) {
              if (result3.startsWith(`data:image/svg+xml`)) {
                let result5 = Re(result3),
                  value3 = result5 ? Y5t(result5) : void 0;
                value3 && items.push(value3);
              }
              continue;
            }
            let result4 = arg2.options.resolveImageUrl(result3);
            result4 &&
              items.push({
                type: `image`,
                url: result4,
                mode: I5t(style),
              });
          }
        }
      }
  }
  if (items.length > 0) {
    items.reverse();
    let result2 = dE(style.backgroundColor);
    result2 && items.unshift(result2);
    return items.length === 1 ? items[0] : items;
  }
  let result = dE(style.backgroundColor);
  if (result) return result;
}

function I5t(arg1) {
  let backgroundSize = arg1.backgroundSize;
  return backgroundSize === `cover`
    ? `cover`
    : backgroundSize === `contain`
      ? `contain`
      : backgroundSize === `100% 100%`
        ? `stretch`
        : arg1.backgroundRepeat === `no-repeat`
          ? `contain`
          : `stretch`;
}

function L5t(arg1, arg2, arg3) {
  let handleAction = (arg12) => {
      let value3 = arg12 ? ke(arg12) : [];
      return value3.length > 0 ? value3[arg2 % value3.length] : void 0;
    },
    result = rr((handleAction(arg1.backgroundSize) ?? `auto`).toLowerCase()),
    handleAction2 = (arg12, arg22) =>
      !arg12 || arg12 === `auto` || arg12 === `cover` || arg12 === `contain`
        ? arg22
        : (ir(arg12, arg22) ?? arg22),
    result2 = handleAction2(result[0], arg3.width),
    result3 = handleAction2(result[1], arg3.height);
  if (!(result2 > 0) || !(result3 > 0))
    return {
      kind: `empty`,
    };
  let result4 = rr((handleAction(arg1.backgroundPosition) ?? `0% 0%`).toLowerCase()),
    value = ir(result4[0] ?? `0%`, arg3.width - result2) ?? 0,
    value2 = ir(result4[1] ?? `50%`, arg3.height - result3) ?? 0;
  return !(
    value <= 0.5 &&
    value2 <= 0.5 &&
    value + result2 >= arg3.width - 0.5 &&
    value2 + result3 >= arg3.height - 0.5
  ) && handleAction(arg1.backgroundRepeat) === `no-repeat`
    ? {
        kind: `partial`,
        rect: {
          x: value,
          y: value2,
          width: result2,
          height: result3,
        },
      }
    : Math.abs(result2 - arg3.width) < 0.5 &&
        Math.abs(result3 - arg3.height) < 0.5 &&
        Math.abs(value) < 0.5 &&
        Math.abs(value2) < 0.5
      ? {
          kind: `fill`,
        }
      : {
          kind: `fill`,
          rect: {
            x: value,
            y: value2,
            width: result2,
            height: result3,
          },
        };
}

function R5t(arg1, arg2) {
  let backgroundImage = arg1.style.backgroundImage;
  if (!backgroundImage || backgroundImage === `none`) return [];
  let items = [],
    result = gE(arg1);
  for (let [value, value2] of ke(backgroundImage).entries()) {
    if (!value2.includes(`gradient(`)) continue;
    let result2 = L5t(arg1.style, value, result);
    if (result2.kind === `fill` && z5t(value2, arg2)) break;
    if (result2.kind !== `partial`) continue;
    let result3 = V5t(value2, arg2, {
      width: result2.rect.width,
      height: result2.rect.height,
    });
    result3 &&
      items.push({
        fill: result3,
        rect: result2.rect,
        index: value,
      });
  }
  return items;
}

function z5t(arg1, arg2) {
  let result = V5t(arg1, arg2);
  return (
    typeof result == `object` &&
    result.type === `gradient` &&
    (result.colors ?? []).every(
      (item) => typeof item.color == `string` && /^#(?:[0-9a-f]{6}|[0-9a-f]{6}ff)$/i.test(item.color),
    )
  );
}

function B5t(arg1, arg2, arg3) {
  let value = (arg1 * Math.PI) / 180,
    result = Math.sin(value),
    result2 = Math.cos(value),
    value2 = (Math.abs(arg3.width * result) + Math.abs(arg3.height * result2)) / 2,
    value3 = result / arg2.height,
    value4 = -result2 / arg2.width,
    result3 = Math.hypot(value3, value4),
    value5 =
      (arg2.width * result * result) / arg2.height + (arg2.height * result2 * result2) / arg2.width;
  return {
    center: {
      x: ZT((arg3.x + arg3.width / 2) / arg2.width),
      y: ZT((arg3.y + arg3.height / 2) / arg2.height),
    },
    rotation: rE((Math.atan2(-value3, -value4) * 180) / Math.PI),
    size: {
      height: ZT((2 * value2 * result3) / value5),
    },
  };
}

function V5t(arg1, arg2, arg3, arg4) {
  let result = arg1.match(/^([a-z-]*linear-gradient)\(([\s\S]*)\)$/),
    result2 = arg1.match(/^([a-z-]*radial-gradient)\(([\s\S]*)\)$/),
    result3 = arg1.match(/^([a-z-]*conic-gradient)\(([\s\S]*)\)$/);
  if (result) {
    let result4 = ke(result[2]),
      value = -180,
      number = 180,
      value2 = result4,
      value3 = result4[0]?.match(/^(-?[\d.]+)deg$/);
    value3
      ? ((number = Number.parseFloat(value3[1])), (value = rE(-number)), (value2 = result4.slice(1)))
      : result4[0]?.startsWith(`to `) &&
        ((number = H5t(result4[0])), (value = rE(-number)), (value2 = result4.slice(1)));
    let value4 = arg4 ?? arg3,
      value5 = value4 ? G5t(number, value4.width, value4.height) : void 0,
      result5 = J5t(value2, value5);
    if (!result5) return;
    if (arg3 && arg3.width > 0 && arg3.height > 0) {
      let result6 = B5t(
          number,
          arg3,
          arg4 ?? {
            x: 0,
            y: 0,
            ...arg3,
          },
        ),
        value6 = Math.abs(result6.rotation - value) % 360;
      if (
        !(!arg4 && Math.abs(result6.size?.height - 1) < 0.005 && Math.min(value6, 360 - value6) < 0.05)
      )
        return {
          type: `gradient`,
          gradientType: `linear`,
          ...result6,
          colors: result5,
        };
    }
    return {
      type: `gradient`,
      gradientType: `linear`,
      rotation: value,
      colors: result5,
    };
  }
  if (result2) {
    let result4 = ke(result2[2]),
      value,
      value2,
      value3 = result4,
      value4 = result4[0] ?? ``;
    value4 &&
      !/rgba?\(|color\(|oklch\(|oklab\(|lch\(|lab\(|#[0-9a-fA-F]/.test(value4) &&
      ((value = W5t(value4)), (value2 = U5t(value4)), (value3 = result4.slice(1)));
    let result5 = J5t(value3);
    return result5
      ? {
          type: `gradient`,
          gradientType: `radial`,
          center: value,
          size: value2,
          colors: result5,
        }
      : void 0;
  }
  if (result3) {
    let result4 = ke(result3[2]),
      number = 0,
      value,
      value2 = result4,
      value3 = result4[0] ?? ``;
    if (value3.includes(`from `) || value3.includes(`at `)) {
      let result6 = value3.match(/from\s+(-?[\d.]+)deg/);
      result6 && (number = rE(-Number.parseFloat(result6[1])));
      value3.includes(`at `) && (value = W5t(value3));
      value2 = result4.slice(1);
    }
    let result5 = J5t(value2);
    return result5
      ? {
          type: `gradient`,
          gradientType: `angular`,
          rotation: number,
          center: value,
          colors: result5,
        }
      : void 0;
  }
  arg2.warn(`Unsupported gradient: ${arg1.slice(0, 60)}`);
}

function H5t(arg1) {
  return (
    {
      top: 0,
      right: 90,
      bottom: 180,
      left: 270,
      "top right": 45,
      "right top": 45,
      "bottom right": 135,
      "right bottom": 135,
      "bottom left": 225,
      "left bottom": 225,
      "top left": 315,
      "left top": 315,
    }[arg1.replace(`to `, ``).trim()] ?? 180
  );
}

function U5t(arg1) {
  let result = arg1.split(/\bat\b/)[0].match(/([\d.]+)%/g);
  if (!result || result.length === 0) return;
  let value = Number.parseFloat(result[0]) / 100,
    value2 = result.length >= 2 ? Number.parseFloat(result[1]) / 100 : value;
  return {
    width: ZT(2 * value),
    height: ZT(2 * value2),
  };
}

function W5t(arg1) {
  let result = arg1.match(/at\s+([\d.]+)%\s+([\d.]+)%/);
  if (result)
    return {
      x: ZT(Number.parseFloat(result[1]) / 100),
      y: ZT(Number.parseFloat(result[2]) / 100),
    };
}

function G5t(arg1, arg2, arg3) {
  return (((arg1 % 360) + 360) % 360) % 180 == 90 ? arg2 : arg3;
}

function K5t(arg1) {
  let result = arg1.trim(),
    result2 = result.match(/^(.+?)\s+calc\(\s*100%\s*([-+])\s*([\d.]+)px\s*\)\s*$/);
  if (result2) {
    let result6 = pE(result2[1].trim());
    if (result6)
      return {
        color: result6,
        positionHint: `calc(100%${result2[2]}${result2[3]}px)`,
      };
  }
  let result3 = result.match(/^(.+?)\s+([\d.]+)px\s*$/);
  if (result3) {
    let result6 = pE(result3[1].trim());
    if (result6)
      return {
        color: result6,
        positionHint: `${result3[2]}px`,
      };
  }
  let result4 = result.match(/^(.+?)\s+([\d.]+)%\s*$/);
  if (result4) {
    let result6 = pE(result4[1].trim());
    if (result6)
      return {
        color: result6,
        positionHint: `${result4[2]}%`,
      };
  }
  let result5 = pE(result);
  if (result5)
    return {
      color: result5,
    };
}

function q5t(arg1, arg2, arg3, arg4) {
  if (!arg1) return arg4 > 1 ? arg3 / (arg4 - 1) : 0;
  let result = arg1.match(/^([\d.]+)%$/);
  if (result) return Number.parseFloat(result[1]) / 100;
  let result2 = arg1.match(/^([\d.]+)px$/);
  if (result2 && arg2 && arg2 > 0) return Number.parseFloat(result2[1]) / arg2;
  let result3 = arg1.match(/^calc\(100%([-+])([\d.]+)px\)$/);
  if (result3 && arg2 && arg2 > 0) {
    let result4 = Number.parseFloat(result3[2]);
    return (result3[1] === `-` ? arg2 - result4 : arg2 + result4) / arg2;
  }
  return arg4 > 1 ? arg3 / (arg4 - 1) : 0;
}

function J5t(arg1, arg2) {
  let items = [],
    value = arg1.length;
  arg1.forEach((item, index) => {
    let result = K5t(item);
    if (!result) return;
    let result2 = q5t(result.positionHint, arg2, index, value);
    items.push({
      color: result.color,
      position: ZT(result2),
    });
  });
  items.length === 1 &&
    items.push({
      color: items[0].color,
      position: +(items[0].position === 0),
    });
  return items.length >= 2 ? items : void 0;
}

function pE(arg1) {
  return !arg1 || arg1 === `transparent` || arg1 === `none`
    ? arg1 === `transparent`
      ? `#00000000`
      : void 0
    : KT(arg1.trim());
}

function Y5t(arg1) {
  let value;
  try {
    value = Sde.parseSync(arg1);
  } catch {
    return;
  }
  if (value.name !== `svg`) return;
  let { width, height } = X5t(value);
  if (!(width > 0) || !(height > 0)) return;
  let value2 = new Map(),
    value3,
    handleAction = (arg12) => {
      if (arg12.name === `linearGradient` || arg12.name === `radialGradient`) {
        let id2 = arg12.attributes?.id;
        id2 && value2.set(id2, arg12);
      }
      if (!value3) {
        let value5 = arg12.attributes?.fill?.match(/^url\(#(.+?)\)$/);
        value5 && (value3 = value5[1]);
      }
      arg12.children?.forEach(handleAction);
    };
  handleAction(value);
  let value4 = value3 ? value2.get(value3) : void 0;
  if (value4)
    return c5t(
      value4,
      {
        x: 0,
        y: 0,
        width,
        height,
      },
      value2,
    );
}

function X5t(arg1) {
  let value = arg1.attributes?.viewBox?.split(/[\s,]+/).map((arg12) => Number.parseFloat(arg12));
  return value && value.length === 4 && value[2] > 0 && value[3] > 0
    ? {
        width: value[2],
        height: value[3],
      }
    : {
        width: Number.parseFloat(arg1.attributes?.width ?? ``),
        height: Number.parseFloat(arg1.attributes?.height ?? ``),
      };
}

function Z5t(arg1, arg2, arg3) {
  let style = arg2.style,
    items = [`Top`, `Right`, `Bottom`, `Left`],
    result = items.map((item) =>
      (style[`border${item}Style`] ?? `none`) === `none` ? 0 : rE(sE(style[`border${item}Width`]) ?? 0),
    ),
    items2 = [...result],
    value,
    items3 = [void 0, void 0, void 0, void 0];
  if (style.boxShadow && style.boxShadow !== `none`)
    for (let value9 of ke(style.boxShadow)) {
      let result3 = s7t(value9);
      if (!result3) continue;
      let result4 = items.indexOf(result3.side);
      result3.width > items2[result4] && (items2[result4] = result3.width);
      result3.color && ((items3[result4] = result3.color), (value ??= result3.color));
    }
  if (items2.every((item) => item === 0)) {
    $5t(arg1, style);
    return;
  }
  let result2 = result.some((item) => item > 0),
    value2 = items[items2.findIndex((item) => item > 0)],
    value3,
    value4;
  if (result2) {
    value3 = dE(style[`border${value2}Color`]) ?? value;
    items.map((item) => dE(style[`border${item}Color`])).some((item) => item && item !== value3) &&
      arg3.warn(`Per-side border colors are not supported; using the first.`);
    let value9 = false;
    for (let number = 0; number < items.length; number++)
      if (result[number] > 0) {
        let value10 = style[`border${items[number]}Style`];
        value4 == null ? (value4 = value10) : value10 !== value4 && (value9 = true);
      }
    value9 && arg3.warn(`Per-side border styles are not supported; using the first.`);
  } else {
    let result3 = items3.filter((item, index) => items2[index] > 0 && item !== void 0);
    if (result3.length === 0) value3 = value;
    else if (result3.every((item) => item === result3[0])) value3 = result3[0];
    else {
      $5t(arg1, style);
      return;
    }
  }
  if (!value3) return;
  arg1.stroke = value3;
  arg1.strokeAlignment = `inner`;
  let [value5, value6, value7, value8] = items2;
  arg1.strokeWidth =
    value5 === value6 && value6 === value7 && value7 === value8
      ? value5
      : {
          top: value5,
          right: value6,
          bottom: value7,
          left: value8,
        };
  Q5t(arg1, value4, Math.max(value5, value6, value7, value8));
}

function Q5t(arg1, arg2, arg3) {
  switch (arg2) {
    case `dashed`:
      arg1.strokeDash = [arg3 * 3, arg3 * 3];
      break;
    case `dotted`:
      ((arg1.strokeDash = [0, arg3 * 2]), (arg1.strokeLinecap = `round`));
  }
}

function $5t(arg1, arg2) {
  if ((arg2.outlineStyle ?? `none`) === `none`) return;
  let result = rE(sE(arg2.outlineWidth) ?? 0);
  if (result <= 0) return;
  let result2 = dE(arg2.outlineColor);
  result2 &&
    ((arg1.stroke = result2),
    (arg1.strokeWidth = result),
    (arg1.strokeAlignment = `outer`),
    Q5t(arg1, arg2.outlineStyle, result));
}

function e7t(arg1) {
  let result = [
    `borderTopLeftRadius`,
    `borderTopRightRadius`,
    `borderBottomRightRadius`,
    `borderBottomLeftRadius`,
  ].map((item) => rE(sE(arg1[item]?.split(` `)[0]) ?? 0));
  if (!result.every((item) => item === 0))
    return result.every((item) => item === result[0]) ? result[0] : result;
}

function t7t(arg1) {
  let items = [];
  if (arg1.boxShadow && arg1.boxShadow !== `none`)
    for (let value of ke(arg1.boxShadow)) {
      let result = o7t(value);
      result && items.push(result);
    }
  for (let value of sr(arg1.filter)) {
    let result = n7t(value);
    result && items.push(result);
  }
  for (let value of sr(arg1.backdropFilter)) {
    if (value.name !== `blur`) continue;
    let result = r7t(value.args);
    result != null &&
      items.push({
        type: `background_blur`,
        radius: result,
      });
  }
  if (items.length !== 0) return items.length === 1 ? items[0] : items;
}

function n7t(arg1) {
  switch (arg1.name) {
    case `blur`: {
      let result = r7t(arg1.args);
      return result == null
        ? void 0
        : {
            type: `blur`,
            radius: result,
          };
    }
    case `drop-shadow`:
      return c7t(arg1.args);
    default:
      return;
  }
}

function r7t(arg1) {
  let result = arg1.trim().match(/^([\d.]+)px$/);
  return result ? rE(Number.parseFloat(result[1])) : void 0;
}

var i7t = /(?:rgba?|hsla?|color|oklch|oklab|lab|lch)\([^)]*\)|#[0-9a-fA-F]+/;
function a7t(arg1) {
  let result = arg1.match(i7t);
  return {
    inset: /\binset\b/.test(arg1),
    color: result ? dE(result[0]) : void 0,
    numbers: arg1
      .replace(i7t, ``)
      .match(/-?[\d.]+px|\b0\b/g)
      ?.map((arg12) => rE(Number.parseFloat(arg12))),
  };
}

function o7t(arg1) {
  let { inset, color, numbers } = a7t(arg1);
  if (!numbers || numbers.length < 2) return;
  let [value, value2, value3 = 0, value4 = 0] = numbers;
  if (
    (value !== 0 || value2 !== 0 || value3 !== 0 || value4 !== 0) &&
    !s7t(arg1) &&
    !(
      value4 !== 0 &&
      ((value3 = Math.max(0, value3 + value4)), value === 0 && value2 === 0 && value3 === 0)
    )
  )
    return inset
      ? {
          type: `shadow`,
          shadowType: `inner`,
          offset: {
            x: value,
            y: value2,
          },
          blur: value3,
          color: color ?? `#00000040`,
        }
      : {
          type: `shadow`,
          shadowType: `outer`,
          offset: {
            x: value,
            y: value2,
          },
          blur: value3,
          color: color ?? `#00000040`,
        };
}

function s7t(arg1) {
  let { inset, color, numbers } = a7t(arg1);
  if (!inset || !numbers || numbers.length < 2) return;
  let [value, value2, value3 = 0, value4 = 0] = numbers;
  if (value3 === 0 && value4 === 0) {
    if (value === 0 && value2 !== 0)
      return {
        side: value2 < 0 ? `Bottom` : `Top`,
        width: Math.abs(value2),
        color,
      };
    if (value2 === 0 && value !== 0)
      return {
        side: value < 0 ? `Right` : `Left`,
        width: Math.abs(value),
        color,
      };
  }
}

function c7t(arg1) {
  let { color, numbers } = a7t(arg1);
  if (!numbers || numbers.length < 2) return;
  let [value, value2, value3 = 0] = numbers;
  return {
    type: `shadow`,
    shadowType: `outer`,
    offset: {
      x: value,
      y: value2,
    },
    blur: value3,
    color: color ?? `#00000040`,
  };
}

function l7t(arg1) {
  if (!arg1 || arg1 === `none`) return;
  let items = [];
  for (let value of ke(arg1)) {
    let result = c7t(value);
    result && items.push(result);
  }
  if (items.length !== 0) return (items.reverse(), items.length === 1 ? items[0] : items);
}

function u7t(arg1) {
  for (let value of sr(arg1)) if (value.name === `drop-shadow`) return c7t(value.args);
}

function d7t(arg1) {
  if (!arg1 || arg1 === `none`) return;
  let result = arg1.match(/matrix\(([^)]+)\)/);
  if (!result) return;
  let [value, value2, value3, value4] = result[1].split(`,`).map((item) => Number.parseFloat(item));
  if (![value, value2, value3, value4].some((item) => !Number.isFinite(item)))
    return {
      a: value,
      b: value2,
      c: value3,
      d: value4,
    };
}

function f7t(arg1, arg2) {
  return {
    a: arg1.a * arg2.a + arg1.c * arg2.b,
    b: arg1.b * arg2.a + arg1.d * arg2.b,
    c: arg1.a * arg2.c + arg1.c * arg2.d,
    d: arg1.b * arg2.c + arg1.d * arg2.d,
  };
}

function p7t(arg1) {
  let value = (arg1 * Math.PI) / 180,
    result = Math.cos(value),
    result2 = Math.sin(value);
  return {
    a: result,
    b: result2,
    c: -result2,
    d: result,
  };
}

function mE(arg1) {
  let value = arg1.writingMode ?? `horizontal-tb`;
  return (
    value === `vertical-rl` ||
    value === `vertical-lr` ||
    value === `sideways-rl` ||
    value === `sideways-lr` ||
    value === `tb-rl` ||
    value === `tb`
  );
}

function m7t(arg1) {
  if (!mE(arg1) || (arg1.textOrientation ?? `mixed`) === `upright`) return;
  let value = arg1.writingMode ?? ``;
  return value === `vertical-lr` || value === `sideways-lr` ? -90 : 90;
}

function hE(arg1) {
  let transform = arg1.style.transform;
  if (transform?.startsWith(`matrix3d`) || transform?.includes(`perspective`)) return;
  let result = d7t(transform),
    value = arg1.isTextLeaf === true ? m7t(arg1.style) : void 0;
  if (value == null) return result;
  let result2 = p7t(value);
  return result ? f7t(result, result2) : result2;
}

function h7t(arg1, arg2, arg3) {
  let transform = arg2.style.transform;
  if (transform?.startsWith(`matrix3d`) || transform?.includes(`perspective`)) {
    arg3.warn(`3D transforms are not supported.`);
    return;
  }
  arg2.isTextLeaf === true &&
    mE(arg2.style) &&
    (arg2.style.textOrientation ?? `mixed`) === `upright` &&
    arg3.warn(`text-orientation: upright is not supported.`);
  let result = hE(arg2);
  if (!result) return;
  let { rotation, flipX } = _7t(result),
    value = (-rotation * 180) / Math.PI;
  Math.abs(value) > 0.05 && (arg1.rotation = rE(value));
  flipX && (arg1.flipX = true);
}

function g7t(arg1) {
  let result = hE(arg1);
  return result ? _7t(result).rotation : 0;
}

function _7t(arg1) {
  return arg1.a * arg1.d - arg1.b * arg1.c >= 0
    ? {
        rotation: Math.atan2(arg1.b, arg1.a),
        flipX: false,
      }
    : {
        rotation: Math.atan2(-arg1.b, -arg1.a),
        flipX: true,
      };
}

function gE(arg1) {
  let box = arg1.box,
    value,
    value2;
  box && (arg1.rect.w > box.w + 0.5 || arg1.rect.h > box.h + 0.5)
    ? ((value = box.w), (value2 = box.h))
    : ((value = arg1.rect.w), (value2 = arg1.rect.h));
  return arg1.isTextLeaf === true &&
    mE(arg1.style) &&
    (arg1.style.textOrientation ?? `mixed`) !== `upright`
    ? {
        width: rE(value2),
        height: rE(value),
      }
    : {
        width: rE(value),
        height: rE(value2),
      };
}

function v7t(arg1, arg2, arg3) {
  return b7t(hE(arg1), arg2, arg3);
}

function y7t(arg1, arg2, arg3, arg4) {
  let value = hE(arg2) ?? {
      a: 1,
      b: 0,
      c: 0,
      d: 1,
    },
    result = Math.cos(arg1),
    result2 = Math.sin(arg1);
  return b7t(
    {
      a: result * value.a - result2 * value.b,
      b: result2 * value.a + result * value.b,
      c: result * value.c - result2 * value.d,
      d: result2 * value.c + result * value.d,
    },
    arg3,
    arg4,
  );
}

function b7t(arg1, arg2, arg3) {
  if (!arg1)
    return {
      dx: 0,
      dy: 0,
    };
  let items = [0, arg1.a * arg2, arg1.a * arg2 + arg1.c * arg3, arg1.c * arg3],
    items2 = [0, arg1.b * arg2, arg1.b * arg2 + arg1.d * arg3, arg1.d * arg3];
  return {
    dx: Math.min(...items),
    dy: Math.min(...items2),
  };
}

function x7t(arg1) {
  let result = sE(arg1.opacity);
  if (!(result == null || result >= 1)) return rE(Math.max(0, result));
}

function _E(arg1) {
  let handleAction = (arg12) =>
    arg12 === `hidden` || arg12 === `clip` || arg12 === `scroll` || arg12 === `auto`;
  return handleAction(arg1.overflowX) && handleAction(arg1.overflowY);
}

var S7t = {
  multiply: `multiply`,
  screen: `screen`,
  overlay: `overlay`,
  darken: `darken`,
  lighten: `light`,
  "color-dodge": `colorDodge`,
  "color-burn": `colorBurn`,
  "hard-light": `hardLight`,
  "soft-light": `softLight`,
  difference: `difference`,
  exclusion: `exclusion`,
  hue: `hue`,
  saturation: `saturation`,
  color: `color`,
  luminosity: `luminosity`,
};
function vE(arg1) {
  let mixBlendMode = arg1.mixBlendMode;
  if (mixBlendMode && mixBlendMode !== `normal`) return S7t[mixBlendMode];
}

function yE(arg1, arg2) {
  return arg2
    ? Array.isArray(arg1)
      ? arg1.map((item) => yE(item, arg2))
      : typeof arg1 == `string`
        ? {
            type: `color`,
            color: arg1,
            blendMode: arg2,
          }
        : {
            ...arg1,
            blendMode: arg2,
          }
    : arg1;
}

function bE(arg1, arg2, arg3) {
  let result = fE(arg2, arg3);
  result !== void 0 && (arg1.fill = yE(result, vE(arg2.style)));
  Z5t(arg1, arg2, arg3);
  let result2 = e7t(arg2.style);
  result2 !== void 0 &&
    (arg1.type === `frame` || arg1.type === `rectangle`) &&
    (arg1.cornerRadius = result2);
  let result3 = t7t(arg2.style);
  result3 !== void 0 && (arg1.effect = result3);
  C7t(arg1, arg2, arg3);
}

function C7t(arg1, arg2, arg3) {
  let result = x7t(arg2.style);
  result !== void 0 && (arg1.opacity = result);
  h7t(arg1, arg2, arg3);
}

function xE(arg1, arg2, arg3) {
  let value = O5t(arg2) ?? T7t(arg2);
  value && (arg1.name = value);
  arg2.enabled === false && (arg1.enabled = false);
  let result = w7t(arg2);
  result && (arg1.context = result);
  let result2 = D5t(arg2, arg3);
  result2 && (arg1.metadata = result2);
}

function w7t(arg1) {
  let tag = arg1.tag;
  if (tag && tag !== `#text` && tag !== `::before` && tag !== `::after`)
    return arg1.componentName ? `${arg1.componentName} - ${tag}` : tag;
}

function T7t(arg1) {
  if (arg1.tag === `::before` || arg1.tag === `::after`) return `Icon`;
  if (arg1.isTextLeaf) {
    let result = (arg1.text ?? ``).trim().replace(/\s+/g, ` `);
    return result.length > 0 ? result.slice(0, 40) : void 0;
  }
  return arg1.tag ? arg1.tag.toLowerCase() : void 0;
}

function E7t(arg1, arg2, arg3) {
  let result = v7t(arg1, arg2.width, arg2.height),
    value = arg1.rect.x - result.dx,
    value2 = arg1.rect.y - result.dy,
    result2 = g7t(arg1),
    result3 = Math.cos(result2),
    result4 = Math.sin(result2);
  for (let value3 of arg3) {
    let result5 = gE(value3.dom),
      value4 = typeof value3.schema.width == `number` ? value3.schema.width : result5.width,
      value5 = typeof value3.schema.height == `number` ? value3.schema.height : result5.height,
      result6 = y7t(result2, value3.dom, value4, value5),
      value6 = value3.rect.x - result6.dx - value,
      value7 = value3.rect.y - result6.dy - value2;
    value3.schema.x = rE(value6 * result3 + value7 * result4);
    value3.schema.y = rE(-value6 * result4 + value7 * result3);
  }
}

function D7t(arg1) {
  return (
    arg1 == null ||
    typeof arg1 == `number` ||
    (typeof arg1 == `string` && arg1.startsWith(`fit_content`))
  );
}

function O7t(arg1, arg2, arg3) {
  let tolerance = arg3.tolerance,
    value = arg1.style.display ?? ``,
    result = arg2.filter((item) => !oE(item.dom.style.position));
  if (
    result.length === 0 ||
    result.some(
      (item) => Math.abs(g7t(item.dom)) > 0.001 || (item.dom.isTextLeaf === true && mE(item.dom.style)),
    ) ||
    value.includes(`grid`)
  )
    return {
      mode: `none`,
    };
  let result2 = result.map((item) => ({
    l: item.rect.x - arg1.rect.x,
    t: item.rect.y - arg1.rect.y,
    r: item.rect.x - arg1.rect.x + item.rect.w,
    b: item.rect.y - arg1.rect.y + item.rect.h,
  }));
  A7t(arg1, result, result2, tolerance);
  let handleAction = (arg12, arg22, arg32) =>
    arg12 > tolerance && Math.abs(arg12 - arg22) > H7t(tolerance, arg32);
  if (
    result2.some(
      (item) =>
        handleAction(-item.l, item.r - arg1.rect.w, item.r - item.l) ||
        handleAction(-item.t, item.b - arg1.rect.h, item.b - item.t),
    )
  )
    return {
      mode: `none`,
    };
  let result3 = W7t(arg1, result2, tolerance);
  if (!result3)
    return (
      P7t(arg1, result, result2, tolerance) ??
      F7t(arg1, result, result2, tolerance) ?? {
        mode: `none`,
      }
    );
  let value2 = result3 === `horizontal`,
    result4 = result2
      .map((item, index) => index)
      .sort((left, right) =>
        value2 ? result2[left].l - result2[right].l : result2[left].t - result2[right].t,
      );
  for (let number2 = 1; number2 < result4.length; number2++) {
    let value21 = result2[result4[number2 - 1]],
      value22 = result2[result4[number2]],
      value23 = value2 ? value21.r : value21.b;
    if ((value2 ? value22.l : value22.t) < value23 - tolerance)
      return (
        P7t(arg1, result, result2, tolerance) ??
        F7t(arg1, result, result2, tolerance) ?? {
          mode: `none`,
        }
      );
  }
  let items = [];
  for (let number2 = 1; number2 < result4.length; number2++) {
    let value21 = result2[result4[number2 - 1]],
      value22 = result2[result4[number2]];
    items.push((value2 ? value22.l : value22.t) - (value2 ? value21.r : value21.b));
  }
  let number = 0,
    items2 = [],
    items3 = [];
  if (items.length > 0) {
    let result17 = Math.min(...items),
      result18 = Math.max(...items);
    if (result18 - result17 <= tolerance) number = Math.max(0, rE((result17 + result18) / 2));
    else if (result17 < -tolerance)
      return {
        mode: `none`,
      };
    else {
      number = rE(result17);
      let result19 = items.flatMap((item, index) => (item - number > tolerance ? [index] : [])),
        value21 = value2 && iE(value) ? B7t(items, result19, number, tolerance) : void 0;
      for (let number2 = 0; number2 < items.length; number2++) {
        let value23 = items[number2] - number;
        if (value23 <= tolerance || value21?.gapIndex === number2) continue;
        let value24 = result2[result4[number2]];
        if (value23 > (value2 ? value24.r - value24.l : value24.b - value24.t) + tolerance)
          return {
            mode: `none`,
          };
      }
      let value22 = false;
      for (let number2 = 0; number2 < items.length; number2++) {
        if (items[number2] - number <= tolerance) continue;
        let value23 = value21?.gapIndex === number2,
          schema = result[result4[number2]].schema,
          fill = schema.fill;
        if ((!value23 || k5t(fill)) && I7t(schema)) {
          value22 = true;
          break;
        }
      }
      if (value22) {
        number = 0;
        for (let number2 = 0; number2 < items.length; number2++) {
          let result20 = rE(items[number2]);
          result20 > tolerance &&
            items3.push({
              afterIndex: number2,
              size: result20,
            });
        }
      } else
        for (let number2 = 0; number2 < items.length; number2++) {
          let value23 = items[number2] - number;
          if (value23 <= tolerance) continue;
          let value24 = result4[number2],
            value25 = result2[value24],
            value26 = result[value24],
            result20 = rE(value23),
            value27 = value21?.gapIndex === number2;
          value2
            ? ((value25.r += result20),
              items2.push({
                schema: value26.schema,
                prop: `width`,
                fill: value27,
                value:
                  typeof value26.schema.width == `number`
                    ? rE(value26.schema.width + result20)
                    : rE(value25.r - value25.l),
              }))
            : ((value25.b += result20),
              items2.push({
                schema: value26.schema,
                prop: `height`,
                value:
                  typeof value26.schema.height == `number`
                    ? rE(value26.schema.height + result20)
                    : rE(value25.b - value25.t),
              }));
        }
    }
  }
  let result5 = Math.min(...result2.map((item) => item.l)),
    result6 = Math.min(...result2.map((item) => item.t)),
    result7 = Math.max(...result2.map((item) => item.r)),
    result8 = Math.max(...result2.map((item) => item.b)),
    value3 = value2 ? arg1.rect.w : arg1.rect.h,
    value4 = value2 ? arg1.rect.h : arg1.rect.w,
    result9 = R7t(arg1),
    value5 = value2 ? result9.left : result9.top,
    value6 = value2 ? result9.right : result9.bottom,
    value7 = value2 ? result9.top : result9.left,
    value8 = value2 ? result9.bottom : result9.right,
    result10 = result4.map((item) => result2[item]),
    value9 = J7t(arg1) ?? `start`,
    value10 = value5,
    value11 = value6,
    value12 = number;
  items3.length > 0
    ? ((value9 = `start`),
      (value10 = value2 ? result5 : result6),
      (value11 = value2 ? arg1.rect.w - result7 : arg1.rect.h - result8))
    : z7t(result10, value2, value3, value10, value11, number, value9, tolerance)
      ? (value9 === `space_between` || value9 === `space_around`) &&
        (items2.some((item) => item.fill) ? (value9 = `start`) : (value12 = L7t(arg1, value2)))
      : ((value9 = `start`),
        (value10 = value2 ? result5 : result6),
        (value11 = value2 ? arg1.rect.w - result7 : arg1.rect.h - result8));
  let result11 = result2.map((item) => (value2 ? item.t : item.l)),
    value13 = result11.length > 0 && Math.max(...result11) - Math.min(...result11) <= tolerance,
    value14 = value2 ? result6 : result5,
    value15 = value2 ? arg1.rect.h - result8 : arg1.rect.w - result7,
    value16 = value13 && value14 > tolerance,
    result12 = iE(value),
    value17 = value4 - value7 - value8,
    value18 = result2.filter((item) => {
      let value21 = value2 ? item.b - item.t : item.r - item.l;
      return value17 - value21 > tolerance;
    }).length,
    value19 = result12 && !value16 && value18 >= 2,
    result13 = H7t(
      tolerance,
      Math.min(...result2.map((item) => (value2 ? item.b - item.t : item.r - item.l))),
    ),
    value20 = !value2 && value18 >= 1 && U7t(result2, value2, value4, result13),
    items4 = [],
    result14 = q7t(arg1);
  result14 &&
    items4.push({
      align: result14,
      lead: value7,
      trail: value8,
    });
  for (let value21 of [`start`, `center`, `end`])
    (value21 === `start` || value19) &&
      items4.push({
        align: value21,
        lead: value7,
        trail: value8,
      });
  value20 &&
    items4.push({
      align: `center`,
      lead: 0,
      trail: 0,
    });
  items4.push({
    align: `start`,
    lead: value14,
    trail: value15,
  });
  value19 &&
    (items4.push({
      align: `center`,
      lead: 0,
      trail: 0,
    }),
    items4.push({
      align: `end`,
      lead: 0,
      trail: 0,
    }));
  value2 &&
    !result12 &&
    result.length > 1 &&
    result.every(M7t) &&
    items4.push({
      align: `center`,
      lead: 0,
      trail: 0,
      tolerance: Math.max(tolerance, 2),
    });
  let result15 = items4.find((item) => {
    let value21 =
      item.tolerance ??
      (item.align === `center` && item.lead === 0 && item.trail === 0 ? result13 : tolerance);
    return V7t(result2, value2, value4, item.lead, item.trail, item.align, value21);
  });
  if (!result15) {
    if (result3 === `vertical` && (!result12 || value18 < 2)) {
      let result17 = Y7t(
          value2,
          Math.max(0, value10),
          Math.max(0, value11),
          Math.max(0, value14),
          Math.max(0, value15),
        ),
        options2 = {
          mode: result3,
          preserveCrossOffsets: true,
        };
      value12 > 0 && (options2.gap = value12);
      result17.some((item) => item !== 0) && (options2.padding = result17);
      value9 !== `start` && (options2.justifyContent = value9);
      items3.length > 0 && (options2.spacers = items3);
      k7t(items2);
      return options2;
    }
    return {
      mode: `none`,
    };
  }
  let result16 = Y7t(
      value2,
      Math.max(0, value10),
      Math.max(0, value11),
      Math.max(0, result15.lead),
      Math.max(0, result15.trail),
    ),
    options = {
      mode: result3,
    };
  value12 > 0 && (options.gap = value12);
  result16.some((item) => item !== 0) && (options.padding = result16);
  value9 !== `start` && (options.justifyContent = value9);
  result15.align !== `start` && (options.alignItems = result15.align);
  items3.length > 0 && (options.spacers = items3);
  k7t(items2);
  return options;
}

function k7t(arg1) {
  for (let value of arg1)
    ((value.schema[value.prop] = value.fill ? `fill_container(${value.value})` : value.value),
      value.fill &&
        value.schema.type === `text` &&
        ((value.schema.textGrowth = `fixed-width`), delete value.schema.textAlign));
}

function A7t(arg1, arg2, arg3, arg4) {
  let result = R7t(arg1),
    top = result.top,
    value = arg1.rect.h - result.bottom,
    value2 = value - top;
  if (!(value2 <= arg4))
    for (let number = 0; number < arg2.length; number++) {
      if (!M7t(arg2[number])) continue;
      let value3 = arg3[number],
        value4 = value3.t - top,
        value5 = value - value3.b;
      if ((value4 <= arg4 && value5 <= arg4) || Math.abs(value4 - value5) > arg4 || value4 < arg4)
        continue;
      let result2 = j7t(arg2[number]);
      (result2 !== void 0 && value4 > result2 + arg4) ||
        ((sE(arg2[number].dom.style.lineHeight) === void 0 || result2 === void 0) &&
          value4 * 2 > value2 * 0.5 + arg4) ||
        ((value3.t = top), (value3.b = value));
    }
}

function j7t(arg1) {
  let style = arg1.dom.style,
    result = sE(style.fontSize);
  if (result === void 0) return;
  let value = sE(style.lineHeight) ?? result * 1.2;
  return Math.max(0, (value - result) / 2);
}

function M7t(arg1) {
  if (arg1.schema.type === `text` || arg1.dom.isTextLeaf === true) return true;
  let value = arg1.dom.style.display ?? ``;
  return value === `inline` || value.startsWith(`inline-`);
}

function N7t(arg1) {
  return arg1.dom.tag === `::before` || arg1.dom.tag === `::after`
    ? false
    : arg1.schema.type === `text` || arg1.dom.isTextLeaf === true;
}

function P7t(arg1, arg2, arg3, arg4) {
  if (arg2.length < 2) return;
  let value = arg1.style.display ?? ``;
  if (iE(value) || value.includes(`grid`) || !arg2.every(N7t)) return;
  let value2 = false;
  for (let number = 0; number < arg3.length; number++) {
    for (let value3 = number + 1; value3 < arg3.length; value3++) {
      let value4 = arg3[number],
        value5 = arg3[value3],
        value6 = Math.min(value4.b, value5.b) - Math.max(value4.t, value5.t);
      if (value6 <= arg4) continue;
      let value7 = value4.b - value4.t,
        value8 = value5.b - value5.t,
        result2 = Math.min(value7, value8);
      if (Math.max(value7, value8) > result2 * 1.5 + arg4 && value6 >= result2 - arg4) {
        value2 = true;
        break;
      }
    }
    if (value2) break;
  }
  if (!value2) return;
  let result = Math.min(...arg3.map((item) => item.t)),
    options = {
      mode: `vertical`,
      gap: 0,
      preserveDomOrder: true,
    };
  result > arg4 && (options.padding = [rE(result), 0, 0, 0]);
  return options;
}

function F7t(arg1, arg2, arg3, arg4) {
  if (arg2.length < 2) return;
  let value = arg1.style.display ?? ``;
  if (
    iE(value) ||
    value.includes(`grid`) ||
    !arg2.every((item) => N7t(item) || item.dom.tag === `::before` || item.dom.tag === `::after`) ||
    !arg2.some((item) => item.dom.tag === `::before` || item.dom.tag === `::after`)
  )
    return;
  let result = arg3.map((item) => item.b - item.t),
    result2 = Math.min(...result);
  if (Math.max(...result) > result2 * 1.5 + arg4) return;
  let value2 = false;
  for (let number = 0; number < arg3.length; number++) {
    for (let value3 = number + 1; value3 < arg3.length; value3++) {
      let value4 = arg3[number],
        value5 = arg3[value3];
      if (value4.t < value5.b - arg4 && value5.t < value4.b - arg4) {
        value2 = true;
        break;
      }
    }
    if (value2) break;
  }
  if (value2)
    return {
      mode: `horizontal`,
      gap: 0,
      alignItems: `center`,
      preserveDomOrder: true,
    };
}

function I7t(arg1) {
  let value = arg1;
  return value.fill != null || value.fills != null || value.stroke != null;
}

function L7t(arg1, arg2) {
  let result = (arg1.style.gap ?? ``).split(` `),
    value = arg2 ? (result[1] ?? result[0]) : result[0];
  return rE(Math.max(0, sE(value) ?? 0));
}

function SE(arg1) {
  let [value, value2, value3, value4] = arg1;
  return value === value3 && value2 === value4 ? (value === value2 ? value : [value, value2]) : arg1;
}

function R7t(arg1) {
  let handleAction = (arg12) => sE(arg1.style[arg12]) ?? 0;
  return {
    top: handleAction(`paddingTop`) + handleAction(`borderTopWidth`),
    right: handleAction(`paddingRight`) + handleAction(`borderRightWidth`),
    bottom: handleAction(`paddingBottom`) + handleAction(`borderBottomWidth`),
    left: handleAction(`paddingLeft`) + handleAction(`borderLeftWidth`),
  };
}

function z7t(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
  let value = arg1.length,
    result = arg1.map((item) => (arg2 ? item.r - item.l : item.b - item.t)),
    value2 = arg3 - arg4 - arg5 - result.reduce((total, item) => total + item, 0),
    value3 = arg6,
    value4 = arg4;
  switch (arg7) {
    case `start`:
      break;
    case `center`:
      value4 += (value2 - arg6 * (value - 1)) / 2;
      break;
    case `end`:
      value4 += value2 - arg6 * (value - 1);
      break;
    case `space_between`:
      value > 1 && (value3 = value2 / (value - 1));
      break;
    case `space_around`:
      ((value3 = value2 / value), (value4 += value3 / 2));
  }
  for (let number = 0; number < value; number++) {
    let value5 = arg2 ? arg1[number].l : arg1[number].t;
    if (Math.abs(value5 - value4) > arg8) return false;
    value4 += result[number] + value3;
  }
  return true;
}

function B7t(arg1, arg2, arg3, arg4) {
  if (arg1.length === 0 || arg2.length === 0) return;
  if (arg2.length === 1 && arg2[0] === arg1.length - 1)
    return {
      gapIndex: arg1.length - 1,
    };
  let value = arg2[0];
  for (let value3 of arg2) arg1[value3] > arg1[value] && (value = value3);
  let value2 = arg1[value] - arg3;
  for (let value3 of arg2) if (value3 !== value && arg1[value3] - arg3 > value2 * 0.25 + arg4) return;
  for (let value3 = value + 1; value3 < arg1.length; value3++) if (arg1[value3] - arg3 > arg4) return;
  return {
    gapIndex: value,
  };
}

function V7t(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  let value = arg3 - arg4 - arg5;
  return arg1.every((item) => {
    let value2 = arg2 ? item.b - item.t : item.r - item.l,
      value3 = arg4;
    arg6 === `center` ? (value3 += (value - value2) / 2) : arg6 === `end` && (value3 += value - value2);
    let value4 = arg2 ? item.t : item.l;
    return Math.abs(value4 - value3) <= arg7;
  });
}

function H7t(arg1, arg2) {
  return Math.max(arg1, Math.min(24, arg2 * 0.02 + 8));
}

function U7t(arg1, arg2, arg3, arg4) {
  if (arg1.length === 0) return false;
  let result = Math.min(...arg1.map((item) => (arg2 ? item.t : item.l))),
    result2 = Math.max(...arg1.map((item) => (arg2 ? item.b : item.r))),
    value = result2 - result,
    value2 = arg3 - value;
  if (!(value > 0) || value2 < Math.max(48, arg3 * 0.1)) return false;
  let value3 = (result + result2) / 2;
  return Math.abs(value3 - arg3 / 2) <= arg4;
}

function W7t(arg1, arg2, arg3) {
  if (iE(arg1.style.display ?? ``)) {
    let value = (arg1.style.flexDirection ?? `row`).startsWith(`column`) ? `vertical` : `horizontal`;
    if (K7t(arg2, value === `horizontal`, arg3)) return value;
  }
  return G7t(arg2, arg3);
}

function G7t(arg1, arg2) {
  if (arg1.length === 1) return `vertical`;
  let result = K7t(arg1, true, arg2),
    result2 = K7t(arg1, false, arg2);
  if (result && result2)
    return Math.max(...arg1.map((item) => item.r)) - Math.min(...arg1.map((item) => item.l)) >=
      Math.max(...arg1.map((item) => item.b)) - Math.min(...arg1.map((item) => item.t))
      ? `horizontal`
      : `vertical`;
  if (result) return `horizontal`;
  if (result2) return `vertical`;
}

function K7t(arg1, arg2, arg3) {
  let result = [...arg1].sort((left, right) => (arg2 ? left.l - right.l : left.t - right.t));
  for (let number = 1; number < result.length; number++) {
    let value = arg2 ? result[number - 1].r : result[number - 1].b;
    if ((arg2 ? result[number].l : result[number].t) < value - arg3) return false;
  }
  return true;
}

function q7t(arg1) {
  if (iE(arg1.style.display))
    switch (arg1.style.alignItems) {
      case `center`:
        return `center`;
      case `flex-end`:
      case `end`:
        return `end`;
      case `flex-start`:
      case `start`:
        return `start`;
      default:
        return;
    }
}

function J7t(arg1) {
  if (iE(arg1.style.display) && !(arg1.style.flexDirection ?? `row`).endsWith(`-reverse`))
    switch (arg1.style.justifyContent) {
      case `center`:
        return `center`;
      case `flex-end`:
      case `end`:
        return `end`;
      case `flex-start`:
      case `start`:
        return `start`;
      case `space-between`:
        return `space_between`;
      case `space-around`:
        return `space_around`;
      default:
        return;
    }
}

function Y7t(arg1, arg2, arg3, arg4, arg5) {
  return arg1 ? [rE(arg4), rE(arg3), rE(arg5), rE(arg2)] : [rE(arg2), rE(arg5), rE(arg3), rE(arg4)];
}

function CE(arg1) {
  return `fill_container(${rE(arg1)})`;
}

function wE(arg1) {
  return `fit_content(${rE(arg1)})`;
}

function X7t(arg1) {
  return typeof arg1 == `string` && arg1.startsWith(`fill_container`);
}

function Z7t(arg1) {
  if (typeof arg1 == `number`) return arg1;
  if (typeof arg1 == `string`) {
    let result = arg1.match(/\((-?[\d.]+)\)/);
    if (result) return Number.parseFloat(result[1]);
  }
}

function Q7t(arg1) {
  return typeof arg1 == `string` ? (Z7t(arg1) ?? arg1) : arg1;
}

function $7t(arg1, arg2) {
  let schema = arg1.schema;
  if (schema.type === `text`) {
    let result = Z7t(schema[arg2]);
    if (result !== void 0) return result;
    let textRect = arg1.dom.textRect;
    return arg2 === `width` ? textRect?.w : textRect?.h;
  }
  return Z7t(schema[arg2]) ?? (arg2 === `width` ? arg1.rect.w : arg1.rect.h);
}

function e9t(arg1, arg2) {
  let schema = arg1.schema;
  return schema.rotation != null ||
    schema.flipX ||
    schema.flipY ||
    arg1.dom.svgSource ||
    arg1.dom.rasterize ||
    (schema.type === `rectangle` && k5t(schema.fill))
    ? false
    : schema.type === `text`
      ? arg2 === `width` &&
        (schema.textGrowth === `fixed-width` || schema.textGrowth === `fixed-width-height`)
      : schema.type !== `frame` && schema.type !== `rectangle`
        ? false
        : typeof schema[arg2] == `number`;
}

function t9t(arg1, arg2, arg3, arg4, arg5, arg6) {
  if (arg1.rotation != null || arg1.flipX || arg1.flipY) return;
  let tolerance = arg6.tolerance,
    value = arg3.mode === `horizontal`,
    value2 = arg3.padding ?? [0, 0, 0, 0],
    value3 = arg3.gap ?? 0,
    value4 = value ? `width` : `height`,
    value5 = value ? `height` : `width`,
    value6 = value ? arg4.width - value2[1] - value2[3] : arg4.height - value2[0] - value2[2],
    value7 = value ? arg4.height - value2[0] - value2[2] : arg4.width - value2[1] - value2[3],
    items = [],
    value8 = false;
  for (let value9 of arg5) {
    if (!e9t(value9, value5)) continue;
    let result = sE(value9.dom.style[value5]);
    if (value && result != null && result > 0) continue;
    let result2 = $7t(value9, value5);
    if (result2 !== void 0) {
      if (!value && value5 === `width`) {
        let result3 = A5t(value9.dom.style.maxWidth);
        if (
          result3 != null &&
          value7 > result3 + tolerance &&
          (Math.abs(result2 - result3) <= tolerance || result2 > result3)
        ) {
          value9.schema.width = rE(result3);
          let value10 = value9.rect.x - arg2.rect.x - value2[3],
            value11 = value7 - value10 - result2;
          Math.abs(value10 - value11) <= Math.max(tolerance, 2) && (value8 = true);
          continue;
        }
      }
      if (Math.abs(result2 - value7) <= tolerance)
        ((value9.schema[value5] = CE(result2)), items.push(value9.schema));
      else if (!value && value5 === `width` && result2 > value7 + tolerance) {
        let value10 = value9.rect.x - arg2.rect.x,
          result3 = Math.max(0, rE(-value10)),
          result4 = Math.max(0, rE(value10 + result2 - arg4.width)),
          result5 = Math.max(tolerance, Math.min(24, result2 * 0.02 + 8)),
          value11 = result3 > tolerance && result4 > tolerance && Math.abs(result3 - result4) <= result5,
          value12 = arg1.alignItems === `center`;
        (value11 || value12) && ((value9.schema.width = CE(value7)), items.push(value9.schema));
      }
    }
  }
  value8 && arg1.alignItems == null && (arg1.alignItems = `center`);
  let items2 = [];
  if ((arg2.style.display ?? ``).includes(`flex`)) {
    let result = arg5.filter((item) => (Number.parseFloat(item.dom.style.flexGrow ?? `0`) || 0) > 0);
    if (result.length > 0 && result.every((item) => e9t(item, value4))) {
      let value9 = new Map(arg5.map((item) => [item, $7t(item, value4)])),
        number = 0,
        value10 = true;
      for (let value13 of arg5) {
        let result2 = value9.get(value13);
        if (result2 === void 0) {
          value10 = false;
          break;
        }
        result.includes(value13) || (number += result2);
      }
      let value11 = (value6 - number - value3 * (arg5.length - 1)) / result.length,
        value12 =
          result.length === 1 ||
          result.every((item) => Math.abs(value9.get(item) - value11) <= tolerance);
      if (value10 && value12)
        for (let value13 of result)
          ((value13.schema[value4] = CE(value9.get(value13))), items2.push(value13.schema));
    }
  }
  let handleAction = (arg12, arg22) => {
    if ((arg12.dom.style.display ?? ``).startsWith(`inline`) || arg22 === value4) return true;
    let value9 = arg12.dom.style.alignSelf ?? ``,
      value10 = value9 && value9 !== `auto` ? value9 : (arg2.style.alignItems ?? ``);
    return [`flex-start`, `flex-end`, `start`, `end`, `center`, `baseline`].includes(value10);
  };
  for (let value9 of arg5)
    if (value9.pendingHug) {
      for (let value10 of value9.pendingHug)
        if (
          !X7t(value9.schema[value10.prop]) &&
          handleAction(value9, value10.prop) &&
          !(value9.schema.type === `frame` ? (value9.schema.children ?? []) : []).some(
            (item) => X7t(item[value10.prop]) && !value10.fills.includes(item),
          )
        ) {
          for (let value11 of value10.fills) value11[value10.prop] = Q7t(value11[value10.prop]);
          value9.schema[value10.prop] = wE(value10.size);
        }
      value9.pendingHug = void 0;
    }
  let handleAction2 = (arg12, arg22) => {
      let result = arg22.map((item) => $7t(item, arg12));
      if (arg22.length === 0 || result.some((item) => item === void 0)) return;
      let value9 = arg12 === value4,
        value10 = arg12 === `width` ? value2[1] + value2[3] : value2[0] + value2[2];
      if (value9) {
        let value11 = value10 + value3 * (arg22.length - 1);
        for (let value12 of result) value11 += value12;
        return value11;
      }
      return Math.max(...result) + value10;
    },
    items3 = [];
  for (let value9 of [value4, value5]) {
    let value10 = value9 === `width` ? arg4.width : arg4.height,
      value11 = value9 === value4 ? items2 : items,
      result = arg5.filter((item) => !X7t(item.schema[value9]));
    if (!(result.length > 0 && result.length < arg5.length)) {
      if (result.length > 0) {
        let result2 = handleAction2(value9, result);
        if (result2 !== void 0 && Math.abs(result2 - value10) <= tolerance) {
          arg1[value9] = wE(value10);
          continue;
        }
      }
      if (value11.length > 0) {
        let result2 = handleAction2(value9, arg5);
        result2 !== void 0 &&
          Math.abs(result2 - value10) <= tolerance &&
          items3.push({
            prop: value9,
            fills: value11,
            size: value10,
          });
      }
    }
  }
  return items3.length > 0 ? items3 : void 0;
}

function n9t(arg1, arg2, arg3, arg4, arg5) {
  if (arg1.clip === true || !arg2.textRect || arg1.rotation != null || arg1.flipX || arg1.flipY) return;
  let handleAction = (arg12) =>
      (arg2.style[`border${arg12}Style`] ?? `none`) === `none`
        ? 0
        : (sE(arg2.style[`border${arg12}Width`]) ?? 0),
    items = [handleAction(`Top`), handleAction(`Right`), handleAction(`Bottom`), handleAction(`Left`)],
    result = items.some((item) => item > 0);
  if (result && (arg2.style.display ?? ``).startsWith(`table`)) return;
  let tolerance = arg5.tolerance,
    value =
      typeof arg1.width == `number` &&
      Math.abs(arg2.rect.w - arg3 - items[1] - items[3] - arg2.textRect.w) <= tolerance,
    value2 =
      typeof arg1.height == `number` &&
      Math.abs(arg2.rect.h - arg4 - items[0] - items[2] - arg2.textRect.h) <= tolerance;
  if (value || value2) {
    if (result) {
      let result2 = [`Top`, `Right`, `Bottom`, `Left`].map(
        (item, index) => (sE(arg2.style[`padding${item}`]) ?? 0) + items[index],
      );
      arg1.padding = SE([result2[0], result2[1], result2[2], result2[3]]);
    }
    value && typeof arg1.width == `number` && (arg1.width = wE(arg1.width));
    value2 && typeof arg1.height == `number` && (arg1.height = wE(arg1.height));
  }
}

function r9t(arg1, arg2, arg3) {
  let tolerance = arg3.tolerance;
  if (arg2.length === 0) return;
  for (let value3 of arg2) {
    if (value3.dom.style.position === `absolute` || value3.dom.style.position === `fixed`) return;
    let schema = value3.schema;
    if (schema.type === `text` || schema.rotation != null || schema.flipX || schema.flipY) return;
    let handleAction = (arg12) =>
      typeof arg12 == `number` ||
      (schema.type === `frame` &&
        (arg12 == null || (typeof arg12 == `string` && arg12.startsWith(`fit_content`))));
    if (!handleAction(schema.width) || !handleAction(schema.height)) return;
  }
  let result = arg2.map((item) => ({
      child: item,
      l: rE(item.rect.x - arg1.rect.x),
      t: rE(item.rect.y - arg1.rect.y),
      w: rE(item.rect.w),
      h: rE(item.rect.h),
    })),
    result2 = i9t(arg1, result);
  if (!result2) return;
  let result3 = s9t(result, result2, tolerance);
  if (!result3) return;
  let result4 = m9t(arg1, result2, tolerance);
  if (!result4) return;
  let result5 = f9t(arg1, result2, result4, tolerance),
    value = result2.rowSizes.length,
    value2 = result2.colSizes.length;
  if (value === 1 || value2 === 1) {
    let value3 = value === 1,
      result7 = [...result3].sort((left, right) =>
        value3 ? left.col - right.col : left.row - right.row,
      ),
      number = 0;
    for (let value5 of result7) {
      if ((value3 ? value5.col : value5.row) !== number) return;
      number += value3 ? value5.colSpan : value5.rowSpan;
    }
    for (let value5 of result7) d9t(value5, result2, value3, tolerance, result5);
    let options2 = {
        mode: value3 ? `horizontal` : `vertical`,
      },
      value4 = value3 ? result2.colGap : result2.rowGap;
    value4 > 0 && (options2.gap = value4);
    result4.some((item) => item !== 0) && (options2.padding = result4);
    return {
      layout: options2,
      children: arg2,
      syntheticRows: false,
    };
  }
  let result6 = u9t(arg1, result3, result2, tolerance, result5);
  if (!result6) return;
  let options = {
    mode: `vertical`,
  };
  result2.rowGap > 0 && (options.gap = result2.rowGap);
  result4.some((item) => item !== 0) && (options.padding = result4);
  return {
    layout: options,
    children: result6,
    syntheticRows: true,
  };
}

function i9t(arg1, arg2) {
  let result = a9t(arg1.style.gridTemplateColumns),
    result2 = a9t(arg1.style.gridTemplateRows);
  if (!result || !result2) return;
  let result3 = h9t(arg1, true),
    result4 = h9t(arg1, false);
  return {
    colStarts: o9t(Math.min(...arg2.map((item) => item.l)), result, result3),
    colSizes: result,
    rowStarts: o9t(Math.min(...arg2.map((item) => item.t)), result2, result4),
    rowSizes: result2,
    colGap: result3,
    rowGap: result4,
  };
}

function a9t(arg1) {
  if (!arg1) return;
  let items = [];
  for (let value of arg1.trim().split(/\s+/)) {
    if (!/^[0-9.]+px$/.test(value)) return;
    items.push(Number.parseFloat(value));
  }
  return items.length > 0 ? items : void 0;
}

function o9t(arg1, arg2, arg3) {
  let items = [arg1];
  for (let number = 1; number < arg2.length; number++)
    items.push(items[number - 1] + arg2[number - 1] + arg3);
  return items;
}

function s9t(arg1, arg2, arg3) {
  let items = [];
  for (let value of arg1) {
    let result = c9t(arg2.colStarts, value.l, arg3),
      result2 = c9t(arg2.rowStarts, value.t, arg3);
    if (result === void 0 || result2 === void 0) return;
    let result3 = l9t(arg2.colStarts, arg2.colSizes, result, value.l + value.w, arg3),
      result4 = l9t(arg2.rowStarts, arg2.rowSizes, result2, value.t + value.h, arg3);
    if (result3 === void 0 || result4 === void 0) return;
    items.push({
      child: value.child,
      row: result2,
      col: result,
      rowSpan: result4,
      colSpan: result3,
    });
  }
  return items;
}

function c9t(arg1, arg2, arg3) {
  for (let number = 0; number < arg1.length; number++)
    if (Math.abs(arg1[number] - arg2) <= arg3) return number;
}

function l9t(arg1, arg2, arg3, arg4, arg5) {
  for (let number = 1; arg3 + number - 1 < arg2.length; number++) {
    let value = arg3 + number - 1;
    if (Math.abs(arg1[value] + arg2[value] - arg4) <= arg5) return number;
  }
}

function TE(arg1, arg2, arg3, arg4) {
  let value = arg3 + arg4 - 1;
  return rE(arg1[value] + arg2[value] - arg1[arg3]);
}

function u9t(arg1, arg2, arg3, arg4, arg5) {
  let value = arg3.rowSizes.length,
    value2 = arg3.colSizes.length,
    result = TE(arg3.colStarts, arg3.colSizes, 0, value2);
  for (let number = 0; number < value; number++) {
    let number2 = 0;
    for (let value3 of arg2
      .filter((item) => item.row === number)
      .sort((left, right) => left.col - right.col)) {
      if (value3.col < number2) return;
      number2 = value3.col + value3.colSpan;
    }
  }
  let items = [];
  for (let number = 0; number < value; number++) {
    let result2 = arg2.filter((item) => item.row === number).sort((left, right) => left.col - right.col),
      result3 = rE(arg3.rowSizes[number]),
      items2 = [],
      number2 = 0;
    for (let value3 of result2) {
      for (; number2 < value3.col; ) (items2.push(g9t(arg3.colSizes[number2], result3)), (number2 += 1));
      d9t(value3, arg3, true, arg4, arg5);
      items2.push(value3.child.schema);
      number2 += value3.colSpan;
    }
    for (; number2 < value2; ) (items2.push(g9t(arg3.colSizes[number2], result3)), (number2 += 1));
    let options = {
      type: `frame`,
      id: ``,
      layout: `horizontal`,
      width: arg5 ? CE(result) : rE(result),
      height: result3,
      children: items2,
    };
    arg3.colGap > 0 && (options.gap = arg3.colGap);
    items.push({
      schema: options,
      rect: {
        x: arg1.rect.x + arg3.colStarts[0],
        y: arg1.rect.y + arg3.rowStarts[number],
        w: result,
        h: result3,
      },
      dom: arg1,
    });
  }
  return items;
}

function d9t(arg1, arg2, arg3, arg4, arg5) {
  let schema = arg1.child.schema,
    result = TE(arg2.colStarts, arg2.colSizes, arg1.col, arg1.colSpan),
    result2 = TE(arg2.rowStarts, arg2.rowSizes, arg1.row, arg1.rowSpan),
    value =
      (schema.type === `frame` || schema.type === `rectangle`) &&
      !arg1.child.dom.svgSource &&
      !arg1.child.dom.rasterize;
  if (arg3)
    ((schema.width =
      value && arg1.colSpan === 1 && p9t(arg2.colSizes, arg4) && arg5 ? CE(result) : result),
      (schema.height = result2));
  else {
    let value2 = value && arg1.rowSpan === 1 && p9t(arg2.rowSizes, arg4) && arg5;
    schema.width = result;
    schema.height = value2 ? CE(result2) : result2;
  }
}

function f9t(arg1, arg2, arg3, arg4) {
  let result = TE(arg2.colStarts, arg2.colSizes, 0, arg2.colSizes.length),
    result2 = TE(arg2.rowStarts, arg2.rowSizes, 0, arg2.rowSizes.length),
    value = arg1.rect.w - arg3[1] - arg3[3],
    value2 = arg1.rect.h - arg3[0] - arg3[2];
  return Math.abs(result - value) <= arg4 && Math.abs(result2 - value2) <= arg4;
}

function p9t(arg1, arg2) {
  return Math.max(...arg1) - Math.min(...arg1) <= arg2;
}

function m9t(arg1, arg2, arg3) {
  let value = arg2.colStarts[0],
    value2 = arg2.rowStarts[0];
  if (value < -arg3 || value2 < -arg3) return;
  let result = TE(arg2.colStarts, arg2.colSizes, 0, arg2.colSizes.length),
    result2 = TE(arg2.rowStarts, arg2.rowSizes, 0, arg2.rowSizes.length),
    result3 = Math.max(0, rE(arg1.rect.w - value - result)),
    result4 = Math.max(0, rE(arg1.rect.h - value2 - result2));
  return [Math.max(0, rE(value2)), result3, result4, Math.max(0, rE(value))];
}

function h9t(arg1, arg2) {
  let result = (arg1.style.gap ?? ``).split(` `),
    value = arg2 ? (result[1] ?? result[0]) : result[0];
  return rE(Math.max(0, sE(value) ?? 0));
}

function g9t(arg1, arg2) {
  return {
    type: `frame`,
    id: ``,
    width: rE(arg1),
    height: rE(arg2),
  };
}

var _9t = `#E4E4E7`;
var v9t = `#71717A`;
function y9t(arg1, arg2) {
  let result = gE(arg1),
    options = {
      type: `frame`,
      id: ``,
      width: result.width,
      height: result.height,
      clip: true,
      layout: `vertical`,
      justifyContent: `center`,
      alignItems: `center`,
    };
  bE(options, arg1, arg2);
  options.fill = _9t;
  options.children = [
    {
      type: `text`,
      id: ``,
      content: (arg1.tag || `embed`).toLowerCase(),
      fill: v9t,
      fontSize: Math.max(9, Math.min(14, rE(Math.min(result.width, result.height) / 6))),
      textGrowth: `auto`,
    },
  ];
  return options;
}

function b9t(arg1, arg2) {
  let result = x9t(arg1, arg2);
  if (!result) return;
  let result2 = gE(arg1),
    options = {
      type: `image`,
      url: result,
      mode: S9t(arg1.style.objectFit),
    },
    options2 = {
      type: `rectangle`,
      id: ``,
      width: result2.width,
      height: result2.height,
    };
  bE(options2, arg1, arg2);
  let result3 = yE(options, vE(arg1.style)),
    fill = options2.fill;
  options2.fill = fill === void 0 ? result3 : [...(Array.isArray(fill) ? fill : [fill]), result3];
  return options2;
}

function x9t(arg1, arg2) {
  if (arg1.imageSrc) return arg2.options.resolveImageUrl(arg1.imageSrc);
  arg1.rasterize && arg2.warn(`No screenshot captured for <${arg1.tag}>.`);
}

function S9t(arg1) {
  switch (arg1) {
    case `contain`:
    case `scale-down`:
    case `none`:
      return `contain`;
    case `cover`:
      return `cover`;
    default:
      return `stretch`;
  }
}

function C9t(arg1) {
  let zIndex = arg1.zIndex;
  if (!zIndex || zIndex === `auto`) return;
  let result = Number.parseInt(zIndex, 10);
  return Number.isFinite(result) ? result : void 0;
}

function w9t(arg1) {
  return C9t(arg1.style) !== void 0;
}

function T9t(arg1) {
  let style = arg1.style,
    position = style.position,
    value = !!position && position !== `static`,
    result = C9t(style);
  if (result !== void 0)
    return {
      z: result,
      layer: +!!value,
    };
  let number = 0,
    value2 = +!!value;
  for (let value3 of arg1.children) {
    let result2 = T9t(value3);
    number = Math.max(number, result2.z);
    value2 = Math.max(value2, result2.layer);
  }
  return {
    z: number,
    layer: value2,
  };
}

function E9t(arg1) {
  if (arg1.length < 2) return;
  let value = new Map(),
    value2 = new Map();
  for (let value3 of arg1) {
    let result = T9t(value3.dom);
    value.set(value3, result.z);
    value2.set(value3, result.layer);
  }
  arg1.sort(
    (left, right) =>
      (value.get(left) ?? 0) - (value.get(right) ?? 0) ||
      (value2.get(left) ?? 0) - (value2.get(right) ?? 0),
  );
}

function D9t(arg1, arg2, arg3) {
  if (arg2.length === 0) return arg1;
  let value = new Map(),
    value2 = new Map();
  for (let value3 of [...arg1, ...arg2]) {
    let result2 = T9t(value3.dom);
    value.set(value3, result2.z);
    value2.set(value3, result2.layer);
  }
  let items = [...arg1],
    result = [...arg2].sort(
      (left, right) => (value.get(left) ?? 0) - (value.get(right) ?? 0) || arg3(left) - arg3(right),
    );
  for (let value3 of result) {
    let value4 = value.get(value3) ?? 0,
      descriptor = arg3(value3),
      value5 = items.length;
    for (let number = 0; number < items.length; number++) {
      let value6 = items[number],
        value7 = value.get(value6) ?? 0,
        value8 =
          value7 === value4 &&
          (value2.get(value6) ?? 0) >= (value2.get(value3) ?? 0) &&
          arg3(value6) > descriptor;
      if (value7 > value4 || value8) {
        value5 = number;
        break;
      }
    }
    items.splice(value5, 0, value3);
  }
  return items;
}

function O9t(arg1) {
  return /<(path|rect|circle|ellipse|line|polyline|polygon|text|image|use)\b/i.test(arg1);
}

function k9t(arg1) {
  let type = arg1.type;
  return type === `path` ||
    type === `rectangle` ||
    type === `ellipse` ||
    type === `line` ||
    type === `polygon` ||
    type === `text`
    ? true
    : type !== `frame` && type !== `group`
      ? false
      : (arg1.children ?? []).some(k9t);
}

async function A9t(arg1, arg2) {
  if (!arg1.svgSource || !O9t(arg1.svgSource)) return;
  let value = arg1.svgSource.includes(`<image`)
      ? gr(arg1.svgSource, (arg12) =>
          arg12.startsWith(`data:`) ? void 0 : arg2.options.resolveImageUrl(arg12),
        )
      : arg1.svgSource,
    value2;
  try {
    let result6 = dE(arg1.style.color);
    value2 = (await arg2.options.convertSvg?.(value, T7t(arg1), result6)) ?? null;
  } catch (error) {
    arg2.warn(`SVG import failed: ${error}`);
    return;
  }
  if (!value2 || value2.type !== `frame` || !k9t(value2)) return;
  if (arg1.maskSrc) {
    let result6 = dE(arg1.style.backgroundColor);
    result6 && K9t(value2, result6);
  }
  q9t(arg1.style.filter) && (Y9t(value2), (arg1.style.filter = J9t(arg1.style.filter)));
  let result = gE(arg1),
    result2 = M5t(arg1.style),
    result3 = Math.max(0, result.width - result2.left - result2.right),
    result4 = Math.max(0, result.height - result2.top - result2.bottom);
  (result3 <= 0 || result4 <= 0) &&
    ((result3 = result.width), (result4 = result.height), (result2.left = 0), (result2.top = 0));
  let options = {
      width: Number(value2.width) || result3,
      height: Number(value2.height) || result4,
    },
    result5 = tSt(arg1.svgSource),
    value3,
    value4,
    value5,
    value6,
    backgroundImage = arg1.style.backgroundImage,
    value7 =
      !arg1.maskSrc &&
      arg1.tag.toLowerCase() !== `svg` &&
      !!backgroundImage &&
      backgroundImage !== `none` &&
      backgroundImage.includes(`url(`);
  if (value7) {
    let result6 = U9t(
        options,
        {
          width: result3,
          height: result4,
        },
        arg1.style.backgroundSize,
        arg1.style.backgroundPosition,
      ),
      result7 = H9t(options, result6, result5);
    value3 = result7.sx;
    value4 = result7.sy;
    value5 = result2.left + result6.x + result7.ox;
    value6 = result2.top + result6.y + result7.oy;
  } else {
    let result6 = H9t(
      options,
      {
        width: result3,
        height: result4,
      },
      result5,
    );
    value3 = result6.sx;
    value4 = result6.sy;
    value5 = result2.left + result6.ox;
    value6 = result2.top + result6.oy;
  }
  let value8 = value2.children ?? [];
  if (Math.abs(value3 - 1) > 0.001 || Math.abs(value4 - 1) > 0.001)
    for (let value9 of value8) kxt(Oxt(value9), value3, value4);
  if (value5 !== 0 || value6 !== 0)
    for (let value9 of value8)
      (typeof value9.x == `number` && (value9.x = rE(value9.x + value5)),
        typeof value9.y == `number` && (value9.y = rE(value9.y + value6)));
  if ((jxt(Oxt(value2)), (value2.width = result.width), (value2.height = result.height), value7)) {
    let backgroundImage2 = arg1.style.backgroundImage;
    arg1.style.backgroundImage = M9t(backgroundImage2);
    try {
      let result6 = fE(arg1, arg2);
      result6 !== void 0 && (value2.fill = yE(result6, vE(arg1.style)));
    } finally {
      arg1.style.backgroundImage = backgroundImage2;
    }
  }
  nSt.has(arg1) && iSt(value2, arg1, arg2);
  C7t(value2, arg1, arg2);
  xE(value2, arg1, arg2);
  return {
    schema: value2,
    rect: arg1.rect,
    dom: arg1,
  };
}

function EE(arg1) {
  if (arg1.maskSrc)
    return !arg1.children.some(
      (item) => item.tag.toLowerCase() === `svg` && !!item.svgSource && O9t(item.svgSource),
    );
  if (arg1.tag.toLowerCase() === `svg`) return true;
  let result = arg1.tag.toLowerCase();
  if (result === `input` || result === `textarea`) return false;
  let backgroundImage = arg1.style.backgroundImage;
  return (
    !backgroundImage ||
    backgroundImage === `none` ||
    !backgroundImage.includes(`url(`) ||
    !((arg1.isTextLeaf && arg1.text && arg1.text.trim().length > 0) || arg1.children.length > 0)
  );
}

function j9t(arg1, arg2, arg3, arg4) {
  if (!(arg4?.stripUrlBackground === true || (arg2.svgSource && !EE(arg2)))) {
    bE(arg1, arg2, arg3);
    return;
  }
  let backgroundImage = arg2.style.backgroundImage;
  arg2.style.backgroundImage = M9t(backgroundImage);
  try {
    bE(arg1, arg2, arg3);
  } finally {
    arg2.style.backgroundImage = backgroundImage;
  }
}

function M9t(arg1) {
  if (!arg1 || arg1 === `none`) return `none`;
  let result = ke(arg1).map((item) => (item.includes(`url(`) ? `none` : item));
  return result.some((item) => item !== `none`) ? result.join(`, `) : `none`;
}

function N9t(arg1, arg2, arg3) {
  if (arg1.svgSource && !EE(arg1)) return;
  let backgroundImage = arg1.style.backgroundImage;
  if (!backgroundImage || backgroundImage === `none` || !backgroundImage.includes(`url(`)) return;
  let result = Ie(backgroundImage);
  if (!result || ze(result)) return;
  let result2 = Qn(arg1.style);
  if (result2.backgroundRepeat?.toLowerCase() !== `no-repeat`) return;
  let backgroundSize = result2.backgroundSize,
    result3 = P9t(backgroundSize);
  if (!result3) return;
  let result4 = U9t(result3, arg3, backgroundSize, result2.backgroundPosition);
  if (
    !(result4.width > 0) ||
    !(result4.height > 0) ||
    (result4.width >= arg3.width - 1 && result4.height >= arg3.height - 1)
  )
    return;
  let value = arg2.options.resolveImageUrl?.(result) ?? result;
  return {
    schema: {
      type: `rectangle`,
      id: ``,
      x: result4.x,
      y: result4.y,
      width: result4.width,
      height: result4.height,
      layoutPosition: `absolute`,
      fill: yE(
        {
          type: `image`,
          url: value,
          mode: `stretch`,
        },
        vE(arg1.style),
      ),
    },
    rect: {
      x: arg1.rect.x + result4.x,
      y: arg1.rect.y + result4.y,
      w: result4.width,
      h: result4.height,
    },
    dom: arg1,
  };
}

function P9t(arg1) {
  let result = (arg1 ?? ``).trim().toLowerCase().split(/\s+/);
  if (result.length < 2 || !result[0].endsWith(`px`) || !result[1].endsWith(`px`)) return;
  let result2 = sE(result[0]),
    result3 = sE(result[1]);
  if (!(result2 == null || result3 == null || result2 <= 0 || result3 <= 0))
    return {
      width: rE(result2),
      height: rE(result3),
    };
}

async function F9t(arg1, arg2, arg3) {
  if (!arg1.svgSource || EE(arg1) || !arg2.options.convertSvg) return;
  let svgSource = arg1.svgSource,
    result = V9t(svgSource);
  if (!result) return;
  let result2 = Qn(arg1.style),
    value = result2.backgroundSize ?? arg1.style.backgroundSize,
    value2 = result2.backgroundPosition ?? arg1.style.backgroundPosition,
    result3 = Xn(arg3, arg1.style, result);
  if (result3) {
    let result11 = lr(svgSource, result3);
    result11 &&
      ((svgSource = result11),
      (result = V9t(result11) ?? {
        width: result3.width,
        height: result3.height,
      }),
      (value = `${arg3.width}px ${arg3.height}px`),
      (value2 = `0px 0px`));
  }
  let value3 = await A9t(
    {
      tag: `svg`,
      rect: {
        x: 0,
        y: 0,
        w: result.width,
        h: result.height,
      },
      style: {
        color: arg1.style.color,
        opacity: arg1.style.opacity,
        filter: arg1.style.filter,
        backgroundImage: `none`,
        paddingTop: `0px`,
        paddingRight: `0px`,
        paddingBottom: `0px`,
        paddingLeft: `0px`,
        borderTopWidth: `0px`,
        borderRightWidth: `0px`,
        borderBottomWidth: `0px`,
        borderLeftWidth: `0px`,
      },
      children: [],
      svgSource,
    },
    arg2,
  );
  if (!value3) return;
  let result4 = U9t(result, arg3, value, value2),
    result5 = tSt(svgSource),
    result6 = H9t(result, result4, result5),
    { sx: sx2, sy: sy2 } = result6,
    value4 = result4.x + result6.ox,
    value5 = result4.y + result6.oy,
    value6 = value3.schema.type === `frame` ? (value3.schema.children ?? []) : [];
  if (Math.abs(sx2 - 1) > 0.001 || Math.abs(sy2 - 1) > 0.001)
    for (let value7 of value6) kxt(Oxt(value7), sx2, sy2);
  let result7 = rE(result.width * sx2),
    result8 = rE(result.height * sy2),
    result9 = rE(value4),
    result10 = rE(value5);
  value3.schema.width = result7;
  value3.schema.height = result8;
  value3.schema.x = result9;
  value3.schema.y = result10;
  delete value3.schema.name;
  delete value3.schema.metadata;
  value3.rect = {
    x: arg1.rect.x + result9,
    y: arg1.rect.y + result10,
    w: result7,
    h: result8,
  };
  return value3;
}

function I9t(arg1, arg2) {
  return R5t(arg1, arg2).map((item) => {
    let { x, y, width, height } = item.rect;
    return {
      built: {
        schema: {
          type: `rectangle`,
          id: ``,
          x: rE(x),
          y: rE(y),
          width: rE(width),
          height: rE(height),
          fill: yE(item.fill, vE(arg1.style)),
        },
        rect: {
          x: arg1.rect.x + x,
          y: arg1.rect.y + y,
          w: width,
          h: height,
        },
        dom: arg1,
      },
      index: item.index,
    };
  });
}

async function L9t(arg1, arg2, arg3) {
  let result = I9t(arg1, arg2),
    value = (await F9t(arg1, arg2, arg3)) ?? N9t(arg1, arg2, arg3);
  if (value) {
    let result3 = ke(arg1.style.backgroundImage ?? ``).findIndex((item) => item.includes(`url(`));
    result.push({
      built: value,
      index: result3,
    });
  }
  result.sort((left, right) => right.index - left.index);
  let result2 = result.map((item) => item.built);
  for (let value2 of result2) value2.schema.layoutPosition = `absolute`;
  return {
    nodes: result2,
    paintsUrl: value !== void 0,
  };
}

function R9t(arg1, arg2) {
  return arg1.nodes.some((item) => z9t(item, arg2));
}

function z9t(arg1, arg2) {
  let handleAction = (arg12) => (typeof arg12 == `number` ? arg12 : 0),
    descriptor = handleAction(arg1.schema.x),
    descriptor2 = handleAction(arg1.schema.y),
    descriptor3 = handleAction(arg1.schema.width),
    descriptor4 = handleAction(arg1.schema.height);
  return (
    descriptor < -0.5 ||
    descriptor2 < -0.5 ||
    descriptor + descriptor3 > arg2.width + 0.5 ||
    descriptor2 + descriptor4 > arg2.height + 0.5
  );
}

function B9t(arg1) {
  if (!arg1.svgSource) return;
  let backgroundImage = arg1.style.backgroundImage;
  if (!backgroundImage || backgroundImage === `none` || !backgroundImage.includes(`url(`)) return;
  let result = V9t(arg1.svgSource);
  if (!result) return;
  let options = {
    width: arg1.rect.w,
    height: arg1.rect.h,
  };
  if (options.width < 1 || options.height < 1) return;
  let result2 = Xn(options, arg1.style, result);
  if (!result2) return;
  let result3 = lr(arg1.svgSource, result2);
  result3 &&
    ((arg1.svgSource = result3),
    (arg1.style.backgroundSize = `${options.width}px ${options.height}px`),
    (arg1.style.backgroundPosition = `0px 0px`),
    (arg1.style.backgroundRepeat = `no-repeat`));
}

function V9t(arg1) {
  let value = arg1.match(/<svg\b[^>]*>/i)?.[0];
  if (!value) return;
  let handleAction = (arg12) => {
      let result = value.match(RegExp(`\\b${arg12}\\s*=\\s*["']([^"']+)["']`, `i`));
      if (!result) return;
      let result2 = Number.parseFloat(result[1]);
      return Number.isFinite(result2) && result2 > 0 ? result2 : void 0;
    },
    descriptor = handleAction(`width`),
    descriptor2 = handleAction(`height`);
  if (descriptor && descriptor2)
    return {
      width: descriptor,
      height: descriptor2,
    };
  let value2 = value.match(/\bviewBox\s*=\s*["']([^"']+)["']/i)?.[1];
  if (value2) {
    let result = value2
      .trim()
      .split(/[\s,]+/)
      .map(Number.parseFloat);
    if (
      result.length === 4 &&
      result.every((item) => Number.isFinite(item)) &&
      result[2] > 0 &&
      result[3] > 0
    )
      return {
        width: result[2],
        height: result[3],
      };
  }
}

function H9t(arg1, arg2, arg3) {
  let value = arg1.width > 0 ? arg2.width / arg1.width : 1,
    value2 = arg1.height > 0 ? arg2.height / arg1.height : 1,
    number = 0,
    number2 = 0;
  if (arg3 && Math.abs(value - value2) > 0.001) {
    let value3 = arg3.slice ? Math.max(value, value2) : Math.min(value, value2);
    number = (arg2.width - arg1.width * value3) * arg3.alignX;
    number2 = (arg2.height - arg1.height * value3) * arg3.alignY;
    value = value3;
    value2 = value3;
  }
  return {
    sx: value,
    sy: value2,
    ox: number,
    oy: number2,
  };
}

function U9t(arg1, arg2, arg3, arg4) {
  let result = W9t(arg1, arg2, arg3),
    result2 = G9t(result, arg2, arg4);
  return {
    x: result2.x,
    y: result2.y,
    width: result.width,
    height: result.height,
  };
}

function W9t(arg1, arg2, arg3) {
  let result = (arg3 ?? `auto`).trim().toLowerCase();
  if (result === `cover`) {
    let result3 = Math.max(arg2.width / arg1.width, arg2.height / arg1.height);
    return {
      width: rE(arg1.width * result3),
      height: rE(arg1.height * result3),
    };
  }
  if (result === `contain`) {
    let result3 = Math.min(arg2.width / arg1.width, arg2.height / arg1.height);
    return {
      width: rE(arg1.width * result3),
      height: rE(arg1.height * result3),
    };
  }
  let result2 = rr(result),
    handleAction = (arg12, arg22, arg32) => {
      if (!arg12 || arg12 === `auto`) return arg32;
      let result3 = ir(arg12, arg22);
      return result3 === void 0 ? arg32 : rE(result3);
    };
  if (result2.length === 1) {
    if (result2[0] === `auto`)
      return {
        width: arg1.width,
        height: arg1.height,
      };
    let result3 = handleAction(result2[0], arg2.width, arg1.width),
      value3 = arg1.width > 0 ? result3 / arg1.width : 1;
    return {
      width: result3,
      height: rE(arg1.height * value3),
    };
  }
  let value = !result2[0] || result2[0] === `auto`,
    value2 = !result2[1] || result2[1] === `auto`;
  if (value && value2)
    return {
      width: arg1.width,
      height: arg1.height,
    };
  if (!value && value2) {
    let result3 = handleAction(result2[0], arg2.width, arg1.width),
      value3 = arg1.width > 0 ? result3 / arg1.width : 1;
    return {
      width: result3,
      height: rE(arg1.height * value3),
    };
  }
  if (value && !value2) {
    let result3 = handleAction(result2[1], arg2.height, arg1.height),
      value3 = arg1.height > 0 ? result3 / arg1.height : 1;
    return {
      width: rE(arg1.width * value3),
      height: result3,
    };
  }
  return {
    width: handleAction(result2[0], arg2.width, arg1.width),
    height: handleAction(result2[1], arg2.height, arg1.height),
  };
}

function G9t(arg1, arg2, arg3) {
  let result = rr((arg3 ?? `0% 0%`).trim().toLowerCase()),
    handleAction = (arg12) => result[arg12] ?? result[0] ?? `0%`,
    handleAction2 = (arg12, arg22, arg32) =>
      arg12 === `left` || arg12 === `top`
        ? 0
        : rE(
            arg12 === `right` || arg12 === `bottom`
              ? arg22 - arg32
              : arg12 === `center`
                ? (arg22 - arg32) / 2
                : (ir(arg12, arg22 - arg32) ?? 0),
          );
  if (result.length === 1) {
    let value = handleAction(0);
    return value === `top` || value === `bottom`
      ? {
          x: rE((arg2.width - arg1.width) / 2),
          y: handleAction2(value, arg2.height, arg1.height),
        }
      : {
          x: handleAction2(value, arg2.width, arg1.width),
          y: rE((arg2.height - arg1.height) / 2),
        };
  }
  return {
    x: handleAction2(handleAction(0), arg2.width, arg1.width),
    y: handleAction2(handleAction(1), arg2.height, arg1.height),
  };
}

function K9t(arg1, arg2) {
  arg1.fill !== void 0 && (arg1.fill = eSt(arg1.fill, arg2));
  arg1.stroke !== void 0 && (arg1.stroke = eSt(arg1.stroke, arg2));
  for (let value of arg1.children ?? []) K9t(value, arg2);
}

function q9t(arg1) {
  return !arg1 || arg1 === `none`
    ? false
    : cr(arg1)?.includes(`invert`)
      ? true
      : /tableValues\s*=\s*(['"])1(?:\s+|,)0\1/i.test(arg1) && /feFunc[RGB]/i.test(arg1);
}

function J9t(arg1) {
  if (
    !arg1 ||
    arg1 === `none` ||
    (/tableValues\s*=\s*(['"])1(?:\s+|,)0\1/i.test(arg1) && /feFunc[RGB]/i.test(arg1))
  )
    return `none`;
  let result = sr(arg1)
    .filter((item) => item.name !== `invert`)
    .map((item) => item.raw);
  return result.length > 0 ? result.join(` `) : `none`;
}

function Y9t(arg1) {
  arg1.fill !== void 0 && (arg1.fill = X9t(arg1.fill));
  arg1.stroke !== void 0 && (arg1.stroke = X9t(arg1.stroke));
  for (let value of arg1.children ?? []) Y9t(value);
}

function X9t(arg1) {
  return Array.isArray(arg1) ? arg1.map(Z9t) : Z9t(arg1);
}

function Z9t(arg1) {
  return typeof arg1 == `string` ? (Q9t(arg1) ?? arg1) : arg1;
}

function Q9t(arg1) {
  let result = arg1.trim().match(/^#([0-9a-f]{6})([0-9a-f]{2})?$/i);
  if (!result) return;
  let result2 = Number.parseInt(result[1], 16),
    value = (result2 >> 16) & 255,
    value2 = (result2 >> 8) & 255,
    value3 = result2 & 255,
    result3 = Math.max(value, value2, value3),
    result4 = Math.min(value, value2, value3);
  if (!(result3 - result4 > 16)) {
    if (result3 <= 40) return `#ffffff${result[2] ?? ``}`;
    if (result4 >= 215) return `#000000${result[2] ?? ``}`;
  }
}

function $9t(arg1) {
  if (typeof arg1 != `string`) return 1;
  let result = arg1.match(/^#[0-9a-f]{6}([0-9a-f]{2})$/i);
  return result ? Number.parseInt(result[1], 16) / 255 : 1;
}

function eSt(arg1, arg2) {
  let value = $9t(arg1) * $9t(arg2),
    result = arg2.slice(0, 7);
  return value >= 1
    ? result
    : result +
        Math.round(value * 255)
          .toString(16)
          .padStart(2, `0`);
}

function tSt(arg1) {
  let value = arg1.match(/<svg\b[^>]*>/i)?.[0];
  if (!value || !/\bviewBox\s*=/i.test(value)) return;
  let [value3 = ``, value2] = (
    value.match(/\bpreserveAspectRatio\s*=\s*["']([^"']*)["']/i)?.[1]?.trim() ?? `xMidYMid meet`
  ).split(/\s+/);
  if (value3 === `none`) return;
  let handleAction = (arg12) => (arg12 === `Min` ? 0 : arg12 === `Max` ? 1 : 0.5),
    result = value3.match(/^x(Min|Mid|Max)Y(Min|Mid|Max)$/);
  return {
    alignX: handleAction(result?.[1]),
    alignY: handleAction(result?.[2]),
    slice: value2 === `slice`,
  };
}

var nSt = new WeakSet();
function rSt(arg1) {
  let value = arg1.style.clipPath?.match(/^polygon\((.*)\)$/i);
  if (!value) return;
  let { width, height } = gE(arg1),
    items = [];
  for (let value2 of ke(value[1])) {
    if (value2 === `nonzero` || value2 === `evenodd`) continue;
    let [value3, value4] = rr(value2),
      value5 = value3 ? ir(value3, width) : void 0,
      value6 = value4 ? ir(value4, height) : void 0;
    if (value5 === void 0 || value6 === void 0) return;
    items.push(`${rE(value5)} ${rE(value6)}`);
  }
  return items.length >= 3 ? `M${items.join(` L`)} Z` : void 0;
}

function iSt(arg1, arg2, arg3) {
  let result = fE(arg2, arg3),
    result2 = t7t(arg2.style),
    handleAction = (arg12) => {
      arg12.type === `path`
        ? (result !== void 0 && (arg12.fill = result), result2 !== void 0 && (arg12.effect = result2))
        : (arg12.type === `frame` || arg12.type === `group`) &&
          (arg12.children ?? []).forEach(handleAction);
    };
  (arg1.children ?? []).forEach(handleAction);
}

function aSt(arg1) {
  if (arg1.children.length > 0 || arg1.isTextLeaf || arg1.imageSrc || arg1.rasterize) return;
  let value = arg1.style.clipPath?.match(/path\(\s*(?:[a-z-]+\s*,\s*)?["']([^"']+)["']\s*\)/i),
    value2 = value?.[1] ?? rSt(arg1);
  if (value2) {
    let { width, height } = gE(arg1),
      value3 = dE(arg1.style.backgroundColor) ?? (value ? `currentColor` : `none`);
    nSt.add(arg1);
    return `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}"><path d="${value2}" fill="${value3}"/></svg>`;
  }
  return cSt(arg1) || dSt(arg1);
}

function oSt(arg1) {
  let backgroundImage = arg1.style.backgroundImage,
    value = backgroundImage ? Ie(backgroundImage) : void 0;
  if (!value?.startsWith(`data:image/svg+xml`)) return;
  let result = Re(value);
  if (result && !Y5t(result)) return result;
}

function sSt(arg1) {
  let maskSrc = arg1.maskSrc;
  if (!maskSrc?.startsWith(`data:image/svg+xml`)) return;
  let result = Re(maskSrc);
  if (result?.includes(`<svg`)) return result;
}

function cSt(arg1) {
  let style = arg1.style,
    backgroundImage = style.backgroundImage;
  if (
    !backgroundImage ||
    backgroundImage === `none` ||
    !backgroundImage.includes(`radial-gradient`) ||
    ke(backgroundImage).length !== 1 ||
    (style.backgroundRepeat ?? `repeat`).trim().toLowerCase() === `no-repeat`
  )
    return;
  let result = lSt(style.backgroundSize);
  if (!result) return;
  let result2 = backgroundImage.match(
    /radial-gradient\(\s*(?:circle(?:\s+at\s+[^,]+)?\s*,\s*)?(.+?)\s+([\d.]+)px\s*,\s*(?:transparent|rgba?\(\s*0\s*,\s*0\s*,\s*0\s*,\s*0\s*\))\s*0(?:px|%)?\s*\)/i,
  );
  if (!result2) return;
  let result3 = dE(result2[1].trim()),
    result4 = Number.parseFloat(result2[2]);
  if (!result3 || !(result4 > 0)) return;
  let { width, height } = gE(arg1);
  if (!(width > 0) || !(height > 0)) return;
  let result5 = uSt(style.backgroundPosition),
    items = [],
    number = 0;
  for (let y = result5.y; y < height + result.h && number < 64; y += result.h)
    for (let x = result5.x; x < width + result.w && number < 64; x += result.w) {
      let result6 = rE(x + result.w / 2),
        result7 = rE(y + result.h / 2);
      result6 < 0 ||
        result7 < 0 ||
        result6 > width ||
        result7 > height ||
        (items.push(`<circle cx="${result6}" cy="${result7}" r="${rE(result4)}" fill="${result3}"/>`),
        number++);
    }
  if (items.length !== 0)
    return `<svg xmlns="http://www.w3.org/2000/svg" width="${width}" height="${height}" viewBox="0 0 ${width} ${height}">${items.join(``)}</svg>`;
}

function lSt(arg1) {
  if (!arg1) return;
  let result = arg1.trim().toLowerCase();
  if (result === `auto` || result === `cover` || result === `contain` || result.includes(`%`)) return;
  let result2 = result.split(/\s+/),
    result3 = sE(result2[0]),
    value = result2.length > 1 ? sE(result2[1]) : result3;
  if (result3 != null && value != null && result3 > 0 && value > 0)
    return {
      w: result3,
      h: value,
    };
}

function uSt(arg1) {
  let result = (arg1 ?? `0% 0%`).trim().toLowerCase().split(/\s+/),
    handleAction = (arg12) =>
      !arg12 || arg12.endsWith(`%`) || arg12 === `left` || arg12 === `top` ? 0 : (sE(arg12) ?? 0);
  return {
    x: handleAction(result[0]),
    y: handleAction(result[1] ?? result[0]),
  };
}

function dSt(arg1) {
  let style = arg1.style,
    items = [`Top`, `Right`, `Bottom`, `Left`],
    result = items.map((item) =>
      (style[`border${item}Style`] ?? `none`) === `none` ? 0 : (sE(style[`border${item}Width`]) ?? 0),
    ),
    result2 = items.map((item, index) => (result[index] > 0 ? dE(style[`border${item}Color`]) : void 0)),
    result3 = result2.some((item) => item !== void 0),
    result4 = result.some((item, index) => item > 0 && result2[index] === void 0);
  if (!result3 || !result4) return;
  let [value, value2, value3, value4] = result,
    value5 = value4 + value2,
    value6 = value + value3;
  if (value5 <= 0 || value6 <= 0) return;
  let [value7, value8, value9, value10] = j5t(style),
    value11 = arg1.rect.w > 0 ? arg1.rect.w : (sE(style.width) ?? 0),
    value12 = arg1.rect.h > 0 ? arg1.rect.h : (sE(style.height) ?? 0),
    value13 = value11 - value5 - value10 - value8,
    value14 = value12 - value6 - value7 - value9;
  if (value13 > 1 || value14 > 1) return;
  let value15 = value4,
    value16 = value,
    value17 = value5 - value2,
    value18 = value6 - value3;
  return `<svg xmlns="http://www.w3.org/2000/svg" width="${value5}" height="${value6}" viewBox="0 0 ${value5} ${value6}">${[
    [
      [0, 0],
      [value5, 0],
      [value17, value16],
      [value15, value16],
    ],
    [
      [value5, 0],
      [value5, value6],
      [value17, value18],
      [value17, value16],
    ],
    [
      [value5, value6],
      [0, value6],
      [value15, value18],
      [value17, value18],
    ],
    [
      [0, 0],
      [value15, value16],
      [value15, value18],
      [0, value6],
    ],
  ]
    .flatMap((item, index) => {
      let value19 = result2[index];
      return value19
        ? [
            `<path d="M${item.map(([value20, value21]) => `${rE(value20)} ${rE(value21)}`).join(`L`)}Z" fill="${value19}"/>`,
          ]
        : [];
    })
    .join(``)}</svg>`;
}

var fSt = new Set([
  `system-ui`,
  `-apple-system`,
  `blinkmacsystemfont`,
  `sans-serif`,
  `serif`,
  `monospace`,
  `cursive`,
  `fantasy`,
  `emoji`,
  `math`,
  `fangsong`,
  `ui-sans-serif`,
  `ui-serif`,
  `ui-monospace`,
  `ui-rounded`,
  `inherit`,
  `initial`,
]);
var pSt = new Set([
  `apple color emoji`,
  `segoe ui emoji`,
  `segoe ui symbol`,
  `noto color emoji`,
  `noto emoji`,
  `android emoji`,
  `emojisymbols`,
  `emoji one`,
  `twemoji mozilla`,
]);
function mSt(arg1) {
  if (!arg1) return [];
  let items = [];
  for (let value of arg1.split(`,`)) {
    let result = value.trim().replace(/^["']|["']$/g, ``);
    if (!result) continue;
    let result2 = result.toLowerCase();
    fSt.has(result2) || pSt.has(result2) || items.push(result);
  }
  return items;
}

function DE(arg1) {
  if (!arg1 || arg1 === `normal`) return 400;
  if (arg1 === `bold`) return 700;
  let result = Number.parseInt(arg1, 10);
  return Number.isFinite(result) ? result : 400;
}

function hSt(arg1, arg2) {
  let result = mSt(arg1.fontFamily),
    value = result[0] ?? `Inter`;
  if (!arg2) return value;
  let result2 = DE(arg1.fontWeight),
    value2 = arg1.fontStyle === `italic` || arg1.fontStyle === `oblique`;
  for (let value3 of result) {
    let result3 = arg2(value3, result2, value2);
    if (result3) return result3;
  }
  return value;
}

function gSt(arg1) {
  if (!arg1) return;
  let result = arg1.trim().split(/\s+/);
  if (result.length === 2) {
    let result3 = DE(result[0]),
      result4 = DE(result[1]);
    return result3 === result4 ? result3 : [result3, result4];
  }
  let result2 = DE(arg1);
  return result2 === 400 ? void 0 : result2;
}

function _St(arg1) {
  let items = [];
  for (let value of arg1) {
    let result = Xe(value.src);
    result &&
      items.push({
        family: value.family,
        url: result.url,
        weight: gSt(value.weight),
        italic: value.style === `italic` || value.style === `oblique`,
        ext: Je(result) ?? `woff2`,
      });
  }
  return items;
}

function vSt(arg1, arg2) {
  let style = arg1.style;
  if (N5t(style)) {
    let result = fE(arg1, arg2);
    if (result !== void 0) return result;
  }
  return dE(style.color) ?? `#000000`;
}

function ySt(arg1, arg2) {
  let style = arg1.style,
    value = sE(style.lineHeight) ?? arg2 * 1.2,
    value2 = style.whiteSpace === `nowrap` || style.whiteSpace === `pre`,
    value3 = (arg1.text?.match(/\n/g)?.length ?? 0) + 1,
    result = lE(style),
    result2 = gE(arg1),
    result3 = sE(style.height),
    value4 = arg1.textRect?.h ?? (result3 == null ? result2.height - result : result3 - result),
    value5 = arg1.textRect ? Math.min(value, arg2 * 1.2) : value,
    value6 = value * (value3 - 1) + value5;
  return {
    softWrapped: !value2 && value4 > value6 + value * 0.6,
    boxTallerThanText: result2.height > value * value3 * 1.3,
    explicitLines: value3,
  };
}

function bSt(arg1, arg2) {
  switch (arg2) {
    case `uppercase`:
      return arg1.toLocaleUpperCase();
    case `lowercase`:
      return arg1.toLocaleLowerCase();
    default:
      return arg1;
  }
}

function xSt(arg1) {
  return !arg1.trim() ||
    arg1.includes(`
`)
    ? arg1
    : arg1
        .replace(/^ +/, (arg12) => `\xA0`.repeat(arg12.length))
        .replace(/ +$/, (arg12) => `\xA0`.repeat(arg12.length));
}

function OE(arg1, arg2, value = {}) {
  let style = arg1.style,
    result = rE(sE(style.fontSize) ?? 16),
    options = {
      type: `text`,
      id: ``,
      content: xSt(bSt(arg1.text ?? ``, style.textTransform)),
      fill: vSt(arg1, arg2),
      fontFamily: hSt(style, arg2.options.fontResolver),
      fontSize: result,
    };
  arg1.href && (options.href = arg1.href);
  let result2 = (style.fontWeight ?? ``).trim();
  result2 &&
    result2 !== `400` &&
    result2 !== `normal` &&
    (options.fontWeight = result2 === `bold` ? `700` : result2);
  (style.fontStyle === `italic` || style.fontStyle === `oblique`) && (options.fontStyle = `italic`);
  let result3 = sE(style.letterSpacing);
  result3 && (options.letterSpacing = rE(result3));
  let value2 = style.textDecoration ?? ``;
  value2.includes(`underline`) && (options.underline = true);
  value2.includes(`line-through`) && (options.strikethrough = true);
  let result4 = sE(style.lineHeight);
  result4 && result > 0 && (options.lineHeight = rE(result4 / result));
  (style.textAlign === `center` || style.textAlign === `right` || style.textAlign === `justify`) &&
    (options.textAlign = style.textAlign);
  let result5 = cE(style),
    result6 = lE(style),
    result7 = sE(style.width),
    result8 = sE(style.height),
    result9 = gE(arg1),
    result10 = mE(style),
    result11 = ySt(arg1, result),
    explicitLines = result11.explicitLines,
    value3 = !result10 && result11.softWrapped,
    value4 = !result10 && result11.boxTallerThanText,
    result12 = CSt(style);
  if (result4 == null && !value3 && arg1.textRect && result > 0) {
    let value5 =
      result10 && (arg1.style.textOrientation ?? `mixed`) !== `upright`
        ? arg1.textRect.w
        : arg1.textRect.h;
    value5 >= result * 0.8 * explicitLines && (options.lineHeight = rE(value5 / explicitLines / result));
  }
  let result13 = l7t(style.textShadow);
  if ((result13 !== void 0 && (options.effect = result13), value.wrapped))
    return (
      value3
        ? ((options.textGrowth = `fixed-width`),
          (options.width = rE(Math.max(1, result9.width - result5))))
        : (options.textGrowth = `auto`),
      options
    );
  if (value3)
    result12
      ? ((options.textGrowth = `fixed-width-height`),
        (options.width = rE(Math.max(1, result9.width - result5))),
        (options.height = rE(Math.max(1, result9.height - result6))),
        result12 !== `top` && (options.textAlignVertical = result12))
      : result8 == null
        ? ((options.textGrowth = `fixed-width`),
          (options.width = rE(Math.max(1, (result7 ?? result9.width) - result5))))
        : ((options.textGrowth = `fixed-width-height`),
          (options.width = rE(Math.max(1, (result7 ?? result9.width) - result5))),
          (options.height = rE(Math.max(1, result8 - result6))));
  else if (value4) options.textGrowth = `auto`;
  else {
    let value5 =
      options.textAlign === `center` || options.textAlign === `right` ? options.textAlign : SSt(style);
    value5 && arg1.textRect && result9.width - result5 - arg1.textRect.w > 2
      ? ((options.textGrowth = `fixed-width`),
        (options.width = rE(Math.max(1, result9.width - result5))),
        (options.textAlign = value5))
      : (options.textGrowth = `auto`);
  }
  C7t(options, arg1, arg2);
  return options;
}

function SSt(arg1) {
  if ((arg1.flexDirection ?? `row`) !== `row`) return;
  let result = aE(arg1, `horizontal`);
  if (result === `center`) return `center`;
  if (result === `flex-end` || result === `end`) return `right`;
}

function CSt(arg1) {
  if ((arg1.flexDirection ?? `row`) !== `column`) return;
  let result = aE(arg1, `vertical`);
  if (result !== void 0)
    return result === `center` ? `middle` : result === `flex-end` || result === `end` ? `bottom` : `top`;
}

var wSt = new Set([
  `checkbox`,
  `radio`,
  `hidden`,
  `range`,
  `color`,
  `file`,
  `image`,
  `button`,
  `submit`,
  `reset`,
]);
function TSt(arg1) {
  let result = arg1.tag.toLowerCase();
  if (result === `textarea`) return true;
  if (result !== `input`) return false;
  let result2 = (arg1.inputType ?? `text`).toLowerCase();
  return !wSt.has(result2);
}

async function ESt(arg1, arg2) {
  let result = gE(arg1),
    result2 = MSt(arg1.style),
    value = arg1.tag.toLowerCase() === `textarea` ? FSt(arg1) : `center`,
    result3 = PSt(arg1),
    options = {
      type: `frame`,
      id: ``,
    },
    value2 = await L9t(arg1, arg2, result);
  j9t(options, arg1, arg2, {
    stripUrlBackground: value2.paintsUrl,
  });
  xE(options, arg1, arg2);
  options.width = result.width;
  options.height = result.height;
  options.layout = `vertical`;
  result2 !== void 0 && (options.padding = result2);
  value !== `start` && (options.justifyContent = value);
  result3 !== `start` && (options.alignItems = result3);
  (_E(arg1.style) || R9t(value2, result)) && (options.clip = true);
  let result4 = value2.nodes.map((item) => item.schema);
  if (arg1.text?.trim()) {
    result4.push(
      OE(arg1, arg2, {
        wrapped: true,
      }),
    );
    options.children = result4;
    let result5 = uE(result2);
    n9t(options, arg1, result5[1] + result5[3], result5[0] + result5[2], arg2);
  } else options.children = result4;
  return {
    schema: options,
    rect: arg1.rect,
    dom: arg1,
  };
}

function DSt(arg1, arg2) {
  let style = arg1.style;
  if (
    (!N5t(style) && (fE(arg1, arg2) !== void 0 || R5t(arg1, arg2).length > 0)) ||
    e7t(style) !== void 0 ||
    (style.boxShadow && style.boxShadow !== `none`) ||
    j5t(style).some((item) => rE(item) > 0) ||
    (OSt(arg1) && !mE(arg1.style))
  )
    return true;
  let options = {
    type: `rectangle`,
    id: ``,
  };
  Z5t(options, arg1, arg2);
  return options.stroke !== void 0;
}

function OSt(arg1) {
  let result = ySt(arg1, sE(arg1.style.fontSize) ?? 16);
  return !result.softWrapped && result.boxTallerThanText;
}

function kSt(arg1) {
  if (arg1.textRect === void 0 || !_E(arg1.style)) return false;
  let result = cE(arg1.style),
    result2 = lE(arg1.style);
  return arg1.textRect.w > arg1.rect.w - result + 2 || arg1.textRect.h > arg1.rect.h - result2 + 2;
}

async function ASt(arg1, arg2, arg3) {
  let result = gE(arg1),
    result2 = jSt(arg1.style),
    result3 = FSt(arg1),
    result4 = PSt(arg1),
    handleAction = () => {
      let result8 = OE(arg1, arg2, {
          wrapped: true,
        }),
        options3 = {
          type: `frame`,
          id: ``,
        };
      options3.width = result.width;
      options3.height = result.height;
      result2 !== void 0 && (options3.padding = result2);
      options3.layout = `vertical`;
      result3 !== `start` && (options3.justifyContent = result3);
      result4 !== `start` && (options3.alignItems = result4);
      options3.children = [result8];
      return options3;
    },
    options = {
      type: `frame`,
      id: ``,
    },
    value = await L9t(arg1, arg2, result);
  if (
    (j9t(options, arg1, arg2, {
      stripUrlBackground: value.paintsUrl,
    }),
    xE(options, arg1, arg2),
    (options.width = result.width),
    (options.height = result.height),
    ((arg1.textRect ? kSt(arg1) : _E(arg1.style)) || R9t(value, result)) && (options.clip = true),
    arg1.children.length === 0 && value.nodes.length === 0)
  )
    return (
      (options.layout = `vertical`),
      result2 !== void 0 && (options.padding = result2),
      result3 !== `start` && (options.justifyContent = result3),
      result4 !== `start` && (options.alignItems = result4),
      (options.children = [
        OE(arg1, arg2, {
          wrapped: true,
        }),
      ]),
      n9t(options, arg1, cE(arg1.style), lE(arg1.style), arg2),
      {
        schema: options,
        rect: arg1.rect,
        dom: arg1,
      }
    );
  let result5 = (await Promise.all(arg1.children.map((item) => arg3(item, arg2)))).filter(
      (item) => item !== void 0,
    ),
    result6 = result5.filter((item) => item.dom.tag === `::before`),
    result7 = result5.filter((item) => item.dom.tag === `::after`),
    options2 = {
      schema: handleAction(),
      rect: arg1.rect,
      dom: arg1,
    };
  options2.schema.x = 0;
  options2.schema.y = 0;
  let items = [...value.nodes, ...result6, options2, ...result7];
  options.layout = `none`;
  E9t(items);
  E7t(
    arg1,
    result,
    items.filter((item) => !value.nodes.includes(item) && item !== options2),
  );
  options.children = items.map((item) => item.schema);
  return {
    schema: options,
    rect: arg1.rect,
    dom: arg1,
  };
}

function jSt(arg1) {
  let [value, value2, value3, value4] = j5t(arg1).map(rE);
  if (value !== 0 || value2 !== 0 || value3 !== 0 || value4 !== 0)
    return value === value2 && value2 === value3 && value3 === value4
      ? value
      : [value, value2, value3, value4];
}

function MSt(arg1) {
  let result = rE(sE(arg1.textIndent) ?? 0);
  if (result === 0) return jSt(arg1);
  let result2 = uE(jSt(arg1));
  result2[3] = Math.max(0, rE(result2[3] + result));
  return SE(result2);
}

function NSt(arg1) {
  let result = aE(arg1, `vertical`);
  if (result !== void 0)
    return result === `center` ? `center` : result === `flex-end` || result === `end` ? `end` : `start`;
  let value = sE(arg1.paddingTop) ?? 0,
    value2 = sE(arg1.paddingBottom) ?? 0;
  return value <= value2 - 1 ? `start` : value2 <= value - 1 ? `end` : `center`;
}

function PSt(arg1) {
  let result = LSt(arg1.style);
  if (result === `start` || arg1.textRect === void 0 || ISt(arg1)) return result;
  let result2 = cE(arg1.style);
  return arg1.rect.w - result2 - arg1.textRect.w <= 2 ? `start` : result;
}

function FSt(arg1) {
  let result = NSt(arg1.style),
    textRect = arg1.textRect,
    value = sE(arg1.style.paddingTop) ?? 0,
    value2 = sE(arg1.style.paddingBottom) ?? 0,
    value3 = textRect ? arg1.rect.h - value - value2 - textRect.h : void 0;
  if (value3 !== void 0 && value3 < -2) return `start`;
  if (ISt(arg1)) return result === `end` ? `end` : `center`;
  if (textRect === void 0 || value3 === void 0) return result;
  let value4 = textRect.y - (arg1.rect.y + value);
  return Math.abs(value4 - value3 / 2) <= 2
    ? `center`
    : Math.abs(value4 - value3) <= 2
      ? `end`
      : value4 <= 2
        ? `start`
        : result;
}

function ISt(arg1) {
  let result = arg1.tag.toLowerCase();
  if (result === `button`) return true;
  if (result !== `input`) return false;
  let result2 = (arg1.inputType ?? `text`).toLowerCase();
  return result2 === `button` || result2 === `submit` || result2 === `reset`;
}

function LSt(arg1) {
  let result = aE(arg1, `horizontal`);
  if (result !== void 0) {
    if (result === `center`) return `center`;
    if (result === `flex-end` || result === `end`) return `end`;
    if (result === `flex-start` || result === `start`) return `start`;
  }
  let textAlign = arg1.textAlign;
  return textAlign === `center`
    ? `center`
    : textAlign === `right` || textAlign === `end`
      ? `end`
      : `start`;
}

var RSt = [`backgroundColor`, `borderColor`, `color`];
var zSt = /(?<![\w-])(?:rgba?|hsla?|color|oklch|oklab|lch|lab)\([^()]*\)/gi;
function BSt(arg1) {
  return arg1.replace(zSt, (arg12) => KT(arg12) ?? arg12);
}

function VSt(arg1) {
  let options = {
    ...arg1,
  };
  for (let value of RSt) {
    let value2 = options[value];
    if (value2 === void 0) continue;
    let result = dE(value2);
    result ? (options[value] = result) : delete options[value];
  }
  options.backgroundImage &&= BSt(options.backgroundImage);
  return Object.keys(options).length > 0 ? options : void 0;
}

function HSt(arg1) {
  return arg1.styles
    ? {
        ...arg1,
        styles: VSt(arg1.styles),
      }
    : arg1;
}

async function USt(arg1, arg2) {
  let items = [],
    options = {
      url: arg1.url,
      options: arg2,
      warnings: items,
      tolerance: arg2.tolerancePx ?? 1,
      warn: (arg12) => {
        items.includes(arg12) || items.push(arg12);
      },
    };
  WSt(arg1.root);
  XSt(arg1.root, options.tolerance);
  let result = qSt(JSt(arg1.root)),
    value = await iCt(result, options);
  if (!value)
    return {
      nodes: [],
      warnings: options.warnings,
    };
  if (value.schema.type !== `frame`)
    return (
      value.schema.name || (value.schema.name = FCt(arg1.url)),
      ICt(value.schema, new Set()),
      {
        nodes: [value.schema],
        warnings: options.warnings,
        rootRect: value.rect,
      }
    );
  let schema = value.schema;
  if (((schema.clip = true), schema.fill === void 0 && arg1.pageBackground)) {
    let result2 = dE(arg1.pageBackground);
    result2 && (schema.fill = result2);
  }
  schema.width = Q7t(schema.width);
  schema.height = Q7t(schema.height);
  let rect = value.rect;
  (arg1.root.tag.toLowerCase() === `body` || arg1.root.tag.toLowerCase() === `html`) &&
    (YSt(value, options),
    ZSt(value, options),
    (rect = nCt(value, options)),
    typeof schema.height == `number` &&
      ((schema.height = rE(arg1.documentHeight ?? Math.max(schema.height, eCt(schema)))),
      arg1.documentHeight !== void 0 &&
        (rect = {
          ...rect,
          h: schema.height,
        })),
    (schema.name === `body` || schema.name === `html` || result !== arg1.root) &&
      (schema.name = FCt(arg1.url)));
  schema.name ||= FCt(arg1.url);
  ICt(schema, new Set());
  return {
    nodes: [schema],
    warnings: options.warnings,
    rootRect: rect,
  };
}

function WSt(arg1) {
  let styleScale = arg1.styleScale;
  styleScale !== void 0 &&
    styleScale > 0 &&
    (KSt(arg1.style, styleScale),
    (arg1.box &&= {
      w: rE(arg1.box.w * styleScale),
      h: rE(arg1.box.h * styleScale),
    }));
  for (let value of arg1.children ?? []) WSt(value);
}

var GSt = /(-?\d*\.?\d+)px/g;
function KSt(arg1, arg2) {
  for (let value of Object.keys(arg1)) {
    let value2 = arg1[value];
    value !== `fontFamily` &&
      value2.includes(`px`) &&
      !value2.includes(`url(`) &&
      (arg1[value] = value2.replace(GSt, (arg12, arg22) => `${rE(Number(arg22) * arg2)}px`));
  }
}

function qSt(arg1) {
  if (
    arg1.tag !== `body` ||
    arg1.children.length !== 1 ||
    arg1.imageSrc ||
    arg1.svgSource ||
    arg1.rasterize ||
    !MCt(arg1.children[0])
  )
    return arg1;
  let style = arg1.style;
  if (
    dE(style.backgroundColor) ||
    (style.backgroundImage && style.backgroundImage !== `none`) ||
    (style.boxShadow && style.boxShadow !== `none`)
  )
    return arg1;
  for (let value of [`Top`, `Right`, `Bottom`, `Left`])
    if (
      (style[`border${value}Style`] ?? `none`) !== `none` &&
      (sE(style[`border${value}Width`]) ?? 0) > 0
    )
      return arg1;
  return arg1.children[0];
}

function JSt(arg1) {
  if (arg1.tag.toLowerCase() !== `html`) return arg1;
  let result = arg1.children.find((item) => item.tag.toLowerCase() === `body`);
  return result && MCt(result) ? result : arg1;
}

function YSt(arg1, arg2) {
  let schema = arg1.schema;
  if (schema.type !== `frame`) return;
  let result = rE(arg1.rect.y);
  if (result <= arg2.tolerance) return;
  let result2 = QSt(arg1.dom);
  if (!result2 || rE(result2.y - arg1.rect.y) > arg2.tolerance) return;
  let result3 = uE(schema.padding);
  result3[0] >= result - arg2.tolerance || ((result3[0] = result), (schema.padding = SE(result3)));
}

function XSt(arg1, arg2) {
  for (let value2 of arg1.children) XSt(value2, arg2);
  let style = arg1.style,
    items = [style.paddingLeft, style.paddingRight, style.borderLeftWidth, style.borderRightWidth];
  if (PCt(arg1) || _E(style) || items.some((item) => (sE(item) ?? 0) > 0)) return;
  let value = arg1.rect.x + arg1.rect.w,
    result = arg1.children.find((item) => {
      let value2 = arg1.rect.x - item.rect.x,
        value3 = item.rect.x + item.rect.w - value;
      return (
        !oE(item.style.position) &&
        (sE(item.style.marginLeft) ?? 0) < 0 &&
        (sE(item.style.marginRight) ?? 0) < 0 &&
        value2 > arg2 &&
        Math.abs(value2 - value3) <= arg2
      );
    });
  result &&
    (arg1.rect = {
      ...arg1.rect,
      x: result.rect.x,
      w: result.rect.w,
    });
}

function ZSt(arg1, arg2) {
  let schema = arg1.schema,
    result = QSt(arg1.dom);
  if (!result || typeof schema.width != `number` || typeof schema.height != `number`) return;
  let result2 = rE(result.y + result.h - arg1.rect.y);
  result2 <= schema.height + arg2.tolerance ||
    ((schema.height = result2),
    (arg1.rect = {
      ...arg1.rect,
      h: result2,
    }));
}

function QSt(arg1) {
  if (arg1.children.length === 0) return;
  let value = 1 / 0,
    value2 = 1 / 0,
    value3 = -1 / 0,
    value4 = -1 / 0,
    handleAction = (arg12, arg2) => {
      let rect = arg12.rect,
        value5 = arg2 ? $St(rect, arg2) : rect;
      value5 &&
        ((value = Math.min(value, value5.x)),
        (value2 = Math.min(value2, value5.y)),
        (value3 = Math.max(value3, value5.x + value5.w)),
        (value4 = Math.max(value4, value5.y + value5.h)));
      let value6 = arg2;
      arg12 !== arg1 && _E(arg12.style) && (value6 = (arg2 ? $St(rect, arg2) : rect) ?? arg2);
      for (let value7 of arg12.children) handleAction(value7, value6);
    };
  for (let value5 of arg1.children) handleAction(value5, void 0);
  if (Number.isFinite(value))
    return {
      x: value,
      y: value2,
      w: value3 - value,
      h: value4 - value2,
    };
}

function $St(arg1, arg2) {
  let result = Math.max(arg1.x, arg2.x),
    result2 = Math.max(arg1.y, arg2.y),
    result3 = Math.min(arg1.x + arg1.w, arg2.x + arg2.w),
    result4 = Math.min(arg1.y + arg1.h, arg2.y + arg2.h),
    value = result3 - result,
    value2 = result4 - result2;
  if (!(value <= 0 || value2 <= 0))
    return {
      x: result,
      y: result2,
      w: value,
      h: value2,
    };
}

function eCt(arg1) {
  let value = arg1.children ?? [];
  if (value.length === 0) return tCt(arg1);
  let number = 0,
    number2 = 0,
    number3 = 0;
  if (arg1.type === `frame`) {
    let result = uE(arg1.padding);
    number = result[0];
    number2 = result[2];
    number3 = typeof arg1.gap == `number` ? arg1.gap : 0;
  }
  let value2 = arg1.type === `frame` && arg1.layout === `vertical`,
    value3 = arg1.type === `group` || (arg1.type === `frame` && arg1.layout === `none`),
    number4 = 0,
    number5 = 0,
    number6 = 0;
  for (let value4 of value) {
    let result = tCt(value4);
    if (value3 || value4.layoutPosition === `absolute`) {
      let value5 = typeof value4.y == `number` ? value4.y : 0;
      number6 = Math.max(number6, value5 + result);
    } else (number5++, (number4 = value2 ? number4 + result : Math.max(number4, result)));
  }
  value2 && number5 > 1 && (number4 += number3 * (number5 - 1));
  return Math.max(number + number4 + number2, number6);
}

function tCt(arg1) {
  let height = arg1.height;
  if (typeof height == `number` && Number.isFinite(height)) return height;
  if (typeof height == `string`) {
    let result = height.match(/\((-?[\d.]+)\)/);
    if (result) return Number.parseFloat(result[1]);
  }
  if (arg1.type === `text`) {
    let value = typeof arg1.fontSize == `number` ? arg1.fontSize : 14,
      lineHeight = arg1.lineHeight;
    return typeof lineHeight == `number`
      ? lineHeight < 10
        ? value * lineHeight
        : lineHeight
      : value * 1.2;
  }
  return arg1.type === `frame` || arg1.type === `group` ? eCt(arg1) : 0;
}

function nCt(arg1, arg2) {
  let schema = arg1.schema;
  if (schema.type !== `frame`) return arg1.rect;
  let result = QSt(arg1.dom);
  if (
    !result ||
    typeof schema.width != `number` ||
    typeof schema.height != `number` ||
    Math.abs(schema.width - arg1.rect.w) > arg2.tolerance ||
    Math.abs(schema.height - arg1.rect.h) > arg2.tolerance
  )
    return arg1.rect;
  let style = arg1.dom.style;
  if (
    (style.backgroundImage && style.backgroundImage !== `none`) ||
    (style.boxShadow && style.boxShadow !== `none`)
  )
    return arg1.rect;
  for (let value of [`Top`, `Right`, `Bottom`, `Left`])
    if (
      (style[`border${value}Style`] ?? `none`) !== `none` &&
      (sE(style[`border${value}Width`]) ?? 0) > 0
    )
      return arg1.rect;
  let handleAction = (arg12) => Math.max(0, sE(style[arg12]) ?? 0),
    result2 = uE(schema.padding),
    result3 = Math.max(handleAction(`paddingTop`), result2[0]),
    options = {
      top: rE(result.y - arg1.rect.y - result3),
      right: rE(arg1.rect.x + arg1.rect.w - (result.x + result.w) - handleAction(`paddingRight`)),
      bottom: rE(arg1.rect.y + arg1.rect.h - (result.y + result.h) - handleAction(`paddingBottom`)),
      left: rE(result.x - arg1.rect.x - handleAction(`paddingLeft`)),
    };
  if (
    ((options.top = Math.max(0, options.top)),
    (options.right = Math.max(0, options.right)),
    (options.bottom = Math.max(0, options.bottom)),
    (options.left = Math.max(0, options.left)),
    Object.values(options).every((item) => item <= arg2.tolerance))
  )
    return arg1.rect;
  if (schema.layout === `none`)
    for (let value of schema.children ?? [])
      (typeof value.x == `number` && (value.x = rE(value.x - options.left)),
        typeof value.y == `number` && (value.y = rE(value.y - options.top)));
  else {
    let result6 = uE(schema.padding);
    result6[0] = Math.max(0, rE(result6[0] - options.top));
    result6[1] = Math.max(0, rE(result6[1] - options.right));
    result6[2] = Math.max(0, rE(result6[2] - options.bottom));
    result6[3] = Math.max(0, rE(result6[3] - options.left));
    result6.some((item) => item !== 0) ? (schema.padding = SE(result6)) : delete schema.padding;
  }
  let result4 = rE(schema.width - options.left - options.right),
    result5 = rE(schema.height - options.top - options.bottom);
  schema.width = result4;
  schema.height = result5;
  return {
    x: arg1.rect.x + options.left,
    y: arg1.rect.y + options.top,
    w: result4,
    h: result5,
  };
}

function rCt(arg1, arg2, value = false) {
  return TSt(arg1)
    ? `form-control`
    : !value && arg1.svgSource && arg2.options.convertSvg && EE(arg1)
      ? `svg`
      : arg1.imageSrc
        ? `image`
        : arg1.rasterize
          ? `placeholder`
          : arg1.isTextLeaf && arg1.text && arg1.text.trim().length > 0
            ? arg1.children.length > 0 || DSt(arg1, arg2) || kSt(arg1) || (arg1.svgSource && !EE(arg1))
              ? `wrapped-text`
              : `text-leaf`
            : `container`;
}

async function iCt(arg1, arg2) {
  if (MCt(arg1)) {
    if ((F5t(arg1), yCt(arg1), !arg1.svgSource && arg2.options.convertSvg)) {
      let value = oSt(arg1) ?? sSt(arg1) ?? aSt(arg1);
      value && (arg1.svgSource = value);
    }
    if (
      (arg1.svgSource && !O9t(arg1.svgSource) && delete arg1.svgSource,
      arg1.tag.toLowerCase() !== `svg` ||
        arg1.svgSource ||
        arg1.imageSrc ||
        (!arg1.rasterize && arg1.children.length !== 0))
    )
      return (arg1.svgSource && arg2.options.convertSvg && B9t(arg1), aCt(arg1, arg2, rCt(arg1, arg2)));
  }
}

async function aCt(arg1, arg2, arg3) {
  switch (arg3) {
    case `svg`:
      return (await A9t(arg1, arg2)) || aCt(arg1, arg2, rCt(arg1, arg2, true));
    case `image`: {
      let result = b9t(arg1, arg2);
      return result
        ? (xE(result, arg1, arg2),
          {
            schema: result,
            rect: arg1.rect,
            dom: arg1,
          })
        : aCt(arg1, arg2, `placeholder`);
    }
    case `placeholder`: {
      let result = y9t(arg1, arg2);
      xE(result, arg1, arg2);
      return {
        schema: result,
        rect: arg1.rect,
        dom: arg1,
      };
    }
    case `form-control`:
      return ESt(arg1, arg2);
    case `wrapped-text`:
      return ASt(arg1, arg2, iCt);
    case `text-leaf`: {
      let result = OE(arg1, arg2);
      xE(result, arg1, arg2);
      return {
        schema: result,
        rect: arg1.rect,
        dom: arg1,
      };
    }
    case `container`:
      return lCt(arg1, arg2);
    default:
      return arg3;
  }
}

function oCt(arg1, arg2, arg3) {
  let options = {
    type: cCt(arg1, arg3.width, arg3.height) ? `ellipse` : `rectangle`,
    id: ``,
  };
  bE(options, arg1, arg2);
  xE(options, arg1, arg2);
  options.width = arg3.width;
  options.height = arg3.height;
  sCt(options);
  return options;
}

function sCt(arg1) {
  let { fill, opacity } = arg1;
  if (
    typeof opacity != `number` ||
    opacity >= 1 ||
    typeof fill != `object` ||
    Array.isArray(fill) ||
    fill.type !== `image` ||
    fill.blendMode === void 0 ||
    arg1.stroke !== void 0 ||
    arg1.effect !== void 0
  )
    return;
  let value = typeof fill.opacity == `number` ? fill.opacity : 1;
  arg1.fill = {
    ...fill,
    opacity: rE(value * opacity),
  };
  delete arg1.opacity;
}

function cCt(arg1, arg2, arg3) {
  if (Math.abs(arg2 - arg3) > 2) return false;
  let result = Math.min(arg2, arg3);
  for (let value of [
    `borderTopLeftRadius`,
    `borderTopRightRadius`,
    `borderBottomRightRadius`,
    `borderBottomLeftRadius`,
  ]) {
    let value2 = arg1.style[value];
    if (!value2) continue;
    let result2 = value2.match(/^([\d.]+)%$/);
    if (result2 && Number.parseFloat(result2[1]) >= 50) return true;
    let result3 = sE(value2.split(` `)[0]);
    if (result3 != null && result3 >= result / 2 - 1) return true;
  }
  return false;
}

async function lCt(arg1, arg2) {
  let result = (await Promise.all(arg1.children.map((item) => iCt(item, arg2)))).filter(
    (item) => item !== void 0,
  );
  if (result.length === 0) {
    if (NCt(arg1)) return;
    if (R5t(arg1, arg2).length === 0)
      return {
        schema: oCt(arg1, arg2, gE(arg1)),
        rect: arg1.rect,
        dom: arg1,
      };
  }
  let result2 = gE(arg1),
    value = await L9t(arg1, arg2, result2),
    options = {
      type: `frame`,
      id: ``,
    };
  if (
    (j9t(options, arg1, arg2, {
      stripUrlBackground: value.paintsUrl,
    }),
    (_E(arg1.style) || R9t(value, result2)) && (options.clip = true),
    xE(options, arg1, arg2),
    result.length === 1 && value.nodes.length === 0)
  ) {
    let result3 = pCt(options, arg1, result[0], arg2);
    if (result3) return result3;
  }
  let value2 = result.length > 0 ? SCt(arg1, result) : arg1.rect,
    value3 =
      !xCt(arg1) &&
      arg1.children.length > result.length &&
      (value2.x > arg1.rect.x + arg2.tolerance || value2.y > arg1.rect.y + arg2.tolerance),
    value4 = xCt(arg1) ? value2 : arg1.rect,
    value5 = value3
      ? {
          x: value2.x,
          y: value2.y,
          w: Math.max(value2.w, arg1.rect.x + arg1.rect.w - value2.x),
          h: Math.max(value2.h, arg1.rect.y + arg1.rect.h - value2.y),
        }
      : value4,
    value6 = xCt(arg1)
      ? {
          width: rE(value4.w),
          height: rE(value4.h),
        }
      : gE(arg1);
  options.width = value6.width;
  options.height = value6.height;
  OCt(arg1, options, result);
  kCt(options, value4, result, arg2.tolerance);
  let value7 = result,
    value8 = false,
    value9 = arg1.scroll
      ? {
          mode: `none`,
        }
      : O7t(
          {
            ...arg1,
            rect: value5,
          },
          result,
          arg2,
        );
  if (!arg1.scroll && (arg1.style.display ?? ``).includes(`grid`)) {
    let result3 = r9t(arg1, result, arg2);
    result3 &&
      ((value7 = result3.children), (value9 = result3.layout), (value8 = result3.syntheticRows));
  }
  let value10;
  if (value9.mode === `none`) {
    options.layout = `none`;
    E9t(value7);
    E7t(
      {
        ...arg1,
        rect: value4,
      },
      value6,
      value7,
    );
    for (let value11 of value7) ECt(value11, value6, arg2.tolerance);
  } else {
    options.layout = value9.mode;
    value9.gap && (options.gap = value9.gap);
    value9.padding && (options.padding = SE(value9.padding));
    value9.justifyContent && (options.justifyContent = value9.justifyContent);
    value9.alignItems && (options.alignItems = value9.alignItems);
    value9.preserveDomOrder &&
      value9.mode === `vertical` &&
      (options.height = `fit_content(${rE(value6.height)})`);
    let value11 = value9.mode === `horizontal`,
      result3 = value7.filter((item) => !oE(item.dom.style.position)),
      result4 = value7.filter((item) => oE(item.dom.style.position));
    value9.mode === `vertical` &&
      (gCt(result3, arg1, value4, value9.padding),
      _Ct(result3, value4, value9.padding, value9.alignItems, arg2.tolerance));
    value9.preserveDomOrder ||
      result3.sort((left, right) => (value11 ? left.rect.x - right.rect.x : left.rect.y - right.rect.y));
    let value12 = new Map(value7.map((item, index) => [item, index]));
    if (
      (value9.spacers && value9.spacers.length > 0 && CCt(result3, value9.spacers, value11),
      value9.mode === `vertical` &&
        (result4 = wCt(
          {
            ...arg1,
            rect: value4,
          },
          value6,
          result3,
          result4,
          arg2,
        )),
      value9.preserveCrossOffsets &&
        uCt(
          result3,
          {
            ...arg1,
            rect: value4,
          },
          value6,
          options,
          arg2,
          value12,
        ),
      (value10 = t9t(options, arg1, value9, value6, result3, arg2)),
      result4.length > 0)
    ) {
      for (let value13 of result4) value13.schema.layoutPosition = `absolute`;
      E7t(
        {
          ...arg1,
          rect: value4,
        },
        value6,
        result4,
      );
      for (let value13 of result4) ECt(value13, value6, arg2.tolerance);
    }
    if (((value7 = D9t(result3, result4, (arg12) => value12.get(arg12) ?? 0)), value8)) {
      for (let value13 of value7) {
        if (value13.schema.type !== `frame`) continue;
        let width = value13.schema.width,
          height = value13.schema.height;
        t9t(
          value13.schema,
          arg1,
          {
            mode: `horizontal`,
            gap: typeof value13.schema.gap == `number` ? value13.schema.gap : void 0,
          },
          {
            width: value13.rect.w,
            height: value13.rect.h,
          },
          jCt(value13, result),
          arg2,
        );
        value13.schema.width = width;
        value13.schema.height = height;
      }
      value10 = void 0;
    }
  }
  options.children = [...value.nodes.map((item) => item.schema), ...value7.map((item) => item.schema)];
  return {
    schema: options,
    rect: value4,
    dom: arg1,
    pendingHug: value10,
    contentRect: result.length > 0 ? SCt(arg1, result) : void 0,
  };
}

function uCt(arg1, arg2, arg3, arg4, arg5, arg6) {
  let result = uE(arg4.padding),
    value = result[3],
    value2 = arg3.width - result[1] - result[3];
  for (let number = 0; number < arg1.length; number++) {
    let value3 = arg1[number],
      result2 = rE(value3.rect.x - arg2.rect.x - value),
      value4 = typeof value3.schema.width == `number` ? value3.schema.width : rE(value3.rect.w),
      value5 = typeof value3.schema.height == `number` ? value3.schema.height : rE(value3.rect.h),
      result3 = rE(value2 - result2 - value4),
      value6 = D7t(value3.schema.width) && Math.abs(result2 - result3) <= arg5.tolerance;
    if ((!value6 && result2 <= arg5.tolerance) || (value6 && result2 === 0)) continue;
    if (
      (delete value3.schema.x,
      delete value3.schema.y,
      delete value3.schema.layoutPosition,
      !value6 && dCt(value3.schema))
    ) {
      let result4 = uE(value3.schema.padding);
      if (
        ((value3.schema.padding = SE([result4[0], result4[1], result4[2], result4[3] + result2])),
        typeof value3.schema.width == `number`)
      ) {
        let value7 = value3.schema.width + result2;
        value3.schema.width = Math.abs(value7 - value2) <= arg5.tolerance ? CE(value2) : value7;
      }
      value3.rect = {
        x: arg2.rect.x + value,
        y: value3.rect.y,
        w: typeof value3.schema.width == `number` ? value3.schema.width : value2,
        h: value3.rect.h,
      };
      continue;
    }
    let options = {
      type: `frame`,
      id: ``,
      layout: `vertical`,
      children: [value3.schema],
    };
    options.width = CE(value6 ? value2 : Math.max(value2, result2 + value4));
    options.height = `fit_content(${value5})`;
    value6 ? (options.alignItems = `center`) : (options.padding = [0, 0, 0, result2]);
    let options2 = {
      schema: options,
      rect: {
        x: arg2.rect.x + value,
        y: value3.rect.y,
        w: value2,
        h: value3.rect.h,
      },
      dom: value3.dom,
      pendingHug: value3.pendingHug,
    };
    arg6.set(options2, arg6.get(value3) ?? 0);
    arg1[number] = options2;
  }
}

function dCt(arg1) {
  return arg1.type !== `frame` || arg1.layoutPosition === `absolute` ? false : arg1.layout !== `none`;
}

var fCt = [[`fill`], [`stroke`, `strokeWidth`, `strokeAlignment`], [`cornerRadius`], [`effect`]];
function pCt(arg1, arg2, arg3, arg4) {
  if (
    w9t(arg2) ||
    arg2.dataset?.pencilId ||
    arg2.dataset?.pencilName ||
    arg1.rotation !== void 0 ||
    arg1.flipX !== void 0 ||
    arg1.flipY !== void 0 ||
    (oE(arg3.dom.style.position) && !oE(arg2.style.position)) ||
    (oE(arg2.style.position) && !oE(arg3.dom.style.position)) ||
    arg2.rect.w > arg3.rect.w + arg4.tolerance ||
    arg2.rect.h > arg3.rect.h + arg4.tolerance
  )
    return;
  let schema = arg3.schema,
    options = {},
    handleAction = (arg12) => {
      options[arg12] = arg1[arg12];
    },
    value =
      Math.abs(arg2.rect.x - arg3.rect.x) <= arg4.tolerance &&
      Math.abs(arg2.rect.y - arg3.rect.y) <= arg4.tolerance &&
      Math.abs(arg2.rect.w - arg3.rect.w) <= arg4.tolerance &&
      Math.abs(arg2.rect.h - arg3.rect.h) <= arg4.tolerance,
    value2 = schema.type === `frame` || schema.type === `rectangle` ? schema : void 0;
  for (let value3 of fCt)
    if (!value3.every((item) => arg1[item] === void 0)) {
      if (
        !value ||
        !value2 ||
        value3.some((item) => value2[item] !== void 0 && !mCt(value2[item], arg1[item]))
      )
        return;
      for (let value4 of value3)
        arg1[value4] !== void 0 && value2[value4] === void 0 && handleAction(value4);
    }
  if (arg1.clip !== void 0) {
    if (!value) return;
    if (schema.type === `frame`) options.clip = true;
    else if (schema.type === `rectangle`) {
      if (schema.effect !== void 0 || arg1.effect !== void 0) return;
    } else return;
  }
  if (
    (typeof arg1.opacity == `number` &&
      (options.opacity = rE((typeof schema.opacity == `number` ? schema.opacity : 1) * arg1.opacity)),
    arg2.href)
  ) {
    if (schema.type === `text`) {
      if (schema.href && schema.href !== arg2.href) return;
      options.href = arg2.href;
    } else if (arg4.options.includeMetadata) {
      let metadata = schema.metadata;
      if (metadata?.href && metadata.href !== arg2.href) return;
      options.metadata = {
        type: `dom-import`,
        ...arg1.metadata,
        ...metadata,
        href: arg2.href,
      };
    }
  }
  Object.assign(schema, options);
  schema.type === `text` && hCt(arg2.rect, arg3.rect, arg4.tolerance) && (arg3.rect = arg2.rect);
  return arg3;
}

function mCt(arg1, arg2) {
  return arg1 === arg2
    ? true
    : arg1 == null || arg2 == null || typeof arg1 != `object` || typeof arg2 != `object`
      ? false
      : JSON.stringify(arg1) === JSON.stringify(arg2);
}

function hCt(arg1, arg2, arg3) {
  let value = arg2.y - arg1.y,
    value2 = arg1.y + arg1.h - (arg2.y + arg2.h);
  return (value <= arg3 && value2 <= arg3) || Math.abs(value - value2) > arg3 || value < arg3
    ? false
    : value * 2 <= arg1.h * 0.5 + arg3;
}

function gCt(arg1, arg2, arg3, arg4) {
  if (iE(arg2.style.display ?? ``)) return;
  let [, value = 0, , value2 = 0] = arg4 ?? [],
    value3 = arg3.w - value2 - value;
  for (let value4 of arg1) {
    let schema = value4.schema,
      display = value4.dom.style.display;
    schema.type !== `text` ||
      schema.textGrowth !== `fixed-width` ||
      schema.rotation != null ||
      typeof schema.width != `number` ||
      (value4.dom.tag !== `#text` && display !== `inline`) ||
      Math.abs(value4.rect.x - arg3.x - value2) > 1 ||
      schema.width >= value3 - 1 ||
      (schema.width = rE(value3));
  }
}

function _Ct(arg1, arg2, arg3, arg4, arg5) {
  if (arg4 !== `center` && arg4 !== `end`) return;
  let [, value = 0, , value2 = 0] = arg3 ?? [],
    value3 = arg2.x + value2,
    value4 = arg2.w - value2 - value;
  for (let value5 of arg1) {
    let schema = value5.schema,
      textRect = value5.dom.textRect;
    if (
      schema.type !== `text` ||
      schema.textGrowth !== `auto` ||
      schema.rotation != null ||
      !textRect ||
      value5.rect.w - textRect.w <= Math.max(2, textRect.w * 0.05)
    )
      continue;
    let value6 = value4 - textRect.w,
      value7 = value3 + (arg4 === `center` ? value6 / 2 : value6);
    Math.abs(value7 - textRect.x) <= Math.max(2, arg5) ||
      ((schema.textGrowth = `fixed-width`), (schema.width = rE(value5.rect.w - cE(value5.dom.style))));
  }
}

var vCt = [`fontFamily`, `fontSize`, `fontWeight`, `fontStyle`, `color`, `textDecoration`, `textShadow`];
function yCt(arg1) {
  let children = arg1.children;
  for (let value of [`::before`, `::after`]) {
    let result = children.findIndex((item) => item.tag === value),
      value2 = children[result],
      value3 = children[value === `::before` ? result + 1 : result - 1];
    if (
      !value2?.isTextLeaf ||
      !value2.text ||
      value2.children.length > 0 ||
      value2.style.display !== `inline` ||
      !value3?.isTextLeaf ||
      !value3.text ||
      value3.children.length > 0 ||
      value3.tag.startsWith(`::`) ||
      (value3.tag !== `#text` && value3.style.display !== `inline`) ||
      bCt(value2) ||
      vCt.some((item) => value2.style[item] !== value3.style[item])
    )
      continue;
    value3.text = value === `::before` ? value2.text + value3.text : value3.text + value2.text;
    let value4 = value === `::before` ? value2.rect.w : 0;
    value3.rect = {
      ...value3.rect,
      x: value3.rect.x - value4,
      w: value3.rect.w + value2.rect.w,
    };
    value3.textRect &&= {
      ...value3.textRect,
      x: value3.textRect.x - value4,
      w: value3.textRect.w + value2.rect.w,
    };
    children.splice(result, 1);
  }
}

function bCt(arg1) {
  let style = arg1.style,
    items = [
      style.paddingLeft,
      style.paddingRight,
      style.paddingTop,
      style.paddingBottom,
      style.marginLeft,
      style.marginRight,
    ];
  return (
    PCt(arg1) ||
    items.some((item) => Math.abs(sE(item) ?? 0) > 0.5) ||
    (style.opacity !== void 0 && Number.parseFloat(style.opacity) < 1)
  );
}

function xCt(arg1) {
  let display = arg1.style.display;
  return display === `inline` || display === `contents`;
}

function SCt(arg1, arg2) {
  if (arg2.length === 0) return arg1.rect;
  let value = 1 / 0,
    value2 = 1 / 0,
    value3 = -1 / 0,
    value4 = -1 / 0;
  for (let value5 of arg2) {
    let value6 = value5.contentRect ?? value5.rect;
    value = Math.min(value, value6.x);
    value2 = Math.min(value2, value6.y);
    value3 = Math.max(value3, value6.x + value6.w);
    value4 = Math.max(value4, value6.y + value6.h);
  }
  return {
    x: value,
    y: value2,
    w: value3 - value,
    h: value4 - value2,
  };
}

function CCt(arg1, arg2, arg3) {
  let result = [...arg2].sort((left, right) => right.afterIndex - left.afterIndex);
  for (let value of result) arg1.splice(value.afterIndex + 1, 0, DCt(value.size, arg3));
}

function wCt(arg1, arg2, arg3, arg4, arg5) {
  if (arg4.length === 0) return arg4;
  let tolerance = arg5.tolerance,
    items = [],
    items2 = [];
  for (let value of arg4)
    TCt(value, arg1, arg2, arg3, tolerance)
      ? (delete value.schema.layoutPosition,
        delete value.schema.x,
        delete value.schema.y,
        items2.push(value))
      : items.push(value);
  return items2.length === 0
    ? arg4
    : (arg3.push(...items2),
      arg3.sort((left, right) => left.rect.y - right.rect.y || left.rect.x - right.rect.x),
      items);
}

function TCt(arg1, arg2, arg3, arg4, arg5) {
  if (
    arg1.dom.style.position === `fixed` ||
    Math.abs(arg1.rect.x - arg2.rect.x) > arg5 ||
    Math.abs(arg1.rect.w - arg3.width) > arg5 ||
    arg1.rect.h < 80
  )
    return false;
  let y = arg1.rect.y,
    value = arg1.rect.y + arg1.rect.h;
  for (let value2 of arg4)
    if (Math.min(value, value2.rect.y + value2.rect.h) - Math.max(y, value2.rect.y) > arg5) return false;
  return true;
}

function ECt(arg1, arg2, arg3) {
  if (typeof arg1.schema.width != `number`) return;
  let value = typeof arg1.schema.x == `number` ? arg1.schema.x : 0;
  Math.abs(value) > arg3 ||
    Math.abs(arg1.schema.width - arg2.width) > arg3 ||
    (arg1.schema.width = CE(arg1.schema.width));
}

function DCt(arg1, arg2) {
  let options = {
    type: `frame`,
    id: ``,
    name: `spacer`,
    layout: `none`,
  };
  arg2
    ? ((options.width = arg1), (options.height = 1))
    : ((options.height = arg1), (options.width = `fill_container`));
  let options2 = {
    x: 0,
    y: 0,
    w: arg2 ? arg1 : 0,
    h: arg2 ? 0 : arg1,
  };
  return {
    schema: options,
    rect: options2,
    dom: {
      tag: `div`,
      rect: options2,
      style: {
        display: `block`,
      },
      children: [],
    },
  };
}

function OCt(arg1, arg2, arg3) {
  let result = u7t(arg1.style.filter);
  if (result?.type !== `shadow` || arg2.fill !== void 0 || arg2.stroke !== void 0) return;
  let handleAction = (arg12) =>
      arg12.type === `shadow` &&
      arg12.shadowType === result.shadowType &&
      arg12.blur === result.blur &&
      arg12.color === result.color,
    result2 = ACt(arg2.effect).filter((item) => !handleAction(item));
  result2.length === 0
    ? delete arg2.effect
    : (arg2.effect = result2.length === 1 ? result2[0] : result2);
  for (let value of arg3) {
    if (value.schema.type === `text`) continue;
    let items = [...ACt(value.schema.effect), result];
    value.schema.effect = items.length === 1 ? items[0] : items;
  }
}

function kCt(arg1, arg2, arg3, arg4) {
  if (arg1.fill === void 0 || arg1.effect !== void 0) return;
  let handleAction = (arg12) => arg12.type === `shadow` && arg12.shadowType !== `inner`,
    result = JSON.stringify(arg1.cornerRadius);
  for (let value of arg3) {
    let schema = value.schema,
      result2 = ACt(schema.effect);
    if (
      schema.type !== `rectangle` ||
      schema.fill !== void 0 ||
      !result2.some(handleAction) ||
      JSON.stringify(schema.cornerRadius) !== result ||
      Math.abs(value.rect.x - arg2.x) > arg4 ||
      Math.abs(value.rect.y - arg2.y) > arg4 ||
      Math.abs(value.rect.w - arg2.w) > arg4 ||
      Math.abs(value.rect.h - arg2.h) > arg4
    )
      continue;
    let result3 = result2.filter(handleAction),
      result4 = result2.filter((item) => !handleAction(item));
    arg1.effect = result3.length === 1 ? result3[0] : result3;
    result4.length === 0
      ? delete schema.effect
      : (schema.effect = result4.length === 1 ? result4[0] : result4);
    return;
  }
}

function ACt(arg1) {
  return arg1 == null ? [] : Array.isArray(arg1) ? arg1 : [arg1];
}

function jCt(arg1, arg2) {
  let value = new Map(arg2.map((item) => [item.schema, item]));
  return (arg1.schema.type === `frame` ? (arg1.schema.children ?? []) : []).map((item) => {
    let result = value.get(item);
    if (result) return result;
    let value2 = typeof item.width == `number` ? item.width : arg1.rect.w,
      value3 = typeof item.height == `number` ? item.height : arg1.rect.h;
    return {
      schema: item,
      rect: {
        x: arg1.rect.x,
        y: arg1.rect.y,
        w: value2,
        h: value3,
      },
      dom: arg1.dom,
    };
  });
}

function MCt(arg1) {
  let style = arg1.style;
  return style.display === `none` || style.visibility === `hidden` || style.opacity === `0`
    ? false
    : arg1.isTextLeaf
      ? !!arg1.text && arg1.text.trim().length > 0
      : !(arg1.rect.w <= 0 || arg1.rect.h <= 0);
}

function NCt(arg1) {
  if (
    arg1.children.length > 0 ||
    arg1.imageSrc ||
    arg1.svgSource ||
    arg1.rasterize ||
    arg1.text?.trim() ||
    PCt(arg1)
  )
    return false;
  let result = Math.min(arg1.rect.w, arg1.rect.h),
    result2 = Math.max(arg1.rect.w, arg1.rect.h);
  return result <= 8 && result2 >= result * 4;
}

function PCt(arg1) {
  let style = arg1.style;
  if (
    dE(style.backgroundColor) ||
    (style.backgroundImage && style.backgroundImage !== `none`) ||
    (style.boxShadow && style.boxShadow !== `none`) ||
    (style.filter && style.filter !== `none`) ||
    (style.clipPath && style.clipPath !== `none`) ||
    ((style.outlineStyle ?? `none`) !== `none` &&
      (sE(style.outlineWidth) ?? 0) > 0 &&
      dE(style.outlineColor))
  )
    return true;
  for (let value of [`Top`, `Right`, `Bottom`, `Left`])
    if (
      (style[`border${value}Style`] ?? `none`) !== `none` &&
      (sE(style[`border${value}Width`]) ?? 0) > 0 &&
      dE(style[`border${value}Color`])
    )
      return true;
  return false;
}

function FCt(arg1) {
  try {
    return new URL(arg1).hostname || `Imported Page`;
  } catch {
    return `Imported Page`;
  }
}

function ICt(arg1, arg2) {
  let result = ro();
  for (; arg2.has(result); ) result = ro();
  if ((arg2.add(result), (arg1.id = result), arg1.type === `frame` || arg1.type === `group`))
    for (let value of arg1.children ?? []) ICt(value, arg2);
}

var LCt = 3e5;
var RCt = 5e3;
var zCt = 864e5;
function BCt(arg1) {
  return typeof arg1 == `object` && !!arg1;
}

function VCt(arg1) {
  if (!BCt(arg1) || typeof arg1.checkedAt != `number`) return false;
  let snapshot = arg1.snapshot;
  if (!BCt(snapshot)) return false;
  let status = snapshot.status;
  return !(
    (status !== `operational` && status !== `degraded` && status !== `outage`) ||
    typeof snapshot.description != `string` ||
    (snapshot.incidentUrl !== void 0 && typeof snapshot.incidentUrl != `string`)
  );
}

var HCt = class extends Qe.default {
  constructor(arg1) {
    super();
    this.config = arg1;
    this.subscribe = (arg12) => (this.on(`change`, arg12), () => this.off(`change`, arg12));
    this.hydrateFromCache();
  }
  getSnapshot() {
    return this.snapshot;
  }
  async check(arg1) {
    if (arg1?.force || !this.isCacheWithinTtl()) {
      if (this.inFlightCheck) return this.inFlightCheck;
      this.inFlightCheck = this.checkInternal();
      try {
        await this.inFlightCheck;
      } finally {
        this.inFlightCheck = void 0;
      }
    }
  }
  isCacheWithinTtl() {
    let checkedAt = this.snapshot?.checkedAt;
    return checkedAt !== void 0 && Date.now() - checkedAt < zCt;
  }
  hydrateFromCache() {
    if (typeof localStorage < `u`)
      try {
        let item = localStorage.getItem(this.config.cacheStorageKey);
        if (!item) return;
        let result = JSON.parse(item);
        if (!VCt(result)) return;
        this.snapshot = {
          ...result.snapshot,
          checkedAt: result.checkedAt,
        };
        this.emit(`change`);
      } catch {}
  }
  persistToStorage() {
    if (typeof localStorage < `u` && this.snapshot?.checkedAt)
      try {
        let { checkedAt, ...rest } = this.snapshot;
        localStorage.setItem(
          this.config.cacheStorageKey,
          JSON.stringify({
            snapshot: rest,
            checkedAt,
          }),
        );
      } catch {}
  }
  stop() {
    this.stopPolling();
  }
  async checkInternal() {
    try {
      let [value, value2, value3] = await Promise.all([
          this.fetchJSON(this.config.statusUrl),
          this.fetchJSON(this.config.summaryUrl),
          this.config.incidentsUrl ? this.fetchJSON(this.config.incidentsUrl) : Promise.resolve(void 0),
        ]),
        value4 = new Set(this.config.trackedComponentIds),
        value5 = value2.components?.filter((arg1) => arg1.id && value4.has(arg1.id)) ?? [],
        value6 = value5.length > 0 ? value5.map((item) => item.status).filter(Boolean) : [],
        value7 = value6.includes(`major_outage`) || value6.includes(`partial_outage`),
        result = value6.includes(`degraded_performance`),
        incident = this.config.getIncident(value2, value3),
        value8 = value5.length > 0 && value5.every((item) => item.status === `operational`),
        value9 = incident && !value8 ? incident : void 0,
        result2 = Date.now();
      if (value7 || result || value9) {
        let value11 = value7 ? `outage` : `degraded`,
          value12 =
            value9?.name ??
            this.describeTrackedNonOperational(value5) ??
            (value11 === `outage` ? `Major outage` : `Degraded performance`);
        this.updateSnapshot({
          status: value11,
          description: value12,
          incidentUrl: value9?.shortlink,
          checkedAt: result2,
        });
        this.startPolling();
        return;
      }
      let value10 = value.status?.description ?? `All systems operational`;
      this.updateSnapshot({
        status: `operational`,
        description: value10,
        checkedAt: result2,
      });
      this.stopPolling();
    } catch {}
  }
  describeTrackedNonOperational(arg1) {
    let result = arg1.filter((item) => item.status && item.status !== `operational`);
    if (result.length !== 0)
      return result
        .map((item) => {
          let value = item.name ?? `Service`;
          switch (item.status) {
            case `degraded_performance`:
              return `${value}: degraded performance`;
            case `partial_outage`:
              return `${value}: partial outage`;
            case `major_outage`:
              return `${value}: major outage`;
            default:
              return value;
          }
        })
        .join(` · `);
  }
  startPolling() {
    this.pollTimer ||= setInterval(() => {
      this.check({
        force: true,
      });
    }, LCt);
  }
  stopPolling() {
    this.pollTimer &&= (clearInterval(this.pollTimer), void 0);
  }
  updateSnapshot(arg1) {
    (this.snapshot?.status !== arg1?.status ||
      this.snapshot?.description !== arg1?.description ||
      this.snapshot?.incidentUrl !== arg1?.incidentUrl ||
      this.snapshot?.checkedAt !== arg1?.checkedAt) &&
      ((this.snapshot = arg1), this.persistToStorage(), this.emit(`change`));
  }
  async fetchJSON(arg1) {
    let value = new AbortController(),
      result = setTimeout(() => {
        value.abort();
      }, RCt);
    try {
      let value2 = await fetch(arg1, {
        signal: value.signal,
      });
      if (!value2.ok) throw Error(`Status API request failed: ${value2.status}`);
      return await value2.json();
    } finally {
      clearTimeout(result);
    }
  }
};
var UCt = `https://status.claude.com/api/v2/status.json`;
var WCt = `https://status.claude.com/api/v2/summary.json`;
var GCt = `https://status.claude.com/api/v2/incidents/unresolved.json`;
var KCt = [`k8w3r06qmzrp`, `yyzkbfz2thpt`];
var qCt = new Set(KCt);
function JCt(arg1) {
  return !!arg1.components?.some((arg12) => arg12.id && qCt.has(arg12.id));
}

function YCt(arg1) {
  return arg1?.find((arg12) => arg12.status !== `resolved` && arg12.status !== void 0 && JCt(arg12));
}

var XCt = class extends HCt {
  constructor() {
    super({
      statusUrl: UCt,
      summaryUrl: WCt,
      incidentsUrl: GCt,
      cacheStorageKey: `pencil.providerStatus.claude.v2`,
      trackedComponentIds: KCt,
      getIncident: (arg1, arg2) => YCt(arg2.incidents) ?? YCt(arg1.incidents),
    });
  }
};
var ZCt = `https://status.openai.com/api/v2/status.json`;
var QCt = `https://status.openai.com/api/v2/summary.json`;
var $Ct = `https://status.openai.com/api/v2/incidents.json`;
var ewt = [`01KMP3KP5MGE23B80K1EK4S8PV`, `01JVCV8YSWZFRSM1G5CVP253SK`];
var twt = new Set(ewt);
function nwt(arg1) {
  return !!arg1.components?.some((arg12) => arg12.id && twt.has(arg12.id));
}

var rwt = class extends HCt {
  constructor() {
    super({
      statusUrl: ZCt,
      summaryUrl: QCt,
      incidentsUrl: $Ct,
      cacheStorageKey: `pencil.providerStatus.codex.v2`,
      trackedComponentIds: ewt,
      getIncident: (arg1, arg2) =>
        arg2.incidents?.find((arg12) => arg12.status && arg12.status !== `resolved` && nwt(arg12)) ||
        arg1.incidents?.find((arg12) => arg12.status && arg12.status !== `resolved` && nwt(arg12)),
    });
  }
};
var iwt = class extends Qe.default {
  constructor() {
    super();
    this.subscribe = (arg1) => (this.on(`change`, arg1), () => this.off(`change`, arg1));
    this.byAgent = {
      claude: new XCt(),
      codex: new rwt(),
    };
    for (let value of Object.values(this.byAgent)) value?.subscribe(() => this.emit(`change`));
  }
  async check(arg1, arg2) {
    await this.byAgent[arg1]?.check(arg2);
  }
  getSnapshot(arg1) {
    return this.byAgent[arg1]?.getSnapshot();
  }
  stop() {
    for (let value of Object.values(this.byAgent)) value.stop();
  }
};
var awt = `pencil-agent-cursor-names`;
var owt = `pencil-agent-cursor-colors`;
var swt = `pencil-agent-name-category`;
var cwt = {
  default: [`Phantom`, `Drift`, `Flare`, `Onyx`, `Nova`, `Hex`, `Echo`, `Mirage`, `Cosmo`, `Reef`],
  artists: [
    `Leonardo`,
    `Michelangelo`,
    `Raphael`,
    `Caravaggio`,
    `Rembrandt`,
    `Monet`,
    `Frida`,
    `Bernini`,
    `Picasso`,
    `Donatello`,
  ],
  philosophers: [
    `Plato`,
    `Seneca`,
    `Hypatia`,
    `Spinoza`,
    `Sartre`,
    `Epicurus`,
    `Diogenes`,
    `Kant`,
    `Laozi`,
    `Simone`,
  ],
  inventors: [
    `Galileo`,
    `Edison`,
    `Ada`,
    `Curie`,
    `Turing`,
    `Nobel`,
    `Volta`,
    `Morse`,
    `Pascal`,
    `Watt`,
  ],
  wizards: [
    `Merlin`,
    `Gandalf`,
    `Dumbledore`,
    `Saruman`,
    `Radagast`,
    `Prospero`,
    `Morgana`,
    `Circe`,
    `Oz`,
    `Jafar`,
  ],
  scientists: [
    `Newton`,
    `Einstein`,
    `Kepler`,
    `Rosalind`,
    `Faraday`,
    `Noether`,
    `Doppler`,
    `Hubble`,
    `Mendel`,
    `Fourier`,
  ],
};
var lwt = Array.from(
  {
    length: 6,
  },
  (arg1, arg2) => `Designer ${arg2 + 1}`,
);
var kE = [
  `#5b6fd6`,
  `#0f8b8d`,
  `#d96400`,
  `#8065c4`,
  `#e0407b`,
  `#a855e8`,
  `#0b84c6`,
  `#a86b32`,
  `#2f6fed`,
  `#0e8f7e`,
  `#e5484d`,
  `#dd5b1b`,
  `#0077b6`,
  `#3f8f5f`,
  `#2e9447`,
  `#b44fc4`,
  `#6a5bd6`,
  `#a87c00`,
  `#d6453d`,
  `#b07000`,
];
function uwt(arg1) {
  let [value, value2, value3] = u6(arg1);
  return [value, value2, value3];
}

function AE(arg1) {
  return arg1.map((item, index) => ({
    name: item,
    color: uwt(kE[index % kE.length]),
  }));
}

function dwt(arg1) {
  try {
    let item = arg1.getItem(swt);
    if (item === `custom` || (item != null && item in cwt)) return item;
  } catch {}
  return `default`;
}

function fwt(arg1) {
  try {
    let result = JSON.parse(arg1.getItem(awt) ?? `null`),
      result2 = JSON.parse(arg1.getItem(owt) ?? `null`);
    if (Array.isArray(result) && Array.isArray(result2) && result.length > 0)
      return result.map((item, index) => ({
        name: item,
        color: uwt(result2[index] ?? kE[index % kE.length] ?? `#808080`),
      }));
  } catch {}
  return AE(lwt);
}

function pwt(arg1) {
  let result = dwt(arg1);
  return result === `custom`
    ? {
        category: result,
        templates: fwt(arg1),
      }
    : {
        category: result,
        templates: AE(cwt[result]),
      };
}

var AgentSettingsManager = class extends Qe.default {
  constructor(arg1, arg2) {
    super();
    this.ipc = arg1;
    this.storage = arg2;
    this.statusManager = new iwt();
    this.catalogLoading = true;
    this.configVersion = 0;
    this.subscribe = (arg12) => (this.on(`change`, arg12), () => this.off(`change`, arg12));
    this.getSnapshot = () => this.snapshot;
    let result = pwt(arg2);
    this.hostAgentConfig = {
      ...hn(),
      modelsLoading: true,
    };
    this.snapshot = {
      agentConfig: this.hostAgentConfig,
      agentProfileTemplates: result.templates,
      activeNameCategory: result.category,
    };
  }
  start() {
    let handleAction = (arg1) => {
      this.setAgentConfig(arg1);
    };
    this.ipc.on(`agent-config-changed`, handleAction);
    let handleAction2 = (arg1) => {
        if (arg1.key === awt || arg1.key === owt || arg1.key === swt) {
          let result = pwt(this.storage);
          this.update({
            agentProfileTemplates: result.templates,
            activeNameCategory: result.category,
          });
        }
      },
      value = typeof window < `u`;
    value && window.addEventListener(`storage`, handleAction2);
    return () => {
      this.ipc.off(`agent-config-changed`, handleAction);
      value && window.removeEventListener(`storage`, handleAction2);
      this.statusManager.stop();
    };
  }
  get agentConfig() {
    return this.snapshot.agentConfig;
  }
  get agentProfileTemplates() {
    return this.snapshot.agentProfileTemplates;
  }
  get activeNameCategory() {
    return this.snapshot.activeNameCategory;
  }
  async loadAgentConfig() {
    let configVersion = this.configVersion,
      value = await this.ipc.request(`agent-config-get`);
    configVersion === this.configVersion && this.setAgentConfig(value);
  }
  setAgentProfileTemplates(arg1) {
    if (!Array.isArray(arg1)) return;
    let activeNameCategory = this.snapshot.activeNameCategory,
      value = arg1.length === 0 && activeNameCategory === `custom` ? AE(lwt) : arg1;
    value.length !== 0 &&
      (activeNameCategory === `custom` &&
        (this.storage.setItem(awt, JSON.stringify(arg1.map((item) => item.name))),
        this.storage.setItem(owt, JSON.stringify(arg1.map((item) => t6([...item.color, 1]))))),
      this.update({
        agentProfileTemplates: value,
      }));
  }
  setActiveNameCategory(arg1) {
    this.storage.setItem(swt, arg1);
    this.update({
      activeNameCategory: arg1,
      agentProfileTemplates: arg1 === `custom` ? fwt(this.storage) : AE(cwt[arg1]),
    });
  }
  get penModelCatalog() {
    return this.catalog;
  }
  setPenModelCatalog(arg1) {
    arg1 !== this.catalog && ((this.catalog = arg1), this.applyAgentConfig());
  }
  setPenModelCatalogLoading(arg1) {
    arg1 !== this.catalogLoading && ((this.catalogLoading = arg1), this.applyAgentConfig());
  }
  setAgentConfig(arg1) {
    this.configVersion++;
    this.hostAgentConfig = arg1;
    this.applyAgentConfig();
  }
  applyAgentConfig() {
    this.update({
      agentConfig: an(this.hostAgentConfig, this.catalog, this.catalogLoading),
    });
    this.emit(`agent-config-changed`);
  }
  update(arg1) {
    this.snapshot = {
      ...this.snapshot,
      ...arg1,
    };
    this.emit(`change`);
  }
};
var jE = (function (arg1) {
  arg1.Group = `group`;
  arg1.Frame = `frame`;
  arg1.Text = `text`;
  arg1.Path = `path`;
  arg1.Rectangle = `rectangle`;
  arg1.Ellipse = `ellipse`;
  arg1.Line = `line`;
  arg1.Polygon = `polygon`;
  arg1.Note = `note`;
  arg1.Icon = `icon`;
  arg1.Script = `script`;
  arg1.Browser = `browser`;
  return arg1;
})({});
function hwt(arg1) {
  switch (arg1) {
    case `group`:
      return `group`;
    case `frame`:
      return `frame`;
    case `text`:
      return `text`;
    case `path`:
      return `path`;
    case `rectangle`:
      return `rectangle`;
    case `ellipse`:
      return `ellipse`;
    case `line`:
      return `line`;
    case `polygon`:
      return `polygon`;
    case `note`:
      return `note`;
    case `icon`:
      return `icon`;
    case `script`:
      return `script`;
    case `browser`:
      return `browser`;
    default:
      return;
  }
}

function gwt(arg1) {
  return `@${JSON.stringify(arg1)}`;
}

function _wt(arg1) {
  if (typeof arg1 != `object` || !arg1) return;
  let value = arg1;
  switch (value.type) {
    case `dom-element`:
      return typeof value.selector != `string` ||
        !value.selector ||
        (value.label !== void 0 && typeof value.label != `string`)
        ? void 0
        : arg1;
    case `skill`:
      return typeof value.name != `string` ||
        !value.name ||
        (value.description !== void 0 && typeof value.description != `string`)
        ? void 0
        : arg1;
    case `style`:
      return typeof value.name != `string` ||
        !value.name ||
        typeof value.description != `string` ||
        !value.description
        ? void 0
        : arg1;
    case `file`:
      return typeof value.path != `string` ||
        !value.path ||
        (value.label !== void 0 && typeof value.label != `string`)
        ? void 0
        : arg1;
    case `nodes`:
      if (!Array.isArray(value.nodes) || value.nodes.length === 0) return;
      for (let value2 of value.nodes) {
        if (typeof value2 != `object` || !value2) return;
        let { path, label } = value2;
        if (typeof path != `string` || !path || (label !== void 0 && typeof label != `string`)) return;
      }
      return arg1;
    default:
      return;
  }
}

function vwt(arg1, arg2) {
  let number = 0,
    value = false;
  for (let value2 = arg2; value2 < arg1.length; value2++) {
    let value3 = arg1[value2];
    if (value) {
      if (value3 === `\\`) value2++;
      else if (value3 === `"`) value = false;
      else if (
        value3 ===
          `
` ||
        value3 === `\r`
      )
        return -1;
    } else if (value3 === `"`) value = true;
    else if (value3 === `{`) number++;
    else if (value3 === `}`) {
      if ((number--, number === 0)) return value2 + 1;
    } else if (
      value3 ===
        `
` ||
      value3 === `\r`
    )
      return -1;
  }
  return -1;
}

function ywt(arg1) {
  let items = [],
    number = 0;
  for (; number < arg1.length; ) {
    let result = arg1.indexOf(`@{`, number);
    if (result === -1) break;
    let result2 = vwt(arg1, result + 1);
    if (result2 === -1) {
      number = result + 1;
      continue;
    }
    let value;
    try {
      value = JSON.parse(arg1.slice(result + 1, result2));
    } catch {
      number = result + 1;
      continue;
    }
    let result3 = _wt(value);
    result3
      ? (items.push({
          start: result,
          end: result2,
          ref: result3,
        }),
        (number = result2))
      : (number = result + 1);
  }
  return items;
}

function ME(arg1) {
  let items = [],
    number = 0;
  for (let { start, end, ref } of ywt(arg1))
    (start > number &&
      items.push({
        type: `text`,
        text: arg1.slice(number, start),
      }),
      items.push({
        type: `selectionChip`,
        reference: ref,
      }),
      (number = end));
  number < arg1.length &&
    items.push({
      type: `text`,
      text: arg1.slice(number),
    });
  return items;
}

function bwt(arg1, arg2) {
  let result = ywt(arg1);
  if (result.length === 0) return arg1;
  let text = ``,
    number = 0;
  for (let { start, end, ref } of result)
    ((text += arg1.slice(number, start)),
      text.length !== 0 && !/\s/.test(text[text.length - 1]) && (text += ` `),
      (text += arg2(ref)),
      end < arg1.length && !/\s/.test(arg1[end]) && (text += ` `),
      (number = end));
  return text + arg1.slice(number);
}

function xwt(arg1) {
  switch (arg1.type) {
    case `dom-element`: {
      let text = `the DOM element ${arg1.selector}`;
      arg1.label && (text += ` (${JSON.stringify(arg1.label)})`);
      return text;
    }
    case `nodes`:
      return arg1.nodes
        .map((item) => (item.label ? `${item.path} (${JSON.stringify(item.label)})` : item.path))
        .join(`, `);
    case `skill`:
      return `the skill ${JSON.stringify(arg1.name)}`;
    case `style`:
      return `\nUse the following style: ${arg1.description}\n`;
    case `file`:
      return arg1.label
        ? `${JSON.stringify(arg1.path)} (${JSON.stringify(arg1.label)})`
        : JSON.stringify(arg1.path);
    default:
      return arg1;
  }
}

function Swt(arg1) {
  return bwt(arg1, xwt);
}

function NE(arg1) {
  switch (arg1.type) {
    case `dom-element`:
      return arg1.label ?? arg1.selector;
    case `nodes`: {
      if (arg1.nodes.length > 1) return `${arg1.nodes.length} nodes`;
      let [value] = arg1.nodes;
      return value ? (value.label ?? value.path) : ``;
    }
    case `skill`:
    case `style`:
      return arg1.name;
    case `file`:
      return arg1.label ?? arg1.path.slice(arg1.path.lastIndexOf(`/`) + 1);
    default:
      return arg1;
  }
}

function PE(arg1) {
  return bwt(arg1, NE);
}

function Cwt(arg1) {
  let value = new Set();
  for (let value2 of ME(arg1))
    value2.type === `selectionChip` &&
      value2.reference.type === `skill` &&
      value.add(value2.reference.name);
  return Array.from(value);
}

var wwt = {
  claude: {
    providerName: `Claude`,
    providerUrl: `https://status.claude.com`,
    getLoginType: (arg1) => arg1.claude.loginType,
  },
  codex: {
    providerName: `OpenAI`,
    providerUrl: `https://status.openai.com`,
    getLoginType: (arg1) => arg1.codex.loginType,
  },
};
function Twt(arg1, arg2, arg3) {
  let value = wwt[arg1];
  if (!value || !on(value.getLoginType(arg2))) return;
  let descriptor = arg3(arg1);
  if (descriptor && descriptor.status !== `operational`)
    return {
      providerName: value.providerName,
      providerUrl: value.providerUrl,
      status: descriptor,
    };
}

function Ewt(arg1, arg2) {
  return `You are coordinating ${arg2} independent side-by-side designs of the SAME task (not splitting one design into parts).

Task:
${arg1}

Before designing:
1. Decide the right screen size for this task (mobile, web, etc.).
2. Create exactly ${arg2} placeholder root frames in a horizontal row with comfortable gaps. Size them for this task. Name them \`1. …\` through \`${arg2}. …\` (short title after the number). Do NOT set \`placeholder: true\` on these frames.
3. Call \`spawn_agents\` with exactly ${Math.max(0, arg2 - 1)} config entries for agents 2–${arg2}. For each entry, set \`containerNodes\` to that agent's root frame ID. Set each spawn \`prompt\` an empty string, the task will be filled in automatically.
4. After spawning, design your own full independent take inside frame \`1. …\` only.

Rules:
- Do not delete, move, or overwrite other agents' root frames.
- Do not split the task into sections across agents — each agent delivers a complete independent design.
- After you called \`spawn_agents\`, continue with your design in frame 1.`;
}

function Dwt(arg1, arg2, arg3, arg4) {
  return `You are agent ${arg2} of ${arg3} in a side-by-side run. Design only inside ${arg4.length > 0 ? arg4.map((item) => `\`${item}\``).join(`, `) : `your assigned container frame`}.

Task:
${arg1}

Rules:
- Resize/adapt your assigned root frame if needed for this task, then design a full independent take inside it.
- Prefix your main root frame name with \`${arg2}.\` if it is not already.
- Do not delete, move, or overwrite other agents' root frames or their contents.`;
}

var FE = (function (arg1) {
  arg1[(arg1.Unloaded = 0)] = `Unloaded`;
  arg1[(arg1.Loaded = 1)] = `Loaded`;
  arg1[(arg1.Failed = 2)] = `Failed`;
  return arg1;
})({});

export {
  AgentSettingsManager,
  Bxt,
  Cwt,
  Dwt,
  Ewt,
  FE,
  Fxt,
  HSt,
  Hxt,
  Ixt,
  JT,
  ME,
  NE,
  PE,
  Pxt,
  Qxt,
  Swt,
  T5t,
  Twt,
  USt,
  UT,
  Xxt,
  YT,
  ZT,
  Zxt,
  _St,
  _wt,
  a5t,
  gwt,
  hwt,
  i5t,
  jE,
  kE,
  l5t,
  o5t,
  qT,
  s5t,
  tE,
  u5t,
  xwt,
  zxt,
};
