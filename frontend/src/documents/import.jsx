import {
  $4,
  B6,
  Be,
  De,
  Dpt,
  E6,
  G6,
  G_,
  H6,
  Ie,
  K6,
  Le,
  Logger,
  Mn,
  Ot,
  Q4,
  QGe,
  R6,
  SceneGraph,
  T5t,
  T6,
  U6,
  USt,
  V6,
  W6,
  Wr,
  Y6,
  _3,
  _St,
  _x,
  b3,
  bXe,
  bue,
  c3,
  c4,
  dUe,
  fue,
  g3,
  g5,
  h3,
  i1,
  j4,
  j6,
  ke,
  lb,
  o3,
  q,
  rb,
  rue,
  t6,
  tb,
  u6,
  v3,
  v6,
  w6,
  wpt,
  xx,
  ydt,
  z6,
  ze,
} from "../runtime.js";

var figmaImporterLogger = new Logger(`pencil-editor:figma-importer`);
function q9(arg1) {
  switch (arg1) {
    case void 0:
    case `NORMAL`:
    case `PASS_THROUGH`:
      return;
    case `DARKEN`:
      return `darken`;
    case `MULTIPLY`:
      return `multiply`;
    case `LINEAR_BURN`:
      return `linearBurn`;
    case `COLOR_BURN`:
      return `colorBurn`;
    case `LIGHTEN`:
      return `light`;
    case `SCREEN`:
      return `screen`;
    case `LINEAR_DODGE`:
      return `linearDodge`;
    case `COLOR_DODGE`:
      return `colorDodge`;
    case `OVERLAY`:
      return `overlay`;
    case `SOFT_LIGHT`:
      return `softLight`;
    case `HARD_LIGHT`:
      return `hardLight`;
    case `DIFFERENCE`:
      return `difference`;
    case `EXCLUSION`:
      return `exclusion`;
    case `HUE`:
      return `hue`;
    case `SATURATION`:
      return `saturation`;
    case `COLOR`:
      return `color`;
    case `LUMINOSITY`:
      return `luminosity`;
    default: {
      let value = arg1;
      figmaImporterLogger.warn(`Unknown blend mode "${value}" during import.`);
      return;
    }
  }
}

var Opt = `fig-kiwi`;
var kpt = `fig-jam.`;
function J9(arg1) {
  return arg1 != null && arg1.sessionID !== 0xffffffff && arg1.localID !== 0xffffffff;
}

function Apt(arg1, arg2) {
  return arg1 == null || arg2 == null
    ? false
    : arg1.sessionID === arg2.sessionID && arg1.localID === arg2.localID;
}

function Y9(arg1) {
  return `${arg1.sessionID}:${arg1.localID}`;
}

function X9(arg1) {
  if (arg1?.assetRef?.key) return arg1.assetRef.key;
  if (arg1?.guid && J9(arg1.guid)) return Y9(arg1.guid);
}

function jpt(arg1, arg2, arg3) {
  let value, value2;
  for (let value3 of arg3) {
    let vertex = value3.start.vertex,
      value4 = arg2[vertex],
      vertex2 = value3.end.vertex,
      value5 = arg2[vertex2];
    value2 !== vertex && (arg1.moveTo(value4.x, value4.y), (value = vertex));
    value3.start.dx === 0 && value3.start.dy === 0 && value3.end.dx === 0 && value3.end.dy === 0
      ? arg1.lineTo(value5.x, value5.y)
      : arg1.cubicTo(
          value4.x + value3.start.dx,
          value4.y + value3.start.dy,
          value5.x + value3.end.dx,
          value5.y + value3.end.dy,
          value5.x,
          value5.y,
        );
    value2 = vertex2;
    value != null && vertex2 === value && (arg1.close(), (value2 = void 0), (value = void 0));
  }
}

function Mpt(arg1, arg2) {
  if (arg1 && arg2)
    for (let number = 0; number < arg1.length; number++)
      !arg1[number].colorVar &&
        arg2[number]?.colorVar &&
        (arg1[number].colorVar = arg2[number].colorVar);
}

function Npt(arg1, arg2) {
  let items = [],
    items2 = [];
  for (let value of arg1) {
    let guids = value.guidPath?.guids;
    if (guids && guids.length !== 0 && Apt(guids[0], arg2)) {
      if (guids.length > 1) {
        let options = {
          ...value,
          guidPath: {
            guids: guids.slice(1),
          },
        };
        items2.push(options);
      } else items.push(value);
    }
  }
  return [items, items2];
}

function Ppt(arg1, arg2) {
  let m00 = arg1.m00,
    m10 = arg1.m10,
    m01 = arg1.m01,
    m11 = arg1.m11,
    m02 = arg1.m02,
    m12 = arg1.m12,
    value = m00 * m11 - m10 * m01 < 0,
    value2 = Math.sqrt(m00 * m00 + m10 * m10) * (value ? -1 : 1),
    result = Math.sqrt(m01 * m01 + m11 * m11),
    result2 = Math.atan2(m10, m00);
  value && (result2 = Math.atan2(-m10, -m00));
  let result3 = Math.cos(result2),
    result4 = Math.sin(result2),
    value3 = Math.abs(value2) * result3,
    value4 = Math.abs(value2) * result4,
    value5 = -Math.abs(result) * result4,
    value6 = Math.abs(result) * result3,
    number = 1e-6,
    value7 = Math.abs(m00 - value3) > number || Math.abs(m10 - value4) > number,
    value8 = Math.abs(m01 - value5) > number || Math.abs(m11 - value6) > number;
  arg2.properties.x = m02;
  arg2.properties.y = m12;
  arg2.properties.flipX = value7;
  arg2.properties.flipY = value8;
  arg2.properties.rotation = result2;
}

var Fpt = class value {
  constructor(arg1) {
    this.offset = 0;
    this.buffer = arg1;
    this.data = new DataView(arg1.buffer);
  }
  readUint32() {
    let uint32 = this.data.getUint32(this.offset, true);
    this.offset += 4;
    return uint32;
  }
  read(arg1) {
    if (this.offset + arg1 <= this.buffer.length) {
      let result = this.buffer.slice(this.offset, this.offset + arg1);
      this.offset += arg1;
      return result;
    }
    throw Error(`read(${arg1}) is past end of data`);
  }
  readHeader() {
    let result = this.read(8),
      result2 = String.fromCharCode.apply(String, result);
    if (result2 !== Opt && result2 !== kpt) throw Error(`Unexpected prelude: "${result2}"`);
    return {
      prelude: result2,
      version: this.readUint32(),
    };
  }
  readData(arg1) {
    return this.read(arg1);
  }
  readAll() {
    let result = this.readHeader(),
      items = [];
    for (; this.offset + 4 < this.buffer.length; ) {
      let result2 = this.readUint32(),
        result3 = this.readData(result2);
      items.push(result3);
    }
    return {
      header: result,
      files: items,
    };
  }
  static parseArchive(arg1) {
    return new value(arg1).readAll();
  }
};
function Z9(arg1) {
  return arg1.toString(16).padStart(2, `0`);
}

function Ipt(arg1, arg2) {
  if (!arg1) return null;
  let result = Math.round(arg1.r * 255),
    result2 = Math.round(arg1.g * 255),
    result3 = Math.round(arg1.b * 255),
    result4 = Math.round(arg1.a * arg2 * 255);
  return `#${Z9(result)}${Z9(result2)}${Z9(result3)}${Z9(result4)}`;
}

