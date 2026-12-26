import { rememberProperties } from "../chat/agent-review.js";
import { ownEngineEnabled } from "../app/engine-mode.js";
const ownScene = require("../../../engine/own/scene.mjs");
import {
  $e,
  A2,
  AKe,
  B2,
  B6,
  Bxt,
  CT,
  Cx,
  E2,
  EIe,
  ET,
  F2,
  F6,
  Fxt,
  H6,
  Hb,
  Hxt,
  I2,
  I9,
  Ixt,
  J2,
  J6,
  JT,
  Jb,
  K2,
  Kb,
  L2,
  Logger,
  M2,
  M6,
  N2,
  N6,
  O2,
  OKe,
  P2,
  P6,
  Pxt,
  Q2,
  Q4,
  Qb,
  Qxt,
  R2,
  R6,
  SceneGraph,
  SceneNode,
  Sx,
  U6,
  UT,
  V6,
  W2,
  Wx,
  Xxt,
  YT,
  Z2,
  ZT,
  Zx,
  Zxt,
  a5t,
  axt,
  b6,
  cIe,
  ddt,
  eIe,
  f3,
  i5t,
  j2,
  k2,
  kKe,
  kt,
  l5t,
  lb,
  mIe,
  nIe,
  o3,
  o5t,
  ov,
  oxt,
  q,
  qFe,
  qT,
  rIe,
  s5t,
  sIe,
  sv,
  tE,
  tIe,
  tT,
  u5t,
  ub,
  w2,
  w6,
  wbt,
  wi,
  wx,
  y6,
  z2,
  z6,
  zb,
  zxt,
} from "../runtime.js";

var svgStylesheetLogger = new Logger(`pencil-editor:svg-stylesheet`);
function Tbt(arg1) {
  return (
    arg1 === ` ` ||
    arg1 ===
      `
` ||
    arg1 === `	` ||
    arg1 === `\r` ||
    arg1 === `\f`
  );
}

function Ebt(arg1) {
  let value = arg1.value;
  return (value.type === `Raw` ? value.value : sv(value)).trim();
}

function Dbt(arg1, arg2) {
  let value = false;
  arg1.forEach((item) => {
    if (item.type !== `Declaration`) return;
    let result = Ebt(item);
    if (
      result.length === 0 ||
      (typeof item.important == `string` && item.important.toLowerCase() !== `important`)
    )
      return;
    let value2 = item.important != null && item.important !== false;
    value2 && (value = true);
    let property = item.property;
    arg2.push({
      property: property.startsWith(`--`) ? property : property.toLowerCase(),
      value: result,
      important: value2,
    });
  });
  return value;
}

function Obt(arg1) {
  let value,
    value2,
    items = [],
    number = 0,
    value3 = false,
    value4 = false,
    value5 = true;
  if (
    (arg1.children.forEach((item) => {
      if (!value4) {
        switch (item.type) {
          case `TypeSelector`:
            if (!value5) {
              value4 = true;
              return;
            }
            item.name === `*` ? (value3 = true) : ((value = item.name), (number = 1));
            break;
          case `ClassSelector`:
            items.push(item.name);
            break;
          case `IdSelector`:
            value2 = item.name;
            break;
          default:
            value4 = true;
        }
        value5 = false;
      }
    }),
    !value4 && (value3 || value != null || value2 != null || items.length !== 0))
  )
    return {
      name: value,
      id: value2,
      classes: items,
      specificity: (value2 == null ? 0 : 1 << 20) + (items.length << 10) + number,
    };
}

function kbt(arg1, arg2) {
  let value;
  try {
    value = ov(arg1, {
      context: `stylesheet`,
      parseValue: false,
      parseAtrulePrelude: false,
      parseCustomProperty: false,
      positions: false,
    });
  } catch (error) {
    svgStylesheetLogger.warn(`Failed to parse SVG stylesheet`, error);
    return;
  }
  value.type === `StyleSheet` &&
    (value.children.forEach((item) => {
      if (item.type === `Atrule`) {
        svgStylesheetLogger.debug(`Ignoring SVG at-rule '@${item.name}'`);
        return;
      }
      if (item.type !== `Rule` || item.prelude.type !== `SelectorList`) return;
      let items = [],
        result = Dbt(item.block.children, items);
      items.length !== 0 &&
        item.prelude.children.forEach((item2) => {
          if (item2.type !== `Selector`) return;
          let result2 = Obt(item2);
          result2 == null
            ? svgStylesheetLogger.debug(`Unsupported SVG style selector '${sv(item2)}'`)
            : arg2.push({
                name: result2.name,
                id: result2.id,
                classes: result2.classes,
                specificity: result2.specificity,
                order: arg2.length,
                hasImportant: result,
                declarations: items,
              });
        });
    }),
    arg2.sort((left, right) => left.specificity - right.specificity || left.order - right.order));
}

function Abt(arg1, arg2) {
  let value;
  try {
    value = ov(arg1, {
      context: `declarationList`,
      parseValue: false,
      parseCustomProperty: false,
      positions: false,
    });
  } catch (error) {
    svgStylesheetLogger.warn(`Failed to parse SVG style attribute`, error);
    return false;
  }
  return value.type === `DeclarationList` && Dbt(value.children, arg2);
}

function jbt(arg1, arg2) {
  if (arg1 == null) return false;
  let result = arg1.indexOf(arg2);
  for (; result !== -1; ) {
    let value = result + arg2.length;
    if ((result === 0 || Tbt(arg1[result - 1])) && (value === arg1.length || Tbt(arg1[value])))
      return true;
    result = arg1.indexOf(arg2, result + 1);
  }
  return false;
}

function Mbt(arg1, arg2, arg3, arg4) {
  if ((arg1.name != null && arg1.name !== arg2) || (arg1.id != null && arg1.id !== arg3)) return false;
  for (let value of arg1.classes) if (!jbt(arg4, value)) return false;
  return true;
}

function Nbt(arg1, arg2, arg3, arg4) {
  for (let value of arg3)
    if (!(value.order < arg4) && Mbt(value, arg1, arg2.id, arg2.class)) return true;
  return false;
}

function Pbt(arg1, arg2, arg3) {
  let style = arg2.style,
    id2 = arg2.id,
    value = arg2.class;
  if (style == null) {
    let value4 = false;
    for (let value5 of arg3)
      if (Mbt(value5, arg1, id2, value)) {
        value4 = true;
        break;
      }
    if (!value4) return arg2;
  }
  let items = [],
    value2 = false;
  style != null && (value2 = Abt(style, items));
  let options = {};
  for (let value4 in arg2) value4 !== `style` && (options[value4] = arg2[value4]);
  let value3;
  for (let value4 of arg3)
    if (Mbt(value4, arg1, id2, value)) {
      value4.hasImportant && ((value3 ??= []), value3.push(value4));
      for (let value5 of value4.declarations)
        value5.important || (options[value5.property] = value5.value);
    }
  for (let value4 of items) value4.important || (options[value4.property] = value4.value);
  if (value3 != null)
    for (let value4 of value3)
      for (let value5 of value4.declarations)
        value5.important && (options[value5.property] = value5.value);
  if (value2) for (let value4 of items) value4.important && (options[value4.property] = value4.value);
  return options;
}

var Fbt = `#3B82F6`;
function Ibt(arg1) {
  if (arg1.display === `none`) return true;
  let visibility = arg1.visibility;
  return visibility === `hidden` || visibility === `collapse`;
}

function iT(arg1) {
  return String(ZT(arg1));
}

var Lbt = class {
  constructor(arg1, value = {}) {
    this.stylesheet = [];
    this.styleText = ``;
    this.gradients = new Map();
    this.gradient = void 0;
    this.elements = [];
    this.scopes = [
      {
        name: ``,
        attributes: {},
        merged: {},
        matrix: new w6(),
        viewport: {
          width: 0,
          height: 0,
        },
        originX: 0,
        originY: 0,
        hidden: false,
        parent: -1,
      },
    ];
    this.openScopes = [0];
    this.definitionDepth = 0;
    this.rootFramed = false;
    this.path = void 0;
    this.pathMatrix = new w6();
    this.cursorPoint = {
      x: 0,
      y: 0,
    };
    this.pointCount = 0;
    this.previewStroke = Fbt;
    this.previewStrokeWidth = void 0;
    this.fit = void 0;
    this.handlers = arg1;
    this.previewStroke = value.previewStroke ?? Fbt;
    this.previewStrokeWidth = value.previewStrokeWidth;
    this.fit = value.fit;
    this.parser = new wbt({
      onOpenTag: (event) => {
        this.openTag(event);
      },
      onCloseTag: (event) => {
        this.closeTag(event);
      },
      onText: (event, arg2) => {
        arg2 != null && arg2.name === `style` && (this.styleText += event);
      },
      onGeometryStart: (event) => {
        this.startPath(event);
      },
      onPoint: (event, arg2) => {
        this.addPoint(event, arg2);
      },
      onPathSegment: (event) => {
        this.addSegment(event);
      },
    });
  }
  write(arg1) {
    this.parser.write(arg1);
  }
  end() {
    this.parser.end();
    this.handlers.onEnd();
  }
  openTag(arg1) {
    if (Pxt(arg1.name)) this.definitionDepth++;
    else if ((Ixt(arg1.name) && this.openScope(arg1), !(this.definitionDepth > 0 && Fxt(arg1.name))))
      switch (arg1.name) {
        case `svg`: {
          if (this.rootFramed) {
            this.openViewport(arg1);
            return;
          }
          let result = this.currentScope(),
            result2 = zxt(arg1.attributes, result.viewport);
          result.originX = result2.box.x;
          result.originY = result2.box.y;
          result.viewport = result2.viewport;
          result.matrix = result2.matrix;
          this.rootFramed = true;
          let width = result2.width,
            height = result2.height,
            fit2 = this.fit;
          if (fit2 != null && result2.width > 0 && result2.height > 0) {
            let result3 = Math.min(fit2.width / result2.width, fit2.height / result2.height);
            result.matrix.prepend(
              new w6().set(
                result3,
                0,
                0,
                result3,
                (fit2.width - result2.width * result3) / 2,
                (fit2.height - result2.height * result3) / 2,
              ),
            );
            width = fit2.width;
            height = fit2.height;
          }
          let overflow = result.merged.overflow;
          this.handlers.onFrame(width, height, overflow !== `visible` && overflow !== `auto`);
          return;
        }
        case `linearGradient`:
        case `radialGradient`:
          this.gradient = {
            name: arg1.name,
            attributes: arg1.attributes,
            children: [],
          };
          return;
        case `stop`:
          this.gradient?.children.push({
            name: arg1.name,
            attributes: arg1.attributes,
            children: [],
          });
          return;
        case `path`:
        case `polygon`:
        case `polyline`:
          this.endPath(arg1);
          return;
        case `rect`: {
          let result = SceneGraph.createUniqueID();
          if (qT(this.tagMatrix(arg1))) {
            this.emitShape(
              {
                id: result,
                type: `path`,
                geometry: ``,
              },
              arg1,
            );
            return;
          }
          this.emitShape(
            {
              id: result,
              type: `rectangle`,
            },
            arg1,
          );
          return;
        }
        case `circle`:
        case `ellipse`: {
          let result = SceneGraph.createUniqueID();
          if (qT(this.tagMatrix(arg1))) {
            this.emitShape(
              {
                id: result,
                type: `path`,
                geometry: ``,
              },
              arg1,
            );
            return;
          }
          this.emitShape(
            {
              id: result,
              type: `ellipse`,
            },
            arg1,
          );
          return;
        }
        case `line`:
          this.emitShape(
            {
              id: SceneGraph.createUniqueID(),
              type: `path`,
              geometry: ``,
            },
            arg1,
          );
          return;
      }
  }
  closeTag(arg1) {
    if (Pxt(arg1)) this.definitionDepth > 0 && this.definitionDepth--;
    else
      switch ((Ixt(arg1) && this.openScopes.length > 1 && this.openScopes.pop(), arg1)) {
        case `style`:
          this.applyStylesheet();
          return;
        case `linearGradient`:
        case `radialGradient`: {
          let gradient = this.gradient;
          this.gradient = void 0;
          let id2 = gradient?.attributes.id;
          if (gradient == null || id2 == null) return;
          this.gradients.set(id2, gradient);
          this.resolveGradients();
          return;
        }
      }
  }
  gradientReady(arg1) {
    let result = Qxt(arg1);
    for (let number = 0; number < 8; number++) {
      if (result == null) return true;
      let result2 = this.gradients.get(result);
      if (result2 == null) return false;
      let value = result2.attributes.href ?? result2.attributes[`xlink:href`] ?? ``;
      if (!value.startsWith(`#`)) return true;
      result = value.slice(1);
    }
    return true;
  }
  resolveGradients() {
    for (let number = 0; number < this.elements.length; number++) {
      let value = this.elements[number];
      value.pendingGradient &&
        this.gradientReady(value.resolved.fill) &&
        this.gradientReady(value.resolved.stroke) &&
        this.buildElement(value) &&
        this.handlers.onNodeEnd(value.node);
    }
  }
  applyStylesheet() {
    let value = this.stylesheet.length;
    if ((kbt(this.styleText, this.stylesheet), (this.styleText = ``), this.stylesheet.length === value))
      return;
    let result = Array(this.scopes.length).fill(false);
    for (let number = 1; number < this.scopes.length; number++) {
      let value2 = this.scopes[number],
        value3 = this.scopes[value2.parent];
      (result[value2.parent] || Nbt(value2.name, value2.attributes, this.stylesheet, value)) &&
        ((value2.merged = this.cascade(value2.name, value2.attributes, value3.merged)),
        (value2.hidden = value3.hidden || value2.merged.display === `none`),
        value2.name !== `svg` && (value2.matrix = tE(value3.matrix, value2.merged)),
        (result[number] = true));
    }
    for (let number = 0; number < this.elements.length; number++) {
      let value2 = this.elements[number];
      (result[value2.scope] || Nbt(value2.name, value2.attributes, this.stylesheet, value)) &&
        this.buildElement(value2) &&
        this.handlers.onNodeEnd(value2.node);
    }
  }
  cascade(arg1, arg2, arg3) {
    return UT(arg3, Pbt(arg1, arg2, this.stylesheet));
  }
  currentScope() {
    return this.scopes[this.openScopes[this.openScopes.length - 1]];
  }
  openScope(arg1) {
    let value = this.openScopes[this.openScopes.length - 1],
      result = this.cascade(arg1.name, arg1.attributes, this.scopes[value].merged);
    this.scopes.push({
      name: arg1.name,
      attributes: arg1.attributes,
      merged: result,
      matrix: tE(this.scopes[value].matrix, result),
      viewport: this.scopes[value].viewport,
      originX: this.scopes[value].originX,
      originY: this.scopes[value].originY,
      hidden: this.scopes[value].hidden || result.display === `none`,
      parent: value,
    });
    this.openScopes.push(this.scopes.length - 1);
  }
  openViewport(arg1) {
    let result = this.currentScope(),
      result2 = Bxt(arg1.attributes, this.scopes[result.parent].viewport),
      result3 = result.matrix.clone();
    result3.append(new w6().set(1, 0, 0, 1, result2.x, result2.y));
    let [value, value2, value3, value4] = i5t(arg1.attributes.viewBox);
    value3 > 0 && value4 > 0
      ? (result3.append(
          Hxt(
            value,
            value2,
            value3,
            value4,
            result2.width,
            result2.height,
            result.merged.preserveAspectRatio,
          ),
        ),
        (result.viewport = {
          width: value3,
          height: value4,
        }),
        (result.originX = value),
        (result.originY = value2))
      : ((result.viewport = {
          width: result2.width,
          height: result2.height,
        }),
        (result.originX = 0),
        (result.originY = 0));
    result.matrix = result3;
  }
  addElement(arg1, arg2) {
    let options = {
      node: arg1,
      name: arg2.name,
      attributes: arg2.attributes,
      resolved: arg2.attributes,
      scope: this.openScopes[this.openScopes.length - 1],
      pendingGradient: false,
    };
    return this.buildElement(options) ? (this.elements.push(options), true) : false;
  }
  emitShape(arg1, arg2) {
    this.addElement(arg1, arg2) && (this.handlers.onNodeStart(arg1), this.handlers.onNodeEnd(arg1));
  }
  buildElement(arg1) {
    let result = this.cascade(arg1.name, arg1.attributes, this.scopes[arg1.scope].merged);
    if (((arg1.resolved = result), this.scopes[arg1.scope].hidden || Ibt(result))) return false;
    let node = arg1.node,
      viewport = this.scopes[arg1.scope].viewport,
      result2 = this.elementMatrix(arg1);
    switch (node.type) {
      case `rectangle`: {
        let result3 = a5t(arg1.attributes, viewport);
        if (result3 == null) return false;
        let result4 = JT(result2, result3.x, result3.y, result3.width, result3.height);
        node.cornerRadius = ZT(Math.min(result3.radiusX, result3.radiusY) * result4.scale);
        this.placeElement(arg1, result4);
        return true;
      }
      case `ellipse`: {
        let result3 = o5t(arg1.attributes, viewport);
        return (
          result3 != null &&
          (this.placeElement(
            arg1,
            JT(
              result2,
              result3.centerX - result3.radiusX,
              result3.centerY - result3.radiusY,
              result3.radiusX * 2,
              result3.radiusY * 2,
            ),
          ),
          true)
        );
      }
      case `path`: {
        let result3 = this.pathData(arg1);
        if (result3.length === 0) return false;
        let result4 = u5t(result3, result, this.gradients, viewport, result2);
        return (
          result4 != null &&
          ((node.geometry = result4.node.geometry),
          (node.fillRule = result4.node.fillRule),
          (node.viewBox = void 0),
          this.placeElement(arg1, result4.placement),
          true)
        );
      }
    }
  }
  elementMatrix(arg1) {
    return tE(this.scopes[arg1.scope].matrix, arg1.resolved);
  }
  tagMatrix(arg1) {
    return tE(this.currentScope().matrix, Pbt(arg1.name, arg1.attributes, this.stylesheet));
  }
  pathData(arg1) {
    switch (arg1.name) {
      case `path`:
        return arg1.attributes.d?.trim() ?? ``;
      case `rect`: {
        let result = a5t(arg1.attributes, this.scopes[arg1.scope].viewport);
        return result == null ? `` : Xxt(result);
      }
      case `circle`:
      case `ellipse`: {
        let result = o5t(arg1.attributes, this.scopes[arg1.scope].viewport);
        return result == null ? `` : Zxt(result);
      }
      case `polygon`:
      case `polyline`: {
        let value = arg1.attributes.points?.trim();
        return value == null || value.length === 0
          ? ``
          : arg1.name === `polygon`
            ? `M${value}Z`
            : `M${value}`;
      }
      case `line`: {
        let [value, value2, value3, value4] = s5t(arg1.attributes, this.scopes[arg1.scope].viewport);
        return `M${value} ${value2}L${value3} ${value4}`;
      }
    }
    return ``;
  }
  placeNode(arg1, arg2) {
    YT(arg1, arg2);
    arg1.x = ZT(arg2.x);
    arg1.y = ZT(arg2.y);
    arg1.width = ZT(arg2.width);
    arg1.height = ZT(arg2.height);
  }
  placeElement(arg1, arg2) {
    let node = arg1.node;
    this.placeNode(node, arg2);
    node.stroke = void 0;
    node.strokeWidth = void 0;
    l5t(node, arg1.resolved, this.gradients, arg2);
    arg1.pendingGradient =
      !this.gradientReady(arg1.resolved.fill) || !this.gradientReady(arg1.resolved.stroke);
  }
  startPath(arg1) {
    if (this.definitionDepth > 0) {
      this.path = void 0;
      return;
    }
    let result = this.currentScope(),
      viewport = result.viewport,
      result2 = tE(result.matrix, Pbt(arg1.name, arg1.attributes, this.stylesheet)),
      result3 = JT(result2, result.originX, result.originY, viewport.width, viewport.height),
      options = {
        id: SceneGraph.createUniqueID(),
        type: `path`,
        geometry: ``,
        viewBox: [result.originX, result.originY, viewport.width, viewport.height],
        fill: [],
        stroke: this.previewStroke,
        strokeWidth: this.previewStrokeWidth ?? Math.max(0.5, (viewport.width * result3.scale) / 1e3),
      };
    this.placeNode(options, result3);
    this.path = options;
    this.pathMatrix = result2;
    this.pointCount = 0;
  }
  addPoint(arg1, arg2) {
    let path = this.path;
    if (path == null) return;
    let value = this.pointCount === 0 ? `M` : `L`;
    path.geometry += `${value}${iT(arg1)} ${iT(arg2)}`;
    this.growPath(path, arg1, arg2);
  }
  addSegment(arg1) {
    let path = this.path;
    if (path != null) {
      switch (arg1.command) {
        case tT.MoveTo:
          path.geometry += `M${iT(arg1.x)} ${iT(arg1.y)}`;
          break;
        case tT.LineTo:
          path.geometry += `L${iT(arg1.x)} ${iT(arg1.y)}`;
          break;
        case tT.CubicTo:
          path.geometry += `C${iT(arg1.x1)} ${iT(arg1.y1)} ${iT(arg1.x2)} ${iT(arg1.y2)} ${iT(arg1.x)} ${iT(arg1.y)}`;
          break;
        case tT.QuadTo:
          path.geometry += `Q${iT(arg1.x1)} ${iT(arg1.y1)} ${iT(arg1.x)} ${iT(arg1.y)}`;
          break;
        case tT.ArcTo:
          path.geometry += `A${iT(arg1.radiusX)} ${iT(arg1.radiusY)} ${iT(arg1.rotation)} ${+!!arg1.largeArc} ${+!!arg1.sweep} ${iT(arg1.x)} ${iT(arg1.y)}`;
          break;
        case tT.ClosePath:
          path.geometry += `Z`;
      }
      this.growPath(path, arg1.x, arg1.y);
    }
  }
  growPath(arg1, arg2, arg3) {
    this.pointCount++;
    this.pointCount === 1
      ? this.handlers.onNodeStart(arg1)
      : this.handlers.onNodeGeometry(arg1.id, arg1.geometry ?? ``);
    this.cursorPoint.x = arg2;
    this.cursorPoint.y = arg3;
    this.pathMatrix.apply(this.cursorPoint, this.cursorPoint);
    this.handlers.onNodeCursor(this.cursorPoint.x, this.cursorPoint.y);
  }
  endPath(arg1) {
    let path = this.path;
    this.path = void 0;
    path != null &&
      this.pointCount !== 0 &&
      this.addElement(path, arg1) &&
      this.handlers.onNodeEnd(path);
  }
};
function Rbt(arg1, arg2, value = {}) {
  let value2 = new Map(),
    options = {
      resolveVariable: (arg12, arg22) => arg1.variableManager.getVariable(arg12, arg22),
      baseURI: arg1.documentManager.document.uri,
      mapTheme: J6,
    },
    options2 = {
      x: 0,
      y: 0,
    },
    value3,
    width = arg2.properties.resolved.width,
    height = arg2.properties.resolved.height,
    fit2 = value.fit;
  fit2 == null &&
    width > 0 &&
    height > 0 &&
    (fit2 = {
      width,
      height,
    });
  return new Lbt(
    {
      onFrame: (event, arg22, arg3) => {
        let result = arg1.scenegraph.beginUpdate();
        result != null &&
          (result.update(arg2, {
            width: event,
            height: arg22,
            clip: arg3,
            layoutMode: z6.None,
            horizontalSizing: B6.Fixed,
            verticalSizing: B6.Fixed,
          }),
          arg1.scenegraph.commitBlock(result, {
            undo: false,
          }));
      },
      onNodeStart: (event) => {
        let result = ub(event, options),
          result2 = arg1.scenegraph.beginUpdate();
        if (result2 == null) return;
        let result3 = arg1.scenegraph.createAndInsertNode(
          result2,
          event.id,
          result.type,
          result.properties,
          arg2,
        );
        value2.set(event.id, result3);
        arg1.scenegraph.commitBlock(result2, {
          undo: false,
        });
      },
      onNodeGeometry: (event, arg22) => {
        let result = value2.get(event);
        if (result == null) return;
        let result2 = arg1.scenegraph.beginUpdate();
        result2 != null &&
          (result2.update(result, {
            pathData: arg22,
          }),
          arg1.scenegraph.commitBlock(result2, {
            undo: false,
          }));
      },
      onNodeCursor: (event, arg22) => {
        arg2.destroyed ||
          arg2.page == null ||
          ((value3 ??= arg1.agentCursors.createPenCursor()),
          (options2.x = event),
          (options2.y = arg22),
          arg2.getWorldMatrix().apply(options2, options2),
          arg1.agentCursors.moveToPoint(value3, arg2.page, options2.x, options2.y, performance.now()));
      },
      onNodeEnd: (event) => {
        let result = value2.get(event.id);
        if (result == null) return;
        let result2 = ub(event, options),
          result3 = arg1.scenegraph.beginUpdate();
        result3 != null &&
          (result3.update(result, result2.properties),
          arg1.scenegraph.commitBlock(result3, {
            undo: false,
          }));
      },
      onEnd: () => {
        value3 != null && (arg1.agentCursors.removeCursor(value3), (value3 = void 0));
      },
    },
    {
      ...value,
      fit: fit2,
    },
  );
}

