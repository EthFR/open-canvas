import {
  B6,
  CT,
  DIe,
  E6,
  F2,
  Fi,
  G6,
  H6,
  Hi,
  IBe,
  J,
  J4,
  K2,
  K6,
  Logger,
  MBe,
  N2,
  NBe,
  Oe,
  QHe,
  R6,
  SBe,
  T6,
  U6,
  Ua,
  V6,
  W6,
  Wr,
  X4,
  Y4,
  Z4,
  Ze,
  _2,
  bT,
  br,
  c3,
  d3,
  d4,
  defineMessages,
  gUe,
  hIe,
  iIe,
  j2,
  l3,
  na,
  p3,
  q4,
  qa,
  rIe,
  u6,
  v2,
  v6,
  vT,
  wUe,
  xBe,
  yT,
  z6,
} from "../runtime.js";

var deserializerLogger = new Logger(`pencil-editor:deserializer`);
function J6(arg1) {
  return arg1;
}

function TUe(arg1) {
  if (arg1)
    switch (arg1) {
      case `cover`:
        return E6.Cover;
      case `contain`:
        return E6.Contain;
      case `stretch`:
        return E6.Stretch;
      default: {
        let value = arg1;
        deserializerLogger.warn(`Unknown stretch mode: '${value}'`);
        break;
      }
    }
}

function Y6(arg1, arg2) {
  if (arg1.length === 0) return arg1;
  if (J4(arg1)) return NBe(arg1, (arg12) => Y6(arg12, arg2));
  let result = Fi.from(arg1);
  if (result) arg2 && (result = result.withBase(arg2));
  else return arg1;
  return result.toString();
}

function EUe(arg1, arg2, arg3) {
  if (arg3 == null) return;
  if (typeof arg3 == `string`)
    return [
      {
        type: T6.Color,
        enabled: true,
        color: $6(arg1, arg3) ?? `#000000`,
      },
    ];
  let items = [];
  Array.isArray(arg3) || (arg3 = [arg3]);
  for (let value of arg3)
    if (typeof value == `string`)
      items.push({
        type: T6.Color,
        enabled: true,
        color: $6(arg1, value) ?? `#000000`,
      });
    else {
      let type = value.type;
      switch (type) {
        case `color`:
          items.push({
            type: T6.Color,
            enabled: Q6(arg1, value.enabled) ?? true,
            color: $6(arg1, value.color) ?? `#000000`,
            blendMode: value.blendMode,
          });
          break;
        case `gradient`: {
          let gradientType = value.gradientType;
          if (gradientType) {
            let value2 =
                value.colors?.map((arg12) => ({
                  color: $6(arg1, arg12.color) ?? `#000000`,
                  position: Z6(arg1, arg12.position) ?? 0,
                })) ?? [],
              value3 = Z6(arg1, value.opacity, (arg12) => arg12 * 100) ?? 100,
              value4 = Q6(arg1, value.enabled) ?? true,
              items2 = [value.center?.x ?? 0.5, value.center?.y ?? 0.5],
              value5 = Z6(arg1, value.size?.width) ?? 1,
              value6 = Z6(arg1, value.size?.height) ?? 1,
              value7 = Z6(arg1, value.rotation) ?? 0,
              value8;
            switch (gradientType) {
              case `linear`:
                value8 = T6.LinearGradient;
                break;
              case `radial`:
                value8 = T6.RadialGradient;
                break;
              case `angular`:
                value8 = T6.AngularGradient;
                break;
              default: {
                let value9 = gradientType;
                deserializerLogger.error(`Invalid gradient type: ${value9}`);
                break;
              }
            }
            if (value8 == null) break;
            items.push({
              type: value8,
              enabled: value4,
              stops: value2,
              opacityPercent: value3,
              center: items2,
              rotationDegrees: value7,
              size: [value5, value6],
              blendMode: value.blendMode,
            });
          }
          break;
        }
        case `image`: {
          let value2 = Z6(arg1, value.opacity, (arg12) => arg12 * 100) ?? 100,
            options = {
              type: T6.Image,
              enabled: Q6(arg1, value.enabled) ?? true,
              url: AUe(arg1, arg2, value),
              mode: TUe(value.mode) ?? E6.Cover,
              opacityPercent: value2,
              blendMode: value.blendMode,
            },
            transform = value.transform;
          transform != null &&
            (options.transform = [
              transform[0],
              transform[1],
              transform[2],
              transform[3],
              transform[4],
              transform[5],
            ]);
          items.push(options);
          break;
        }
        case `shader`: {
          let value2 = Z6(arg1, value.opacity, (arg12) => arg12 * 100) ?? 100,
            result = jUe(value.uniforms, arg2, arg1);
          items.push({
            type: T6.Shader,
            enabled: Q6(arg1, value.enabled) ?? true,
            url: eb(arg1, value.url, (arg12) => Y6(arg12, arg2)) ?? ``,
            opacityPercent: value2,
            uniforms: result,
            blendMode: value.blendMode,
          });
          break;
        }
        case `mesh_gradient`: {
          let columns = value.columns,
            rows = value.rows;
          if (rows == null || columns == null) break;
          let value2 = value.points ?? [],
            colors = value.colors;
          if (
            colors == null ||
            colors.length !== rows * columns ||
            (value2.length !== 0 && value2.length !== colors.length)
          )
            break;
          let items2 = [],
            value3 = 0.25 / Math.max(columns - 1, 1),
            value4 = 0.25 / Math.max(rows - 1, 1);
          for (let number = 0; number < rows; number++)
            for (let number2 = 0; number2 < columns; number2++) {
              let value5 = number * columns + number2,
                value6 = value5 < value2.length ? value2[value5] : void 0,
                value7 = colors[value5 % colors.length],
                value8,
                value9,
                value10,
                value11,
                value12;
              Array.isArray(value6)
                ? (value8 = value6)
                : value6 && typeof value6 == `object`
                  ? ((value8 = value6.position ?? [
                      number2 / Math.max(columns - 1, 1),
                      number / Math.max(rows - 1, 1),
                    ]),
                    (value9 = value6.leftHandle),
                    (value10 = value6.rightHandle),
                    (value11 = value6.topHandle),
                    (value12 = value6.bottomHandle))
                  : (value8 = [number2 / Math.max(columns - 1, 1), number / Math.max(rows - 1, 1)]);
              let options = {
                color: $6(arg1, value7) ?? `#000000`,
                position: value8,
                leftHandle: value9 ?? [-value3, 0],
                rightHandle: value10 ?? [value3, 0],
                topHandle: value11 ?? [0, -value4],
                bottomHandle: value12 ?? [0, value4],
              };
              items2.push(options);
            }
          items.push({
            type: T6.MeshGradient,
            enabled: Q6(arg1, value.enabled) ?? true,
            columns,
            rows,
            points: items2,
            opacityPercent: Z6(arg1, value.opacity, (arg12) => arg12 * 100) ?? 100,
            blendMode: value.blendMode,
          });
          break;
        }
        default: {
          let value2 = type;
          deserializerLogger.error(`Unsupported fill type: ${value2}`);
          break;
        }
      }
    }
  return items;
}

function DUe(arg1, arg2, arg3) {
  if (arg3 == null) return;
  let value = Array.isArray(arg3) ? arg3 : [arg3],
    items = [];
  for (let value2 of value) {
    let type = value2.type;
    switch (type) {
      case `blur`:
        items.push({
          type: v6.LayerBlur,
          radius: Z6(arg1, value2.radius) ?? 0,
          enabled: Q6(arg1, value2.enabled) ?? true,
        });
        break;
      case `shadow`: {
        let value3 = value2.shadowType ?? `outer`;
        switch (value3) {
          case `outer`:
            items.push({
              type: v6.DropShadow,
              enabled: Q6(arg1, value2.enabled) ?? true,
              offsetX: Z6(arg1, value2.offset?.x) ?? 0,
              offsetY: Z6(arg1, value2.offset?.y) ?? 0,
              color: $6(arg1, value2.color) ?? `#000000`,
              radius: Z6(arg1, value2.blur) ?? 0,
              blendMode: value2.blendMode ?? `normal`,
            });
            break;
          case `inner`:
            items.push({
              type: v6.InnerShadow,
              enabled: Q6(arg1, value2.enabled) ?? true,
              offsetX: Z6(arg1, value2.offset?.x) ?? 0,
              offsetY: Z6(arg1, value2.offset?.y) ?? 0,
              color: $6(arg1, value2.color) ?? `#000000`,
              radius: Z6(arg1, value2.blur) ?? 0,
              blendMode: value2.blendMode ?? `normal`,
            });
            break;
          default: {
            let value4 = value3;
            deserializerLogger.error(`Unsupported shadow type: ${value4}`);
            break;
          }
        }
        break;
      }
      case `background_blur`:
        items.push({
          type: v6.BackgroundBlur,
          radius: Z6(arg1, value2.radius) ?? 0,
          enabled: Q6(arg1, value2.enabled) ?? true,
        });
        break;
      case `glass`:
        items.push({
          type: v6.Glass,
          enabled: Q6(arg1, value2.enabled) ?? true,
          tint: $6(arg1, value2.tint) ?? `#00000000`,
          refraction: Z6(arg1, value2.refraction) ?? 0,
          depth: Z6(arg1, value2.depth) ?? 0,
          radius: Z6(arg1, value2.blur) ?? 0,
        });
        break;
      case `shader`:
        items.push({
          type: v6.Shader,
          enabled: Q6(arg1, value2.enabled) ?? true,
          url: eb(arg1, value2.url, (arg12) => Y6(arg12, arg2)) ?? ``,
          uniforms: jUe(value2.uniforms, arg2, arg1),
        });
        break;
      default: {
        let value3 = type;
        deserializerLogger.error(`Unsupported effect type: ${value3}`);
        break;
      }
    }
  }
  return items;
}

function OUe(arg1, arg2) {
  if (arg2 == null) return;
  if (typeof arg2 == `object`)
    return [
      Z6(arg1, arg2.top) ?? 0,
      Z6(arg1, arg2.right) ?? 0,
      Z6(arg1, arg2.bottom) ?? 0,
      Z6(arg1, arg2.left) ?? 0,
    ];
  let value = Z6(arg1, arg2) ?? 0;
  return [value, value, value, value];
}

function kUe(arg1, arg2) {
  if (arg2 != null) {
    if (Array.isArray(arg2)) {
      if (arg2.length === 2) return [Z6(arg1, arg2[0]) ?? 0, Z6(arg1, arg2[1]) ?? 0];
      if (arg2.length === 4)
        return [
          Z6(arg1, arg2[0]) ?? 0,
          Z6(arg1, arg2[1]) ?? 0,
          Z6(arg1, arg2[2]) ?? 0,
          Z6(arg1, arg2[3]) ?? 0,
        ];
    } else if (typeof arg2 == `number` || typeof arg2 == `string`) return Z6(arg1, arg2) ?? 0;
  }
}

function X6(arg1, arg2, arg3, arg4, arg5) {
  if (arg2 !== void 0) {
    if (typeof arg2 == `string` && arg2.startsWith(`$`)) return arg1(arg2.substring(1), arg3);
    if (typeof arg2 === arg4) {
      let value = arg2;
      return arg5 ? arg5(value) : value;
    }
  }
}

function Z6(arg1, arg2, arg3) {
  return X6(arg1, arg2, `number`, `number`, arg3);
}

function Q6(arg1, arg2, arg3) {
  return X6(arg1, arg2, `boolean`, `boolean`, arg3);
}

function $6(arg1, arg2, arg3) {
  return X6(arg1, arg2, `color`, `string`, arg3);
}

function eb(arg1, arg2, arg3) {
  return X6(arg1, arg2, `string`, `string`, arg3);
}

function AUe(arg1, arg2, arg3) {
  return eb(arg1, arg3.url, (arg12) => Y6(arg12, arg2)) ?? ``;
}

function jUe(arg1, arg2, arg3) {
  let result = Object.create(null),
    value = true;
  for (let [value2, value3] of Object.entries(arg1 ?? {}))
    if (typeof value3 == `number` || typeof value3 == `boolean`)
      ((result[value2] = value3), (value = false));
    else if (typeof value3 == `string`) {
      if (value3.startsWith(`$`)) {
        let descriptor = arg3(value3.substring(1));
        descriptor && ((result[value2] = descriptor), (value = false));
      } else
        /^#[0-9a-fA-F]{3,8}$/.test(value3)
          ? ((result[value2] = value3), (value = false))
          : ((result[value2] = Y6(value3, arg2)), (value = false));
    } else
      Array.isArray(value3) &&
        value3.every((item) => typeof item == `number`) &&
        ((result[value2] = value3), (value = false));
  return value ? void 0 : result;
}

function MUe(arg1, arg2) {
  if (Array.isArray(arg2))
    return [
      Z6(arg1, arg2[0]) ?? 0,
      Z6(arg1, arg2[1]) ?? 0,
      Z6(arg1, arg2[2]) ?? 0,
      Z6(arg1, arg2[3]) ?? 0,
    ];
  if (arg2 !== void 0)
    return [Z6(arg1, arg2) ?? 0, Z6(arg1, arg2) ?? 0, Z6(arg1, arg2) ?? 0, Z6(arg1, arg2) ?? 0];
}

function NUe(arg1, arg2) {
  let result = Object.create(null);
  for (let [value, value2] of Object.entries(arg1)) {
    if (typeof value2 == `string`) {
      if (value2.startsWith(`\\$`)) {
        result[value] = value2.substring(1);
        continue;
      }
      if (value2.startsWith(`$`)) {
        let result2 = arg2(value2.substring(1), void 0);
        if (result2 != null) {
          result[value] = result2;
          continue;
        }
      }
    }
    result[value] = value2;
  }
  return result;
}

var PUe = /^(\w+)(?:\((-?[\d.]+)\))?$/;
function FUe(arg1) {
  if (!arg1)
    return {
      sizing: B6.FitContent,
      fallback: 0,
    };
  let result = PUe.exec(arg1);
  if (!result)
    return {
      sizing: B6.FitContent,
      fallback: 0,
    };
  let value = result[1],
    value2 = result[2] ? parseFloat(result[2]) : 0;
  if (Number.isNaN(value2)) {
    let result2 = Error(`Invalid fallback size in sizing behavior: ${arg1}`);
    deserializerLogger.error(result2.message);
    v2(result2);
    value2 = 0;
  }
  switch (value) {
    case `fit_content`:
      return {
        sizing: B6.FitContent,
        fallback: value2,
      };
    case `fill_container`:
      return {
        sizing: B6.FillContainer,
        fallback: value2,
      };
    default:
      return (
        deserializerLogger.error(`Unknown sizing behavior: ${value}`),
        {
          sizing: B6.FitContent,
          fallback: 0,
        }
      );
  }
}

function tb(arg1) {
  return -l3(arg1);
}

function IUe(arg1, arg2) {
  switch (arg1) {
    case J.rotation:
      return tb(arg2);
    case J.opacity:
      return d3(0, arg2, 100) / 100;
    case J.ellipseInnerRadius:
      return arg2 / 100;
    default:
      return arg2;
  }
}