function Lpt(arg1, arg2, arg3) {
  if (!arg1) return;
  let items = [];
  for (let value of arg1)
    if (value.type)
      switch (value.type) {
        case `SOLID`: {
          let result = Ipt(value.color, value.opacity ?? 1);
          result &&
            items.push({
              type: T6.Color,
              enabled: value.visible === true,
              color: result,
              blendMode: q9(value.blendMode),
            });
          break;
        }
        case `IMAGE`: {
          let text = ``;
          if (value.image?.hash) {
            let result = Array.from(value.image.hash).map(Z9).join(``),
              result2 = arg3.get(result);
            result2 && (text = result2);
          }
          let options = {
            type: T6.Image,
            enabled: value.visible === true,
            url: text,
            mode: E6.Cover,
            opacityPercent: value.opacity ? value.opacity * 100 : 100,
            blendMode: q9(value.blendMode),
          };
          if (value.imageScaleMode)
            switch (value.imageScaleMode) {
              case `FILL`:
                options.mode = E6.Cover;
                break;
              case `FIT`:
                options.mode = E6.Contain;
                break;
              case `TILE`:
                break;
              case `STRETCH`:
                if (((options.mode = E6.Stretch), value.transform && arg2)) {
                  let result = new w6().set(
                    value.transform.m00,
                    value.transform.m10,
                    value.transform.m01,
                    value.transform.m11,
                    value.transform.m02,
                    value.transform.m12,
                  );
                  b3(result) !== 0 && j6(options, result.invert());
                }
                break;
              default: {
                let imageScaleMode = value.imageScaleMode;
                figmaImporterLogger.warn(`Unknown image scale mode: "${imageScaleMode}" during import.`);
                break;
              }
            }
          let value2 = value.rotation ?? 0,
            originalImageWidth = value.originalImageWidth,
            originalImageHeight = value.originalImageHeight;
          if (value2 !== 0 && arg2 && originalImageWidth && originalImageHeight) {
            let value3 = originalImageWidth,
              value4 = originalImageHeight;
            Math.round(value2 / 90) % 2 != 0 &&
              ((value3 = originalImageHeight), (value4 = originalImageWidth));
            let mode = options.mode;
            switch (mode) {
              case E6.Cover: {
                let result = Math.max(o3(arg2.x, value3), o3(arg2.y, value4)),
                  result2 = new w6()
                    .set(
                      originalImageWidth,
                      0,
                      0,
                      originalImageHeight,
                      -originalImageWidth / 2,
                      -originalImageHeight / 2,
                    )
                    .rotate(tb(value2))
                    .scale(result, result)
                    .translate(arg2.x / 2, arg2.y / 2)
                    .scale(o3(1, arg2.x), o3(1, arg2.y));
                options.mode = E6.Stretch;
                j6(options, result2);
                break;
              }
              case E6.Contain: {
                let result = Math.min(o3(arg2.x, value3), o3(arg2.y, value4)),
                  result2 = new w6()
                    .set(
                      originalImageWidth,
                      0,
                      0,
                      originalImageHeight,
                      -originalImageWidth / 2,
                      -originalImageHeight / 2,
                    )
                    .rotate(tb(value2))
                    .scale(result, result)
                    .translate(arg2.x / 2, arg2.y / 2)
                    .scale(o3(1, arg2.x), o3(1, arg2.y));
                options.mode = E6.Stretch;
                j6(options, result2);
                break;
              }
              case E6.Stretch:
                break;
              default: {
                let value5 = mode;
                figmaImporterLogger.error(`Unhandled figma image fill mode:`, value5);
                break;
              }
            }
          }
          items.push(options);
          break;
        }
        case `GRADIENT_RADIAL`:
        case `GRADIENT_ANGULAR`:
        case `GRADIENT_LINEAR`: {
          let transform = value.transform;
          if (!transform || !value.stops) break;
          let result = value.stops.map((item) => ({
              position: item.position,
              color: Ipt(item.color, 1) ?? `#000000ff`,
            })),
            value2 = value.visible === true,
            value3 = (value.opacity ?? 1) * 100,
            result2 = q9(value.blendMode),
            result3 = new w6()
              .set(
                transform.m00,
                transform.m10,
                transform.m01,
                transform.m11,
                transform.m02,
                transform.m12,
              )
              .invert(),
            value4 = null;
          switch (value.type) {
            case `GRADIENT_LINEAR`: {
              let result4 = result3.apply({
                  x: 0,
                  y: 0.5,
                }),
                result5 = result3.apply({
                  x: 1,
                  y: 0.5,
                }),
                result6 = result3.apply({
                  x: 0,
                  y: 1,
                }),
                value5 = result6.x - result4.x,
                value6 = result6.y - result4.y,
                result7 = Math.sqrt(value5 * value5 + value6 * value6);
              result7 !== 0 && ((value5 /= result7), (value6 /= result7));
              let value7 = -value6,
                value8 = value5,
                result8 = _3(value7, value8, result5.x - result4.x, result5.y - result4.y),
                value9 = Math.atan2(value8, value7) + Math.PI / 2;
              result8 < 0 && ((result8 = -result8), (value9 += Math.PI));
              value4 = {
                type: T6.LinearGradient,
                enabled: value2,
                opacityPercent: value3,
                stops: result,
                center: [(result4.x + result5.x) / 2, (result4.y + result5.y) / 2],
                rotationDegrees: rb(value9),
                size: [1, result8],
                blendMode: result2,
              };
              break;
            }
            case `GRADIENT_RADIAL`: {
              let result4 = result3.apply({
                  x: 0.5,
                  y: 0.5,
                }),
                result5 = result3.apply({
                  x: 1,
                  y: 0.5,
                }),
                result6 = result3.apply({
                  x: 0.5,
                  y: 1,
                }),
                items2 = [
                  result5.x - result4.x,
                  result6.x - result4.x,
                  result5.y - result4.y,
                  result6.y - result4.y,
                ],
                value5 = items2[0] * items2[0] + items2[1] * items2[1],
                value6 = items2[0] * items2[2] + items2[1] * items2[3],
                value7 = items2[2] * items2[2] + items2[3] * items2[3],
                value8 = value5 + value7,
                value9 = value5 * value7 - value6 * value6,
                result7 = Math.sqrt(value8 * value8 - 4 * value9),
                value10 = (value8 + result7) / 2,
                value11 = (value8 - result7) / 2,
                value12 = Math.sqrt(value10) * 2,
                value13 = Math.sqrt(value11) * 2,
                value14 = Math.atan2(value10 - value5, value6) + Math.PI / 2;
              value4 = {
                type: T6.RadialGradient,
                enabled: value2,
                opacityPercent: value3,
                stops: result,
                rotationDegrees: rb(value14),
                center: [result4.x, result4.y],
                size: [value13, value12],
                blendMode: result2,
              };
              break;
            }
            case `GRADIENT_ANGULAR`: {
              let result4 = result3.apply({
                  x: 0.5,
                  y: 0.5,
                }),
                result5 = result3.apply({
                  x: 1,
                  y: 0.5,
                }),
                result6 = result3.apply({
                  x: 0.5,
                  y: 1,
                }),
                value5 = Math.atan2(result5.y - result4.y, result5.x - result4.x) + Math.PI / 2,
                value6 =
                  v3(
                    result6.x - result4.x,
                    result6.y - result4.y,
                    result5.x - result4.x,
                    result5.y - result4.y,
                  ) > 0
                    ? -1
                    : 1,
                value7 = $4(result4, result5) * 2,
                value8 = value6 * $4(result4, result6) * 2;
              if (result.length >= 2) {
                result = result.toSorted((arg12, arg22) => arg12.position - arg22.position);
                let value9 = result[0],
                  value10 = result[result.length - 1];
                if (value9.position !== 0 || value10.position !== 1) {
                  let result7 = g3(0, value9.position + (1 - value10.position), value9.position),
                    result8 = u6(value9.color),
                    result9 = u6(value10.color),
                    items2 = [
                      h3(result8[0], result9[0], result7),
                      h3(result8[1], result9[1], result7),
                      h3(result8[2], result9[2], result7),
                      h3(result8[3], result9[3], result7),
                    ];
                  value9.position !== 0 &&
                    result.unshift({
                      position: 0,
                      color: t6(items2),
                    });
                  value10.position !== 1 &&
                    result.push({
                      position: 1,
                      color: t6(items2),
                    });
                }
              }
              value4 = {
                type: T6.AngularGradient,
                enabled: value2,
                opacityPercent: value3,
                stops: result,
                rotationDegrees: rb(value5),
                center: [result4.x, result4.y],
                size: [value8, value7],
                blendMode: result2,
              };
              break;
            }
            default: {
              let type = value.type;
              figmaImporterLogger.warn(`Unknown gradient fill type: "${type}" during import.`);
              break;
            }
          }
          value4 && items.push(value4);
          break;
        }
        case `GRADIENT_DIAMOND`:
        case `EMOJI`:
        case `VIDEO`:
        case `PATTERN`:
        case `NOISE`:
          break;
        default: {
          let type = value.type;
          figmaImporterLogger.warn(`Unsupported fill type "${type}" during import.`);
          break;
        }
      }
  if (items.length !== 0) return items;
}

function Rpt(arg1, arg2, arg3) {
  arg1.fills = Lpt(arg2.props.fillPaints, arg2.props.size, arg3);
}

function zpt(arg1, arg2) {
  let value = arg2.props.rectangleBottomLeftCornerRadius ?? 0,
    value2 = arg2.props.rectangleBottomRightCornerRadius ?? 0,
    value3 = arg2.props.rectangleTopLeftCornerRadius ?? 0,
    value4 = arg2.props.rectangleTopRightCornerRadius ?? 0;
  value !== 0 || value2 !== 0 || value3 !== 0 || value4 !== 0
    ? (arg1.cornerRadius = [value3, value4, value2, value])
    : arg2.props.cornerRadius != null &&
      (arg1.cornerRadius = [
        arg2.props.cornerRadius,
        arg2.props.cornerRadius,
        arg2.props.cornerRadius,
        arg2.props.cornerRadius,
      ]);
}

function Bpt(arg1, arg2, arg3) {
  if (arg3.props.effects) {
    let items = [];
    for (let value of arg3.props.effects) {
      if (!value.type) continue;
      let number = 0.875,
        value2 = (value.radius ?? 0) * number;
      switch (value.type) {
        case `FOREGROUND_BLUR`:
          items.push({
            type: v6.LayerBlur,
            enabled: value.visible === true,
            radius: value2,
          });
          break;
        case `BACKGROUND_BLUR`:
          items.push({
            type: v6.BackgroundBlur,
            enabled: value.visible === true,
            radius: value2,
          });
          break;
        case `DROP_SHADOW`: {
          let options = {
            type: v6.DropShadow,
            enabled: value.visible === true,
            color: t6([
              value.color?.r ?? 0,
              value.color?.g ?? 0,
              value.color?.b ?? 0,
              value.color?.a ?? 0,
            ]),
            radius: value2,
            offsetX: value.offset?.x ?? 0,
            offsetY: value.offset?.y ?? 0,
            blendMode: q9(value.blendMode) ?? `normal`,
          };
          items.push(options);
          break;
        }
        case `INNER_SHADOW`: {
          let options = {
            type: v6.InnerShadow,
            enabled: value.visible === true,
            color: t6([
              value.color?.r ?? 0,
              value.color?.g ?? 0,
              value.color?.b ?? 0,
              value.color?.a ?? 0,
            ]),
            radius: value2,
            offsetX: value.offset?.x ?? 0,
            offsetY: value.offset?.y ?? 0,
            blendMode: q9(value.blendMode) ?? `normal`,
          };
          items.push(options);
          break;
        }
        case `GLASS`: {
          let handleAction = (arg12) => arg1.resolveVariableForNode(arg3, arg12)?.floatValue,
            { refractionIntensity, refractionRadius } = value;
          refractionIntensity == null &&
            !value.refractionIntensityVar &&
            !value.refractionRadiusVar &&
            refractionRadius != null &&
            refractionRadius <= 1 &&
            ((refractionIntensity = refractionRadius), (refractionRadius = void 0));
          let value3 =
              handleAction(value.refractionIntensityVar) ??
              Math.round((refractionIntensity ?? 0.6) * 100),
            value4 = handleAction(value.refractionRadiusVar) ?? refractionRadius ?? 20,
            size = arg3.props.size;
          size && (value4 = Math.min(value4, size.x / 2, size.y / 2));
          items.push({
            type: v6.Glass,
            enabled: value.visible !== false,
            tint: dUe,
            refraction: (value4 * value3) / 100,
            depth: value4,
            radius: (handleAction(value.radiusVar) ?? value.radius ?? 0) * number,
          });
          break;
        }
        case `REPEAT`:
        case `SYMMETRY`:
        case `GRAIN`:
        case `NOISE`:
          break;
        default: {
          let type = value.type;
          figmaImporterLogger.warn(`Unsupported effect "${type}" during import.`);
          break;
        }
      }
    }
    items.length > 0 && (arg2.effects = items);
  }
}