var aT = class extends Error {
  constructor(...value) {
    super(...value);
    this.name = `HardwareAccelerationUnavailableError`;
  }
};
var zbt = class extends $e {
  constructor(arg1) {
    super();
    this.htmlCanvas = arg1;
    this._initialized = false;
    this.contextLost = false;
    this.grContext = void 0;
    this.maxSamples = 0;
    this.stencil = void 0;
    this.sampleCount = void 0;
    this.loseContextExtension = null;
    this.restoreAfterLoss = false;
    this.restoreTimer = void 0;
    this.handleContextLost = (arg12) => {
      arg12.preventDefault();
      this.deleteContext();
      this.contextLost = true;
      this.restoreAfterLoss &&
        ((this.restoreAfterLoss = false), (this.restoreTimer = setTimeout(this.restoreLostContext, 0)));
    };
    this.restoreLostContext = () => {
      this.restoreTimer = void 0;
      this.loseContextExtension?.restoreContext();
    };
    this.handleContextRestored = (arg12) => {
      arg12.preventDefault();
      try {
        this.createContext();
      } catch (error) {
        this.emit(`context-restore-failed`, error);
        return;
      }
      this.contextLost = false;
      this.emit(`context-restored`);
    };
    arg1.addEventListener(`webglcontextlost`, this.handleContextLost);
    arg1.addEventListener(`webglcontextrestored`, this.handleContextRestored);
  }
  get initialized() {
    return this._initialized;
  }
  get width() {
    return this.htmlCanvas.width;
  }
  get height() {
    return this.htmlCanvas.height;
  }
  get isContextLost() {
    return this.contextLost;
  }
  setActive(arg1) {
    arg1 ? (this.htmlCanvas.style.display = `block`) : (this.htmlCanvas.style.display = `none`);
  }
  createContext() {
    let result = q.GetWebGLContext(this.htmlCanvas, {
      antialias: false,
      alpha: true,
    });
    if (result === 0) throw new aT(`Skia.GetWebGLContext returned 0`);
    if (((this.grContext = q.MakeWebGLContext(result)), !this.grContext))
      throw new aT(`Skia.MakeWebGLContext failed`);
    this.grContext.setResourceCacheLimitBytes(536870912);
    let context = this.htmlCanvas.getContext(`webgl2`);
    if (!context) throw new aT(`canvas.getContext('webgl2') returned null`);
    this.stencil = context.getParameter(context.STENCIL_BITS);
    this.sampleCount = context.getParameter(context.SAMPLES);
    this.maxSamples = context.getParameter(context.MAX_SAMPLES);
    this.loseContextExtension = context.getExtension(`WEBGL_lose_context`);
  }
  loseContext() {
    let loseContextExtension = this.loseContextExtension;
    if (loseContextExtension == null) throw Error(`WEBGL_lose_context is not available`);
    this.contextLost = true;
    this.restoreAfterLoss = true;
    loseContextExtension.loseContext();
  }
  createSurface() {
    if (this.grContext)
      return q.MakeOnScreenGLSurface(
        this.grContext,
        this.width,
        this.height,
        q.ColorSpace.SRGB,
        this.sampleCount,
        this.stencil,
      );
  }
  deleteContext() {
    this._initialized = false;
    this.grContext != null &&
      (this.grContext.releaseResourcesAndAbandonContext(),
      this.grContext.delete(),
      (this.grContext = void 0));
  }
  destroy() {
    clearTimeout(this.restoreTimer);
    this.restoreTimer = void 0;
    this.deleteContext();
    this.htmlCanvas.removeEventListener(`webglcontextlost`, this.handleContextLost);
    this.htmlCanvas.removeEventListener(`webglcontextrestored`, this.handleContextRestored);
  }
  resize(arg1, arg2, arg3, arg4) {
    this.htmlCanvas.width = arg1;
    this.htmlCanvas.height = arg2;
    this.htmlCanvas.style.width = `${arg3}px`;
    this.htmlCanvas.style.height = `${arg4}px`;
    this._initialized = true;
  }
};
var oT = class value extends SceneNode {
  get data() {
    let node = this.prototype?.node;
    return node instanceof value ? Bbt(node.data, this.ownData) : this.ownData;
  }
  constructor(arg1, arg2) {
    super(arg1, `broken_ref`, arg2);
    this.viewDirty = true;
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    this.getView().render(arg1, arg2, arg5);
    return false;
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    arg1.raster();
    arg1.endEffects();
  }
  exportCode(arg1) {}
  onPrototypeChanged() {
    let node = this.prototype?.node;
    node instanceof value && (this.ownData = this.ownData && Vbt(this.ownData, node.data));
  }
  onDetachingFromPrototype() {
    this.prototype?.node instanceof value && (this.ownData = this.data);
  }
  getView() {
    if (!this.viewDirty && this.view) return this.view;
    let value2 = Math.min(this.properties.resolved.width, this.properties.resolved.height) * 0.5;
    this.view = new Wx({
      width: this.properties.resolved.width,
      height: this.properties.resolved.height,
      layout: z6.Horizontal,
      alignItems: H6.Center,
      justifyContent: V6.Center,
      outlineColor: `#FF0000`,
      outlineDash: [4, 2],
      outlineWidth: 1,
      children: [
        new Zx({
          width: value2,
          height: value2,
          path: `m21.73 18-8-14a2 2 0 00-3.48 0l-8 14A2 2 0 004 21h16a2 2 0 001.73-3M12 9v4m0 4h.01`,
          pathBounds: Q4.MakeXYWH(0, 0, 24, 24),
          outlineColor: `#FF0000`,
          outlineWidth: 1,
        }),
      ],
    });
    this.view.performLayout();
    this.viewDirty = false;
    return this.view;
  }
  onPropertyChanged(arg1) {
    (arg1 === `width` || arg1 === `height`) && (this.viewDirty = true);
    super.onPropertyChanged(arg1);
  }
  destroy() {
    super.destroy();
    this.view?.destroy();
    this.view = void 0;
  }
};
function Bbt(arg1, arg2) {
  if (!arg2) return arg1;
  let { descendants, ...rest } = arg2,
    options = {
      ...arg1,
      ...rest,
    };
  if (descendants) {
    let options2 = {
      ...arg1.descendants,
    };
    for (let [value, value2] of Object.entries(descendants)) {
      let value3 = options2[value];
      options2[value] =
        value3 && !Jb(value3) && !Jb(value2)
          ? {
              ...value3,
              ...value2,
            }
          : value2;
    }
    options.descendants = options2;
  }
  return options;
}

function Vbt(arg1, arg2) {
  let options = {};
  for (let [value, value2] of Object.entries(arg1))
    ![`id`, `x`, `y`, `descendants`].includes(value) &&
      !w2(value2, arg2[value]) &&
      (options[value] = value2);
  let options2 = {};
  for (let [value, value2] of Object.entries(arg1.descendants ?? {})) {
    let value3 = arg2.descendants?.[value];
    if (value3 && !Jb(value3) && !Jb(value2)) {
      let result = Object.fromEntries(
        Object.entries(value2).filter(([value4, value5]) => !w2(value5, value3[value4])),
      );
      Object.keys(result).length !== 0 && (options2[value] = result);
    } else w2(value2, value3) || (options2[value] = value2);
  }
  Object.keys(options2).length !== 0 && (options.descendants = options2);
  return Object.keys(options).length === 0 ? void 0 : options;
}

function sT(arg1) {
  return arg1.isUnique ? (arg1.innerNodeOverride ?? arg1.overriddenChild) : arg1.prototype.node;
}

function cT(arg1, arg2, value = new Q2(), value2 = new Map()) {
  let text = `${value.of(arg1)}/`,
    handleAction = (arg12, arg22) => {
      let result = sT(arg22);
      if (!result || result.destroyed) return;
      let result2 = value.childPath(arg12, result);
      if (
        (value2.set(arg22, result2.startsWith(text) ? result2.substring(text.length) : result2),
        !arg22.isUnique && !arg22.prototype.childrenOverridden)
      )
        for (let value3 of arg22.children) handleAction(arg22, value3);
    };
  if (arg2 !== arg1) handleAction(arg2.parent, arg2);
  else if (!arg1.prototype.childrenOverridden)
    for (let value3 of arg1.children) handleAction(arg1, value3);
  return value2;
}

function lT(arg1) {
  return cT(arg1, arg1);
}

function uT(arg1, value = lT(arg1)) {
  let value2 = new Map();
  for (let [value3, value4] of value) {
    if (value3.isUnique) {
      value2.set(value4, {
        node: value3,
      });
      continue;
    }
    let value5 = value3.prototype,
      value6 = value3 instanceof oT ? value3.ownData : void 0;
    if (value5.overriddenProperties?.size || value5.childrenOverridden || value6) {
      let options = {};
      if (value5.overriddenProperties?.size) {
        options.properties = {};
        for (let value7 of value5.overriddenProperties)
          options.properties[value7] = value3.properties[value7];
      }
      value5.childrenOverridden && (options.children = [...value3.children]);
      value6 && (options.unresolved = value6);
      value2.set(value4, options);
    }
  }
  return value2;
}

var Hbt = uT;
function Ubt(arg1, arg2, arg3) {
  let ownData = arg1.ownData;
  arg1.ownData = arg2;
  arg3?.push(new E2((arg12, arg22) => Ubt(arg1, ownData, arg22), arg1));
}

function dT(arg1) {
  let value = new Set(arg1),
    value2 = new Map(),
    value3 = new Map(),
    handleAction = (arg12) => {
      let result = value3.get(arg12);
      if (result !== void 0) return result;
      value3.set(arg12, 0);
      let node = arg12.prototype.node,
        result2 = value2.get(node);
      if (result2 === void 0) {
        result2 = 0;
        let handleAction2 = (arg13) => {
          value.has(arg13) && (result2 = Math.max(result2, 1 + handleAction(arg13)));
          arg13.children.forEach(handleAction2);
        };
        handleAction2(node);
        value2.set(node, result2);
      }
      value3.set(arg12, result2);
      return result2;
    };
  return [...arg1].sort((left, right) => handleAction(left) - handleAction(right));
}

var Wbt = class {
  constructor(arg1, arg2) {
    this.components = arg1;
    this.graph = arg2;
  }
  derivation(arg1, arg2, arg3, arg4, arg5, arg6) {
    let number = 0,
      value = false,
      value2 = new Q2(),
      text = `${value2.of(arg1)}/`,
      value3 = new Set(),
      items = [],
      value4 = new Map(),
      handleAction = (arg12, arg22, arg32) => {
        if (
          (value3.add(arg12),
          arg4?.delete(arg12),
          arg12.parent !== arg22 || arg22.childIndex(arg12) !== arg32)
        ) {
          if (arg12.parent !== arg22 && arg12.isUnique) {
            let result = fT(arg22, [arg12]);
            if (result)
              throw Error(
                `'${arg12.id}' would end up in a cycle in the reference graph: ${pT(result)}!`,
              );
          }
          this.components.unsafeChangeParent(arg12, arg22, arg32, arg3, false);
          number++;
          value = true;
        }
      },
      handleAction2 = (arg12, arg22) => {
        let value6 = false,
          value7 = arg22?.properties ?? {};
        for (let value8 of [...(arg12.prototype.overriddenProperties ?? [])])
          value8 in value7 ||
            (this.components.unsafeRemoveOverride(arg12, value8, arg12.properties[value8], arg3),
            (value6 = true));
        let options = {};
        for (let value8 of Object.keys(value7))
          (arg12.prototype.overriddenProperties?.has(value8) &&
            arg12.properties[value8] === value7[value8]) ||
            ((options[value8] = value7[value8]), (value6 = true));
        Object.keys(options).length !== 0 && this.components.unsafeApplyChanges(arg12, options, arg3);
        return value6;
      },
      value5 = new WeakMap(),
      handleAction3 = (arg12, arg22) => {
        let result = value5.get(arg12);
        if (!result) {
          result = new Map();
          for (let value6 of arg12)
            if (!value6.isUnique) {
              let result2 = result.get(value6.id);
              result2 ? result2.push(value6) : result.set(value6.id, [value6]);
            }
          value5.set(arg12, result);
        }
        return result.get(arg22.id)?.find((arg13) => !value3.has(arg13) && arg13.type === arg22.type);
      },
      handleAction4 = (arg12, arg22, arg32, arg42, arg52) => {
        let value6 = arg22?.get(arg32),
          value7 = value6 ?? arg32,
          result = value2.childPath(arg12, value7),
          value8 = result.startsWith(text) ? result.substring(text.length) : result;
        if (arg6) {
          let value11 = arg52[arg42],
            result4 = handleAction3(arg52, value7),
            value12 =
              value11 && arg6.nodeOverrides.has(value11)
                ? {
                    node: value11,
                  }
                : result4 && arg6.clones.get(result4);
          value12 && Object.keys(value12).length !== 0 && arg2.set(value8, value12);
        }
        let result2 = arg2.get(value8);
        if (result2?.node) {
          let node = result2.node;
          handleAction(node, arg12, arg42);
          value4.set(value8, node);
          (node.overriddenNode !== value7 || node.overriddenChild !== arg32) &&
            (this.components.setOverriddenNode(node, arg3, value7, arg32), number++, (value = true));
          return node;
        }
        let result3 = handleAction3(arg52, value7),
          value9 = true;
        result3
          ? (handleAction(result3, arg12, arg42),
            result3.prototype.node !== value7 &&
              (this.components.setClonedNode(result3, arg3, value7), number++, (value = true)))
          : ((value9 = false),
            (result3 = this.components.createClone(value7)),
            this.graph.unsafeInsertNode(result3, arg12, arg42, arg3, false, true),
            value3.add(result3),
            number++,
            (value = true));
        handleAction2(result3, result2) &&
          (number++, this.graph.sceneManager.fileManager.dropInapplicableOverrides(result3, arg3));
        result3 instanceof oT &&
          result3.ownData !== result2?.unresolved &&
          (Ubt(result3, result2?.unresolved, arg3), number++);
        value9
          ? this.components.takeAllInherited(result3) &&
            this.components.refreshInheritedOnUndo(result3, arg3, false)
          : nIe(result3) && this.components.takeAllInherited(result3);
        let value10 = L2(result3)?.type ?? result3.type;
        if (value10 !== result3.type) {
          let result4 = this.components.createRetyped(result3, value10, value7);
          this.graph.unsafeInsertNode(result4, arg12, arg42, arg3, false, true);
          value3.add(result4);
          items.push(result3);
          value3.delete(result3);
          result3 = result4;
          number++;
          value = true;
        }
        if ((value4.set(value8, result3), result2?.children && result3.isContainer)) {
          let value11 = result3;
          value11.prototype.childrenOverridden ||
            (items.push(...value11.children),
            this.components.setChildrenOverridden(value11, arg3, true, false),
            number++,
            (value = true));
          result2.children.forEach((item, index) => {
            handleAction(item, value11, index);
          });
          items.push(...value11.children);
          return value11;
        }
        result3.prototype.childrenOverridden &&
          (items.push(...result3.children),
          this.components.setChildrenOverridden(result3, arg3, false, false),
          number++,
          (value = true));
        handleAction6(result3, value6 ? void 0 : arg22);
        return result3;
      },
      handleAction5 = (arg12, arg22, arg32) => sIe(arg12.prototype.node, arg22) ?? arg32,
      handleAction6 = (arg12, arg22) => {
        let result = z2(arg12);
        if (
          (arg12.resolvedPrototype !== result &&
            (this.components.setResolvedPrototype(arg12, arg3, result), number++, (value = true)),
          arg12.prototype.childrenOverridden)
        )
          return;
        if (!result || (arg12.type !== `frame` && arg12.type !== `group`)) {
          items.push(...arg12.children);
          return;
        }
        let result2 = handleAction5(arg12, result, arg22),
          items2 = [...arg12.children];
        result.children.forEach((item, index) => {
          handleAction4(arg12, result2, item, index, items2);
        });
        items.push(...items2);
      },
      handleAction7 = (arg12) => {
        let parent = arg12.parent;
        if (arg12 === arg1 || !parent) return;
        let resolvedPrototype = parent.resolvedPrototype;
        if (!resolvedPrototype || parent.prototype.childrenOverridden) return;
        let result = handleAction5(parent, resolvedPrototype, handleAction7(parent)),
          value6 = resolvedPrototype.children[parent.childIndex(arg12)];
        return result?.get(value6) ? void 0 : result;
      },
      handleAction8 = (arg12) => {
        value3.delete(arg12);
        arg12.children.forEach(handleAction8);
      },
      handleAction9 = (arg12, arg22, arg32) => {
        let resolvedPrototype = arg12.resolvedPrototype;
        if ((arg32 && (handleAction8(arg32), items.push(arg32)), !resolvedPrototype)) return;
        let result = handleAction5(arg12, resolvedPrototype, handleAction7(arg12)),
          value6 = resolvedPrototype.children[arg22];
        return value6 ? handleAction4(arg12, result, value6, arg22, arg32 ? [arg32] : []) : void 0;
      };
    return {
      show: handleAction6,
      showSlot: handleAction9,
      deriveTop: (arg12) =>
        arg12 === arg1
          ? (handleAction8(arg1),
            this.components.takeAllInherited(arg1) &&
              this.components.refreshInheritedOnUndo(arg1, arg3, false),
            handleAction6(arg1, void 0),
            arg1)
          : handleAction9(arg12.parent, arg12.parent.childIndex(arg12), arg12),
      finish: () => {
        let value6 = new Set(items.filter((item) => !value3.has(item)));
        items.length = 0;
        for (let value7 of value6) {
          if (!value7.parent || !value7.isDescendandOf(arg1)) continue;
          let value8 = false;
          for (let parent = value7.parent; parent; parent = parent.parent)
            if (value6.has(parent)) {
              value8 = true;
              break;
            }
          value8 ||
            (arg4 && axt(value7)
              ? arg4.add(value7)
              : (this.removeDropped(value7, arg3, arg5), number++, (value = true)));
        }
        return number;
      },
      placed: value3,
      recorded: value4,
      isStructural: () => value,
    };
  }
  deriveInstance(arg1, arg2, arg3, arg4, arg5) {
    let { deriveTop, finish } = this.derivation(arg1, arg2, arg3, arg4, arg5);
    deriveTop(arg1);
    return finish();
  }
  deriveSlot(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let uniqueAncestor = arg1.uniqueAncestor,
      result = B2(arg1).map((item) => [item, item.children[arg2]]),
      { showSlot, finish, placed, isStructural } = this.derivation(
        uniqueAncestor,
        arg4(uniqueAncestor) ??
          (arg3 && ET(arg3) ? Hbt(uniqueAncestor, cT(uniqueAncestor, arg3)) : new Map()),
        arg5,
        void 0,
        arg6,
      );
    showSlot(arg1, arg2, arg3);
    finish();
    for (let value of placed) value.isUnique && arg7.add(value);
    if (isStructural())
      for (let [value, value2] of result) this.deriveSlot(value, arg2, value2, arg4, arg5, arg6, arg7);
  }
  removeDropped(arg1, arg2, arg3) {
    let page = arg1.page;
    arg3 && page && this.moveComponentsToPage(arg1, page, arg2, arg3);
    arg1.parent && arg1.parent !== page && this.graph.unsafeRemoveNode(arg1, arg2, true, false);
  }
  moveComponentsToPage(arg1, arg2, arg3, arg4) {
    if (arg1.isUnique)
      k2(arg1) && (this.components.unsafeChangeParent(arg1, arg2, null, arg3, false), arg4.push(arg1));
    else for (let value of [...arg1.children]) this.moveComponentsToPage(value, arg2, arg3, arg4);
  }
};
function Gbt(arg1) {
  return arg1?.prototype ? Gbt(R2(arg1.prototype.node) ? L2(arg1) : arg1.resolvedPrototype) : arg1;
}

