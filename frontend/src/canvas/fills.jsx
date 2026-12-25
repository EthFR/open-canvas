import { Logger, Q4, _3, b3, d3, g3, h3, o3, t6, tb, u6, w6 } from "../runtime.js";

var fillLogger = new Logger(`pencil-editor:fill`);
var T6 = (function (arg1) {
  arg1[(arg1.Color = 1)] = `Color`;
  arg1[(arg1.Image = 2)] = `Image`;
  arg1[(arg1.LinearGradient = 3)] = `LinearGradient`;
  arg1[(arg1.RadialGradient = 4)] = `RadialGradient`;
  arg1[(arg1.AngularGradient = 5)] = `AngularGradient`;
  arg1[(arg1.MeshGradient = 6)] = `MeshGradient`;
  arg1[(arg1.Shader = 7)] = `Shader`;
  return arg1;
})({});
var E6 = (function (arg1) {
  arg1[(arg1.Stretch = 0)] = `Stretch`;
  arg1[(arg1.Cover = 1)] = `Cover`;
  arg1[(arg1.Contain = 2)] = `Contain`;
  return arg1;
})({});
function hUe(arg1, arg2) {
  if (arg1 == null) return arg1;
  let value;
  for (let value2 in arg1) {
    let value3 = arg1[value2],
      value4 = typeof value3 == `string` ? arg2(value3) : void 0;
    value4 != null &&
      ((value ??= {
        ...arg1,
      }),
      (value[value2] = value4));
  }
  return value ?? arg1;
}

function gUe(arg1, arg2) {
  switch (arg1.type) {
    case 2: {
      let value = typeof arg1.url == `string` ? arg2(arg1.url) : void 0;
      return value == null
        ? arg1
        : {
            ...arg1,
            url: value,
          };
    }
    case 7: {
      let result = hUe(arg1.uniforms, arg2);
      return result === arg1.uniforms
        ? arg1
        : {
            ...arg1,
            uniforms: result,
          };
    }
    case 1:
    case 3:
    case 4:
    case 5:
    case 6:
      return arg1;
    default:
      throw Error(`Unhandled fill type ${arg1}`);
  }
}

function D6(arg1) {
  return Math.round(arg1 * 1e6) / 1e6;
}

function O6(arg1, arg2) {
  arg2.identity();
  let transform = arg1.transform;
  if (transform != null) {
    arg2.set(transform[0], transform[1], transform[2], transform[3], transform[4], transform[5]);
    let mode = arg1.mode;
    switch (mode) {
      case 0:
      case 2:
        break;
      case 1:
        _Ue(arg2);
        break;
      default: {
        let value = mode;
        fillLogger.error(`Missing stretch mode in image fill transform:`, value);
        break;
      }
    }
  }
}

function k6(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  switch ((arg7.set(arg3, 0, 0, arg4, 0, 0), arg1)) {
    case 0:
      break;
    case 1:
    case 2: {
      let result = Math.abs(b3(arg2)),
        value = arg2.d * arg5,
        value2 = arg2.b * arg6,
        result2 = o3(Math.sqrt(_3(value, value2, value, value2)), result),
        value3 = arg2.c * arg5,
        value4 = arg2.a * arg6,
        result3 = o3(Math.sqrt(_3(value3, value4, value3, value4)), result),
        result4 = o3(arg3, result2),
        result5 = o3(arg4, result3),
        value5 = arg1 === 1 ? Math.max(result4, result5) : Math.min(result4, result5),
        value6 = result2 * value5,
        value7 = result3 * value5;
      arg7.set(value6, 0, 0, value7, (arg3 - value6) / 2, (arg4 - value7) / 2);
      break;
    }
    default: {
      let value = arg1;
      fillLogger.error(`Missing stretch mode in image fill frame:`, value);
      break;
    }
  }
}

function A6(arg1) {
  if (arg1.transform != null) {
    let mode = arg1.mode;
    switch (mode) {
      case 0:
      case 1:
        return false;
      case 2:
        return true;
      default: {
        let value = mode;
        fillLogger.error(`Missing stretch mode in image fill clip:`, value);
        break;
      }
    }
  }
  return false;
}

function _Ue(arg1) {
  if (b3(arg1) !== 0) {
    let result = Q4.MakeXYWH(0, 0, 1, 1);
    result.transform(arg1.clone().invert());
    let width = result.width,
      height = result.height,
      result2 = Math.max(1, width, height),
      value = (result.minX + result.maxX) / 2,
      value2 = (result.minY + result.maxY) / 2,
      value3 = width / result2 / 2,
      value4 = height / result2 / 2,
      result3 = d3(value3, value, 1 - value3),
      result4 = d3(value4, value2, 1 - value4);
    arg1.append(
      new w6().set(result2, 0, 0, result2, value - result2 * result3, value2 - result2 * result4),
    );
  }
}