function Vpt(arg1, arg2, arg3) {
  if (arg2.props.strokeAlign)
    switch (arg2.props.strokeAlign) {
      case `CENTER`:
        arg1.strokeAlignment = W6.Center;
        break;
      case `INSIDE`:
        arg1.strokeAlignment = W6.Inside;
        break;
      case `OUTSIDE`:
        arg1.strokeAlignment = W6.Outside;
        break;
      default: {
        let strokeAlign = arg2.props.strokeAlign;
        figmaImporterLogger.warn(`Unknown stroke align "${strokeAlign}" during import.`);
        break;
      }
    }
  if (arg2.props.strokeJoin)
    switch (arg2.props.strokeJoin) {
      case `MITER`:
        arg1.lineJoin = G6.Miter;
        break;
      case `BEVEL`:
        arg1.lineJoin = G6.Bevel;
        break;
      case `ROUND`:
        arg1.lineJoin = G6.Round;
        break;
      default: {
        let strokeJoin = arg2.props.strokeJoin;
        figmaImporterLogger.warn(`Unknown stroke join "${strokeJoin}" during import.`);
        break;
      }
    }
  if (arg2.props.strokeCap)
    switch (arg2.props.strokeCap) {
      case `NONE`:
        arg1.lineCap = K6.Butt;
        break;
      case `ROUND`:
        arg1.lineCap = K6.Round;
        break;
      case `SQUARE`:
        arg1.lineCap = K6.Square;
        break;
      case `ARROW_LINES`:
      case `ARROW_EQUILATERAL`:
      case `DIAMOND_FILLED`:
      case `TRIANGLE_FILLED`:
      case `HIGHLIGHT`:
      case `WASHI_TAPE_1`:
      case `WASHI_TAPE_2`:
      case `WASHI_TAPE_3`:
      case `WASHI_TAPE_4`:
      case `WASHI_TAPE_5`:
      case `WASHI_TAPE_6`:
      case `CIRCLE_FILLED`:
      case `ERD_ZERO_OR_ONE`:
      case `ERD_EXACTLY_ONE`:
      case `ERD_ZERO_OR_MORE`:
      case `ERD_ONE_OR_MORE`:
      case `ERD_ONE`:
      case `ERD_MANY`:
        break;
      default: {
        let strokeCap = arg2.props.strokeCap;
        figmaImporterLogger.warn(`Unknown stroke cap "${strokeCap}" during import.`);
        break;
      }
    }
  let dashPattern = arg2.props.dashPattern;
  dashPattern != null && dashPattern.length > 0 && (arg1.lineDash = Zpt(dashPattern));
  arg2.props.borderStrokeWeightsIndependent
    ? (arg1.strokeWidth = [
        arg2.props.borderTopWeight ?? 0,
        arg2.props.borderRightWeight ?? 0,
        arg2.props.borderBottomWeight ?? 0,
        arg2.props.borderLeftWeight ?? 0,
      ])
    : arg2.props.strokeWeight &&
      (arg1.strokeWidth = [
        arg2.props.strokeWeight,
        arg2.props.strokeWeight,
        arg2.props.strokeWeight,
        arg2.props.strokeWeight,
      ]);
  arg1.strokeFills = Lpt(arg2.props.strokePaints, arg2.props.size, arg3);
}