function fT(arg1, arg2) {
  let handleAction = (arg12, arg22, value4 = false) => {
      let value5 = new Set(),
        handleAction4 = (arg13) => {
          for (let value6 of Jbt(arg13, value, arg1)) {
            if (value5.has(value6)) continue;
            value5.add(value6);
            let value7 = arg22(value6) ? value6 : value4 ? handleAction5(value6) : handleAction4(value6);
            if (value7) return value7;
          }
        },
        handleAction5 = (arg13) => {
          let result = handleAction4(arg13);
          if (result) return result;
          for (let value6 of arg13.children) {
            let result2 = handleAction5(value6);
            if (result2) return result2;
          }
        };
      return handleAction4(arg12);
    },
    value = new Set(),
    handleAction2 = (arg12) => {
      value.add(arg12);
      arg12.children.forEach(handleAction2);
    };
  for (let value4 of arg2) handleAction2(value4);
  let value2 = new Set();
  for (let value4 = arg1; value4; value4 = value4.parent) {
    let descriptor = handleAction(value4, (arg12) => value.has(arg12));
    if (descriptor)
      return {
        instance: value4,
        component: descriptor,
        componentInside: true,
      };
    value2.add(value4);
  }
  let value3 = O2(arg1) ? new Set([...arg2].filter((item) => item.reusable && !O2(item))) : void 0;
  if (value3?.size) {
    let handleAction4 = (arg12) => {
      let node = arg12.prototype?.node;
      for (; node && !value3.has(node) && node.prototype; ) node = node.prototype.node;
      let value5 =
        !value.has(arg12) &&
        !(node && value3.has(node)) &&
        handleAction(arg12, (arg13) => value3.has(arg13), true);
      if (value5)
        return {
          instance: arg12,
          component: value5,
          componentInside: true,
        };
      for (let value6 of arg12.children) {
        let result = handleAction4(value6);
        if (result) return result;
      }
    };
    for (let value5 of arg1.children) {
      let value6 = !value.has(value5) && handleAction4(value5);
      if (value6) return value6;
    }
    let value4 = new Set(),
      handleAction5 = (arg12) => {
        for (let value5 of [...arg12.instances, ...arg12.resolvedInstances])
          value4.has(value5) || (value4.add(value5), handleAction5(value5));
      };
    handleAction5(arg1);
    let handleAction6 = (arg12) => {
      for (let parent = arg12.parent; parent; parent = parent.parent)
        if (value4.has(parent)) return parent;
    };
    for (let value5 of value3) {
      let value6 = value4.size !== 0 && handleAction(value5, (arg12) => handleAction6(arg12) !== void 0);
      if (value6)
        return {
          instance: handleAction6(value6),
          component: value6,
          componentInside: true,
        };
    }
  }
  let handleAction3 = (arg12) => {
    let descriptor = handleAction(arg12, (arg13) => value2.has(arg13), true);
    if (descriptor)
      return {
        instance: arg12,
        component: descriptor,
        componentInside: false,
        usedBy: handleAction(arg12, (arg13) => arg13 === descriptor) ? void 0 : arg12.prototype?.node,
      };
    let descriptor2 = handleAction(arg12, (arg13) => arg13.isDescendandOf(arg12));
    if (descriptor2)
      return {
        instance: arg12,
        component: descriptor2,
        componentInside: true,
      };
    value2.add(arg12);
    for (let value4 of arg12.children) {
      let result = handleAction3(value4);
      if (result) return (value2.delete(arg12), result);
    }
    value2.delete(arg12);
  };
  for (let value4 of arg2) {
    let result = handleAction3(value4);
    if (result) return result;
  }
}

function Kbt(arg1, arg2) {
  let value = new Set(),
    handleAction = (arg12) => {
      for (let node = arg12.prototype?.node; node; node = node.prototype?.node) {
        let result = j2(node);
        if (
          arg2.has(node) ||
          (result && arg2.has(result)) ||
          (!value.has(node) && (value.add(node), handleAction(node)))
        )
          return true;
      }
      return arg12.children.some(handleAction);
    };
  return handleAction(arg1);
}

function qbt(arg1, arg2) {
  let parent = arg1.parent;
  if (parent === arg2) return;
  let result = parent.childIndex(arg1),
    handleAction = (arg12) => {
      for (let value2 of B2(arg12)) {
        let value3 = value2.children[result];
        if (value3 && (arg2 === value3 || arg2.isDescendandOf(value3)))
          return {
            slot: value3,
            instance: value2,
          };
        let value4 = handleAction(value2);
        if (value4) return value4;
      }
    },
    value = handleAction(parent);
  if (value) return value;
  for (let value2 = arg2; value2; value2 = value2.parent) {
    let uniqueSource = value2.uniqueSource,
      handleAction2 = (arg12) => arg12.innerNodeOverride ?? arg12.overriddenChild,
      ownNames = handleAction2(uniqueSource);
    for (
      let value3 = ownNames;
      value3;
      value3 = value3.isUnique ? handleAction2(value3) : value3.prototype?.node
    )
      if (value3.isDescendandOf(arg1))
        return {
          slot: ownNames,
          instance: value2.uniqueAncestor ?? value2,
        };
  }
}

function pT(arg1) {
  let handleAction = (arg12) => (arg12.parent ? arg12.path : arg12.id);
  return arg1.componentInside
    ? `'${handleAction(arg1.component)}' would be inside its own instance '${handleAction(arg1.instance)}'`
    : arg1.usedBy
      ? `'${handleAction(arg1.instance)}' would be inside '${handleAction(arg1.component)}', which its component '${handleAction(arg1.usedBy)}' uses`
      : `'${handleAction(arg1.instance)}' would be inside its own component '${handleAction(arg1.component)}'`;
}

function Jbt(arg1, arg2, arg3) {
  let node = arg1.prototype?.node;
  if (!node) return [];
  if (!O2(node)) return [node];
  let value = A2(arg3) !== node;
  return [node, ...M2(node).filter((item) => !(value && arg2.has(item)))];
}

function Ybt(arg1, arg2) {
  return !!arg2?.isDescendandOf(j2(arg1) ?? arg1);
}

function Xbt(arg1, arg2) {
  if (Ybt(arg1, arg2)) return true;
  let value = new Set();
  for (let value2 = arg2; value2; value2 = value2.parent)
    (value2.reusable || O2(value2)) && value.add(value2);
  return value.size !== 0 && Kbt(arg1, value);
}

function Zbt(arg1, arg2) {
  return arg1.reusable && !(O2(arg1) && arg1 === arg2?.uniqueSource);
}

function Qbt(arg1) {
  let result = j2(arg1);
  return result?.reusable && J2(result, arg1.variantClause) === arg1 ? result : void 0;
}

function $bt(arg1, arg2) {
  return Zbt(arg1, L2(arg2)) && !Qbt(arg1);
}

function e8t(arg1, arg2) {
  let value = arg1;
  for (; !value.prototype?.overriddenProperties?.has(arg2); ) {
    let result = AKe(value, arg2);
    if (!result) break;
    value = result;
  }
  return value;
}

function mT(arg1, arg2, arg3) {
  let id2 = arg2.id;
  t8t(arg1, arg2, arg3);
  for (let value of arg2.instances) value.id === id2 && mT(arg1, value, arg3);
}

function t8t(arg1, arg2, arg3) {
  let id2 = arg2.id;
  arg2.setId(arg3);
  arg1?.push(new E2((arg12, arg22) => t8t(arg22, arg2, id2), arg2));
}

var n8t = class {
  constructor(arg1, arg2) {
    this.components = arg1;
    this.graph = arg2;
  }
  setReusable(arg1, arg2, arg3, arg4) {
    if (arg1.reusable !== arg3 && (this.setReusableFlag(arg1, arg2, arg3), !arg3 && arg1.scenegraph)) {
      let handleAction = (arg12) => arg12 === arg1 || (arg4 !== void 0 && arg12.isDescendandOf(arg4)),
        result = this.pullBackDependents(arg1, arg2, arg4, handleAction);
      for (let value of [...arg1.instances])
        value.id !== arg1.id && this.components.copy.detachInstance(value, handleAction, arg2);
      this.keepValuesAsOverrides(result, arg2);
    }
  }
  setReusableFlag(arg1, arg2, arg3) {
    let reusable = arg1.reusable;
    arg2?.push(new E2((arg12, arg22) => this.setReusableFlag(arg1, arg22, reusable), arg1));
    arg1.unsafeSetReusable(arg3);
    arg1.scenegraph && this.graph.notifyPropertyChange(arg1, `reusable`);
  }
  keepValuesAsOverrides(arg1, arg2) {
    for (let { instance, values } of arg1) {
      if (instance.destroyed || !instance.prototype) continue;
      this.components.variantSwitch.reconcileInstance(instance, arg2);
      let handleAction = (arg12) => {
        this.components.takeAllInherited(arg12);
        arg12.children.forEach(handleAction);
      };
      handleAction(instance);
      for (let [value, value2] of [[instance, ``], ...lT(instance)]) {
        let result = values.get(value2);
        if (!result || (value.isUnique && value !== instance)) continue;
        let options = {};
        for (let [value3, value4] of Object.entries(result))
          value.properties[value3] !== value4 && (options[value3] = value4);
        Object.keys(options).length !== 0 && this.components.unsafeApplyChanges(value, options, arg2);
      }
    }
  }
  pullBackDependents(arg1, arg2, arg3, arg4) {
    let items = [],
      value = new Map(),
      value2 = new Map();
    for (;;) {
      let result = this.dependentsOf(arg1, value).filter(
        (item) =>
          !item.destroyed &&
          item.prototype &&
          !(arg3 && item.isDescendandOf(arg3)) &&
          value2.get(item) !== item.prototype.node,
      );
      if (result.length === 0) return items;
      for (let value3 of result)
        (this.pullBackOrDetach(value3, arg1, value, arg4, items, arg2),
          value2.set(value3, value3.prototype?.node));
    }
  }
  dependentsOf(arg1, arg2) {
    let value = new Set(),
      handleAction = (arg12) => {
        arg2.has(arg12) || arg2.set(arg12, Gbt(arg12));
        for (let value3 of arg12.instances) (value.add(value3), handleAction(value3));
      };
    for (let value3 of arg1.instances) value3 !== arg1 && (value.add(value3), handleAction(value3));
    let items = [],
      value2 = new Set(),
      handleAction2 = (arg12) => {
        if (value2.has(arg12)) return;
        value2.add(arg12);
        for (let value3 of arg12.instances) handleAction2(value3);
        let handleAction3 = (arg13) => {
          for (let value3 of arg13.children)
            value.has(value3) ? handleAction2(value3) : handleAction3(value3);
        };
        handleAction3(arg12);
        items.push(arg12);
      };
    value.forEach(handleAction2);
    return items;
  }
  pullBackOrDetach(arg1, arg2, arg3, arg4, arg5, arg6) {
    let items = [];
    for (let node = arg1.prototype.node; node && node !== arg2; node = node.prototype?.node)
      items.push(node);
    let result = arg3.get(arg1),
      value = result && A2(result.parent),
      handleAction = (arg12) => {
        if (arg3.get(arg12) === result && arg12.type === arg1.type) return true;
        for (let value3 = arg12; value3 && value; value3 = value3.prototype?.node)
          if (value3 === value) return value !== arg2;
        return false;
      };
    if (items.length === 0) return;
    if (handleAction(items[0])) {
      arg1.isUnique && arg5.push(this.keepFrom(arg1, items[0], arg2, arg4, arg6));
      return;
    }
    let result2 = items.findIndex(
        (item, index) => index > 0 && item.isUnique && item.reusable && handleAction(item),
      ),
      parent = arg1.parent,
      value2 =
        parent && !arg1.isUnique ? parent.resolvedPrototype?.children[parent.childIndex(arg1)] : void 0;
    this.components.copy.copyDependent(arg1, result2 === -1 ? void 0 : items[result2], arg4, arg6);
    value2 && arg1.isUnique && this.components.setOverriddenNode(arg1, arg6, value2);
  }
  keepFrom(arg1, arg2, arg3, arg4, arg5) {
    let handleAction = (arg12) => {
        for (let parent = arg12?.parent; parent; parent = parent.parent)
          if (parent === arg3) return true;
          else if (parent.reusable && !arg4(parent)) return false;
        return false;
      },
      value = new Map(),
      result = lT(arg1),
      handleAction2 = (arg12) => {
        if (arg12.isUnique || !arg12.prototype) return;
        for (let node = arg12.prototype?.node; node; node = node.prototype?.node)
          if (node.isDescendandOf(arg2)) {
            arg12.children.forEach(handleAction2);
            return;
          }
        if (handleAction(arg12.uniqueSource)) {
          let parent = arg12.parent,
            resolvedPrototype = parent.resolvedPrototype,
            value2 = handleAction(resolvedPrototype)
              ? void 0
              : resolvedPrototype?.children[parent.childIndex(arg12)];
          this.components.copy.copyClone(arg12, arg4, arg5);
          value2 && arg12.isUnique
            ? this.components.setOverriddenNode(arg12, arg5, value2)
            : !value2 &&
              !parent.prototype?.childrenOverridden &&
              this.components.setChildrenOverridden(parent, arg5, true, false);
          return;
        }
        let result2 = result.get(arg12);
        if (result2 !== void 0) {
          let options2 = {};
          for (let value2 of CT)
            handleAction(e8t(arg12, value2)) && (options2[value2] = arg12.properties[value2]);
          Object.keys(options2).length !== 0 && value.set(result2, options2);
        }
        arg12.children.forEach(handleAction2);
      },
      options = {};
    for (let value2 of CT)
      handleAction(e8t(arg1, value2)) && (options[value2] = arg1.properties[value2]);
    Object.keys(options).length !== 0 && value.set(``, options);
    arg1.children.forEach(handleAction2);
    return {
      instance: arg1,
      values: value,
    };
  }
};
function r8t(arg1, arg2) {
  let result = j2(arg1);
  return !arg2(arg1) && (result === void 0 || !arg2(result));
}

function i8t(arg1, arg2) {
  for (let value = arg1; value; ) {
    let node = value.prototype?.node,
      value2 = node && j2(node),
      value3 = value2 ?? P2(value),
      value4 = value2 ? node : F2(value);
    if (value3 === arg2) return value4?.reusable ? value4 : void 0;
    value = value4 && value4.prototype ? value4 : void 0;
  }
}

function a8t(arg1, arg2) {
  if (arg1.reusable && r8t(arg1, arg2)) return arg1;
  let node = arg1.prototype?.node;
  if (!node) return;
  if (r8t(node, arg2)) return arg1;
  let value = O2(node) ? L2(arg1) : node;
  return value && value.prototype ? a8t(value, arg2) : void 0;
}

function o8t(arg1, arg2, arg3, arg4) {
  arg4 && arg1.isUnique ? arg2.renames.push(arg1) : mT(arg3, arg1, SceneGraph.createUniqueID());
}