function j6(arg1, arg2) {
  let items = [D6(arg2.a), D6(arg2.b), D6(arg2.c), D6(arg2.d), D6(arg2.tx), D6(arg2.ty)];
  arg1.transform =
    items[0] === 1 &&
    items[1] === 0 &&
    items[2] === 0 &&
    items[3] === 1 &&
    items[4] === 0 &&
    items[5] === 0
      ? void 0
      : items;
}

var M6 = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Single = 1)] = `Single`;
  arg1[(arg1.Overlapping = 2)] = `Overlapping`;
  return arg1;
})({});
function N6(arg1) {
  if (!arg1) return 0;
  let number = 0;
  for (let value of arg1) {
    if (!value.enabled) continue;
    if ((value.blendMode != null && value.blendMode !== `normal`) || number === 1) return 2;
    let type = value.type;
    switch (type) {
      case 1:
      case 3:
      case 4:
      case 5:
      case 6:
      case 2:
        number = 1;
        break;
      case 7:
        return 2;
      default:
        throw Error(`Unknown fill type: ${type}`);
    }
  }
  return number;
}

function P6(arg1) {
  if (!arg1) return false;
  for (let value of arg1) {
    if (!value.enabled) continue;
    let type = value.type;
    switch (type) {
      case 1:
        if (u6(value.color)[3] > 0) return true;
        break;
      case 5:
      case 4:
      case 3:
        if (value.opacityPercent > 0) {
          for (let value2 of value.stops) if (u6(value2.color)[3] > 0) return true;
        }
        break;
      case 2:
        return value.opacityPercent > 0;
      case 6:
        if (value.opacityPercent > 0) {
          for (let value2 of value.points) if (u6(value2.color)[3] > 0) return true;
        }
        break;
      case 7:
        if (value.opacityPercent > 0) return true;
        break;
      default:
        throw Error(`Unknown fill type: ${type}`);
    }
  }
  return false;
}

function F6(arg1) {
  if (!arg1) return false;
  for (let value of arg1) {
    if (!value.enabled || (value.blendMode != null && value.blendMode !== `normal`)) continue;
    let type = value.type;
    switch (type) {
      case 1:
        if (u6(value.color)[3] >= 1) return true;
        break;
      case 5:
      case 4:
      case 3:
        if (value.opacityPercent >= 100 && value.stops.length > 0) {
          let value2 = true;
          for (let value3 of value.stops)
            if (u6(value3.color)[3] < 1) {
              value2 = false;
              break;
            }
          if (value2) return true;
        }
        break;
      case 2:
      case 6:
      case 7:
        break;
      default:
        throw Error(`Unknown fill type: ${type}`);
    }
  }
  return false;
}

function I6(arg1, arg2, arg3) {
  let value = arg1.size[0] / 2 || 1e-6,
    value2 = arg1.size[1] / 2 || 1e-6,
    value3 = new w6();
  value3.translate(-arg1.center[0], -arg1.center[1]);
  value3.rotate(tb(arg1.rotationDegrees));
  value3.translate(arg1.center[0], arg1.center[1]);
  value3.scale(arg2, arg3);
  let options = {
      x: arg1.center[0] * arg2,
      y: arg1.center[1] * arg3,
    },
    result = value3.apply({
      x: arg1.center[0],
      y: arg1.center[1] - value2,
    }),
    result2 = value3.apply({
      x: arg1.center[0] + value,
      y: arg1.center[1],
    });
  return {
    start: [options.x, options.y],
    end: [result.x, result.y],
    ellipsePoint: [result2.x, result2.y],
  };
}