var Hpt = class {
  constructor(arg1, arg2, arg3) {
    this.variables = new Map();
    this.defaultModes = new Map();
    this.styles = new Map();
    this.nodes = arg1;
    this.blobs = arg2;
    this.imageRenameMapping = arg3;
  }
  resolveStyle(arg1) {
    let result = X9(arg1);
    if (result) return this.styles.get(result);
  }
  applyStyles(arg1, value = null) {
    let result = this.resolveStyle(arg1.styleIdForFill);
    result?.fillPaints !== void 0 &&
      (arg1.fillPaints = this.resolvePaintColors(result.fillPaints, value));
    let result2 = this.resolveStyle(arg1.styleIdForStrokeFill);
    result2?.fillPaints !== void 0 &&
      (arg1.strokePaints = this.resolvePaintColors(result2.fillPaints, value));
    let result3 = this.resolveStyle(arg1.styleIdForEffect);
    result3?.effects !== void 0 && (arg1.effects = result3.effects);
    let result4 = this.resolveStyle(arg1.styleIdForText);
    result4 &&
      (result4.fontName !== void 0 && (arg1.fontName = result4.fontName),
      result4.textCase !== void 0 && (arg1.textCase = result4.textCase),
      result4.fontSize !== void 0 && (arg1.fontSize = result4.fontSize),
      result4.textDecoration !== void 0 && (arg1.textDecoration = result4.textDecoration),
      result4.letterSpacing !== void 0 && (arg1.letterSpacing = result4.letterSpacing),
      result4.lineHeight !== void 0 && (arg1.lineHeight = result4.lineHeight),
      result4.paragraphSpacing !== void 0 && (arg1.paragraphSpacing = result4.paragraphSpacing));
  }
  getNode(arg1) {
    return this.nodes.get(Y9(arg1));
  }
  applyOverrides(arg1, arg2, arg3) {
    let value = arg1.props.overrideKey || arg1.props.guid,
      [value2, value3] = Npt(arg2, value),
      [value4, value5] = Npt(arg3, value),
      value6;
    if (arg1.props.type === `INSTANCE`) {
      for (let value7 of value2)
        if (J9(value7.overriddenSymbolID)) {
          value6 = arg1.props.name;
          this.replaceInstanceProps(arg1, value7.overriddenSymbolID);
          break;
        }
    }
    for (let value7 of value2) {
      this.applyStyles(value7, arg1);
      let componentPropAssignments = arg1.props.componentPropAssignments,
        fillPaints = arg1.props.fillPaints,
        strokePaints = arg1.props.strokePaints,
        styleIdForFill = arg1.props.styleIdForFill,
        styleIdForStrokeFill = arg1.props.styleIdForStrokeFill,
        variableModeBySetMap = arg1.props.variableModeBySetMap;
      if (
        (Object.assign(arg1.props, value7),
        variableModeBySetMap &&
          !arg1.props.variableModeBySetMap &&
          (arg1.props.variableModeBySetMap = variableModeBySetMap),
        value7.componentPropAssignments && componentPropAssignments)
      )
        for (let value8 of componentPropAssignments)
          value7.componentPropAssignments.some((item) => Apt(item.defID, value8.defID)) ||
            arg1.props.componentPropAssignments?.push(value8);
      if (
        (delete arg1.props.guidPath,
        Mpt(arg1.props.fillPaints, fillPaints),
        Mpt(arg1.props.strokePaints, strokePaints),
        value7.fillPaints)
      ) {
        let result = this.resolveStyle(styleIdForFill);
        result?.fillPaints && (arg1.props.fillPaints = this.resolvePaintColors(result.fillPaints, arg1));
      }
      if (value7.strokePaints) {
        let result = this.resolveStyle(styleIdForStrokeFill);
        result?.fillPaints &&
          (arg1.props.strokePaints = this.resolvePaintColors(result.fillPaints, arg1));
      }
      arg1.props.fillPaints &&
        (arg1.props.fillPaints = this.resolvePaintColors(arg1.props.fillPaints, arg1));
      arg1.props.strokePaints &&
        (arg1.props.strokePaints = this.resolvePaintColors(arg1.props.strokePaints, arg1));
      J9(value7.overriddenSymbolID) &&
        ((arg1.props.symbolData ??= {}), (arg1.props.symbolData.symbolID = value7.overriddenSymbolID));
      this.resolveNodeVariables(
        arg1,
        value7.variableConsumptionMap?.entries || value7.parameterConsumptionMap?.entries,
      );
    }
    value6 && (arg1.props.name = value6);
    for (let value7 of value4) {
      for (let value8 of Object.keys(value7)) {
        if (value8 === `guidPath`) continue;
        let value9 = value7[value8];
        value9 != null && (arg1.props[value8] = value9);
      }
      delete arg1.props.styleIdForFill;
      delete arg1.props.styleIdForStrokeFill;
      delete arg1.props.styleIdForEffect;
      delete arg1.props.styleIdForText;
    }
    if (arg1.props.type === `INSTANCE`) {
      arg1.props.symbolData ??= {};
      arg1.props.symbolData.symbolOverrides ??= [];
      for (let value7 of value3) arg1.props.symbolData.symbolOverrides.push(value7);
      arg1.props.derivedSymbolData ??= [];
      for (let value7 of value5) arg1.props.derivedSymbolData.push(value7);
    } else if (arg1.children) {
      let items = [...arg2, ...value3],
        items2 = [...arg3, ...value5];
      for (let value7 of arg1.children) this.applyOverrides(value7, items, items2);
    }
  }
  replaceInstanceProps(arg1, arg2) {
    let node = this.getNode(arg2);
    if (!node) return;
    let guid = arg1.props.guid,
      parentIndex = arg1.props.parentIndex,
      overrideKey = arg1.props.overrideKey,
      size = arg1.props.size,
      transform = arg1.props.transform,
      visible = arg1.props.visible,
      parameterConsumptionMap = arg1.props.parameterConsumptionMap,
      componentPropAssignments = arg1.props.componentPropAssignments,
      symbolData = arg1.props.symbolData,
      derivedSymbolData = arg1.props.derivedSymbolData,
      variableModeBySetMap = arg1.props.variableModeBySetMap;
    arg1.props = structuredClone(node.props);
    arg1.props.type = `INSTANCE`;
    arg1.props.guid = guid;
    arg1.props.parentIndex = parentIndex;
    arg1.props.overrideKey = overrideKey;
    size && (arg1.props.size = size);
    transform && (arg1.props.transform = transform);
    visible != null && (arg1.props.visible = visible);
    parameterConsumptionMap && (arg1.props.parameterConsumptionMap = parameterConsumptionMap);
    componentPropAssignments && (arg1.props.componentPropAssignments = componentPropAssignments);
    symbolData && (arg1.props.symbolData = symbolData);
    derivedSymbolData && (arg1.props.derivedSymbolData = derivedSymbolData);
    variableModeBySetMap && (arg1.props.variableModeBySetMap = variableModeBySetMap);
  }
  findModeForSet(arg1, arg2) {
    for (let value = arg1; value; value = value.parent) {
      let entries = value.props.variableModeBySetMap?.entries;
      if (entries) {
        for (let value2 of entries)
          if (X9(value2.variableSetID) === arg2 && value2.variableModeID)
            return Y9(value2.variableModeID);
      }
    }
    return this.defaultModes.get(arg2);
  }
  resolveVariableForNode(arg1, arg2) {
    if (arg2?.value) {
      if (arg2.dataType === `ALIAS`) {
        let result = X9(arg2.value.alias);
        if (!result) return;
        let result2 = this.variables.get(result);
        if (!result2) return;
        if (result2.entries.length <= 1)
          return this.resolveVariableForNode(arg1, result2.entries[0]?.variableData);
        let value = result2.setId ? this.findModeForSet(arg1, result2.setId) : void 0;
        if (value) {
          for (let value2 of result2.entries)
            if (value2.modeID && Y9(value2.modeID) === value)
              return this.resolveVariableForNode(arg1, value2.variableData);
        }
        return this.resolveVariableForNode(arg1, result2.entries[0]?.variableData);
      }
      return arg2.value;
    }
  }
  resolveVariable(arg1) {
    return this.resolveVariableForNode(null, arg1);
  }
  resolveColorVarForNode(arg1, arg2) {
    if (arg2?.resolvedDataType === `COLOR`) return this.resolveVariableForNode(arg1, arg2)?.colorValue;
  }
  resolveColorVar(arg1) {
    return this.resolveColorVarForNode(null, arg1);
  }
  resolvePaintColors(arg1, value = null) {
    return arg1.map((item) => {
      if (item.stops) {
        let stopsVar = item.stopsVar;
        return {
          ...item,
          stops: item.stops.map((item2, index) => {
            let value2 = stopsVar?.[index],
              value3 = item2.colorVar ?? value2?.colorVar,
              result2 = this.resolveColorVarForNode(value, value3);
            return result2
              ? {
                  ...item2,
                  color: result2,
                }
              : item2;
          }),
        };
      }
      let result = this.resolveColorVarForNode(value, item.colorVar);
      return result
        ? {
            ...item,
            color: result,
            opacity: 1,
          }
        : item;
    });
  }
  resolveEntryVariable(arg1, arg2) {
    let result = this.resolveComponentPropRef(arg1, arg2.variableData);
    return this.resolveVariableForNode(arg1, result);
  }
  resolveComponentPropRef(arg1, arg2) {
    let defId = arg2?.value?.propRefValue?.defId;
    if (!defId) return arg2;
    for (let value = arg1; value; value = value.parent)
      if (value.props.componentPropAssignments) {
        for (let value2 of value.props.componentPropAssignments)
          if (Apt(defId, value2.defID)) return this.resolveComponentPropRef(value, value2.varValue);
      }
    return arg2;
  }
  resolveNodeVariables(arg1, arg2) {
    if (arg2) {
      for (let value of arg2)
        if (value.variableField)
          switch (value.variableField) {
            case `TEXT_DATA`: {
              let result = this.resolveEntryVariable(arg1, value);
              result?.textDataValue
                ? (arg1.props.textData = result.textDataValue)
                : result?.textValue != null &&
                  (arg1.props.textData = {
                    characters: result.textValue,
                  });
              break;
            }
            case `VISIBLE`: {
              let result = this.resolveEntryVariable(arg1, value);
              result?.boolValue != null && (arg1.props.visible = result.boolValue);
              break;
            }
            case `OVERRIDDEN_SYMBOL_ID`: {
              let guid = this.resolveEntryVariable(arg1, value)?.symbolIdValue?.guid;
              J9(guid) && (arg1.props.overriddenSymbolID = guid);
              break;
            }
            case `OPACITY`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.opacity = floatValue);
              break;
            }
            case `CORNER_RADIUS`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null &&
                ((arg1.props.cornerRadius = floatValue),
                (arg1.props.rectangleTopLeftCornerRadius = floatValue),
                (arg1.props.rectangleTopRightCornerRadius = floatValue),
                (arg1.props.rectangleBottomLeftCornerRadius = floatValue),
                (arg1.props.rectangleBottomRightCornerRadius = floatValue));
              break;
            }
            case `RECTANGLE_TOP_LEFT_CORNER_RADIUS`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.rectangleTopLeftCornerRadius = floatValue);
              break;
            }
            case `RECTANGLE_TOP_RIGHT_CORNER_RADIUS`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.rectangleTopRightCornerRadius = floatValue);
              break;
            }
            case `RECTANGLE_BOTTOM_LEFT_CORNER_RADIUS`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.rectangleBottomLeftCornerRadius = floatValue);
              break;
            }
            case `RECTANGLE_BOTTOM_RIGHT_CORNER_RADIUS`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.rectangleBottomRightCornerRadius = floatValue);
              break;
            }
            case `STROKE_WEIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.strokeWeight = floatValue);
              break;
            }
            case `STACK_SPACING`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.stackSpacing = floatValue);
              break;
            }
            case `STACK_PADDING_LEFT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.stackHorizontalPadding = floatValue);
              break;
            }
            case `STACK_PADDING_TOP`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.stackVerticalPadding = floatValue);
              break;
            }
            case `STACK_PADDING_RIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.stackPaddingRight = floatValue);
              break;
            }
            case `STACK_PADDING_BOTTOM`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.stackPaddingBottom = floatValue);
              break;
            }
            case `BORDER_TOP_WEIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.borderTopWeight = floatValue);
              break;
            }
            case `BORDER_BOTTOM_WEIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.borderBottomWeight = floatValue);
              break;
            }
            case `BORDER_LEFT_WEIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.borderLeftWeight = floatValue);
              break;
            }
            case `BORDER_RIGHT_WEIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.borderRightWeight = floatValue);
              break;
            }
            case `STACK_COUNTER_SPACING`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.stackCounterSpacing = floatValue);
              break;
            }
            case `FONT_SIZE`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null && (arg1.props.fontSize = floatValue);
              break;
            }
            case `WIDTH`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null &&
                (arg1.props.size = {
                  x: floatValue,
                  y: arg1.props.size?.y ?? 0,
                });
              break;
            }
            case `HEIGHT`: {
              let floatValue = this.resolveEntryVariable(arg1, value)?.floatValue;
              floatValue != null &&
                (arg1.props.size = {
                  x: arg1.props.size?.x ?? 0,
                  y: floatValue,
                });
              break;
            }
            case `MISSING`:
            case `PARAGRAPH_SPACING`:
            case `PARAGRAPH_INDENT`:
            case `VARIANT_PROPERTIES`:
            case `MIN_WIDTH`:
            case `MAX_WIDTH`:
            case `MIN_HEIGHT`:
            case `MAX_HEIGHT`:
            case `FONT_FAMILY`:
            case `FONT_STYLE`:
            case `FONT_VARIATIONS`:
            case `LETTER_SPACING`:
            case `LINE_HEIGHT`:
            case `HYPERLINK`:
            case `CMS_SERIALIZED_RICH_TEXT_DATA`:
            case `SLOT_CONTENT_ID`:
            case `GRID_ROW_GAP`:
            case `GRID_COLUMN_GAP`:
            case `X_POSITION`:
            case `Y_POSITION`:
            case `ROTATION`:
            case `MOTION_TRANSLATION_X`:
            case `MOTION_TRANSLATION_Y`:
            case `MOTION_ROTATION`:
            case `MOTION_SCALE_X`:
            case `MOTION_SCALE_Y`:
            case `MOTION_SHEAR`:
            case `SCROLL_OFFSET_X`:
            case `SCROLL_OFFSET_Y`:
            case `PATH_TRIM_START`:
            case `PATH_TRIM_END`:
            case `DISSOLVE_PROGRESS`:
            case `EASING_DATA`:
              break;
            default: {
              let variableField = value.variableField;
              figmaImporterLogger.warn(`Unknown variable field "${variableField}" during import.`);
              break;
            }
          }
    }
  }
  cloneNode(arg1) {
    let options = {
      props: structuredClone(arg1.props),
      children: null,
      parent: null,
    };
    if (arg1.children) {
      options.children = [];
      for (let value of arg1.children) {
        let result = this.cloneNode(value);
        result.parent = options;
        options.children.push(result);
      }
    }
    return options;
  }
  convertNode(arg1, arg2) {
    if (
      ((arg1 = {
        props: structuredClone(arg1.props),
        children: arg1.children,
        parent: arg1.parent,
      }),
      arg1.props.type === `INSTANCE`)
    ) {
      let result = J9(arg1.props.overriddenSymbolID);
      if (
        (this.resolveNodeVariables(arg1, arg1.props.parameterConsumptionMap?.entries),
        arg1.props.componentPropRefs)
      )
        for (let value2 of arg1.props.componentPropRefs)
          value2.defID &&
            value2.componentPropNodeField &&
            this.resolveNodeVariables(arg1, [
              {
                variableField: value2.componentPropNodeField,
                variableData: {
                  value: {
                    propRefValue: {
                      defId: value2.defID,
                    },
                  },
                },
              },
            ]);
      let value = J9(arg1.props.overriddenSymbolID)
        ? arg1.props.overriddenSymbolID
        : arg1.props.symbolData?.symbolID;
      if (value) {
        let node = this.getNode(value);
        if (node) {
          let result2 = this.cloneNode(node),
            value2 = arg1.props.symbolData?.symbolOverrides || [],
            value3 = arg1.props.derivedSymbolData || [];
          if (result2.children)
            for (let value4 of result2.children)
              ((value4.parent = arg1), this.applyOverrides(value4, value2, value3));
          if (((arg1.children = result2.children), !result && J9(arg1.props.overriddenSymbolID))) {
            let name = arg1.props.name,
              fillPaints = arg1.props.fillPaints,
              strokePaints = arg1.props.strokePaints;
            this.replaceInstanceProps(arg1, arg1.props.overriddenSymbolID);
            arg1.props.name = name;
            arg1.props.fillPaints = fillPaints;
            arg1.props.strokePaints = strokePaints;
          }
          arg1.props.type = `FRAME`;
        }
      }
    }
    this.resolveNodeVariables(arg1, arg1.props.parameterConsumptionMap?.entries);
    let options = {
      id: ydt(),
      type: `frame`,
      reusable: false,
      properties: lb(`frame`),
      children: [],
    };
    arg1.props.transform && Ppt(arg1.props.transform, options);
    arg1.props.size &&
      ((options.properties.width = arg1.props.size.x), (options.properties.height = arg1.props.size.y));
    arg1.props.name && (options.properties.name = arg1.props.name);
    arg1.props.visible === false && (options.properties.enabled = false);
    arg1.props.opacity != null && (options.properties.opacity = arg1.props.opacity);
    this.applyStyles(arg1.props, arg1);
    Kpt(this, options.properties, arg1);
    Bpt(this, options.properties, arg1);
    Rpt(options.properties, arg1, this.imageRenameMapping);
    let type = arg1.props.type;
    switch (type) {
      case `SYMBOL`:
      case `SECTION`:
      case `FRAME`:
        ((options.type = arg1.props.resizeToFit ? `group` : `frame`),
          (options.properties.clip = !(arg1.props.frameMaskDisabled ?? false)),
          Vpt(options.properties, arg1, this.imageRenameMapping),
          zpt(options.properties, arg1));
        break;
      case `BOOLEAN_OPERATION`:
        options.type = `group`;
        break;
      case `VECTOR`:
        if (
          ((options.type = `path`),
          Vpt(options.properties, arg1, this.imageRenameMapping),
          arg1.props.vectorData && arg1.props.vectorData.vectorNetworkBlob != null && this.blobs)
        ) {
          let value = this.blobs[arg1.props.vectorData.vectorNetworkBlob];
          if (value) {
            let result = this.parseVectorNetworkBlob(value.bytes);
            if (result) {
              let pathBuilder = new q.PathBuilder(),
                pathBuilder2 = new q.PathBuilder(),
                value2;
              if (result.regions && result.regions.length > 0)
                for (let value3 of result.regions) {
                  for (let value4 of value3.loops)
                    value4.segments.length !== 0 &&
                      jpt(
                        pathBuilder2,
                        result.vertices,
                        Wpt(value4.segments.map((item) => result.segments[item])),
                      );
                  value2 = value3.windingRule;
                  let result3 = pathBuilder2.detach();
                  pathBuilder.addPath(result3);
                  result3.delete();
                }
              else {
                jpt(pathBuilder2, result.vertices, Wpt(result.segments));
                let result3 = pathBuilder2.detach();
                pathBuilder.addPath(result3);
                result3.delete();
              }
              let result2 = pathBuilder.detachAndDelete();
              switch (((options.properties.pathData = result2.toSVGString()), value2)) {
                case `NONZERO`:
                  options.properties.fillRule = `nonzero`;
                  break;
                case `ODD`:
                  options.properties.fillRule = `evenodd`;
              }
              result2.delete();
              pathBuilder2.delete();
            }
          }
        }
        break;
      case `TEXT`: {
        if (((options.type = `text`), arg1.props.textAlignVertical))
          switch (arg1.props.textAlignVertical) {
            case `TOP`:
              options.properties.textAlignVertical = `top`;
              break;
            case `CENTER`:
              options.properties.textAlignVertical = `middle`;
              break;
            case `BOTTOM`:
              options.properties.textAlignVertical = `bottom`;
              break;
            default: {
              let textAlignVertical = arg1.props.textAlignVertical;
              figmaImporterLogger.warn(
                `Unknown text align vertical "${textAlignVertical}" during import.`,
              );
              break;
            }
          }
        if (arg1.props.fontName?.family != null) {
          options.properties.fontFamily = arg1.props.fontName.family;
          let value2 = arg1.props.fontName.style ?? ``;
          value2.includes(`Italic`) && (options.properties.fontStyle = `italic`);
          value2.includes(`Thin`)
            ? (options.properties.fontWeight = `100`)
            : value2.includes(`ExtraLight`) || value2.includes(`Extra Light`)
              ? (options.properties.fontWeight = `200`)
              : value2.includes(`Light`)
                ? (options.properties.fontWeight = `300`)
                : value2.includes(`Regular`)
                  ? (options.properties.fontWeight = `normal`)
                  : value2.includes(`SemiBold`) || value2.includes(`Semi Bold`)
                    ? (options.properties.fontWeight = `600`)
                    : value2.includes(`ExtraBold`) || value2.includes(`Extra Bold`)
                      ? (options.properties.fontWeight = `800`)
                      : value2.includes(`ExtraBlack`) || value2.includes(`Extra Black`)
                        ? (options.properties.fontWeight = `950`)
                        : value2.includes(`Black`)
                          ? (options.properties.fontWeight = `900`)
                          : value2.includes(`Bold`)
                            ? (options.properties.fontWeight = `700`)
                            : value2.includes(`Medium`)
                              ? (options.properties.fontWeight = `500`)
                              : figmaImporterLogger.warn(
                                  `Unsupported font weight "${value2}" during import.`,
                                );
        }
        if (
          (arg1.props.textData?.characters != null &&
            (options.properties.textContent = arg1.props.textData.characters),
          arg1.props.fontSize != null && (options.properties.fontSize = arg1.props.fontSize),
          arg1.props.letterSpacing)
        )
          switch (arg1.props.letterSpacing.units) {
            case `RAW`:
            case `PIXELS`:
              options.properties.letterSpacing = arg1.props.letterSpacing.value;
              break;
            case `PERCENT`:
              options.properties.letterSpacing =
                (arg1.props.letterSpacing.value / 100) * (arg1.props.fontSize ?? 1);
              break;
            default: {
              let units = arg1.props.letterSpacing.units;
              figmaImporterLogger.warn(`Unknown letter spacing units "${units}" during import.`);
              break;
            }
          }
        if (arg1.props.textAlignHorizontal)
          switch (arg1.props.textAlignHorizontal) {
            case `LEFT`:
              options.properties.textAlign = `left`;
              break;
            case `CENTER`:
              options.properties.textAlign = `center`;
              break;
            case `RIGHT`:
              options.properties.textAlign = `right`;
              break;
            case `JUSTIFIED`:
              options.properties.textAlign = `justify`;
              break;
            default: {
              let textAlignHorizontal = arg1.props.textAlignHorizontal;
              figmaImporterLogger.warn(`Unknown text align "${textAlignHorizontal}" during import.`);
              break;
            }
          }
        if (arg1.props.lineHeight)
          switch (arg1.props.lineHeight.units) {
            case `RAW`:
              options.properties.lineHeight = arg1.props.lineHeight.value;
              break;
            case `PIXELS`:
              options.properties.lineHeight = arg1.props.lineHeight.value / (arg1.props.fontSize ?? 1);
              break;
            case `PERCENT`:
              (arg1.props.lineHeight.value !== 100 &&
                figmaImporterLogger.warn(`Line Height has percent value that's not 100%`),
                (options.properties.lineHeight = 0));
              break;
            default: {
              let units = arg1.props.lineHeight.units;
              figmaImporterLogger.warn(`Unknown line height units "${units}" during import.`);
              break;
            }
          }
        let value = arg1.props.textAutoResize ?? `NONE`;
        switch (value) {
          case `NONE`:
            options.properties.textGrowth = `fixed-width-height`;
            break;
          case `WIDTH_AND_HEIGHT`:
            options.properties.textGrowth = `auto`;
            break;
          case `HEIGHT`:
            options.properties.textGrowth = `fixed-width`;
            break;
          default: {
            let value2 = value;
            figmaImporterLogger.warn(`Unknown text auto resize "${value2}" during import.`);
            break;
          }
        }
        break;
      }
      case `RECTANGLE`:
      case `LINE`:
      case `ELLIPSE`:
      case `REGULAR_POLYGON`:
      case `ROUNDED_RECTANGLE`:
        switch (type) {
          case `LINE`:
            options.type = `line`;
            break;
          case `ELLIPSE`:
            if (((options.type = `ellipse`), arg1.props.arcData)) {
              let arcData = arg1.props.arcData;
              if (
                (arcData.innerRadius != null &&
                  (options.properties.ellipseInnerRadius = arcData.innerRadius),
                arcData.startingAngle != null &&
                  (options.properties.ellipseStartAngle = c3(arcData.startingAngle) * -1),
                arcData.endingAngle != null)
              ) {
                let result = c3(arcData.startingAngle ?? 0),
                  result2 = c3(arcData.endingAngle);
                options.properties.ellipseSweep = result - result2;
              }
            }
            break;
          case `ROUNDED_RECTANGLE`:
            options.type = `rectangle`;
            break;
          case `REGULAR_POLYGON`:
            options.type = `polygon`;
            break;
          case `RECTANGLE`:
            options.type = `rectangle`;
            break;
          default: {
            let value = type;
            figmaImporterLogger.warn(`Unhandled shape type ${value} during import.`);
            return null;
          }
        }
        (arg1.props.count != null && (options.properties.polygonCount = arg1.props.count),
          Vpt(options.properties, arg1, this.imageRenameMapping),
          zpt(options.properties, arg1));
        break;
      default:
        return (
          figmaImporterLogger.warn(`Unsupported figma node type "${arg1.props.type}" during import.`),
          null
        );
    }
    if (
      (arg1.props.mask &&
        ((options.properties.fills = void 0), (options.properties.strokeFills = void 0)),
      arg1.children)
    )
      for (let value = arg1.children.length - 1; value >= 0; value--) {
        let result = this.convertNode(arg1.children[value], options);
        result && options.children.push(result);
      }
    return options;
  }
  parseVectorNetworkBlob(arg1) {
    let value = new DataView(arg1.buffer),
      number = 0;
    if (arg1.length < 12) return;
    let uint32 = value.getUint32(0, true),
      uint322 = value.getUint32(4, true),
      uint323 = value.getUint32(8, true),
      items = [],
      items2 = [],
      items3 = [];
    number += 12;
    for (let number2 = 0; number2 < uint32; number2++) {
      if (number + 12 > arg1.length) return;
      items.push({
        styleID: value.getUint32(number + 0, true),
        x: value.getFloat32(number + 4, true),
        y: value.getFloat32(number + 8, true),
      });
      number += 12;
    }
    for (let number2 = 0; number2 < uint322; number2++) {
      if (number + 28 > arg1.length) return;
      let uint324 = value.getUint32(number + 4, true),
        uint325 = value.getUint32(number + 16, true);
      if (uint324 >= uint32 || uint325 >= uint32) return;
      items2.push({
        styleID: value.getUint32(number + 0, true),
        start: {
          vertex: uint324,
          dx: value.getFloat32(number + 8, true),
          dy: value.getFloat32(number + 12, true),
        },
        end: {
          vertex: uint325,
          dx: value.getFloat32(number + 20, true),
          dy: value.getFloat32(number + 24, true),
        },
      });
      number += 28;
    }
    for (let number2 = 0; number2 < uint323; number2++) {
      if (number + 8 > arg1.length) return;
      let uint324 = value.getUint32(number, true),
        value2 = uint324 & 1 ? `NONZERO` : `ODD`;
      uint324 >>= 1;
      let uint325 = value.getUint32(number + 4, true),
        items4 = [];
      number += 8;
      for (let number3 = 0; number3 < uint325; number3++) {
        if (number + 4 > arg1.length) return;
        let uint326 = value.getUint32(number, true),
          items5 = [];
        if (((number += 4), number + uint326 * 4 > arg1.length)) return;
        for (let number4 = 0; number4 < uint326; number4++) {
          let uint327 = value.getUint32(number, true);
          if (uint327 >= uint322) return;
          items5.push(uint327);
          number += 4;
        }
        items4.push({
          segments: items5,
        });
      }
      items3.push({
        styleID: uint324,
        windingRule: value2,
        loops: items4,
      });
    }
    return {
      vertices: items,
      segments: items2,
      regions: items3,
    };
  }
  parseCommandsBlob(arg1) {
    let value = new DataView(arg1.buffer),
      number = 0,
      items = [];
    for (; number < arg1.length; )
      switch (arg1[number++]) {
        case 0:
          items.push(`Z`);
          break;
        case 1:
          if (number + 8 > arg1.length) return;
          (items.push(`M`, value.getFloat32(number, true), value.getFloat32(number + 4, true)),
            (number += 8));
          break;
        case 2:
          if (number + 8 > arg1.length) return;
          (items.push(`L`, value.getFloat32(number, true), value.getFloat32(number + 4, true)),
            (number += 8));
          break;
        case 3:
          if (number + 16 > arg1.length) return;
          (items.push(
            `Q`,
            value.getFloat32(number, true),
            value.getFloat32(number + 4, true),
            value.getFloat32(number + 8, true),
            value.getFloat32(number + 12, true),
          ),
            (number += 16));
          break;
        case 4:
          if (number + 24 > arg1.length) return;
          (items.push(
            `C`,
            value.getFloat32(number, true),
            value.getFloat32(number + 4, true),
            value.getFloat32(number + 8, true),
            value.getFloat32(number + 12, true),
            value.getFloat32(number + 16, true),
            value.getFloat32(number + 20, true),
          ),
            (number += 24));
          break;
        default:
          return;
      }
    return items;
  }
};
function Upt(arg1) {
  let vertex = arg1.start.vertex,
    dx2 = arg1.start.dx,
    dy2 = arg1.start.dy;
  arg1.start.vertex = arg1.end.vertex;
  arg1.start.dx = arg1.end.dx;
  arg1.start.dy = arg1.end.dy;
  arg1.end.vertex = vertex;
  arg1.end.dx = dx2;
  arg1.end.dy = dy2;
}