var s8t = class {
  constructor(arg1, arg2) {
    this.components = arg1;
    this.graph = arg2;
  }
  detachInstance(arg1, arg2, arg3) {
    let node = arg1.prototype.node,
      uniqueSource = (O2(node) ? L2(arg1) : node)?.uniqueSource,
      value = uniqueSource && !O2(uniqueSource) ? a8t(uniqueSource, arg2) : void 0;
    this.copyDependent(arg1, value, arg2, arg3);
  }
  pullBack(arg1, arg2, arg3, arg4) {
    let node = arg1.prototype.node;
    if (!arg2(node) && $bt(node, arg1)) return;
    let value = arg4 && !arg1.reusable && i8t(arg1, arg4);
    this.detachInstance(arg1, arg2, arg3);
    value &&
      (this.components.rebase.setReusable(arg1, arg3, true),
      arg1.setVariantClause(arg3, value.variantClause));
  }
  copyDependent(arg1, arg2, arg3, arg4) {
    let options = {
        unavailable: arg3,
        renames: [],
      },
      value = !arg1.isUnique;
    arg2
      ? this.instanceCopy(arg1, arg2, options, arg4, !value)
      : (this.plainCopy(arg1, options, arg4, true, true), value && o8t(arg1, options, arg4, true));
    this.finishCopy(arg1, options, arg4);
  }
  copyClone(arg1, arg2, arg3) {
    let options = {
      unavailable: arg2,
      renames: [],
    };
    this.plainCopy(arg1, options, arg3, false, true);
    this.finishCopy(arg1, options, arg3);
  }
  finishCopy(arg1, arg2, arg3) {
    this.components.updateInstancesOfDetached(arg1, arg3);
    for (let value of arg2.renames) mT(arg3, value, SceneGraph.createUniqueID());
  }
  plainCopy(arg1, arg2, arg3, arg4, arg5) {
    if (!arg4) {
      if (arg1.isUnique) return;
      let uniqueSource = arg1.uniqueSource,
        value = O2(uniqueSource) ? void 0 : a8t(uniqueSource, arg2.unavailable);
      if (value) {
        this.instanceCopy(arg1, value, arg2, arg3, false, arg5);
        return;
      }
    }
    this.components.detachFromPrototype(arg1, arg3);
    arg4 || o8t(arg1, arg2, arg3, arg5);
    for (let value of [...arg1.children]) this.plainCopy(value, arg2, arg3, false, arg5);
  }
  instanceCopy(arg1, arg2, arg3, arg4, arg5, value = true) {
    let value2 = arg2.reusable && r8t(arg2, arg3.unavailable),
      value3 = value2 ? arg2 : arg2.prototype.node,
      handleAction = (arg12) => arg12.uniqueAncestor.isDescendandOf(value3),
      items = [];
    for (let value6 = arg1; value6 && !handleAction(value6); )
      (items.push(value6.uniqueAncestor), (value6 = value6.prototype?.node));
    let handleAction2 = (arg12) => {
        let uniqueAncestor = arg12.uniqueAncestor;
        return (
          !uniqueAncestor.isDescendandOf(value3) &&
          items.some((item) => uniqueAncestor.isDescendandOf(item))
        );
      },
      handleAction3 = (arg12) => {
        let options2 = {};
        for (let value6 of CT) {
          let result5 = e8t(arg12, value6);
          handleAction2(result5) &&
            (!result5.isUnique || arg12 === arg1) &&
            (options2[value6] = result5.properties[value6]);
        }
        return options2;
      },
      handleAction4 = (arg12) => {
        if (arg12.type !== `frame` && arg12.type !== `group`) return false;
        let value6 = new Set();
        for (let value7 = arg12; value7 && !value6.has(value7); ) {
          if ((value6.add(value7), value7.prototype?.childrenOverridden)) return handleAction2(value7);
          value7 = z2(value7);
        }
        return false;
      },
      handleAction5 = (arg12) => {
        for (let node = arg12.prototype?.node; node; node = node.prototype?.node)
          if (handleAction(node)) return false;
          else if (node.isUnique) return handleAction2(node) && node.parent?.prototype !== void 0;
        return false;
      },
      value4 = new Map(),
      value5 = new Set(),
      items2 = [],
      handleAction6 = (arg12, arg22, arg32) => {
        let value6 = arg22 && (arg12 === arg1 || !arg12.isInstanceBoundary || R2(arg12));
        if (handleAction4(arg12)) {
          arg32.children = [...arg12.children];
          for (let value7 of arg12.children) value7.isUnique || items2.push([value7, value6]);
        } else
          for (let value7 of arg12.children)
            if (value7.isUnique) value5.add(value7);
            else if (handleAction5(value7)) (value5.add(value7), items2.push([value7, value6]));
            else {
              let result5 = handleAction3(value7),
                value8 =
                  Object.keys(result5).length === 0
                    ? {}
                    : {
                        properties: result5,
                      };
              if (value7 instanceof oT) {
                let node = value7.prototype?.node;
                for (; node && !handleAction(node); ) node = node.prototype?.node;
                let value9 = node instanceof oT && Vbt(value7.data, node.data);
                value9 && (value8.unresolved = value9);
              }
              value4.set(value7, value8);
              handleAction6(value7, value6, value8);
            }
      },
      result = handleAction3(arg1),
      result2 = P2(arg1),
      options = {};
    handleAction6(arg1, value, options);
    for (let [value6, value7] of items2) this.plainCopy(value6, arg3, arg4, false, value7);
    for (let value6 of [...(arg1.prototype.overriddenProperties ?? [])])
      this.components.unsafeRemoveOverride(arg1, value6, arg1.properties[value6], arg4);
    let result3 = j2(value3);
    if (
      (this.components.detachFromPrototype(arg1, arg4),
      this.components.attachToPrototype(
        arg1,
        arg4,
        result3 ?? value3,
        new Set(),
        options.children !== void 0,
      ),
      arg5 || o8t(arg1, arg3, arg4, value),
      P2(arg1) !== result2 &&
        (delete result.variant,
        !value2 &&
          arg2.prototype.overriddenProperties?.has(`variant`) &&
          (result.variant = arg2.properties.variant)),
      result3)
    ) {
      delete result.variant;
      let variants = result3.variants,
        value6 = new Map(
          [...(value3.variantClause ?? [])].filter(([value7, value8]) =>
            variants?.get(value7)?.includes(value8),
          ),
        );
      value6.size !== 0 && (result.variant = value6);
    }
    this.components.unsafeApplyChanges(arg1, result, arg4);
    this.graph.sceneManager.fileManager.dropInapplicableOverrides(arg1, arg4);
    let result4 = this.components.overrides.derivation(arg1, new Map(), arg4, void 0, void 0, {
      clones: value4,
      nodeOverrides: value5,
    });
    result4.deriveTop(arg1);
    result4.finish();
  }
};
var c8t = class {
  constructor(arg1) {
    this.changedNames = new Map();
    this.addedNodes = new Set();
    this.refreshed = new Set();
    this.stale = new Map();
    this.prototypeChainsChanged = false;
    this.components = arg1;
  }
  get added() {
    return this.addedNodes;
  }
  nameChanged(arg1, arg2) {
    let result = this.changedNames.get(arg1);
    result || ((result = new Set()), this.changedNames.set(arg1, result));
    result.add(arg2);
  }
  nodeAdded(arg1) {
    this.addedNodes.add(arg1);
  }
  markRefreshed(arg1) {
    this.refreshed.add(arg1);
    for (let value of arg1.children) this.markRefreshed(value);
  }
  refreshLater(arg1, arg2) {
    this.stale.set(arg1, arg2 || this.stale.get(arg1) === true);
  }
  forget() {
    this.changedNames.clear();
    this.addedNodes.clear();
    this.refreshed.clear();
    this.prototypeChainsChanged = false;
  }
  refreshAfterNameChanges(arg1) {
    let value = new Set();
    for (let [value3, value4] of this.changedNames)
      for (let value5 of value4) for (let value6 of arg1.of(value3, value5) ?? []) value.add(value6);
    this.changedNames.clear();
    let value2 = new Kb();
    for (let value3 of value) this.components.takeAllInherited(value3, value2);
  }
  refreshPrototypeChains(arg1) {
    this.refreshAfterNameChanges(arg1);
    let value = new Set(this.refreshed),
      value2 = new Kb(),
      handleAction = (arg12) => {
        value.has(arg12) ||
          arg12.destroyed ||
          (value.add(arg12),
          nIe(arg12) && this.components.takeAllInherited(arg12, value2),
          arg12.children.forEach(handleAction),
          arg12.instances.forEach(handleAction));
      };
    for (let value3 of this.addedNodes) value3.parent && handleAction(value3);
    this.forget();
  }
  refreshStale() {
    let value = new Kb();
    for (let [value2, value3] of this.stale)
      value2.destroyed || this.components.takeAllInheritedIn(value2, value3, value);
    this.stale.clear();
  }
};
var l8t = class {
  constructor() {
    this.dependents = new Map();
  }
  get isEmpty() {
    return this.dependents.size === 0;
  }
  of(arg1, arg2) {
    return this.dependents.get(arg1)?.get(arg2);
  }
  inserted(arg1) {
    for (let [value, value2] of OKe(arg1) ?? [])
      for (let value3 of value2) this.add(arg1, value, value3);
  }
  removed(arg1) {
    for (let [value, value2] of OKe(arg1) ?? []) {
      let result = this.dependents.get(value);
      for (let value3 of value2) {
        let value4 = result?.get(value3);
        value4?.delete(arg1) && value4.size === 0 && result.delete(value3);
      }
      result?.size === 0 && this.dependents.delete(value);
    }
  }
  add(arg1, arg2, arg3) {
    let result = this.dependents.get(arg2);
    result || ((result = new Map()), this.dependents.set(arg2, result));
    let result2 = result.get(arg3);
    result2 || ((result2 = new Set()), result.set(arg3, result2));
    result2.add(arg1);
  }
};
function u8t() {
  let value = new Map();
  return (arg1) => {
    let node = arg1.prototype.node,
      result = value.get(node);
    result || ((result = new Map()), value.set(node, result));
    let resolvedPrototype = arg1.resolvedPrototype;
    result.has(resolvedPrototype) || result.set(resolvedPrototype, sIe(node, z2(arg1)));
    return result.get(resolvedPrototype);
  };
}

function d8t(arg1) {
  return arg1.prototype ? d8t(arg1.resolvedPrototype) : arg1;
}

function f8t(arg1) {
  return arg1.isUnique ? (arg1.innerNodeOverride ?? arg1.overriddenChild) : arg1;
}

var p8t = (arg1) => {
  let result = arg1.lastIndexOf(`/`);
  return result === -1 ? `` : arg1.substring(0, result);
};
function hT(arg1, arg2, arg3) {
  let value = new Map(),
    value2 = new Map(),
    value3 = new Q2(),
    value4 = new Map();
  for (let value5 of arg2)
    if (!value5.destroyed && value5.isDescendandOf(arg1)) {
      arg3 || cT(arg1, value5, value3, value4);
      for (
        let value6 = value5 === arg1 ? null : value5.parent;
        value6 && value6 !== arg1;
        value6 = value6.parent
      )
        value4.has(value6) || value4.set(value6, cT(arg1, value6, value3, new Map()).get(value6));
    }
  for (let [value5, value6] of arg3?.recorded ?? [])
    arg3.placed.has(value6) && value4.set(value6, value5);
  for (let [value5, value6] of value4) {
    value.set(value6, value5);
    let result = p8t(value6),
      result2 = value2.get(result);
    result2 ? result2.push([value6, value5]) : value2.set(result, [[value6, value5]]);
  }
  return {
    at: value,
    below: value2,
    boundary: (arg12) => (arg12 === `` ? arg1 : value.get(arg12)),
    paths: value4,
  };
}

function m8t(arg1) {
  let node = arg1.prototype?.node;
  return node && (m8t(node) ?? node);
}

function h8t(arg1) {
  let resolvedPrototype = arg1.resolvedPrototype;
  return resolvedPrototype && resolvedPrototype !== arg1.prototype?.node
    ? A2(resolvedPrototype.parent)
    : P2(arg1);
}

function g8t(arg1, arg2, arg3) {
  let handleAction = (arg12) => {
      let result2 = h8t(arg12);
      return result2 && (arg3.get(result2) ?? result2);
    },
    options = {
      value: arg1.properties.variant,
      variants: handleAction(arg1),
    };
  if (!arg2.some((item) => (item === arg1 ? arg1.children.some(ET) : ET(item))))
    return {
      overrides: new Map(),
      holders: new Map(),
      segments: new Map(),
      shows: new Map(),
      variants: new Map(),
      variant: options,
    };
  let { at: at2, below, boundary, paths } = hT(arg1, arg2),
    value = new Map(
      [...paths].filter(([value6]) =>
        arg2.some((item) => value6 === item || value6.isDescendandOf(item)),
      ),
    ),
    result = uT(arg1, value),
    value2 = new Map(arg2.includes(arg1) ? [[``, d8t(arg1).id]] : []),
    value3 = new Map();
  for (let [value6, value7] of at2)
    value7.prototype && value7.isInstanceBoundary && value2.set(value6, d8t(value7).id);
  let value4 = new Map(),
    handleAction2 = (arg12, arg22) => {
      let result2 = value4.get(arg12);
      if (!result2) {
        result2 = new Map();
        for (let [, value6] of below.get(arg12) ?? []) {
          let result3 = f8t(value6),
            value7 = result3 && W2(result3, arg22);
          value7 !== void 0 && result2.set(value7, (result2.get(value7) ?? 0) + 1);
        }
        value4.set(arg12, result2);
      }
      return result2;
    },
    value5 = new Map();
  for (let [value6, value7] of result) {
    let result2 = value6.split(`/`);
    if (
      (value5.set(
        value6,
        result2.map((item, index) => {
          let result3 = result2.slice(0, index).join(`/`),
            result4 = at2.get(result2.slice(0, index + 1).join(`/`)),
            result5 = boundary(result3),
            value8 = result5 && (h8t(result5) ?? m8t(result5.uniqueSource)),
            value9 = result4 && f8t(result4),
            value10 = value9 && value8 && W2(value9, value8);
          return {
            id: item,
            name:
              value10 !== void 0 && handleAction2(result3, value8).get(value10) === 1 ? value10 : void 0,
          };
        }),
      ),
      value7.properties?.variant !== void 0)
    ) {
      let result3 = at2.get(value6);
      value3.set(value6, result3 && handleAction(result3));
    }
  }
  return {
    overrides: result,
    holders: new Map([...value].map(([value6, value7]) => [value7, value6])),
    segments: value5,
    shows: value2,
    variants: value3,
    variant: options,
  };
}

function _8t(arg1, arg2, arg3, arg4, arg5, arg6) {
  let handleAction = (arg12) => {
      if (arg12 === ``) return arg1;
      let result2 = arg6.recorded.get(arg12);
      return result2 && arg6.placed.has(result2) ? result2 : void 0;
    },
    handleAction2 = (arg12) => eIe(handleAction(arg12))?.id,
    handleAction3 = (arg12) => {
      if (arg5.has(``) || (arg3.shows.has(``) && arg3.shows.get(``) !== handleAction2(``))) return true;
      let result2 = arg12.split(`/`);
      for (let number = 1; number < result2.length; number++) {
        let result3 = result2.slice(0, number).join(`/`);
        if (
          arg5.has(result3) ||
          (arg3.shows.has(result3) &&
            handleAction(result3) !== void 0 &&
            arg3.shows.get(result3) !== handleAction2(result3))
        )
          return true;
      }
      return false;
    },
    value = new Map(
      [...arg6.recorded]
        .filter(([, value4]) => arg6.placed.has(value4))
        .map(([value4, value5]) => [value5, value4]),
    ),
    value2 = new Map();
  for (let value4 of arg4.keys()) {
    let result2 = arg3.holders.get(value4),
      value5 = result2 && value.get(result2);
    handleAction(value4) === void 0 &&
      value5 !== void 0 &&
      value5 !== value4 &&
      value2.set(value4, value5);
  }
  let result = [...arg4.keys()].filter(
    (item) =>
      !value2.has(item) &&
      handleAction(item) === void 0 &&
      arg3.segments.has(item) &&
      handleAction3(item),
  );
  if (result.length === 0 && value2.size === 0) return [];
  let { at: at2, below, boundary } = hT(arg1, arg2, arg6),
    handleAction4 = (arg12) => {
      let items3 = [];
      for (let value4 of arg12) {
        let result2 = [...items3, value4.id].join(`/`);
        if (at2.has(result2)) {
          items3.push(value4.id);
          continue;
        }
        let result3 = items3.join(`/`),
          result4 = boundary(result3),
          value5 = result4 && (P2(result4) ?? m8t(result4.uniqueSource));
        if (value4.name === void 0 || !value5) return;
        let result5 = (below.get(result3) ?? []).filter(([, value7]) => {
          let result6 = f8t(value7);
          return result6 && W2(result6, value5) === value4.name;
        });
        if (result5.length !== 1) return;
        let [value6] = result5[0];
        items3.push(result3 === `` ? value6 : value6.substring(result3.length + 1));
      }
      return items3.join(`/`);
    },
    items = [...arg4],
    value3 = new Set(arg4.keys());
  arg4.clear();
  let items2 = [];
  for (let [value4, value5] of items) {
    let result2 = arg3.segments.get(value4),
      value6 =
        value2.get(value4) ?? (result.includes(value4) ? (handleAction4(result2) ?? value4) : value4),
      value7 = value6 !== value4 && (arg4.has(value6) || value3.has(value6)) ? value4 : value6;
    value7 !== value4 &&
      (items2.push([value7, at2.get(value7)]),
      arg3.segments.set(value7, result2),
      arg3.variants.has(value4) && arg3.variants.set(value7, arg3.variants.get(value4)));
    arg4.set(value7, value5);
  }
  return items2;
}

function v8t(arg1, arg2) {
  let result = K2(arg1.variants ?? new Map(), arg2);
  return result.size === arg2.size ? arg2 : result.size === 0 ? void 0 : result;
}

function y8t(arg1, arg2, arg3, arg4, arg5) {
  let value = false,
    { at: at2 } = hT(arg1, arg2, arg5);
  for (let [value2, value3] of arg3.variants) {
    let result = arg4.get(value2),
      result2 = at2.get(value2);
    if (!value3 || !result2 || result?.properties?.variant === void 0) continue;
    let { variant, ...rest } = result.properties,
      result3 = P2(result2);
    if (result3 !== value3)
      arg4.set(value2, {
        ...result,
        properties: rest,
      });
    else {
      let result4 = v8t(result3, variant);
      if (result4 === variant) continue;
      arg4.set(value2, {
        ...result,
        properties: {
          ...rest,
          variant: result4,
        },
      });
    }
    value = true;
  }
  return value;
}

function b8t(arg1, value = [], value2 = new Map()) {
  let value3 = new Map(),
    value4 = new Set(),
    handleAction = (arg12) => {
      if (value4.has(arg12) || arg12.destroyed || !arg12.prototype) return;
      value4.add(arg12);
      let uniqueAncestor = arg12.uniqueAncestor;
      if (uniqueAncestor && uniqueAncestor.prototype) {
        let result = value3.get(uniqueAncestor);
        result ? result.add(arg12) : value3.set(uniqueAncestor, new Set([arg12]));
      }
      arg12.instances.forEach(handleAction);
      arg12.resolvedInstances.forEach(handleAction);
    };
  for (let value9 of arg1) handleAction(value9);
  let value5 = new Map();
  for (let [value9, value10] of value3)
    value5.set(
      value9,
      [...value10].filter((item) => {
        for (let parent = item.parent; parent && item !== value9; parent = parent.parent) {
          if (value10.has(parent)) return false;
          if (parent === value9) break;
        }
        return true;
      }),
    );
  let value6 = new Set(value),
    value7 = new Map(),
    value8 = new Map();
  for (let [value9, value10] of value5) x8t(value9, value10, value6, value7, value8, value2);
  return {
    topsOf: value5,
    befores: value7,
    switchedPaths: value8,
  };
}

function x8t(arg1, arg2, arg3, arg4, arg5, arg6) {
  arg4.set(arg1, g8t(arg1, arg2, arg6));
  let value = new Set();
  if ((arg3.has(arg1) && value.add(``), arg3.size !== 0))
    for (let [value2, value3] of hT(arg1, arg2).at) arg3.has(value3) && value.add(value2);
  arg5.set(arg1, value);
}