function L6(arg1, arg2) {
  if (arg1.length === 0) return `#000000ff`;
  if (arg1.length === 1) {
    let result4 = u6(arg1[0].color),
      value5 = ((Math.max(result4[0], result4[1], result4[2]) > 0.5 ? -1 : 1) * 150) / 255;
    return t6([
      d3(0, result4[0] + value5, 1),
      d3(0, result4[1] + value5, 1),
      d3(0, result4[2] + value5, 1),
      result4[3],
    ]);
  }
  let value = -1,
    value2 = -1;
  for (let number = 0; number < arg1.length; number++) {
    let position = arg1[number].position;
    position <= arg2 && (value === -1 || position > arg1[value].position) && (value = number);
    position >= arg2 && (value2 === -1 || position < arg1[value2].position) && (value2 = number);
  }
  if (value === -1) return arg1[value2].color;
  if (value2 === -1 || value === value2) return arg1[value].color;
  let value3 = arg1[value],
    value4 = arg1[value2],
    result = g3(value3.position, value4.position, arg2),
    result2 = u6(value3.color),
    result3 = u6(value4.color);
  return t6([
    h3(result2[0], result3[0], result),
    h3(result2[1], result3[1], result),
    h3(result2[2], result3[2], result),
    h3(result2[3], result3[3], result),
  ]);
}

var R6 = (function (arg1) {
  arg1[(arg1.Horizontal = 0)] = `Horizontal`;
  arg1[(arg1.Vertical = 1)] = `Vertical`;
  return arg1;
})({});
var z6 = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Horizontal = 1)] = `Horizontal`;
  arg1[(arg1.Vertical = 2)] = `Vertical`;
  return arg1;
})({});
var B6 = (function (arg1) {
  arg1[(arg1.Fixed = 0)] = `Fixed`;
  arg1[(arg1.FitContent = 2)] = `FitContent`;
  arg1[(arg1.FillContainer = 3)] = `FillContainer`;
  return arg1;
})({});
var V6 = (function (arg1) {
  arg1[(arg1.Start = 0)] = `Start`;
  arg1[(arg1.Center = 1)] = `Center`;
  arg1[(arg1.SpaceBetween = 2)] = `SpaceBetween`;
  arg1[(arg1.SpaceAround = 3)] = `SpaceAround`;
  arg1[(arg1.End = 4)] = `End`;
  return arg1;
})({});
var H6 = (function (arg1) {
  arg1[(arg1.Start = 0)] = `Start`;
  arg1[(arg1.Center = 1)] = `Center`;
  arg1[(arg1.End = 2)] = `End`;
  return arg1;
})({});
var U6 = (function (arg1) {
  arg1[(arg1.Auto = 0)] = `Auto`;
  arg1[(arg1.Absolute = 1)] = `Absolute`;
  return arg1;
})({});
var vUe = class {
  constructor() {
    this.sizingBehavior = [0, 0];
    this.dirty = false;
    this.enabled = true;
    this.position = 0;
    this.includeStroke = false;
    this.childSpacing = 0;
    this.padding = [0, 0, 0, 0];
    this.justifyContent = 0;
    this.alignItems = 0;
  }
  affectsLayout() {
    return this.enabled && this.position === 0;
  }
};
function yUe(arg1, arg2) {
  if (arg1.layout.dirty) {
    for (let value of arg1.children) yUe(value, arg2);
    if (arg1.layout.direction != null && arg1.layout.sizingBehavior[arg2] === 2) {
      let number = 0,
        number2 = 0;
      for (let value of arg1.children) {
        if (!value.layout.affectsLayout() || value.layout.sizingBehavior[arg2] === 3) continue;
        number2 += 1;
        let result = value.layoutGetOuterSize(arg2);
        arg1.layout.direction === arg2 ? (number += result) : (number = Math.max(number, result));
      }
      if (number2 === 0) {
        let value = arg1.layoutInheritedSize?.(arg2);
        value !== void 0 && arg1.layoutCommitSize(arg2, value);
        return;
      }
      switch (
        (arg1.layout.direction === arg2 && (number += arg1.layout.childSpacing * (number2 - 1)), arg2)
      ) {
        case 0: {
          let value = number + arg1.layout.padding[1] + arg1.layout.padding[3];
          arg1.layoutCommitSize(arg2, value);
          break;
        }
        case 1: {
          let value = number + arg1.layout.padding[0] + arg1.layout.padding[2];
          arg1.layoutCommitSize(arg2, value);
          break;
        }
      }
    }
  }
}

function bUe(arg1, arg2) {
  if (arg1.layout.dirty) {
    if (arg1.layout.direction != null) {
      let result = arg1.layoutGetInnerSize(arg2),
        number = 0,
        number2 = 0;
      if (arg1.layout.direction === arg2) {
        let number3 = 0;
        for (let value of arg1.children)
          value.layout.affectsLayout() &&
            ((number3 += 1),
            value.layout.sizingBehavior[arg2] === 3
              ? (number2 += 1)
              : (result -= value.layoutGetOuterSize(arg2)));
        result -= Math.max(0, number3 - 1) * arg1.layout.childSpacing;
        number = o3(result, number2);
      } else number = result;
      number = Math.max(1, number);
      for (let value of arg1.children)
        value.layout.affectsLayout() &&
          value.layout.sizingBehavior[arg2] === 3 &&
          value.layoutCommitSize(arg2, number);
    }
    for (let value of arg1.children) bUe(value, arg2);
  }
}