function Wpt(arg1) {
  if (arg1.length < 2) return arg1;
  let result = structuredClone(arg1);
  result[0].end.vertex !== result[1].start.vertex &&
    result[0].end.vertex !== result[1].end.vertex &&
    Upt(result[0]);
  for (let number = 1; number < result.length; number++)
    result[number - 1].end.vertex !== result[number].start.vertex && Upt(result[number]);
  return result;
}

function Gpt(arg1, arg2) {
  let value = arg2 === R6.Horizontal ? R6.Vertical : R6.Horizontal,
    value2 = null;
  arg1.parent &&
    (arg1.parent.props.stackMode === `VERTICAL`
      ? (value2 = R6.Vertical)
      : arg1.parent.props.stackMode === `HORIZONTAL` && (value2 = R6.Horizontal));
  let value3 = null;
  arg1.props.stackMode === `VERTICAL`
    ? (value3 = R6.Vertical)
    : arg1.props.stackMode === `HORIZONTAL` && (value3 = R6.Horizontal);
  return (value2 === value && arg1.props.stackChildAlignSelf === `STRETCH`) ||
    (value2 === arg2 && arg1.props.stackChildPrimaryGrow)
    ? B6.FillContainer
    : value3 === value && arg1.props.stackCounterSizing === `RESIZE_TO_FIT_WITH_IMPLICIT_SIZE`
      ? B6.FitContent
      : (value3 === arg2 && arg1.props.stackPrimarySizing === `FIXED`) ||
          (value2 === arg2 && arg1.props.stackChildPrimaryGrow)
        ? B6.Fixed
        : value3 === arg2
          ? B6.FitContent
          : B6.Fixed;
}

