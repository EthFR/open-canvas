import { G6, K6, Logger, d3, i3, jHe } from "../runtime.js";

var skiaLogger = new Logger(`pencil-editor:skia`);
function NHe(arg1, arg2) {
  return a6(arg1) === a6(arg2);
}

function t6(arg1) {
  return PHe(
    i6(
      Math.round(arg1[0] * 255),
      Math.round(arg1[1] * 255),
      Math.round(arg1[2] * 255),
      Math.round(arg1[3] * 255),
    ),
  );
}

function PHe(arg1) {
  let value = (arg1 & 0xff000000) >>> 24,
    value2 = (arg1 & 0xff0000) >>> 16,
    value3 = (arg1 & 65280) >>> 8,
    value4 = (arg1 & 255) >>> 0;
  return value4 === 255
    ? `#${value.toString(16).padStart(2, `0`)}${value2.toString(16).padStart(2, `0`)}${value3.toString(16).padStart(2, `0`)}`
    : `#${value.toString(16).padStart(2, `0`)}${value2.toString(16).padStart(2, `0`)}${value3.toString(16).padStart(2, `0`)}${value4.toString(16).padStart(2, `0`)}`;
}

function n6(arg1) {
  let result = a6(arg1),
    value = (result & 0xff000000) >>> 24,
    value2 = (result & 0xff0000) >>> 16,
    value3 = (result & 65280) >>> 8;
  return `${value.toString(16).padStart(2, `0`)}${value2.toString(16).padStart(2, `0`)}${value3.toString(16).padStart(2, `0`)}`.toUpperCase();
}

function FHe(arg1) {
  return PHe(a6(arg1));
}

function r6(arg1, arg2) {
  if (arg2 >= 1) return arg1;
  let result = a6(arg1),
    value = (result >>> 24) & 255,
    value2 = (result >>> 16) & 255,
    value3 = (result >>> 8) & 255,
    value4 = result & 255;
  return PHe(i6(value, value2, value3, Math.round(value4 * arg2)));
}

function i6(arg1, arg2, arg3, arg4) {
  return ((arg1 << 24) | (arg2 << 16) | (arg3 << 8) | arg4) >>> 0;
}

function a6(arg1) {
  if ((arg1[0] === `#` && (arg1 = arg1.slice(1)), arg1.length === 3))
    return i6(parseInt(arg1[0], 16) * 17, parseInt(arg1[1], 16) * 17, parseInt(arg1[2], 16) * 17, 255);
  if (arg1.length === 6) {
    let result = parseInt(arg1, 16),
      value = (result >>> 0) & 255,
      value2 = (result >>> 8) & 255;
    return i6((result >>> 16) & 255, value2, value, 255);
  }
  if (arg1.length === 8) {
    let result = parseInt(arg1, 16),
      value = (result >>> 0) & 255,
      value2 = (result >>> 8) & 255,
      value3 = (result >>> 16) & 255;
    return i6((result >>> 24) & 255, value3, value2, value);
  }
  return 0;
}

function o6(arg1, arg2) {
  return arg1.endsWith(`%`) ? s6(parseFloat(arg1) / 100) : s6(parseFloat(arg1) / arg2);
}

function IHe(arg1) {
  let result = arg1.match(
    /^rgba?\(\s*(-?[\d.]+%?)\s*,\s*(-?[\d.]+%?)\s*,\s*(-?[\d.]+%?)\s*(?:,\s*(-?[\d.]+%?))?\s*\)$/,
  );
  if (result)
    return [
      o6(result[1], 255),
      o6(result[2], 255),
      o6(result[3], 255),
      result[4] == null ? 1 : o6(result[4], 1),
    ];
}

var LHe =
  /^color\(\s*(srgb|srgb-linear|display-p3)\s+(-?[\d.]+(?:e[+-]?\d+)?)\s+(-?[\d.]+(?:e[+-]?\d+)?)\s+(-?[\d.]+(?:e[+-]?\d+)?)\s*(?:\/\s*([\d.]+%?))?\s*\)$/;