function LUe(arg1) {
  switch (arg1) {
    case `none`:
      return z6.None;
    case `vertical`:
      return z6.Vertical;
    case `horizontal`:
      return z6.Horizontal;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown layout mode: '${value}'`);
      return;
    }
  }
}

function RUe(arg1) {
  switch (arg1) {
    case `start`:
      return V6.Start;
    case `center`:
      return V6.Center;
    case `end`:
      return V6.End;
    case `space_between`:
      return V6.SpaceBetween;
    case `space_around`:
      return V6.SpaceAround;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown justify content: '${value}'`);
      return;
    }
  }
}

function zUe(arg1) {
  switch (arg1) {
    case `start`:
      return H6.Start;
    case `center`:
      return H6.Center;
    case `end`:
      return H6.End;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown align items: '${value}'`);
      return;
    }
  }
}

function BUe(arg1) {
  switch (arg1) {
    case `auto`:
      return U6.Auto;
    case `absolute`:
      return U6.Absolute;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown layout position: '${value}'`);
      return;
    }
  }
}

function VUe(arg1) {
  switch (arg1) {
    case `butt`:
      return K6.Butt;
    case `round`:
      return K6.Round;
    case `square`:
      return K6.Square;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown line cap: '${value}'`);
      return;
    }
  }
}

function HUe(arg1) {
  switch (arg1) {
    case `miter`:
      return G6.Miter;
    case `bevel`:
      return G6.Bevel;
    case `round`:
      return G6.Round;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown line join: '${value}'`);
      return;
    }
  }
}

function UUe(arg1) {
  switch (arg1) {
    case `inner`:
      return W6.Inside;
    case `center`:
      return W6.Center;
    case `outer`:
      return W6.Outside;
    case void 0:
      return;
    default: {
      let value = arg1;
      deserializerLogger.warn(`Unknown stroke alignment: '${value}'`);
      return;
    }
  }
}

var serializerLogger = new Logger(`pencil-editor:serializer`);
function WUe(arg1, arg2) {
  if (arg1 === void 0) return;
  let result = arg1.map((item) => ib(item, arg2));
  if (result[0] === result[1] && result[0] === result[2] && result[0] === result[3]) return result[0];
  let options = {};
  result[0] && (options.top = result[0]);
  result[1] && (options.right = result[1]);
  result[2] && (options.bottom = result[2]);
  result[3] && (options.left = result[3]);
  return options;
}

function GUe(arg1, arg2) {
  return ib(arg1, arg2, (arg12) => {
    let result = Fi.from(arg12);
    result = (result && arg2?.mapShader?.(result)) ?? result;
    return ob(result, arg2?.baseURI)?.toString() ?? arg12;
  });
}

function KUe(arg1, arg2) {
  if (J4(arg1)) return NBe(arg1, (arg12) => KUe(arg12, arg2));
  let result = Fi.from(arg1);
  result = (result && arg2?.mapImage?.(result)) ?? result;
  return ob(result, arg2?.baseURI)?.toString() ?? arg1;
}

function qUe(arg1, arg2) {
  let result = Fi.from(arg1);
  result = (result && arg2?.mapScript?.(result)) ?? result;
  return ob(result, arg2?.baseURI) ?? arg1;
}

function JUe(arg1, arg2) {
  if (arg1 && Object.keys(arg1).length !== 0)
    return Object.fromEntries(
      Object.entries(arg1).map(([value, value2]) =>
        value2 instanceof bT
          ? [value, ib(value2, arg2)]
          : typeof value2 == `string` && !value2.startsWith(`#`)
            ? [value, KUe(value2, arg2)]
            : [value, value2],
      ),
    );
}

function YUe(arg1, arg2) {
  let items = [];
  for (let value of arg1 ?? [])
    switch (value.type) {
      case v6.LayerBlur: {
        let options = {
          type: `blur`,
          radius: ib(value.radius, arg2),
        };
        value.enabled !== true && (options.enabled = ib(value.enabled, arg2));
        items.push(options);
        break;
      }
      case v6.DropShadow: {
        let options = {
          type: `shadow`,
          shadowType: `outer`,
        };
        value.enabled !== true && (options.enabled = ib(value.enabled, arg2));
        options.color = ib(value.color, arg2);
        (value.offsetX !== 0 || value.offsetY !== 0) &&
          (options.offset = {
            x: ib(value.offsetX, arg2),
            y: ib(value.offsetY, arg2),
          });
        value.radius !== 0 && (options.blur = ib(value.radius, arg2));
        value.blendMode && value.blendMode !== `normal` && (options.blendMode = value.blendMode);
        items.push(options);
        break;
      }
      case v6.InnerShadow: {
        let options = {
          type: `shadow`,
          shadowType: `inner`,
        };
        value.enabled !== true && (options.enabled = ib(value.enabled, arg2));
        options.color = ib(value.color, arg2);
        (value.offsetX !== 0 || value.offsetY !== 0) &&
          (options.offset = {
            x: ib(value.offsetX, arg2),
            y: ib(value.offsetY, arg2),
          });
        value.radius !== 0 && (options.blur = ib(value.radius, arg2));
        value.blendMode && value.blendMode !== `normal` && (options.blendMode = value.blendMode);
        items.push(options);
        break;
      }
      case v6.Shader: {
        let options = {
          type: `shader`,
          url: GUe(value.url, arg2),
          uniforms: JUe(value.uniforms, arg2),
        };
        value.enabled !== true && (options.enabled = ib(value.enabled, arg2));
        items.push(options);
        break;
      }
      case v6.Glass: {
        let options = {
          type: `glass`,
        };
        value.enabled !== true && (options.enabled = ib(value.enabled, arg2));
        value.tint !== `#00000000` && (options.tint = ib(value.tint, arg2));
        value.refraction !== 0 && (options.refraction = ib(value.refraction, arg2));
        value.depth !== 0 && (options.depth = ib(value.depth, arg2));
        value.radius !== 0 && (options.blur = ib(value.radius, arg2));
        items.push(options);
        break;
      }
      case v6.BackgroundBlur: {
        let options = {
          type: `background_blur`,
          radius: ib(value.radius, arg2),
        };
        value.enabled !== true && (options.enabled = ib(value.enabled, arg2));
        items.push(options);
        break;
      }
      default: {
        let value2 = value;
        serializerLogger.error(`Unsupported effect type: ${value2}`);
        break;
      }
    }
  if (items.length === 1) return items[0];
  if (items.length > 0) return items;
}

function XUe(arg1) {
  let type = arg1.type;
  switch (type) {
    case T6.RadialGradient:
      return `radial`;
    case T6.AngularGradient:
      return `angular`;
    case T6.LinearGradient:
      return `linear`;
    default:
      throw Error(`Unknown gradient type: ${type}`);
  }
}

function ZUe(arg1, arg2) {
  let items = [];
  for (let value of arg1 ?? []) {
    let type = value.type,
      value2 = value.blendMode && value.blendMode !== `normal` ? value.blendMode : void 0;
    switch (type) {
      case T6.Color: {
        let options = {
          type: `color`,
          color: ib(value.color, arg2),
          enabled: ib(value.enabled, arg2),
          blendMode: value2,
        };
        value.enabled && !options.blendMode ? items.push(options.color) : items.push(options);
        break;
      }
      case T6.RadialGradient:
      case T6.AngularGradient:
      case T6.LinearGradient: {
        let options = {
            type: `gradient`,
            gradientType: XUe(value),
            enabled: ib(value.enabled, arg2),
            opacity:
              value.opacityPercent === 100
                ? void 0
                : ib(value.opacityPercent, arg2, (arg12) => arg12 / 100),
            rotation: ib(value.rotationDegrees, arg2),
            size: {
              width: type === T6.LinearGradient ? void 0 : ib(value.size[0], arg2),
              height: ib(value.size[1], arg2),
            },
            colors: value.stops.map((item) => ({
              color: ib(item.color, arg2),
              position: ib(item.position, arg2),
            })),
            blendMode: value2,
          },
          value3 = value.center[0] !== 0.5,
          value4 = value.center[1] !== 0.5;
        (value3 || value4) &&
          (options.center = {
            x: value3 ? value.center[0] : void 0,
            y: value4 ? value.center[1] : void 0,
          });
        items.push(options);
        break;
      }
      case T6.Image: {
        let options = {
            type: `image`,
            opacity:
              value.opacityPercent === 100
                ? void 0
                : ib(value.opacityPercent, arg2, (arg12) => arg12 / 100),
            enabled: ib(value.enabled, arg2),
            url: value.url === `` ? void 0 : ib(value.url, arg2, (arg12) => KUe(arg12, arg2)),
            mode: sWe(value.mode),
            blendMode: value2,
          },
          transform = value.transform;
        transform != null &&
          (options.transform = [
            transform[0],
            transform[1],
            transform[2],
            transform[3],
            transform[4],
            transform[5],
          ]);
        items.push(options);
        break;
      }
      case T6.Shader: {
        let uniforms = value.uniforms,
          options = {
            type: `shader`,
            opacity:
              value.opacityPercent === 100
                ? void 0
                : ib(value.opacityPercent, arg2, (arg12) => arg12 / 100),
            enabled: ib(value.enabled, arg2),
            url: GUe(value.url, arg2),
            uniforms: JUe(uniforms, arg2),
            blendMode: value2,
          };
        items.push(options);
        break;
      }
      case T6.MeshGradient: {
        let value3 = 0.25 / Math.max(value.columns - 1, 1),
          value4 = 0.25 / Math.max(value.rows - 1, 1),
          items2 = [-value3, 0],
          items3 = [value3, 0],
          items4 = [0, -value4],
          items5 = [0, value4],
          options = {
            type: `mesh_gradient`,
            opacity:
              value.opacityPercent === 100
                ? void 0
                : ib(value.opacityPercent, arg2, (arg12) => arg12 / 100),
            enabled: ib(value.enabled, arg2),
            columns: value.columns,
            rows: value.rows,
            colors: value.points.map((item) => ib(item.color, arg2)),
            points: value.points.map((item) => {
              let result = p3(item.leftHandle, items2, 1e-4),
                result2 = p3(item.rightHandle, items3, 1e-4),
                result3 = p3(item.topHandle, items4, 1e-4),
                result4 = p3(item.bottomHandle, items5, 1e-4),
                handleAction = (arg12) => [
                  Math.round(arg12[0] * 1e4) / 1e4,
                  Math.round(arg12[1] * 1e4) / 1e4,
                ];
              return result && result2 && result3 && result4
                ? handleAction(item.position)
                : {
                    position: handleAction(item.position),
                    leftHandle: result ? void 0 : handleAction(item.leftHandle),
                    rightHandle: result2 ? void 0 : handleAction(item.rightHandle),
                    topHandle: result3 ? void 0 : handleAction(item.topHandle),
                    bottomHandle: result4 ? void 0 : handleAction(item.bottomHandle),
                  };
            }),
            blendMode: value2,
          };
        items.push(options);
        break;
      }
      default: {
        let value3 = type;
        serializerLogger.error(`Unsupported fill type: ${value3}`);
        break;
      }
    }
  }
  if (items.length === 1) return items[0];
  if (items.length > 1) return items;
}

function QUe(arg1, arg2) {
  if (arg1 === void 0) return;
  let result = arg1.map((item) => ib(item, arg2)),
    value = result[0];
  return result[1] === value && result[2] === value && result[3] === value ? value : result;
}

function $Ue(arg1, arg2) {
  if (arg1 !== void 0) {
    let value;
    if (Array.isArray(arg1)) {
      value = [];
      for (let value2 of arg1) value.push(ib(value2, arg2));
      value.length === 4 &&
        value[0] === value[2] &&
        value[1] === value[3] &&
        (value = [value[0], value[1]]);
      value.length === 2 && value[0] === value[1] && (value = value[0]);
    } else value = ib(arg1, arg2);
    return value;
  }
}

function eWe(arg1, arg2, arg3) {
  switch (arg1) {
    case B6.FitContent:
      return `fit_content${arg3 ? `(${arg2})` : ``}`;
    case B6.FillContainer:
      return `fill_container${arg3 ? `(${arg2})` : ``}`;
    default: {
      let value = arg1;
      serializerLogger.error(`Unknown sizing: ${value}`);
      return;
    }
  }
}

function tWe(arg1, arg2, arg3, arg4) {
  switch (arg4) {
    case B6.FitContent:
    case B6.FillContainer:
      return eWe(arg4, arg3, arg2.hasFixedSize(arg1));
    case B6.Fixed:
      return arg3;
    default: {
      let value = arg4;
      serializerLogger.error(`Unknown sizing: ${value}`);
      return arg3;
    }
  }
}

function rb(arg1) {
  return -c3(arg1);
}

function nWe(arg1) {
  return typeof arg1 == `string` && arg1.startsWith(`$`) ? `\\${arg1}` : arg1;
}

function ib(arg1, arg2, arg3) {
  return arg1 instanceof bT
    ? `$${vT(arg1.qualifiedName, arg2?.document)}`
    : nWe(arg3 ? arg3(arg1) : arg1);
}

function rWe(arg1, arg2, arg3) {
  return arg1 === void 0 ? void 0 : ib(arg1, arg2, arg3);
}

function iWe(arg1, arg2) {
  return arg1.length === 1 && (arg1[0].theme?.size ?? 0) === 0
    ? ib(arg1[0].value, arg2)
    : arg1.map(({ value, theme }) => ({
        value: ib(value, arg2),
        theme: theme && oWe(theme, arg2),
      }));
}

function ab(arg1, arg2) {
  return arg1.length === 0
    ? void 0
    : Object.fromEntries(
        arg1.map((item) => [
          vT(item.qualifiedName, arg2?.document),
          {
            type: item.type,
            value: iWe(item.values, arg2),
          },
        ]),
      );
}

function aWe(arg1, arg2) {
  let result = Array.from(arg1).map(([value, value2]) => [
    vT(value, arg2?.document),
    [...value2.values],
  ]);
  return result.length === 0 ? void 0 : Object.fromEntries(result);
}

function oWe(arg1, arg2) {
  let result = Array.from(arg1).map(([value, value2]) => [vT(value, arg2?.document), value2]);
  return result.length === 0 ? void 0 : Object.fromEntries(result);
}

function sWe(arg1) {
  if (arg1 !== void 0)
    switch (arg1) {
      case E6.Cover:
        return `cover`;
      case E6.Contain:
        return `contain`;
      case E6.Stretch:
        return `stretch`;
      default:
        throw Error(`Unknown stretch mode: ${arg1}`);
    }
}

function cWe(arg1, arg2) {
  if (!arg1) return;
  let result = Object.entries(arg1);
  if (result.length === 0) return;
  let result2 = Object.create(null);
  for (let [value, value2] of result) result2[value] = ib(value2, arg2);
  return result2;
}

function ob(arg1, arg2) {
  if (arg1) return arg2 ? (arg1.isRelative ? arg1 : arg1.relativeTo(arg2)).toString() : arg1.toString();
}

function lWe(arg1) {
  if (!arg1.reusable || !arg1.canBeReusable) return;
  let result = j2(arg1);
  if (!result?.variants) return true;
  let result2 = K2(result.variants, arg1.variantClause);
  return result2.size === 0 || Object.fromEntries(result2);
}