function Kpt(arg1, arg2, arg3) {
  if (((arg2.layoutMode = z6.None), arg3.props.stackMode))
    switch (arg3.props.stackMode) {
      case `NONE`:
        arg2.layoutMode = z6.None;
        break;
      case `HORIZONTAL`:
        arg2.layoutMode = z6.Horizontal;
        break;
      case `VERTICAL`:
        arg2.layoutMode = z6.Vertical;
        break;
      case `GRID`:
        break;
      default: {
        let stackMode = arg3.props.stackMode;
        figmaImporterLogger.warn(`Unknown stack mode "${stackMode}" during import.`);
        break;
      }
    }
  if (
    ((arg2.layoutChildSpacing = arg3.props.stackSpacing ?? 0),
    (arg2.layoutPadding = [
      arg3.props.stackVerticalPadding ?? 0,
      arg3.props.stackPaddingRight ?? 0,
      arg3.props.stackPaddingBottom ?? 0,
      arg3.props.stackHorizontalPadding ?? 0,
    ]),
    arg3.props.bordersTakeSpace && (arg2.layoutIncludeStroke = true),
    arg3.props.stackPrimaryAlignItems)
  )
    switch (arg3.props.stackPrimaryAlignItems) {
      case `MIN`:
        arg2.layoutJustifyContent = V6.Start;
        break;
      case `CENTER`:
        arg2.layoutJustifyContent = V6.Center;
        break;
      case `MAX`:
        arg2.layoutJustifyContent = V6.End;
        break;
      case `SPACE_EVENLY`:
      case `SPACE_BETWEEN`:
        arg2.layoutJustifyContent = V6.SpaceBetween;
        break;
      default: {
        let stackPrimaryAlignItems = arg3.props.stackPrimaryAlignItems;
        figmaImporterLogger.warn(
          `Unknown stack primary align "${stackPrimaryAlignItems}" during import.`,
        );
        break;
      }
    }
  if (arg3.props.stackCounterAlignItems)
    switch (arg3.props.stackCounterAlignItems) {
      case `MIN`:
        arg2.layoutAlignItems = H6.Start;
        break;
      case `CENTER`:
        arg2.layoutAlignItems = H6.Center;
        break;
      case `MAX`:
        arg2.layoutAlignItems = H6.End;
        break;
      case `BASELINE`:
        arg2.layoutAlignItems = H6.Start;
        break;
      default: {
        let stackCounterAlignItems = arg3.props.stackCounterAlignItems;
        figmaImporterLogger.warn(
          `Unknown stack counter align "${stackCounterAlignItems}" during import.`,
        );
        break;
      }
    }
  if (arg3.props.stackPositioning)
    switch (arg3.props.stackPositioning) {
      case `AUTO`:
        arg2.layoutPosition = U6.Auto;
        break;
      case `ABSOLUTE`:
        arg2.layoutPosition = U6.Absolute;
        break;
      default: {
        let stackPositioning = arg3.props.stackPositioning;
        figmaImporterLogger.warn(`Unknown stack positioning "${stackPositioning}" during import.`);
        break;
      }
    }
  arg2.horizontalSizing = Gpt(arg3, R6.Horizontal);
  arg2.verticalSizing = Gpt(arg3, R6.Vertical);
}

function qpt(arg1) {
  let result = new DOMParser().parseFromString(arg1, `text/html`),
    result2 = result.querySelector(`[data-metadata]`);
  if (!(result2 instanceof HTMLElement)) return null;
  let result3 = result.querySelector(`[data-buffer]`);
  if (!(result3 instanceof HTMLElement) || !result2.dataset.metadata) return null;
  let buffer = result3.dataset.buffer;
  return buffer ? De(buffer.substring(11, buffer.length - 11)) : null;
}