function xUe(arg1) {
  if (arg1.layout.dirty) {
    if (arg1.layout.direction != null && arg1.children.length !== 0) {
      let direction = arg1.layout.direction,
        value = direction === 1 ? 0 : 1,
        items = [arg1.layout.padding[3], arg1.layout.padding[0]],
        items2 = [arg1.layoutGetInnerSize(0), arg1.layoutGetInnerSize(1)],
        items3 = [items2[0], items2[1]],
        number = 0;
      for (let value2 of arg1.children)
        value2.layout.affectsLayout() &&
          ((number += 1),
          (items3[0] -= value2.layoutGetOuterSize(0)),
          (items3[1] -= value2.layoutGetOuterSize(1)));
      let childSpacing = arg1.layout.childSpacing;
      if (number > 0)
        switch (arg1.layout.justifyContent) {
          case 0:
            break;
          case 4:
            items[direction] += items3[direction] - childSpacing * (number - 1);
            break;
          case 1:
            items[direction] += (items3[direction] - childSpacing * (number - 1)) / 2;
            break;
          case 2:
            childSpacing = items3[direction] / (number - 1);
            break;
          case 3:
            ((childSpacing = items3[direction] / number), (items[direction] += childSpacing / 2));
        }
      let items4 = [0, 0];
      for (let value2 of arg1.children)
        if (value2.layout.affectsLayout()) {
          switch (((items4[0] = items[0]), (items4[1] = items[1]), arg1.layout.alignItems)) {
            case 0:
              break;
            case 2: {
              let result = value2.layoutGetOuterSize(value);
              items4[value] += items2[value] - result;
              break;
            }
            case 1: {
              let result = value2.layoutGetOuterSize(value);
              items4[value] += (items2[value] - result) / 2;
              break;
            }
          }
          value2.layoutCommitPosition(items4[0], items4[1]);
          items[direction] += value2.layoutGetOuterSize(direction);
          items[direction] += childSpacing;
        }
    }
    for (let value of arg1.children) xUe(value);
    arg1.layout.dirty = false;
  }
}

function SUe(arg1) {
  arg1.layout.dirty && (yUe(arg1, 0), bUe(arg1, 0), yUe(arg1, 1), bUe(arg1, 1), xUe(arg1));
}

function CUe(arg1, arg2, arg3, arg4) {
  if (arg1.layout.direction == null) return;
  let value = arg1.layout.direction === 0,
    value2 = value ? arg2 : arg3;
  for (let number = 0; number < arg1.children.length; number++) {
    let value3 = arg1.children[number];
    if (arg4?.has(value3) || !value3.layout.affectsLayout()) continue;
    let result = value3.layoutGetOuterBounds();
    if (value2 < (value ? result.centerX : result.centerY)) return number;
  }
  return arg1.children.length;
}