function uWe(arg1) {
  switch (arg1) {
    case z6.None:
      return `none`;
    case z6.Vertical:
      return `vertical`;
    case z6.Horizontal:
      return `horizontal`;
    default:
      throw Error(`Unknown layout mode: ${arg1}`);
  }
}

function dWe(arg1) {
  switch (arg1) {
    case V6.Start:
      return `start`;
    case V6.Center:
      return `center`;
    case V6.End:
      return `end`;
    case V6.SpaceBetween:
      return `space_between`;
    case V6.SpaceAround:
      return `space_around`;
    default:
      throw Error(`Unknown justify content: ${arg1}`);
  }
}

function fWe(arg1) {
  switch (arg1) {
    case H6.Start:
      return `start`;
    case H6.Center:
      return `center`;
    case H6.End:
      return `end`;
    default:
      throw Error(`Unknown align items: ${arg1}`);
  }
}

function pWe(arg1) {
  switch (arg1) {
    case U6.Auto:
      return `auto`;
    case U6.Absolute:
      return `absolute`;
    default:
      throw Error(`Unknown layout position: ${arg1}`);
  }
}

function mWe(arg1) {
  switch (arg1) {
    case K6.Butt:
      return `butt`;
    case K6.Round:
      return `round`;
    case K6.Square:
      return `square`;
    default:
      throw Error(`Unknown line cap: ${arg1}`);
  }
}

function hWe(arg1) {
  switch (arg1) {
    case G6.Miter:
      return `miter`;
    case G6.Bevel:
      return `bevel`;
    case G6.Round:
      return `round`;
    default:
      throw Error(`Unknown line join: ${arg1}`);
  }
}

function gWe(arg1) {
  switch (arg1) {
    case W6.Inside:
      return `inner`;
    case W6.Center:
      return `center`;
    case W6.Outside:
      return `outer`;
    default:
      throw Error(`Unknown stroke alignment: ${arg1}`);
  }
}

function _We(arg1) {
  return new _2.default(arg1).rel().round(5).toString();
}

var sb = (function (arg1) {
  arg1[(arg1.Node = 0)] = `Node`;
  arg1[(arg1.Override = 1)] = `Override`;
  return arg1;
})({});
function vWe(arg1, arg2, arg3, arg4) {
  let requirement = arg4.requirement;
  if (requirement === void 0) return false;
  if (requirement.inLayout !== void 0 && arg1.isInLayout() !== requirement.inLayout) return true;
  switch (arg3) {
    case 0:
      return requirement.property !== void 0 && !CWe(arg2, requirement);
    case 1:
      return false;
    default:
      throw Error(`Unknown key form: ${arg3}`);
  }
}

function yWe(arg1, arg2, arg3, arg4, arg5) {
  if (arg4.properties.length === 1) {
    let value = arg2[arg4.properties[0]];
    if (value === void 0) return arg3 === 1 ? SWe(arg4) : void 0;
    if (arg3 === 0 && value === arg4.propertyDefault) return;
  }
  let result = bWe(arg1, arg2, arg4, arg5);
  switch (arg3) {
    case 0:
      return result === void 0 || result === `` || (!arg4.writeDefault && result === arg4.fileDefault)
        ? void 0
        : result;
    case 1:
      return result === void 0 ? SWe(arg4) : result;
    default:
      throw Error(`Unknown key form: ${arg3}`);
  }
}

function cb(arg1, arg2, arg3, arg4) {
  if (arg1.properties.length === 0) return;
  let value = arg3,
    resolveVariable = arg4.resolveVariable,
    value2 = arg1.properties[0],
    value3 = CT[value2],
    value4;
  switch (value2) {
    case J.textContent: {
      let value5 = arg2;
      typeof value5 == `string` && (value4 = value5);
      break;
    }
    case J.name:
    case J.context:
    case J.textAlign:
    case J.textAlignVertical:
    case J.textGrowth:
    case J.fontFamily:
    case J.fontWeight:
    case J.fontStyle:
    case J.iconFontName:
    case J.iconFontFamily:
    case J.fillRule:
    case J.deviceId: {
      let value5 = arg2;
      arg1.variable
        ? (value4 = eb(resolveVariable, value5))
        : typeof value5 == `string` && (value4 = value5);
      break;
    }
    case J.x:
    case J.y:
    case J.opacity:
    case J.fontSize:
    case J.letterSpacing:
    case J.lineHeight:
    case J.iconFontWeight:
    case J.polygonCount:
    case J.ellipseInnerRadius:
    case J.ellipseStartAngle:
    case J.ellipseSweep:
    case J.pageZoom:
    case J.scrollX:
    case J.scrollY:
    case J.layoutChildSpacing: {
      let value5 = arg2;
      arg1.variable
        ? (value4 = Z6(resolveVariable, value5))
        : typeof value5 == `number` && (value4 = value5);
      break;
    }
    case J.enabled:
    case J.flipX:
    case J.flipY:
    case J.clip:
    case J.placeholder:
    case J.layoutIncludeStroke: {
      let value5 = arg2;
      arg1.variable
        ? (value4 = Q6(resolveVariable, value5))
        : typeof value5 == `boolean` && (value4 = value5);
      break;
    }
    case J.noteColor: {
      let value5 = arg2;
      arg1.variable
        ? (value4 = $6(resolveVariable, value5))
        : typeof value5 == `string` && (value4 = value5);
      break;
    }
    case J.rotation:
      value4 = Z6(resolveVariable, arg2, tb);
      break;
    case J.layoutMode:
      value4 = LUe(arg2);
      break;
    case J.layoutJustifyContent:
      value4 = RUe(arg2);
      break;
    case J.layoutAlignItems:
      value4 = zUe(arg2);
      break;
    case J.layoutPosition:
      value4 = BUe(arg2);
      break;
    case J.lineCap:
      value4 = VUe(arg2);
      break;
    case J.lineJoin:
      value4 = HUe(arg2);
      break;
    case J.strokeAlignment:
      value4 = UUe(arg2);
      break;
    case J.metadata:
    case J.pathViewBox:
      arg2 !== null && (value4 = arg2);
      break;
    case J.theme: {
      let value5 = arg2;
      if (typeof value5 != `object` || !value5) return;
      let value6;
      for (let value7 of Object.entries(value5)) {
        let result = arg4.mapTheme(value7);
        result !== void 0 && ((value6 ??= new Map()), value6.set(result[0], result[1]));
      }
      value[value3] = value6;
      return;
    }
    case J.width:
    case J.height: {
      let value5 = arg2,
        value6 = CT[arg1.properties[1]];
      if (arg1.type === `group`) typeof value5 == `string` && (value[value6] = FUe(value5).sizing);
      else if (typeof value5 == `number`) ((value[value3] = value5), (value[value6] = B6.Fixed));
      else if (typeof value5 == `string`) {
        let result = FUe(value5);
        value[value3] = result.fallback;
        value[value6] = result.sizing;
      }
      return;
    }
    case J.fills:
    case J.strokeFills:
      value4 = EUe(resolveVariable, arg4.baseURI, arg2);
      break;
    case J.effects:
      value4 = DUe(resolveVariable, arg4.baseURI, arg2);
      break;
    case J.cornerRadius:
      value4 = MUe(resolveVariable, arg2);
      break;
    case J.strokeWidth:
      value4 = OUe(resolveVariable, arg2);
      break;
    case J.lineDash: {
      let value5 = arg2;
      Array.isArray(value5) && (value[value3] = value5.length === 0 ? void 0 : value5.slice());
      return;
    }
    case J.layoutPadding:
      value4 = kUe(resolveVariable, arg2);
      break;
    case J.pathData: {
      let value5 = arg2;
      typeof value5 == `string` && (value4 = value5);
      break;
    }
    case J.url:
    case J.scriptUri: {
      let value5 = arg2;
      typeof value5 == `string` && (value4 = Y6(value5, arg4.baseURI));
      break;
    }
    case J.scriptInputs: {
      let value5 = arg2;
      typeof value5 == `object` && value5 && (value4 = NUe(value5, resolveVariable));
      break;
    }
    case J.horizontalSizing:
    case J.verticalSizing:
    case J.variant:
      throw Error(`'${arg1.key}' can't start with '${value3}'`);
    default:
      throw Error(`Unhandled node property: ${value2}`);
  }
  value4 !== void 0 && (value[value3] = value4);
}

function bWe(arg1, arg2, arg3, arg4) {
  if (arg3.properties.length === 0) return xWe(arg1, arg3, arg4);
  let value = arg3.properties[0],
    value2 = arg2[value];
  switch (value) {
    case J.name:
    case J.context:
    case J.textContent:
    case J.textAlign:
    case J.textAlignVertical:
    case J.textGrowth:
    case J.fontFamily:
    case J.fontWeight:
    case J.fontStyle:
    case J.iconFontName:
    case J.iconFontFamily:
    case J.fillRule:
    case J.deviceId:
    case J.x:
    case J.y:
    case J.opacity:
    case J.fontSize:
    case J.letterSpacing:
    case J.lineHeight:
    case J.iconFontWeight:
    case J.polygonCount:
    case J.ellipseInnerRadius:
    case J.ellipseStartAngle:
    case J.ellipseSweep:
    case J.pageZoom:
    case J.scrollX:
    case J.scrollY:
    case J.layoutChildSpacing:
    case J.enabled:
    case J.flipX:
    case J.flipY:
    case J.clip:
    case J.placeholder:
    case J.layoutIncludeStroke:
    case J.noteColor:
      return arg3.variable ? rWe(value2, arg4) : value2;
    case J.rotation:
      return rWe(value2, arg4, rb);
    case J.layoutMode:
      return uWe(value2);
    case J.layoutJustifyContent:
      return dWe(value2);
    case J.layoutAlignItems:
      return fWe(value2);
    case J.layoutPosition:
      return pWe(value2);
    case J.lineCap:
      return mWe(value2);
    case J.lineJoin:
      return hWe(value2);
    case J.strokeAlignment:
      return gWe(value2);
    case J.metadata:
    case J.pathViewBox:
      return value2;
    case J.theme: {
      if (arg4?.resolveVariables) return;
      let value3 = value2,
        options = {};
      for (let [value4, value5] of value3) options[value4] = value5;
      return options;
    }
    case J.width:
    case J.height: {
      let value3 = arg2[arg3.properties[1]];
      if (arg3.type === `group`) return value3 === B6.FillContainer ? `fill_container` : `fit_content`;
      let Horizontal = R6.Horizontal;
      value === J.height && (Horizontal = R6.Vertical);
      return tWe(Horizontal, arg1, value2, value3);
    }
    case J.fills:
    case J.strokeFills:
      return ZUe(value2, arg4);
    case J.effects:
      return YUe(value2, arg4);
    case J.cornerRadius: {
      let value3 = value2;
      return arg3.type === `polygon` ? rWe(value3[0], arg4) : QUe(value3, arg4);
    }
    case J.strokeWidth:
      return WUe(value2, arg4);
    case J.lineDash: {
      let value3 = value2;
      return value3.length === 0 ? void 0 : value3.slice();
    }
    case J.layoutPadding:
      return $Ue(value2, arg4);
    case J.pathData:
      return typeof value2 == `string`
        ? (arg4?.includePathGeometry ?? true)
          ? _We(value2)
          : `...`
        : void 0;
    case J.url: {
      let value3 = value2;
      return value3 && (ob(Fi.from(value3), arg4?.baseURI) ?? value3);
    }
    case J.scriptUri: {
      let value3 = value2;
      return value3 && qUe(value3, arg4);
    }
    case J.scriptInputs:
      return cWe(value2, arg4);
    case J.horizontalSizing:
    case J.verticalSizing:
    case J.variant:
      throw Error(`'${arg3.key}' can't start with '${CT[value]}'`);
    default:
      throw Error(`Unhandled node property: ${value}`);
  }
}

function xWe(arg1, arg2, arg3) {
  let key = arg2.key;
  switch (key) {
    case `type`:
      return arg1.schemaType;
    case `id`:
      return yT(arg1.parent == null ? arg1.id : arg1.path, arg3?.document);
    case `reusable`:
      if (arg2.type === `variants`) {
        let variants = arg1.variants;
        if (variants == null) return;
        let options = {};
        for (let [value, value2] of variants) options[value] = [...value2];
        return options;
      }
      return lWe(arg1);
    case `slot`: {
      let slot = arg1.slot;
      if (!slot) return;
      let items = [];
      for (let value of slot) items.push(vT(value, arg3?.document));
      return items;
    }
    default:
      throw Error(`Unhandled node key: ${key}`);
  }
}

function SWe(arg1) {
  switch (arg1.properties[0]) {
    case J.fills:
    case J.strokeFills:
    case J.effects:
    case J.lineDash:
      return [];
    case J.theme:
      return {};
    default:
      return arg1.fileDefault;
  }
}

function CWe(arg1, arg2) {
  let value = arg1[arg2.property];
  return arg2.allowed === void 0
    ? value == null
      ? false
      : !Array.isArray(value) || value.length !== 0
    : arg2.allowed.includes(value);
}

var wWe = {
  type: [],
  id: [],
  name: [J.name],
  x: [J.x],
  y: [J.y],
  context: [J.context],
  theme: [J.theme],
  enabled: [J.enabled],
  opacity: [J.opacity],
  flipX: [J.flipX],
  flipY: [J.flipY],
  layoutPosition: [J.layoutPosition],
  metadata: [J.metadata],
  rotation: [J.rotation],
  width: [J.width, J.horizontalSizing],
  height: [J.height, J.verticalSizing],
  effect: [J.effects],
  stroke: [J.strokeFills],
  strokeWidth: [J.strokeWidth],
  strokeLinecap: [J.lineCap],
  strokeLinejoin: [J.lineJoin],
  strokeAlignment: [J.strokeAlignment],
  strokeDash: [J.lineDash],
  fill: [J.fills],
  cornerRadius: [J.cornerRadius],
  reusable: [],
  layout: [J.layoutMode],
  gap: [J.layoutChildSpacing],
  layoutIncludeStroke: [J.layoutIncludeStroke],
  padding: [J.layoutPadding],
  justifyContent: [J.layoutJustifyContent],
  alignItems: [J.layoutAlignItems],
  clip: [J.clip],
  placeholder: [J.placeholder],
  slot: [],
  innerRadius: [J.ellipseInnerRadius],
  startAngle: [J.ellipseStartAngle],
  sweepAngle: [J.ellipseSweep],
  fillRule: [J.fillRule],
  geometry: [J.pathData],
  viewBox: [J.pathViewBox],
  polygonCount: [J.polygonCount],
  fontFamily: [J.fontFamily],
  fontSize: [J.fontSize],
  fontWeight: [J.fontWeight],
  letterSpacing: [J.letterSpacing],
  fontStyle: [J.fontStyle],
  underline: [],
  lineHeight: [J.lineHeight],
  textAlign: [J.textAlign],
  textAlignVertical: [J.textAlignVertical],
  strikethrough: [],
  href: [],
  content: [J.textContent],
  textGrowth: [J.textGrowth],
  color: [J.noteColor],
  library: [J.iconFontFamily],
  icon: [J.iconFontName],
  weight: [J.iconFontWeight],
  scriptUri: [J.scriptUri],
  inputs: [J.scriptInputs],
  url: [J.url],
  deviceId: [J.deviceId],
  zoom: [J.pageZoom],
  scrollX: [J.scrollX],
  scrollY: [J.scrollY],
};
var TWe = {
  text: [
    `stroke`,
    `strokeWidth`,
    `strokeLinecap`,
    `strokeLinejoin`,
    `strokeAlignment`,
    `strokeDash`,
    `underline`,
    `strikethrough`,
    `href`,
  ],
};
function EWe(arg1) {
  return db(arg1).implemented;
}