function Jpt(arg1, arg2) {
  let { files } = Fpt.parseArchive(arg1),
    value = files[0],
    value2 = files[1];
  function handleAction(arg12) {
    try {
      return bXe(arg12);
    } catch (error) {
      try {
        return Ot(arg12);
      } catch {
        throw error;
      }
    }
  }
  let result = wpt(Dpt(handleAction(value))).decodeMessage(handleAction(value2)),
    nodeChanges = result.nodeChanges;
  if (!nodeChanges) return null;
  let blobs = result.blobs,
    value3 = new Map(),
    handleAction2 = (arg12, arg22) =>
      (arg12.props.parentIndex?.position < arg22.props.parentIndex?.position) -
      (arg12.props.parentIndex?.position > arg22.props.parentIndex?.position);
  for (let value5 of nodeChanges)
    value5.guid &&
      value3.set(Y9(value5.guid), {
        props: value5,
        children: null,
        parent: null,
      });
  for (let [value5, value6] of value3)
    if (value6.props.parentIndex) {
      let result3 = value3.get(Y9(value6.props.parentIndex.guid));
      result3 && ((result3.children ??= []), result3.children.push(value6), (value6.parent = result3));
    }
  for (let [value5, value6] of value3) value6.children && value6.children.sort(handleAction2);
  let result2 = value3.get(`0:0`);
  if (!result2 || result2.children == null) return null;
  let value4 = new Hpt(value3, blobs, arg2),
    items = [];
  for (let value5 = result2.children.length - 1; value5 >= 0; value5--) {
    let value6 = result2.children[value5];
    value6.props.visible && items.push(value6);
  }
  for (let value5 of nodeChanges)
    if (value5.type === `VARIABLE_SET`) {
      let value6 = X9(value5.variableSetID) || (value5.guid ? Y9(value5.guid) : void 0);
      value6 &&
        value5.variableSetModes?.[0]?.id &&
        value4.defaultModes.set(value6, Y9(value5.variableSetModes[0].id));
      let value7 = value5.guid ? Y9(value5.guid) : void 0;
      value7 &&
        value7 !== value6 &&
        value5.variableSetModes?.[0]?.id &&
        value4.defaultModes.set(value7, Y9(value5.variableSetModes[0].id));
      let key = value5.variableSetID?.assetRef?.key;
      key && value4.defaultModes.set(key, Y9(value5.variableSetModes[0].id));
      let key2 = value5.key;
      key2 && value4.defaultModes.set(key2, Y9(value5.variableSetModes[0].id));
    }
  for (let value5 of nodeChanges)
    if (value5.type === `VARIABLE`) {
      if (!value5.variableDataValues?.entries) continue;
      let value6 = value5.key || (value5.guid ? Y9(value5.guid) : void 0);
      if (!value6) continue;
      let result3 = X9(value5.variableSetID);
      value4.variables.has(value6) ||
        value4.variables.set(value6, {
          setId: result3,
          entries: value5.variableDataValues.entries,
        });
    }
  for (let [, value5] of value4.nodes)
    (value5.props.key && value4.styles.set(value5.props.key, value5.props),
      value5.props.guid && value4.styles.set(Y9(value5.props.guid), value5.props));
  return {
    converter: value4,
    pages: items,
  };
}

function Ypt(arg1) {
  let items = [];
  for (let number = 0; number < arg1.pages.length; number++) {
    let value = arg1.pages[number];
    items.push({
      name:
        value.props.name ??
        j4().formatMessage(
          {
            id: `import.figma.unnamedPage`,
            defaultMessage: `Unnamed page {number}`,
          },
          {
            number: number + 1,
          },
        ),
      layerCount: value.children?.length ?? 0,
    });
  }
  return items;
}

function Xpt(arg1, arg2) {
  let value = arg1.pages[arg2],
    items = [];
  if (value.children)
    for (let value2 = value.children.length - 1; value2 >= 0; value2--) {
      let result = arg1.converter.convertNode(value.children[value2], null);
      result && items.push(result);
    }
  return items;
}

function Zpt(arg1) {
  let result = xx(arg1);
  for (let number = 1; number < result.length; number += 2)
    result[number] === 0 && (result[number] = result[number - 1]);
  return result;
}

async function Q9(arg1, arg2) {
  let result = Le(arg2);
  if (!result) return;
  let value;
  try {
    value = await arg1.ipc.request(`import-files`, [
      {
        kind: `image`,
        fileName: `embedded-image.${Be(result.mime) || `png`}`,
        fileContents: result.bytes.buffer,
      },
    ]);
  } catch (error) {
    throw Error(`Could not save an embedded image next to the document: ${error}`);
  }
  let fileURI = value[0]?.fileURI;
  if (!fileURI) throw Error(`The host did not return a file URI for an embedded image.`);
  return fileURI;
}

var importerLogger = new Logger(`pencil-editor:importer`);
var $9 = (function (arg1) {
  arg1[(arg1.NewPages = 0)] = `NewPages`;
  arg1[(arg1.ActivePage = 1)] = `ActivePage`;
  return arg1;
})({});
var $pt = 400;
async function emt(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = await nmt(arg2, arg4, arg5, arg6);
  if (value) return tmt(arg1, arg2, arg3, [value]);
}

function tmt(arg1, arg2, arg3, arg4) {
  if (arg3.destroyed) throw Error(`Page '${arg3.id}' was deleted while the import ran.`);
  let options = {
      nodes: [],
      pages: [],
    },
    parent = arg3.parent,
    value = parent.children.indexOf(arg3) + 1,
    value2;
  for (let value3 of arg4)
    switch (value3.type) {
      case `schema`: {
        let result = arg2.fileManager.insertNodes(arg1, arg3, void 0, value3.nodes, () => {});
        for (let value4 of result) value4.parent?.isPage && options.nodes.push(value4);
        break;
      }
      case `serialized`:
        for (let value4 of value3.nodes)
          options.nodes.push(arg2.scenegraph.deserializeNode(arg1, value4, arg3));
        break;
      case `figma`:
        switch (value3.destination) {
          case 0:
            for (let value4 of value3.pages) {
              let result = arg2.scenegraph.createAndInsertNode(
                arg1,
                void 0,
                `page`,
                lb(`page`, {
                  name: value4.name,
                }),
                parent,
                value,
              );
              value++;
              for (let value5 of value4.nodes) arg2.scenegraph.deserializeNode(arg1, value5, result);
              options.pages.push(result);
            }
            break;
          case 1:
            for (let value4 of value3.pages) {
              let items = [];
              for (let value5 of value4.nodes)
                items.push(arg2.scenegraph.deserializeNode(arg1, value5, arg3));
              arg2.scenegraph.updateLayout();
              let result = g5.calculateCombinedBoundsFromArray(items);
              if (result != null) {
                let number = 0,
                  number2 = 0;
                value2 != null &&
                  ((number = value2.maxX + $pt - result.minX), (number2 = value2.minY - result.minY));
                for (let value5 of items) {
                  let result2 = value5.getWorldMatrix().clone();
                  result2.translate(number, number2);
                  value5.setWorldTransform(arg1, result2);
                }
                value2 = Q4.MakeXYWH(
                  result.minX + number,
                  result.minY + number2,
                  result.width,
                  result.height,
                );
              }
              for (let value5 of items) options.nodes.push(value5);
            }
            break;
          default: {
            let destination = value3.destination;
            throw Error(`Unknown Figma import destination: ${destination}`);
          }
        }
        break;
      case `cancelled`:
        break;
      default:
        throw Error(`Unknown parsed file: ${JSON.stringify(value3)}`);
    }
  return options;
}

async function nmt(arg1, arg2, arg3, arg4) {
  if (arg2.type === `image/svg+xml`) {
    let value3 = await arg2.text(),
      value4 = await T5t(
        arg1.skiaRenderer.fontManager,
        i1.default.basename(arg2.name),
        value3,
        void 0,
        (arg12) => Q9(arg1, arg12),
      );
    return value4
      ? {
          type: `schema`,
          nodes: [value4],
        }
      : void 0;
  }
  if (arg2.name.endsWith(`.fig`)) {
    let value3 = new Uint8Array(await arg2.arrayBuffer()),
      value4 = new Map(),
      value5 = value3,
      items = [],
      items2 = [];
    if (String.fromCharCode(...value3.slice(0, 2)) === `PK`) {
      let result4 = QGe(value3);
      for (let value7 in result4) {
        let result5 = i1.default.parse(value7),
          value8 = result4[value7];
        if (result5.dir === `images`) {
          let name = result5.name,
            value9 = name,
            result6 = Wr(value8);
          result6 && (value9 = `image-import.${result6.ext}`);
          items.push(name);
          items2.push({
            kind: `image`,
            fileName: value9,
            fileContents: value8.buffer,
          });
        } else result5.dir === `` && result5.base === `canvas.fig` && (value5 = value8);
      }
    }
    let result2 = Jpt(value5, value4);
    if (result2 == null) return;
    let result3 = Ypt(result2),
      value6;
    if (
      ((value6 =
        arg4 == null
          ? {
              pages: [0],
              destination: 1,
            }
          : await arg4(result3)),
      value6 == null)
    )
      return {
        type: `cancelled`,
      };
    if (items2.length > 0) {
      let value7 = await arg1.ipc.request(`import-files`, items2);
      for (let number = 0; number < items2.length; number++) {
        let value8 = items[number],
          value9 = value7[number];
        if (!value9) throw Error(`Failed to import image: ${value8}`);
        value4.set(value8, value9.fileURI);
      }
    }
    let items3 = [];
    for (let value7 of value6.pages)
      items3.push({
        name: result3[value7].name,
        nodes: Xpt(result2, value7),
      });
    return {
      type: `figma`,
      destination: value6.destination,
      pages: items3,
    };
  }
  let value = await arg2.arrayBuffer(),
    result = rmt(value);
  if (!result) return;
  let value2;
  value2 =
    arg3 ||
    arg1.pendingImages.start(c4.Import, value, async () => {
      let value3;
      try {
        let [value4] = await arg1.ipc.request(`import-files`, [
          {
            kind: `image`,
            fileName: arg2.name,
            fileContents: value,
          },
        ]);
        value3 = value4.fileURI;
      } catch (error) {
        importerLogger.error(error);
        _x.error(
          j4().formatMessage(
            {
              id: `import.toast.fileFailed`,
              defaultMessage: `Failed to import “{file}”`,
            },
            {
              file: arg2.name,
            },
          ),
        );
      }
      return value3;
    }).url;
  result.fill = [
    {
      type: `image`,
      url: value2,
      mode: `cover`,
    },
  ];
  return {
    type: `schema`,
    nodes: [result],
  };
}