function RHe(arg1) {
  let result = arg1.match(LHe);
  if (!result) return;
  let result2 = parseFloat(result[2]),
    result3 = parseFloat(result[3]),
    result4 = parseFloat(result[4]),
    value = result[5] == null ? 1 : o6(result[5], 1);
  switch (result[1]) {
    case `srgb`:
      return [s6(result2), s6(result3), s6(result4), value];
    case `srgb-linear`:
      return [c6(result2), c6(result3), c6(result4), value];
    case `display-p3`: {
      let result5 = l6(result2),
        result6 = l6(result3),
        result7 = l6(result4);
      return [
        c6(1.2249401 * result5 - 0.2249404 * result6),
        c6(-0.0420569 * result5 + 1.0420571 * result6),
        c6(-0.0196376 * result5 - 0.0786361 * result6 + 1.0982735 * result7),
        value,
      ];
    }
    default:
      return;
  }
}

function zHe(arg1) {
  let result = arg1.match(
    /^oklch\(\s*([\d.]+)(%?)\s+([\d.]+)\s+(none|-?[\d.]+)(?:deg)?\s*(?:\/\s*([\d.]+))?\s*\)$/,
  );
  if (!result) return;
  let value = parseFloat(result[1]) / (result[2] === `%` ? 100 : 1),
    result2 = parseFloat(result[3]),
    value2 = result[4] === `none` ? 0 : parseFloat(result[4]),
    value3 = result[5] == null ? 1 : s6(parseFloat(result[5]));
  return [...JHe(value, result2, value2), value3];
}

function BHe(arg1) {
  let result = arg1.match(
    /^oklab\(\s*([\d.]+)(%?)\s+(-?[\d.]+)\s+(-?[\d.]+)\s*(?:\/\s*([\d.]+))?\s*\)$/,
  );
  if (!result) return;
  let value = parseFloat(result[1]) / (result[2] === `%` ? 100 : 1),
    result2 = parseFloat(result[3]),
    result3 = parseFloat(result[4]),
    value2 = result[5] == null ? 1 : s6(parseFloat(result[5]));
  return [...YHe(value, result2, result3), value2];
}

function VHe(arg1) {
  let result = arg1.match(
    /^lab\(\s*([\d.]+)(%?)\s+(none|-?[\d.]+)\s+(none|-?[\d.]+)\s*(?:\/\s*([\d.]+%?))?\s*\)$/,
  );
  if (!result) return;
  let result2 = parseFloat(result[1]),
    value = result[3] === `none` ? 0 : parseFloat(result[3]),
    value2 = result[4] === `none` ? 0 : parseFloat(result[4]),
    value3 = result[5] == null ? 1 : UHe(result[5]);
  return [...$He(result2, value, value2), value3];
}

function HHe(arg1) {
  let result = arg1.match(
    /^lch\(\s*([\d.]+)(%?)\s+(none|-?[\d.]+)\s+(none|-?[\d.]+)(?:deg)?\s*(?:\/\s*([\d.]+%?))?\s*\)$/,
  );
  if (!result) return;
  let result2 = parseFloat(result[1]),
    value = result[3] === `none` ? 0 : parseFloat(result[3]),
    value2 = result[4] === `none` ? 0 : parseFloat(result[4]),
    value3 = result[5] == null ? 1 : UHe(result[5]),
    value4 = (value2 * Math.PI) / 180;
  return [...$He(result2, value * Math.cos(value4), value * Math.sin(value4)), value3];
}

function UHe(arg1) {
  return s6(arg1.endsWith(`%`) ? parseFloat(arg1) / 100 : parseFloat(arg1));
}

function WHe(arg1, arg2, arg3) {
  arg3 < 0 && (arg3 += 1);
  arg3 > 1 && --arg3;
  return arg3 < 1 / 6
    ? arg1 + (arg2 - arg1) * 6 * arg3
    : arg3 < 0.5
      ? arg2
      : arg3 < 2 / 3
        ? arg1 + (arg2 - arg1) * (2 / 3 - arg3) * 6
        : arg1;
}