var J = (function (arg1) {
  arg1[(arg1.name = 0)] = `name`;
  arg1[(arg1.context = 1)] = `context`;
  arg1[(arg1.theme = 2)] = `theme`;
  arg1[(arg1.enabled = 3)] = `enabled`;
  arg1[(arg1.width = 4)] = `width`;
  arg1[(arg1.height = 5)] = `height`;
  arg1[(arg1.x = 6)] = `x`;
  arg1[(arg1.y = 7)] = `y`;
  arg1[(arg1.rotation = 8)] = `rotation`;
  arg1[(arg1.flipX = 9)] = `flipX`;
  arg1[(arg1.flipY = 10)] = `flipY`;
  arg1[(arg1.clip = 11)] = `clip`;
  arg1[(arg1.placeholder = 12)] = `placeholder`;
  arg1[(arg1.fills = 13)] = `fills`;
  arg1[(arg1.strokeFills = 14)] = `strokeFills`;
  arg1[(arg1.strokeWidth = 15)] = `strokeWidth`;
  arg1[(arg1.strokeAlignment = 16)] = `strokeAlignment`;
  arg1[(arg1.lineJoin = 17)] = `lineJoin`;
  arg1[(arg1.lineCap = 18)] = `lineCap`;
  arg1[(arg1.lineDash = 19)] = `lineDash`;
  arg1[(arg1.opacity = 20)] = `opacity`;
  arg1[(arg1.textContent = 21)] = `textContent`;
  arg1[(arg1.textAlign = 22)] = `textAlign`;
  arg1[(arg1.textAlignVertical = 23)] = `textAlignVertical`;
  arg1[(arg1.textGrowth = 24)] = `textGrowth`;
  arg1[(arg1.fontSize = 25)] = `fontSize`;
  arg1[(arg1.letterSpacing = 26)] = `letterSpacing`;
  arg1[(arg1.lineHeight = 27)] = `lineHeight`;
  arg1[(arg1.fontFamily = 28)] = `fontFamily`;
  arg1[(arg1.fontWeight = 29)] = `fontWeight`;
  arg1[(arg1.fontStyle = 30)] = `fontStyle`;
  arg1[(arg1.cornerRadius = 31)] = `cornerRadius`;
  arg1[(arg1.iconFontName = 32)] = `iconFontName`;
  arg1[(arg1.iconFontFamily = 33)] = `iconFontFamily`;
  arg1[(arg1.iconFontWeight = 34)] = `iconFontWeight`;
  arg1[(arg1.effects = 35)] = `effects`;
  arg1[(arg1.pathData = 36)] = `pathData`;
  arg1[(arg1.fillRule = 37)] = `fillRule`;
  arg1[(arg1.pathViewBox = 38)] = `pathViewBox`;
  arg1[(arg1.polygonCount = 39)] = `polygonCount`;
  arg1[(arg1.noteColor = 40)] = `noteColor`;
  arg1[(arg1.ellipseInnerRadius = 41)] = `ellipseInnerRadius`;
  arg1[(arg1.ellipseStartAngle = 42)] = `ellipseStartAngle`;
  arg1[(arg1.ellipseSweep = 43)] = `ellipseSweep`;
  arg1[(arg1.scriptUri = 44)] = `scriptUri`;
  arg1[(arg1.scriptInputs = 45)] = `scriptInputs`;
  arg1[(arg1.url = 46)] = `url`;
  arg1[(arg1.deviceId = 47)] = `deviceId`;
  arg1[(arg1.pageZoom = 48)] = `pageZoom`;
  arg1[(arg1.scrollX = 49)] = `scrollX`;
  arg1[(arg1.scrollY = 50)] = `scrollY`;
  arg1[(arg1.layoutIncludeStroke = 51)] = `layoutIncludeStroke`;
  arg1[(arg1.layoutMode = 52)] = `layoutMode`;
  arg1[(arg1.layoutPosition = 53)] = `layoutPosition`;
  arg1[(arg1.layoutChildSpacing = 54)] = `layoutChildSpacing`;
  arg1[(arg1.layoutPadding = 55)] = `layoutPadding`;
  arg1[(arg1.layoutJustifyContent = 56)] = `layoutJustifyContent`;
  arg1[(arg1.layoutAlignItems = 57)] = `layoutAlignItems`;
  arg1[(arg1.verticalSizing = 58)] = `verticalSizing`;
  arg1[(arg1.horizontalSizing = 59)] = `horizontalSizing`;
  arg1[(arg1.metadata = 60)] = `metadata`;
  arg1[(arg1.variant = 61)] = `variant`;
  return arg1;
})({});
var wUe = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 20, 35, 53, 58, 59, 60, 61];
var W6 = (function (arg1) {
  arg1[(arg1.Inside = 0)] = `Inside`;
  arg1[(arg1.Center = 1)] = `Center`;
  arg1[(arg1.Outside = 2)] = `Outside`;
  return arg1;
})({});
var G6 = (function (arg1) {
  arg1[(arg1.Miter = 0)] = `Miter`;
  arg1[(arg1.Bevel = 1)] = `Bevel`;
  arg1[(arg1.Round = 2)] = `Round`;
  return arg1;
})({});
var K6 = (function (arg1) {
  arg1[(arg1.Butt = 0)] = `Butt`;
  arg1[(arg1.Square = 1)] = `Square`;
  arg1[(arg1.Round = 2)] = `Round`;
  return arg1;
})({});

export {
  A6,
  B6,
  CUe,
  E6,
  F6,
  G6,
  H6,
  I6,
  J,
  K6,
  L6,
  M6,
  N6,
  O6,
  P6,
  R6,
  SUe,
  T6,
  U6,
  V6,
  W6,
  _Ue,
  gUe,
  hUe,
  j6,
  k6,
  vUe,
  wUe,
  z6,
};
