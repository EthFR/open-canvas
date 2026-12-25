import {
  $4,
  $e,
  B6,
  C6,
  CT,
  FS,
  Gb,
  I6,
  L6,
  LS,
  Logger,
  Ow,
  PS,
  Q4,
  Qb,
  R6,
  RS,
  Rbt,
  S5,
  T6,
  Ub,
  Wx,
  YC,
  _3,
  _x,
  a3,
  a7,
  b5,
  bKe,
  c3,
  d3,
  d5,
  det,
  e3,
  e5,
  f3,
  fet,
  g3,
  g5,
  h3,
  hQe,
  j4,
  jBe,
  l3,
  lb,
  n5,
  o3,
  o7,
  pnt,
  q,
  q4,
  s3,
  srt,
  t5,
  t6,
  u6,
  v2,
  v3,
  v6,
  w6,
  x5,
  xT,
  z6,
} from "../runtime.js";

var nodeManagerLogger = new Logger(`pencil-editor:node-manager`);
var wyt = class {
  constructor(arg1) {
    this.drawStartX = 0;
    this.drawStartY = 0;
    this.isDrawing = false;
    this.sm = arg1;
  }
  setIsDrawing(arg1) {
    this.isDrawing = arg1;
  }
  startDrawing(arg1, arg2) {
    nodeManagerLogger.debug(`DrawingController: Start Drawing`);
    this.drawStartX = arg1.x;
    this.drawStartY = arg1.y;
    this.sm.selectionManager.clearSelection();
    this.sm.guidesGraph.startDrawingGuide(arg2, arg1.x, arg1.y);
  }
  updateDrawing(arg1, arg2, arg3) {
    this.sm.didDrag = true;
    this.sm.guidesGraph.updateDrawingGuide(arg1.x, arg1.y, arg2, arg3);
  }
  finishDrawing(arg1, arg2, value = false, value2 = false, arg5) {
    nodeManagerLogger.debug(`DrawingController: Finish Drawing`);
    this.sm.guidesGraph.finishDrawingGuide();
    let value3 = null,
      value4 = arg5 ?? this.sm.activePage;
    if (this.sm.didDrag) {
      let result = g5.calculateRectFromPoints(
          new C6(this.drawStartX, this.drawStartY),
          arg2,
          value,
          value2,
        ),
        result2 = value4.worldToLocal(result.x, result.y);
      if (result.width > 0 && result.height > 0) {
        let options = {
            x: result2.x,
            y: result2.y,
            width: result.width,
            height: result.height,
            rotation: 0,
            opacity: 1,
          },
          value5 = null,
          activeTool = this.sm.activeTool;
        if (
          (activeTool === `rectangle`
            ? ((value5 = `rectangle`),
              (options.fills = [
                {
                  type: T6.Color,
                  enabled: true,
                  color: `#CCCCCC`,
                },
              ]))
            : activeTool === `ellipse`
              ? ((value5 = `ellipse`),
                (options.fills = [
                  {
                    type: T6.Color,
                    enabled: true,
                    color: `#CCCCCC`,
                  },
                ]))
              : activeTool === `polygon`
                ? ((value5 = `polygon`),
                  (options.fills = [
                    {
                      type: T6.Color,
                      enabled: true,
                      color: `#CCCCCC`,
                    },
                  ]),
                  (options.polygonCount = 3))
                : activeTool === `frame` &&
                  ((value5 = `frame`),
                  (options.fills = [
                    {
                      type: T6.Color,
                      enabled: true,
                      color: `#FFFFFF`,
                    },
                  ]),
                  (options.clip = true),
                  (options.layoutMode = z6.None),
                  (options.horizontalSizing = B6.Fixed),
                  (options.verticalSizing = B6.Fixed),
                  (options.name = `Frame ${this.sm.scenegraph.getNextFrameNumber(this.sm.activePage)}`)),
          value5)
        ) {
          let result3 = this.sm.scenegraph.createAndInsertNode(
            arg1,
            void 0,
            value5,
            lb(value5, options),
            value4,
          );
          result3 && ((value3 = result3), this.sm.trackCreatedNodes([result3], `tool`));
        }
      }
    }
    return value3;
  }
};
var Tyt = 15;
var Eyt = 4;
var Dyt = 3;
var nw = 6;
var Oyt = 24;
var kyt = [24 / 255, 24 / 255, 24 / 255, 1];
var Ayt = [90 / 255, 90 / 255, 90 / 255, 1];
var jyt = [0, 0, 0, 0.35];
var Myt = [1, 1, 1, 0.3];
var Nyt = class {
  constructor(arg1) {
    this.visible = false;
    this.trackStart = 0;
    this.trackLength = 0;
    this.thumbStart = 0;
    this.thumbSize = 0;
    this.axis = arg1;
  }
};
var Pyt = class {
  constructor(arg1) {
    this.horizontal = new Nyt(0);
    this.vertical = new Nyt(1);
    this.dragged = void 0;
    this.lockedThumbSize = 0;
    this.grabOffset = 0;
    this.cameraMin = 0;
    this.cameraMax = 0;
    this.manager = arg1;
  }
  get dragging() {
    return this.dragged != null;
  }
  handlePointerDown(arg1) {
    if (arg1.button !== 0 || !this.manager.input) return a7.NotConsumed;
    this.updateGeometry();
    let canvas = this.manager.input.mouse.canvas,
      result = this.hitTest(canvas.x, canvas.y);
    return result
      ? (arg1.stopPropagation(),
        arg1.preventDefault(),
        (this.dragged = result),
        (this.lockedThumbSize = result.thumbSize),
        (this.grabOffset = Iyt(result.axis, canvas.x, canvas.y) - result.thumbStart),
        this.lockCameraRange(result),
        a7.Consumed)
      : a7.NotConsumed;
  }
  handlePointerMove() {
    let dragged = this.dragged;
    if (!dragged || !this.manager.input) return;
    this.updateGeometry();
    let canvas = this.manager.input.mouse.canvas;
    this.moveToPointer(dragged, Iyt(dragged.axis, canvas.x, canvas.y));
  }
  handlePointerUp() {
    this.dragged = void 0;
    this.manager.requestFrame();
  }
  cancel() {
    this.dragged = void 0;
  }
  render(arg1) {
    if (
      (this.manager.input && !(this.manager.input.enabled() & d5.Navigation)) ||
      (this.updateGeometry(), !this.horizontal.visible && !this.vertical.visible)
    )
      return;
    let value = this.manager.colorScheme === `dark`,
      paint = new q.Paint();
    paint.setStyle(q.PaintStyle.Fill);
    paint.setAntiAlias(true);
    paint.setColor(value ? kyt : jyt);
    let paint2 = new q.Paint();
    paint2.setStyle(q.PaintStyle.Stroke);
    paint2.setStrokeWidth(1);
    paint2.setAntiAlias(true);
    paint2.setColor(value ? Ayt : Myt);
    this.drawThumb(arg1, this.horizontal, paint, paint2);
    this.drawThumb(arg1, this.vertical, paint, paint2);
    paint.delete();
    paint2.delete();
  }
  drawThumb(arg1, arg2, arg3, arg4) {
    if (!arg2.visible) return;
    let camera = this.manager.camera,
      number = 0,
      number2 = 0,
      number3 = 0,
      number4 = 0;
    switch (arg2.axis) {
      case 0:
        ((number = arg2.thumbStart),
          (number2 = camera.screenHeight - 6),
          (number3 = arg2.thumbSize),
          (number4 = Eyt));
        break;
      case 1:
        ((number = camera.screenWidth - 6),
          (number2 = arg2.thumbStart),
          (number3 = Eyt),
          (number4 = arg2.thumbSize));
        break;
      default: {
        let axis = arg2.axis;
        throw Error(`Unsupported scrollbar axis: ${axis}`);
      }
    }
    let result = q.RRectXY(q.XYWHRect(number, number2, number3, number4), Dyt, Dyt);
    arg1.drawRRect(result, arg4);
    arg1.drawRRect(result, arg3);
  }
  updateGeometry() {
    let camera = this.manager.camera,
      value = camera.reachableBounds() ?? this.pageContentBounds();
    if (!value) {
      this.horizontal.visible = false;
      this.vertical.visible = false;
      return;
    }
    let renderBounds = camera.renderBounds;
    Fyt(
      this.horizontal,
      camera.screenWidth,
      renderBounds.left,
      renderBounds.right,
      value.left,
      value.right,
    );
    Fyt(
      this.vertical,
      camera.screenHeight,
      renderBounds.top,
      renderBounds.bottom,
      value.top,
      value.bottom,
    );
    let dragged = this.dragged;
    if (dragged) {
      let result = Iyt(dragged.axis, renderBounds.left, renderBounds.top),
        result2 = g3(this.cameraMin, this.cameraMax, result);
      dragged.visible = true;
      dragged.thumbSize = Math.min(this.lockedThumbSize, dragged.trackLength);
      dragged.thumbStart = dragged.trackStart + (dragged.trackLength - dragged.thumbSize) * result2;
    }
  }
  hitTest(arg1, arg2) {
    let camera = this.manager.camera;
    if (
      this.vertical.visible &&
      arg1 >= camera.screenWidth - 12 &&
      arg2 >= this.vertical.thumbStart - nw &&
      arg2 <= this.vertical.thumbStart + this.vertical.thumbSize + nw
    )
      return this.vertical;
    if (
      this.horizontal.visible &&
      arg2 >= camera.screenHeight - 12 &&
      arg1 >= this.horizontal.thumbStart - nw &&
      arg1 <= this.horizontal.thumbStart + this.horizontal.thumbSize + nw
    )
      return this.horizontal;
  }
  lockCameraRange(arg1) {
    let camera = this.manager.camera,
      value = camera.reachableBounds() ?? this.pageContentBounds();
    if (!value) {
      this.cameraMin = 0;
      this.cameraMax = 0;
      return;
    }
    let number = 0,
      number2 = 0,
      number3 = 0,
      number4 = 0;
    switch (arg1.axis) {
      case 0:
        ((number = value.left),
          (number2 = value.right),
          (number3 = camera.renderBounds.width),
          (number4 = camera.renderBounds.left));
        break;
      case 1:
        ((number = value.top),
          (number2 = value.bottom),
          (number3 = camera.renderBounds.height),
          (number4 = camera.renderBounds.top));
        break;
      default: {
        let axis = arg1.axis;
        throw Error(`Unsupported scrollbar axis: ${axis}`);
      }
    }
    this.cameraMin = Math.min(number, number4);
    this.cameraMax = Math.max(number2 - number3, number4);
  }
  moveToPointer(arg1, arg2) {
    let value = arg1.trackLength - arg1.thumbSize;
    if (value <= 0) return;
    let value2 = (arg2 - this.grabOffset - arg1.trackStart) / value,
      result = h3(this.cameraMin, this.cameraMax, value2),
      camera = this.manager.camera;
    switch (arg1.axis) {
      case 0:
        camera.translate(result - camera.renderBounds.left, 0);
        break;
      case 1:
        camera.translate(0, result - camera.renderBounds.top);
        break;
      default: {
        let axis = arg1.axis;
        throw Error(`Unsupported scrollbar axis: ${axis}`);
      }
    }
    this.manager.requestFrame();
  }
  pageContentBounds() {
    this.manager.scenegraph.updateLayout();
    let worldBounds = this.manager.activePage.getWorldBounds();
    return worldBounds.isEmpty() ? void 0 : worldBounds;
  }
};
function Fyt(arg1, arg2, arg3, arg4, arg5, arg6) {
  arg1.trackStart = Tyt;
  arg1.trackLength = arg2 - 30;
  let value = arg6 - arg5;
  if (arg1.trackLength <= 0 || value <= 0 || (arg3 < arg5 && arg4 > arg6)) {
    arg1.visible = false;
    return;
  }
  arg1.visible = true;
  let value2 = arg4 - arg3,
    result = g3(arg5, arg6, arg3),
    result2 = g3(arg5, arg6, arg4);
  if (
    (arg4 > arg6 &&
      ((result = g3(arg5, arg6, arg6 - value2 * (1 / (1 + (arg4 - arg6) / value)))), (result2 = 1)),
    arg3 < arg5)
  ) {
    let value5 = 1 / (1 + (arg5 - arg3) / value);
    result = 0;
    result2 = g3(arg5, arg6, arg5 + value2 * value5);
  }
  result = d3(0, result, 1);
  result2 = d3(0, result2, 1);
  let value3 = arg1.trackStart + result * arg1.trackLength,
    value4 = (result2 - result) * arg1.trackLength;
  if (value4 < Oyt) {
    let value5 = value3 + value4 / 2;
    value4 = Math.min(Oyt, arg1.trackLength);
    value3 = d3(arg1.trackStart, value5 - value4 / 2, arg1.trackStart + arg1.trackLength - value4);
  }
  arg1.thumbStart = value3;
  arg1.thumbSize = value4;
}

function Iyt(arg1, arg2, arg3) {
  switch (arg1) {
    case 0:
      return arg2;
    case 1:
      return arg3;
    default:
      throw Error(`Unsupported scrollbar axis: ${arg1}`);
  }
}