function DWe(arg1) {
  return db(arg1).canHaveChildren;
}

function OWe(arg1, arg2) {
  return db(arg1).byKey.get(arg2);
}

function kWe(arg1, arg2) {
  return db(arg1).override[arg2];
}

function AWe(arg1) {
  return db(arg1).supported;
}

function jWe(arg1, arg2, arg3, arg4) {
  for (let value of EWe(arg1)) {
    let value2 = arg2[value.key];
    value2 !== void 0 && cb(value, value2, arg3, arg4);
  }
}

function MWe(arg1, arg2, arg3, arg4, arg5) {
  if (arg3 === void 0) {
    let value = arg4,
      result = NWe(arg1.type);
    for (let value2 of arg2.properties) {
      let value3 = CT[value2];
      value[value3] = result[value3];
    }
  } else cb(arg2, arg3, arg4, arg5);
}

function NWe(arg1) {
  return db(arg1).defaults;
}

function lb(arg1, arg2) {
  return {
    ...NWe(arg1),
    ...arg2,
  };
}

function ub(arg1, arg2) {
  let value;
  value = arg1.type === `variants` ? `frame` : arg1.type;
  let options = {
    ...NWe(arg1.type),
  };
  jWe(arg1.type, arg1, options, arg2);
  return {
    type: value,
    properties: options,
  };
}

var PWe = {
  enabled: true,
  width: 0,
  height: 0,
  x: 0,
  y: 0,
  rotation: 0,
  flipX: false,
  flipY: false,
  clip: false,
  opacity: 1,
  layoutJustifyContent: V6.Start,
  layoutAlignItems: H6.Start,
  layoutMode: z6.None,
  layoutPosition: U6.Auto,
  placeholder: false,
  verticalSizing: B6.Fixed,
  horizontalSizing: B6.Fixed,
  textAlign: `left`,
  textAlignVertical: `top`,
  fontSize: 14,
  letterSpacing: 0,
  fontFamily: `Inter`,
  fontWeight: `normal`,
  fontStyle: `normal`,
  textGrowth: `auto`,
  lineHeight: 0,
};
var FWe = {
  root: {
    keys: [],
    canHaveChildren: true,
    defaults: {},
    supported: wUe,
  },
  broken_ref: {
    keys: [
      {
        key: `id`,
        default: void 0,
        variable: false,
        overridable: false,
        writeDefault: false,
        requires: void 0,
      },
      {
        key: `x`,
        default: 0,
        variable: false,
        overridable: true,
        writeDefault: false,
        requires: {
          key: void 0,
          in: void 0,
          inLayout: false,
        },
      },
      {
        key: `y`,
        default: 0,
        variable: false,
        overridable: true,
        writeDefault: false,
        requires: {
          key: void 0,
          in: void 0,
          inLayout: false,
        },
      },
    ],
    canHaveChildren: false,
    defaults: {
      layoutMode: z6.Horizontal,
      verticalSizing: B6.FillContainer,
      horizontalSizing: B6.FillContainer,
      width: 120,
      height: 90,
    },
    supported: [],
  },
};
var IWe = {
  resolveVariable: () => void 0,
  baseURI: void 0,
  mapTheme: J6,
};
var LWe;
function db(arg1) {
  if (LWe == null) {
    let options = {};
    for (let value of Object.keys(xBe)) options[value] = RWe(value, xBe[value], SBe[value]);
    for (let value of Object.keys(FWe)) {
      let value2 = FWe[value],
        result = RWe(value, value2.keys, value2.canHaveChildren);
      for (let value3 of value2.supported) result.supported[value3] = true;
      Object.assign(result.defaults, value2.defaults);
      options[value] = result;
    }
    LWe = options;
  }
  return LWe[arg1];
}

function RWe(arg1, arg2, arg3) {
  let options = {
    byKey: new Map(),
    implemented: [],
    override: [],
    supported: [],
    defaults: {
      ...PWe,
    },
    canHaveChildren: arg3,
  };
  for (let number = 0; J[number] != null; number++)
    (options.override.push(void 0), options.supported.push(false));
  let value = TWe[arg1],
    items = [];
  for (let value2 of arg2) {
    let value3 = true,
      value4 = wWe[value2.key];
    value?.includes(value2.key) && ((value3 = false), (value4 = []));
    let options2 = {
      key: value2.key,
      type: arg1,
      properties: value4,
      fileDefault: value2.default,
      variable: value2.variable,
      overridable: value2.overridable,
      writeDefault: value2.writeDefault,
      requirement: void 0,
      propertyDefault: void 0,
    };
    options.byKey.set(options2.key, options2);
    value3 &&
      (options.implemented.push(options2),
      value2.requires != null &&
        items.push({
          entry: options2,
          requires: value2.requires,
        }));
    let defaults = options.defaults;
    for (let value5 of options2.properties) {
      options.supported[value5] = true;
      let value6 = CT[value5];
      value6 in defaults || (defaults[value6] = void 0);
      options2.overridable && (options.override[value5] = options2);
    }
    options2.fileDefault !== void 0 &&
      (cb(options2, options2.fileDefault, options.defaults, IWe),
      options2.properties.length === 1 &&
        !options2.writeDefault &&
        (options2.propertyDefault = options.defaults[CT[options2.properties[0]]]));
  }
  for (let { entry, requires } of items) {
    let options2 = {
      inLayout: requires.inLayout,
      property: void 0,
      allowed: void 0,
    };
    if (requires.key != null) {
      let result = options.byKey.get(requires.key);
      if (result.properties.length === 0)
        throw Error(
          `'${entry.key}' of '${arg1}' requires '${requires.key}', which the editor doesn't read`,
        );
      if (((options2.property = result.properties[0]), requires.in != null)) {
        options2.allowed = [];
        for (let value2 of requires.in) {
          let options3 = {};
          cb(result, value2, options3, IWe);
          options2.allowed.push(options3[CT[options2.property]]);
        }
      }
    }
    entry.requirement = options2;
  }
  options.supported[J.variant] = true;
  return options;
}

var zWe = 6;
var BWe = 3e4;
var VWe = 3;
var HWe = 500;
var fb = (function (arg1) {
  arg1[(arg1.Document = 0)] = `Document`;
  arg1[(arg1.Font = 1)] = `Font`;
  arg1[(arg1.Script = 2)] = `Script`;
  arg1[(arg1.ExportAsset = 3)] = `ExportAsset`;
  arg1[(arg1.ImageDetail = 4)] = `ImageDetail`;
  arg1[(arg1.ImageBase = 5)] = `ImageBase`;
  return arg1;
})({});
function UWe(arg1) {
  return arg1.startsWith(`http://`) || arg1.startsWith(`https://`);
}

var WWe = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `AssetFetchError`;
  }
};
var pb = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `AssetUnsupportedUrlError`;
  }
};
var GWe = class {
  constructor(arg1, arg2, value = () => void 0) {
    this.queue = new na(zWe);
    this.fileListeners = new Map();
    this.retryingFetches = 0;
    this.ipc = arg1;
    this.signal = arg2;
    this.getDocumentURI = value;
  }
  isDocumentFolderUrl(arg1) {
    let documentURI = this.getDocumentURI();
    if ((documentURI?.scheme !== `http:` && documentURI?.scheme !== `https:`) || !documentURI.authority)
      return false;
    let result = Fi.from(arg1);
    if (
      result?.scheme?.toLowerCase() !== documentURI.scheme ||
      result.authority?.toLowerCase() !== documentURI.authority.toLowerCase()
    )
      return false;
    let result2 = documentURI.path.substring(0, documentURI.path.lastIndexOf(`/`) + 1);
    return result2.length > 1 && result.path.length > result2.length && result.path.startsWith(result2);
  }
  fetch(arg1, arg2) {
    return d4(this.fetchWithRetry(arg1, arg2), this.signal);
  }
  async fetchWithRetry(arg1, arg2) {
    if (arg1.length === 0) throw new pb(`Empty asset url`);
    let documentURI = this.getDocumentURI(),
      result = Fi.from(arg1),
      value = result?.isRelative && documentURI?.isAbsolute ? result.withBase(documentURI) : result,
      value2 = value?.toString() ?? arg1,
      scheme = value?.scheme;
    switch (scheme) {
      case void 0:
      case `file:`:
      case `http:`:
      case `https:`:
        break;
      case `pencil:`:
        if (value?.authority == null && br(arg1) == null)
          throw new pb(`Unsupported asset url "${arg1}", expected "pencil://"`);
        break;
      default:
        throw new pb(`Unsupported asset url scheme "${scheme}"`);
    }
    for (let number = 1; ; number++) {
      let value3;
      try {
        return UWe(value2) && !this.isDocumentFolderUrl(value2)
          ? await this.queue.add(arg2, async () => {
              try {
                let value5 = await fetch(value2, {
                  signal: AbortSignal.any([AbortSignal.timeout(BWe), this.signal]),
                });
                if (!value5.ok) throw Error(`HTTP error ${value5.status} loading "${value2}"`);
                return await value5.arrayBuffer();
              } catch (error) {
                throw new WWe(`Failed to load "${value2}": ${error}`);
              }
            })
          : await this.readFile(value2, arg2);
      } catch (error) {
        value3 = error;
      }
      if (number >= VWe || this.signal.aborted || !KWe(value3)) throw value3;
      let value4 = HWe * 2 ** (number - 1);
      this.retryingFetches++;
      await new Promise((arg12) => {
        setTimeout(arg12, value4);
      });
      this.retryingFetches--;
    }
  }
  readFile(arg1, arg2) {
    return d4(
      this.queue.add(arg2, () => this.ipc.request(`read-file`, arg1)),
      this.signal,
    );
  }
  async readTextFile(arg1, arg2) {
    let value = await this.readFile(arg1.toString(), arg2);
    return new TextDecoder().decode(value);
  }
  watchFile(arg1, arg2) {
    let result = arg1.toString(),
      result2 = this.fileListeners.get(result);
    result2 ?? ((result2 = new Set()), this.fileListeners.set(result, result2));
    result2.add(arg2);
    this.ipc.request(`watch-file`, result).catch((error) => {
      v2(error);
    });
    return () => {
      let result3 = this.fileListeners.get(result);
      result3 != null && (result3.delete(arg2), result3.size === 0 && this.fileListeners.delete(result));
      this.ipc.request(`unwatch-file`, result).catch((error) => {
        v2(error);
      });
    };
  }
  handleFileChanged(arg1) {
    let result = this.fileListeners.get(arg1);
    if (result == null) return;
    let result2 = Fi.from(arg1);
    if (result2 != null) for (let value of result) value(result2);
  }
};
function KWe(arg1) {
  if (arg1 instanceof Ua)
    switch (arg1.code) {
      case qa.NotFound:
      case qa.NotPermitted:
      case qa.IsFolder:
        return false;
    }
  return true;
}

var qWe = defineMessages({
  relative: {
    id: `properties.code.assetMode.relative`,
    defaultMessage: `Relative paths (in the repo...)`,
  },
  absolute: {
    id: `properties.code.assetMode.absolute`,
    defaultMessage: `Absolute paths (on the disk)`,
  },
  embed: {
    id: `properties.code.assetMode.embed`,
    defaultMessage: `Embed assets (self-contained document)`,
  },
});
var JWe = [
  {
    id: `relative`,
    label: qWe.relative,
  },
  {
    id: `absolute`,
    label: qWe.absolute,
  },
  {
    id: `embed`,
    label: qWe.embed,
  },
];
function YWe(arg1) {
  let result = Wr(arg1);
  return result ? result.mime : XWe(arg1) ? `image/svg+xml` : `application/octet-stream`;
}

function XWe(arg1) {
  let result = new TextDecoder(`utf-8`, {
    fatal: false,
  })
    .decode(arg1.subarray(0, 256))
    .trimStart();
  return result.startsWith(`<svg`) || /^<\?xml[\s\S]*<svg/i.test(result);
}

function ZWe(arg1) {
  let value = new Uint8Array(arg1);
  return `data:${YWe(value)};base64,${Oe(value)}`;
}

function QWe(arg1) {
  return arg1.startsWith(`http://`) || arg1.startsWith(`https://`);
}

function $We(arg1) {
  let result = Fi.from(arg1);
  if (!result || result.isRelative) return arg1;
  let result2 = result.path.split(`/`);
  for (let value = result2.length - 1; value >= 0; value--) {
    let value2 = result2[value];
    if (value2 !== ``) return `assets/${value2}${result.query ?? ``}${result.fragment ?? ``}`;
  }
  return arg1;
}

function eGe(arg1, arg2, arg3) {
  let result = Fi.from(arg1);
  if (!result) return arg1;
  if (result.isRelative)
    return !arg3?.isAbsolute || !arg2?.isAbsolute
      ? arg1
      : eGe(result.withBase(arg2).toString(), arg2, arg3);
  let value = arg3 ?? arg2;
  if (!value?.isAbsolute) return $We(arg1);
  let result2 = result.relativeTo(value);
  return result2.isRelative ? result2.toString() : $We(arg1);
}

function tGe(arg1, arg2) {
  let result = Fi.from(arg1);
  return result
    ? result.isRelative && result.path.startsWith(`/`)
      ? Hi(result.path).toString()
      : result.isRelative && arg2?.isAbsolute
        ? result.withBase(arg2).toString()
        : result.scheme === `file:`
          ? result.toString()
          : arg1
    : arg1;
}

function nGe(arg1) {
  return arg1.assetExportMode === `embed`;
}

async function rGe(arg1, { sceneManager, options, warnings }) {
  let result = Z4(arg1);
  if (result == null)
    return (
      warnings.push({
        message: `Skipped an image that hasn't been generated yet`,
        url: arg1,
      }),
      ``
    );
  arg1 = result;
  let uri = sceneManager.documentManager.document.uri,
    assetExportMode = options.assetExportMode;
  if (QWe(arg1)) {
    if (nGe(options))
      try {
        return ZWe(await sceneManager.resourceLoader.fetch(arg1, fb.ExportAsset));
      } catch (error) {
        warnings.push({
          message: `Failed to embed asset: ${error instanceof Error ? error.message : String(error)}`,
          url: arg1,
        });
        return arg1;
      }
    return arg1;
  }
  switch (assetExportMode) {
    case `embed`:
      try {
        return ZWe(await sceneManager.resourceLoader.fetch(arg1, fb.ExportAsset));
      } catch (error) {
        warnings.push({
          message: `Failed to embed asset: ${error instanceof Error ? error.message : String(error)}`,
          url: arg1,
        });
        return arg1;
      }
    case `relative`:
      return eGe(arg1, uri, options.assetOutputURI);
    case `absolute`:
      return tGe(arg1, uri);
  }
}