function GHe(arg1, arg2, arg3) {
  let value = i3(arg1) / 360,
    result = d3(0, arg2, 1),
    result2 = d3(0, arg3, 1);
  if (result === 0) return [result2, result2, result2];
  let value2 = result2 < 0.5 ? result2 * (1 + result) : result2 + result - result2 * result,
    value3 = 2 * result2 - value2;
  return [
    WHe(value3, value2, value + 1 / 3),
    WHe(value3, value2, value),
    WHe(value3, value2, value - 1 / 3),
  ];
}

function KHe(arg1, arg2, arg3) {
  let result = Math.max(arg1, arg2, arg3),
    result2 = Math.min(arg1, arg2, arg3),
    value = (result + result2) / 2,
    value2 = result - result2;
  if (value2 <= 0) return [0, 0, value];
  let value3 = value2 / (1 - Math.abs(2 * value - 1)),
    number = 0;
  number =
    result === arg1
      ? ((arg2 - arg3) / value2) % 6
      : result === arg2
        ? (arg3 - arg1) / value2 + 2
        : (arg1 - arg2) / value2 + 4;
  return [i3(number * 60), d3(0, value3, 1), value];
}

function qHe(arg1) {
  let result = arg1.match(
    /^hsla?\(\s*([-\d.]+)\s*,\s*([\d.]+)%\s*,\s*([\d.]+)%\s*(?:,\s*([\d.]+))?\s*\)$/,
  );
  if (!result) return;
  let [value, value2, value3] = GHe(
    parseFloat(result[1]),
    parseFloat(result[2]) / 100,
    parseFloat(result[3]) / 100,
  );
  return [value, value2, value3, result[4] == null ? 1 : d3(0, parseFloat(result[4]), 1)];
}

function s6(arg1) {
  return Math.min(1, Math.max(0, arg1));
}

function c6(arg1) {
  return s6(arg1 <= 0.0031308 ? 12.92 * arg1 : 1.055 * arg1 ** (1 / 2.4) - 0.055);
}

function JHe(arg1, arg2, arg3) {
  let value = (arg3 * Math.PI) / 180;
  return YHe(arg1, arg2 * Math.cos(value), arg2 * Math.sin(value));
}

function YHe(arg1, arg2, arg3) {
  let value = (arg1 + 0.3963377774 * arg2 + 0.2158037573 * arg3) ** 3,
    value2 = (arg1 - 0.1055613458 * arg2 - 0.0638541728 * arg3) ** 3,
    value3 = (arg1 - 0.0894841775 * arg2 - 1.291485548 * arg3) ** 3;
  return [
    c6(4.0767416621 * value - 3.3077115913 * value2 + 0.2309699292 * value3),
    c6(-1.2684380046 * value + 2.6097574011 * value2 - 0.3413193965 * value3),
    c6(-0.0041960863 * value - 0.7034186147 * value2 + 1.707614701 * value3),
  ];
}

function l6(arg1) {
  return arg1 <= 0.04045 ? arg1 / 12.92 : ((arg1 + 0.055) / 1.055) ** 2.4;
}

function XHe(arg1, arg2, arg3) {
  let result = l6(arg1),
    result2 = l6(arg2),
    result3 = l6(arg3),
    result4 = Math.cbrt(0.4122214708 * result + 0.5363325363 * result2 + 0.0514459929 * result3),
    result5 = Math.cbrt(0.2119034982 * result + 0.6806995451 * result2 + 0.1073969566 * result3),
    result6 = Math.cbrt(0.0883024619 * result + 0.2817188376 * result2 + 0.6299787005 * result3);
  return [
    0.2104542553 * result4 + 0.793617785 * result5 - 0.0040720468 * result6,
    1.9779984951 * result4 - 2.428592205 * result5 + 0.4505937099 * result6,
    0.0259040371 * result4 + 0.7827717662 * result5 - 0.808675766 * result6,
  ];
}

function ZHe(arg1, arg2, arg3) {
  let [value, value2, value3] = XHe(arg1, arg2, arg3);
  return [value, Math.hypot(value2, value3), i3((Math.atan2(value3, value2) * 180) / Math.PI)];
}