var sdfManagerLogger = new Logger(`pencil-editor:sdf-manager`);
var Ryt = class {
  constructor(arg1) {
    this.sceneManager = arg1;
    this.nodePaths = new Map();
    this.pathNodes = new Map();
    this.cacheByPath = new Map();
    this.cacheByPathHash = new Map();
    this.cacheByImage = new Map();
  }
  updateSDFPathsForNode(arg1, arg2) {
    let value, value2;
    if (arg2?.length) {
      value = new Set();
      value2 = new Map();
      for (let value3 of arg2) {
        let result2 = Vyt(value3.path, value3.width, value3.height, value3.clip);
        value.add(result2);
        value2.set(result2, value3);
      }
    }
    let result = this.nodePaths.get(arg1);
    for (let [value3, { path: value4, width: value5, height: value6, clip: value7 }] of value2 ?? []) {
      if (result?.has(value3)) continue;
      let result2 = this.pathNodes.get(value3);
      if (result2) result2.push(arg1);
      else {
        this.pathNodes.set(value3, [arg1]);
        let value8 = this.cacheByPathHash
          .get(zyt(value4))
          ?.find(
            (arg12) =>
              arg12.path.equals(value4) &&
              arg12.width === value5 &&
              arg12.height === value6 &&
              Byt(arg12.clip, value7),
          );
        value8 && (value8.refcount++, this.cacheByPath.set(value3, value8));
      }
    }
    for (let value3 of result ?? []) {
      if (value?.has(value3)) continue;
      let result2 = this.pathNodes.get(value3);
      if ((result2.splice(result2.indexOf(arg1), 1), result2.length !== 0)) continue;
      this.pathNodes.delete(value3);
      let result3 = this.cacheByPath.get(value3);
      if (result3 && (this.cacheByPath.delete(value3), result3.refcount--, result3.refcount === 0)) {
        result3.path.delete();
        result3.clip?.path.delete();
        result3.sdf.unref();
        let result4 = this.cacheByPathHash.get(result3.pathHash);
        result4.splice(result4.indexOf(result3), 1);
        result4.length === 0 && this.cacheByPathHash.delete(result3.pathHash);
      }
    }
    value ? this.nodePaths.set(arg1, value) : this.nodePaths.delete(arg1);
  }
  getSDF(arg1, arg2, arg3, arg4) {
    let pixelRatio = this.sceneManager.camera.pixelRatio,
      result = Vyt(arg1, arg2, arg3, arg4);
    if (!this.pathNodes.has(result)) {
      sdfManagerLogger.warn(`Rendering SDF without caching!`);
      let result3 = this.sceneManager.skiaRenderer.generateSDF(arg1, arg2, arg3, pixelRatio, arg4);
      return result3 && new YC(result3);
    }
    let result2 = this.cacheByPath.get(result);
    if (!result2) {
      let result3 = zyt(arg1),
        result4 = this.cacheByPathHash.get(result3);
      if (
        ((result2 = result4?.find(
          (arg12) =>
            arg12.path.equals(arg1) &&
            arg12.width === arg2 &&
            arg12.height === arg3 &&
            Byt(arg12.clip, arg4),
        )),
        !result2)
      ) {
        let result5 = this.sceneManager.skiaRenderer.generateSDF(arg1, arg2, arg3, pixelRatio, arg4);
        if (!result5) return;
        result2 = {
          path: arg1.copy(),
          clip: arg4 && {
            path: arg4.path.copy(),
            op: arg4.op,
          },
          width: arg2,
          height: arg3,
          pathHash: result3,
          sdf: new YC(result5),
          refcount: 0,
        };
        result4 || ((result4 = []), this.cacheByPathHash.set(result3, result4));
        result4.push(result2);
      }
      result2.refcount++;
      this.cacheByPath.set(result, result2);
    }
    return result2.sdf.ref();
  }
  getImageSDF(arg1, arg2, arg3) {
    let uniqueID = arg1.getUniqueID(),
      result = this.cacheByImage.get(uniqueID);
    if (!result) {
      let result2 = this.sceneManager.skiaRenderer.sdfRenderer.generateSDFFromImage(arg1, arg2, arg3);
      if (!result2) return;
      result = new YC(result2);
      this.cacheByImage.set(uniqueID, result);
    }
    return result.ref();
  }
  releaseImageSDF(arg1) {
    let uniqueID = arg1.getUniqueID();
    this.cacheByImage.get(uniqueID)?.unref();
    this.cacheByImage.delete(uniqueID);
  }
  clearTextures() {
    for (let value of this.cacheByImage.values()) value.unref();
    this.cacheByImage.clear();
    for (let value of this.cacheByPathHash.values())
      for (let value2 of value) (value2.path.delete(), value2.clip?.path.delete(), value2.sdf.unref());
    this.cacheByPathHash.clear();
    this.cacheByPath.clear();
  }
};
function zyt(arg1) {
  return fet(arg1.writeToMemory());
}

function Byt(arg1, arg2) {
  return arg1 == null || arg2 == null
    ? arg1 == null && arg2 == null
    : arg1.op === arg2.op && arg1.path.equals(arg2.path);
}

function Vyt(arg1, arg2, arg3, arg4) {
  let text = `${arg1.getGenerationID()},${arg1.getFillType()},${arg2},${arg3}`;
  arg4 != null && (text += `,${arg4.path.getGenerationID()},${arg4.path.getFillType()},${arg4.op}`);
  return text;
}

var rw = Symbol(`Mixed`);
var iw = Symbol(`Unbind`);
function definePropertySelector(arg1) {
  return arg1;
}

var Hyt = class {
  constructor(arg1) {
    this.fields = new Map();
    this.nodes = [];
    this.oneNodePerType = [];
    this.fieldsBySelectedNodeChange = new Map();
    this.fieldsByAnyNodeChange = new Map();
    this.selectedNodeChanges = new Set();
    this.anyNodeChanges = new Set();
    this.selectionDirty = true;
    this.allFieldsNeedNotify = false;
    this.handlePropertyChange = (arg12, arg2) => {
      let selectedNodes = this.manager.selectionManager.selectedNodes;
      if (selectedNodes.size === 0) return;
      let value = false,
        result = arg12.classifyVisualChange(arg2);
      switch (result) {
        case Qb.Shape:
        case Qb.Transform:
          value = true;
          break;
        case Qb.Paint:
        case Qb.None:
          value = false;
          break;
        default:
          throw Error(`Unknown visual change: ${result}`);
      }
      this.anyNodeChanges.add(arg2);
      value && this.anyNodeChanges.add(`bounds`);
      selectedNodes.has(arg12) &&
        (this.selectedNodeChanges.add(arg2),
        value && this.selectedNodeChanges.add(`bounds`),
        arg2 === `shapeType` && this.invalidateAll());
      this.manager.requestFrame();
    };
    this.handleSelectionChange = () => {
      this.invalidateAll();
    };
    this.manager = arg1;
    arg1.scenegraph.on(`nodePropertyChange`, this.handlePropertyChange);
    arg1.eventEmitter.on(`selectionChange`, this.handleSelectionChange);
  }
  destroy() {
    let manager = this.manager;
    manager.scenegraph.off(`nodePropertyChange`, this.handlePropertyChange);
    manager.eventEmitter.off(`selectionChange`, this.handleSelectionChange);
  }
  read(arg1) {
    this.syncWithScene();
    let orCreateField = this.getOrCreateField(arg1);
    orCreateField.dirty && this.recompute(orCreateField);
    return orCreateField.value;
  }
  supports(arg1) {
    this.syncWithScene();
    let orCreateField = this.getOrCreateField(arg1);
    orCreateField.dirty && this.recompute(orCreateField);
    return orCreateField.supported;
  }
  write(arg1, arg2, arg3, value = this.manager.selectionManager.selectedNodes) {
    if (typeof arg2 == `number`) {
      let value2 = CT[arg2];
      for (let value3 of value)
        value3.supportedProperties[arg2] &&
          arg1.update(value3, {
            [value2]: arg3 === iw ? value3.properties.resolved[value2] : arg3,
          });
    } else {
      let value2 = arg2,
        write = value2.write;
      if (write == null) throw Error(`Derived property is read only`);
      for (let value3 of value) Kyt(value2, value3) && write(arg1, value3, arg3, this.manager);
    }
  }
  adjust(arg1, arg2, arg3) {
    let selectedNodes = this.manager.selectionManager.selectedNodes;
    if (typeof arg2 == `number`) {
      let value = CT[arg2];
      for (let value2 of selectedNodes)
        if (value2.supportedProperties[arg2]) {
          let options = {
            value: value2.properties[value],
            resolved: value2.properties.resolved[value],
          };
          arg1.update(value2, {
            [value]: arg3(options),
          });
        }
    } else {
      let value = arg2,
        adjust = value.adjust,
        write = value.write;
      if (adjust == null && write == null) throw Error(`Derived property is read only`);
      for (let value2 of selectedNodes)
        if (Kyt(value, value2)) {
          if (adjust != null) adjust(arg1, value2, arg3, this.manager);
          else if (write != null) {
            let result = value.read(value2, this.manager);
            result !== rw && write(arg1, value2, arg3(result), this.manager);
          }
        }
    }
  }
  subscribe(arg1, arg2) {
    this.getOrCreateField(arg1).listeners.add(arg2);
  }
  unsubscribe(arg1, arg2) {
    this.getOrCreateField(arg1).listeners.delete(arg2);
  }
  flush() {
    this.invalidateChangedFields();
    let allFieldsNeedNotify = this.allFieldsNeedNotify;
    this.allFieldsNeedNotify = false;
    for (let value of this.fields.values())
      if (allFieldsNeedNotify || value.needsNotify) {
        value.needsNotify = false;
        for (let value2 of value.listeners) value2();
      }
  }
  getOrCreateField(arg1) {
    let result = this.fields.get(arg1);
    if (result != null) return result;
    let options = {
      property: arg1,
      listeners: new Set(),
      value: rw,
      supported: false,
      dirty: true,
      needsNotify: false,
      dependsOnlyOnOwnProperties: true,
    };
    if ((this.fields.set(arg1, options), typeof arg1 == `number`))
      return (Uyt(this.fieldsBySelectedNodeChange, arg1, options), options);
    let dependencies = arg1.dependencies;
    if (dependencies != null) {
      if (dependencies.self != null)
        for (let value of dependencies.self)
          (Uyt(this.fieldsBySelectedNodeChange, value, options),
            typeof value != `number` && (options.dependsOnlyOnOwnProperties = false));
      if (dependencies.anyNode != null) {
        options.dependsOnlyOnOwnProperties = false;
        for (let value of dependencies.anyNode) Uyt(this.fieldsByAnyNodeChange, value, options);
      }
    }
    return options;
  }
  syncWithScene() {
    this.manager.scenegraph.updateLayout();
    this.invalidateChangedFields();
    this.selectionDirty &&
      ((this.selectionDirty = false),
      this.rebuildSelectedNodes(),
      this.recomputeNumericFieldsBatch());
  }
  recomputeNumericFieldsBatch() {
    const nodes = this.nodes;
    if (nodes.length < 512) return;
    const batch = [];
    for (const [key, field] of this.fields)
      if (typeof key == `number` && field.dirty) {
        field.dirty = false;
        batch.push({ field, key, first: null, value: void 0, numeric: false, mixed: false });
      }
    const count = batch.length;
    if (count === 0) return;
    for (let i = 0; i < nodes.length; i++) {
      const node = nodes[i],
        values = node.properties.values,
        supported = node.supportedProperties;
      for (let j = 0; j < count; j++) {
        const item = batch[j];
        if (item.mixed || !supported[item.key]) continue;
        const value = values[item.key];
        if (item.first === null)
          (item.first = node), (item.value = value), (item.numeric = typeof value === `number`);
        else if (item.numeric && typeof value === `number`) {
          if (Math.abs(item.value - value) > 0.01) item.mixed = true;
        } else if (!Wyt(item.value, value)) item.mixed = true;
      }
    }
    for (let j = 0; j < count; j++) {
      const item = batch[j],
        field = item.field,
        node = item.first;
      field.supported = node != null;
      if (node == null || item.mixed) {
        field.value = rw;
        continue;
      }
      const resolved = node.properties.resolved[CT[item.key]],
        previous = field.value;
      (previous !== rw &&
        Object.is(previous.value, item.value) &&
        Object.is(previous.resolved, resolved)) ||
        (field.value = { value: item.value, resolved });
    }
  }
  rebuildSelectedNodes() {
    let result = Array.from(this.manager.selectionManager.selectedNodes),
      items = [],
      value = new Set();
    for (let value2 of result) value.has(value2.type) || (value.add(value2.type), items.push(value2));
    this.nodes = result;
    this.oneNodePerType = items;
    for (let value2 of this.fields.values()) value2.dirty = true;
  }
  recompute(arg1) {
    let property = arg1.property;
    typeof property == `number`
      ? this.recomputeNodePropertyField(arg1, property)
      : this.recomputeDerivedField(arg1, property);
  }
  recomputeNodePropertyField(arg1, arg2) {
    let value,
      value2,
      value3 = false,
      numeric = false;
    for (let value6 of this.nodes)
      if (value6.supportedProperties[arg2]) {
        let value7 = value6.properties.values[arg2];
        if (value == null) {
          value = value6;
          value2 = value7;
          numeric = typeof value7 === "number";
        } else if (numeric && typeof value7 === "number") {
          if (Math.abs(value2 - value7) > 0.01) {
            value3 = true;
            break;
          }
        } else if (!Wyt(value2, value7)) {
          value3 = true;
          break;
        }
      }
    if (((arg1.dirty = false), (arg1.supported = value != null), value == null || value3)) {
      arg1.value = rw;
      return;
    }
    let value4 = value.properties.resolved[CT[arg2]],
      value5 = arg1.value;
    (value5 !== rw && Object.is(value5.value, value2) && Object.is(value5.resolved, value4)) ||
      (arg1.value = {
        value: value2,
        resolved: value4,
      });
  }
  recomputeDerivedField(arg1, arg2) {
    let value = this.canReadOneNodePerType(arg1, arg2) ? this.oneNodePerType : this.nodes,
      value2 = false,
      value3 = false,
      value4 = rw;
    for (let value6 of value)
      if (Kyt(arg2, value6)) {
        let result = arg2.read(value6, this.manager);
        if (((value3 = true), result === rw)) {
          value2 = true;
          break;
        }
        if (value4 === rw) value4 = result;
        else if (!arg2.equal(value4, result)) {
          value2 = true;
          break;
        }
      }
    if (((arg1.dirty = false), (arg1.supported = value3), value4 === rw || value2)) {
      arg1.value = rw;
      return;
    }
    let value5 = arg1.value;
    (value5 !== rw && arg2.equal(value5, value4)) || (arg1.value = value4);
  }
  canReadOneNodePerType(arg1, arg2) {
    if (!arg1.dependsOnlyOnOwnProperties) return false;
    let self2 = arg2.dependencies?.self;
    if (self2 != null) {
      for (let value of self2) if (typeof value == `number` && this.read(value) === rw) return false;
    }
    return true;
  }
  invalidateChangedFields() {
    Gyt(this.anyNodeChanges, this.fieldsByAnyNodeChange);
    Gyt(this.selectedNodeChanges, this.fieldsBySelectedNodeChange);
  }
  invalidateAll() {
    this.selectionDirty = true;
    this.allFieldsNeedNotify = true;
  }
};
function Uyt(arg1, arg2, arg3) {
  let value;
  value = typeof arg2 == `number` ? CT[arg2] : arg2;
  let result = arg1.get(value);
  result ?? ((result = []), arg1.set(value, result));
  result.push(arg3);
}