function iGe(arg1, { warnings }) {
  warnings.push({
    message: `Complex image fill was rasterized and embedded as a WebP data URL.`,
  });
  return `data:image/webp;base64,${Oe(arg1)}`;
}

async function aGe(arg1, arg2, arg3, arg4) {
  if (arg1.size === 0) return;
  let value = new Map();
  await Promise.all(
    [...arg1].map(async (item) => {
      value.set(
        item,
        await rGe(item, {
          sceneManager: arg2,
          options: arg3,
          warnings: arg4,
        }),
      );
    }),
  );
  return value;
}

var mb = Uint8Array;
var hb = Uint16Array;
var oGe = Int32Array;
var gb = new mb([
  0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0, 0, 0, 0,
]);
var _b = new mb([
  0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13, 0, 0,
]);
var sGe = new mb([16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]);
var cGe = function (arg1, arg2) {
  for (var value = new hb(31), number = 0; number < 31; ++number)
    value[number] = arg2 += 1 << arg1[number - 1];
  for (var value2 = new oGe(value[30]), number = 1; number < 30; ++number)
    for (var value3 = value[number]; value3 < value[number + 1]; ++value3)
      value2[value3] = ((value3 - value[number]) << 5) | number;
  return {
    b: value,
    r: value2,
  };
};
var lGe = cGe(gb, 2);
var uGe = lGe.b;
var dGe = lGe.r;
((uGe[28] = 258), (dGe[258] = 28));
for (var fGe = cGe(_b, 0), pGe = fGe.b, mGe = fGe.r, hGe = new hb(32768), vb = 0; vb < 32768; ++vb) {
  var yb = ((vb & 43690) >> 1) | ((vb & 21845) << 1);
  yb = ((yb & 52428) >> 2) | ((yb & 13107) << 2);
  yb = ((yb & 61680) >> 4) | ((yb & 3855) << 4);
  hGe[vb] = (((yb & 65280) >> 8) | ((yb & 255) << 8)) >> 1;
}
for (
  var bb = function (arg1, arg2, arg3) {
      for (var value = arg1.length, number = 0, value2 = new hb(arg2); number < value; ++number)
        arg1[number] && ++value2[arg1[number] - 1];
      var value3 = new hb(arg2);
      for (number = 1; number < arg2; ++number)
        value3[number] = (value3[number - 1] + value2[number - 1]) << 1;
      var value4;
      if (arg3) {
        value4 = new hb(1 << arg2);
        var value5 = 15 - arg2;
        for (number = 0; number < value; ++number)
          if (arg1[number])
            for (
              var value6 = (number << 4) | arg1[number],
                value7 = arg2 - arg1[number],
                value8 = value3[arg1[number] - 1]++ << value7,
                value9 = value8 | ((1 << value7) - 1);
              value8 <= value9;
              ++value8
            )
              value4[hGe[value8] >> value5] = value6;
      } else
        for (value4 = new hb(value), number = 0; number < value; ++number)
          arg1[number] && (value4[number] = hGe[value3[arg1[number] - 1]++] >> (15 - arg1[number]));
      return value4;
    },
    xb = new mb(288),
    vb = 0;
  vb < 144;
  ++vb
)
  xb[vb] = 8;
for (var vb = 144; vb < 256; ++vb) xb[vb] = 9;
for (var vb = 256; vb < 280; ++vb) xb[vb] = 7;
for (var vb = 280; vb < 288; ++vb) xb[vb] = 8;
for (var Sb = new mb(32), vb = 0; vb < 32; ++vb) Sb[vb] = 5;
var gGe = bb(xb, 9, 0);
var _Ge = bb(xb, 9, 1);
var vGe = bb(Sb, 5, 0);
var yGe = bb(Sb, 5, 1);
var bGe = function (arg1) {
  for (var value = arg1[0], number = 1; number < arg1.length; ++number)
    arg1[number] > value && (value = arg1[number]);
  return value;
};
var Cb = function (arg1, arg2, arg3) {
  var value = (arg2 / 8) | 0;
  return ((arg1[value] | (arg1[value + 1] << 8)) >> (arg2 & 7)) & arg3;
};
var xGe = function (arg1, arg2) {
  var value = (arg2 / 8) | 0;
  return (arg1[value] | (arg1[value + 1] << 8) | (arg1[value + 2] << 16)) >> (arg2 & 7);
};
var SGe = function (arg1) {
  return ((arg1 + 7) / 8) | 0;
};
var wb = function (arg1, arg2, arg3) {
  (arg2 == null || arg2 < 0) && (arg2 = 0);
  (arg3 == null || arg3 > arg1.length) && (arg3 = arg1.length);
  return new mb(arg1.subarray(arg2, arg3));
};
var CGe = [
  `unexpected EOF`,
  `invalid block type`,
  `invalid length/literal`,
  `invalid distance`,
  `stream finished`,
  `no stream handler`,
  ,
  `no callback`,
  `invalid UTF-8 data`,
  `extra field too long`,
  `date not in range 1980-2099`,
  `filename too long`,
  `stream finishing`,
  `invalid zip data`,
];
var Tb = function (arg1, arg2, arg3) {
  var result = Error(arg2 || CGe[arg1]);
  if (((result.code = arg1), Error.captureStackTrace && Error.captureStackTrace(result, Tb), !arg3))
    throw result;
  return result;
};
var wGe = function (arg1, arg2, arg3, arg4) {
  var value = arg1.length,
    value2 = arg4 ? arg4.length : 0;
  if (!value || (arg2.f && !arg2.l)) return arg3 || new mb(0);
  var value3 = !arg3,
    value4 = value3 || arg2.i != 2,
    i = arg2.i;
  value3 && (arg3 = new mb(value * 3));
  var handleAction = function (arg12) {
      var value29 = arg3.length;
      if (arg12 > value29) {
        var value30 = new mb(Math.max(value29 * 2, arg12));
        value30.set(arg3);
        arg3 = value30;
      }
    },
    value5 = arg2.f || 0,
    value6 = arg2.p || 0,
    value7 = arg2.b || 0,
    l = arg2.l,
    d = arg2.d,
    m10 = arg2.m,
    n = arg2.n,
    value8 = value * 8;
  do {
    if (!l) {
      value5 = Cb(arg1, value6, 1);
      var result = Cb(arg1, value6 + 1, 3);
      if (((value6 += 3), !result)) {
        var value9 = SGe(value6) + 4,
          value10 = arg1[value9 - 4] | (arg1[value9 - 3] << 8),
          value11 = value9 + value10;
        if (value11 > value) {
          i && Tb(0);
          break;
        }
        value4 && handleAction(value7 + value10);
        arg3.set(arg1.subarray(value9, value11), value7);
        arg2.b = value7 += value10;
        arg2.p = value6 = value11 * 8;
        arg2.f = value5;
        continue;
      }
      if (result == 1) ((l = _Ge), (d = yGe), (m10 = 9), (n = 5));
      else if (result == 2) {
        var value12 = Cb(arg1, value6, 31) + 257,
          value13 = Cb(arg1, value6 + 10, 15) + 4,
          value14 = value12 + Cb(arg1, value6 + 5, 31) + 1;
        value6 += 14;
        for (var value15 = new mb(value14), value16 = new mb(19), number = 0; number < value13; ++number)
          value16[sGe[number]] = Cb(arg1, value6 + number * 3, 7);
        value6 += value13 * 3;
        for (
          var result2 = bGe(value16),
            value17 = (1 << result2) - 1,
            result3 = bb(value16, result2, 1),
            number = 0;
          number < value14;

        ) {
          var value18 = result3[Cb(arg1, value6, value17)];
          value6 += value18 & 15;
          var value9 = value18 >> 4;
          if (value9 < 16) value15[number++] = value9;
          else {
            var number2 = 0,
              number3 = 0;
            for (
              value9 == 16
                ? ((number3 = 3 + Cb(arg1, value6, 3)), (value6 += 2), (number2 = value15[number - 1]))
                : value9 == 17
                  ? ((number3 = 3 + Cb(arg1, value6, 7)), (value6 += 3))
                  : value9 == 18 && ((number3 = 11 + Cb(arg1, value6, 127)), (value6 += 7));
              number3--;

            )
              value15[number++] = number2;
          }
        }
        var result4 = value15.subarray(0, value12),
          result5 = value15.subarray(value12);
        m10 = bGe(result4);
        n = bGe(result5);
        l = bb(result4, m10, 1);
        d = bb(result5, n, 1);
      } else Tb(1);
      if (value6 > value8) {
        i && Tb(0);
        break;
      }
    }
    value4 && handleAction(value7 + 131072);
    for (var value19 = (1 << m10) - 1, value20 = (1 << n) - 1, value21 = value6; ; value21 = value6) {
      var number2 = l[xGe(arg1, value6) & value19],
        value22 = number2 >> 4;
      if (((value6 += number2 & 15), value6 > value8)) {
        i && Tb(0);
        break;
      }
      if ((number2 || Tb(2), value22 < 256)) arg3[value7++] = value22;
      else if (value22 == 256) {
        value21 = value6;
        l = null;
        break;
      } else {
        var value23 = value22 - 254;
        if (value22 > 264) {
          var number = value22 - 257,
            value24 = gb[number];
          value23 = Cb(arg1, value6, (1 << value24) - 1) + uGe[number];
          value6 += value24;
        }
        var value25 = d[xGe(arg1, value6) & value20],
          value26 = value25 >> 4;
        value25 || Tb(3);
        value6 += value25 & 15;
        var result5 = pGe[value26];
        if (value26 > 3) {
          var value24 = _b[value26];
          result5 += xGe(arg1, value6) & ((1 << value24) - 1);
          value6 += value24;
        }
        if (value6 > value8) {
          i && Tb(0);
          break;
        }
        value4 && handleAction(value7 + 131072);
        var value27 = value7 + value23;
        if (value7 < result5) {
          var value28 = value2 - result5,
            result6 = Math.min(result5, value27);
          for (value28 + value7 < 0 && Tb(3); value7 < result6; ++value7)
            arg3[value7] = arg4[value28 + value7];
        }
        for (; value7 < value27; ++value7) arg3[value7] = arg3[value7 - result5];
      }
    }
    arg2.l = l;
    arg2.p = value21;
    arg2.b = value7;
    arg2.f = value5;
    l && ((value5 = 1), (arg2.m = m10), (arg2.d = d), (arg2.n = n));
  } while (!value5);
  return value7 != arg3.length && value3 ? wb(arg3, 0, value7) : arg3.subarray(0, value7);
};
var Eb = function (arg1, arg2, arg3) {
  arg3 <<= arg2 & 7;
  var value = (arg2 / 8) | 0;
  arg1[value] |= arg3;
  arg1[value + 1] |= arg3 >> 8;
};
var Db = function (arg1, arg2, arg3) {
  arg3 <<= arg2 & 7;
  var value = (arg2 / 8) | 0;
  arg1[value] |= arg3;
  arg1[value + 1] |= arg3 >> 8;
  arg1[value + 2] |= arg3 >> 16;
};
var TGe = function (arg1, arg2) {
  for (var items = [], number = 0; number < arg1.length; ++number)
    arg1[number] &&
      items.push({
        s: number,
        f: arg1[number],
      });
  var value = items.length,
    result = items.slice();
  if (!value)
    return {
      t: jGe,
      l: 0,
    };
  if (value == 1) {
    var value2 = new mb(items[0].s + 1);
    value2[items[0].s] = 1;
    return {
      t: value2,
      l: 1,
    };
  }
  items.sort(function (left, right) {
    return left.f - right.f;
  });
  items.push({
    s: -1,
    f: 25001,
  });
  var value3 = items[0],
    value4 = items[1],
    number2 = 0,
    number3 = 1,
    number4 = 2;
  for (
    items[0] = {
      s: -1,
      f: value3.f + value4.f,
      l: value3,
      r: value4,
    };
    number3 != value - 1;

  )
    ((value3 = items[items[number2].f < items[number4].f ? number2++ : number4++]),
      (value4 =
        items[number2 != number3 && items[number2].f < items[number4].f ? number2++ : number4++]),
      (items[number3++] = {
        s: -1,
        f: value3.f + value4.f,
        l: value3,
        r: value4,
      }));
  for (var s = result[0].s, number = 1; number < value; ++number)
    result[number].s > s && (s = result[number].s);
  var value5 = new hb(s + 1),
    result2 = EGe(items[number3 - 1], value5, 0);
  if (result2 > arg2) {
    var number = 0,
      number5 = 0,
      value6 = result2 - arg2,
      value7 = 1 << value6;
    for (
      result.sort(function (left, right) {
        return value5[right.s] - value5[left.s] || left.f - right.f;
      });
      number < value;
      ++number
    ) {
      var s10 = result[number].s;
      if (value5[s10] > arg2)
        ((number5 += value7 - (1 << (result2 - value5[s10]))), (value5[s10] = arg2));
      else break;
    }
    for (number5 >>= value6; number5 > 0; ) {
      var s11 = result[number].s;
      value5[s11] < arg2 ? (number5 -= 1 << (arg2 - value5[s11]++ - 1)) : ++number;
    }
    for (; number >= 0 && number5; --number) {
      var s12 = result[number].s;
      value5[s12] == arg2 && (--value5[s12], ++number5);
    }
    result2 = arg2;
  }
  return {
    t: new mb(value5),
    l: result2,
  };
};
var EGe = function (arg1, arg2, arg3) {
  return arg1.s == -1
    ? Math.max(EGe(arg1.l, arg2, arg3 + 1), EGe(arg1.r, arg2, arg3 + 1))
    : (arg2[arg1.s] = arg3);
};
var DGe = function (arg1) {
  for (var value = arg1.length; value && !arg1[--value]; );
  for (
    var value2 = new hb(++value),
      number = 0,
      value3 = arg1[0],
      number2 = 1,
      handleAction = function (arg12) {
        value2[number++] = arg12;
      },
      number3 = 1;
    number3 <= value;
    ++number3
  )
    if (arg1[number3] == value3 && number3 != value) ++number2;
    else {
      if (!value3 && number2 > 2) {
        for (; number2 > 138; number2 -= 138) handleAction(32754);
        number2 > 2 &&
          (handleAction(number2 > 10 ? ((number2 - 11) << 5) | 28690 : ((number2 - 3) << 5) | 12305),
          (number2 = 0));
      } else if (number2 > 3) {
        for (handleAction(value3), --number2; number2 > 6; number2 -= 6) handleAction(8304);
        number2 > 2 && (handleAction(((number2 - 3) << 5) | 8208), (number2 = 0));
      }
      for (; number2--; ) handleAction(value3);
      number2 = 1;
      value3 = arg1[number3];
    }
  return {
    c: value2.subarray(0, number),
    n: value,
  };
};
var Ob = function (arg1, arg2) {
  for (var number = 0, number2 = 0; number2 < arg2.length; ++number2)
    number += arg1[number2] * arg2[number2];
  return number;
};
var OGe = function (arg1, arg2, arg3) {
  var value = arg3.length,
    result = SGe(arg2 + 2);
  arg1[result] = value & 255;
  arg1[result + 1] = value >> 8;
  arg1[result + 2] = arg1[result] ^ 255;
  arg1[result + 3] = arg1[result + 1] ^ 255;
  for (var number = 0; number < value; ++number) arg1[result + number + 4] = arg3[number];
  return (result + 4 + value) * 8;
};
var kGe = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11) {
  Eb(arg2, arg11++, arg3);
  ++arg5[256];
  for (
    var result = TGe(arg5, 15),
      t = result.t,
      l = result.l,
      result2 = TGe(arg6, 15),
      t10 = result2.t,
      l10 = result2.l,
      result3 = DGe(t),
      c = result3.c,
      n = result3.n,
      result4 = DGe(t10),
      c10 = result4.c,
      n10 = result4.n,
      value = new hb(19),
      number = 0;
    number < c.length;
    ++number
  )
    ++value[c[number] & 31];
  for (var number = 0; number < c10.length; ++number) ++value[c10[number] & 31];
  for (
    var result5 = TGe(value, 7), t11 = result5.t, l11 = result5.l, number2 = 19;
    number2 > 4 && !t11[sGe[number2 - 1]];
    --number2
  );
  var value2 = (arg10 + 5) << 3,
    value3 = Ob(arg5, xb) + Ob(arg6, Sb) + arg7,
    value4 =
      Ob(arg5, t) +
      Ob(arg6, t10) +
      arg7 +
      14 +
      3 * number2 +
      Ob(value, t11) +
      2 * value[16] +
      3 * value[17] +
      7 * value[18];
  if (arg9 >= 0 && value2 <= value3 && value2 <= value4)
    return OGe(arg2, arg11, arg1.subarray(arg9, arg9 + arg10));
  var value5, value6, value7, value8;
  if ((Eb(arg2, arg11, 1 + (value4 < value3)), (arg11 += 2), value4 < value3)) {
    value5 = bb(t, l, 0);
    value6 = t;
    value7 = bb(t10, l10, 0);
    value8 = t10;
    var result6 = bb(t11, l11, 0);
    Eb(arg2, arg11, n - 257);
    Eb(arg2, arg11 + 5, n10 - 1);
    Eb(arg2, arg11 + 10, number2 - 4);
    arg11 += 14;
    for (var number = 0; number < number2; ++number) Eb(arg2, arg11 + 3 * number, t11[sGe[number]]);
    arg11 += 3 * number2;
    for (var items = [c, c10], number3 = 0; number3 < 2; ++number3)
      for (var value9 = items[number3], number = 0; number < value9.length; ++number) {
        var value10 = value9[number] & 31;
        Eb(arg2, arg11, result6[value10]);
        arg11 += t11[value10];
        value10 > 15 && (Eb(arg2, arg11, (value9[number] >> 5) & 127), (arg11 += value9[number] >> 12));
      }
  } else ((value5 = gGe), (value6 = xb), (value7 = vGe), (value8 = Sb));
  for (var number = 0; number < arg8; ++number) {
    var value11 = arg4[number];
    if (value11 > 255) {
      var value10 = (value11 >> 18) & 31;
      Db(arg2, arg11, value5[value10 + 257]);
      arg11 += value6[value10 + 257];
      value10 > 7 && (Eb(arg2, arg11, (value11 >> 23) & 31), (arg11 += gb[value10]));
      var value12 = value11 & 31;
      Db(arg2, arg11, value7[value12]);
      arg11 += value8[value12];
      value12 > 3 && (Db(arg2, arg11, (value11 >> 5) & 8191), (arg11 += _b[value12]));
    } else (Db(arg2, arg11, value5[value11]), (arg11 += value6[value11]));
  }
  Db(arg2, arg11, value5[256]);
  return arg11 + value6[256];
};
var AGe = new oGe([65540, 131080, 131088, 131104, 262176, 1048704, 1048832, 2114560, 2117632]);
var jGe = new mb(0);
var MGe = function (arg1, arg2, arg3, arg4, arg5, arg6) {
  var value = arg6.z || arg1.length,
    value2 = new mb(arg4 + value + 5 * (1 + Math.ceil(value / 7e3)) + arg5),
    result = value2.subarray(arg4, value2.length - arg5),
    l = arg6.l,
    value3 = (arg6.r || 0) & 7;
  if (arg2) {
    value3 && (result[0] = arg6.r >> 3);
    for (
      var value4 = AGe[arg2 - 1],
        value5 = value4 >> 13,
        value6 = value4 & 8191,
        value7 = (1 << arg3) - 1,
        value8 = arg6.p || new hb(32768),
        value9 = arg6.h || new hb(value7 + 1),
        result2 = Math.ceil(arg3 / 3),
        value10 = 2 * result2,
        handleAction = function (arg12) {
          return (arg1[arg12] ^ (arg1[arg12 + 1] << result2) ^ (arg1[arg12 + 2] << value10)) & value7;
        },
        value11 = new oGe(25e3),
        value12 = new hb(288),
        value13 = new hb(32),
        number = 0,
        number2 = 0,
        value14 = arg6.i || 0,
        number3 = 0,
        value15 = arg6.w || 0,
        number4 = 0;
      value14 + 2 < value;
      ++value14
    ) {
      var result3 = handleAction(value14),
        value16 = value14 & 32767,
        value17 = value9[result3];
      if (((value8[value16] = value17), (value9[result3] = value16), value15 <= value14)) {
        var value18 = value - value14;
        if ((number > 7e3 || number3 > 24576) && (value18 > 423 || !l)) {
          value3 = kGe(
            arg1,
            result,
            0,
            value11,
            value12,
            value13,
            number2,
            number3,
            number4,
            value14 - number4,
            value3,
          );
          number3 = number = number2 = 0;
          number4 = value14;
          for (var number5 = 0; number5 < 286; ++number5) value12[number5] = 0;
          for (var number5 = 0; number5 < 30; ++number5) value13[number5] = 0;
        }
        var number6 = 2,
          number7 = 0,
          value19 = value6,
          value20 = (value16 - value17) & 32767;
        if (value18 > 2 && result3 == handleAction(value14 - value20))
          for (
            var value21 = Math.min(value5, value18) - 1,
              result4 = Math.min(32767, value14),
              result5 = Math.min(258, value18);
            value20 <= result4 && --value19 && value16 != value17;

          ) {
            if (arg1[value14 + number6] == arg1[value14 + number6 - value20]) {
              for (
                var number8 = 0;
                number8 < result5 && arg1[value14 + number8] == arg1[value14 + number8 - value20];
                ++number8
              );
              if (number8 > number6) {
                if (((number6 = number8), (number7 = value20), number8 > value21)) break;
                for (
                  var result6 = Math.min(value20, number8 - 2), number9 = 0, number5 = 0;
                  number5 < result6;
                  ++number5
                ) {
                  var value22 = (value14 - value20 + number5) & 32767,
                    value23 = (value22 - value8[value22]) & 32767;
                  value23 > number9 && ((number9 = value23), (value17 = value22));
                }
              }
            }
            value16 = value17;
            value17 = value8[value16];
            value20 += (value16 - value17) & 32767;
          }
        if (number7) {
          value11[number3++] = 268435456 | (dGe[number6] << 18) | mGe[number7];
          var value24 = dGe[number6] & 31,
            value25 = mGe[number7] & 31;
          number2 += gb[value24] + _b[value25];
          ++value12[257 + value24];
          ++value13[value25];
          value15 = value14 + number6;
          ++number;
        } else ((value11[number3++] = arg1[value14]), ++value12[arg1[value14]]);
      }
    }
    for (value14 = Math.max(value14, value15); value14 < value; ++value14)
      ((value11[number3++] = arg1[value14]), ++value12[arg1[value14]]);
    value3 = kGe(
      arg1,
      result,
      l,
      value11,
      value12,
      value13,
      number2,
      number3,
      number4,
      value14 - number4,
      value3,
    );
    l ||
      ((arg6.r = (value3 & 7) | (result[(value3 / 8) | 0] << 3)),
      (value3 -= 7),
      (arg6.h = value9),
      (arg6.p = value8),
      (arg6.i = value14),
      (arg6.w = value15));
  } else {
    for (var value14 = arg6.w || 0; value14 < value + l; value14 += 65535) {
      var value26 = value14 + 65535;
      value26 >= value && ((result[(value3 / 8) | 0] = l), (value26 = value));
      value3 = OGe(result, value3 + 1, arg1.subarray(value14, value26));
    }
    arg6.i = value;
  }
  return wb(value2, 0, arg4 + SGe(value3) + arg5);
};
var NGe = (function () {
  for (var value = new Int32Array(256), number = 0; number < 256; ++number) {
    for (var value2 = number, number2 = 9; --number2; )
      value2 = (value2 & 1 && -306674912) ^ (value2 >>> 1);
    value[number] = value2;
  }
  return value;
})();
var PGe = function () {
  var value = -1;
  return {
    p: function (arg1) {
      for (var value2 = value, number = 0; number < arg1.length; ++number)
        value2 = NGe[(value2 & 255) ^ arg1[number]] ^ (value2 >>> 8);
      value = value2;
    },
    d: function () {
      return ~value;
    },
  };
};
var FGe = function (arg1, arg2, arg3, arg4, arg5) {
  if (
    !arg5 &&
    ((arg5 = {
      l: 1,
    }),
    arg2.dictionary)
  ) {
    var result = arg2.dictionary.subarray(-32768),
      value = new mb(result.length + arg1.length);
    value.set(result);
    value.set(arg1, result.length);
    arg1 = value;
    arg5.w = result.length;
  }
  return MGe(
    arg1,
    arg2.level == null ? 6 : arg2.level,
    arg2.mem == null
      ? arg5.l
        ? Math.ceil(Math.max(8, Math.min(13, Math.log(arg1.length))) * 1.5)
        : 20
      : 12 + arg2.mem,
    arg3,
    arg4,
    arg5,
  );
};
var IGe = function (arg1, arg2) {
  var options = {};
  for (var value in arg1) options[value] = arg1[value];
  for (var value in arg2) options[value] = arg2[value];
  return options;
};
var kb = function (arg1, arg2) {
  return arg1[arg2] | (arg1[arg2 + 1] << 8);
};
var Ab = function (arg1, arg2) {
  return (arg1[arg2] | (arg1[arg2 + 1] << 8) | (arg1[arg2 + 2] << 16) | (arg1[arg2 + 3] << 24)) >>> 0;
};
var LGe = function (arg1, arg2) {
  return Ab(arg1, arg2) + Ab(arg1, arg2 + 4) * 4294967296;
};
var jb = function (arg1, arg2, arg3) {
  for (; arg3; ++arg2) ((arg1[arg2] = arg3), (arg3 >>>= 8));
};
function RGe(arg1, arg2) {
  return FGe(arg1, arg2 || {}, 0, 0);
}