var S8t = class {
  constructor(arg1, arg2) {
    this.components = arg1;
    this.graph = arg2;
  }
  reconcileInstances(arg1, arg2, value = new Map(), value2 = []) {
    let { topsOf, befores, switchedPaths } = `topsOf` in arg1 ? arg1 : b8t(arg1, value2, value),
      value3 = new Set(),
      items = [],
      value4 = new Set(),
      result = [...topsOf.keys()].filter((item) => !item.destroyed && item.prototype);
    for (let value5 of dT(result)) {
      if (value5.destroyed || !value5.prototype || !value5.parent) continue;
      let result2 = befores.get(value5),
        overrides = result2.overrides;
      for (let [value9, value10] of overrides) {
        let value11 = value10.node && value.get(value10.node);
        (value11 || value10.children?.some((arg12) => value.has(arg12))) &&
          overrides.set(value9, {
            ...value10,
            node: value11 ?? value10.node,
            children: value10.children?.map((arg12) => value.get(arg12) ?? arg12),
          });
      }
      let value6 = topsOf.get(value5).includes(value5) ? this.retype(value5, arg2, value) : value5,
        result3 = topsOf
          .get(value5)
          .map((item) => (item === value5 ? value6 : item))
          .filter((item) => !item.destroyed && item.parent),
        value7 = new Set(),
        result4 = this.components.overrides.derivation(value6, overrides, arg2, value7, items),
        handleAction = (arg12) => {
          for (let value9 of arg12) {
            if (value9.destroyed || !value9.parent) continue;
            let result5 = result4.deriveTop(value9);
            result5 !== value9 &&
              (result5 && value.set(value9, result5),
              (result3 = result3.flatMap((item) =>
                item === value9 ? (result5 ? [result5] : []) : [item],
              )));
          }
        };
      handleAction(result3);
      for (let value9 = overrides.size !== 0; value9; ) {
        let result5 = _8t(value6, result3, result2, overrides, switchedPaths.get(value5), result4);
        handleAction(result5.map(([, value10]) => value10));
        value9 = result5.some(([value10]) => {
          let result6 = overrides.get(value10);
          return (
            result6?.node !== void 0 ||
            result6?.children !== void 0 ||
            result6?.properties?.variant !== void 0
          );
        });
      }
      result2.variants.size !== 0 &&
        y8t(value6, result3, result2, overrides, result4) &&
        handleAction(result3);
      result4.finish();
      for (let value9 of value7)
        !value9.destroyed &&
          value9.parent &&
          this.components.overrides.removeDropped(value9, arg2, items);
      value6 !== value5 &&
        (value4.add(value6.parent), this.graph.unsafeRemoveNode(value5, arg2, true, false));
      let { value: value8, variants } = result2.variant;
      if (
        topsOf.get(value5).includes(value5) &&
        variants &&
        value8 &&
        value8 === value6.properties.variant
      ) {
        let result5 = P2(value6);
        if (result5 !== variants) this.components.unsafeRemoveOverride(value6, `variant`, void 0, arg2);
        else {
          let result6 = v8t(result5, value8);
          result6 !== value8 &&
            this.components.unsafeApplyChanges(
              value6,
              {
                variant: result6,
              },
              arg2,
            );
        }
      }
      let handleAction2 = (arg12) => {
        arg12.prototype &&
          !value3.has(arg12) &&
          (value3.add(arg12),
          (arg12.isUnique && arg12 !== value6) || arg12.children.forEach(handleAction2));
      };
      result3.forEach(handleAction2);
    }
    for (let value5 of items) {
      for (; value.has(value5); ) value5 = value.get(value5);
      this.graph.unsafeRemoveNode(value5, arg2, true, false);
    }
    this.moveSingleNodeOverrides(value4, value, arg2);
    return {
      successors: value,
      reconciled: value3,
    };
  }
  moveSingleNodeOverrides(arg1, arg2, arg3) {
    let handleAction = (arg12) => {
        let value2 = arg12 && arg2.get(arg12);
        for (; value2 && value2.id === arg12.id; ) ((arg12 = value2), (value2 = arg2.get(arg12)));
        return arg12;
      },
      value = new Set(),
      handleAction2 = (arg12) => {
        if (!value.has(arg12)) {
          value.add(arg12);
          for (let value2 of arg12.children) {
            let overriddenNode = value2.overriddenNode,
              overriddenChild = value2.overriddenChild;
            (handleAction(overriddenNode) !== overriddenNode ||
              handleAction(overriddenChild) !== overriddenChild) &&
              this.components.setOverriddenNode(
                value2,
                arg3,
                handleAction(overriddenNode),
                handleAction(overriddenChild),
              );
          }
          arg12.instances.forEach(handleAction2);
          arg12.resolvedInstances.forEach(handleAction2);
        }
      };
    for (let value2 of arg1) {
      let ownNames = handleAction(value2);
      ownNames.destroyed ||
        (ownNames.instances.forEach(handleAction2), ownNames.resolvedInstances.forEach(handleAction2));
    }
  }
  retype(arg1, arg2, arg3) {
    let node = arg1.prototype.node,
      value = arg3.get(node) ?? node;
    if (value === node && (L2(arg1)?.type ?? arg1.type) === arg1.type) return arg1;
    let result = this.components.createRetyped(arg1, value.type, value),
      type = L2(result)?.type;
    type !== void 0 &&
      type !== result.type &&
      (this.components.detachFromPrototype(result, null),
      (result = this.components.createRetyped(arg1, type, value)));
    let parent = arg1.parent;
    if (
      (this.graph.unsafeInsertNode(result, parent, parent.childIndex(arg1), arg2, false, true),
      arg3.set(arg1, result),
      this.components.takeAllInherited(result),
      this.components.refreshInheritedOnUndo(arg1, arg2, true),
      result.isContainer)
    ) {
      arg1.prototype.childrenOverridden && this.components.setChildrenOverridden(result, arg2, true);
      for (let value2 of [...arg1.children])
        this.components.unsafeChangeParent(value2, result, null, arg2, false);
    }
    return result;
  }
  reconcileInstance(arg1, arg2) {
    let { successors } = this.reconcileInstances([arg1], arg2);
    return successors.get(arg1) ?? arg1;
  }
};
var C8t = class {
  constructor(arg1) {
    this.dirtyVariantContainers = new Set();
    this.inherited = new c8t(this);
    this.nameDependents = new l8t();
    this.variantChangeDepth = 0;
    this.leaving = new Set();
    this.variantStatusChanged = new Set();
    this.graph = arg1;
    this.copy = new s8t(this, arg1);
    this.overrides = new Wbt(this, arg1);
    this.rebase = new n8t(this, arg1);
    this.variantSwitch = new S8t(this, arg1);
  }
  updatePrototypeChainInstances(arg1, arg2, value = false) {
    if (this.graph.sceneManager.isOpeningDocument) return;
    let items = [];
    for (let value4 of arg1) {
      for (
        let value5 = value4;
        value5 &&
        (items.push(value5, ...value5.instances, ...value5.resolvedInstances), !value5.isUnique);
        value5 = value5.parent
      );
      for (let value5 = value4; value5; value5 = value5.parent)
        j2(value5) && items.push(...value5.resolvedInstances);
    }
    let result = u8t(),
      value2 = new Set(),
      value3 = new Set(),
      items2 = [];
    for (let number = 0; number < items.length; number++) {
      let value4 = items[number];
      if (!(value2.has(value4) || value4.destroyed)) {
        value2.add(value4);
        for (
          let value5 = value4;
          value5 &&
          (!value3.has(value5) &&
            value5.prototype &&
            value5.resolvedPrototype !== value5.prototype.node &&
            value5.isInstanceBoundary &&
            !N2(value5) &&
            I2(value5) &&
            (value3.add(value5),
            cIe(value5, result(value5))
              ? value && this.refreshInherited(value5, arg2, true)
              : items2.push(value5)),
          !value5.isUnique);
          value5 = value5.parent
        );
        items.push(...value4.instances, ...value4.resolvedInstances);
      }
    }
    items2.length !== 0 && this.variantSwitch.reconcileInstances(items2, arg2);
  }
  updateInstancesOfDetached(arg1, arg2) {
    let items = [],
      handleAction = (arg12) => {
        for (let value of arg12.instances) oxt(value) ? items.push(value) : handleAction(value);
      };
    handleAction(arg1);
    this.variantSwitch.reconcileInstances(items, arg2);
  }
  insertInstanceClones(arg1, arg2, arg3, arg4, arg5) {
    for (let value of B2(arg2))
      arg5?.has(value) || this.insertClone(arg1, value, arg3 ?? value.children.length, arg4, true);
  }
  insertClone(arg1, arg2, arg3, arg4, arg5) {
    this.graph.unsafeInsertNode(this.createInstancesFromSubtree(arg1), arg2, arg3, arg4, true, arg5);
  }
  removeInstanceClones(arg1, arg2, arg3) {
    for (let value of B2(arg1))
      this.graph.unsafeRemoveNode(value.children[arg2], arg3, true, true, true);
  }
  recloneInstances(arg1, arg2) {
    let items = [],
      handleAction = (arg12) => {
        for (let value of arg12.instances)
          !value.prototype?.childrenOverridden && z2(value) !== value.resolvedPrototype
            ? items.push(value)
            : handleAction(value);
      };
    handleAction(arg1);
    return this.variantSwitch.reconcileInstances(items, arg2).reconciled;
  }
  forgetStaleClauses(arg1) {
    let handleAction = (arg12) => {
      arg12.variantClause && !j2(arg12) && arg12.setVariantClause(arg1.rollback, void 0);
      arg12.prototype || arg12.children.forEach(handleAction);
    };
    for (let value of arg1.rescoped) value.destroyed || handleAction(value);
  }
  markVariantStatusChanged(arg1) {
    this.variantStatusChanged.add(arg1);
  }
  refreshVariantClones() {
    for (let value of this.variantStatusChanged) value.destroyed || this.refreshInstancesOf(value);
    this.variantStatusChanged.clear();
  }
  refreshInstancesOf(arg1) {
    for (let value of arg1.instances)
      (this.takeAllInheritedIn(value, true), this.refreshInstancesOf(value));
  }
  refreshPrototypeChainInstances() {
    this.inherited.refreshPrototypeChains(this.nameDependents);
    this.dirtyVariantContainers.clear();
    this.inherited.refreshStale();
  }
  refreshInheritedLater(arg1, arg2) {
    this.inherited.refreshLater(arg1, arg2);
  }
  takeAllInheritedIn(arg1, arg2, arg3) {
    if ((this.takeAllInherited(arg1, arg3), arg2))
      for (let value of arg1.children) this.takeAllInheritedIn(value, arg2, arg3);
  }
  refreshInheritedOnUndo(arg1, arg2, arg3) {
    let value = new E2((arg12, arg22) => {
      this.refreshInheritedLater(arg1, arg3);
      arg22?.push(value);
    }, arg1);
    arg2?.push(value);
  }
  refreshInherited(arg1, arg2, arg3) {
    this.takeAllInheritedIn(arg1, arg3);
    this.refreshInheritedOnUndo(arg1, arg2, arg3);
  }
  markPrototypeChainsRefreshed(arg1) {
    this.inherited.markRefreshed(arg1);
  }
  setVariants(arg1, arg2, arg3) {
    let variants = arg1.variants;
    arg2?.push(new E2((arg12, arg22) => this.setVariants(arg1, arg22, variants), arg1));
    arg1.unsafeSetVariants(arg3);
    this.rebase.setReusable(arg1, arg2, arg3 !== void 0);
    arg1.scenegraph && (this.markVariantsDirty(arg1), this.graph.notifyPropertyChange(arg1, `variants`));
  }
  isLeavingVariants(arg1) {
    return this.leaving.has(arg1);
  }
  markVariantsDirty(arg1) {
    this.dirtyVariantContainers.add(arg1);
  }
  markPrototypeChainsChanged(arg1) {
    this.inherited.prototypeChainsChanged = true;
    this.markVariantsDirty(arg1);
  }
  deleteRestoringClone(arg1, arg2) {
    let parent = arg2.parent;
    if (!parent || !parent.prototype || parent.prototype.childrenOverridden) {
      arg1.deleteNode(arg2);
      return;
    }
    let result = parent.childIndex(arg2),
      overriddenChild = arg2.overriddenChild;
    arg1.changeVariants([], () => {
      overriddenChild && this.insertClone(overriddenChild, parent, result, arg1.rollback, true);
      arg1.deleteNode(arg2);
    });
  }
  changingVariants(arg1, arg2, arg3, arg4, value = [], value2 = new Map()) {
    let value3 =
      this.variantChangeDepth === 0 ? this.snapshotVariantInstances(arg2, arg4, value2) : void 0;
    this.variantChangeDepth++;
    try {
      value3 &&
        this.switchBeforeLeaving(
          value,
          value3.map(({ instance }) => instance),
          arg1.rollback,
        );
      let descriptor = arg3();
      value3 && this.reconcileChangedInstances(arg1, value3);
      return descriptor;
    } finally {
      this.variantChangeDepth--;
    }
  }
  switchBeforeLeaving(arg1, arg2, arg3) {
    if (arg1.length !== 0) {
      for (let value of arg1) this.leaving.add(value);
      try {
        this.variantSwitch.reconcileInstances(
          arg2.filter(
            (item) => oxt(item) && arg1.some((item2) => item.resolvedPrototype?.isDescendandOf(item2)),
          ),
          arg3,
        );
      } finally {
        for (let value of arg1) this.leaving.delete(value);
      }
    }
  }
  variantInstancesAround(arg1, arg2) {
    let value = new Set(),
      handleAction = (arg12) => {
        for (let value2 of arg12.instances) N2(value2) && value.add(value2);
      },
      handleAction2 = (arg12) => {
        O2(arg12) && handleAction(arg12);
        arg12.children.forEach(handleAction2);
      };
    arg2.forEach(handleAction2);
    for (let value2 of arg1)
      for (let value3 = value2; value3; value3 = value3.parent)
        if (O2(value3)) {
          handleAction(value3);
          for (let value4 of M2(value3))
            for (let value5 of value4.instances) value5.isUnique && value.add(value5);
          break;
        }
    for (let value2 of value) {
      for (let value3 of value2.instances) value.add(value3);
      let result = j2(value2);
      result && handleAction(result);
    }
    return [...value];
  }
  snapshotVariantInstances(arg1, arg2, arg3) {
    let result = this.variantInstancesAround(arg1, arg2);
    return result.length === 0
      ? void 0
      : result.map((item) => {
          let result2 = P2(item);
          return {
            instance: item,
            selected: L2(item),
            path: Z2(item),
            variant: item.properties.variant,
            selectsIn: result2 && (arg3.get(result2) ?? result2),
          };
        });
  }
  reconcileChangedInstances(arg1, arg2) {
    let result = arg2.map((item) => ({
      ...item,
      node: item.instance.destroyed ? this.graph.getNodeByPath(item.path) : item.instance,
    }));
    for (let { node, variant, selectsIn } of result)
      node?.properties.variant &&
        (!P2(node) || (node.properties.variant === variant && P2(node) !== selectsIn)) &&
        this.unsafeRemoveOverride(node, `variant`, void 0, arg1.rollback);
    let value = new Set(
        result.flatMap(({ node }) =>
          node &&
          node.prototype &&
          z2(node) &&
          (z2(node) !== node.resolvedPrototype || L2(node)?.type !== node.type)
            ? [node]
            : [],
        ),
      ),
      { reconciled } = this.variantSwitch.reconcileInstances(value, arg1.rollback);
    for (let { instance, selected, node } of result)
      node &&
        node.prototype &&
        !node.destroyed &&
        !reconciled.has(node) &&
        (node !== instance || L2(node) !== selected) &&
        this.refreshInherited(node, arg1.rollback, false);
  }
  emptyVariantsContainers() {
    return [...this.dirtyVariantContainers].filter((item) => !item.destroyed && M2(item).length === 0);
  }
  resolveVariantInstances(arg1) {
    this.variantChangeDepth++;
    try {
      this.resolveVariantInstancesOnce(arg1);
    } finally {
      this.variantChangeDepth--;
    }
  }
  resolveVariantInstancesOnce(arg1) {
    let value = new Set(),
      handleAction = (arg12) =>
        !arg12.destroyed && arg12.prototype !== void 0 && j2(arg12.prototype.node) !== void 0,
      value2 = new Set();
    for (;;) {
      let items = [];
      for (let value3 of this.dirtyVariantContainers)
        (M2(value3).length !== 0 || value3.destroyed) &&
          (this.dirtyVariantContainers.delete(value3),
          !value2.has(value3) && !value3.destroyed && (value2.add(value3), items.push(value3)));
      if (items.length === 0) break;
      if (this.inherited.prototypeChainsChanged)
        for (let value3 of items)
          for (let value4 of M2(value3))
            for (let value5 of value4.resolvedInstances) N2(value5) || value.add(value5);
      let result = items
        .flatMap((item) => [
          ...M2(item).flatMap((item2) => [...item2.instances].filter((item3) => item3.isUnique)),
          ...[...item.instances].filter(N2),
        ])
        .filter(handleAction)
        .sort((left, right) => gT(right) - gT(left));
      for (let value3 of this.instancesToPullBack(arg1, items))
        !value3.destroyed &&
          value3.prototype &&
          this.copy.pullBack(value3, (arg12) => Xbt(arg12, value3.parent), arg1.rollback);
      for (let value3 of result) handleAction(value3) && this.referToVariantsNode(arg1, value3);
      for (let value3 of items)
        if (!value3.destroyed)
          for (let value4 of M2(value3))
            for (let value5 of [...value4.instances])
              value5.isUnique && handleAction(value5) && this.referToVariantsNode(arg1, value5);
    }
    if (
      (this.variantSwitch.reconcileInstances(
        [...value].filter((item) => !item.destroyed && !cIe(item)),
        arg1.rollback,
      ),
      this.inherited.refreshAfterNameChanges(this.nameDependents),
      value2.size === 0)
    ) {
      let value3 = new Kb();
      for (let value4 of this.inherited.added)
        value4.parent &&
          !value4.isUnique &&
          nIe(value4) &&
          this.refreshPrototypeChainProperties(value4, value3);
      this.inherited.forget();
    } else this.inherited.refreshPrototypeChains(this.nameDependents);
  }
  referToVariantsNode(arg1, arg2) {
    let node = arg2.prototype.node,
      result = j2(node),
      { overriddenProperties, childrenOverridden } = arg2.prototype,
      result2 = K2(result.variants ?? new Map(), node.variantClause);
    this.detachFromPrototype(arg2, arg1.rollback);
    this.attachToPrototype(
      arg2,
      arg1.rollback,
      result,
      new Set(overriddenProperties),
      childrenOverridden,
    );
    result2.size === 0
      ? this.unsafeRemoveOverride(arg2, `variant`, void 0, arg1.rollback)
      : this.unsafeApplyChanges(
          arg2,
          {
            variant: result2,
          },
          arg1.rollback,
        );
    this.variantSwitch.reconcileInstances([arg2], arg1.rollback);
  }
  instancesToPullBack(arg1, arg2) {
    let value = new Set(),
      value2 = new Set(),
      handleAction = (arg12) => {
        arg12.destroyed ||
          (arg12.reusable && value.add(arg12),
          arg12.isUnique && arg12.prototype && value2.add(arg12),
          arg12.children.forEach(handleAction));
      };
    arg1.rescoped.forEach(handleAction);
    this.inherited.added.forEach(handleAction);
    for (let value3 of value)
      for (let value4 of value3.instances) {
        value4.isUnique && value2.add(value4);
        for (let value5 = value4; value5; value5 = value5.parent) value5.reusable && value.add(value5);
      }
    return [...value2]
      .filter((item) => arg2.some((item2) => item.isDescendandOf(item2)))
      .sort((left, right) => gT(left) - gT(right));
  }
  nameChanged(arg1, arg2) {
    if (this.graph.sceneManager.isOpeningDocument) return;
    let value = false;
    for (let value2 = arg2; value2; value2 = value2.parent)
      O2(value2)
        ? (this.markPrototypeChainsChanged(value2), (value = true))
        : value2.instances.size !== 0 && (value = true);
    if (value && !this.nameDependents.isEmpty)
      for (let value2 = arg2; value2; value2 = value2.parent) {
        let value3 = O2(value2) ? value2 : P2(value2);
        value3 && this.inherited.nameChanged(value3, arg1);
      }
  }
  unsafeRestoreInstanceChildren(arg1, arg2) {
    if (!arg1.prototype?.node) throw Error(`Can't restore children of non-instance nodes!`);
    for (let value of [...arg1.children]) this.graph.unsafeRemoveNode(value, arg2, true);
    let result = z2(arg1);
    this.setResolvedPrototype(arg1, arg2, result);
    for (let value of result?.children ?? []) this.insertClone(value, arg1, null, arg2, false);
    this.setChildrenOverridden(arg1, arg2, false);
    this.updatePrototypeChainInstances([arg1], arg2);
  }
  copyNode(arg1, arg2) {
    let uniqueSource = arg1.uniqueSource,
      value = O2(uniqueSource) && this.instantiate(uniqueSource);
    if (value) return value;
    let result = this.createInstancesFromSubtree(arg1);
    result.id = SceneGraph.createUniqueID();
    this.copy.pullBack(result, (arg12) => Ybt(arg12, arg2), null, A2(arg2));
    return result;
  }
  instantiate(arg1) {
    let value = O2(arg1) ? arg1 : j2(arg1);
    if (!value) {
      let result2 = this.createInstancesFromSubtree(arg1);
      result2.id = SceneGraph.createUniqueID();
      return result2;
    }
    let value2 = arg1 === value ? void 0 : arg1.variantClause,
      result = J2(value, value2);
    return result && this.variantInstance(value, result, value2);
  }
  variantInstance(arg1, arg2, arg3) {
    let result = this.createInstancesFromSubtree(arg2);
    this.detachFromPrototype(result, null);
    this.attachToPrototype(result, null, arg1);
    this.setResolvedPrototype(result, null, arg2);
    result.id = SceneGraph.createUniqueID();
    arg3?.size &&
      this.unsafeApplyChanges(
        result,
        {
          variant: arg3,
        },
        null,
      );
    return result;
  }
  insertInstance(arg1, arg2, arg3) {
    let result = this.instantiate(arg1);
    if (!result) return;
    arg1 = L2(result) ?? arg1;
    let result2 = this.graph.beginUpdate();
    if (!result2) return;
    let value, value2;
    if (arg3) {
      for (
        value =
          this.graph.sceneManager.selectionManager.findFrameForPosition(arg3.x, arg3.y, arg2, void 0) ??
          arg2;
        !value.canAcceptChildren([result]);

      )
        value = value.parent;
      let { width, height } = arg1.localBounds(),
        { x, y } = value.worldToLocal(arg3.x, arg3.y);
      value2 = {
        x: x - width / 2,
        y: y - height / 2,
      };
    } else {
      let { width, height } = arg1.localBounds(),
        { x, y, parent } = this.graph.findEmptySpaceOnCanvas(arg2, width, height, 40, `right`);
      value2 = {
        x,
        y,
      };
      value = parent;
    }
    result2.addNode(result, value);
    value.hasLayout() ||
      result2.update(result, {
        x: value2.x,
        y: value2.y,
      });
    this.graph.commitBlock(result2, {
      undo: true,
    });
    this.graph.sceneManager.trackCreatedNodes([result], `component`);
    return result;
  }
  overridesOnClones(arg1, arg2, arg3) {
    let uniqueSource = arg1.uniqueSource,
      options = {
        tables: new Map(),
        entries: [],
      },
      value = new Q2();
    for (let value2 of arg2) {
      let uniqueAncestor = (value2.isUnique ? value2.parent : value2)?.uniqueAncestor;
      if (!uniqueAncestor || !uniqueAncestor.prototype || !ET(value2)) continue;
      let result = options.tables.get(uniqueAncestor);
      if (!result) {
        let value3 = arg3 ? lT(uniqueAncestor) : new Map();
        result = {
          paths: value3,
          overrides: uT(uniqueAncestor, value3),
        };
        options.tables.set(uniqueAncestor, result);
      }
      let { paths, overrides } = result;
      if (!arg3) {
        let result3 = cT(uniqueAncestor, value2, value);
        for (let [value3, value4] of result3) paths.set(value3, value4);
        for (let [value3, value4] of uT(uniqueAncestor, result3)) overrides.set(value3, value4);
      }
      let result2 = sT(value2);
      if (!result2 || result2.uniqueSource !== uniqueSource) continue;
      let parent = value2.parent;
      for (; parent !== uniqueAncestor && (parent.isUnique || !parent.isInstanceBoundary); )
        parent = parent.parent;
      let handleAction = (arg12) => {
        let result3 = paths.get(arg12),
          result4 = sT(arg12);
        result3 !== void 0 &&
          result4 &&
          overrides.has(result3) &&
          options.entries.push({
            instance: uniqueAncestor,
            key: result3,
            named: result4.uniqueSource,
            showing: parent,
            within: parent === uniqueAncestor ? void 0 : paths.get(parent),
          });
        arg12.children.forEach(handleAction);
      };
      handleAction(value2);
    }
    return options;
  }
  moveOverrides(arg1, arg2, arg3, arg4) {
    let uniqueSource = arg1.uniqueSource;
    for (let value8 of arg2) ET(value8) || this.graph.unsafeRemoveNode(value8, arg4, true, false);
    if (arg3.tables.size === 0) return;
    let value = new Set(arg2.filter((item) => item.parent)),
      result = T8t(uniqueSource),
      handleAction = (arg12) => sT(arg12)?.uniqueSource,
      value2 = new Map(),
      handleAction2 = (arg12, arg22) => {
        let result3 = value2.get(arg12);
        if (!result3) {
          result3 = new Map();
          let handleAction6 = (arg13) => {
            for (let value8 of arg13.instances)
              if (!(value8.isUnique || value.has(value8))) {
                for (let parent = value8.parent; parent; parent = parent.parent)
                  if (parent.isUnique && parent.prototype) {
                    let result4 = result3.get(parent);
                    result4 ? result4.push(value8) : result3.set(parent, [value8]);
                  }
                handleAction6(value8);
              }
          };
          handleAction6(arg12);
          value2.set(arg12, result3);
        }
        return result3.get(arg22) ?? [];
      },
      handleAction3 = (arg12, arg22) => {
        let items2 = [],
          value8 = arg22;
        for (; value8 && value8 !== arg12; value8 = value8.parent) {
          if (value.has(value8)) return;
          items2.push(value8);
        }
        return value8 ? items2 : void 0;
      },
      handleAction4 = (arg12, arg22) => {
        let result3 = handleAction3(arg12, arg22);
        if (!result3) return false;
        let value8 = false;
        for (let value9 = result3.length - 1; value9 > 0 && !value8; value9--)
          if (
            ((value8 = handleAction(result3[value9]) === uniqueSource),
            !value8 && !O8t(result3[value9], result))
          )
            return false;
        return value8 || handleAction(arg22) === uniqueSource;
      },
      value3 = new Q2(),
      value4 = new Map(dT([...arg3.tables.keys()]).map((item, index) => [item, index])),
      result2 = [...arg3.entries].sort(
        (left, right) => value4.get(left.instance) - value4.get(right.instance),
      ),
      value5 = new Set();
    for (let { instance, key, named, showing } of result2) {
      let { overrides } = arg3.tables.get(instance),
        result3 = handleAction2(named, instance),
        value8 = E8t(showing, result) ? result3.filter((item) => handleAction4(showing, item)) : [],
        value9 =
          value8.length === 1
            ? value8[0]
            : result3.find(
                (item) =>
                  item.uniqueAncestor === instance &&
                  handleAction3(instance, item) !== void 0 &&
                  value3.relative(item, instance) === key,
              );
      if (!value9) {
        overrides.delete(key);
        continue;
      }
      let uniqueAncestor = value9.uniqueAncestor,
        result4 = value3.relative(value9, uniqueAncestor);
      if (uniqueAncestor !== instance || result4 !== key) {
        let result5 = arg3.tables.get(uniqueAncestor);
        result5 ||
          ((result5 = {
            paths: new Map(),
            overrides: new Map(),
          }),
          arg3.tables.set(uniqueAncestor, result5));
        let result6 = overrides.get(key);
        overrides.delete(key);
        result5.overrides.has(result4) || result5.overrides.set(result4, result6);
      }
      for (let value10 = value9; value10; value10 = value10.parent)
        if (handleAction(value10) === uniqueSource) {
          value5.add(value10);
          break;
        }
    }
    let value6 = new Map(
        dT([...new Set([...value5].map((item) => item.uniqueAncestor))]).map((item, index) => [
          item,
          index,
        ]),
      ),
      handleAction5 = (arg12) => value6.get(arg12.uniqueAncestor),
      items = [],
      value7 = new Set();
    for (let value8 of [...value5].sort((left, right) => handleAction5(left) - handleAction5(right)))
      !value8.destroyed &&
        value8.parent &&
        this.overrides.deriveSlot(
          value8.parent,
          value8.parent.childIndex(value8),
          value8,
          (arg12) => arg3.tables.get(arg12)?.overrides,
          arg4,
          items,
          value7,
        );
    for (let value8 of value)
      !value8.destroyed &&
        value8.parent &&
        !value7.has(value8) &&
        this.overrides.removeDropped(value8, arg4, items);
    for (let value8 of items) this.graph.unsafeRemoveNode(value8, arg4, true, false);
  }
  moveOverridesWhole(arg1, arg2, arg3, arg4, arg5) {
    let uniqueSource = arg1.uniqueSource;
    for (let value4 of arg2) ET(value4) || this.graph.unsafeRemoveNode(value4, arg5, true, false);
    let value = new Set();
    for (let value4 of arg4)
      if (value4.prototype?.childrenOverridden) {
        let uniqueAncestor = value4.uniqueAncestor;
        if (uniqueAncestor && uniqueAncestor.prototype) {
          value.add(uniqueAncestor);
          let result2 = arg3.tables.get(uniqueAncestor),
            value5 = result2?.paths.get(value4),
            value6 = value5 === void 0 ? void 0 : result2.overrides.get(value5);
          value6?.children && (value6.children = [...value4.children]);
        }
      }
    for (let value4 of arg3.tables.keys()) value.add(value4);
    if (value.size === 0) return;
    let handleAction = (arg12) => {
      for (let value4 of [...arg12.instances, ...arg12.resolvedInstances]) {
        let uniqueAncestor = value4.uniqueAncestor;
        uniqueAncestor &&
          uniqueAncestor.prototype &&
          !value.has(uniqueAncestor) &&
          (value.add(uniqueAncestor), handleAction(uniqueAncestor));
        uniqueAncestor !== value4 && handleAction(value4);
      }
    };
    for (let value4 of arg4) value4.prototype?.childrenOverridden && handleAction(value4);
    [...value].forEach(handleAction);
    let value2 = new Map(arg3.tables),
      handleAction2 = (arg12) => {
        let result2 = value2.get(arg12);
        if (!result2) {
          let result3 = lT(arg12);
          result2 = {
            paths: result3,
            overrides: uT(arg12, result3),
          };
          value2.set(arg12, result2);
        }
        return result2;
      };
    value.forEach(handleAction2);
    let result = T8t(uniqueSource),
      value3 = new Set(),
      handleAction3 = (arg12, arg22, arg32, arg42) => {
        if (value3.has(arg12)) return;
        let uniqueSource2 = sT(arg12)?.uniqueSource,
          value4 = arg22 || uniqueSource2 === uniqueSource;
        if ((value4 && uniqueSource2 === arg32 && arg42.push(arg12), value4 || O8t(arg12, result)))
          for (let value5 of arg12.children) handleAction3(value5, value4, arg32, arg42);
      },
      items = [],
      handleAction4 = (arg12) => {
        !arg12.destroyed &&
          arg12.prototype &&
          this.overrides.deriveInstance(arg12, handleAction2(arg12).overrides, arg5, void 0, items);
      };
    for (let value4 of dT([...value])) {
      if (value4.destroyed || !value4.prototype) continue;
      let result2 = arg3.entries.filter((item) => item.instance === value4),
        value5 = new Set();
      if (result2.length !== 0) {
        let { overrides } = handleAction2(value4);
        this.overrides.deriveInstance(value4, overrides, arg5, value3);
        let result3 = lT(value4),
          value6 = new Map();
        for (let [value7, value8] of result3) {
          let value9 = false;
          for (let value10 = value7; value10 && value10 !== value4; value10 = value10.parent)
            value9 ||= value3.has(value10);
          value9 || value6.set(value8, value7);
        }
        for (let { key, named, within } of result2) {
          let value7 = within === void 0 ? value4 : value6.get(within),
            items2 = [];
          if (value7 && E8t(value7, result))
            for (let value8 of value7.children) handleAction3(value8, false, named, items2);
          if (items2.length !== 1) continue;
          let uniqueAncestor = (items2[0].isUnique ? items2[0].parent : items2[0]).uniqueAncestor,
            result4 = (uniqueAncestor === value4 ? result3 : lT(uniqueAncestor)).get(items2[0]);
          if (uniqueAncestor === value4 && result4 === key) continue;
          let overrides2 = handleAction2(uniqueAncestor).overrides,
            result5 = overrides.get(key);
          overrides.delete(key);
          overrides2.has(result4) || overrides2.set(result4, result5);
          uniqueAncestor !== value4 && value5.add(uniqueAncestor);
        }
      }
      value5.forEach(handleAction4);
      handleAction4(value4);
    }
    for (let value4 of items) this.graph.unsafeRemoveNode(value4, arg5, true, false);
  }
  unsafeChangeParent(arg1, arg2, arg3, arg4, value = true, value2 = false) {
    if (!arg2) {
      this.graph.unsafeRemoveNode(arg1, arg4, true, value, value2);
      return;
    }
    if (arg2 === arg1 || arg2.isDescendandOf(arg1))
      throw Error(
        `Can't move '${arg1.id}' under '${arg2.id}' because '${arg2.id}' is inside '${arg1.id}'!`,
      );
    if (!arg1.parent) {
      this.graph.unsafeInsertNode(arg1, arg2, arg3, arg4, value, value2);
      return;
    }
    arg1.parent !== arg2 && arg2.assertCanAddChild(arg1, arg3);
    let parent = arg1.parent,
      result = parent.childIndex(arg1);
    if ((arg4 && arg4.push(new qFe(arg1, parent, result, parent === arg2 && value)), parent !== arg2)) {
      this.inherited.nodeAdded(arg1);
      let value3 = value
          ? B2(parent).map((item) => {
              let result4 = EIe(item, parent, arg2);
              return {
                clone: item.children[result],
                target: result4 && tIe(result4, arg2) ? result4 : void 0,
              };
            })
          : [],
        items = [],
        handleAction = (arg12) => {
          if (arg12?.parent) {
            items.push(arg12);
            let result4 = arg12.parent.childIndex(arg12);
            for (let value5 of B2(arg12.parent)) handleAction(value5.children[result4]);
          }
        },
        value4 = new Set();
      for (let { clone, target } of value3) target ? value4.add(target) : handleAction(clone);
      let items2 = [parent, arg2],
        result2 = items2.some((item) => item.prototype?.childrenOverridden),
        result3 = this.overridesOnClones(arg1, items, result2);
      if (
        (parent.removeChild(arg1),
        this.graph.unsafeInsertNode(arg1, arg2, arg3, null, false, true),
        !value2)
      ) {
        let handleAction2 = (arg12) => {
          let value5 = arg12.properties.resolved.name || arg12;
          this.nameChanged(value5, parent);
          this.nameChanged(value5, arg2);
          arg12.children.forEach(handleAction2);
        };
        handleAction2(arg1);
      }
      if (value) {
        this.insertInstanceClones(arg1, arg2, arg3, arg4, value4);
        for (let { clone, target } of value3)
          if (target) {
            let value5 = axt(clone) && fT(target, [clone]);
            if (value5)
              throw Error(`'${arg1.id}' would end up in a cycle in the reference graph: ${pT(value5)}!`);
            this.unsafeChangeParent(clone, target, arg3 ?? target.children.length, arg4, true, true);
          }
        result2
          ? this.moveOverridesWhole(arg1, items, result3, items2, arg4)
          : this.moveOverrides(arg1, items, result3, arg4);
      }
    } else if (arg3 !== null && (parent.setChildIndex(arg1, arg3), value))
      for (let value3 of B2(parent))
        this.unsafeChangeParent(value3.children[result], value3, arg3, null, true, true);
    value &&
      !value2 &&
      parent !== arg2 &&
      this.updatePrototypeChainInstances(
        [parent, arg2],
        arg4,
        arg1.isUnique && (parent.prototype !== void 0 || arg2.prototype !== void 0),
      );
  }
  unsafeSplice(arg1, arg2, arg3, arg4, arg5, arg6) {
    let value = arg3.length !== 0 && arg4.length !== 0,
      result = [...arg5.keys()].flatMap((item) =>
        [...item.instances].filter(
          (item2) => item2.isUnique && !arg3.some((item3) => item2.isDescendandOf(item3)),
        ),
      );
    this.variantSwitch.reconcileInstances(result, arg6, new Map(arg5), result);
    let value2 = value ? B2(arg1) : [],
      handleAction = (arg12) => !ET(arg12) && [...arg12.instances].every(handleAction),
      value3 = new Set(
        value2.filter((item) =>
          arg3.every((item2, index) => {
            let value4 = item.children[arg2 + index];
            return (
              value4 !== void 0 &&
              !value4.isUnique &&
              value4.prototype?.node === item2 &&
              handleAction(value4)
            );
          }),
        ),
      );
    for (let [value4, value5] of arg4.entries())
      this.graph.unsafeInsertNode(value5, arg1, arg2 + value4, arg6, !value);
    let handleAction2 = (arg12, arg22) => {
      for (let value4 of [...arg12.children]) handleAction2(value4, true);
      arg22 &&
        arg12.reusable &&
        !O2(arg12) &&
        !j2(arg12) &&
        !arg5.has(arg12) &&
        this.rebase.setReusable(arg12, arg6, false, arg12);
    };
    if (value) for (let value4 of arg3) handleAction2(value4, false);
    this.switchBeforeLeaving(arg3, this.variantInstancesAround([arg1], arg3), arg6);
    for (let value4 of arg3) this.detachInstancesOfRemoved(value4, arg6);
    let result2 = b8t(value2.filter((item) => !value3.has(item)));
    for (let value4 of arg3) this.graph.unsafeRemoveNode(value4, arg6, true, !value);
    for (let value4 of value3)
      if (!value4.destroyed) {
        for (let value5 of value4.children.slice(arg2, arg2 + arg3.length))
          this.graph.unsafeRemoveNode(value5, arg6, true, true, true);
        for (let [value5, value6] of arg4.entries())
          this.insertClone(value6, value4, arg2 + value5, arg6, true);
      }
    this.variantSwitch.reconcileInstances(result2, arg6);
    value && this.updatePrototypeChainInstances([arg1], arg6, arg1.prototype !== void 0);
  }
  unsafeClearChildren(arg1, arg2) {
    if (arg1.prototype?.node) {
      arg2?.push(new E2((arg12, arg22) => this.unsafeRestoreInstanceChildren(arg1, arg22), arg1));
      for (let value of [...arg1.children]) this.graph.unsafeRemoveNode(value, null, true);
      this.setChildrenOverridden(arg1, null, true);
    } else for (let value of [...arg1.children]) this.graph.unsafeRemoveNode(value, arg2, true);
  }
  detachInstancesOfRemoved(arg1, arg2) {
    let result = arg1.parent.children.find((item) => item !== arg1 && item.id === arg1.id),
      value = new Map(),
      handleAction = (arg12) => {
        arg12.reusable && value.set(arg12.id, arg12);
        arg12.children.forEach(handleAction);
      };
    result && handleAction(result);
    let handleAction2 = (arg12) => {
        let result2 = value.get(arg12.id);
        if (!result2) this.rebase.setReusable(arg12, arg2, false, arg1);
        else
          for (let value2 of [...arg12.instances]) {
            if (value2.isDescendandOf(arg1)) continue;
            let { overriddenProperties, childrenOverridden } = value2.prototype;
            this.detachFromPrototype(value2, arg2);
            this.attachToPrototype(
              value2,
              arg2,
              result2,
              new Set(overriddenProperties),
              childrenOverridden,
            );
            arg2 && this.snapshotProperties(value2, CT, arg2);
            this.takeAllInherited(value2);
          }
      },
      handleAction3 = (arg12) => {
        O2(arg12)
          ? (handleAction2(arg12), arg12.children.forEach(handleAction3))
          : (arg12.children.forEach(handleAction3), handleAction2(arg12));
      };
    handleAction3(arg1);
  }
  propertyChanged(arg1, arg2) {
    if (arg2 === `children`)
      for (let value = arg1; value; value = value.parent)
        O2(value) && this.dirtyVariantContainers.add(value);
    else if (
      arg2 === `reusable` ||
      arg2 === `variantClause` ||
      (arg2 === `prototype` && arg1.isUnique && !arg1.prototype && !arg1.destroyed)
    ) {
      let result = A2(arg1.parent);
      result && this.dirtyVariantContainers.add(result);
    }
  }
  resolveInstances(arg1) {
    this.resolveVariantInstances(arg1);
    for (
      let result = this.emptyVariantsContainers();
      result.length !== 0;
      result = this.emptyVariantsContainers()
    ) {
      for (let value of result)
        (this.dirtyVariantContainers.delete(value), this.deleteRestoringClone(arg1, value));
      this.resolveVariantInstances(arg1);
    }
  }
  finishBlock(arg1) {
    this.forgetStaleClauses(arg1);
    this.refreshVariantClones();
  }
  nodeAdded(arg1) {
    this.graph.sceneManager.isOpeningDocument || this.inherited.nodeAdded(arg1);
  }
  nodeRegistered(arg1) {
    this.nameDependents.inserted(arg1);
  }
  nodeRemoved(arg1) {
    this.nameDependents.removed(arg1);
  }
  stateOf(arg1) {
    let componentState = arg1.componentState;
    componentState ||
      ((componentState = {
        prototype: void 0,
        instances: void 0,
        resolvedPrototype: void 0,
        resolvedInstances: void 0,
        overridden: void 0,
        consultedNames: void 0,
      }),
      (arg1.componentState = componentState));
    return componentState;
  }
  setResolvedPrototype(arg1, arg2, arg3) {
    let result = this.stateOf(arg1),
      value = arg3 === result.prototype?.node ? void 0 : arg3,
      resolvedPrototype = result.resolvedPrototype;
    value !== resolvedPrototype &&
      (arg2?.push(
        new E2((arg12, arg22) => this.setResolvedPrototype(arg1, arg22, resolvedPrototype), arg1),
      ),
      resolvedPrototype && resolvedPrototype.componentState?.resolvedInstances?.delete(arg1),
      (result.resolvedPrototype = value),
      value && (this.stateOf(value).resolvedInstances ??= new Set()).add(arg1));
  }
  setOverriddenNode(arg1, arg2, arg3, value = arg3) {
    let value2 = arg3 !== void 0 && arg3 !== value && arg3.uniqueSource.overriddenChild !== void 0;
    this.storeNodeOverride(
      arg1,
      arg2,
      arg3 && value
        ? {
            shown: arg3,
            child: value,
            shownIsOverride: value2,
          }
        : void 0,
    );
  }
  storeNodeOverride(arg1, arg2, arg3) {
    let overridden = arg1.componentState?.overridden;
    (arg3?.shown !== overridden?.shown ||
      arg3?.child !== overridden?.child ||
      arg3?.shownIsOverride !== overridden?.shownIsOverride) &&
      (arg2?.push(new E2((arg12, arg22) => this.storeNodeOverride(arg1, arg22, overridden), arg1)),
      (this.stateOf(arg1).overridden = arg3));
  }
  copyOverriddenNode(arg1, arg2) {
    let overridden = arg1.componentState?.overridden;
    overridden && (this.stateOf(arg2).overridden = overridden);
  }
  attachToPrototype(arg1, arg2, arg3, arg4, value = false) {
    let result = this.stateOf(arg1);
    if (result.prototype) throw Error(`Already attached to a prototype!`);
    arg2?.push(new E2((arg12, arg22) => this.detachFromPrototype(arg1, arg22), arg1));
    let value2 = P2(arg1) !== void 0;
    result.prototype = {
      node: arg3,
      overriddenProperties: arg4,
      childrenOverridden: value,
    };
    (this.stateOf(arg3).instances ??= new Set()).add(arg1);
    arg3.scenegraph?.notifyPropertyChange(arg3, `instances`);
    arg1.onPrototypeChanged();
    value2 !== (P2(arg1) !== void 0) && arg1.scenegraph?.components.markVariantStatusChanged(arg1);
    arg1.scenegraph?.notifyPropertyChange(arg1, `reusable`);
  }
  setChildrenOverridden(arg1, arg2, arg3, value = true) {
    let value2 = arg1.componentState?.prototype;
    if (value2) {
      let childrenOverridden = value2.childrenOverridden;
      if (childrenOverridden === arg3) return;
      arg2?.push(
        new E2(
          (arg12, arg22) => this.setChildrenOverridden(arg1, arg22, childrenOverridden, value),
          arg1,
        ),
      );
      value2.childrenOverridden = arg3;
      arg1.scenegraph?.notifyPropertyChange(arg1, `children`);
      value && arg1.scenegraph?.components.recloneInstances(arg1, arg2);
    }
  }
  detachFromPrototype(arg1, arg2, arg3) {
    let componentState = arg1.componentState;
    if (!componentState?.prototype) return;
    arg1.onDetachingFromPrototype();
    let options = {
        node: componentState.prototype.node,
        overriddenProperties: structuredClone(componentState.prototype.overriddenProperties),
        childrenOverridden: componentState.prototype.childrenOverridden,
      },
      resolvedPrototype = componentState.resolvedPrototype,
      value = arg3 ?? (arg2 ? arg1.properties.values.slice() : void 0);
    arg2?.push(
      new E2((arg12, arg22) => {
        this.attachToPrototype(
          arg1,
          null,
          options.node,
          options.overriddenProperties,
          options.childrenOverridden,
        );
        this.setResolvedPrototype(arg1, null, resolvedPrototype);
        arg22?.push(new E2((arg13, arg23) => this.detachFromPrototype(arg1, arg23, value), arg1));
      }, arg1),
    );
    this.setResolvedPrototype(arg1, null, void 0);
    let value2 = P2(arg1) !== void 0;
    if (
      (componentState.prototype.node.componentState?.instances?.delete(arg1),
      componentState.prototype.node.scenegraph?.notifyPropertyChange(
        componentState.prototype.node,
        `instances`,
      ),
      (componentState.prototype = void 0),
      arg1.onPrototypeChanged(),
      value2 && arg1.scenegraph?.components.markVariantStatusChanged(arg1),
      arg3)
    ) {
      let values = arg1.properties.values;
      for (let number = 0; number < arg3.length; number++)
        values[number] !== arg3[number] && arg1.setInherited(CT[number], arg3[number]);
    }
    arg1.scenegraph?.notifyPropertyChange(arg1, `prototype`);
  }
  setOverriddenProperties(arg1, arg2, arg3) {
    let value = arg1.componentState?.prototype;
    if (value) {
      arg2.length !== 0 && (value.overriddenProperties ??= new Set());
      for (let value2 of arg2) value.overriddenProperties.add(value2);
      for (let value2 of arg3) value.overriddenProperties?.delete(value2);
      value.overriddenProperties?.size === 0 && (value.overriddenProperties = void 0);
    }
  }
  consultedName(arg1, arg2, arg3) {
    let result = this.stateOf(arg1);
    result.consultedNames ??= new Map();
    let result2 = result.consultedNames.get(arg2);
    result2 || ((result2 = new Set()), result.consultedNames.set(arg2, result2));
    result2.add(arg3);
    arg1.destroyed || arg1.scenegraph?.components.nameDependents.add(arg1, arg2, arg3);
  }
  propertyAssigned(arg1, arg2) {
    let value = arg2 === `variant` ? void 0 : new Kb(),
      result = O2(arg1);
    for (let value2 of arg1.instances)
      (result && value2.id !== arg1.id) || this.takeInherited(value2, arg2, value);
    this.passToOtherVariants(arg1, arg2, value);
  }
  overrideChanged(arg1, arg2) {
    let value = arg2 === `variant` ? void 0 : new Kb();
    for (let value2 of arg1.instances)
      (I2(value2) || P2(value2)) && this.takeInherited(value2, arg2, value);
    this.passToOtherVariants(arg1, arg2, value);
  }
  passToOtherVariants(arg1, arg2, arg3) {
    let result = j2(arg1);
    if (result) for (let value of result.instances) N2(value) && this.takeInherited(value, arg2, arg3);
    if (!arg1.isUnique)
      for (let parent = arg1.parent; parent; parent = parent.parent) {
        if (parent.instances.size !== 0 && P2(parent)) {
          let value = new Map(),
            items = [...parent.instances];
          for (let number = 0; number < items.length; number++) {
            let value2 = items[number];
            if (I2(value2)) {
              let text = `${value2.prototype.node.localID}/${value2.resolvedPrototype?.localID}`,
                result2 = value.get(text);
              result2 ? result2.push(value2) : value.set(text, [value2]);
            }
            items.push(...value2.instances);
          }
          for (let value2 of value.values()) {
            let result2 = value2.findIndex((item) => {
              let result4 = mIe(arg1, parent, item);
              return result4 !== void 0 && !result4.isUnique;
            });
            if (result2 === -1) continue;
            let result3 = mIe(arg1, parent, value2[result2]);
            this.takeInherited(result3, arg2, arg3);
            let value3 = new Set(value2.slice(result2 + 1));
            if (value3.size !== 0) {
              for (let value4 of result3.prototype.node.instances)
                for (let parent2 = value4.parent; parent2; parent2 = parent2.parent)
                  if (value3.has(parent2)) {
                    this.takeInherited(value4, arg2, arg3);
                    break;
                  }
            }
          }
        }
        if (parent.isUnique) break;
      }
  }
  takeInherited(arg1, arg2, arg3) {
    if (!arg1.prototype) throw Error(`Received property change event with no prototype: ${arg2}`);
    if (
      (arg2 === `width` && !arg1.hasFixedSize(R6.Horizontal)) ||
      (arg2 === `height` && !arg1.hasFixedSize(R6.Vertical)) ||
      ((arg2 === `x` || arg2 === `y`) && arg1.isInLayout()) ||
      arg1.prototype.overriddenProperties?.has(arg2)
    )
      return;
    let result = AKe(arg1, arg2, arg3);
    if (result) {
      if (arg1.setInherited(arg2, result.properties[arg2]))
        arg2 === `name` && w8t(arg1) && arg3?.clear();
      else
        for (let value of arg1.instances)
          (I2(value) || P2(value)) && this.takeInherited(value, arg2, arg3);
    }
  }
  takeAllInherited(arg1, arg2) {
    let value = arg1.prototype;
    if (!value) return false;
    let overriddenProperties = value.overriddenProperties,
      handleAction = (arg12, arg22) => this.consultedName(arg1, arg12, arg22),
      handleAction2 = (arg12, arg22) =>
        arg22 !== void 0 &&
        !overriddenProperties?.has(arg12) &&
        arg1.setInherited(arg12, arg22.properties[arg12]),
      result = kKe(arg1, handleAction, arg2),
      result2 = handleAction2(`variant`, result(`variant`));
    result2 && (arg2?.clear(), (result = kKe(arg1, handleAction, arg2)));
    for (let value2 of CT)
      value2 !== `variant` &&
        handleAction2(value2, result(value2)) &&
        ((result2 = true), value2 === `name` && w8t(arg1) && arg2?.clear());
    return result2;
  }
  refreshPrototypeChainProperties(arg1, arg2) {
    let handleAction = (arg12) => {
      rIe(arg12) && this.takeAllInherited(arg12, arg2);
      arg12.children.forEach(handleAction);
    };
    handleAction(arg1);
  }
  createClone(arg1) {
    let result = SceneGraph.createNode(arg1.id, arg1.type, arg1.properties);
    this.attachToPrototype(result, null, arg1);
    return result;
  }
  createInstancesFromSubtree(arg1, arg2, arg3) {
    let value = arg3?.get(arg1);
    if (value) return this.createInstancesFromSubtree(value, arg2);
    let result = this.createClone(arg1);
    arg2?.addChild(result);
    for (let value2 of arg1.children) this.createInstancesFromSubtree(value2, result, arg3);
    return result;
  }
  setClonedNode(arg1, arg2, arg3) {
    let { overriddenProperties, childrenOverridden } = arg1.prototype;
    this.detachFromPrototype(arg1, arg2);
    arg1.id !== arg3.id && mT(arg2, arg1, arg3.id);
    this.attachToPrototype(arg1, arg2, arg3, new Set(overriddenProperties), childrenOverridden);
  }
  createRetyped(arg1, arg2, arg3) {
    let result = SceneGraph.createNode(arg1.id, arg2, arg1.properties);
    this.attachToPrototype(result, null, arg3, new Set(arg1.prototype?.overriddenProperties), false);
    this.rebase.setReusable(result, null, arg1.reusable);
    result.setVariantClause(null, arg1.variantClause);
    this.copyOverriddenNode(arg1, result);
    this.graph.sceneManager.fileManager.dropInapplicableOverrides(result, null);
    return result;
  }
  unsafeApplyChanges(arg1, arg2, arg3) {
    let items = [];
    if (arg1.prototype)
      for (let value in arg2) arg1.prototype.overriddenProperties?.has(value) || items.push(value);
    this.unsafeApplyChangesWithOverrides(arg1, arg2, items, [], arg3);
  }
  snapshotProperties(arg1, arg2, arg3) {
    let options = {};
    for (let value of arg2) options[value] = arg1.properties[value];
    let items = [],
      items2 = [];
    for (let value of arg2)
      (arg1.prototype?.overriddenProperties?.has(value) ? items : items2).push(value);
    arg3.push(
      new E2((arg12, arg22) => {
        this.unsafeApplyChangesWithOverrides(arg1, options, items, items2, arg22);
      }, arg1),
    );
  }
  unsafeApplyChangesWithOverrides(arg1, arg2, arg3, arg4, arg5) {
    if (
      ((arg3 = arg3.filter((item) => !arg1.prototype?.overriddenProperties?.has(item))),
      (arg4 = arg4.filter((item) => arg1.prototype?.overriddenProperties?.has(item))),
      arg5)
    ) {
      let options = {};
      for (let value in arg2) options[value] = arg1.properties[value];
      arg5.push(
        new E2(
          (arg12, arg22) => this.unsafeApplyChangesWithOverrides(arg1, options, arg4, arg3, arg22),
          arg1,
        ),
      );
      rememberProperties(arg5.at(-1), options);
    }
    let result = [...arg3, ...arg4].filter(
      (item) => !(item in arg2) || arg1.properties[item] === arg2[item],
    );
    this.setOverriddenProperties(arg1, arg3, arg4);
    arg1.assign(arg2);
    for (let value of result) this.overrideChanged(arg1, value);
  }
  unsafeRemoveOverride(arg1, arg2, arg3, arg4) {
    arg1.prototype?.overriddenProperties?.has(arg2) &&
      this.unsafeApplyChangesWithOverrides(
        arg1,
        {
          [arg2]: arg3,
        },
        [],
        [arg2],
        arg4,
      );
  }
};
function w8t(arg1) {
  for (let parent = arg1.parent; parent; parent = parent.parent) if (O2(parent)) return true;
  return false;
}