function QHe(arg1, { deltaL = 0, deltaC = 0, deltaH = 0 }) {
  let [value, value2, value3, value4] = u6(arg1),
    [value5, value6, value7] = ZHe(value, value2, value3);
  return t6([...JHe(value5 + deltaL, Math.max(0, value6 + deltaC), value7 + deltaH), value4]);
}

function $He(arg1, arg2, arg3) {
  let value = 24389 / 27,
    value2 = 216 / 24389,
    value3 = (arg1 + 16) / 116,
    value4 = arg2 / 500 + value3,
    value5 = value3 - arg3 / 200,
    value6 = (value4 ** 3 > value2 ? value4 ** 3 : (116 * value4 - 16) / value) * 0.96422,
    value7 = arg1 > value * value2 ? ((arg1 + 16) / 116) ** 3 : arg1 / value,
    value8 = (value5 ** 3 > value2 ? value5 ** 3 : (116 * value5 - 16) / value) * 0.82521,
    value9 = 0.9555766 * value6 - 0.0230393 * value7 + 0.0631636 * value8,
    value10 = -0.0282895 * value6 + 1.0099416 * value7 + 0.0210077 * value8,
    value11 = 0.0122982 * value6 - 0.020483 * value7 + 1.3299098 * value8;
  return [
    c6(3.2409699419 * value9 - 1.5373831776 * value10 - 0.4986107603 * value11),
    c6(-0.9692436363 * value9 + 1.8759675015 * value10 + 0.0415550574 * value11),
    c6(0.0556300797 * value9 - 0.2039769589 * value10 + 1.0569715142 * value11),
  ];
}

function u6(arg1) {
  if ((arg1[0] === `#` && (arg1 = arg1.slice(1)), arg1.length === 3)) {
    let value = parseInt(arg1[0], 16) * 17,
      value2 = parseInt(arg1[1], 16) * 17,
      value3 = parseInt(arg1[2], 16) * 17;
    return [value / 255, value2 / 255, value3 / 255, 1];
  }
  if (arg1.length === 6) {
    let result = parseInt(arg1, 16),
      value = (result >>> 0) & 255,
      value2 = (result >>> 8) & 255;
    return [((result >>> 16) & 255) / 255, value2 / 255, value / 255, 1];
  }
  if (arg1.length === 8) {
    let result = parseInt(arg1, 16),
      value = (result >>> 0) & 255,
      value2 = (result >>> 8) & 255,
      value3 = (result >>> 16) & 255;
    return [((result >>> 24) & 255) / 255, value3 / 255, value2 / 255, value / 255];
  }
  return [0, 0, 0, 0];
}

function eUe(arg1) {
  switch (arg1) {
    case `left`:
      return q.TextAlign.Left;
    case `center`:
      return q.TextAlign.Center;
    case `right`:
      return q.TextAlign.Right;
    case `justify`:
      return q.TextAlign.Justify;
  }
  return q.TextAlign.Left;
}

function tUe(arg1) {
  if (arg1 == null) return q.StrokeJoin.Miter;
  switch (arg1) {
    case G6.Miter:
      return q.StrokeJoin.Miter;
    case G6.Bevel:
      return q.StrokeJoin.Bevel;
    case G6.Round:
      return q.StrokeJoin.Round;
    default: {
      let value = arg1;
      skiaLogger.error(`Unhandled line join: ${value}`);
      return q.StrokeJoin.Miter;
    }
  }
}

function nUe(arg1) {
  if (arg1 == null) return q.StrokeCap.Butt;
  switch (arg1) {
    case K6.Butt:
      return q.StrokeCap.Butt;
    case K6.Square:
      return q.StrokeCap.Square;
    case K6.Round:
      return q.StrokeCap.Round;
    default: {
      let value = arg1;
      skiaLogger.error(`Unhandled line cap: ${value}`);
      return q.StrokeCap.Butt;
    }
  }
}