function zGe(arg1, arg2) {
  return wGe(
    arg1,
    {
      i: 2,
    },
    arg2 && arg2.out,
    arg2 && arg2.dictionary,
  );
}

var BGe = function (arg1, arg2, arg3, arg4) {
  for (var value in arg1) {
    var value2 = arg1[value],
      value3 = arg2 + value,
      value4 = arg4;
    Array.isArray(value2) && ((value4 = IGe(arg4, value2[1])), (value2 = value2[0]));
    ArrayBuffer.isView(value2)
      ? (arg3[value3] = [value2, value4])
      : ((arg3[(value3 += `/`)] = [new mb(0), value4]), BGe(value2, value3, arg3, arg4));
  }
};
var VGe = typeof TextEncoder < `u` && new TextEncoder();
var HGe = typeof TextDecoder < `u` && new TextDecoder();
try {
  HGe.decode(jGe, {
    stream: true,
  });
} catch {}
var UGe = function (arg1) {
  for (var text = ``, number = 0; ; ) {
    var value = arg1[number++],
      value2 = (value > 127) + (value > 223) + (value > 239);
    if (number + value2 > arg1.length)
      return {
        s: text,
        r: wb(arg1, number - 1),
      };
    value2
      ? value2 == 3
        ? ((value =
            (((value & 15) << 18) |
              ((arg1[number++] & 63) << 12) |
              ((arg1[number++] & 63) << 6) |
              (arg1[number++] & 63)) -
            65536),
          (text += String.fromCharCode(55296 | (value >> 10), 56320 | (value & 1023))))
        : value2 & 1
          ? (text += String.fromCharCode(((value & 31) << 6) | (arg1[number++] & 63)))
          : (text += String.fromCharCode(
              ((value & 15) << 12) | ((arg1[number++] & 63) << 6) | (arg1[number++] & 63),
            ))
      : (text += String.fromCharCode(value));
  }
};
function Mb(arg1, arg2) {
  if (arg2) {
    for (var value = new mb(arg1.length), number = 0; number < arg1.length; ++number)
      value[number] = arg1.charCodeAt(number);
    return value;
  }
  if (VGe) return VGe.encode(arg1);
  for (
    var value2 = arg1.length,
      value3 = new mb(arg1.length + (arg1.length >> 1)),
      number2 = 0,
      handleAction = function (arg12) {
        value3[number2++] = arg12;
      },
      number = 0;
    number < value2;
    ++number
  ) {
    if (number2 + 5 > value3.length) {
      var value4 = new mb(number2 + 8 + ((value2 - number) << 1));
      value4.set(value3);
      value3 = value4;
    }
    var result = arg1.charCodeAt(number);
    result < 128 || arg2
      ? handleAction(result)
      : result < 2048
        ? (handleAction(192 | (result >> 6)), handleAction(128 | (result & 63)))
        : result > 55295 && result < 57344
          ? ((result = (65536 + (result & 0xffc00)) | (arg1.charCodeAt(++number) & 1023)),
            handleAction(240 | (result >> 18)),
            handleAction(128 | ((result >> 12) & 63)),
            handleAction(128 | ((result >> 6) & 63)),
            handleAction(128 | (result & 63)))
          : (handleAction(224 | (result >> 12)),
            handleAction(128 | ((result >> 6) & 63)),
            handleAction(128 | (result & 63)));
  }
  return wb(value3, 0, number2);
}

function WGe(arg1, arg2) {
  if (arg2) {
    for (var text = ``, number = 0; number < arg1.length; number += 16384)
      text += String.fromCharCode.apply(null, arg1.subarray(number, number + 16384));
    return text;
  }
  if (HGe) return HGe.decode(arg1);
  var result = UGe(arg1),
    s = result.s,
    text = result.r;
  text.length && Tb(8);
  return s;
}