function T8t(arg1) {
  let value = new Set();
  for (let parent = arg1.parent; parent; parent = parent.parent) value.add(parent);
  return value;
}

function E8t(arg1, arg2) {
  for (let value = arg1; value; value = value.prototype?.node) if (arg2.has(value)) return true;
  for (
    let resolvedPrototype = arg1.resolvedPrototype;
    resolvedPrototype;
    resolvedPrototype = resolvedPrototype.resolvedPrototype
  )
    if (arg2.has(resolvedPrototype)) return true;
  return false;
}

function D8t(arg1) {
  let result = sT(arg1);
  return result ? D8t(result.uniqueSource) : arg1;
}

function O8t(arg1, arg2) {
  let uniqueSource = arg1.uniqueSource,
    result = D8t(uniqueSource);
  return arg2.has(uniqueSource) || (arg2.has(result) && uniqueSource.prototype?.node === result);
}

function gT(arg1) {
  let number = 0;
  for (let parent = arg1.parent; parent; parent = parent.parent) number++;
  return number;
}

var k8t = 0.5;
var _T = 10;
function A8t(arg1, arg2, arg3) {
  let value = new Q4(),
    items = [],
    items2 = [],
    value2 = new w6(),
    value3 = new Q4(),
    number = 0,
    number2 = 0,
    value4 = 1 / 0,
    value5 = -1 / 0,
    value6 = 1 / 0,
    value7 = -1 / 0;
  for (let value14 of arg1)
    value14.layout.enabled
      ? (value2.copyFrom(arg2).append(value14.getWorldMatrix()),
        value3.copyFrom(value14.localBounds()),
        value3.transform(value2),
        value.unionBounds(value3),
        (number += value3.width),
        (number2 += value3.height),
        (value4 = Math.min(value4, value3.centerX)),
        (value5 = Math.max(value5, value3.centerX)),
        (value6 = Math.min(value6, value3.centerY)),
        (value7 = Math.max(value7, value3.centerY)),
        items.push({
          node: value14,
          properties: {},
          mainMin: value3.minX,
          mainMax: value3.maxX,
          crossMin: value3.minY,
          crossMax: value3.maxY,
        }))
      : items2.push({
          node: value14,
          properties: {},
          mainMin: 0,
          mainMax: 0,
          crossMin: 0,
          crossMax: 0,
        });
  if (items.length === 0)
    return {
      children: items2,
      properties: {
        horizontalSizing: B6.FitContent,
        verticalSizing: B6.FitContent,
        layoutMode: z6.Vertical,
        layoutChildSpacing: _T,
        layoutJustifyContent: V6.Start,
        layoutAlignItems: H6.Start,
        layoutPadding: [_T, _T, _T, _T],
      },
    };
  if (items.length === 1 && items[0].node.type === `text`) {
    items[0].properties.layoutPosition = U6.Auto;
    let value14 = _T,
      value15 = _T;
    arg3 &&
      ((value14 = Math.min(Math.max(value.minY - arg3.minY, 0), Math.max(arg3.maxY - value.maxY, 0))),
      (value15 = Math.min(Math.max(value.minX - arg3.minX, 0), Math.max(arg3.maxX - value.maxX, 0))));
    let value16;
    arg3 ||
      (value16 = new Q4(
        value.minX - value15,
        value.minY - value14,
        value.maxX + value15,
        value.maxY + value14,
      ));
    return {
      children: items.concat(items2),
      bounds: value16,
      properties: {
        horizontalSizing: B6.FitContent,
        verticalSizing: B6.FitContent,
        layoutMode: z6.Vertical,
        layoutChildSpacing: _T,
        layoutJustifyContent: V6.Center,
        layoutAlignItems: H6.Center,
        layoutPadding: [value14, value15],
      },
    };
  }
  let value8 = number > value.width + k8t,
    value9 = number2 > value.height + k8t,
    value10;
  value10 =
    !value8 && value9
      ? z6.Horizontal
      : !value9 && value8
        ? z6.Vertical
        : value5 - value4 > value7 - value6
          ? z6.Horizontal
          : z6.Vertical;
  let minY = value.minY,
    maxY = value.maxY;
  if (value10 === z6.Vertical) {
    minY = value.minX;
    maxY = value.maxX;
    for (let value14 of items) {
      let mainMin = value14.mainMin,
        mainMax = value14.mainMax;
      value14.mainMin = value14.crossMin;
      value14.mainMax = value14.crossMax;
      value14.crossMin = mainMin;
      value14.crossMax = mainMax;
    }
  }
  items.sort(P8t);
  let value11 = maxY - minY,
    number3 = 0;
  for (let value14 of items) j8t(value14, value11) && number3++;
  let value12 = number3 >= 2;
  for (let value14 of items)
    (value12 && j8t(value14, value11) && (value14.properties = L8t(value14.node, value10)),
      (value14.properties.layoutPosition = U6.Auto));
  let number4 = 0,
    number5 = 0,
    number6 = 0,
    number7 = 0;
  arg3
    ? ((number4 = Math.max(value.minY - arg3.minY, 0)),
      (number5 = Math.max(arg3.maxX - value.maxX, 0)),
      (number6 = Math.max(arg3.maxY - value.maxY, 0)),
      (number7 = Math.max(value.minX - arg3.minX, 0)))
    : items.length === 1 && ((number4 = _T), (number5 = _T), (number6 = _T), (number7 = _T));
  let value13;
  arg3 ||
    (value13 = new Q4(
      value.minX - number7,
      value.minY - number4,
      value.maxX + number5,
      value.maxY + number6,
    ));
  return {
    children: items.concat(items2),
    bounds: value13,
    properties: {
      ...I8t(value10, value12),
      layoutMode: value10,
      layoutChildSpacing: M8t(items),
      layoutJustifyContent: V6.Start,
      layoutAlignItems: N8t(items, minY, maxY),
      layoutPadding: [number4, number5, number6, number7],
    },
  };
}