function rUe(arg1) {
  switch (arg1) {
    case `normal`:
      return q.FontWeight.Normal;
    case `bold`:
      return q.FontWeight.Bold;
    case `100`:
      return q.FontWeight.Thin;
    case `200`:
      return q.FontWeight.ExtraLight;
    case `300`:
      return q.FontWeight.Light;
    case `400`:
      return q.FontWeight.Normal;
    case `500`:
      return q.FontWeight.Medium;
    case `600`:
      return q.FontWeight.SemiBold;
    case `700`:
      return q.FontWeight.Bold;
    case `800`:
      return q.FontWeight.ExtraBold;
    case `900`:
      return q.FontWeight.Black;
    case `950`:
      return q.FontWeight.ExtraBlack;
  }
  return q.FontWeight.Normal;
}

function d6(arg1) {
  switch (arg1) {
    case `normal`:
      return 400;
    case `bold`:
      return 700;
    case `100`:
      return 100;
    case `200`:
      return 200;
    case `300`:
      return 300;
    case `400`:
      return 400;
    case `500`:
      return 500;
    case `600`:
      return 600;
    case `700`:
      return 700;
    case `800`:
      return 800;
    case `900`:
      return 900;
    case `950`:
      return 950;
  }
  return 400;
}

function iUe(arg1) {
  switch (arg1) {
    case `normal`:
      return q.FontSlant.Upright;
    case `italic`:
      return q.FontSlant.Italic;
  }
  return q.FontSlant.Upright;
}

function aUe(arg1) {
  switch (arg1) {
    case `normal`:
      return 0;
    case `italic`:
      return 1;
  }
  return 0;
}

function f6(arg1) {
  switch (arg1) {
    case `normal`:
      return q.BlendMode.SrcOver;
    case `darken`:
      return q.BlendMode.Darken;
    case `multiply`:
    case `linearBurn`:
      return q.BlendMode.Multiply;
    case `colorBurn`:
      return q.BlendMode.ColorBurn;
    case `light`:
      return q.BlendMode.Lighten;
    case `screen`:
      return q.BlendMode.Screen;
    case `linearDodge`:
      return q.BlendMode.Plus;
    case `colorDodge`:
      return q.BlendMode.ColorDodge;
    case `overlay`:
      return q.BlendMode.Overlay;
    case `softLight`:
      return q.BlendMode.SoftLight;
    case `hardLight`:
      return q.BlendMode.HardLight;
    case `difference`:
      return q.BlendMode.Difference;
    case `exclusion`:
      return q.BlendMode.Exclusion;
    case `hue`:
      return q.BlendMode.Hue;
    case `saturation`:
      return q.BlendMode.Saturation;
    case `color`:
      return q.BlendMode.Color;
    case `luminosity`:
      return q.BlendMode.Luminosity;
    default: {
      let value = arg1;
      skiaLogger.error(`Unsupported blend mode: ${value}`);
      return q.BlendMode.SrcOver;
    }
  }
}

function p6(arg1, arg2, arg3) {
  let [value, value2, value3, value4] = arg3,
    value5 = value + value2,
    value6 = value2 + value3,
    value7 = value3 + value4,
    value8 = value4 + value,
    value9 = value5 > 0 ? arg1 / value5 : 1 / 0,
    value10 = value6 > 0 ? arg2 / value6 : 1 / 0,
    value11 = value7 > 0 ? arg1 / value7 : 1 / 0,
    value12 = value8 > 0 ? arg2 / value8 : 1 / 0,
    result = Math.min(value9, value10, value11, value12);
  return result < 1 ? [value * result, value2 * result, value3 * result, value4 * result] : arg3;
}

function oUe(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = arg3 + arg4 + arg5 + arg6;
  return 2 * (arg1 + arg2) - (2 - Math.PI / 2) * value;
}

function sUe(arg1, arg2, arg3, arg4, arg5, arg6) {
  arg6 != null && (arg6[0] !== 0 || arg6[1] !== 0 || arg6[2] !== 0 || arg6[3] !== 0)
    ? arg1.addRRect(m6(arg2, arg3, arg4, arg5, arg6))
    : arg1.addRect(new Float32Array([arg2, arg3, arg2 + arg4, arg3 + arg5]));
}