function Wyt(arg1, arg2) {
  if (arg1 === arg2) return true;
  if (typeof arg1 == `number` && typeof arg2 == `number`) return Math.abs(arg1 - arg2) <= 0.01;
  if (Array.isArray(arg1) && Array.isArray(arg2)) {
    if (arg1.length !== arg2.length) return false;
    for (let number = 0; number < arg1.length; number++)
      if (!Wyt(arg1[number], arg2[number])) return false;
    return true;
  }
  return xT(arg1, arg2);
}

function Gyt(arg1, arg2) {
  for (let value of arg1) {
    let result = arg2.get(value);
    if (result != null) for (let value2 of result) ((value2.dirty = true), (value2.needsNotify = true));
  }
  arg1.clear();
}

function Kyt(arg1, arg2) {
  let nodeTypes = arg1.nodeTypes;
  if (nodeTypes != null && !nodeTypes.includes(arg2.type)) return false;
  let self2 = arg1.dependencies?.self;
  if (self2 != null) {
    let supportedProperties = arg2.supportedProperties;
    for (let value of self2) if (typeof value == `number` && !supportedProperties[value]) return false;
  }
  return true;
}

var qyt = class {
  constructor(arg1) {
    this.sceneManager = arg1;
    this.pendingLayoutFit = void 0;
  }
  zoomToSlideAfterLayoutChange(arg1) {
    this.pendingLayoutFit = arg1;
  }
  onCanvasLayoutChange() {
    let pendingLayoutFit = this.pendingLayoutFit;
    pendingLayoutFit != null &&
      this.sceneManager.isCanvasUIVisible &&
      ((this.pendingLayoutFit = void 0),
      !pendingLayoutFit.destroyed &&
        this.getCurrentSlide() === pendingLayoutFit &&
        this.zoomToCurrentSlide({
          animate: true,
        }));
  }
  getSlideFrames() {
    return this.sceneManager.activePage.children.filter((item) => this.isEnabledSlideFrame(item));
  }
  getFirstSlide() {
    return this.sceneManager.activePage.children.find((item) => this.isEnabledSlideFrame(item));
  }
  getAdjacentSlide(arg1, arg2) {
    if (arg1 == null || arg1.destroyed || !this.isEnabledSlideFrame(arg1)) return this.getFirstSlide();
    let children = this.sceneManager.activePage.children,
      result = children.indexOf(arg1),
      value;
    do ((result = (result + arg2 + children.length) % children.length), (value = children[result]));
    while (!this.isEnabledSlideFrame(value));
    return value;
  }
  stepSlides(arg1) {
    let adjacentSlide = this.getAdjacentSlide(
      this.sceneManager.selectionManager.getSingleSelectedNode(),
      arg1,
    );
    adjacentSlide != null &&
      (this.sceneManager.selectionManager.selectNode(adjacentSlide), this.zoomToCurrentSlide());
  }
  isSlideFrame(arg1) {
    return arg1.type === `frame` && arg1.parent === this.sceneManager.activePage;
  }
  isEnabledSlideFrame(arg1) {
    return this.isSlideFrame(arg1) && arg1.properties.resolved.enabled;
  }
  startPresentation() {
    let stateManager = this.sceneManager.stateManager;
    if (stateManager.state instanceof RS) return;
    let startSlide = this.getStartSlide();
    startSlide
      ? ((this.pendingLayoutFit = void 0),
        stateManager.transitionTo(new RS(this.sceneManager, startSlide)))
      : _x.info(
          j4().formatMessage({
            id: `slides.toast.needFrame`,
            defaultMessage: `Create a frame to start a presentation`,
          }),
        );
  }
  getCurrentSlide() {
    let singleSelectedNode = this.sceneManager.selectionManager.getSingleSelectedNode();
    return singleSelectedNode && this.isEnabledSlideFrame(singleSelectedNode)
      ? singleSelectedNode
      : void 0;
  }
  getSelectedSlides() {
    let selectionManager = this.sceneManager.selectionManager;
    return this.sceneManager.activePage.children.filter(
      (item) => this.isEnabledSlideFrame(item) && selectionManager.selectedNodes.has(item),
    );
  }
  zoomToCurrentSlide(arg1) {
    let singleSelectedNode = this.sceneManager.selectionManager.getSingleSelectedNode();
    singleSelectedNode != null &&
      this.sceneManager.camera.zoomToBounds(singleSelectedNode.getWorldBounds(), 40, arg1);
  }
  getStartSlide() {
    for (
      let singleSelectedNode = this.sceneManager.selectionManager.getSingleSelectedNode();
      singleSelectedNode;
      singleSelectedNode = singleSelectedNode?.parent || void 0
    )
      if (this.isEnabledSlideFrame(singleSelectedNode)) return singleSelectedNode;
    let options = {
        x: this.sceneManager.camera.centerX,
        y: this.sceneManager.camera.centerY,
      },
      value = 1 / 0,
      value2;
    for (let value3 of this.getSlideFrames()) {
      let { centerX, centerY } = value3.getWorldBounds(),
        result = e3(options, {
          x: centerX,
          y: centerY,
        });
      result < value && ((value = result), (value2 = value3));
    }
    return value2 ?? this.getFirstSlide();
  }
};
var Jyt = PS(`comment`) ?? `default`;
var Yyt = class {
  constructor(arg1) {
    this.sceneManager = arg1;
  }
  onEnter() {
    this.sceneManager.setCursor(Jyt);
    this.updateHover();
  }
  onExit() {
    this.sceneManager.setHighlight();
  }
  onPointerDown(arg1) {
    if (arg1.button !== 0 || !this.sceneManager.input) return;
    arg1.preventDefault();
    let worldMouse = this.sceneManager.input.worldMouse;
    this.sceneManager.eventEmitter.emit(
      `comments:createDraft`,
      this.sceneManager.commentManager.hitTest(worldMouse.x, worldMouse.y),
    );
  }
  onPointerMove() {
    this.sceneManager.setCursor(Jyt);
    this.updateHover();
  }
  onPointerUp() {}
  render() {}
  refreshHover() {
    let sceneManager = this.sceneManager;
    sceneManager.stateManager.handState.active || sceneManager.stateManager.zoomState.active
      ? sceneManager.setHighlight()
      : this.updateHover();
  }
  onKeyDown(arg1) {
    return arg1.key === `Escape`
      ? (this.sceneManager.setActiveTool(this.sceneManager.defaultTool), a7.Consumed)
      : a7.NotConsumed;
  }
  onToolChange(arg1, arg2) {
    if (arg2 === `comment`) return;
    let sceneManager = this.sceneManager;
    sceneManager.stateManager.transitionTo(new FS(sceneManager));
    sceneManager.stateManager.state.onToolChange?.(`comment`, arg2);
  }
  updateHover() {
    if (!this.sceneManager.input) return;
    let worldMouse = this.sceneManager.input.worldMouse,
      result = this.sceneManager.commentManager.hitTest(worldMouse.x, worldMouse.y);
    this.sceneManager.setHighlight(result.node);
  }
};
var Xyt = class {
  constructor(arg1) {
    this.sceneManager = arg1;
  }
  onEnter() {
    this.sceneManager.guidesGraph.clear();
  }
  onExit() {}
  onPointerDown() {}
  onPointerMove() {}
  onPointerUp() {}
  onKeyUp(arg1) {}
  onToolChange(arg1, arg2) {
    this.sceneManager.textEditorManager.finishTextEditing({
      keepTool: true,
    });
  }
  render() {}
};
var Zyt = 11;
var Qyt = 14;
var $yt = 16;
var e2t = 18;
var t2t = 3;
var n2t = 14;
var r2t = 16;
var i2t = 5;
var a2t = t6(Gb.LIGHT_BLUE);
var ow = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.dragTarget = void 0;
    this.dragStartPos = void 0;
    this.isDragging = false;
    this.hoverColorStopT = void 0;
    this.selectedColorStop = void 0;
    this.onSelectionChange = void 0;
    this.manager = arg1;
    this.node = arg2;
    this.fill = arg3;
    this.onChange = arg4;
    this.updateBatch = arg1.scenegraph.createUpdateBatch();
  }
  selectColorStop(arg1) {
    this.selectedColorStop = arg1;
    this.manager.requestFrame();
    this.onSelectionChange?.();
  }
  setSelectionCallback(arg1) {
    this.onSelectionChange = arg1;
  }
  setFill(arg1, arg2, arg3) {
    this.node = arg1;
    this.fill = arg2;
    this.onChange = arg3;
    this.selectedColorStop != null &&
      this.selectedColorStop >= arg2.resolved.stops.length &&
      (this.selectedColorStop = void 0);
    this.dragTarget?.type === `colorStop` &&
      this.dragTarget.index >= arg2.value.stops.length &&
      this.endDrag();
    this.manager.requestFrame();
  }
  getLayout() {
    let result = this.node.localBounds(),
      worldMatrix = this.node.getWorldMatrix(),
      value = Math.hypot(worldMatrix.a, worldMatrix.b) || 1,
      value2 = Math.hypot(worldMatrix.c, worldMatrix.d) || 1,
      result2 = new w6().set(
        worldMatrix.a / value,
        worldMatrix.b / value,
        worldMatrix.c / value2,
        worldMatrix.d / value2,
        worldMatrix.tx,
        worldMatrix.ty,
      ),
      value3 = result.width * value,
      value4 = result.height * value2,
      result3 = I6(this.fill.resolved, value3, value4),
      value5 = result3.start[0],
      value6 = result3.start[1],
      value7 = result3.end[0],
      value8 = result3.end[1],
      value9 = value7 - value5,
      value10 = value8 - value6,
      value11 = result3.ellipsePoint[0] - value5,
      value12 = result3.ellipsePoint[1] - value6,
      value13,
      value14,
      value15,
      value16,
      type = this.fill.resolved.type;
    switch (type) {
      case T6.LinearGradient:
        ((value13 = value5 - value9),
          (value14 = value6 - value10),
          (value15 = value5 + value9),
          (value16 = value6 + value10));
        break;
      case T6.RadialGradient:
      case T6.AngularGradient:
        ((value13 = value5), (value14 = value6), (value15 = value7), (value16 = value8));
        break;
      default:
        throw Error(`Unhandled gradient type: ${type}`);
    }
    return {
      transform: result2,
      width: value3,
      height: value4,
      startX: value5,
      startY: value6,
      endX: value7,
      endY: value8,
      ellipseX: value11,
      ellipseY: value12,
      vx: value9,
      vy: value10,
      p0x: value13,
      p0y: value14,
      p1x: value15,
      p1y: value16,
    };
  }
  colorStopAnchorPos(arg1, arg2) {
    let type = this.fill.resolved.type;
    switch (type) {
      case T6.AngularGradient: {
        let value = arg1 * Math.PI * 2,
          result = Math.cos(value),
          result2 = Math.sin(value);
        return [
          arg2.startX + result * arg2.vx + result2 * arg2.ellipseX,
          arg2.startY + result * arg2.vy + result2 * arg2.ellipseY,
        ];
      }
      case T6.LinearGradient:
      case T6.RadialGradient:
        return [h3(arg2.p0x, arg2.p1x, arg1), h3(arg2.p0y, arg2.p1y, arg1)];
      default:
        throw Error(`Unhandled gradient type: ${type}`);
    }
  }
  colorStopDrawPos(arg1, arg2) {
    let result = this.colorStopAnchorPos(arg1, arg2),
      value,
      value2,
      type = this.fill.resolved.type;
    switch (type) {
      case T6.AngularGradient: {
        let value6 = arg1 * Math.PI * 2,
          result3 = Math.cos(value6),
          result4 = Math.sin(value6),
          value7 = -result4 * arg2.vx + result3 * arg2.ellipseX;
        value = -result4 * arg2.vy + result3 * arg2.ellipseY;
        value2 = -value7;
        _3(value, value2, result[0] - arg2.startX, result[1] - arg2.startY) < 0 &&
          ((value = -value), (value2 = -value2));
        break;
      }
      case T6.LinearGradient:
        ((value = -(arg2.p1y - arg2.p0y)), (value2 = arg2.p1x - arg2.p0x));
        break;
      case T6.RadialGradient: {
        let value6 = this.fill.resolved.size[0] < 0 ? -1 : 1;
        value = value6 * -(arg2.p1y - arg2.p0y);
        value2 = value6 * (arg2.p1x - arg2.p0x);
        break;
      }
      default:
        throw Error(`Unhandled gradient type: ${type}`);
    }
    let result2 = Math.hypot(value, value2),
      value3 = result2 < 1e-9 ? 0 : value / result2,
      value4 = result2 < 1e-9 ? -1 : value2 / result2,
      value5 = e2t / this.manager.camera.zoom;
    return [result[0] + value3 * value5, result[1] + value4 * value5];
  }
  pointToColorStopT(arg1, arg2, arg3) {
    let type = this.fill.resolved.type;
    switch (type) {
      case T6.AngularGradient: {
        let value = arg1 - arg3.startX,
          value2 = arg2 - arg3.startY,
          result = v3(arg3.vx, arg3.vy, arg3.ellipseX, arg3.ellipseY);
        if (Math.abs(result) < 1e-9) return 0;
        let value3 = v3(value, value2, arg3.ellipseX, arg3.ellipseY) / result,
          value4 = v3(arg3.vx, arg3.vy, value, value2) / result,
          result2 = Math.atan2(value4, value3);
        result2 < 0 && (result2 += Math.PI * 2);
        return result2 / (Math.PI * 2);
      }
      case T6.LinearGradient:
      case T6.RadialGradient: {
        let value = arg3.p1x - arg3.p0x,
          value2 = arg3.p1y - arg3.p0y,
          result = _3(value, value2, value, value2);
        return result < 1e-9
          ? 0
          : d3(0, _3(arg1 - arg3.p0x, arg2 - arg3.p0y, value, value2) / result, 1);
      }
      default:
        throw Error(`Unhandled gradient type: ${type}`);
    }
  }
  collectGeometryHandles(arg1) {
    let type = this.fill.resolved.type;
    switch (type) {
      case T6.LinearGradient: {
        let result = o3(arg1.p0x, arg1.width),
          result2 = o3(arg1.p0y, arg1.height),
          result3 = o3(arg1.p1x, arg1.width),
          result4 = o3(arg1.p1y, arg1.height);
        return [
          {
            x: arg1.p1x,
            y: arg1.p1y,
            target: {
              type: `endpoint`,
              positive: true,
              pivotX: result,
              pivotY: result2,
            },
          },
          {
            x: arg1.p0x,
            y: arg1.p0y,
            target: {
              type: `endpoint`,
              positive: false,
              pivotX: result3,
              pivotY: result4,
            },
          },
        ];
      }
      case T6.RadialGradient:
      case T6.AngularGradient:
        return [
          {
            x: arg1.startX,
            y: arg1.startY,
            target: {
              type: `center`,
              rx: o3(arg1.endX, arg1.width),
              ry: o3(arg1.endY, arg1.height),
              sizeX: this.fill.resolved.size[0],
              sizeY: this.fill.resolved.size[1],
            },
          },
          {
            x: arg1.endX,
            y: arg1.endY,
            target: {
              type: `radius`,
            },
          },
          {
            x: arg1.startX - arg1.ellipseX,
            y: arg1.startY - arg1.ellipseY,
            target: {
              type: `ellipse`,
            },
          },
        ];
      default:
        throw Error(`Unhandled gradient type: ${type}`);
    }
  }
  handleAtPoint(arg1, arg2, arg3) {
    let zoom = this.manager.camera.zoom,
      value = 10.5 / zoom,
      result = this.collectGeometryHandles(arg3),
      value2,
      value3 = value;
    for (let number = 0; number < result.length; number++) {
      let value4 = arg1 - result[number].x,
        value5 = arg2 - result[number].y,
        result2 = Math.hypot(value4, value5);
      result2 <= value3 && ((value3 = result2), (value2 = result[number].target));
    }
    if (value2 != null) return value2;
    let stops = this.fill.resolved.stops;
    value3 = 1 / 0;
    for (let number = 0; number < stops.length; number++) {
      let value4 = ((this.selectedColorStop === number ? $yt : Qyt) / 2 + i2t) / zoom,
        result2 = this.colorStopDrawPos(stops[number].position, arg3),
        value5 = arg1 - result2[0],
        value6 = arg2 - result2[1],
        result3 = Math.hypot(value5, value6);
      result3 <= value4 &&
        result3 < value3 &&
        ((value3 = result3),
        (value2 = {
          type: `colorStop`,
          index: number,
        }));
    }
    return value2;
  }
  onEnter() {
    this.manager.resizeHandles.enabled = false;
    this.manager.snapManager.reset();
  }
  onExit() {
    this.endDrag();
    this.manager.resizeHandles.enabled = true;
    this.hoverColorStopT = void 0;
  }
  onPointerDown(arg1) {
    if (!this.manager.input) return;
    let layout = this.getLayout(),
      result = layout.transform.applyInverse(this.manager.input.worldMouse),
      value;
    if (this.hoverColorStopT != null) {
      let options = {
          position: this.hoverColorStopT,
          color: L6(this.fill.resolved.stops, this.hoverColorStopT),
        },
        value2 = this.fill.value.stops.length,
        options2 = {
          ...this.fill.value,
          stops: [...this.fill.value.stops, options],
        };
      this.fill = {
        value: options2,
        resolved: {
          ...this.fill.resolved,
          stops: [...this.fill.resolved.stops, options],
        },
      };
      this.onChange(options2, this.updateBatch);
      this.selectColorStop(value2);
      this.hoverColorStopT = void 0;
      value = {
        type: `colorStop`,
        index: value2,
      };
    } else {
      let result2 = this.handleAtPoint(result.x, result.y, layout);
      if (result2 == null) {
        this.selectedColorStop == null
          ? (this.manager.selectionManager.setSelection(new Set()),
            this.manager.stateManager.transitionTo(new FS(this.manager)))
          : this.selectColorStop(void 0);
        return;
      }
      result2.type === `colorStop` && this.selectColorStop(result2.index);
      value = result2;
    }
    this.dragTarget = value;
    this.manager.lockCursor(`grabbing`);
    this.dragStartPos = {
      x: this.manager.input.mouse.canvas.x,
      y: this.manager.input.mouse.canvas.y,
    };
  }
  onPointerMove(arg1) {
    if (!this.manager.input) return;
    let layout = this.getLayout(),
      result = layout.transform.applyInverse(this.manager.input.worldMouse);
    if (this.dragTarget != null) {
      let dragTarget = this.dragTarget;
      if (
        !this.isDragging &&
        this.dragStartPos &&
        $4(this.manager.input.mouse.canvas, this.dragStartPos) < t2t
      )
        return;
      if (((this.isDragging = true), dragTarget.type === `colorStop`)) {
        let result2 = this.pointToColorStopT(result.x, result.y, layout),
          items = [...this.fill.value.stops];
        items[dragTarget.index] = {
          ...items[dragTarget.index],
          position: result2,
        };
        this.onChange(
          {
            ...this.fill.value,
            stops: items,
          },
          this.updateBatch,
        );
        return;
      }
      let value = this.fill.resolved.center[0],
        value2 = this.fill.resolved.center[1],
        x = result.x,
        y = result.y;
      if (dragTarget.type === `ellipse`) {
        let value6 = -l3(this.fill.resolved.rotationDegrees),
          result2 = Math.cos(value6),
          result3 = Math.sin(value6),
          result4 = o3(result.x, layout.width),
          result5 = o3(result.y, layout.height),
          result6 = _3(result4 - value, result5 - value2, result2, result3);
        x = (value + result6 * result2) * layout.width;
        y = (value2 + result6 * result3) * layout.height;
      }
      let value3, value4;
      if (arg1.ctrlKey) ((value3 = o3(x, layout.width)), (value4 = o3(y, layout.height)));
      else {
        let result2 = this.node.localBounds(),
          worldMatrix = this.node.getWorldMatrix(),
          items = [
            [result2.left, result2.top],
            [result2.right, result2.top],
            [result2.centerX, result2.top],
            [result2.centerX, result2.bottom],
            [result2.left, result2.centerY],
            [result2.right, result2.centerY],
            [result2.left, result2.bottom],
            [result2.right, result2.bottom],
          ];
        for (let value6 of items) {
          let value7 = value6[0],
            value8 = value6[1];
          value6[0] = worldMatrix.a * value7 + worldMatrix.c * value8 + worldMatrix.tx;
          value6[1] = worldMatrix.b * value7 + worldMatrix.d * value8 + worldMatrix.ty;
        }
        let result3 = layout.transform.apply(new C6(x, y)),
          result4 = this.manager.snapManager.snapPointsToCandidates([[result3.x, result3.y]], items),
          result5 = layout.transform.applyInverse(
            new C6(result3.x + result4[0], result3.y + result4[1]),
          );
        value3 = o3(result5.x, layout.width);
        value4 = o3(result5.y, layout.height);
      }
      let value5;
      switch (dragTarget.type) {
        case `center`: {
          let value6 = dragTarget.rx - value3,
            value7 = dragTarget.ry - value4,
            result2 = Math.max(Math.hypot(value6, value7) * 2, 0.001),
            result3 = s3(result2, dragTarget.sizeY);
          value5 = {
            ...this.fill.value,
            center: [value3, value4],
            rotationDegrees: -c3(Math.atan2(value6, -value7)),
            size: [dragTarget.sizeX * result3, result2],
          };
          break;
        }
        case `endpoint`: {
          let value6 = dragTarget.positive ? value3 : dragTarget.pivotX,
            value7 = dragTarget.positive ? value4 : dragTarget.pivotY,
            value8 = dragTarget.positive ? dragTarget.pivotX : value3,
            value9 = dragTarget.positive ? dragTarget.pivotY : value4,
            value10 = (value6 - value8) / 2,
            value11 = (value7 - value9) / 2,
            result2 = Math.hypot(value10, value11);
          value5 = {
            ...this.fill.value,
            center: [(value8 + value6) / 2, (value9 + value7) / 2],
            rotationDegrees: -c3(Math.atan2(value10, -value11)),
            size: [this.fill.value.size[0], Math.max(result2 * 2, 0.001)],
          };
          break;
        }
        case `radius`: {
          let value6 = value3 - value,
            value7 = value4 - value2,
            result2 = Math.hypot(value6, value7);
          value5 = {
            ...this.fill.value,
            rotationDegrees: -c3(Math.atan2(value6, -value7)),
            size: [this.fill.value.size[0], Math.max(result2 * 2, 0.001)],
          };
          break;
        }
        case `ellipse`: {
          let value6 = -l3(this.fill.resolved.rotationDegrees),
            value7 = -_3(value3 - value, value4 - value2, Math.cos(value6), Math.sin(value6));
          value5 = {
            ...this.fill.value,
            size: [value7 * 2, this.fill.value.size[1]],
          };
          break;
        }
        default:
          throw Error(`Unhandled drag target: ${dragTarget}`);
      }
      this.onChange(value5, this.updateBatch);
    } else this.updateHoverCursor(result.x, result.y, layout);
  }
  updateHoverCursor(arg1, arg2, arg3) {
    if (this.handleAtPoint(arg1, arg2, arg3) != null) {
      this.manager.setCursor(`grab`);
      this.hoverColorStopT = void 0;
      return;
    }
    let zoom = this.manager.camera.zoom,
      result = this.pointToColorStopT(arg1, arg2, arg3),
      result2 = this.colorStopDrawPos(result, arg3);
    if (Math.hypot(arg1 - result2[0], arg2 - result2[1]) * zoom > n2t) {
      this.hoverColorStopT = void 0;
      return;
    }
    let stops = this.fill.resolved.stops;
    for (let number = 0; number < stops.length; number++) {
      let result3 = this.colorStopDrawPos(stops[number].position, arg3);
      if (Math.hypot(result2[0] - result3[0], result2[1] - result3[1]) * zoom < r2t) {
        this.hoverColorStopT = void 0;
        return;
      }
    }
    this.hoverColorStopT = result;
    this.manager.setCursor(`copy`);
  }
  endDrag() {
    this.dragTarget = void 0;
    this.dragStartPos = void 0;
    this.isDragging = false;
    this.manager.unlockCursor();
    this.updateBatch.end();
    this.manager.snapManager.reset();
  }
  onPointerUp(arg1) {
    if (this.dragTarget == null || (this.endDrag(), !this.manager.input)) return;
    let layout = this.getLayout(),
      result = layout.transform.applyInverse(this.manager.input.worldMouse);
    this.manager.setCursor(`default`);
    this.updateHoverCursor(result.x, result.y, layout);
  }
  onKeyDown(arg1) {
    if (arg1.key === `Backspace` || arg1.key === `Delete`) {
      let stops = this.fill.value.stops;
      if (
        this.selectedColorStop != null &&
        this.dragTarget == null &&
        this.selectedColorStop < stops.length &&
        stops.length > 1
      ) {
        let selectedColorStop = this.selectedColorStop,
          result = stops.filter((item, index) => index !== selectedColorStop),
          result2 = this.manager.scenegraph.createUpdateBatch();
        this.onChange(
          {
            ...this.fill.value,
            stops: result,
          },
          result2,
        );
        result2.end();
        this.selectColorStop(void 0);
      }
      return a7.Consumed;
    }
    return a7.NotConsumed;
  }
  render(arg1, arg2) {
    let layout = this.getLayout(),
      zoom = this.manager.camera.zoom,
      stops = this.fill.resolved.stops,
      result = arg2.save();
    arg2.concat(layout.transform.toArray(arg1.matrixArrayScratch));
    {
      let pathBuilder = new q.PathBuilder(),
        type = this.fill.resolved.type;
      switch (type) {
        case T6.LinearGradient:
          (pathBuilder.moveTo(layout.p0x, layout.p0y), pathBuilder.lineTo(layout.p1x, layout.p1y));
          break;
        case T6.RadialGradient:
        case T6.AngularGradient: {
          pathBuilder.moveTo(layout.startX, layout.startY);
          pathBuilder.lineTo(layout.endX, layout.endY);
          let result3 = new q.PathBuilder().addCircle(0, 0, 1).detachAndDelete(),
            result4 = result3.makeTransformed([
              layout.vx,
              layout.ellipseX,
              layout.startX,
              layout.vy,
              layout.ellipseY,
              layout.startY,
              0,
              0,
              1,
            ]);
          result3.delete();
          pathBuilder.addPath(result4);
          result4.delete();
          break;
        }
        default:
          throw Error(`Unhandled gradient type: ${type}`);
      }
      for (let number = 0; number < stops.length; number++) {
        let result3 = this.colorStopAnchorPos(stops[number].position, layout),
          result4 = this.colorStopDrawPos(stops[number].position, layout);
        pathBuilder.moveTo(result3[0], result3[1]);
        pathBuilder.lineTo(result4[0], result4[1]);
      }
      let result2 = pathBuilder.detachAndDelete(),
        paint = new q.Paint();
      paint.setAntiAlias(true);
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setColorComponents(0, 0, 0, 0.35);
      paint.setStrokeWidth(3 / zoom);
      arg2.drawPath(result2, paint);
      paint.setColorComponents(1, 1, 1, 0.9);
      paint.setStrokeWidth(1 / zoom);
      arg2.drawPath(result2, paint);
      paint.delete();
      result2.delete();
    }
    for (let number = 0; number < stops.length; number++)
      this.selectedColorStop !== number && this.drawColorStop(arg2, layout, stops[number], false);
    this.selectedColorStop != null &&
      this.selectedColorStop < stops.length &&
      this.drawColorStop(arg2, layout, stops[this.selectedColorStop], true);
    {
      let value = Zyt / zoom,
        result2 = this.collectGeometryHandles(layout),
        paint = new q.Paint();
      paint.setAntiAlias(true);
      for (let number = 0; number < result2.length; number++) {
        let result3 = q.RRectXY(
          q.XYWHRect(result2[number].x - value / 2, result2[number].y - value / 2, value, value),
          value / 2,
          value / 2,
        );
        paint.setStyle(q.PaintStyle.Fill);
        paint.setColor(u6(`#ffffff`));
        arg2.drawRRect(result3, paint);
        paint.setStyle(q.PaintStyle.Stroke);
        paint.setColorComponents(0, 0, 0, 0.35);
        paint.setStrokeWidth(3 / zoom);
        arg2.drawRRect(result3, paint);
        paint.setColorComponents(1, 1, 1, 0.9);
        paint.setStrokeWidth(1 / zoom);
        arg2.drawRRect(result3, paint);
      }
      paint.delete();
    }
    if (this.hoverColorStopT != null && this.dragTarget == null) {
      let hoverColorStopT = this.hoverColorStopT,
        result2 = this.colorStopAnchorPos(hoverColorStopT, layout),
        result3 = this.colorStopDrawPos(hoverColorStopT, layout),
        paint = new q.Paint();
      paint.setAlphaf(0.6);
      arg2.saveLayer(paint);
      paint.delete();
      let paint2 = new q.Paint();
      paint2.setAntiAlias(true);
      paint2.setStyle(q.PaintStyle.Stroke);
      paint2.setColorComponents(0, 0, 0, 0.35);
      paint2.setStrokeWidth(3 / zoom);
      arg2.drawLine(result2[0], result2[1], result3[0], result3[1], paint2);
      paint2.setColorComponents(1, 1, 1, 0.9);
      paint2.setStrokeWidth(1 / zoom);
      arg2.drawLine(result2[0], result2[1], result3[0], result3[1], paint2);
      paint2.delete();
      let value = Qyt / zoom;
      this.drawColorStopBubble(arg2, result3[0], result3[1], value, a2t, 1 / zoom);
      this.drawColorSwatch(arg2, result3[0], result3[1], 9 / zoom, L6(stops, hoverColorStopT));
      arg2.restore();
    }
    arg2.restoreToCount(result);
  }
  drawColorStopBubble(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = q.RRectXY(q.XYWHRect(arg2 - arg4 / 2, arg3 - arg4 / 2, arg4, arg4), arg4 / 2, arg4 / 2),
      paint = new q.Paint();
    paint.setAntiAlias(true);
    paint.setColor(u6(`#ffffff`));
    arg1.drawRRect(result, paint);
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setStrokeWidth(arg6);
    paint.setColor(u6(arg5));
    arg1.drawRRect(result, paint);
    paint.delete();
  }
  drawColorStop(arg1, arg2, arg3, arg4) {
    let zoom = this.manager.camera.zoom,
      value = (arg4 ? $yt : Qyt) / zoom,
      result = this.colorStopDrawPos(arg3.position, arg2);
    this.drawColorStopBubble(
      arg1,
      result[0],
      result[1],
      value,
      arg4 ? a2t : `#00000059`,
      (arg4 ? 2 : 1) / zoom,
    );
    let value2 = (arg4 ? 10 : 9) / zoom;
    this.drawColorSwatch(arg1, result[0], result[1], value2, arg3.color);
  }
  drawColorSwatch(arg1, arg2, arg3, arg4, arg5) {
    let value = arg2 - arg4 / 2,
      value2 = arg3 - arg4 / 2,
      result = q.RRectXY(q.XYWHRect(value, value2, arg4, arg4), arg4 / 2, arg4 / 2),
      result2 = u6(arg5),
      paint = new q.Paint();
    if (result2[3] < 1) {
      arg1.save();
      arg1.clipRRect(result, q.ClipOp.Intersect, true);
      paint.setColor(u6(`#ffffff`));
      arg1.drawRRect(result, paint);
      paint.setColor(u6(`#cccccc`));
      let value3 = arg4 / 4;
      for (let number = 0; number < 4; number++)
        for (let number2 = 0; number2 < 4; number2++)
          (number + number2) % 2 == 1 &&
            arg1.drawRect(
              q.XYWHRect(value + number2 * value3, value2 + number * value3, value3, value3),
              paint,
            );
      arg1.restore();
    }
    paint.setAntiAlias(true);
    paint.setColor(result2);
    arg1.drawRRect(result, paint);
    paint.delete();
  }
};
function o2t(arg1, arg2, arg3) {
  switch (arg2) {
    case 0:
      return {
        ...arg1,
        leftHandle: arg3,
      };
    case 1:
      return {
        ...arg1,
        rightHandle: arg3,
      };
    case 2:
      return {
        ...arg1,
        topHandle: arg3,
      };
    case 3:
      return {
        ...arg1,
        bottomHandle: arg3,
      };
    default:
      throw Error(`Unhandled control point key: ${arg2}`);
  }
}