function rmt(arg1) {
  let result = q.Images.deferredFromEncodedData(arg1);
  if (!result) return null;
  let result2 = result.width(),
    result3 = result.height();
  result.delete();
  return {
    id: SceneGraph.createUniqueID(),
    type: `rectangle`,
    x: 0,
    y: 0,
    width: result2,
    height: result3,
  };
}

async function imt(arg1, arg2) {
  let options = {
      fontUrls: {},
      imageUrls: {},
      failedUrls: [],
    },
    items = [],
    items2 = [];
  for (let value of arg2.images)
    value.success &&
      (items.push({
        kind: `image`,
        fileContents: value.fileContents,
        fileName: Mn(value.url, value.format),
      }),
      items2.push({
        url: value.url,
        urls: options.imageUrls,
      }));
  for (let value of arg2.fonts)
    value.success &&
      (items.push({
        kind: `font`,
        fileContents: value.fileContents,
        fileName: Mn(value.url, value.format, value.name),
      }),
      items2.push({
        url: value.url,
        urls: options.fontUrls,
      }));
  if (items.length === 0) return options;
  try {
    let value = await arg1.ipc.request(`import-files`, items);
    for (let number = 0; number < items2.length; number++) {
      let fileURI = value[number]?.fileURI;
      fileURI
        ? (items2[number].urls[items2[number].url] = fileURI)
        : options.failedUrls.push(items2[number].url);
    }
  } catch {
    options.failedUrls.push(...items2.map((item) => item.url));
  }
  return options;
}

async function amt({ sceneManager, page, snapshot, x, y, imageUrls, fontUrls }) {
  let { root, warnings } = await smt(sceneManager, snapshot, imageUrls, fontUrls);
  return dmt(sceneManager, page, root, x, y, warnings);
}

async function omt({ sceneManager, page, snapshot, parentId, x, y, index, imageUrls, fontUrls }) {
  let { root, warnings } = await smt(sceneManager, snapshot, imageUrls, fontUrls);
  if (page.destroyed) throw Error(`Page '${page.id}' was deleted while the import ran.`);
  let result = sceneManager.scenegraph.beginUpdate();
  if (!result) throw Error(`The document is read-only.`);
  try {
    let value = parentId === void 0 ? void 0 : sceneManager.scenegraph.getNodeByPath(parentId),
      value2 = value && !value.destroyed && value.page === page ? value : page,
      result2 = value2.worldToLocal(x, y);
    root.x = Math.round(result2.x);
    root.y = Math.round(result2.y);
    let result3 = sceneManager.fileManager.insertNodes(
      result,
      value2,
      value2 === value && value2.hasLayout() && index !== void 0
        ? Math.min(index, value2.children.length)
        : void 0,
      [root],
      (arg1) => {
        throw Error(arg1);
      },
    );
    sceneManager.scenegraph.commitBlock(result, {
      undo: true,
    });
    return {
      rootId: result3[0].id,
      warnings,
    };
  } catch (error) {
    throw (sceneManager.scenegraph.rollbackBlock(result), error);
  }
}

async function smt(arg1, arg2, arg3, arg4) {
  if (arg1.scenegraph.isReadonly) throw Error(`The document is read-only.`);
  let fontManager = arg1.skiaRenderer.fontManager,
    items = [];
  arg2.truncated && items.push(`The page was too large to capture fully — the import is truncated.`);
  umt(arg1, arg2, arg4);
  let value = new Map();
  for (let value4 of lmt(arg2.root)) {
    let value5 = await Q9(arg1, value4);
    value5 ? value.set(value4, value5) : items.push(`Discarded an invalid embedded image.`);
  }
  let value2 = await USt(arg2, {
      fontResolver: (arg12, arg22, arg32) => fontManager.matchFont(arg12, arg22, arg32)?.font.name,
      resolveImageUrl: (arg12) =>
        arg12.startsWith(`data:`) ? value.get(arg12) : (arg3?.[G_(arg12, arg2.url) ?? arg12] ?? arg12),
      convertSvg: (arg12, arg22, arg32) =>
        T5t(fontManager, arg22 ?? null, arg12, arg32, (arg13) => Q9(arg1, arg13)),
      includeMetadata: arg1.config.data.browserImportIncludeMetadata,
    }),
    value3 = value2.nodes[0];
  if (!value3) throw Error(`DOM snapshot produced no nodes.`);
  items.push(...value2.warnings);
  return {
    root: value3,
    warnings: items,
  };
}

async function cmt(arg1, arg2, arg3, arg4) {
  let value = await bue({
      fonts: fue(arg3.snapshot).fonts.filter((item) => item.url.startsWith(`data:`)),
      images: [],
    }),
    value2 = await imt(arg1, {
      fonts: [...arg3.fonts, ...value.fonts],
      images: arg3.images,
    }),
    value3 = await amt({
      sceneManager: arg1,
      page: arg2,
      snapshot: arg3.snapshot,
      x: arg4?.x,
      y: arg4?.y,
      imageUrls: value2.imageUrls,
      fontUrls: value2.fontUrls,
    });
  for (let value4 of value2.failedUrls)
    value4.startsWith(`data:`) || value3.warnings.push(`Could not save asset: ${value4}`);
  value2.failedUrls.some((item) => item.startsWith(`data:`)) &&
    value3.warnings.push(`Some embedded assets couldn't be saved.`);
  return value3;
}

function lmt(arg1) {
  let value = new Set(),
    handleAction = (arg12) => {
      arg12.imageSrc?.startsWith(`data:`) && !ze(arg12.imageSrc) && value.add(arg12.imageSrc);
      let backgroundImage = arg12.style.backgroundImage;
      if (backgroundImage && backgroundImage !== `none`) {
        for (let value2 of ke(backgroundImage))
          if (!(value2 === `none` || value2.includes(`gradient(`)) && value2.includes(`url(`)) {
            let result = Ie(value2);
            result?.startsWith(`data:`) && !ze(result) && value.add(result);
          }
      }
      for (let value2 of arg12.children) handleAction(value2);
    };
  handleAction(arg1);
  return [...value];
}

function umt(arg1, arg2, arg3) {
  let result = _St(arg2.fontFaces ?? []).filter((item) => !rue(item.family));
  if (result.length === 0) return;
  let value = new Map();
  for (let value4 of result) {
    let value5 = value4.url.startsWith(`data:`)
      ? arg3?.[value4.url]
      : (arg3?.[G_(value4.url, arg2.url) ?? value4.url] ?? value4.url);
    if (!value5) continue;
    let result3 = value.get(value4.family.toLowerCase());
    result3 ||
      ((result3 = {
        name: value4.family,
        styles: [],
      }),
      value.set(value4.family.toLowerCase(), result3));
    let value6 = Array.isArray(value4.weight) ? value4.weight[0] : value4.weight;
    result3.styles.push({
      url: Y6(value5, arg1.documentManager.document.uri),
      weight: value6,
      italic: value4.italic,
      axes: Array.isArray(value4.weight)
        ? [
            {
              tag: `wght`,
              start: value4.weight[0],
              end: value4.weight[1],
            },
          ]
        : void 0,
    });
  }
  let result2 = [...value.values()].filter((item) => item.styles.length > 0);
  if (result2.length === 0) return;
  let document2 = arg1.documentManager.document,
    value2 = document2.fonts ?? [],
    value3 = new Set(value2.map((item) => item.name.trim().toLowerCase()));
  document2.fonts = [
    ...value2,
    ...result2.filter((item) => !value3.has(item.name.trim().toLowerCase())),
  ];
}

async function dmt(arg1, arg2, arg3, arg4, arg5, arg6) {
  if (arg2.destroyed) throw Error(`Page '${arg2.id}' was deleted while the import ran.`);
  let result = arg1.scenegraph.beginUpdate();
  if (!result) throw Error(`The document is read-only.`);
  try {
    let options = {
        x: arg4 ?? 0,
        y: arg5 ?? 0,
      },
      value = arg2;
    if (arg4 == null || arg5 == null) {
      let result3 = arg1.scenegraph.findEmptySpaceOnCanvas(
        arg2,
        typeof arg3.width == `number` ? arg3.width : 0,
        typeof arg3.height == `number` ? arg3.height : 0,
        40,
        `right`,
      );
      options = {
        x: result3.x,
        y: result3.y,
      };
      value = result3.parent;
    }
    arg3.x = options.x;
    arg3.y = options.y;
    let result2 = arg1.fileManager.insertNodes(result, value, void 0, [arg3], (arg12) => {
      throw Error(arg12);
    });
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    });
    arg2 === arg1.activePage &&
      arg1.camera.ensureVisible(result2[0].getWorldBounds(), {
        animate: true,
      });
    return {
      rootId: result2[0].id,
      warnings: arg6,
    };
  } catch (error) {
    throw (arg1.scenegraph.rollbackBlock(result), error);
  }
}

export { $9, Jpt, Q9, Xpt, amt, cmt, emt, nmt, omt, qpt, tmt };