function m6(arg1, arg2, arg3, arg4, arg5) {
  return arg5
    ? new Float32Array([
        arg1,
        arg2,
        arg1 + arg3,
        arg2 + arg4,
        arg5[0],
        arg5[0],
        arg5[1],
        arg5[1],
        arg5[2],
        arg5[2],
        arg5[3],
        arg5[3],
      ])
    : new Float32Array([0, 0, arg3, arg4, 0, 0, 0, 0, 0, 0, 0, 0]);
}

function h6(arg1, arg2) {
  let value = new Float32Array(12);
  value[0] = arg1[0] - arg2;
  value[1] = arg1[1] - arg2;
  value[2] = arg1[2] + arg2;
  value[3] = arg1[3] + arg2;
  for (let number = 4; number < 12; number++) value[number] = Math.max(0, arg1[number] + arg2);
  return value;
}

function g6(arg1) {
  return arg1 / 2;
}

function _6(arg1) {
  return arg1 * 3;
}

function cUe(arg1, arg2) {
  let gl2 = arg1.gl;
  if (gl2 == null) return;
  let result = gl2.createTexture();
  if (result == null) return;
  gl2.bindTexture(gl2.TEXTURE_2D, result);
  gl2.pixelStorei(gl2.UNPACK_PREMULTIPLY_ALPHA_WEBGL, true);
  gl2.pixelStorei(gl2.UNPACK_FLIP_Y_WEBGL, false);
  gl2.pixelStorei(gl2.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl2.NONE);
  gl2.texImage2D(gl2.TEXTURE_2D, 0, gl2.RGBA8, gl2.RGBA, gl2.UNSIGNED_BYTE, arg2);
  gl2.pixelStorei(gl2.UNPACK_PREMULTIPLY_ALPHA_WEBGL, false);
  gl2.pixelStorei(gl2.UNPACK_COLORSPACE_CONVERSION_WEBGL, gl2.BROWSER_DEFAULT_WEBGL);
  gl2.bindTexture(gl2.TEXTURE_2D, null);
  arg1.resetContext(q.GLBackendState.TextureBinding | q.GLBackendState.PixelStore);
  let result2 = arg1.adoptTexture(result, {
    width: arg2.width,
    height: arg2.height,
    glFormat: q.GLTextureFormat.RGBA8,
    mipmapped: false,
    colorType: q.ColorType.RGBA_8888,
    alphaType: q.AlphaType.Premul,
    colorSpace: q.ColorSpace.None,
    origin: q.SurfaceOrigin.TopLeft,
  });
  result2 ?? gl2.deleteTexture(result);
  return result2;
}

var q;
var lUe;
function uUe() {
  lUe ??= jHe().then(
    (result) => {
      q = result;
    },
    (result) => {
      throw ((lUe = void 0), result);
    },
  );
  return lUe;
}

var v6 = (function (arg1) {
  arg1[(arg1.DropShadow = 1)] = `DropShadow`;
  arg1[(arg1.LayerBlur = 2)] = `LayerBlur`;
  arg1[(arg1.BackgroundBlur = 3)] = `BackgroundBlur`;
  arg1[(arg1.InnerShadow = 4)] = `InnerShadow`;
  arg1[(arg1.Shader = 5)] = `Shader`;
  arg1[(arg1.Glass = 6)] = `Glass`;
  return arg1;
})({});
var dUe = `#00000000`;
function y6(arg1) {
  if (arg1 != null) {
    for (let value of arg1) if (value.enabled && value.type === 6) return value;
  }
}

function b6(arg1) {
  if (!arg1) return false;
  for (let value of arg1)
    if (value.enabled)
      switch (value.type) {
        case 1:
        case 4:
        case 3:
        case 5:
        case 6:
          return true;
        case 2:
          break;
        default:
          throw Error(`Unhandled effect: ${value}`);
      }
  return false;
}

function x6(arg1) {
  return fUe(arg1, 2);
}