var GGe = function (arg1, arg2) {
  return arg2 + 30 + kb(arg1, arg2 + 26) + kb(arg1, arg2 + 28);
};
var KGe = function (arg1, arg2, arg3) {
  var result = kb(arg1, arg2 + 28),
    result2 = kb(arg1, arg2 + 30),
    result3 = WGe(arg1.subarray(arg2 + 46, arg2 + 46 + result), !(kb(arg1, arg2 + 8) & 2048)),
    value = arg2 + 46 + result,
    result4 = qGe(
      arg1,
      value,
      result2,
      arg3,
      Ab(arg1, arg2 + 20),
      Ab(arg1, arg2 + 24),
      Ab(arg1, arg2 + 42),
    ),
    value2 = result4[0],
    value3 = result4[1],
    value4 = result4[2];
  return [kb(arg1, arg2 + 10), value2, value3, result3, value + result2 + kb(arg1, arg2 + 32), value4];
};
var qGe = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  var value = arg5 == 0xffffffff,
    value2 = arg6 == 0xffffffff,
    value3 = arg7 == 0xffffffff,
    value4 = arg2 + arg3,
    value5 = value + value2 + value3;
  if (arg4 && value5) {
    for (; arg2 + 4 < value4; arg2 += 4 + kb(arg1, arg2 + 2))
      if (kb(arg1, arg2) == 1)
        return [
          value ? LGe(arg1, arg2 + 4 + 8 * value2) : arg5,
          value2 ? LGe(arg1, arg2 + 4) : arg6,
          value3 ? LGe(arg1, arg2 + 4 + 8 * (value2 + value)) : arg7,
          1,
        ];
    arg4 < 2 && Tb(13);
  }
  return [arg5, arg6, arg7, 0];
};
var Nb = function (arg1) {
  var number = 0;
  if (arg1)
    for (var value in arg1) {
      var value2 = arg1[value].length;
      value2 > 65535 && Tb(9);
      number += value2 + 4;
    }
  return number;
};
var Pb = function (arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
  var value = arg4.length,
    extra = arg3.extra,
    value2 = arg8 && arg8.length,
    result = Nb(extra);
  jb(arg1, arg2, arg7 == null ? 67324752 : 33639248);
  arg2 += 4;
  arg7 != null && ((arg1[arg2++] = 20), (arg1[arg2++] = arg3.os));
  arg1[arg2] = 20;
  arg2 += 2;
  arg1[arg2++] = (arg3.flag << 1) | (arg6 < 0 && 8);
  arg1[arg2++] = arg5 && 8;
  arg1[arg2++] = arg3.compression & 255;
  arg1[arg2++] = arg3.compression >> 8;
  var value3 = new Date(arg3.mtime == null ? Date.now() : arg3.mtime),
    value4 = value3.getFullYear() - 1980;
  if (
    ((value4 < 0 || value4 > 119) && Tb(10),
    jb(
      arg1,
      arg2,
      (value4 << 25) |
        ((value3.getMonth() + 1) << 21) |
        (value3.getDate() << 16) |
        (value3.getHours() << 11) |
        (value3.getMinutes() << 5) |
        (value3.getSeconds() >> 1),
    ),
    (arg2 += 4),
    arg6 != -1 &&
      (jb(arg1, arg2, arg3.crc),
      jb(arg1, arg2 + 4, arg6 < 0 ? -arg6 - 2 : arg6),
      jb(arg1, arg2 + 8, arg3.size)),
    jb(arg1, arg2 + 12, value),
    jb(arg1, arg2 + 14, result),
    (arg2 += 16),
    arg7 != null &&
      (jb(arg1, arg2, value2), jb(arg1, arg2 + 6, arg3.attrs), jb(arg1, arg2 + 10, arg7), (arg2 += 14)),
    arg1.set(arg4, arg2),
    (arg2 += value),
    result)
  )
    for (var value5 in extra) {
      var value6 = extra[value5],
        value7 = value6.length;
      jb(arg1, arg2, +value5);
      jb(arg1, arg2 + 2, value7);
      arg1.set(value6, arg2 + 4);
      arg2 += 4 + value7;
    }
  value2 && (arg1.set(arg8, arg2), (arg2 += value2));
  return arg2;
};
var JGe = function (arg1, arg2, arg3, arg4, arg5) {
  jb(arg1, arg2, 0x6054b50);
  jb(arg1, arg2 + 8, arg3);
  jb(arg1, arg2 + 10, arg3);
  jb(arg1, arg2 + 12, arg4);
  jb(arg1, arg2 + 16, arg5);
};
var YGe = (function () {
  function handleAction(arg1) {
    this.filename = arg1;
    this.c = PGe();
    this.size = 0;
    this.compression = 0;
  }
  handleAction.prototype.process = function (arg1, arg2) {
    this.ondata(null, arg1, arg2);
  };
  handleAction.prototype.push = function (arg1, arg2) {
    this.ondata || Tb(5);
    this.c.p(arg1);
    this.size += arg1.length;
    arg2 && (this.crc = this.c.d());
    this.process(arg1, arg2 || false);
  };
  return handleAction;
})();
var XGe = (function () {
  function handleAction(arg1) {
    this.ondata = arg1;
    this.u = [];
    this.d = 1;
  }
  handleAction.prototype.add = function (arg1) {
    var value = this;
    if ((this.ondata || Tb(5), this.d & 2)) this.ondata(Tb(4 + (this.d & 1) * 8, 0, 1), null, false);
    else {
      var result = Mb(arg1.filename),
        value2 = result.length,
        comment = arg1.comment,
        value3 = comment && Mb(comment),
        value4 = value2 != arg1.filename.length || (value3 && comment.length != value3.length),
        value5 = value2 + Nb(arg1.extra) + 30;
      value2 > 65535 && this.ondata(Tb(11, 0, 1), null, false);
      var value6 = new mb(value5);
      Pb(value6, 0, arg1, result, value4, -1);
      var items = [value6],
        handleAction2 = function () {
          for (var number2 = 0, value8 = items; number2 < value8.length; number2++) {
            var value9 = value8[number2];
            value.ondata(null, value9, false);
          }
          items = [];
        },
        d = this.d;
      this.d = 0;
      var value7 = this.u.length,
        result2 = IGe(arg1, {
          f: result,
          u: value4,
          o: value3,
          t: function () {
            arg1.terminate && arg1.terminate();
          },
          r: function () {
            if ((handleAction2(), d)) {
              var value8 = value.u[value7 + 1];
              value8 ? value8.r() : (value.d = 1);
            }
            d = 1;
          },
        }),
        number = 0;
      arg1.ondata = function (arg12, arg2, arg3) {
        if (arg12) (value.ondata(arg12, arg2, arg3), value.terminate());
        else if (((number += arg2.length), items.push(arg2), arg3)) {
          var value8 = new mb(16);
          jb(value8, 0, 0x8074b50);
          jb(value8, 4, arg1.crc);
          jb(value8, 8, number);
          jb(value8, 12, arg1.size);
          items.push(value8);
          result2.c = number;
          result2.b = value5 + number + 16;
          result2.crc = arg1.crc;
          result2.size = arg1.size;
          d && result2.r();
          d = 1;
        } else d && handleAction2();
      };
      this.u.push(result2);
    }
  };
  handleAction.prototype.end = function () {
    var value = this;
    this.d & 2
      ? this.ondata(Tb(4 + (this.d & 1) * 8, 0, 1), null, true)
      : (this.d
          ? this.e()
          : this.u.push({
              r: function () {
                value.d & 1 && (value.u.splice(-1, 1), value.e());
              },
              t: function () {},
            }),
        (this.d = 3));
  };
  handleAction.prototype.e = function () {
    for (
      var number = 0, number2 = 0, number3 = 0, number4 = 0, u = this.u;
      number4 < u.length;
      number4++
    ) {
      var value = u[number4];
      number3 += 46 + value.f.length + Nb(value.extra) + (value.o ? value.o.length : 0);
    }
    for (var value2 = new mb(number3 + 22), number5 = 0, u10 = this.u; number5 < u10.length; number5++) {
      var value = u10[number5];
      Pb(value2, number, value, value.f, value.u, -value.c - 2, number2, value.o);
      number += 46 + value.f.length + Nb(value.extra) + (value.o ? value.o.length : 0);
      number2 += value.b;
    }
    JGe(value2, number, this.u.length, number3, number2);
    this.ondata(null, value2, true);
    this.d = 2;
  };
  handleAction.prototype.terminate = function () {
    for (var number = 0, u = this.u; number < u.length; number++) u[number].t();
    this.d = 2;
  };
  return handleAction;
})();
function ZGe(arg1, arg2) {
  arg2 ||= {};
  var options = {},
    items = [];
  BGe(arg1, ``, options, arg2);
  var number = 0,
    number2 = 0;
  for (var value in options) {
    var value2 = options[value],
      value3 = value2[0],
      value4 = value2[1],
      value5 = value4.level == 0 ? 0 : 8,
      result = Mb(value),
      value6 = result.length,
      comment = value4.comment,
      value7 = comment && Mb(comment),
      value8 = value7 && value7.length,
      result2 = Nb(value4.extra);
    value6 > 65535 && Tb(11);
    var value9 = value5 ? RGe(value3, value4) : value3,
      value10 = value9.length,
      result3 = PGe();
    result3.p(value3);
    items.push(
      IGe(value4, {
        size: value3.length,
        crc: result3.d(),
        c: value9,
        f: result,
        m: value7,
        u: value6 != value.length || (value7 && comment.length != value8),
        o: number,
        compression: value5,
      }),
    );
    number += 30 + value6 + result2 + value10;
    number2 += 76 + 2 * (value6 + result2) + (value8 || 0) + value10;
  }
  for (
    var value11 = new mb(number2 + 22), value12 = number, value13 = number2 - number, number3 = 0;
    number3 < items.length;
    ++number3
  ) {
    var result = items[number3];
    Pb(value11, result.o, result, result.f, result.u, result.c.length);
    var value14 = 30 + result.f.length + Nb(result.extra);
    value11.set(result.c, result.o + value14);
    Pb(value11, number, result, result.f, result.u, result.c.length, result.o, result.m);
    number += 16 + value14 + (result.m ? result.m.length : 0);
  }
  JGe(value11, number, items.length, value13, value12);
  return value11;
}

function QGe(arg1, arg2) {
  for (var options = {}, value = arg1.length - 22; Ab(arg1, value) != 0x6054b50; --value)
    (!value || arg1.length - value > 65558) && Tb(13);
  var result = kb(arg1, value + 8);
  if (!result) return {};
  var result2 = Ab(arg1, value + 16),
    value2 = Ab(arg1, value - 20) == 0x7064b50;
  if (value2) {
    var result3 = Ab(arg1, value - 12);
    value2 = Ab(arg1, result3) == 0x6064b50;
    value2 && ((result = Ab(arg1, result3 + 32)), (result2 = Ab(arg1, result3 + 48)));
  }
  for (var value3 = arg2 && arg2.filter, number = 0; number < result; ++number) {
    var result4 = KGe(arg1, result2, value2),
      value4 = result4[0],
      value5 = result4[1],
      value6 = result4[2],
      value7 = result4[3],
      value8 = result4[4],
      result5 = GGe(arg1, result4[5]);
    result2 = value8;
    (!value3 ||
      value3({
        name: value7,
        size: value5,
        originalSize: value6,
        compression: value4,
      })) &&
      (value4
        ? value4 == 8
          ? (options[value7] = zGe(arg1.subarray(result5, result5 + value5), {
              out: new mb(value6),
            }))
          : Tb(14, `unknown compression type ` + value4)
        : (options[value7] = wb(arg1, result5, result5 + value5)));
  }
  return options;
}