function s2t(arg1, arg2) {
  switch (arg2) {
    case 0:
      return arg1.leftHandle;
    case 1:
      return arg1.rightHandle;
    case 2:
      return arg1.topHandle;
    case 3:
      return arg1.bottomHandle;
    default:
      throw Error(`Unhandled control point key: ${arg2}`);
  }
}

var c2t = 3;
var l2t = 8;
var u2t = {
  0: 1,
  1: 0,
  2: 3,
  3: 2,
};
var sw = class {
  constructor(arg1, arg2, arg3, arg4) {
    this._view = void 0;
    this.viewDirty = true;
    this.dragTarget = void 0;
    this.dragStartPos = void 0;
    this.isDragging = false;
    this.selectedPoints = new Set();
    this.onSelectionChange = void 0;
    this.symmetricMode = true;
    this.showOutline = true;
    this.onCameraZoom = () => {
      this.invalidateView();
    };
    this.manager = arg1;
    this.node = arg2;
    this.fill = arg3;
    this.onChange = arg4;
    this.updateBatch = arg1.scenegraph.createUpdateBatch();
  }
  setSelection(arg1) {
    this.selectedPoints = arg1;
    this.invalidateView();
    this.onSelectionChange?.();
  }
  setSelectionCallback(arg1) {
    this.onSelectionChange = arg1;
  }
  setFill(arg1, arg2, arg3) {
    this.node = arg1;
    this.fill = arg2;
    this.onChange = arg3;
    this.invalidateView();
  }
  getEditableControlPoints() {
    let items = [],
      columns = this.fill.resolved.columns,
      rows = this.fill.resolved.rows;
    for (let value of this.selectedPoints) {
      let result = Math.floor(value / columns),
        value2 = value % columns,
        value3 = value - 1,
        value4 = value + 1,
        value5 = value - columns,
        value6 = value + columns;
      value2 > 0 &&
        (items.push({
          pointIndex: value,
          controlPoint: 0,
        }),
        this.selectedPoints.has(value3) ||
          items.push({
            pointIndex: value3,
            controlPoint: 1,
          }));
      value2 < columns - 1 &&
        (items.push({
          pointIndex: value,
          controlPoint: 1,
        }),
        this.selectedPoints.has(value4) ||
          items.push({
            pointIndex: value4,
            controlPoint: 0,
          }));
      result > 0 &&
        (items.push({
          pointIndex: value,
          controlPoint: 2,
        }),
        this.selectedPoints.has(value5) ||
          items.push({
            pointIndex: value5,
            controlPoint: 3,
          }));
      result < rows - 1 &&
        (items.push({
          pointIndex: value,
          controlPoint: 3,
        }),
        this.selectedPoints.has(value6) ||
          items.push({
            pointIndex: value6,
            controlPoint: 2,
          }));
    }
    return items;
  }
  getView() {
    if (!this.viewDirty && this._view) return this._view;
    this._view &&= (this._view.destroy(), void 0);
    let zoom = this.manager.camera.zoom,
      result = this.node.localBounds(),
      items = [];
    if (!this.isDragging) {
      if (this.selectedPoints.size > 0) {
        let value = 8 / zoom,
          editableControlPoints = this.getEditableControlPoints();
        for (let value2 of editableControlPoints) {
          let value3 = this.fill.resolved.points[value2.pointIndex],
            result2 = s2t(value3, value2.controlPoint),
            value4 = (value3.position[0] + result2[0]) * result.width - value / 2,
            value5 = (value3.position[1] + result2[1]) * result.height - value / 2;
          items.push(
            new Wx({
              x: value4,
              y: value5,
              width: value,
              height: value,
              cornerRadius: value / 2,
              backgroundColor: `#000000`,
              outlineColor: `#ffffff`,
              outlineWidth: 1 / zoom,
              cursor: `grab`,
              onPointerDown: () => {
                this.manager.input &&
                  ((this.dragTarget = {
                    type: `controlPoint`,
                    index: value2.pointIndex,
                    controlPoint: value2.controlPoint,
                  }),
                  (this.dragStartPos = {
                    x: this.manager.input.mouse.canvas.x,
                    y: this.manager.input.mouse.canvas.y,
                  }));
              },
            }),
          );
        }
      }
      for (let number = 0; number < this.fill.resolved.points.length; number++) {
        let value = this.fill.resolved.points[number],
          result2 = this.selectedPoints.has(number),
          value2 = (result2 ? 14 : 12) / zoom,
          value3 = value.position[0] * result.width - value2 / 2,
          value4 = value.position[1] * result.height - value2 / 2;
        items.push(
          new Wx({
            x: value3,
            y: value4,
            width: value2,
            height: value2,
            cornerRadius: value2,
            backgroundColor: value.color,
            outlineColor: result2 ? `#ffffff` : `#00000088`,
            outlineWidth: (result2 ? 2 : 1) / zoom,
            cursor: `grab`,
            onPointerDown: (event) => {
              if (this.manager.input) {
                if (event.shiftKey) {
                  let value5 = new Set(this.selectedPoints);
                  result2 ? value5.delete(number) : value5.add(number);
                  this.setSelection(value5);
                } else this.setSelection(new Set([number]));
                this.dragTarget = {
                  type: `point`,
                  index: number,
                };
                this.dragStartPos = {
                  x: this.manager.input.mouse.canvas.x,
                  y: this.manager.input.mouse.canvas.y,
                };
              }
            },
          }),
        );
      }
    }
    this._view = new Wx({
      width: result.width,
      height: result.height,
      layout: z6.None,
      onPointerDown: () => {
        this.setSelection(new Set());
      },
      children: items,
    });
    this._view.performLayout();
    this.viewDirty = false;
    return this._view;
  }
  invalidateView() {
    this.viewDirty = true;
    this.manager.requestFrame();
  }
  onEnter() {
    this.manager.resizeHandles.enabled = false;
    this.manager.camera.on(`zoom`, this.onCameraZoom);
  }
  onExit() {
    this.updateBatch.end();
    this.manager.resizeHandles.enabled = true;
    this._view &&= (this._view.destroy(), void 0);
    this.manager.camera.off(`zoom`, this.onCameraZoom);
  }
  onPointerDown(arg1) {
    if (!this.manager.input) return;
    let result = this.node.getWorldMatrix().applyInverse(this.manager.input.worldMouse);
    this.getView().handleViewPointerDown(arg1, result.x, result.y) ||
      (this.selectedPoints.size > 0
        ? this.setSelection(new Set())
        : (this.manager.selectionManager.setSelection(new Set()),
          this.manager.stateManager.transitionTo(new FS(this.manager))));
  }
  onPointerMove(arg1) {
    if (!this.manager.input) return;
    let result = this.node.localBounds(),
      result2 = this.node.getWorldMatrix().applyInverse(this.manager.input.worldMouse);
    if (this.dragTarget != null) {
      if (
        !this.isDragging &&
        this.dragStartPos &&
        $4(this.manager.input.mouse.canvas, this.dragStartPos) < c2t
      )
        return;
      this.isDragging = true;
      let result4 = o3(result2.x, result.width),
        result5 = o3(result2.y, result.height);
      if (!arg1.ctrlKey) {
        let value = l2t / this.manager.camera.zoom;
        f3(result2.x, 0, value) && (result4 = 0);
        f3(result2.x, result.width, value) && (result4 = 1);
        f3(result2.y, 0, value) && (result5 = 0);
        f3(result2.y, result.height, value) && (result5 = 1);
      }
      let items = [...this.fill.value.points];
      if (this.dragTarget.type === `point`)
        items[this.dragTarget.index] = {
          ...items[this.dragTarget.index],
          position: [result4, result5],
        };
      else {
        let value = this.fill.resolved.points[this.dragTarget.index],
          value2 = result4 - value.position[0],
          value3 = result5 - value.position[1],
          result6 = o2t(items[this.dragTarget.index], this.dragTarget.controlPoint, [value2, value3]);
        if (this.symmetricMode) {
          let value4 = u2t[this.dragTarget.controlPoint];
          result6 = o2t(result6, value4, [-value2, -value3]);
        }
        items[this.dragTarget.index] = result6;
      }
      this.onChange(
        {
          ...this.fill.value,
          points: items,
        },
        this.updateBatch,
      );
      return;
    }
    let result3 = this.getView().handlePointerMove(result2.x, result2.y);
    result3 && this.manager.setCursor(result3);
  }
  onPointerUp(arg1) {
    this.dragTarget != null &&
      ((this.dragTarget = void 0),
      (this.dragStartPos = void 0),
      (this.isDragging = false),
      this.updateBatch.end(),
      this.invalidateView());
  }
  render(arg1, arg2) {
    let saveCount = arg2.getSaveCount();
    if (
      (arg2.save(),
      arg2.concat(this.node.getWorldMatrix().toArray(arg1.matrixArrayScratch)),
      !this.isDragging)
    ) {
      let result = this.node.localBounds(),
        points = this.fill.resolved.points;
      if (this.showOutline) {
        let result2 = d2t(
            this.fill.resolved.columns,
            this.fill.resolved.rows,
            points,
            result.width,
            result.height,
          ),
          paint = new q.Paint();
        paint.setAntiAlias(true);
        paint.setColorComponents(0, 0, 0, 0.3);
        paint.setStyle(q.PaintStyle.Stroke);
        paint.setStrokeWidth(1 / this.manager.camera.zoom);
        arg2.drawPath(result2, paint);
        paint.delete();
        result2.delete();
      }
      if (this.selectedPoints.size > 0) {
        let paint = new q.Paint();
        paint.setAntiAlias(true);
        paint.setColorComponents(0, 0, 0, 0.5);
        paint.setStyle(q.PaintStyle.Stroke);
        paint.setStrokeWidth(1 / this.manager.camera.zoom);
        let editableControlPoints = this.getEditableControlPoints();
        for (let value of editableControlPoints) {
          let value2 = points[value.pointIndex],
            result2 = s2t(value2, value.controlPoint),
            value3 = value2.position[0] * result.width,
            value4 = value2.position[1] * result.height,
            value5 = (value2.position[0] + result2[0]) * result.width,
            value6 = (value2.position[1] + result2[1]) * result.height;
          arg2.drawLine(value3, value4, value5, value6, paint);
        }
        paint.delete();
      }
    }
    this.getView().render(arg1, arg2, Ow.Canvas);
    arg2.restoreToCount(saveCount);
  }
  onKeyUp() {}
  onToolChange() {}
};
function d2t(arg1, arg2, arg3, arg4, arg5) {
  let pathBuilder = new q.PathBuilder();
  for (let number = 0; number < arg2; number++) {
    let value = arg3[number * arg1];
    pathBuilder.moveTo(value.position[0] * arg4, value.position[1] * arg5);
    for (let number2 = 0; number2 < arg1 - 1; number2++) {
      let value2 = number * arg1 + number2,
        value3 = value2 + 1,
        value4 = arg3[value2],
        value5 = arg3[value3];
      pathBuilder.cubicTo(
        (value4.position[0] + value4.rightHandle[0]) * arg4,
        (value4.position[1] + value4.rightHandle[1]) * arg5,
        (value5.position[0] + value5.leftHandle[0]) * arg4,
        (value5.position[1] + value5.leftHandle[1]) * arg5,
        value5.position[0] * arg4,
        value5.position[1] * arg5,
      );
    }
  }
  for (let number = 0; number < arg1; number++) {
    let value = arg3[number];
    pathBuilder.moveTo(value.position[0] * arg4, value.position[1] * arg5);
    for (let number2 = 0; number2 < arg2 - 1; number2++) {
      let value2 = number2 * arg1 + number,
        value3 = value2 + arg1,
        value4 = arg3[value2],
        value5 = arg3[value3];
      pathBuilder.cubicTo(
        (value4.position[0] + value4.bottomHandle[0]) * arg4,
        (value4.position[1] + value4.bottomHandle[1]) * arg5,
        (value5.position[0] + value5.topHandle[0]) * arg4,
        (value5.position[1] + value5.topHandle[1]) * arg5,
        value5.position[0] * arg4,
        value5.position[1] * arg5,
      );
    }
  }
  return pathBuilder.detachAndDelete();
}