function j8t(arg1, arg2) {
  return f3(arg1.crossMax - arg1.crossMin, arg2, k8t);
}

function M8t(arg1) {
  if (arg1.length < 2) return _T;
  let items = [];
  for (let number = 1; number < arg1.length; number++)
    items.push(Math.max(arg1[number].mainMin - arg1[number - 1].mainMax, 0));
  items.sort(F8t);
  let result = Math.floor(items.length / 2);
  return items.length % 2 == 1 ? items[result] : (items[result - 1] + items[result]) / 2;
}

function N8t(arg1, arg2, arg3) {
  if (arg1.length < 2) return H6.Start;
  let value = (arg2 + arg3) / 2,
    number = 0,
    number2 = 0,
    number3 = 0;
  for (let value2 of arg1)
    ((number += Math.abs(value2.crossMin - arg2)),
      (number2 += Math.abs((value2.crossMin + value2.crossMax) / 2 - value)),
      (number3 += Math.abs(arg3 - value2.crossMax)));
  return number <= number2 && number <= number3 ? H6.Start : number2 <= number3 ? H6.Center : H6.End;
}

function P8t(arg1, arg2) {
  return arg1.mainMin - arg2.mainMin;
}

function F8t(arg1, arg2) {
  return arg1 - arg2;
}

function I8t(arg1, arg2) {
  let FitContent = B6.FitContent;
  switch ((arg2 && (FitContent = B6.Fixed), arg1)) {
    case z6.Horizontal:
      return {
        horizontalSizing: B6.FitContent,
        verticalSizing: FitContent,
      };
    case z6.Vertical:
      return {
        horizontalSizing: FitContent,
        verticalSizing: B6.FitContent,
      };
    default:
      throw Error(`Unknown layout mode: ${arg1}`);
  }
}

function L8t(arg1, arg2) {
  switch (arg2) {
    case z6.Horizontal: {
      let options = {
        verticalSizing: B6.FillContainer,
      };
      arg1.type === `text` &&
        ((options.textGrowth = `fixed-width-height`), (options.width = arg1.localBounds().width));
      return options;
    }
    case z6.Vertical: {
      let options = {
          horizontalSizing: B6.FillContainer,
        },
        textGrowth = arg1.properties.resolved.textGrowth;
      arg1.type === `text` &&
        textGrowth !== `fixed-width` &&
        textGrowth !== `fixed-width-height` &&
        (options.textGrowth = `fixed-width`);
      return options;
    }
    default:
      throw Error(`Unknown layout mode: ${arg2}`);
  }
}

var R8t = class extends SceneNode {
  constructor(arg1, arg2) {
    super(arg1, `group`, arg2);
  }
  classifyVisualChange(arg1) {
    return arg1 === `children` ? Qb.Shape : super.classifyVisualChange(arg1);
  }
  computeLocalBounds(arg1) {
    arg1.reset();
    let value = false;
    for (let value2 of this.children)
      !value2.destroyed &&
        value2.properties.resolved.enabled &&
        (arg1.unionBounds(value2.getParentSpaceBounds()), (value = true));
    value || arg1.set(0, 0, 0, 0);
  }
  computeSilhouetteLocalBounds(arg1) {
    arg1.reset();
    this.unionSilhouetteBoundsOfChildren(arg1) || arg1.set(0, 0, 0, 0);
  }
  expandVisualLocalBounds(arg1) {
    this.unionVisualBoundsOfChildren(arg1);
  }
  hasOverlappingRendering() {
    if (b6(this.properties.resolved.effects)) return true;
    let value = false;
    for (let value2 of this.children)
      if (!value2.destroyed && value2.properties.resolved.enabled) {
        if (value) return true;
        value = true;
      }
    return false;
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    let value = false;
    for (let value2 of !arg6 ? ownScene.candidates(this, arg3) : this.children)
      if (value2.render(arg1, arg2, arg3, arg4, arg5, arg6)) {
        value = true;
        break;
      }
    value || arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5);
    return value;
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    arg1.children();
    arg1.innerShadows();
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    let options = {},
      result = Hb(arg1, this);
    Cx(options, result, Sx.Silhouette);
    wx(options, result);
    let resolved = this.properties.resolved,
      result2 = this.isInLayout(),
      value = result2 && resolved.horizontalSizing === B6.FillContainer,
      value2 = result2 && resolved.verticalSizing === B6.FillContainer,
      number = 0,
      number2 = 0,
      result3 = this.localBounds(),
      value3 =
        Number.isFinite(result3.minX) &&
        Number.isFinite(result3.minY) &&
        result3.width > 0 &&
        result3.height > 0;
    if (
      (result3.width > 0 && !value && (options.width = zb(result3.width)),
      result3.height > 0 && !value2 && (options.height = zb(result3.height)),
      value3 && ((number = result3.minX), (number2 = result3.minY), options.position === `absolute`))
    ) {
      let positionOverride = arg1.getPositionOverride(this),
        result5 = z8t(number, number2, resolved);
      options.left = zb((positionOverride?.left ?? resolved.x) + result5.x);
      options.top = zb((positionOverride?.top ?? resolved.y) + result5.y);
    }
    let result4 = arg1.elementFor(this, `div`, {
      style: options,
      children: () => arg1.exportChildrenWithOffset(this, number, number2),
    });
    arg1.markRelativeStackingIfNeeded(result4);
  }
  describeSilhouette(arg1) {
    arg1.childrenIncluded = true;
  }
  pointerHitTest(arg1, arg2, arg3, arg4, arg5) {
    if (
      this.destroyed ||
      !this.properties.resolved.enabled ||
      !this.getVisualWorldBounds().containsPoint(arg3, arg4)
    )
      return null;
    const candidates = ownScene.pick(this, arg3, arg4);
    for (let value = candidates.length - 1; value >= 0; value--) {
      let result = candidates[value].pointerHitTest(arg1, arg2, arg3, arg4, arg5);
      if (result) return arg1 || arg2?.has(this) ? result : this;
    }
    return arg5?.selectBackground ? this : null;
  }
  resizesWithChildren() {
    return true;
  }
  updateLayoutConfiguration() {
    super.updateLayoutConfiguration();
    this.layout.direction = void 0;
  }
  layoutCommitSize(arg1, arg2) {
    let result = this.layoutGetOuterSize(arg1);
    if (f3(result, arg2)) return;
    this.layout.dirty = true;
    let result2 = o3(arg2, result),
      value = arg1 === R6.Horizontal ? result2 : 1,
      value2 = arg1 === R6.Vertical ? result2 : 1;
    for (let value3 of this.children) {
      let parentSpaceBounds = value3.getParentSpaceBounds(),
        value4 = parentSpaceBounds.left * value,
        value5 = parentSpaceBounds.top * value2,
        value6 =
          arg1 === R6.Horizontal ? parentSpaceBounds.width * value : parentSpaceBounds.height * value2;
      value3.layoutCommitSize(arg1, value6 === 0 ? 1e-6 : value6);
      value3.layoutCommitPosition(value4, value5);
    }
  }
};
function z8t(arg1, arg2, arg3) {
  let value = arg3.flipX ? -arg1 : arg1,
    value2 = arg3.flipY ? -arg2 : arg2,
    rotation = arg3.rotation;
  if (rotation) {
    let result = Math.cos(rotation),
      result2 = Math.sin(rotation),
      value3 = value * result - value2 * result2,
      value4 = value * result2 + value2 * result;
    value = value3;
    value2 = value4;
  }
  return {
    x: value,
    y: value2,
  };
}