function S6(arg1) {
  return fUe(arg1, 3);
}

function fUe(arg1, arg2) {
  let number = 0;
  if (arg1 != null) {
    for (let value of arg1)
      if (value.enabled && value.type === arg2) {
        let result = g6(value.radius);
        number += result * result;
      }
  }
  return Math.sqrt(number);
}

function pUe(arg1, arg2, arg3) {
  if (arg1) {
    for (let value of arg1)
      if (value.enabled)
        switch (value.type) {
          case 1: {
            let result = _6(g6(value.radius)),
              offsetX = value.offsetX,
              offsetY = value.offsetY;
            arg3.unionRectangle(
              arg2.minX + offsetX - result,
              arg2.minY + offsetY - result,
              arg2.maxX + offsetX + result,
              arg2.maxY + offsetY + result,
            );
            break;
          }
          case 2:
          case 4:
          case 3:
          case 5:
          case 6:
            break;
          default:
            throw Error(`Unhandled effect: ${value}`);
        }
    arg3.inflate(_6(x6(arg1)));
  }
}

var C6 = class value {
  constructor(arg1, arg2) {
    this.x = arg1;
    this.y = arg2;
  }
  set(arg1, arg2) {
    this.x = arg1;
    this.y = arg2;
    return this;
  }
  copyFrom(arg1) {
    this.x = arg1.x;
    this.y = arg1.y;
    return this;
  }
  clone() {
    return new value(this.x, this.y);
  }
  equals(arg1) {
    return arg1.x === this.x && arg1.y === this.y;
  }
};
var w6 = class value {
  constructor() {
    this.a = 1;
    this.b = 0;
    this.c = 0;
    this.d = 1;
    this.tx = 0;
    this.ty = 0;
  }
  set(arg1, arg2, arg3, arg4, arg5, arg6) {
    this.a = arg1;
    this.b = arg2;
    this.c = arg3;
    this.d = arg4;
    this.tx = arg5;
    this.ty = arg6;
    return this;
  }
  identity() {
    return this.set(1, 0, 0, 1, 0, 0);
  }
  copyFrom(arg1) {
    return this.set(arg1.a, arg1.b, arg1.c, arg1.d, arg1.tx, arg1.ty);
  }
  clone() {
    return new value().copyFrom(this);
  }
  equals(arg1) {
    return (
      arg1.a === this.a &&
      arg1.b === this.b &&
      arg1.c === this.c &&
      arg1.d === this.d &&
      arg1.tx === this.tx &&
      arg1.ty === this.ty
    );
  }
  toArray(arg1) {
    arg1[0] = this.a;
    arg1[1] = this.c;
    arg1[2] = this.tx;
    arg1[3] = this.b;
    arg1[4] = this.d;
    arg1[5] = this.ty;
    arg1[6] = 0;
    arg1[7] = 0;
    arg1[8] = 1;
    return arg1;
  }
  apply(arg1, arg2) {
    let value2 = arg2 ?? new C6(0, 0),
      x = arg1.x,
      y = arg1.y;
    value2.x = this.a * x + this.c * y + this.tx;
    value2.y = this.b * x + this.d * y + this.ty;
    return value2;
  }
  applyInverse(arg1, arg2) {
    let value2 = arg2 ?? new C6(0, 0),
      a = this.a,
      b4 = this.b,
      c = this.c,
      d = this.d,
      tx2 = this.tx,
      ty2 = this.ty,
      value3 = 1 / (a * d - b4 * c),
      x = arg1.x,
      y = arg1.y;
    value2.x = d * value3 * x - c * value3 * y + (ty2 * c - tx2 * d) * value3;
    value2.y = a * value3 * y - b4 * value3 * x + (tx2 * b4 - ty2 * a) * value3;
    return value2;
  }
  translate(arg1, arg2) {
    this.tx += arg1;
    this.ty += arg2;
    return this;
  }
  scale(arg1, arg2) {
    this.a *= arg1;
    this.d *= arg2;
    this.c *= arg1;
    this.b *= arg2;
    this.tx *= arg1;
    this.ty *= arg2;
    return this;
  }
  rotate(arg1) {
    let result = Math.cos(arg1),
      result2 = Math.sin(arg1),
      a = this.a,
      b4 = this.b,
      c = this.c,
      d = this.d,
      tx2 = this.tx,
      ty2 = this.ty;
    this.a = a * result - b4 * result2;
    this.b = a * result2 + b4 * result;
    this.c = c * result - d * result2;
    this.d = c * result2 + d * result;
    this.tx = tx2 * result - ty2 * result2;
    this.ty = tx2 * result2 + ty2 * result;
    return this;
  }
  append(arg1) {
    let a = this.a,
      b4 = this.b,
      c = this.c,
      d = this.d;
    this.a = arg1.a * a + arg1.b * c;
    this.b = arg1.a * b4 + arg1.b * d;
    this.c = arg1.c * a + arg1.d * c;
    this.d = arg1.c * b4 + arg1.d * d;
    this.tx = arg1.tx * a + arg1.ty * c + this.tx;
    this.ty = arg1.tx * b4 + arg1.ty * d + this.ty;
    return this;
  }
  appendFrom(arg1, arg2) {
    let a = arg1.a,
      b4 = arg1.b,
      c = arg1.c,
      d = arg1.d,
      tx2 = arg1.tx,
      ty2 = arg1.ty,
      a10 = arg2.a,
      b10 = arg2.b,
      c10 = arg2.c,
      d10 = arg2.d;
    this.a = a * a10 + b4 * c10;
    this.b = a * b10 + b4 * d10;
    this.c = c * a10 + d * c10;
    this.d = c * b10 + d * d10;
    this.tx = tx2 * a10 + ty2 * c10 + arg2.tx;
    this.ty = tx2 * b10 + ty2 * d10 + arg2.ty;
    return this;
  }
  prepend(arg1) {
    let a = this.a,
      b4 = this.b,
      c = this.c,
      d = this.d,
      tx2 = this.tx,
      ty2 = this.ty;
    this.a = a * arg1.a + b4 * arg1.c;
    this.b = a * arg1.b + b4 * arg1.d;
    this.c = c * arg1.a + d * arg1.c;
    this.d = c * arg1.b + d * arg1.d;
    this.tx = tx2 * arg1.a + ty2 * arg1.c + arg1.tx;
    this.ty = tx2 * arg1.b + ty2 * arg1.d + arg1.ty;
    return this;
  }
  invert() {
    let a = this.a,
      b4 = this.b,
      c = this.c,
      d = this.d,
      tx2 = this.tx,
      ty2 = this.ty,
      value2 = a * d - b4 * c;
    this.a = d / value2;
    this.b = -b4 / value2;
    this.c = -c / value2;
    this.d = a / value2;
    this.tx = (c * ty2 - d * tx2) / value2;
    this.ty = -(a * ty2 - b4 * tx2) / value2;
    return this;
  }
  setTransform(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9) {
    this.a = Math.cos(arg7 + arg9) * arg5;
    this.b = Math.sin(arg7 + arg9) * arg5;
    this.c = -Math.sin(arg7 - arg8) * arg6;
    this.d = Math.cos(arg7 - arg8) * arg6;
    this.tx = arg1 - (arg3 * this.a + arg4 * this.c);
    this.ty = arg2 - (arg3 * this.b + arg4 * this.d);
    return this;
  }
};

export {
  BHe,
  C6,
  FHe,
  GHe,
  HHe,
  IHe,
  KHe,
  NHe,
  QHe,
  RHe,
  S6,
  VHe,
  XHe,
  _6,
  a6,
  aUe,
  b6,
  c6,
  cUe,
  d6,
  dUe,
  eUe,
  f6,
  g6,
  h6,
  iUe,
  l6,
  m6,
  n6,
  nUe,
  oUe,
  p6,
  pUe,
  q,
  qHe,
  r6,
  rUe,
  sUe,
  t6,
  tUe,
  u6,
  uUe,
  v6,
  w6,
  x6,
  y6,
  zHe,
};