var f2t = class {
  constructor() {
    this.active = false;
    this.canvasDragging = false;
    this.canvasDragStartX = 0;
    this.canvasDragStartY = 0;
  }
  handlePointerDown(arg1, arg2) {
    !this.canvasDragging &&
      arg2.input &&
      (arg1.stopPropagation(),
      arg1.preventDefault(),
      (this.active = true),
      (this.canvasDragging = true),
      (this.canvasDragStartX = arg2.input.mouse.canvas.x),
      (this.canvasDragStartY = arg2.input.mouse.canvas.y),
      arg2.camera.beginGesture(arg1.timeStamp),
      arg2.setCursor(`grabbing`),
      arg2.stateManager.state.refreshHover?.());
  }
  handlePointerMove(arg1, arg2) {
    if ((arg2.setCursor(this.canvasDragging ? `grabbing` : `grab`), this.canvasDragging && arg2.input)) {
      let x = arg2.input.mouse.canvas.x,
        y = arg2.input.mouse.canvas.y;
      arg2.camera.moveGesture(
        arg1.timeStamp,
        this.canvasDragStartX - x,
        this.canvasDragStartY - y,
        1,
        x,
        y,
      );
      this.canvasDragStartX = x;
      this.canvasDragStartY = y;
    }
  }
  handlePointerUp(arg1, arg2) {
    if (this.canvasDragging) {
      arg1.stopPropagation();
      arg1.preventDefault();
      this.canvasDragging = false;
      arg2.setCursor(`grab`);
      let value;
      switch (arg1 instanceof PointerEvent ? arg1.pointerType : `mouse`) {
        case `touch`:
        case `pen`:
          value = hQe.Touch;
          break;
        default:
          value = hQe.Mouse;
      }
      arg2.config.data.canvasMomentum && arg2.camera.endGesture(arg1.timeStamp, value);
      arg2.input &&
        !arg2.input.pressedKeys.has(`Space`) &&
        arg2.activeTool !== `hand` &&
        this.exit(arg2);
    }
  }
  activate(arg1) {
    this.active = true;
    this.canvasDragging || arg1.setCursor(`grab`);
    arg1.stateManager.state.refreshHover?.();
  }
  exit(arg1) {
    this.active = false;
    this.canvasDragging = false;
    arg1.setCursor(`default`);
    arg1.stateManager.state.refreshHover?.();
  }
};
var p2t = 300;
var m2t = 4;
var h2t = 24;
var g2t = class {
  constructor() {
    this.armedAt = 0;
    this.x = 0;
    this.y = 0;
  }
  press(arg1) {
    let result = Date.now(),
      value = m2t;
    `pointerType` in arg1 && arg1.pointerType === `touch` && (value = h2t);
    let value2 = result - this.armedAt < p2t,
      result2 = this.isWithin(arg1, value);
    this.x = arg1.clientX;
    this.y = arg1.clientY;
    return value2 && result2 ? ((this.armedAt = 0), o7.Double) : ((this.armedAt = result), o7.Single);
  }
  move(arg1) {
    this.isWithin(arg1, m2t) || (this.armedAt = 0);
  }
  release() {
    this.armedAt !== 0 && (this.armedAt = Date.now());
  }
  doublePressDeadline() {
    return this.armedAt === 0 ? void 0 : this.armedAt + p2t;
  }
  reset() {
    this.armedAt = 0;
  }
  isWithin(arg1, arg2) {
    let value = arg1.clientX - this.x,
      value2 = arg1.clientY - this.y;
    return value * value + value2 * value2 <= arg2 * arg2;
  }
};
var cw = (function (arg1) {
  arg1[(arg1.TopLeft = 0)] = `TopLeft`;
  arg1[(arg1.TopCenter = 1)] = `TopCenter`;
  arg1[(arg1.TopRight = 2)] = `TopRight`;
  arg1[(arg1.MiddleLeft = 3)] = `MiddleLeft`;
  arg1[(arg1.MiddleCenter = 4)] = `MiddleCenter`;
  arg1[(arg1.MiddleRight = 5)] = `MiddleRight`;
  arg1[(arg1.BottomLeft = 6)] = `BottomLeft`;
  arg1[(arg1.BottomCenter = 7)] = `BottomCenter`;
  arg1[(arg1.BottomRight = 8)] = `BottomRight`;
  return arg1;
})({});
var _2t = [
  `x`,
  `y`,
  `width`,
  `height`,
  `flipX`,
  `flipY`,
  `fontSize`,
  `letterSpacing`,
  `layoutChildSpacing`,
  `strokeWidth`,
  `lineDash`,
  `cornerRadius`,
  `layoutPadding`,
  `effects`,
];
var v2t = (function (arg1) {
  arg1[(arg1.Selected = 0)] = `Selected`;
  arg1[(arg1.Descendant = 1)] = `Descendant`;
  return arg1;
})({});
function y2t(arg1, arg2) {
  return {
    matrix: new w6().translate(-arg1.x, -arg1.y).scale(arg2, arg2).translate(arg1.x, arg1.y),
    factor: arg2,
    flipX: false,
    flipY: false,
  };
}