var B8t = class extends SceneNode {
  get iconPath() {
    if (this._iconPath) return this._iconPath;
    if (!this.manager) throw Error(`IconFontNode has no manager`);
    this.iconPath = this.manager.iconManager.getIconPath(
      this.properties.resolved.iconFontFamily,
      this.properties.resolved.iconFontName,
      Number(this.properties.resolved.iconFontWeight ?? 200),
    );
    return this.iconPath;
  }
  set iconPath(arg1) {
    this._iconPath !== arg1 &&
      (this._iconPath && this.manager?.iconManager.unref(this._iconPath),
      (this._iconPath = arg1),
      (this.fillPath = void 0));
  }
  get fillPath() {
    if (this._fillPath) return this._fillPath;
    let value = new w6(),
      iconPath = this.iconPath,
      value2 =
        Math.min(this.properties.width, this.properties.height) /
        Math.min(iconPath.width, iconPath.height),
      value3 = (this.properties.width / value2 - iconPath.width) / 2,
      value4 = (this.properties.height / value2 - iconPath.height) / 2;
    value.translate(value3, value4);
    value.scale(value2, value2);
    let result = iconPath.path.makeTransformed(value.toArray(new Float32Array(9))),
      value5 = new Q4();
    value5.copyFrom(iconPath.bounds);
    value5.transform(value);
    this.fillPath = {
      path: result,
      bounds: value5,
    };
    this.sdfPathsDirty = true;
    return this.fillPath;
  }
  shapePath() {
    return this.fillPath.path;
  }
  registerSDFPaths() {
    this.needsSDF()
      ? this.manager?.sdfManager.updateSDFPathsForNode(this, [
          {
            width: this.properties.width,
            height: this.properties.height,
            path: this.fillPath.path,
          },
        ])
      : this.manager?.sdfManager.updateSDFPathsForNode(this);
  }
  set fillPath(arg1) {
    arg1 !== this._fillPath && (this._fillPath && this._fillPath.path.delete(), (this._fillPath = arg1));
  }
  constructor(arg1, arg2) {
    super(arg1, `icon`, arg2);
    this._iconPath = void 0;
    this._fillPath = void 0;
  }
  onInsertToScene(arg1) {
    super.onInsertToScene(arg1);
    arg1.iconManager.requestFont(
      this.properties.resolved.iconFontFamily,
      Number(this.properties.resolved.iconFontWeight ?? 200),
    );
  }
  onFontsChanged() {
    this._iconPath != null &&
      this.manager != null &&
      this.manager.iconManager.isLoadingPath(this._iconPath) &&
      ((this.iconPath = void 0), this.invalidateVisual(Qb.Paint));
  }
  onPropertyChanged(arg1) {
    arg1 === `fontFamily` ||
    arg1 === `iconFontFamily` ||
    arg1 === `iconFontName` ||
    arg1 === `iconFontWeight`
      ? (this.iconPath = void 0)
      : (arg1 === `width` || arg1 === `height`) && (this.fillPath = void 0);
    super.onPropertyChanged(arg1);
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `fontFamily`:
      case `iconFontFamily`:
      case `iconFontName`:
      case `iconFontWeight`:
        return Qb.Shape;
    }
    return super.classifyVisualChange(arg1);
  }
  computeSilhouetteLocalBounds(arg1) {
    arg1.copyFrom(this.fillPath.bounds);
  }
  hasOverlappingRendering() {
    let resolved = this.properties.resolved;
    return b6(resolved.effects) ? true : N6(resolved.fills) === M6.Overlapping;
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    this.updateSDFPaths();
    let result = arg1.renderFills(
      arg2,
      this.fillPath.path,
      this.properties.resolved.fills,
      this.properties.width,
      this.properties.height,
      arg4,
      arg5,
      this,
      arg6,
    );
    result || arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5);
    return result;
  }
  describeSilhouette(arg1) {
    if (this.manager) {
      let fills = this.properties.resolved.fills;
      arg1.fillPath = this.fillPath.path;
      arg1.fillIncluded = P6(fills) || y6(this.properties.resolved.effects) != null;
      arg1.fillOpaque = F6(fills);
    }
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    this.manager && arg1.fills(this.fillPath.path);
    arg1.innerShadows();
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    let options = {},
      result = Hb(arg1, this);
    Cx(options, result, Sx.Silhouette);
    wx(options, result);
    arg1.svgElementFor(this, options, {
      "data-icon-name": this.properties.resolved.iconFontName,
      "data-icon-set": this.properties.resolved.iconFontFamily,
      preserveAspectRatio: `xMidYMid meet`,
    });
  }
  destroy() {
    super.destroy();
    this.iconPath = void 0;
  }
};
var V8t = class extends SceneNode {
  constructor(arg1, arg2) {
    super(arg1, `page`, arg2);
    this.isolatedChild = void 0;
    this.selectedNodes = new Set();
    this.nodesReadingBackdrop = new Set();
    this.nodesWithFilteringShaders = new Set();
    this.nodesWithDeferredGenerations = new Set();
    this.browserNodes = new Set();
    this.savedCamera = void 0;
  }
  trackNode(arg1) {
    arg1.readsBackdrop ? this.nodesReadingBackdrop.add(arg1) : this.nodesReadingBackdrop.delete(arg1);
    arg1.hasFilteringShaders
      ? this.nodesWithFilteringShaders.add(arg1)
      : this.nodesWithFilteringShaders.delete(arg1);
    arg1.hasDeferredGeneration
      ? this.nodesWithDeferredGenerations.add(arg1)
      : this.nodesWithDeferredGenerations.delete(arg1);
    arg1.type === `browser` && this.browserNodes.add(arg1);
  }
  forgetNode(arg1) {
    this.nodesReadingBackdrop.delete(arg1);
    this.nodesWithFilteringShaders.delete(arg1);
    this.nodesWithDeferredGenerations.delete(arg1);
    this.browserNodes.delete(arg1);
    this.selectedNodes.delete(arg1);
  }
  get document() {
    return this.parent?.document;
  }
  get name() {
    return this.properties.resolved.name ?? ``;
  }
  assign(arg1) {
    let document2 = this.document;
    document2 != null && `name` in arg1 && !arg1.name?.trim()
      ? super.assign({
          ...arg1,
          name: ddt(document2, this),
        })
      : super.assign(arg1);
  }
  computeLocalBounds(arg1) {
    let value = false;
    arg1.reset();
    for (let value2 of this.children)
      !value2.destroyed &&
        value2.properties.resolved.enabled &&
        (arg1.unionBounds(value2.getParentSpaceBounds()), (value = true));
    value || arg1.set(0, 0, 0, 0);
  }
  isolatedChildren() {
    let isolatedChild = this.isolatedChild;
    return isolatedChild && !isolatedChild.destroyed ? [isolatedChild] : this.children;
  }
  render(arg1, arg2, arg3, arg4, arg5, arg6) {
    return this.renderContent(arg1, arg2, arg3, arg4, arg5, arg6);
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    for (let value of this.children) if (value.render(arg1, arg2, arg3, arg4, arg5, arg6)) return true;
    return false;
  }
  exportSvg(arg1) {}
  exportCode(arg1) {}
};
var H8t = class extends SceneNode {
  constructor(arg1) {
    super(``, `root`, lb(`root`));
    this.document = arg1;
  }
  addChild(arg1) {
    let value = arg1,
      result = super.addChild(arg1);
    result &&
      value.name.trim() === `` &&
      value.assign({
        name: ddt(this.document, value),
      });
    return result;
  }
  renderContent() {
    return false;
  }
  exportSvg(arg1) {}
  exportCode(arg1) {}
};
var U8t = class {
  constructor(arg1) {
    this.rollback = [];
    this.addedNodes = [];
    this.rescoped = [];
    this.changedProperties = new Set();
    this.manager = arg1;
  }
  update(arg1, arg2) {
    for (let value in arg2) this.changedProperties.add(value);
    if (
      (`horizontalSizing` in arg2 &&
        arg2.horizontalSizing !== B6.Fixed &&
        arg1.properties.resolved.horizontalSizing === B6.Fixed &&
        this.snapshotProperties(arg1, [`width`]),
      `verticalSizing` in arg2 &&
        arg2.verticalSizing !== B6.Fixed &&
        arg1.properties.resolved.verticalSizing === B6.Fixed &&
        this.snapshotProperties(arg1, [`height`]),
      `layoutMode` in arg2 && arg2.layoutMode !== arg1.properties.layoutMode)
    )
      for (let value of arg1.children)
        (this.snapshotProperties(value, [`x`, `y`]),
          (value.properties.resolved.verticalSizing === B6.FillContainer ||
            value.properties.resolved.horizontalSizing === B6.FillContainer) &&
            this.snapshotProperties(value, [`width`, `height`]));
    this.manager.scenegraph.components.unsafeApplyChanges(arg1, arg2, this.rollback);
  }
  splice(arg1, arg2, arg3, arg4, value = new Map()) {
    this.addedNodes.push(...arg4);
    this.manager.scenegraph.components.changingVariants(
      this,
      [...arg3, ...arg4].some(k2) ? [arg1] : [],
      () =>
        this.manager.scenegraph.components.unsafeSplice(arg1, arg2, arg3, arg4, value, this.rollback),
      arg3,
      [],
      value,
    );
  }
  deleteNode(arg1, value = true) {
    value && arg1.parent
      ? this.splice(arg1.parent, arg1.parent.childIndex(arg1), [arg1], [])
      : this.manager.scenegraph.unsafeRemoveNode(arg1, this.rollback, true, false);
  }
  addNode(arg1, arg2, arg3) {
    arg2 && arg1.parent !== arg2
      ? this.splice(arg2, arg3 ?? arg2.children.length, [], [arg1])
      : (this.addedNodes.push(arg1),
        this.manager.scenegraph.unsafeInsertNode(arg1, arg2, arg3 ?? null, this.rollback));
  }
  changeVariants(arg1, arg2, value = [], value2 = []) {
    return this.manager.scenegraph.components.changingVariants(this, arg1, arg2, value, value2);
  }
  setReusable(arg1, arg2) {
    this.rescoped.push(arg1);
    this.changeVariants([arg1.parent], () =>
      this.manager.scenegraph.components.rebase.setReusable(arg1, this.rollback, arg2),
    );
  }
  setVariants(arg1, arg2) {
    this.manager.scenegraph.components.setVariants(arg1, this.rollback, arg2);
  }
  topLevelAddedNodes() {
    let value = new Set(this.addedNodes);
    return this.addedNodes.filter((item) => {
      for (let parent = item.parent; parent; parent = parent.parent) if (value.has(parent)) return false;
      return true;
    });
  }
  changeShapeType(arg1, arg2) {
    arg1.setShapeType(this.rollback, arg2);
  }
  setSlot(arg1, arg2) {
    arg1.setSlot(this.rollback, arg2);
  }
  leaveForMove(arg1, arg2) {
    let page = arg1.page,
      value = arg1.parent && A2(arg1.parent);
    if (
      !page ||
      !arg1.parent ||
      arg1.parent === page ||
      arg1.parent === arg2 ||
      arg2 === page ||
      !k2(arg1) ||
      (value && M2(value).every((item) => item === arg1 || item.isDescendandOf(arg1)))
    )
      return arg2;
    let path = arg2.path;
    this.changeVariants(
      [arg1.parent],
      () =>
        this.manager.scenegraph.components.unsafeChangeParent(
          arg1,
          page,
          page.children.length,
          this.rollback,
        ),
      [],
      [arg1],
    );
    let value2 = arg2.destroyed ? this.manager.scenegraph.getNodeByPath(path) : arg2;
    if (!value2)
      throw Error(
        `Can't move '${arg1.id}' to '${path}', because moving it out of its parent removes '${path}'!`,
      );
    return value2;
  }
  changeParent(arg1, arg2, arg3, value = true) {
    this.rescoped.push(arg1);
    value && (arg2 = this.leaveForMove(arg1, arg2));
    let value2 = arg2,
      value3 = arg1.parent && A2(arg1.parent),
      value4 = value && value3 != null && value3 !== A2(value2);
    this.changeVariants(
      k2(arg1) ? [arg1.parent, value2] : [],
      () => {
        arg1.parent !== value2 &&
          value2.prototype?.node !== void 0 &&
          !value2.prototype.childrenOverridden &&
          value2.children.length === 0 &&
          this.manager.scenegraph.components.setChildrenOverridden(value2, this.rollback, true, false);
        this.manager.scenegraph.components.unsafeChangeParent(
          arg1,
          value2,
          arg3 ?? value2.children.length,
          this.rollback,
          value,
        );
      },
      [],
      value4 ? [arg1] : [],
    );
  }
  clearChildren(arg1) {
    this.changeVariants(
      arg1.children.some(k2) ? [arg1] : [],
      () => this.manager.scenegraph.components.unsafeClearChildren(arg1, this.rollback),
      arg1.children,
      arg1.children,
    );
  }
  restoreInstanceChildren(arg1) {
    this.changeVariants([], () =>
      this.manager.scenegraph.components.unsafeRestoreInstanceChildren(arg1, this.rollback),
    );
  }
  snapshotProperties(arg1, arg2) {
    this.manager.scenegraph.components.snapshotProperties(arg1, arg2, this.rollback);
  }
  addVariable(arg1, arg2, arg3) {
    return this.manager.variableManager.unsafeAddVariable(arg1, arg2, arg3, this.rollback);
  }
  setVariable(arg1, arg2) {
    arg1.unsafeSetValues(arg2, this.rollback);
  }
  deleteVariable(arg1) {
    this.manager.variableManager.unsafeDeleteVariable(arg1, this.rollback);
  }
  renameVariable(arg1, arg2) {
    this.manager.variableManager.unsafeRenameVariable(arg1, arg2, this.rollback);
  }
  setThemes(arg1) {
    this.manager.variableManager.unsafeSetThemes(arg1, this.rollback);
  }
};
var W8t = class {
  constructor(arg1) {
    this.block = void 0;
    this.failed = false;
    this.snapshotted = new Map();
    this.snapshottedVariables = new Set();
    this.changedProperties = new Set();
    this.manager = arg1;
  }
  begin() {
    if (this.block != null) return this.block;
    if (this.failed) return;
    let result = this.manager.scenegraph.beginUpdate();
    if (result == null) this.failed = true;
    else return ((this.block = result), result);
  }
  update(arg1, arg2) {
    let result = this.begin();
    if (result == null) return;
    let result2 = this.snapshotted.get(arg1);
    result2 ?? ((result2 = new Set()), this.snapshotted.set(arg1, result2));
    let value;
    for (let value2 in arg2)
      (this.changedProperties.add(value2),
        result2.has(value2) || (result2.add(value2), (value ??= []), value.push(value2)));
    value != null && result.snapshotProperties(arg1, value);
    this.manager.scenegraph.components.unsafeApplyChanges(arg1, arg2, null);
  }
  setVariable(arg1, arg2) {
    let result = this.begin();
    result != null &&
      (this.snapshottedVariables.has(arg1)
        ? arg1.unsafeSetValues(arg2, null)
        : (this.snapshottedVariables.add(arg1), result.setVariable(arg1, arg2)));
  }
  changeShapeType(arg1, arg2) {
    this.begin()?.changeShapeType(arg1, arg2);
  }
  setSlot(arg1, arg2) {
    this.begin()?.setSlot(arg1, arg2);
  }
  addNode(arg1, arg2, arg3) {
    this.begin()?.addNode(arg1, arg2, arg3);
  }
  reset() {
    let block = this.block;
    this.block = void 0;
    this.failed = false;
    this.snapshotted.clear();
    this.snapshottedVariables.clear();
    return block;
  }
  end() {
    let result = this.reset();
    result != null &&
      this.manager.scenegraph.commitBlock(result, {
        undo: true,
      });
  }
  cancel() {
    let result = this.reset();
    result != null && this.manager.scenegraph.rollbackBlock(result);
  }
};
var G8t = class {
  constructor(arg1, arg2, arg3, arg4, arg5, arg6) {
    this._fonts = void 0;
    this.id = arg1;
    this._uri = arg2;
    this.kind = arg3;
    this.onFontsChanged = arg5;
    this._rootNode = arg4 ? void 0 : arg6.createRootNode(this);
  }
  get uri() {
    return this._uri;
  }
  get rootNode() {
    return this._rootNode;
  }
  unsafeSetURI(arg1) {
    this._uri = arg1;
  }
  unsafeSetRootNode(arg1) {
    this._rootNode = arg1;
  }
  get pages() {
    return this.rootNode == null ? [] : this.rootNode.children;
  }
  get coverPage() {
    let pages = this.pages;
    for (let value of pages) if (value.children.length !== 0) return value;
    return pages[0];
  }
  getPage(arg1) {
    for (let value of this.pages) if (value.id === arg1) return value;
  }
  get fonts() {
    return this._fonts;
  }
  set fonts(arg1) {
    this._fonts = arg1 && [...arg1];
    this.onFontsChanged();
  }
  get isReadonly() {
    return this.uri?.scheme === `pencil:`;
  }
  isBroken() {
    return this.rootNode === void 0;
  }
  isValid() {
    return this.rootNode !== void 0;
  }
  getNodeByPath(arg1) {
    return this.rootNode?.getNodeByPath(arg1);
  }
  startWatching(arg1) {
    this.id !== void 0 &&
      this.uri &&
      !this.unwatchFile &&
      (this.unwatchFile = arg1.resourceLoader.watchFile(this.uri, () =>
        arg1.eventEmitter.emit(`libraryFileChanged`, this),
      ));
  }
  stopWatching() {
    this.unwatchFile?.();
    this.unwatchFile = void 0;
  }
};
var K8t = class {
  constructor(arg1, arg2, arg3) {
    this._documents = new Map();
    this._documentsByURIString = new Map();
    this._listeners = [];
    this.onFontsChanged = () => {
      let result = Array.from(this._documents.values())
        .reverse()
        .flatMap((item) => item.fonts ?? []);
      this.sceneManager.skiaRenderer.fontManager.setDocumentFontLibrary(result);
    };
    this.sceneManager = arg1;
    this._document = this.createDocument(arg2, arg3);
  }
  createDocument(arg1, arg2) {
    let scenegraph = this.sceneManager.scenegraph,
      value = new G8t(void 0, arg1, arg2, false, this.onFontsChanged, scenegraph);
    scenegraph.unsafeInsertNode(
      SceneGraph.createNode(
        void 0,
        `page`,
        lb(`page`, {
          name: I9(1),
        }),
      ),
      value.rootNode,
      null,
      null,
    );
    this.unsafeAddDocument(null, value);
    return value;
  }
  createDocumentID() {
    for (let number = 1; ; number++) {
      let value = new kt.default({
        length: number,
      });
      for (let number2 = 0; number2 < 10; number2++) {
        let result = value.randomUUID();
        if (!this._documents.has(result)) return result;
      }
    }
  }
  clear() {
    for (let value of this._documents.values()) value.stopWatching();
    this._documents.clear();
    this._documentsByURIString.clear();
    this._document = this.createDocument(this._document.uri, this._document.kind);
  }
  get documents() {
    return this._documents;
  }
  get document() {
    let _document = this._document;
    q8t(_document);
    return _document;
  }
  getDocumentByURI(arg1) {
    return this._documentsByURIString.get(arg1.toString());
  }
  unsafeAddNewDocument(arg1, arg2, arg3, arg4) {
    let value = new G8t(arg2, arg3, wi.File, arg4, this.onFontsChanged, this.sceneManager.scenegraph);
    this.unsafeAddDocument(arg1, value);
    return value;
  }
  unsafeMoveDocument(arg1, arg2, arg3) {
    let uri = arg2.uri;
    this.unsafeRemoveDocument(null, arg2);
    arg2.unsafeSetURI(arg3);
    this.unsafeAddDocument(null, arg2);
    arg1?.push(
      new E2((arg12, arg22) => {
        this.unsafeMoveDocument(arg22, arg2, uri);
      }),
    );
  }
  unsafeSetRootNode(arg1, arg2, arg3) {
    let rootNode = arg2.rootNode;
    arg2.unsafeSetRootNode(arg3);
    this.notifyListeners();
    arg1?.push(
      new E2((arg12, arg22) => {
        this.unsafeSetRootNode(arg22, arg2, rootNode);
      }),
    );
    this.sceneManager.scenegraph.documentModified();
  }
  addListener(arg1) {
    this._listeners.push(arg1);
  }
  removeListener(arg1) {
    let result = this._listeners.indexOf(arg1);
    if (result === -1) throw Error(`No such listener!`);
    this._listeners.splice(result, 1);
  }
  notifyListeners() {
    for (let value of this._listeners) value();
  }
  unsafeAddDocument(arg1, arg2) {
    this._documents.set(arg2.id, arg2);
    arg2.uri != null && this._documentsByURIString.set(arg2.uri.toString(), arg2);
    arg2.startWatching(this.sceneManager);
    this.notifyListeners();
    arg2.fonts?.length && this.onFontsChanged();
    arg1?.push(
      new E2((arg12, arg22) => {
        this.unsafeRemoveDocument(arg22, arg2);
      }),
    );
    this.sceneManager.scenegraph.documentModified();
  }
  unsafeRemoveDocument(arg1, arg2) {
    arg2.stopWatching();
    this._documents.delete(arg2.id);
    arg2.uri != null && this._documentsByURIString.delete(arg2.uri.toString());
    this.notifyListeners();
    arg2.fonts?.length && this.onFontsChanged();
    arg1?.push(
      new E2((arg12, arg22) => {
        this.unsafeAddDocument(arg22, arg2);
      }),
    );
    this.sceneManager.scenegraph.documentModified();
  }
  getNodeByPath(arg1) {
    let result = J8t(arg1),
      result2 = this._documents.get(Y8t(result));
    for (let value of this.sceneManager.scenegraph.getUniqueNodesById(result) ?? [])
      if (result2 && value.page?.document === result2)
        return result === arg1 ? value : value.getNodeByPath(arg1.substring(result.length + 1));
  }
};
function q8t(arg1) {
  if (arg1.isBroken()) throw Error(`Document '${arg1.id}' is broken`);
}

function J8t(arg1) {
  let result = arg1.indexOf(`/`);
  return result < 0 ? arg1 : arg1.substring(0, result);
}

function Y8t(arg1) {
  let result = arg1.indexOf(`:`);
  return result < 0 ? void 0 : arg1.substring(0, result);
}

function vT(arg1, arg2) {
  if (!arg2) return arg1;
  let result = Y8t(arg1);
  return result === void 0 || result !== arg2.id ? arg1 : arg1.substring(result.length + 1);
}

function yT(arg1, arg2) {
  if (arg2 == null || !arg1.includes(`:`)) return arg1;
  let result = arg1.split(`/`);
  for (let number = 0; number < result.length; number++) result[number] = vT(result[number], arg2);
  return result.join(`/`);
}

export { A8t, B8t, C8t, H8t, K8t, R8t, Rbt, U8t, V8t, W8t, Y8t, Ybt, aT, fT, oT, pT, qbt, vT, yT, zbt };