function $Ge() {
  return /[<>:"/\\|?*\u0000-\u001F]|[. ]$/g;
}

function eKe() {
  return /^(con|prn|aux|nul|com\d|lpt\d)$/i;
}

var tKe = 100;
var nKe = /^\.+(\\|\/)|^\.+$/;
var Fb = /[. ]+$/;
var rKe = /[\p{Control}\p{Format}\p{Zl}\p{Zp}\uFFF0-\uFFFF]/gu;
var iKe = /[\p{Control}\p{Format}\p{Zl}\p{Zp}\uFFF0-\uFFFF]/u;
var aKe = (arg1) => arg1 === `‍`;
var oKe = /([<>:"/\\|?*\u0000-\u001F]){2,}/g;
var sKe = /[<>:"/\\|?*\u0000-\u001F]/;
var cKe = /[\t\n\r\u00A0\u1680\u2000-\u200A\u202F\u205F\u3000]+/g;
var lKe;
function uKe() {
  lKe ??= new Intl.Segmenter(void 0, {
    granularity: `grapheme`,
  });
  return lKe;
}

function dKe(arg1, arg2) {
  if (arg1.length <= arg2) return arg1;
  let result = arg1.lastIndexOf(`.`);
  if (result === -1) return pKe(arg1, arg2);
  let result2 = arg1.slice(0, result),
    result3 = arg1.slice(result);
  return pKe(result2, Math.max(0, arg2 - result3.length)).replace(/ +$/, ``) + result3;
}

function fKe(arg1, value = {}) {
  if (typeof arg1 != `string`) throw TypeError(`Expected a string`);
  let value2 = value.replacement ?? `!`,
    result = sKe.test(value2),
    result2 = [...value2].some((item) => iKe.test(item) && !aKe(item));
  if (result || result2) throw Error(`Replacement string cannot contain reserved filename characters`);
  arg1 = arg1.normalize(`NFC`);
  arg1 = arg1.replaceAll(cKe, ` `);
  value2.length > 0 && (arg1 = arg1.replaceAll(oKe, `$1`));
  arg1 = arg1.replace(Fb, ``);
  arg1 = arg1.replace(nKe, value2);
  arg1 = arg1.replace($Ge(), value2);
  arg1 = arg1.replaceAll(rKe, (arg12) => (aKe(arg12) ? arg12 : value2));
  arg1 = arg1.replace(Fb, ``);
  arg1.length === 0 &&
    ((arg1 = value2.replace(Fb, ``)), arg1.length === 0 && value2.length > 0 && (arg1 = `!`));
  let value3 = typeof value.maxLength == `number` ? value.maxLength : tKe;
  arg1 = dKe(arg1, value3);
  arg1 = arg1.replace(Fb, ``);
  eKe().test(arg1) && (arg1 += value2);
  return arg1;
}

function pKe(arg1, arg2) {
  if (arg1.length <= arg2) return arg1;
  let number = 0,
    text = ``;
  for (let { segment } of uKe().segment(arg1)) {
    let value = number + segment.length;
    if (value > arg2) break;
    text += segment;
    number = value;
  }
  return text;
}

var Ib = (function (arg1) {
  arg1[(arg1.PNG = 0)] = `PNG`;
  arg1[(arg1.JPEG = 1)] = `JPEG`;
  arg1[(arg1.WEBP = 2)] = `WEBP`;
  arg1[(arg1.PDF = 3)] = `PDF`;
  arg1[(arg1.SVG = 4)] = `SVG`;
  return arg1;
})({});
var Lb = (function (arg1) {
  arg1[(arg1.Max = 0)] = `Max`;
  arg1[(arg1.Fit = 1)] = `Fit`;
  return arg1;
})({});
function Rb(arg1) {
  return Math.round(arg1 * 1e3) / 1e3;
}

function zb(arg1) {
  return `${Rb(arg1)}px`;
}

function Bb(arg1) {
  switch (arg1) {
    case `normal`:
      return `normal`;
    case `darken`:
      return `darken`;
    case `multiply`:
      return `multiply`;
    case `screen`:
      return `screen`;
    case `overlay`:
      return `overlay`;
    case `difference`:
      return `difference`;
    case `exclusion`:
      return `exclusion`;
    case `hue`:
      return `hue`;
    case `saturation`:
      return `saturation`;
    case `color`:
      return `color`;
    case `luminosity`:
      return `luminosity`;
    case `linearBurn`:
      return `multiply`;
    case `colorBurn`:
      return `color-burn`;
    case `light`:
      return `lighten`;
    case `linearDodge`:
      return `plus-lighter`;
    case `colorDodge`:
      return `color-dodge`;
    case `softLight`:
      return `soft-light`;
    case `hardLight`:
      return `hard-light`;
    default:
      throw Error(`Unhandled blend mode: ${arg1}`);
  }
}

function Vb(arg1) {
  return arg1.replace(/\\/g, `\\\\`).replace(/'/g, `\\'`).replace(/"/g, `\\"`);
}

var mKe = new Set([`default`, `inherit`, `initial`, `revert`, `revert-layer`, `unset`]);
var hKe = new Set([
  `cursive`,
  `emoji`,
  `fangsong`,
  `fantasy`,
  `math`,
  `monospace`,
  `sans-serif`,
  `serif`,
  `system-ui`,
  `ui-monospace`,
  `ui-rounded`,
  `ui-sans-serif`,
  `ui-serif`,
]);
function gKe(arg1) {
  return !arg1 || mKe.has(arg1.toLowerCase()) ? false : /^-?[a-zA-Z_][a-zA-Z0-9_-]*$/.test(arg1);
}

function _Ke(arg1) {
  return gKe(arg1) && !hKe.has(arg1.toLowerCase()) ? arg1 : `"${arg1.replace(/"/g, `\\"`)}"`;
}

function Hb(arg1, arg2) {
  return {
    writer: arg1,
    node: arg2,
    properties: arg2.properties.resolved,
  };
}

function vKe(arg1) {
  return {
    enabled: true,
    type: T6.Image,
    url: Y4(arg1),
    mode: E6.Cover,
    opacityPercent: 100,
  };
}

function Ub(arg1, arg2, arg3) {
  let result = vKe(arg3);
  for (let value of arg2) {
    if (arg3.operation === q4.GenerateImage) {
      arg1.update(value, {
        fills: [result],
      });
      continue;
    }
    let items = [];
    for (let value2 of value.properties.fills ?? []) {
      let result2 = SKe(value2);
      result2 != null && items.push(result2);
    }
    items.push(result);
    arg1.update(value, {
      fills: items,
    });
  }
}

function yKe(arg1, arg2, arg3, arg4) {
  let result = CKe(arg2.properties.fills, arg3, arg4);
  result != null &&
    arg1.update(arg2, {
      fills: result,
    });
  let result2 = CKe(arg2.properties.strokeFills, arg3, arg4);
  result2 != null &&
    arg1.update(arg2, {
      strokeFills: result2,
    });
}

function bKe(arg1, arg2, arg3) {
  let fills = arg2.properties.fills;
  if (fills == null) return;
  let items = [];
  for (let value of fills) wKe(value, arg3) || items.push(value);
  items.length !== fills.length &&
    arg1.update(arg2, {
      fills: items,
    });
}

function Wb(arg1, arg2) {
  let { fills, strokeFills } = arg1.properties.resolved;
  TKe(fills, arg2);
  TKe(strokeFills, arg2);
}

function xKe(arg1) {
  let value = false;
  Wb(arg1, (arg12) => {
    value ||= X4(arg12) != null;
  });
  return value;
}

function SKe(arg1) {
  if (arg1.type !== T6.Image || typeof arg1.url != `string` || !J4(arg1.url)) return arg1;
  let result = X4(arg1.url),
    value = result == null ? void 0 : IBe(result);
  if (value != null)
    return {
      ...arg1,
      url: value,
    };
}

function CKe(arg1, arg2, arg3) {
  if (arg1 == null) return;
  let value = arg3 ?? ``,
    handleAction = (arg12) => (arg12 === arg2 ? value : void 0),
    value2 = false,
    items = [];
  for (let value3 of arg1) {
    if (arg3 == null && value3.type === T6.Image && value3.url === arg2) {
      value2 = true;
      continue;
    }
    let result = gUe(value3, handleAction);
    result !== value3 && (value2 = true);
    items.push(result);
  }
  return value2 ? items : void 0;
}

function wKe(arg1, arg2) {
  if (arg1.type !== T6.Image || typeof arg1.url != `string`) return false;
  let result = X4(arg1.url);
  return result != null && MBe(result.operation) === arg2;
}

function TKe(arg1, arg2) {
  if (arg1 != null)
    for (let value of arg1)
      switch (value.type) {
        case T6.Image:
          typeof value.url == `string` && J4(value.url) && arg2(value.url);
          break;
        case T6.Shader: {
          let uniforms = value.uniforms;
          if (uniforms != null)
            for (let value2 in uniforms) {
              let value3 = uniforms[value2];
              typeof value3 == `string` && J4(value3) && arg2(value3);
            }
          break;
        }
        case T6.Color:
        case T6.LinearGradient:
        case T6.RadialGradient:
        case T6.AngularGradient:
        case T6.MeshGradient:
          break;
        default:
          throw Error(`Unhandled fill type ${value}`);
      }
}

var EKe = `#D480FF`;
var Gb = {
  LIGHT_BLUE: u6(Ze.LIGHT_BLUE),
  GRAY: u6(`#AAAAAA`),
  MAGENTA: u6(EKe),
  PURPLE: u6(Ze.PURPLE),
  GREEN: u6(`#00C48C`),
  BROWSER_BORDER_LIGHT: u6(`#a1a1aa`),
  BROWSER_BORDER_DARK: u6(`#52525b`),
  SNAP: u6(`#F24518`),
  WHITE: u6(`#FFFFFF`),
};
function DKe(arg1) {
  return QHe(arg1, {
    deltaL: -0.06,
  });
}

function OKe(arg1) {
  return arg1.componentState?.consultedNames;
}

var Kb = class {
  constructor() {
    this.known = new Map();
  }
  of(arg1, arg2, arg3) {
    let text = `${arg2.prototype.node.localID}/${arg2.resolvedPrototype?.localID}/${arg1.prototype.node.localID}`,
      result = this.known.get(text);
    if (!result) {
      let items = [];
      result = {
        overriding: hIe(arg1, arg2, (arg12, arg22) => items.push([arg12, arg22])),
        consulted: items,
      };
      this.known.set(text, result);
    }
    if (arg3) for (let [value, value2] of result.consulted) arg3(value, value2);
    return result.overriding;
  }
  clear() {
    this.known.clear();
  }
};
function kKe(arg1, arg2, arg3) {
  let node = arg1.prototype?.node,
    result = rIe(arg1),
    result2 = N2(arg1);
  if (!result) {
    let value4 = result2 ? F2(arg1) : node;
    return (arg12) => (arg12 === `variant` && result2 ? node : value4);
  }
  let value = arg3 ? arg3.of(arg1, result, arg2) : hIe(arg1, result, arg2),
    value2 = result === arg1 || result2,
    value3 = arg1 === result ? F2(result) : node,
    result3 = value.map((item) => item.prototype?.overriddenProperties);
  return (arg12) => {
    if (arg12 === `variant` && value2) return node;
    for (let number = 0; number < value.length; number++)
      if (result3[number]?.has(arg12)) return value[number];
    return value3;
  };
}

function AKe(arg1, arg2, arg3) {
  return kKe(arg1, void 0, arg3)(arg2);
}

function qb(arg1, arg2) {
  if (
    (arg2(arg1),
    (arg1.type === `frame` ||
      arg1.type === `variants` ||
      arg1.type === `group` ||
      arg1.type === `page`) &&
      arg1.children)
  )
    for (let value of arg1.children) qb(value, arg2);
  else if (arg1.type === `ref`) {
    let result = Yb(arg1);
    if (result) for (let value of result) qb(value, arg2);
    else if (arg1.descendants)
      for (let [value, value2] of Object.entries(arg1.descendants))
        if (Jb(value2)) qb(value2, arg2);
        else {
          let result2 = Yb(value2);
          if (result2) for (let value3 of result2) qb(value3, arg2);
        }
  }
}

function Jb(arg1) {
  return `type` in arg1;
}

function Yb(arg1) {
  return `children` in arg1 ? arg1.children : void 0;
}

var nodeSerializerLogger = new Logger(`pencil-editor:node-serializer`);
function Xb(arg1, arg2) {
  if (!arg2?.resolveInstances && arg1.prototype?.node)
    return (
      arg2?.checkStructure &&
        !LKe(arg1) &&
        nodeSerializerLogger.error(
          `Instance ${arg1.path} has different structure than its prototype ${arg1.prototype.node.path}, which is not allowed.`,
        ),
      PKe(
        arg1,
        {
          id: vT(arg1.id, arg2?.document),
          type: `ref`,
          reusable: lWe(arg1),
          ref: zKe(arg1, arg2?.document),
        },
        arg2,
      )
    );
  let result = MKe(arg1, arg2);
  if (DWe(arg1.schemaType) && arg1.children.length !== 0) {
    if (arg2?.maxDepth === void 0 || arg2.maxDepth > 0) {
      let items = [];
      for (let value of arg1.children)
        items.push(
          Xb(value, {
            ...arg2,
            maxDepth: arg2?.maxDepth && arg2.maxDepth - 1,
          }),
        );
      result.children = items;
    } else result.children = `...`;
  }
  return result;
}

function MKe(arg1, arg2) {
  let value;
  value = arg1.type === `broken_ref` ? NKe(arg1, arg2) : {};
  let result = BKe(arg1, arg2);
  for (let value2 of EWe(arg1.schemaType)) {
    if (vWe(arg1, result, sb.Node, value2)) continue;
    let result2 = yWe(arg1, result, sb.Node, value2, arg2);
    result2 === void 0
      ? value[value2.key] !== void 0 && delete value[value2.key]
      : (value[value2.key] = result2);
  }
  return value;
}

function NKe(arg1, arg2) {
  let result = structuredClone(arg1.data),
    document2 = arg2?.document;
  qb(result, (arg12) => {
    switch (((arg12.id = vT(arg12.id, document2)), arg12.type)) {
      case `frame`:
        if (Array.isArray(arg12.slot))
          for (let number = 0; number < arg12.slot.length; number++)
            arg12.slot[number] = vT(arg12.slot[number], document2);
        break;
      case `ref`:
        if (((arg12.ref = yT(arg12.ref, document2)), arg12.descendants != null)) {
          let options = {};
          for (let value in arg12.descendants) options[yT(value, document2)] = arg12.descendants[value];
          arg12.descendants = options;
        }
    }
  });
  return result;
}

function PKe(arg1, arg2, arg3, arg4) {
  if (!arg1.prototype?.node) throw Error(`Node has no prototype!`);
  FKe(arg1, void 0, arg2, arg3, arg4);
  let value = arg3?.resolveScripts ? DIe(arg1) : DIe(arg1, IKe);
  for (let [value2, value3] of value) FKe(value3, yT(value2, arg3?.document), arg2, arg3, void 0);
  return arg2;
}

function FKe(arg1, arg2, arg3, arg4, arg5) {
  if (arg2 && arg1.isUnique) {
    arg3.descendants ??= {};
    arg3.descendants[arg2] = Xb(arg1, arg4);
    return;
  }
  let value = arg1.prototype;
  if (value == null) throw Error(`${arg1.id} inside an instance has no prototype`);
  let overriddenProperties = value.overriddenProperties;
  if (overriddenProperties != null) {
    let result = BKe(arg1, arg4),
      items = [];
    for (let value3 of overriddenProperties) {
      if (value3 === `variant`) {
        let variant = arg1.properties.variant;
        if (variant != null && variant.size !== 0) {
          let options = {};
          for (let [value4, value5] of variant) options[value4] = value5;
          Zb(arg3, arg2).variant = options;
        } else value.node.properties.variant?.size && (Zb(arg3, arg2).variant = {});
        continue;
      }
      let result2 = kWe(arg1.type, J[value3]);
      if (
        result2 == null ||
        items.includes(result2) ||
        (items.push(result2), vWe(arg1, result, sb.Override, result2))
      )
        continue;
      let result3 = yWe(arg1, result, sb.Override, result2, arg4);
      result3 !== void 0 && ((Zb(arg3, arg2)[result2.key] = result3), arg5?.set(result2.key, value3));
    }
  }
  let value2 = arg1.type === `broken_ref` ? arg1.ownData : void 0;
  if (value2 != null) {
    let { descendants, ...rest } = value2;
    if ((Object.keys(rest).length !== 0 && Object.assign(Zb(arg3, arg2), rest), descendants != null)) {
      arg3.descendants ??= {};
      for (let value3 in descendants) {
        let value4 = arg2 ? `${arg2}/${value3}` : value3;
        arg3.descendants[value4] = descendants[value3];
      }
    }
  }
  if (value.childrenOverridden && (arg4?.resolveScripts || arg1.type !== `script`)) {
    let items = [];
    for (let value3 of arg1.children) items.push(Xb(value3, arg4));
    Zb(arg3, arg2).children = items;
  }
}

function IKe(arg1) {
  return arg1.type !== `script`;
}

function Zb(arg1, arg2) {
  return arg2 == null
    ? arg1
    : ((arg1.descendants ??= {}), (arg1.descendants[arg2] ??= {}), arg1.descendants[arg2]);
}

function LKe(arg1) {
  if (arg1.prototype.childrenOverridden || !arg1.canHaveChildren) return true;
  let resolvedPrototype = arg1.resolvedPrototype;
  if (resolvedPrototype == null || arg1.children.length !== resolvedPrototype.children.length)
    return false;
  for (let number = 0; number < arg1.children.length; number++) {
    let value = arg1.children[number];
    if (value.isUnique) continue;
    let node = value.prototype.node;
    if (node === resolvedPrototype.children[number] ? !LKe(value) : iIe(node) === void 0) return false;
  }
  return true;
}

function RKe(arg1, arg2) {
  let result = arg1.lastIndexOf(`/`);
  return result === -1 ? arg2 : arg1.substring(0, result + 1).concat(arg2);
}

function zKe(arg1, arg2) {
  let node = arg1.prototype.node;
  return yT(node.parent ? node.path : node.id, arg2);
}

function BKe(arg1, arg2) {
  let properties = arg1.properties;
  if (!arg2?.resolveVariables || properties.variableBindings == null) return properties.values;
  let items = [];
  for (let number = 0; number < properties.values.length; number++)
    items.push(properties.resolveProperty(number));
  return items;
}

export {
  AKe,
  AWe,
  Bb,
  DKe,
  DUe,
  EKe,
  EUe,
  GWe,
  Gb,
  Hb,
  IUe,
  Ib,
  J6,
  JWe,
  Jb,
  Kb,
  Lb,
  MKe,
  MWe,
  Mb,
  OKe,
  OWe,
  PKe,
  QGe,
  RKe,
  Rb,
  Ub,
  Vb,
  WWe,
  Wb,
  XGe,
  Xb,
  Y6,
  YGe,
  YUe,
  Yb,
  ZGe,
  ZUe,
  ZWe,
  _Ke,
  _We,
  aGe,
  aWe,
  ab,
  bKe,
  fKe,
  fb,
  iGe,
  kKe,
  lWe,
  lb,
  nGe,
  ob,
  pb,
  qb,
  rGe,
  rb,
  tb,
  ub,
  vKe,
  xKe,
  yKe,
  zKe,
  zb,
};