function b2t(arg1, arg2, arg3) {
  let options = {};
  for (let value2 of _2t) options[value2] = arg2.properties[value2];
  let value;
  switch (arg3) {
    case 0:
      value = arg2.getWorldMatrix().clone();
      break;
    case 1:
      break;
    default:
      throw Error(`Unknown scale role: ${arg3}`);
  }
  arg1.push({
    node: arg2,
    original: options,
    role: arg3,
    world: value,
  });
  for (let value2 of arg2.children) b2t(arg1, value2, 1);
}

function x2t(arg1, arg2, arg3) {
  let factor = arg3.factor;
  for (let value of arg2) {
    let node = value.node;
    if (node.destroyed) continue;
    let options = {},
      value2 = false,
      value3 = value.original.x * factor,
      value4 = value.original.y * factor;
    switch (value.role) {
      case 0:
        if (((value2 = true), value.world != null)) {
          let result = new w6().append(arg3.matrix).append(value.world),
            result2 = node.worldToParent(result.tx, result.ty);
          value3 = result2.x;
          value4 = result2.y;
        }
        break;
      case 1:
        break;
      default: {
        let role = value.role;
        throw Error(`Unknown scale role: ${role}`);
      }
    }
    for (let value5 of _2t)
      switch (value5) {
        case `x`:
          node.isInLayout() || (options.x = value3);
          break;
        case `y`:
          node.isInLayout() || (options.y = value4);
          break;
        case `flipX`:
          if (value2) {
            let value6 = arg3.flipX !== node.properties.resolveVariables(value.original.flipX);
            value6 !== node.properties.resolved.flipX && (options.flipX = value6);
          }
          break;
        case `flipY`:
          if (value2) {
            let value6 = arg3.flipY !== node.properties.resolveVariables(value.original.flipY);
            value6 !== node.properties.resolved.flipY && (options.flipY = value6);
          }
          break;
        case `width`:
          node.hasFixedSize(R6.Horizontal)
            ? (options.width = value.original.width * factor)
            : value2 &&
              node.layout.sizingBehavior[R6.Horizontal] === B6.FillContainer &&
              ((options.width = value.original.width * factor), (options.horizontalSizing = B6.Fixed));
          break;
        case `height`:
          node.hasFixedSize(R6.Vertical)
            ? (options.height = value.original.height * factor)
            : value2 &&
              node.layout.sizingBehavior[R6.Vertical] === B6.FillContainer &&
              ((options.height = value.original.height * factor), (options.verticalSizing = B6.Fixed));
          break;
        case `fontSize`:
          node.type === `text` &&
            (options.fontSize = node.properties.resolveVariables(value.original.fontSize) * factor);
          break;
        case `letterSpacing`:
          node.type === `text` &&
            (options.letterSpacing =
              node.properties.resolveVariables(value.original.letterSpacing) * factor);
          break;
        case `layoutChildSpacing`: {
          let result = node.properties.resolveVariables(value.original.layoutChildSpacing);
          result != null && (options.layoutChildSpacing = result * factor);
          break;
        }
        case `strokeWidth`: {
          let result = node.properties.resolveVariables(value.original.strokeWidth);
          result != null &&
            (options.strokeWidth = [
              result[0] * factor,
              result[1] * factor,
              result[2] * factor,
              result[3] * factor,
            ]);
          break;
        }
        case `lineDash`: {
          let lineDash = value.original.lineDash;
          if (lineDash != null) {
            let items = [];
            for (let value6 of lineDash) items.push(value6 * factor);
            options.lineDash = items;
          }
          break;
        }
        case `cornerRadius`: {
          let result = node.properties.resolveVariables(value.original.cornerRadius);
          result != null &&
            (options.cornerRadius = [
              result[0] * factor,
              result[1] * factor,
              result[2] * factor,
              result[3] * factor,
            ]);
          break;
        }
        case `layoutPadding`: {
          let result = node.properties.resolveVariables(value.original.layoutPadding);
          typeof result == `number`
            ? (options.layoutPadding = result * factor)
            : result != null && result.length === 2
              ? (options.layoutPadding = [result[0] * factor, result[1] * factor])
              : result != null &&
                (options.layoutPadding = [
                  result[0] * factor,
                  result[1] * factor,
                  result[2] * factor,
                  result[3] * factor,
                ]);
          break;
        }
        case `effects`: {
          let effects = value.original.effects;
          if (effects != null) {
            let items = [];
            for (let value6 of effects)
              switch (value6.type) {
                case v6.DropShadow:
                case v6.InnerShadow:
                  items.push({
                    ...value6,
                    radius: node.properties.resolveVariables(value6.radius) * factor,
                    offsetX: node.properties.resolveVariables(value6.offsetX) * factor,
                    offsetY: node.properties.resolveVariables(value6.offsetY) * factor,
                  });
                  break;
                case v6.LayerBlur:
                case v6.BackgroundBlur:
                  items.push({
                    ...value6,
                    radius: node.properties.resolveVariables(value6.radius) * factor,
                  });
                  break;
                case v6.Glass:
                  items.push({
                    ...value6,
                    refraction: node.properties.resolveVariables(value6.refraction) * factor,
                    depth: node.properties.resolveVariables(value6.depth) * factor,
                    radius: node.properties.resolveVariables(value6.radius) * factor,
                  });
                  break;
                case v6.Shader:
                  items.push(value6);
                  break;
                default:
                  throw Error(`Unknown effect type: ${JSON.stringify(value6)}`);
              }
            options.effects = items;
          }
          break;
        }
        default:
          throw Error(`Unknown scaled property: ${value5}`);
      }
    arg1.update(node, options);
  }
}

function S2t(arg1, arg2) {
  switch (arg2) {
    case 0:
      return {
        x: arg1.minX,
        y: arg1.minY,
      };
    case 1:
      return {
        x: arg1.centerX,
        y: arg1.minY,
      };
    case 2:
      return {
        x: arg1.maxX,
        y: arg1.minY,
      };
    case 3:
      return {
        x: arg1.minX,
        y: arg1.centerY,
      };
    case 4:
      return {
        x: arg1.centerX,
        y: arg1.centerY,
      };
    case 5:
      return {
        x: arg1.maxX,
        y: arg1.centerY,
      };
    case 6:
      return {
        x: arg1.minX,
        y: arg1.maxY,
      };
    case 7:
      return {
        x: arg1.centerX,
        y: arg1.maxY,
      };
    case 8:
      return {
        x: arg1.maxX,
        y: arg1.maxY,
      };
    default:
      throw Error(`Unknown scale anchor: ${arg2}`);
  }
}

var C2t = 0.01;
var w2t = class extends $e {
  constructor(arg1) {
    super();
    this.factor = 1;
    this.anchor = cw.MiddleCenter;
    this.bounds = void 0;
    this.inputFocusPending = false;
    this.dragTargets = [];
    this.dragStartFactor = 1;
    this.reset = () => {
      this.inputFocusPending = false;
      this.factor = 1;
      this.bounds = void 0;
      this.measure();
    };
    this.measure = () => {
      if (this.manager.activeTool === `scale`) {
        let bounds = this.bounds;
        if ((this.syncBounds(), this.dragTargets.length === 0 && bounds != null)) {
          let bounds2 = this.bounds;
          (bounds2 != null && bounds2.equals(bounds)) || (this.factor = 1);
        }
        this.emit(`change`);
      }
    };
    this.manager = arg1;
    arg1.eventEmitter.on(`selectionChangeDebounced`, this.reset);
    arg1.eventEmitter.on(`toolChange`, this.reset);
    arg1.eventEmitter.on(`selectedNodePropertyChangeDebounced`, this.measure);
  }
  syncBounds() {
    let manager = this.manager;
    manager.scenegraph.updateLayout();
    this.bounds = g5.calculateCombinedBoundsNew(manager.selectionManager.selectedNodes) ?? void 0;
  }
  setAnchor(arg1) {
    this.anchor = arg1;
    this.emit(`change`);
  }
  scaleSelectionTo(arg1, arg2) {
    let manager = this.manager,
      result = d3(C2t, arg2, 100);
    manager.scenegraph.updateLayout();
    let result2 = n5(manager.selectionManager.selectedNodes, e5.CombineTopLevelFrames, t5.Unordered);
    for (let value of result2) {
      let items = [];
      for (let value2 of value.nodes) b2t(items, value2, v2t.Selected);
      x2t(arg1, items, y2t(S2t(value.bounds, this.anchor), result / this.factor));
    }
    this.factor = result;
    this.syncBounds();
    this.emit(`change`);
  }
  beginDrag() {
    this.manager.scenegraph.updateLayout();
    let result = n5(this.manager.selectionManager.selectedNodes, e5.CombineTopLevelFrames, t5.Unordered);
    this.dragTargets = [];
    for (let value of result)
      for (let value2 of value.nodes) b2t(this.dragTargets, value2, v2t.Selected);
    this.dragStartFactor = this.factor;
  }
  drag(arg1, arg2) {
    x2t(arg1, this.dragTargets, arg2);
    this.factor = this.dragStartFactor * arg2.factor;
    this.emit(`change`);
  }
  endDrag() {
    this.dragTargets = [];
    this.syncBounds();
    this.emit(`change`);
  }
  requestInputFocus() {
    this.inputFocusPending = true;
    this.emit(`focusInput`);
  }
  consumeInputFocus() {
    let inputFocusPending = this.inputFocusPending;
    this.inputFocusPending = false;
    return inputFocusPending;
  }
};
var T2t = 2;
var E2t = 4;
var D2t = 1;
var O2t = class {
  constructor() {
    this.held = false;
    this.dragging = false;
    this.boxActive = false;
    this.startWorldPoint = {
      x: 0,
      y: 0,
    };
    this.endWorldPoint = {
      x: 0,
      y: 0,
    };
  }
  get active() {
    return this.held || this.dragging;
  }
  hold(arg1) {
    this.held = true;
    arg1.stateManager.state.refreshHover?.();
  }
  handlePointerDown(arg1, arg2) {
    if (arg1.button !== 0 || this.dragging || !arg2.input) return;
    arg1.stopPropagation();
    arg1.preventDefault();
    let worldMouse = arg2.input.worldMouse;
    this.dragging = true;
    this.boxActive = false;
    this.startWorldPoint.x = worldMouse.x;
    this.startWorldPoint.y = worldMouse.y;
    this.endWorldPoint.x = worldMouse.x;
    this.endWorldPoint.y = worldMouse.y;
  }
  handlePointerMove(arg1, arg2) {
    if (this.dragging && arg2.input) {
      let worldMouse = arg2.input.worldMouse;
      this.endWorldPoint.x = worldMouse.x;
      this.endWorldPoint.y = worldMouse.y;
      let value = E2t / arg2.camera.zoom;
      e3(worldMouse, this.startWorldPoint) > value * value && (this.boxActive = true);
    }
    this.updateCursor(arg2);
  }
  handlePointerUp(arg1, arg2) {
    if (this.dragging) {
      if ((arg1.stopPropagation(), arg1.preventDefault(), this.boxActive)) {
        let result = a3(
          this.startWorldPoint.x,
          this.startWorldPoint.y,
          this.endWorldPoint.x,
          this.endWorldPoint.y,
        );
        result.inflate(Math.max(0, (D2t - result.width) / 2), Math.max(0, (D2t - result.height) / 2));
        arg2.camera.zoomToBounds(result, 0, {
          animate: true,
          duration: 120,
        });
      } else {
        let value = arg2.input?.modifiers.alt ? arg2.camera.zoom / T2t : arg2.camera.zoom * T2t,
          value2 = arg2.camera.zoom / value,
          bounds = arg2.camera.bounds,
          startWorldPoint = this.startWorldPoint;
        arg2.camera.zoomToBounds(
          Q4.MakeXYWH(
            startWorldPoint.x + (bounds.left - startWorldPoint.x) * value2,
            startWorldPoint.y + (bounds.top - startWorldPoint.y) * value2,
            bounds.width * value2,
            bounds.height * value2,
          ),
          0,
          {
            animate: true,
            duration: 120,
          },
        );
      }
      this.dragging = false;
      this.boxActive = false;
      this.held ? this.updateCursor(arg2) : this.exit(arg2);
    }
  }
  updateCursor(arg1) {
    !this.boxActive && arg1.input?.modifiers.alt
      ? arg1.setCursor(`zoom-out`)
      : arg1.setCursor(`zoom-in`);
  }
  exit(arg1) {
    this.held = false;
    this.dragging = false;
    this.boxActive = false;
    arg1.setCursor(`default`);
    arg1.stateManager.state.refreshHover?.();
  }
  render(arg1, arg2) {
    this.boxActive && srt(arg1, arg2.camera.zoom, this.startWorldPoint, this.endWorldPoint);
  }
};
var k2t = (function (arg1) {
  arg1[(arg1.None = 0)] = `None`;
  arg1[(arg1.Hand = 1)] = `Hand`;
  arg1[(arg1.Zoom = 2)] = `Zoom`;
  return arg1;
})({});
var A2t = class {
  constructor(arg1) {
    this.handState = new f2t();
    this.zoomState = new O2t();
    this.pressTracker = new g2t();
    this.pointerEvent = void 0;
    this.cameraMoved = false;
    this.manager = arg1;
    this.state = new FS(arg1);
    this.scaleTool = new w2t(arg1);
    this.deferredGenerationOutlines = new pnt(arg1);
  }
  destroy() {
    this.deferredGenerationOutlines.destroy();
  }
  get isPresenting() {
    return this.state instanceof RS || this.state instanceof LS;
  }
  navigationPress(arg1) {
    let input = this.manager.input;
    return input == null || !(input.enabled() & d5.Navigation)
      ? 0
      : this.handState.canvasDragging || arg1.button === 1
        ? 1
        : this.zoomState.held || this.zoomState.dragging
          ? 2
          : this.manager.activeTool === `hand` || (input.pressedKeys.has(`Space`) && arg1.button === 0)
            ? 1
            : 0;
  }
  handlePointerDown(arg1) {
    if (!this.manager.input) return;
    let canvasMenu = this.manager.canvasMenu;
    this.dispatchPointerDown(arg1);
    canvasMenu && this.manager.canvasMenu === canvasMenu && this.manager.setCanvasMenu(void 0);
  }
  dispatchPointerDown(arg1) {
    if (!this.manager.input) return;
    this.pointerEvent = arg1;
    this.manager.snapManager.reset();
    this.manager.requestFrame();
    let result = this.navigationPress(arg1);
    switch (result) {
      case 1:
        this.handState.handlePointerDown(arg1, this.manager);
        return;
      case 2:
        this.zoomState.handlePointerDown(arg1, this.manager);
        return;
      case 0:
        break;
      default:
        throw Error(`Unhandled navigation press ${result}`);
    }
    if (
      (this.manager.input.enabled() & d5.Navigation &&
        this.manager.scrollbars.handlePointerDown(arg1) === a7.Consumed) ||
      !(this.manager.input.enabled() & d5.Editing) ||
      this.manager.commentManager.handlePointerDown(arg1) === a7.Consumed
    )
      return;
    let Single = o7.Single;
    arg1.button === 0 ? (Single = this.pressTracker.press(arg1)) : this.pressTracker.reset();
    this.state.onPointerDown(arg1, Single);
  }
  handlePointerMove(arg1) {
    this.manager.input &&
      ((this.pointerEvent = arg1),
      this.manager.input.mouse.pointerDown && this.pressTracker.move(arg1),
      this.manager.snapManager.reset(),
      this.manager.requestFrame(),
      this.manager.scrollbars.dragging
        ? this.manager.scrollbars.handlePointerMove()
        : this.handState.canvasDragging
          ? this.handState.handlePointerMove(arg1, this.manager)
          : this.zoomState.held || this.zoomState.dragging
            ? this.zoomState.handlePointerMove(arg1, this.manager)
            : this.manager.activeTool === `hand` ||
                (this.manager.input.pressedKeys.has(`Space`) && !this.manager.input.mouse.pointerDown)
              ? this.handState.handlePointerMove(arg1, this.manager)
              : this.manager.input.enabled() & d5.Editing &&
                (this.manager.setCursor(PS(this.manager.activeTool) ?? `default`),
                this.state.onPointerMove(arg1)));
  }
  handlePointerLeave() {
    this.pointerEvent = void 0;
    this.manager.setHighlight();
    this.state.onPointerLeave?.();
    this.manager.requestFrame();
  }
  handleCameraChange() {
    this.cameraMoved = true;
  }
  updatePointerAfterCameraMove() {
    if (!this.cameraMoved) return;
    this.cameraMoved = false;
    let pointerEvent = this.pointerEvent;
    pointerEvent == null ||
      this.manager.scrollbars.dragging ||
      this.handState.canvasDragging ||
      this.handlePointerMove(pointerEvent);
  }
  handlePointerUp(arg1) {
    if (
      ((this.pointerEvent = arg1),
      this.pressTracker.release(),
      this.manager.snapManager.reset(),
      this.manager.requestFrame(),
      this.manager.scrollbars.dragging)
    ) {
      this.manager.scrollbars.handlePointerUp();
      return;
    }
    if (this.handState.canvasDragging) {
      this.handState.handlePointerUp(arg1, this.manager);
      return;
    }
    if (this.zoomState.held || this.zoomState.dragging) {
      this.zoomState.handlePointerUp(arg1, this.manager);
      return;
    }
    if (this.manager.activeTool === `hand`) {
      this.handState.handlePointerUp(arg1, this.manager);
      return;
    }
    let input = this.manager.input;
    (input == null || input.enabled() & d5.Editing) && this.state.onPointerUp(arg1);
  }
  handleWindowBlur() {
    this.pointerEvent = void 0;
    this.manager.snapManager.reset();
    this.manager.scrollbars.cancel();
    this.handState.exit(this.manager);
    this.zoomState.exit(this.manager);
    this.state.onWindowBlur?.();
    this.manager.requestFrame();
  }
  handleKeydown(arg1) {
    return this.manager.input
      ? (this.manager.snapManager.reset(),
        this.manager.input.enabled() & d5.Navigation &&
          !this.manager.input.mouse.pointerDown &&
          (arg1.code === `Space` && this.handState.activate(this.manager),
          arg1.code === `KeyZ` && !arg1.metaKey && !arg1.ctrlKey && this.zoomState.hold(this.manager)),
        this.zoomState.held && this.zoomState.updateCursor(this.manager),
        det(arg1) && (this.state.refreshHover?.(), this.manager.requestFrame()),
        this.state.onKeyDown?.(arg1) ?? a7.NotConsumed)
      : a7.NotConsumed;
  }
  handleUndo() {
    this.manager.snapManager.reset();
    return this.state.onUndo?.() ?? a7.NotConsumed;
  }
  handleRedo() {
    this.manager.snapManager.reset();
    return this.state.onRedo?.() ?? a7.NotConsumed;
  }
  handleKeyup(arg1) {
    this.manager.snapManager.reset();
    arg1.code === `Space` &&
      !this.handState.canvasDragging &&
      this.manager.activeTool !== `hand` &&
      this.handState.exit(this.manager);
    arg1.code === `KeyZ`
      ? ((this.zoomState.held = false),
        this.zoomState.dragging ||
          (this.zoomState.exit(this.manager),
          (this.manager.activeTool === `hand` || this.manager.input?.pressedKeys.has(`Space`)) &&
            this.handState.activate(this.manager)))
      : this.zoomState.held && this.zoomState.updateCursor(this.manager);
    det(arg1) && (this.state.refreshHover?.(), this.manager.requestFrame());
    this.state.onKeyUp?.(arg1);
  }
  render(arg1, arg2) {
    let highlightedNode = this.manager.highlightedNode;
    if (highlightedNode && !highlightedNode.destroyed) {
      let zoom = this.manager.camera.zoom;
      if (highlightedNode.hasLayout()) {
        let value = 1 / zoom;
        arg2.save();
        arg2.concat(highlightedNode.getWorldMatrix().toArray(arg1.matrixArrayScratch));
        let paint = new q.Paint();
        paint.setStyle(q.PaintStyle.Stroke);
        paint.setColor(Gb.LIGHT_BLUE);
        paint.setStrokeWidth(value);
        paint.setAntiAlias(true);
        let value2 = 1.5 / zoom,
          result = q.PathEffect.MakeDash([value2, value2]);
        paint.setPathEffect(result);
        for (let value3 of highlightedNode.children) {
          if (
            !value3.layout.affectsLayout() ||
            !this.manager.camera.renderBounds.intersects(value3.getWorldBounds())
          )
            continue;
          let parentSpaceBounds = value3.getParentSpaceBounds(),
            value4 = parentSpaceBounds.minX - value / 2,
            value5 = parentSpaceBounds.minY - value / 2,
            value6 = parentSpaceBounds.maxX + value / 2,
            value7 = parentSpaceBounds.maxY + value / 2;
          arg2.drawLine(value4, value5, value6, value5, paint);
          arg2.drawLine(value6, value5, value6, value7, paint);
          arg2.drawLine(value6, value7, value4, value7, paint);
          arg2.drawLine(value4, value7, value4, value5, paint);
        }
        paint.delete();
        result.delete();
        arg2.restore();
      }
      arg1.renderNodeOutline(highlightedNode, 2 / zoom);
    }
    this.state.render(arg1, arg2);
    this.zoomState.render(arg2, this.manager);
    this.deferredGenerationOutlines.render(arg2);
  }
  transitionTo(arg1) {
    this.state !== arg1 &&
      (this.state.onExit(),
      (this.state = arg1),
      this.manager.updateCameraInsets(),
      this.state.onEnter(),
      this.manager.eventEmitter.emit(`stateChange`),
      this.manager.requestFrame());
  }
  presentBrowsers(arg1) {
    let browserManager = this.manager.browserManager;
    browserManager &&
      arg1.length > 0 &&
      !(this.state instanceof LS) &&
      this.transitionTo(new LS(this.manager, browserManager, arg1));
  }
  onToolChange(arg1, arg2) {
    this.manager.snapManager.reset();
    arg2 === `hand`
      ? this.handState.activate(this.manager)
      : arg1 === `hand` && !this.handState.canvasDragging && this.handState.exit(this.manager);
    this.state.onToolChange?.(arg1, arg2);
    arg2 === `comment` && !(this.state instanceof Yyt) && this.transitionTo(new Yyt(this.manager));
  }
};
var j2t = class {
  constructor(arg1, arg2) {
    this.manager = arg1;
    this.sendAPIStreamRequest = arg2;
    this.nextId = 0;
    this.pendingRequests = new Map();
  }
  generateSvg(arg1, arg2, arg3) {
    return this.start(
      [
        {
          frames: arg1,
          deferredRequest: {
            operation: q4.GenerateSvg,
            prompt: arg2,
          },
        },
      ],
      {
        prompt: arg2,
        svgGeneratorProvider: this.manager.config.data.svgGeneratorProvider,
      },
      arg3,
    );
  }
  generateIcons(arg1, arg2, arg3) {
    return this.start(
      arg1.map((item) => ({
        frames: item.frames,
        deferredRequest: {
          operation: q4.GenerateIcon,
          prompt: item.subject,
          style: arg2,
        },
      })),
      {
        type: `icon-set`,
        style: arg2,
        subjects: arg1.map((item) => item.subject),
      },
      arg3,
    );
  }
  start(arg1, arg2, arg3) {
    for (let value4 of arg1)
      for (let value5 of value4.frames)
        if (value5.type !== `frame`)
          throw Error(
            `Cannot generate svg image in parent that's not a frame. Parent node: '${b5(value5.id)}'.`,
          );
    let value = this.nextId++,
      value2 = new AbortController(),
      value3 = new Promise((arg12) =>
        queueMicrotask(async () => {
          await this._generateSvg(arg1, arg2, value2.signal);
          this.pendingRequests.delete(value);
          arg12();
        }),
      );
    this.pendingRequests.set(value, {
      task: value3,
      agentId: arg3,
      abort: value2,
    });
    return value3;
  }
  stopGenerationsForAgent(arg1) {
    for (let value of this.pendingRequests.values()) value.agentId === arg1 && value.abort.abort();
  }
  async waitForPendingImages() {
    await Promise.all(Array.from(this.pendingRequests.values(), (arg1) => arg1.task));
  }
  async _generateSvg(arg1, arg2, arg3) {
    let result = arg1.map((item) => item.frames.map((item2) => Rbt(this.manager, item2))),
      value = new Set(),
      value2 = false;
    try {
      let result3 = this.sendAPIStreamRequest(
        `POST`,
        `generate-svg`,
        {
          ...arg2,
          organizationId: await this.manager.getCurrentOrganizationId(),
        },
        arg3,
      );
      for await (let value3 of result3) {
        if (arg3.aborted) break;
        let result4 = JSON.parse(value3.data);
        switch (result4.type) {
          case `draft`:
          case `content`: {
            let value4 = result4.index ?? 0;
            if (result4.type === `content` && value.has(value4)) break;
            result4.type === `draft` && value.add(value4);
            let value5 = result[value4] ?? [];
            for (let value6 of value5) value6.write(result4.svg);
            break;
          }
          case `error`:
            throw Error(result4.message);
        }
      }
    } catch (error) {
      x5(error)
        ? (this.manager.eventEmitter.emit(`imageGenerationLimitReached`, S5(error)), (value2 = true))
        : arg3.aborted || v2(error);
    }
    for (let value3 of result) for (let value4 of value3) value4.end();
    let result2 = this.manager.scenegraph.beginUpdate();
    if (result2 != null) {
      for (let value3 of arg1) {
        for (let value4 of value3.frames)
          result2.update(value4, {
            placeholder: false,
          });
        if (value2) Ub(result2, value3.frames, value3.deferredRequest);
        else for (let value4 of value3.frames) bKe(result2, value4, jBe.Children);
      }
      this.manager.scenegraph.commitBlock(result2, {
        undo: false,
      });
    }
  }
};

export { A2t, C2t, Hyt, Pyt, Ryt, Xyt, cw, definePropertySelector, iw, j2t, k2t, ow, qyt, rw, sw, wyt };
