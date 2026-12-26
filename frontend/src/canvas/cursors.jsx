import { ownEngineEnabled } from "../app/engine-mode.js";
const ownScene = require("../../../engine/own/scene.mjs");
import {
  C,
  D,
  G1t,
  Gx,
  H6,
  K1t,
  T6,
  m6,
  LS,
  Logger,
  M,
  O3,
  Ow,
  Q4,
  RS,
  S,
  T,
  Te,
  VC,
  Wx,
  XIe,
  YIe,
  Zx,
  __vite__mapDeps,
  b,
  cursorColor,
  cursorPath,
  d3,
  hvt,
  mx,
  q,
  s4,
  t6,
  u3,
  u6,
  v2,
  w,
  w6,
  we,
  z6,
} from "../runtime.js";

var agentCursorLogger = new Logger(`pencil-editor:agent-cursor`);
var Y1t = Q4.MakeXYWH(0, 0, 24, 24);
var X1t = 1e3;
var Z1t = u6(cursorColor);
var Q1t = [Z1t[0], Z1t[1], Z1t[2]];
var $1t = `AI Pen`;
var e0t = 120;
var t0t = 480;
var n0t = 2;
var r0t = 4;
var i0t = 500;
var a0t = 2;
var o0t = 160;
var s0t = 0.08;
var c0t = 260;
var EC = (function (arg1) {
  arg1[(arg1.Read = 0)] = `Read`;
  arg1[(arg1.Create = 1)] = `Create`;
  arg1[(arg1.Update = 2)] = `Update`;
  return arg1;
})({});
var AgentCursorManager = class {
  constructor(arg1) {
    this.sceneManager = arg1;
    this.cursors = new Map();
    this.wakeTime = 0;
    this.onWake = () => {
      this.wakeTimer = void 0;
      this.wakeTime = 0;
      this.sceneManager.requestFrame();
    };
  }
  update() {
    if (!this.cursors.size) return;
    let currentTime = this.sceneManager.currentTime;
    if (this.sceneManager.config.data.agentCursorSize === `hidden`) {
      for (let value3 of this.cursors.values()) this.flushGestures(value3, currentTime);
      return;
    }
    let deltaTime = this.sceneManager.deltaTime,
      animationsAndEffectsEnabled = this.sceneManager.config.data.animationsAndEffectsEnabled,
      value,
      value2 = 1 / 0;
    for (let [value3, value4] of this.cursors) {
      let result = this.isAgentRunning(value3);
      value4.motion.isRetired(currentTime, result)
        ? ((value ||= []), value.push(value3))
        : this.getViewParams(value3, value4)
          ? (this.stepGesture(value4, currentTime),
            value4.motion.advance(
              deltaTime,
              result && animationsAndEffectsEnabled,
              currentTime,
              this.zoomOf(value4.page),
            ),
            value4.gesture != null ||
            value4.nextGesture != null ||
            value4.motion.needsFrame(currentTime, result)
              ? this.sceneManager.requestFrame()
              : (value2 = Math.min(value2, value4.motion.nextWakeTime(result))))
          : this.flushGestures(value4, currentTime);
    }
    if (value) for (let value3 of value) this.removeCursor(value3);
    value2 !== 1 / 0 &&
      value2 > currentTime &&
      value2 !== this.wakeTime &&
      (clearTimeout(this.wakeTimer),
      (this.wakeTime = value2),
      (this.wakeTimer = setTimeout(this.onWake, value2 - currentTime)));
  }
  render(arg1, arg2, arg3) {
    if (!this.cursors.size || this.sceneManager.config.data.agentCursorSize === `hidden`) return;
    let currentTime = this.sceneManager.currentTime,
      animationsAndEffectsEnabled = this.sceneManager.config.data.animationsAndEffectsEnabled,
      activePage = this.sceneManager.activePage;
    for (let [value, value2] of this.cursors) {
      if (value2.page != null && value2.page !== activePage) continue;
      let viewParams = this.getViewParams(value, value2);
      if (!viewParams) continue;
      viewParams.key !== value2.view?.key &&
        (this.destroyView(value2), (value2.view = this.createView(arg1, viewParams)));
      let view = value2.view;
      arg2.save();
      let pixelRatio = this.sceneManager.camera.pixelRatio,
        result = this.sceneManager.camera.toScreen(value2.motion.x, value2.motion.y);
      arg2.translate(
        Math.round(result.x * pixelRatio) / pixelRatio,
        Math.round(result.y * pixelRatio) / pixelRatio,
      );
      let value3 = view.label.x * pixelRatio,
        value4 = view.label.y * pixelRatio,
        value5 = (Math.round(value3) - value3) / pixelRatio,
        value6 = (Math.round(value4) - value4) / pixelRatio,
        result2 = value2.motion.opacity(currentTime, this.isAgentRunning(value));
      arg2.translate(value5, value6);
      view.label.props.opacity = result2;
      view.label.render(arg1, arg2, arg3);
      arg2.translate(-value5, -value6);
      let gesture = value2.gesture;
      if (animationsAndEffectsEnabled && gesture != null && gesture.phase === 2) {
        let result3 = d3(0, (currentTime - gesture.phaseTime) / o0t, 1),
          value7 = 1 - s0t * Math.sin(result3 * Math.PI);
        arg2.scale(value7, value7);
      }
      view.arrow.props.opacity = result2;
      view.arrow.render(arg1, arg2, arg3);
      arg2.restore();
    }
  }
  queueGesture(arg1, arg2, arg3, arg4) {
    if (mx || this.sceneManager.config.data.agentCursorSize === `hidden`) return false;
    let page = arg3.page;
    if (page == null || this.sceneManager.stateManager.isPresenting) return false;
    let orCreate = this.getOrCreate(arg1);
    if (!orCreate) return false;
    let result = performance.now();
    orCreate.motion.lastActivityTime = result;
    let result2 = this.zoomOf(page),
      result3 = DC(arg3),
      gesture = orCreate.gesture,
      nextGesture = orCreate.nextGesture;
    gesture != null &&
    nextGesture == null &&
    gesture.page === page &&
    (gesture.phase === 0 || gesture.phase === 1) &&
    f0t(gesture.area, result3, result2)
      ? d0t(gesture, arg2, result3, arg4)
      : nextGesture != null && nextGesture.page === page && f0t(nextGesture.area, result3, result2)
        ? (d0t(nextGesture, arg2, result3, arg4), (nextGesture.node = arg3))
        : (nextGesture != null &&
            this.sceneManager.skiaRenderer.startFlashes(nextGesture.flashes, result),
          (orCreate.nextGesture = {
            action: arg2,
            node: arg3,
            page,
            area: result3,
            flashes: arg4,
            phase: 0,
            phaseTime: result,
            aim: void 0,
            corrections: 0,
            arrivedAt: void 0,
          }));
    this.sceneManager.requestFrame();
    return true;
  }
  moveToPoint(arg1, arg2, arg3, arg4, arg5) {
    let orCreate = this.getOrCreate(arg1);
    orCreate &&
      ((orCreate.page = arg2),
      orCreate.motion.activate(arg3, arg4, arg5, this.sceneManager.camera.zoom),
      this.sceneManager.requestFrame());
  }
  pagesCleared() {
    let result = performance.now();
    for (let value of this.cursors.values()) (this.flushGestures(value, result), (value.page = void 0));
  }
  createPenCursor() {
    let text = `cursor:${crypto.randomUUID()}`;
    this.cursors.set(text, {
      motion: new Te(performance.now(), we.Trace),
      page: void 0,
      glyph: 1,
      gesture: void 0,
      nextGesture: void 0,
    });
    return text;
  }
  poke(arg1, arg2) {
    if (mx) return;
    let orCreate = this.getOrCreate(arg1, arg2);
    if (!orCreate) return;
    let result = performance.now();
    if (!orCreate.motion.isFadedOut(result)) {
      orCreate.motion.lastActivityTime = result;
      return;
    }
    let { targetX, targetY } = orCreate.motion;
    if (orCreate.motion.appearTime == null) {
      let camera = this.sceneManager.camera,
        handleAction = () => (Math.random() - 0.5) * X1t;
      targetX = camera.centerX + handleAction();
      targetY = camera.centerY + handleAction();
    }
    orCreate.motion.activate(targetX, targetY, result, this.sceneManager.camera.zoom);
    this.sceneManager.requestFrame();
  }
  markEnd(arg1) {
    let result = this.cursors.get(arg1);
    result && ((result.motion.lastActivityTime = performance.now()), this.sceneManager.requestFrame());
  }
  isAgentRunning(arg1) {
    return this.sceneManager.chatManager?.conversations.get(arg1)?.isRunning ?? false;
  }
  destroy() {
    clearTimeout(this.wakeTimer);
    this.wakeTimer = void 0;
    let result = performance.now();
    for (let value of this.cursors.values())
      (this.flushGestures(value, result), this.destroyView(value));
    this.cursors.clear();
  }
  removeCursor(arg1) {
    let result = this.cursors.get(arg1);
    result &&
      (this.flushGestures(result, performance.now()),
      this.destroyView(result),
      this.cursors.delete(arg1),
      this.sceneManager.requestFrame());
  }
  stepGesture(arg1, arg2) {
    arg1.gesture ?? ((arg1.gesture = arg1.nextGesture), (arg1.nextGesture = void 0));
    let gesture = arg1.gesture;
    if (gesture == null) return;
    let motion = arg1.motion;
    switch (gesture.phase) {
      case 0: {
        if (gesture.node.destroyed) {
          this.sceneManager.skiaRenderer.startFlashes(gesture.flashes, arg2);
          arg1.gesture = void 0;
          break;
        }
        let result = this.zoomOf(gesture.page),
          result2 = u0t(gesture.node),
          result3 = DC(result2),
          result4 = Te.pickTarget(result3, result);
        gesture.aim = {
          leaf: result2,
          u: result3.width > 0 ? (result4.x - result3.x) / result3.width : 0.5,
          v: result3.height > 0 ? (result4.y - result3.y) / result3.height : 0.5,
        };
        motion.activate(result4.x, result4.y, arg2, result);
        arg1.page != null && arg1.page !== gesture.page && motion.settle();
        arg1.page = gesture.page;
        gesture.phase = 1;
        gesture.phaseTime = arg2;
        break;
      }
      case 1: {
        if (motion.isGliding()) break;
        gesture.arrivedAt ??= arg2;
        let result = this.zoomOf(gesture.page),
          aim = gesture.aim;
        if (aim != null && (aim.leaf.destroyed || m0t(DC(aim.leaf), result))) {
          let result2 = u0t(gesture.node),
            result3 = DC(result2);
          if (!m0t(result3, result)) {
            let result4 = Te.pickTarget(result3, result);
            aim = {
              leaf: result2,
              u: (result4.x - result3.x) / result3.width,
              v: (result4.y - result3.y) / result3.height,
            };
            gesture.aim = aim;
            gesture.corrections = 0;
          } else if (arg2 - gesture.arrivedAt < i0t) break;
        }
        if (aim != null && !aim.leaf.destroyed && gesture.corrections < n0t) {
          let result2 = DC(aim.leaf),
            value = result2.x + aim.u * result2.width,
            value2 = result2.y + aim.v * result2.height;
          if (Math.hypot(value - motion.targetX, value2 - motion.targetY) * result > r0t) {
            gesture.corrections++;
            motion.activate(value, value2, arg2, result);
            break;
          }
        }
        switch ((this.sceneManager.skiaRenderer.startFlashes(gesture.flashes, arg2), gesture.action)) {
          case 0:
            gesture.phase = 3;
            break;
          case 1:
          case 2:
            gesture.phase = 2;
        }
        gesture.phaseTime = arg2;
        break;
      }
      case 2:
        arg2 - gesture.phaseTime >= o0t && ((gesture.phase = 3), (gesture.phaseTime = arg2));
        break;
      case 3:
        (arg1.nextGesture != null || arg2 - gesture.phaseTime >= c0t) && (arg1.gesture = void 0);
    }
  }
  zoomOf(arg1) {
    let value = arg1 == null ? void 0 : this.sceneManager.cameraOf(arg1);
    return value == null ? this.sceneManager.camera.zoom : value.zoom;
  }
  flushGestures(arg1, arg2) {
    arg1.gesture != null &&
      (this.sceneManager.skiaRenderer.startFlashes(arg1.gesture.flashes, arg2), (arg1.gesture = void 0));
    arg1.nextGesture != null &&
      (this.sceneManager.skiaRenderer.startFlashes(arg1.nextGesture.flashes, arg2),
      (arg1.nextGesture = void 0));
  }
  getOrCreate(arg1, arg2) {
    let result = this.cursors.get(arg1);
    if (result) return (arg2 && (result.params = arg2), result);
    if (!arg2 && !K1t(this.sceneManager, arg1)) return;
    let options = {
      motion: new Te(performance.now(), we.Glide),
      page: void 0,
      glyph: 0,
      params: arg2,
      gesture: void 0,
      nextGesture: void 0,
    };
    this.cursors.set(arg1, options);
    return options;
  }
  getViewParams(arg1, arg2) {
    let value;
    switch (arg2.glyph) {
      case 0:
        value = arg2.params ?? K1t(this.sceneManager, arg1);
        break;
      case 1:
        value = {
          color: Q1t,
          label: $1t,
          size: this.sceneManager.config.data.agentCursorSize,
        };
    }
    if (value)
      return {
        color: value.color,
        label: value.label,
        detail: value.detail,
        size: value.size,
        glyph: arg2.glyph,
        key: `${arg2.glyph}|${value.label}|${value.detail ?? ``}|${t6([...value.color, 1])}|${value.size}`,
      };
  }
  destroyView(arg1) {
    arg1.view?.arrow.destroy();
    arg1.view?.label.destroy();
    arg1.view = void 0;
  }
  createView(arg1, arg2) {
    let result = M(G1t[arg2.size === `hidden` ? `small` : arg2.size]),
      result2 = D(t6([...arg2.color, 1])),
      value,
      value2,
      value3;
    switch (arg2.glyph) {
      case 0:
        ((value = cursorPath), (value2 = result.labelOffsetX), (value3 = result.labelOffsetY));
        break;
      case 1:
        ((value = b), (value2 = (22 * result.size) / 24), (value3 = value2));
        break;
      default: {
        let glyph = arg2.glyph;
        agentCursorLogger.error(`Unhandled agent cursor glyph: ${glyph}`);
        value = cursorPath;
        value2 = result.labelOffsetX;
        value3 = result.labelOffsetY;
        break;
      }
    }
    let value4 = new Wx({
      x: value2 - result.tipOffsetX,
      y: value3 - result.tipOffsetY,
      layout: z6.Horizontal,
      alignItems: H6.Center,
      childSpacing: result.labelGap,
      padding: result.labelPadding,
      cornerRadius: 1e3,
      backgroundColor: result2,
      shadow: {
        offsetY: result.shadowOffset,
        color: w,
        blur: result.shadowBlur,
      },
      children: [
        new Gx(arg1, {
          renderAsPath: false,
          fontSize: result.fontSize,
          fontFamily: T,
          fontWeight: `600`,
          content: arg2.label,
          color: S,
        }),
        arg2.detail
          ? new Gx(arg1, {
              renderAsPath: false,
              fontSize: result.fontSize,
              fontFamily: T,
              fontWeight: `500`,
              content: arg2.detail,
              color: S,
            })
          : void 0,
      ],
    });
    value4.performLayout();
    let value5 = new Wx({
      layout: z6.None,
      x: -result.tipOffsetX,
      y: -result.tipOffsetY,
      children: [
        new Zx({
          width: result.size,
          height: result.size,
          path: value,
          pathBounds: Y1t,
          outlineColor: C,
          outlineWidth: result.outlineWidth * 2,
          shadow: {
            offsetY: result.shadowOffset,
            color: w,
            blur: result.shadowBlur,
          },
        }),
        new Zx({
          width: result.size,
          height: result.size,
          path: value,
          pathBounds: Y1t,
          backgroundColor: result2,
        }),
      ],
    });
    value5.performLayout();
    return {
      arrow: value5,
      label: value4,
      key: arg2.key,
    };
  }
};
function u0t(arg1) {
  let value = arg1;
  for (;;) {
    let value2 = value.getWorldBounds().width * value.getWorldBounds().height,
      value3,
      value4;
    for (let value5 of value.children) {
      let worldBounds = value5.getWorldBounds();
      if (
        !(
          value5.destroyed ||
          !value5.properties.resolved.enabled ||
          worldBounds.width <= 1 ||
          worldBounds.height <= 1
        )
      ) {
        if (worldBounds.width * worldBounds.height >= value2 * 0.9) value4 ??= value5;
        else {
          value3 = value5;
          break;
        }
      }
    }
    if (((value3 ??= value4), value3 == null)) return value;
    value = value3;
  }
}

function d0t(arg1, arg2, arg3, arg4) {
  arg1.action = arg2;
  arg1.area = p0t(arg1.area, arg3);
  for (let value of arg4) {
    let value2 = false;
    for (let value3 of arg1.flashes)
      if (value3.node === value.node) {
        value2 = true;
        break;
      }
    value2 ? (value.startTime = -1 / 0) : arg1.flashes.push(value);
  }
}

function f0t(arg1, arg2, arg3) {
  let value = e0t / arg3;
  if (
    !(
      arg2.x - value <= arg1.x + arg1.width &&
      arg2.x + arg2.width + value >= arg1.x &&
      arg2.y - value <= arg1.y + arg1.height &&
      arg2.y + arg2.height + value >= arg1.y
    )
  )
    return false;
  let result = p0t(arg1, arg2),
    value2 = t0t / arg3;
  return result.width <= value2 && result.height <= value2;
}

function p0t(arg1, arg2) {
  let result = Math.min(arg1.x, arg2.x),
    result2 = Math.min(arg1.y, arg2.y);
  return {
    x: result,
    y: result2,
    width: Math.max(arg1.x + arg1.width, arg2.x + arg2.width) - result,
    height: Math.max(arg1.y + arg1.height, arg2.y + arg2.height) - result2,
  };
}

function DC(arg1) {
  let number = 0,
    number2 = 0;
  for (let value = arg1; value != null; value = value.parent) {
    let [value2, value3] = value.visualOffset,
      value4 = value.parent?.getWorldMatrix();
    value4 == null
      ? ((number += value2), (number2 += value3))
      : ((number += value4.a * value2 + value4.c * value3),
        (number2 += value4.b * value2 + value4.d * value3));
  }
  let worldBounds = arg1.getWorldBounds();
  return {
    x: worldBounds.x - number,
    y: worldBounds.y - number2,
    width: worldBounds.width,
    height: worldBounds.height,
  };
}

function m0t(arg1, arg2) {
  return arg1.width * arg2 < a0t || arg1.height * arg2 < a0t;
}

var h0t = class {
  constructor(arg1) {
    this.generation = 0;
    this.changedNodes = [];
    this.detachedParents = [];
    this.detachedBounds = [];
    this.damageRects = [];
    this.damageRectReaders = [];
    this.damageRectCount = 0;
    this.outputRects = [];
    this.readbackNodes = [];
    this.readbackBounds = [];
    this.readbackRepaintedLocally = [];
    this.measuredBounds = new Q4();
    this.sceneManager = arg1;
  }
  addChangedNode(arg1) {
    if (arg1.isPage) return;
    let value = this.generation + 1;
    arg1.changedGeneration !== value && ((arg1.changedGeneration = value), this.changedNodes.push(arg1));
    this.sceneManager.requestFrame();
  }
  addDetachedNode(arg1, arg2) {
    let paintedBoundsInParent = arg1.paintedBoundsInParent;
    if (!paintedBoundsInParent.isEmpty() && arg2.page != null) {
      let value = this.detachedParents.length,
        value2 = this.detachedBounds[value];
      value2 ?? ((value2 = new Q4()), this.detachedBounds.push(value2));
      value2.copyFrom(paintedBoundsInParent);
      value2.transform(arg2.getWorldMatrix());
      this.detachedParents.push(arg2);
      this.sceneManager.requestFrame();
    }
    paintedBoundsInParent.reset();
  }
  clear() {
    this.generation += 1;
    this.changedNodes.length = 0;
    this.detachedParents.length = 0;
  }
  takeDamage() {
    this.generation += 1;
    this.damageRectCount = 0;
    this.damageRectReaders.length = 0;
    for (let number = 0; number < this.detachedParents.length; number++) {
      let value = this.detachedParents[number],
        result = this.allocateDamageRect();
      result.copyFrom(this.detachedBounds[number]);
      this.propagateDamage(result, value);
      this.sceneManager.isOnActivePage(value) || result.reset();
    }
    let changedNodes = this.changedNodes;
    this.bulkDamage = changedNodes.length > 128;
    if (this.bulkDamage) {
      this.bulkDamageRects ??= new Map();
      this.bulkDamageRects.clear();
    }
    for (let value of changedNodes) this.damageChangedNode(value);
    if (this.bulkDamage) {
      this.bulkDamage = false;
      for (let [parent, rect] of this.bulkDamageRects) {
        if (rect.isEmpty()) continue;
        let result = this.allocateDamageRect();
        result.copyFrom(rect);
        result.transform(parent.getWorldMatrix());
        this.propagateDamage(result, parent);
        this.sceneManager.isOnActivePage(parent) || result.reset();
      }
      this.bulkDamageRects.clear();
    }
    {
      let measuredBounds = this.measuredBounds,
        visitedParents = (this.visitedParents ??= new Set());
      visitedParents.clear();
      for (let value of changedNodes)
        if (!value.destroyed)
          for (let parent = value.parent; parent != null && !parent.isPage; parent = parent.parent) {
            if (visitedParents.has(parent)) break;
            visitedParents.add(parent);
            g0t(parent, measuredBounds);
            if (measuredBounds.equals(parent.paintedBoundsInParent)) break;
            parent.paintedBoundsInParent.copyFrom(measuredBounds);
          }
      visitedParents.clear();
    }
    if (this.damageRectCount > 0) {
      let activePage = this.sceneManager.activePage;
      this.readbackNodes.length = 0;
      for (let value of activePage.nodesReadingBackdrop) this.collectReadbackNode(value);
      for (let value of activePage.nodesWithFilteringShaders)
        activePage.nodesReadingBackdrop.has(value) || this.collectReadbackNode(value);
      let readbackNodes = this.readbackNodes,
        readbackBounds = this.readbackBounds,
        readbackRepaintedLocally = this.readbackRepaintedLocally,
        number = 0;
      for (; number < this.damageRectCount && readbackNodes.length > 0; ) {
        let damageRectCount = this.damageRectCount;
        for (let number2 = 0; number2 < readbackNodes.length; number2++) {
          let value = readbackNodes[number2],
            value2 = readbackBounds[number2],
            value3 = false,
            value4 = false;
          for (let value5 = number; value5 < damageRectCount && !value3; value5++) {
            let value6 = this.damageRects[value5];
            this.damageRectReaders[value5] !== value &&
              value6.intersects(value2) &&
              (readbackRepaintedLocally[number2] ||
              value.changedGeneration === this.generation ||
              !this.addReadbackDamage(value, value6)
                ? (value3 = true)
                : (value4 = true));
          }
          if ((value4 && (readbackRepaintedLocally[number2] = true), value3)) {
            value.readbackChanged();
            value.changedGeneration !== this.generation &&
              ((value.changedGeneration = this.generation),
              this.changedNodes.push(value),
              this.damageChangedNode(value));
            let value5 = readbackNodes.length - 1;
            readbackNodes[number2] = readbackNodes[value5];
            readbackBounds[number2] = readbackBounds[value5];
            readbackBounds[value5] = value2;
            readbackRepaintedLocally[number2] = readbackRepaintedLocally[value5];
            readbackNodes.length = value5;
            --number2;
          }
        }
        number = damageRectCount;
      }
    }
    let outputRects = this.outputRects;
    outputRects.length = 0;
    for (let number = 0; number < this.damageRectCount; number++) {
      let value = this.damageRects[number];
      value.isEmpty() || outputRects.push(value);
    }
    this.changedNodes.length = 0;
    this.detachedParents.length = 0;
    this.readbackNodes.length = 0;
    this.damageRectReaders.length = 0;
    return outputRects;
  }
  damageChangedNode(arg1) {
    let parent = arg1.parent;
    if (parent == null || arg1.destroyed) arg1.paintedBoundsInParent.reset();
    else {
      let measuredBounds = this.measuredBounds;
      g0t(arg1, measuredBounds);
      let value = null;
      for (let value2 = parent; value2 != null && value == null; value2 = value2.parent)
        value2.changedGeneration === this.generation && (value = value2);
      if (value == null)
        (this.addDamageInParent(arg1.paintedBoundsInParent, parent),
          measuredBounds.equals(arg1.paintedBoundsInParent) ||
            this.addDamageInParent(measuredBounds, parent));
      else
        for (
          let value2 = parent;
          value2 != null && ((value2.descendantsChangedGeneration = this.generation), value2 !== value);
          value2 = value2.parent
        );
      arg1.paintedBoundsInParent.copyFrom(measuredBounds);
    }
  }
  addReadbackDamage(arg1, arg2) {
    let result = this.allocateDamageRect();
    if ((result.copyFrom(arg2), !arg1.readbackDamage(result))) return (--this.damageRectCount, false);
    result.clip(arg1.getVisualWorldBounds());
    let parent = arg1.parent;
    return parent == null || result.isEmpty()
      ? (--this.damageRectCount, true)
      : ((this.damageRectReaders[this.damageRectCount - 1] = arg1),
        this.propagateDamage(result, parent),
        true);
  }
  addDamageInParent(arg1, arg2) {
    if (arg1.isEmpty()) return;
    if (this.bulkDamage) {
      let map = this.bulkDamageRects,
        rect = map.get(arg2);
      if (rect == null) {
        rect = new Q4();
        rect.copyFrom(arg1);
        map.set(arg2, rect);
      } else rect.unionBounds(arg1);
      return;
    }
    let result = this.allocateDamageRect();
    result.copyFrom(arg1);
    result.transform(arg2.getWorldMatrix());
    this.propagateDamage(result, arg2);
    this.sceneManager.isOnActivePage(arg2) || result.reset();
  }
  propagateDamage(arg1, arg2) {
    for (let value = arg2; value != null && !value.isPage; value = value.parent) {
      if (!value.isPainted()) {
        arg1.reset();
        return;
      }
      value.clipsChildren() && arg1.clip(value.getWorldBounds());
      value.descendantsChangedGeneration = this.generation;
      let result = value.childDamageOutset(arg1);
      if (result === 1 / 0) {
        let parent = value.parent;
        value.wholeDamagedGeneration === this.generation || parent == null
          ? arg1.reset()
          : ((value.wholeDamagedGeneration = this.generation),
            g0t(value, arg1),
            arg1.unionBounds(value.paintedBoundsInParent),
            arg1.isEmpty() || arg1.transform(parent.getWorldMatrix()));
      } else result > 0 && arg1.inflate(result);
      if (arg1.isEmpty()) {
        arg1.reset();
        return;
      }
    }
  }
  collectReadbackNode(arg1) {
    if (!arg1.isPainted()) return;
    let value = this.readbackBounds[this.readbackNodes.length];
    value ?? ((value = new Q4()), this.readbackBounds.push(value));
    arg1.readbackBounds(value) &&
      ((this.readbackRepaintedLocally[this.readbackNodes.length] = false),
      this.readbackNodes.push(arg1));
  }
  allocateDamageRect() {
    let value = this.damageRects[this.damageRectCount];
    value ?? ((value = new Q4()), this.damageRects.push(value));
    this.damageRectReaders[this.damageRectCount] = void 0;
    this.damageRectCount += 1;
    return value;
  }
};
function g0t(arg1, arg2) {
  arg1.isPainted()
    ? (arg2.copyFrom(arg1.getVisualLocalBounds()), arg2.transform(arg1.getLocalMatrix()))
    : arg2.reset();
}

var _0t = 4096;
var v0t = 1.1;
var y0t = 64;
var OC = (function (arg1) {
  arg1[(arg1.Displayed = 0)] = `Displayed`;
  arg1[(arg1.Latest = 1)] = `Latest`;
  return arg1;
})({});
var kC = (function (arg1) {
  arg1[(arg1.Free = 0)] = `Free`;
  arg1[(arg1.Detached = 1)] = `Detached`;
  arg1[(arg1.Paused = 2)] = `Paused`;
  arg1[(arg1.Shown = 3)] = `Shown`;
  arg1[(arg1.Leaving = 4)] = `Leaving`;
  arg1[(arg1.Entering = 5)] = `Entering`;
  return arg1;
})({});
var b0t = class {
  constructor() {
    this.tileX = 0;
    this.tileY = 0;
    this.renderZoom = 0;
    this.level = void 0;
    this.scope = 0;
    this.state = 0;
    this.outdated = false;
    this.lastUsedFrame = 0;
    this.drawnComposite = 0;
    this.atlas = void 0;
    this.slotIndex = -1;
    this.hashNext = void 0;
    this.drawnNext = void 0;
    this.lruPrev = void 0;
    this.lruNext = void 0;
    this.touchedPrev = void 0;
    this.touchedNext = void 0;
    this.worldBounds = new Q4();
    this.assetConsumer = new XIe(s4.Tile, this.worldBounds);
  }
};
var x0t = class {
  constructor() {
    this.zoom = 0;
    this.worldSize = 0;
    this.count = 0;
    this.tileHashTable = Array(y0t);
    this.mask = 63;
    this.next = void 0;
    this.prev = void 0;
  }
};
function AC(arg1, arg2) {
  return 256 / (arg1 * arg2);
}

function S0t(arg1, arg2) {
  let result = Math.log2(arg1 / arg2);
  return result === Math.round(result);
}

function C0t(arg1, arg2) {
  return (Math.imul(arg1, 73856093) ^ Math.imul(arg2, 19349663)) >>> 0;
}

var w0t = class {
  constructor(arg1, arg2) {
    this.image = void 0;
    this.imageShader = void 0;
    let value = arg2 * 256,
      result = q.MakeRenderTarget(
        arg1,
        {
          width: value,
          height: value,
        },
        0,
      );
    if (result == null) throw Error(`TileAtlas: unable to create atlas surface`);
    this.surface = result;
    this.canvas = result.getCanvas();
    this.canvas.clear([0, 0, 0, 0]);
    this.size = value;
    this.tilesPerRow = arg2;
    this.slotCount = arg2 * arg2;
    this.freeSlots = Array(this.slotCount);
    for (let number = 0; number < this.slotCount; number++)
      this.freeSlots[number] = this.slotCount - 1 - number;
  }
  freeSlotCount() {
    return this.freeSlots.length;
  }
  allocateSlot() {
    return this.freeSlots.pop();
  }
  releaseSlot(arg1) {
    this.freeSlots.push(arg1);
  }
  slotX(arg1) {
    return (arg1 % this.tilesPerRow) * 256;
  }
  slotY(arg1) {
    return Math.floor(arg1 / this.tilesPerRow) * 256;
  }
  get usedSlotCount() {
    return this.slotCount - this.freeSlots.length;
  }
  snapshot() {
    this.image ??= this.surface.makeImageSnapshot();
    return this.image;
  }
  shader() {
    this.imageShader ??= this.snapshot().makeShaderOptions(
      q.TileMode.Clamp,
      q.TileMode.Clamp,
      q.FilterMode.Linear,
      q.MipmapMode.None,
    );
    return this.imageShader;
  }
  releaseSnapshot() {
    this.imageShader != null && (this.imageShader.delete(), (this.imageShader = void 0));
    this.image != null && (this.image.delete(), (this.image = void 0));
  }
  destroy() {
    this.releaseSnapshot();
    this.surface.delete();
  }
};
var T0t = class {
  constructor(arg1, arg2, arg3) {
    let result = q.MakeRenderTarget(
      arg1,
      {
        width: arg3,
        height: arg3,
      },
      arg2,
    );
    if (result == null) throw Error(`TileSurface: unable to create the render target`);
    this.surface = result;
    this.canvas = result.getCanvas();
    this.size = arg3;
  }
  destroy() {
    this.surface.delete();
  }
};
var E0t = class {
  constructor() {
    this.coords = [];
  }
  collect(arg1, arg2, arg3) {
    let result = AC(arg2, arg3),
      result2 = jC(arg1.minX, result),
      result3 = MC(arg1.maxX, result),
      result4 = jC(arg1.minY, result),
      result5 = MC(arg1.maxY, result),
      result6 = Math.max(
        result2,
        Math.min(result3, Math.floor(((arg1.minX + arg1.maxX) * 0.5) / result)),
      ),
      result7 = Math.max(
        result4,
        Math.min(result5, Math.floor(((arg1.minY + arg1.maxY) * 0.5) / result)),
      ),
      result8 = Math.max(result6 - result2, result3 - result6, result7 - result4, result5 - result7),
      number = 0;
    for (let number2 = 0; number2 <= result8; number2++) {
      let result9 = Math.max(result4, result7 - number2),
        result10 = Math.min(result5, result7 + number2),
        result11 = Math.max(result2, result6 - number2),
        result12 = Math.min(result3, result6 + number2);
      for (let value = result9; value <= result10; value++)
        for (let value2 = result11; value2 <= result12; value2++)
          if (Math.abs(value2 - result6) === number2 || Math.abs(value - result7) === number2) {
            let coords = this.coords;
            if (number < coords.length) {
              let value3 = coords[number];
              value3.x = value2;
              value3.y = value;
            } else
              coords.push({
                x: value2,
                y: value,
              });
            number += 1;
          }
    }
    return number;
  }
};
function jC(arg1, arg2) {
  return Math.floor(arg1 / arg2);
}

function MC(arg1, arg2) {
  return Math.ceil(arg1 / arg2 - 1e-9) - 1;
}

function D0t(arg1, arg2, arg3, arg4, arg5) {
  arg1.set(
    Math.max(arg2 * arg4, arg5.minX),
    Math.max(arg3 * arg4, arg5.minY),
    Math.min((arg2 + 1) * arg4, arg5.maxX),
    Math.min((arg3 + 1) * arg4, arg5.maxY),
  );
}

function O0t(arg1, arg2) {
  return arg1 >= arg2 ? Math.log2(arg1 / arg2) : 1 + Math.log2(arg2 / arg1);
}

var k0t = 4;
var A0t = class {
  constructor(arg1, arg2) {
    this.latestScope = 0;
    this.displayedScope = 0;
    this.firstLevel = void 0;
    this.freeLevels = void 0;
    this.freeTiles = void 0;
    this.changeInProgress = false;
    this.changeStartMs = 0;
    this.touchedFirst = void 0;
    this.damage = [];
    this.damageCount = 0;
    this.changeDamageCount = 0;
    this.invalidationNumber = 0;
    this.changeInvalidationNumber = 0;
    this.shownInvalidationNumber = 0;
    this.frameNumber = 0;
    this.lruOldest = void 0;
    this.lruNewest = void 0;
    this.lruCount = 0;
    this.baseZoom = 0;
    this.host = arg1;
    this.frame = arg2;
  }
  get changeWaitMs() {
    return this.host.nowMs - this.changeStartMs;
  }
  get isEmpty() {
    let value = true;
    for (let firstLevel = this.firstLevel; firstLevel != null && value; firstLevel = firstLevel.next)
      value = firstLevel.count === 0;
    return value;
  }
  beginFrame() {
    this.frameNumber += 1;
  }
  isInView(arg1, arg2) {
    let state = arg1.state,
      value,
      value2;
    switch (arg2) {
      case OC.Displayed:
        ((value = this.displayedScope), (value2 = state === kC.Shown || state === kC.Leaving));
        break;
      case OC.Latest:
        ((value = this.latestScope), (value2 = state === kC.Shown || state === kC.Entering));
        break;
      default:
        throw Error(`Unhandled tile view ${arg2}`);
    }
    return value2 && arg1.scope === value;
  }
  findLevel(arg1) {
    for (let firstLevel = this.firstLevel; firstLevel != null; firstLevel = firstLevel.next)
      if (firstLevel.zoom === arg1) return firstLevel;
  }
  find(arg1, arg2, arg3, arg4) {
    let result = this.findLevel(arg2);
    if (result != null) return this.findInLevel(arg1, result, arg3, arg4);
  }
  findInLevel(arg1, arg2, arg3, arg4) {
    if (arg2.count === 0) return;
    let result = NC(arg2, arg3, arg4);
    for (let value = arg2.tileHashTable[result]; value != null; value = value.hashNext)
      if (value.tileX === arg3 && value.tileY === arg4 && this.isInView(value, arg1)) return value;
  }
  acquireTile(arg1, arg2, arg3) {
    let value = this.freeTiles ?? new b0t();
    this.freeTiles = value.lruNext;
    value.state = kC.Detached;
    this.lruAppend(value);
    value.tileX = arg1;
    value.tileY = arg2;
    value.renderZoom = arg3;
    value.level = void 0;
    value.outdated = false;
    value.slotIndex = -1;
    value.lastUsedFrame = 0;
    value.drawnComposite = 0;
    value.assetConsumer.demands.clear();
    let result = AC(arg3, this.frame.pixelRatio);
    value.worldBounds.set(arg1 * result, arg2 * result, (arg1 + 1) * result, (arg2 + 1) * result);
    value.scope = this.latestScope;
    return value;
  }
  addLatest(arg1) {
    let result = this.ensureLevel(arg1.renderZoom);
    if (this.changeInProgress) {
      let result2 = this.findInLevel(OC.Latest, result, arg1.tileX, arg1.tileY);
      switch ((result2 != null && result2 !== arg1 && this.removeFromLatest(result2), arg1.state)) {
        case kC.Detached:
          ((arg1.state = kC.Entering), this.tableInsert(result, arg1), this.touch(arg1));
          break;
        case kC.Leaving:
          ((arg1.state = kC.Shown), this.untouch(arg1));
          break;
        case kC.Shown:
        case kC.Entering:
          break;
        case kC.Free:
        case kC.Paused:
          throw Error(`A ${kC[arg1.state]} tile can't join the change`);
        default: {
          let state = arg1.state;
          throw Error(`Unhandled tile state ${state}`);
        }
      }
    } else {
      let result2 = this.findInLevel(OC.Displayed, result, arg1.tileX, arg1.tileY);
      result2 != null && result2 !== arg1 && this.removeEverywhere(result2);
      arg1.state === kC.Detached && this.tableInsert(result, arg1);
      arg1.state = kC.Shown;
    }
  }
  removeEverywhere(arg1) {
    switch (arg1.state) {
      case kC.Shown:
        this.tableRemove(arg1);
        break;
      case kC.Leaving:
      case kC.Entering:
        (this.untouch(arg1), this.tableRemove(arg1));
        break;
      case kC.Free:
      case kC.Detached:
      case kC.Paused:
        break;
      default: {
        let state = arg1.state;
        throw Error(`Unhandled tile state ${state}`);
      }
    }
    this.freeTile(arg1);
  }
  markTileUsed(arg1) {
    arg1.lastUsedFrame !== this.frameNumber &&
      ((arg1.lastUsedFrame = this.frameNumber),
      this.lruNewest !== arg1 && (this.lruRemove(arg1), this.lruAppend(arg1)));
  }
  ensureSlot(arg1) {
    if (arg1.atlas != null) return true;
    let result = this.allocateSlot(arg1);
    for (; !result && this.evictLeastRecentlyUsed(); ) result = this.allocateSlot(arg1);
    return result;
  }
  allocateSlot(arg1) {
    return this.host.usedSlotCount >= this.frame.slotBudget ? false : this.host.allocateSlot(arg1);
  }
  evictLeastRecentlyUsed() {
    let lruOldest = this.lruOldest;
    for (let number = 0; lruOldest != null && lruOldest.state === kC.Paused; number++) {
      if (number >= k0t || lruOldest === this.lruNewest) return false;
      this.lruRemove(lruOldest);
      this.lruAppend(lruOldest);
      lruOldest = this.lruOldest;
    }
    return lruOldest == null || lruOldest.lastUsedFrame >= this.frameNumber - 1
      ? false
      : (this.removeEverywhere(lruOldest), true);
  }
  trim() {
    let slotBudget = this.frame.slotBudget;
    for (; this.host.usedSlotCount > slotBudget && this.evictLeastRecentlyUsed(); );
    for (; this.lruCount > slotBudget * 5 && this.evictLeastRecentlyUsed(); );
    this.freeEmptyLevels();
  }
  clear() {
    this.damageCount = 0;
    this.changeDamageCount = 0;
    this.changeInProgress = false;
    this.changeInvalidationNumber = this.invalidationNumber;
    this.shownInvalidationNumber = this.invalidationNumber;
    for (let firstLevel = this.firstLevel; firstLevel != null; firstLevel = firstLevel.next)
      this.removeLevel(firstLevel);
    this.freeEmptyLevels();
  }
  removeLevel(arg1) {
    let tileHashTable = arg1.tileHashTable;
    for (let value of tileHashTable)
      for (let value2 = value, value3; value2 != null; value2 = value3)
        ((value3 = value2.hashNext), this.removeEverywhere(value2));
  }
  invalidateAll() {
    this.invalidationNumber += 1;
    this.damageCount = this.changeDamageCount;
    this.beginChange();
    for (let firstLevel = this.firstLevel; firstLevel != null; firstLevel = firstLevel.next) {
      let tileHashTable = firstLevel.tileHashTable;
      for (let value of tileHashTable)
        for (let value2 = value, value3; value2 != null; value2 = value3)
          ((value3 = value2.hashNext), this.removeFromLatest(value2));
    }
  }
  invalidateRects(arg1) {
    if (arg1.length !== 0) {
      this.invalidationNumber += 1;
      for (let value of arg1)
        if (this.damageCount - this.changeDamageCount < 64) {
          let value2 = this.damage[this.damageCount];
          value2 ?? ((value2 = new Q4()), this.damage.push(value2));
          value2.copyFrom(value);
          this.damageCount += 1;
        } else this.damage[this.damageCount - 1].unionBounds(value);
      this.beginChange();
    }
  }
  changeDamages(arg1) {
    let value = false;
    for (let number = 0; number < this.changeDamageCount && !value; number++)
      value = this.damage[number].intersects(arg1);
    return value;
  }
  setScope(arg1) {
    arg1 !== this.latestScope &&
      ((this.latestScope = arg1), (this.invalidationNumber += 1), this.beginChange());
  }
  startPendingChange() {
    !this.changeInProgress && this.damageCount > 0 && this.beginChange();
  }
  showChange() {
    if (!this.changeInProgress) return;
    for (let touchedFirst = this.touchedFirst, value; touchedFirst != null; touchedFirst = value)
      switch (((value = touchedFirst.touchedNext), touchedFirst.state)) {
        case kC.Entering:
          ((touchedFirst.state = kC.Shown), this.untouch(touchedFirst));
          break;
        case kC.Leaving:
          this.removeEverywhere(touchedFirst);
          break;
        case kC.Free:
        case kC.Detached:
        case kC.Paused:
        case kC.Shown:
          break;
        default: {
          let state = touchedFirst.state;
          throw Error(`Unhandled tile state ${state}`);
        }
      }
    let changeDamageCount = this.changeDamageCount;
    for (let value = changeDamageCount; value < this.damageCount; value++)
      this.damage[value - changeDamageCount].copyFrom(this.damage[value]);
    this.damageCount -= changeDamageCount;
    this.changeDamageCount = 0;
    this.changeInProgress = false;
    this.displayedScope = this.latestScope;
    this.shownInvalidationNumber = this.changeInvalidationNumber;
  }
  beginChange() {
    if (!this.changeInProgress) {
      this.changeInProgress = true;
      this.changeStartMs = this.host.nowMs;
      for (let firstLevel = this.firstLevel; firstLevel != null; firstLevel = firstLevel.next) {
        let worldSize = firstLevel.worldSize;
        for (
          let changeDamageCount = this.changeDamageCount;
          changeDamageCount < this.damageCount && firstLevel.count > 0;
          changeDamageCount++
        ) {
          let value = this.damage[changeDamageCount],
            result = jC(value.minX, worldSize),
            result2 = MC(value.maxX, worldSize),
            result3 = jC(value.minY, worldSize),
            result4 = MC(value.maxY, worldSize);
          if ((result2 - result + 1) * (result4 - result3 + 1) <= firstLevel.count)
            for (let value2 = result3; value2 <= result4; value2++)
              for (let value3 = result; value3 <= result2; value3++)
                for (
                  let value4 = firstLevel.tileHashTable[NC(firstLevel, value3, value2)], value5;
                  value4 != null;
                  value4 = value5
                )
                  ((value5 = value4.hashNext),
                    value4.tileX === value3 && value4.tileY === value2 && this.eraseTile(value4));
          else
            for (let value2 of firstLevel.tileHashTable)
              for (let value3 = value2, value4; value3 != null; value3 = value4)
                ((value4 = value3.hashNext),
                  value3.tileX >= result &&
                    value3.tileX <= result2 &&
                    value3.tileY >= result3 &&
                    value3.tileY <= result4 &&
                    this.eraseTile(value3));
        }
      }
      this.changeDamageCount = this.damageCount;
    }
    this.damageCount === this.changeDamageCount &&
      (this.changeInvalidationNumber = this.invalidationNumber);
  }
  eraseTile(arg1) {
    arg1.renderZoom === this.baseZoom ? (arg1.outdated = true) : this.removeFromLatest(arg1);
  }
  removeFromLatest(arg1) {
    switch (arg1.state) {
      case kC.Shown:
        ((arg1.state = kC.Leaving), this.touch(arg1));
        break;
      case kC.Entering:
        this.removeEverywhere(arg1);
        break;
      case kC.Free:
      case kC.Detached:
      case kC.Paused:
      case kC.Leaving:
        break;
      default: {
        let state = arg1.state;
        throw Error(`Unhandled tile state ${state}`);
      }
    }
  }
  freeTile(arg1) {
    arg1.state !== kC.Free &&
      ((arg1.state = kC.Free),
      arg1.atlas != null && this.host.releaseSlot(arg1),
      this.lruRemove(arg1),
      (arg1.level = void 0),
      arg1.assetConsumer.demands.clear(),
      (arg1.lruNext = this.freeTiles),
      (this.freeTiles = arg1));
  }
  ensureLevel(arg1) {
    let result = this.findLevel(arg1);
    if (result != null) return result;
    let value = this.freeLevels ?? new x0t();
    this.freeLevels = value.next;
    value.zoom = arg1;
    value.worldSize = AC(arg1, this.frame.pixelRatio);
    value.count = 0;
    value.prev = void 0;
    value.next = this.firstLevel;
    this.firstLevel != null && (this.firstLevel.prev = value);
    this.firstLevel = value;
    return value;
  }
  freeEmptyLevels() {
    for (let firstLevel = this.firstLevel, value; firstLevel != null; firstLevel = value)
      ((value = firstLevel.next),
        firstLevel.count === 0 &&
          (firstLevel.prev == null
            ? (this.firstLevel = firstLevel.next)
            : (firstLevel.prev.next = firstLevel.next),
          firstLevel.next != null && (firstLevel.next.prev = firstLevel.prev),
          (firstLevel.prev = void 0),
          (firstLevel.next = this.freeLevels),
          (this.freeLevels = firstLevel)));
  }
  tableInsert(arg1, arg2) {
    if (arg1.count >= arg1.tileHashTable.length * 2) {
      let tileHashTable = arg1.tileHashTable;
      arg1.tileHashTable = Array(tileHashTable.length * 2);
      arg1.mask = arg1.tileHashTable.length - 1;
      for (let value of tileHashTable)
        for (let value2 = value, value3; value2 != null; value2 = value3) {
          value3 = value2.hashNext;
          let result2 = NC(arg1, value2.tileX, value2.tileY);
          value2.hashNext = arg1.tileHashTable[result2];
          arg1.tileHashTable[result2] = value2;
        }
    }
    let result = NC(arg1, arg2.tileX, arg2.tileY);
    arg2.hashNext = arg1.tileHashTable[result];
    arg1.tileHashTable[result] = arg2;
    arg2.level = arg1;
    arg1.count += 1;
  }
  tableRemove(arg1) {
    let level = arg1.level,
      result = NC(level, arg1.tileX, arg1.tileY),
      value;
    for (let value2 = level.tileHashTable[result]; value2 != null; value2 = value2.hashNext) {
      if (value2 === arg1) {
        value == null ? (level.tileHashTable[result] = arg1.hashNext) : (value.hashNext = arg1.hashNext);
        break;
      }
      value = value2;
    }
    arg1.hashNext = void 0;
    --level.count;
  }
  touch(arg1) {
    arg1.touchedPrev = void 0;
    arg1.touchedNext = this.touchedFirst;
    this.touchedFirst != null && (this.touchedFirst.touchedPrev = arg1);
    this.touchedFirst = arg1;
  }
  untouch(arg1) {
    arg1.touchedPrev == null
      ? (this.touchedFirst = arg1.touchedNext)
      : (arg1.touchedPrev.touchedNext = arg1.touchedNext);
    arg1.touchedNext != null && (arg1.touchedNext.touchedPrev = arg1.touchedPrev);
    arg1.touchedPrev = void 0;
    arg1.touchedNext = void 0;
  }
  lruRemove(arg1) {
    let lruPrev = arg1.lruPrev,
      lruNext = arg1.lruNext;
    lruPrev == null ? (this.lruOldest = lruNext) : (lruPrev.lruNext = lruNext);
    lruNext == null ? (this.lruNewest = lruPrev) : (lruNext.lruPrev = lruPrev);
    arg1.lruPrev = void 0;
    arg1.lruNext = void 0;
    --this.lruCount;
  }
  lruAppend(arg1) {
    arg1.lruPrev = this.lruNewest;
    arg1.lruNext = void 0;
    this.lruNewest == null ? (this.lruOldest = arg1) : (this.lruNewest.lruNext = arg1);
    this.lruNewest = arg1;
    this.lruCount += 1;
  }
};
function NC(arg1, arg2, arg3) {
  return C0t(arg2, arg3) & arg1.mask;
}

var j0t = class {
  constructor() {
    this.bounds = new Q4();
    this.firstDraw = 0;
    this.endDraw = 0;
    this.refineQueue = -1;
  }
};
var M0t = class {
  constructor() {
    this.minX = 0;
    this.minY = 0;
    this.maxX = 0;
    this.maxY = 0;
    this.tile = void 0;
  }
};
var N0t = class {
  constructor(arg1, arg2) {
    this.levels = [];
    this.visibleCells = new E0t();
    this.cells = [];
    this.cellCount = 0;
    this.draws = [];
    this.drawCount = 0;
    this.firstDrawn = void 0;
    this.lastDrawn = void 0;
    this.compositeNumber = 0;
    this.cache = arg1;
    this.frame = arg2;
  }
  compositeTiles(arg1, arg2) {
    if (
      ((this.compositeNumber += 1),
      (this.firstDrawn = void 0),
      (this.lastDrawn = void 0),
      (this.cellCount = 0),
      (this.drawCount = 0),
      arg1 <= 0)
    )
      return;
    let frame = this.frame,
      view = frame.view,
      cache = this.cache,
      levels = this.levels,
      number = 0,
      value = arg1;
    if (arg2 > 0) {
      let result3 = cache.findLevel(arg2);
      result3 != null && ((levels[0] = result3), (number = 1), (value = arg2));
    }
    let value2 = number;
    for (let firstLevel = cache.firstLevel; firstLevel != null; firstLevel = firstLevel.next)
      if (firstLevel.count > 0 && firstLevel.zoom <= arg1 && S0t(firstLevel.zoom, arg1)) {
        let value3 = number;
        for (; value3 > value2 && firstLevel.zoom > levels[value3 - 1].zoom; )
          ((levels[value3] = levels[value3 - 1]), --value3);
        levels[value3] = firstLevel;
        number += 1;
      }
    levels.length = number;
    let result = AC(value, frame.pixelRatio),
      visibleCells = this.visibleCells,
      result2 = visibleCells.collect(view, value, frame.pixelRatio);
    for (let number2 = 0; number2 < result2; number2++) {
      let value3 = this.cells[number2];
      value3 ?? ((value3 = new j0t()), this.cells.push(value3));
      let value4 = visibleCells.coords[number2],
        bounds = value3.bounds;
      D0t(bounds, value4.x, value4.y, result, view);
      value3.firstDraw = this.drawCount;
      let value5;
      if (
        (value2 > 0 && (value5 = cache.findInLevel(OC.Displayed, levels[0], value4.x, value4.y)),
        value5 != null)
      )
        this.drawTile(value5, bounds.minX, bounds.minY, bounds.maxX, bounds.maxY);
      else if (value2 >= levels.length)
        this.recordDraw(bounds.minX, bounds.minY, bounds.maxX, bounds.maxY, void 0);
      else {
        let worldSize = levels[value2].worldSize,
          result3 = jC(bounds.minX, worldSize),
          result4 = MC(bounds.maxX, worldSize),
          result5 = jC(bounds.minY, worldSize),
          result6 = MC(bounds.maxY, worldSize);
        for (let value6 = result5; value6 <= result6; value6++)
          for (let value7 = result3; value7 <= result4; value7++) {
            let result7 = Math.max(bounds.minX, value7 * worldSize),
              result8 = Math.max(bounds.minY, value6 * worldSize),
              result9 = Math.min(bounds.maxX, (value7 + 1) * worldSize),
              result10 = Math.min(bounds.maxY, (value6 + 1) * worldSize);
            if (result9 > result7 && result10 > result8) {
              let value8 = (result7 + result9) / 2,
                value9 = (result8 + result10) / 2,
                value10 = false;
              for (let value11 = value2; value11 < levels.length && !value10; value11++) {
                let value12 = levels[value11],
                  result11 = cache.findInLevel(
                    OC.Displayed,
                    value12,
                    Math.floor(value8 / value12.worldSize),
                    Math.floor(value9 / value12.worldSize),
                  );
                result11 != null &&
                  (this.drawTile(result11, result7, result8, result9, result10), (value10 = true));
              }
              value10 || this.recordDraw(result7, result8, result9, result10, void 0);
            }
          }
      }
      value3.endDraw = this.drawCount;
    }
    this.cellCount = result2;
  }
  findDrawnTile(arg1, arg2) {
    for (let number = 0; number < this.drawCount; number++) {
      let value = this.draws[number];
      if (
        value.tile != null &&
        value.tile.atlas != null &&
        arg1 >= value.minX &&
        arg1 < value.maxX &&
        arg2 >= value.minY &&
        arg2 < value.maxY
      )
        return value.tile;
    }
  }
  clear() {
    this.firstDrawn = void 0;
    this.lastDrawn = void 0;
    this.cellCount = 0;
    for (let number = 0; number < this.drawCount; number++) this.draws[number].tile = void 0;
    this.drawCount = 0;
    this.levels.length = 0;
  }
  drawTile(arg1, arg2, arg3, arg4, arg5) {
    this.cache.markTileUsed(arg1);
    arg1.drawnComposite !== this.compositeNumber &&
      ((arg1.drawnComposite = this.compositeNumber),
      (arg1.drawnNext = void 0),
      this.lastDrawn == null ? (this.firstDrawn = arg1) : (this.lastDrawn.drawnNext = arg1),
      (this.lastDrawn = arg1));
    this.recordDraw(arg2, arg3, arg4, arg5, arg1);
  }
  recordDraw(arg1, arg2, arg3, arg4, arg5) {
    let value = this.draws[this.drawCount];
    value ?? ((value = new M0t()), this.draws.push(value));
    value.minX = arg1;
    value.minY = arg2;
    value.maxX = arg3;
    value.maxY = arg4;
    value.tile = arg5;
    this.drawCount += 1;
  }
};
var PC = (function (arg1) {
  arg1[(arg1.Change = 0)] = `Change`;
  arg1[(arg1.Refine = 1)] = `Refine`;
  arg1[(arg1.Prefetch = 2)] = `Prefetch`;
  return arg1;
})({});
var P0t = 1024;
var F0t = class {
  constructor() {
    this.kind = 1;
    this.renderZoom = 0;
    this.tileX = 0;
    this.tileY = 0;
    this.slot = 0;
    this.hashNext = void 0;
    this.queueNext = void 0;
  }
};
var I0t = class {
  constructor(arg1) {
    this.queueHeads = [];
    this.queueTails = [];
    this.tileHashTable = Array(P0t);
    this.freeItems = void 0;
    for (let number = 0; number < arg1; number++) {
      let value = new F0t();
      this.queueHeads.push(value);
      this.queueTails.push(value);
    }
  }
  first(arg1) {
    return this.queueHeads[arg1].queueNext;
  }
  beginFrame() {
    for (let number = 0; number < this.queueHeads.length; number++) {
      let value = this.queueHeads[number];
      for (let queueNext = value.queueNext, value2; queueNext != null; queueNext = value2)
        ((value2 = queueNext.queueNext),
          (this.tileHashTable[queueNext.slot] = void 0),
          (queueNext.queueNext = this.freeItems),
          (this.freeItems = queueNext));
      value.queueNext = void 0;
      this.queueTails[number] = value;
    }
  }
  add(arg1, arg2, arg3, arg4, arg5) {
    if (this.find(arg3, arg4, arg5) != null) return;
    let value = this.freeItems ?? new F0t();
    this.freeItems = value.queueNext;
    value.kind = arg1;
    value.renderZoom = arg3;
    value.tileX = arg4;
    value.tileY = arg5;
    let result = L0t(arg4, arg5);
    value.slot = result;
    value.hashNext = this.tileHashTable[result];
    this.tileHashTable[result] = value;
    value.queueNext = void 0;
    this.queueTails[arg2].queueNext = value;
    this.queueTails[arg2] = value;
  }
  find(arg1, arg2, arg3) {
    let result = L0t(arg2, arg3);
    for (let value = this.tileHashTable[result]; value != null; value = value.hashNext)
      if (value.tileX === arg2 && value.tileY === arg3 && value.renderZoom === arg1) return value;
  }
};
function L0t(arg1, arg2) {
  return C0t(arg1, arg2) & 1023;
}

var R0t = class {
  constructor() {
    this.zoom = 1;
    this.view = new Q4();
    this.pixelRatio = 1;
    this.slotBudget = 0;
  }
};
var z0t = class {
  constructor() {
    this.tiles = [void 0, void 0, void 0, void 0];
    this.kind = PC.Refine;
    this.nodes = [];
    this.nextNode = 0;
  }
};
var B0t = 0;
var FC = 1;
var V0t = 2;
var H0t = 14;
var U0t = 15;
var W0t = U0t + 3;
var G0t = 3;
var K0t = 512;
var q0t = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.pyramidZoom = 0;
    this.seenCameraZoom = 0;
    this.framesSinceZoomChange = 0;
    this.seenViewX = 0;
    this.seenViewY = 0;
    this.framesSinceMove = 0;
    this.framesSinceEdit = 10;
    this.seenInvalidationNumber = 0;
    this.visibleCells = new E0t();
    this.missingCount = 0;
    this.work = new I0t(W0t);
    this.documentBounds = new Q4();
    this.hasDocumentBounds = false;
    this.documentBoundsStale = true;
    this.block = new z0t();
    this.paused = new z0t();
    this.downsampleSourceBounds = new Q4();
    this.downsampleSources = [];
    this.needsAnotherFrame = false;
    this.host = arg1;
    this.cache = arg2;
    this.compositor = arg3;
    this.frame = arg4;
  }
  get displayZoom() {
    let phase = this.phase;
    switch (phase) {
      case 0:
        return this.pyramidZoom;
      case 1:
        return this.seenCameraZoom;
      default:
        throw Error(`Unhandled zoom phase ${phase}`);
    }
  }
  get exactZoom() {
    let displayZoom = this.displayZoom;
    return displayZoom === this.pyramidZoom ? 0 : displayZoom;
  }
  get phase() {
    return this.framesSinceZoomChange < 10 ? 0 : 1;
  }
  get coverageZoom() {
    return this.pyramidZoom / 8;
  }
  clear() {
    this.abandonPausedBlock();
    this.cache.clear();
    this.work.beginFrame();
    this.pyramidZoom = 0;
    this.seenCameraZoom = 0;
    this.framesSinceZoomChange = 0;
    this.documentBoundsStale = true;
  }
  invalidateAll() {
    this.abandonPausedBlock();
    this.cache.invalidateAll();
  }
  invalidateRects(arg1) {
    let paused = this.paused;
    for (let value of arg1) {
      let value2 = false,
        number = 0;
      for (let value3 of paused.tiles)
        value3 != null &&
          ((number = value3.renderZoom), value3.worldBounds.intersects(value) && (value2 = true));
      if (value2) {
        let value3 = number === this.cache.baseZoom;
        switch (paused.kind) {
          case PC.Refine:
            value3 ||= number === this.coverageZoom;
            break;
          case PC.Change:
          case PC.Prefetch:
            break;
          default: {
            let kind = paused.kind;
            throw Error(`Unhandled work kind ${kind}`);
          }
        }
        if (value3) for (let value4 of paused.tiles) value4 != null && (value4.outdated = true);
        else this.abandonPausedBlock();
      }
    }
    this.cache.invalidateRects(arg1);
  }
  setScope(arg1) {
    arg1 !== this.cache.latestScope && (this.abandonPausedBlock(), this.cache.setScope(arg1));
  }
  paintScreen() {
    let cache = this.cache;
    cache.beginFrame();
    this.needsAnotherFrame = false;
    cache.showChange();
    this.seenInvalidationNumber = cache.invalidationNumber;
    let zoom = this.frame.zoom;
    this.seenCameraZoom = zoom;
    this.framesSinceZoomChange = 10;
    this.updatePyramidZoom();
    this.work.beginFrame();
    let result = this.visibleCells.collect(this.frame.view, zoom, this.frame.pixelRatio);
    for (let number = 0; number < result; number++) {
      let value = this.visibleCells.coords[number];
      this.work.add(PC.Refine, V0t, zoom, value.x, value.y);
    }
    this.planPyramid(this.pyramidZoom);
    for (let value = FC; value < W0t; value++)
      for (let result2 = this.work.first(value); result2 != null; result2 = result2.queueNext) {
        let result3 = IC(cache, result2);
        if (!this.isDone(result3)) {
          let value2 = false;
          result3 ??
            (value2 = this.tryDownsampleFromFiner(
              result2.renderZoom,
              result2.tileX,
              result2.tileY,
              true,
            ));
          value2 || this.paintWorkItem(result2, 1 / 0);
        }
      }
  }
  update(arg1) {
    let cache = this.cache;
    cache.beginFrame();
    this.needsAnotherFrame = false;
    cache.startPendingChange();
    {
      let pyramidZoom = this.pyramidZoom;
      if (pyramidZoom > 0) {
        let value = pyramidZoom * 2 ** Math.round(Math.log2(this.frame.zoom / pyramidZoom));
        Math.abs(this.frame.zoom - value) <= value * 1e-6 && (this.frame.zoom = value);
      }
    }
    let view = this.frame.view;
    view.minX !== this.seenViewX || view.minY !== this.seenViewY
      ? ((this.seenViewX = view.minX), (this.seenViewY = view.minY), (this.framesSinceMove = 0))
      : this.framesSinceMove < 10 && (this.framesSinceMove += 1);
    let invalidationNumber = cache.invalidationNumber;
    invalidationNumber === this.seenInvalidationNumber
      ? this.framesSinceEdit < 10 && (this.framesSinceEdit += 1)
      : ((this.seenInvalidationNumber = invalidationNumber),
        (this.documentBoundsStale = true),
        (this.framesSinceEdit = 0));
    let zoom = this.frame.zoom;
    if (zoom !== this.seenCameraZoom) {
      this.seenCameraZoom = zoom;
      this.framesSinceZoomChange = 0;
      this.updatePyramidZoom();
      for (let firstLevel = cache.firstLevel; firstLevel != null; firstLevel = firstLevel.next) {
        let zoom2 = firstLevel.zoom;
        if (firstLevel.count > 0 && !S0t(zoom2, this.pyramidZoom)) {
          let value = false;
          for (let value2 of this.paused.tiles)
            value2 != null && value2.renderZoom === zoom2 && (value = true);
          value && this.abandonPausedBlock();
          cache.removeLevel(firstLevel);
        }
      }
    } else this.framesSinceZoomChange < 10 && (this.framesSinceZoomChange += 1);
    this.work.beginFrame();
    this.missingCount = 0;
    this.pyramidZoom > 0 &&
      (this.planVisibleCells(this.pyramidZoom), this.planPyramid(this.pyramidZoom));
    this.paintWork(arg1);
    cache.trim();
    (this.phase !== 1 || this.framesSinceEdit < 10) && (this.needsAnotherFrame = true);
  }
  updatePyramidZoom() {
    let zoom = this.frame.zoom,
      pyramidZoom = this.pyramidZoom;
    for ((pyramidZoom <= 0 || this.cache.isEmpty) && (pyramidZoom = zoom); zoom > pyramidZoom * v0t; )
      pyramidZoom *= 2;
    for (; zoom <= pyramidZoom / 2; ) pyramidZoom /= 2;
    this.pyramidZoom = pyramidZoom;
  }
  planVisibleCells(arg1) {
    let frame = this.frame,
      cache = this.cache,
      compositor = this.compositor,
      changeInProgress = cache.changeInProgress,
      zoom = frame.zoom,
      prefetch = this.host.allowsPrefetch?.() !== false,
      coverageZoom = this.coverageZoom,
      value = this.phase === 0,
      displayZoom = this.displayZoom,
      exactZoom = this.exactZoom;
    compositor.compositeTiles(arg1, exactZoom);
    let value2 = arg1;
    exactZoom > 0 && (value2 = exactZoom);
    let draws = compositor.draws,
      cellCount = compositor.cellCount;
    for (let number = 0; number < cellCount; number++) {
      let value3 = compositor.cells[number],
        bounds = value3.bounds;
      value3.refineQueue = -1;
      let value4 = false,
        value5 = false,
        number2 = 0,
        value6 = 1 / 0,
        value7 = 1 / 0;
      for (let firstDraw = value3.firstDraw; firstDraw < value3.endDraw; firstDraw++) {
        let tile = draws[firstDraw].tile;
        if (tile == null) value4 = true;
        else {
          let renderZoom = tile.renderZoom;
          if (
            ((number2 = Math.max(number2, renderZoom)),
            (value6 = Math.min(value6, renderZoom)),
            (value7 = Math.min(value7, O0t(renderZoom, zoom))),
            changeInProgress && !cache.isInView(tile, OC.Latest))
          ) {
            value5 = true;
            let result = cache.findInLevel(OC.Latest, tile.level, tile.tileX, tile.tileY);
            result != null && cache.markTileUsed(result);
          }
        }
      }
      if ((changeInProgress && !value5 && cache.changeDamages(bounds) && (value5 = true), value4))
        ((this.missingCount += 1),
        this.addLevelTiles(bounds, prefetch ? coverageZoom : value2, PC.Refine, FC));
      else {
        if (value5) {
          let value9 = value2;
          value &&
            number2 > 0 &&
            (value9 = Math.min(value9, Math.max(prefetch ? coverageZoom : value2, number2)));
          this.addLevelTiles(bounds, value9, PC.Change, B0t);
        }
        this.framesSinceMove < 10 &&
          prefetch &&
          !value5 &&
          value6 < coverageZoom &&
          this.addLevelTiles(bounds, coverageZoom, PC.Refine, FC);
        let value8 = V0t;
        number2 > 0 && (value8 = V0t + (11 - Math.min(11, Math.floor(value7 * 2))));
        value3.refineQueue = value8;
      }
    }
    for (let number = 0; number < cellCount; number++) {
      let value3 = compositor.cells[number];
      value3.refineQueue >= 0 &&
        this.addLevelTiles(value3.bounds, displayZoom, PC.Refine, value3.refineQueue);
    }
  }
  addLevelTiles(arg1, arg2, arg3, arg4) {
    let cache = this.cache,
      result = AC(arg2, this.frame.pixelRatio),
      result2 = cache.findLevel(arg2),
      result3 = jC(arg1.minX, result),
      result4 = MC(arg1.maxX, result),
      result5 = jC(arg1.minY, result),
      result6 = MC(arg1.maxY, result);
    for (let value = result5; value <= result6; value++)
      for (let value2 = result3; value2 <= result4; value2++) {
        let value3;
        result2 != null && (value3 = cache.findInLevel(OC.Latest, result2, value2, value));
        this.isDone(value3)
          ? cache.markTileUsed(value3)
          : this.work.add(arg3, arg4, arg2, value2, value);
      }
  }
  planPyramid(arg1) {
    let view = this.frame.view,
      prefetch = this.host.allowsPrefetch?.() !== false,
      value = arg1;
    for (let number = 1; number <= 3; number++) {
      value /= 2;
      prefetch && this.keepLevel(value, view, U0t + (number - 1), true);
    }
    if (
      (this.documentBoundsStale &&
        ((this.documentBoundsStale = false),
        (this.hasDocumentBounds = this.host.documentBounds(this.documentBounds))),
      (this.cache.baseZoom = 0),
      this.hasDocumentBounds)
    ) {
      let documentBounds = this.documentBounds,
        value2 = Math.max(documentBounds.width, documentBounds.height) * this.frame.pixelRatio;
      for (; value2 * value > K0t; ) value /= 2;
      value < this.coverageZoom &&
        ((this.cache.baseZoom = value),
        this.host.allowsPrefetch?.() !== false &&
          this.keepLevel(value, documentBounds, H0t, this.framesSinceEdit >= 10));
    }
  }
  keepLevel(arg1, arg2, arg3, arg4) {
    let cache = this.cache,
      result = cache.findLevel(arg1),
      visibleCells = this.visibleCells,
      result2 = visibleCells.collect(arg2, arg1, this.frame.pixelRatio);
    for (let number = 0; number < result2; number++) {
      let value = visibleCells.coords[number],
        value2;
      result != null && (value2 = cache.findInLevel(OC.Latest, result, value.x, value.y));
      value2 != null && cache.markTileUsed(value2);
      (value2 == null || (value2.outdated && arg4)) &&
        this.work.add(PC.Prefetch, arg3, arg1, value.x, value.y);
    }
  }
  paintWork(arg1) {
    let cache = this.cache,
      value = false;
    cache.changeInProgress &&
      (cache.changeWaitMs >= 32 || this.missingCount > 0) &&
      ((value = true), cache.showChange());
    let value2 = true,
      value3 = false;
    for (let result = this.work.first(B0t); result != null && value2; result = result.queueNext)
      this.isDone(IC(cache, result)) ||
        (!value && value3 && this.host.nowMs > arg1
          ? (value2 = false)
          : (this.paintWorkItem(result, arg1), (value3 = true)));
    if (!value2) {
      this.needsAnotherFrame = true;
      return;
    }
    cache.showChange();
    let value4 = arg1;
    value3 && (value4 = Math.max(arg1, this.host.nowMs + G0t));
    let number = 4,
      value5 = false;
    for (let value6 = FC; value6 < W0t; value6++)
      for (let result = this.work.first(value6); result != null; result = result.queueNext) {
        let value7 = false;
        if (!value5)
          for (let value8 of this.paused.tiles)
            value8 != null &&
              value8.renderZoom === result.renderZoom &&
              value8.tileX === result.tileX &&
              value8.tileY === result.tileY &&
              (value7 = true);
        if (value7) value5 = this.resumePausedBlock(value4);
        else if (value5)
          IC(cache, result) ??
            this.tryDownsampleFromFiner(result.renderZoom, result.tileX, result.tileY, false);
        else {
          let result2 = this.paintFillItem(result, value4, number);
          switch (result2) {
            case 0:
              break;
            case 1:
              for (let value8 of this.block.tiles) value8 != null && value8.atlas != null && --number;
              break;
            case 2:
              value5 = true;
              break;
            default:
              throw Error(`Unhandled fill result ${result2}`);
          }
        }
      }
    value5 && (this.needsAnotherFrame = true);
  }
  paintFillItem(arg1, arg2, arg3) {
    let result = IC(this.cache, arg1);
    if (
      this.isDone(result) ||
      (result == null && this.tryDownsampleFromFiner(arg1.renderZoom, arg1.tileX, arg1.tileY, true))
    )
      return 0;
    if (arg3 <= 0 || this.host.nowMs > arg2) return 2;
    let result2 = this.paintWorkItem(arg1, arg2);
    switch (result2) {
      case 0:
        return 1;
      case 1:
        return 2;
      default:
        throw Error(`Unhandled paint result ${result2}`);
    }
  }
  paintWorkItem(arg1, arg2) {
    let cache = this.cache,
      tiles = this.paused.tiles;
    arg2 !== 1 / 0 &&
      (tiles[0] != null || tiles[1] != null || tiles[2] != null || tiles[3] != null) &&
      this.abandonPausedBlock();
    let value = arg1.tileX - (arg1.tileX & 1),
      value2 = arg1.tileY - (arg1.tileY & 1),
      block = this.block,
      number = 0;
    for (let number2 = 0; number2 < 4; number2++) {
      let value3 = value + (number2 & 1),
        value4 = value2 + (number2 >> 1);
      block.tiles[number2] = void 0;
      let value5 = value3 === arg1.tileX && value4 === arg1.tileY;
      if (!value5) {
        let result = this.work.find(arg1.renderZoom, value3, value4);
        value5 =
          result != null &&
          result.kind === arg1.kind &&
          !this.isDone(cache.find(OC.Latest, arg1.renderZoom, value3, value4));
      }
      if (value5) {
        let result = cache.acquireTile(value3, value4, arg1.renderZoom);
        cache.markTileUsed(result);
        cache.ensureSlot(result)
          ? ((block.tiles[number2] = result), (number += 1))
          : cache.removeEverywhere(result);
      }
    }
    return number === 0 ? 0 : this.paintBlock(arg1.kind, block, arg2);
  }
  paintBlock(arg1, arg2, arg3) {
    let tiles = arg2.tiles,
      value = arg2 === this.paused,
      result = this.host.paintTileBlock(arg2, arg3);
    for (let value2 of tiles) value2 != null && (value2.state = result ? kC.Detached : kC.Paused);
    if (!result)
      return (value || ((this.block = this.paused), (this.paused = arg2)), (arg2.kind = arg1), 1);
    for (let value2 of tiles) value2 != null && this.cache.addLatest(value2);
    if (value) for (let number = 0; number < 4; number++) tiles[number] = void 0;
    return 0;
  }
  resumePausedBlock(arg1) {
    let tiles = this.paused.tiles,
      value = true;
    for (let value2 of tiles)
      if (value2 != null) {
        let result = this.work.find(value2.renderZoom, value2.tileX, value2.tileY);
        (result == null || result.kind !== this.paused.kind || this.isDone(IC(this.cache, result))) &&
          (value = false);
      }
    if (!value) return (this.abandonPausedBlock(), false);
    for (let value2 of tiles) value2 != null && this.cache.markTileUsed(value2);
    let paused = this.paused;
    return this.paintBlock(paused.kind, paused, arg1) === 1;
  }
  abandonPausedBlock() {
    let paused = this.paused;
    for (let number = 0; number < 4; number++) {
      let value = paused.tiles[number];
      value != null && ((paused.tiles[number] = void 0), this.cache.removeEverywhere(value));
    }
    paused.nodes.length = 0;
    paused.nextNode = 0;
  }
  tryDownsampleFromFiner(arg1, arg2, arg3, arg4) {
    let cache = this.cache,
      result = cache.findLevel(arg1 * 2);
    if (result == null) return false;
    let downsampleSources = this.downsampleSources;
    downsampleSources.length = 0;
    let value = true;
    for (let number = 0; number < 4 && value; number++) {
      let value3 = arg2 * 2 + (number & 1),
        value4 = arg3 * 2 + (number >> 1),
        result3 = cache.findInLevel(OC.Latest, result, value3, value4);
      if (result3 == null && arg4) {
        let worldSize = result.worldSize,
          downsampleSourceBounds = this.downsampleSourceBounds;
        downsampleSourceBounds.set(
          value3 * worldSize,
          value4 * worldSize,
          (value3 + 1) * worldSize,
          (value4 + 1) * worldSize,
        );
        this.host.hasNodesIn(downsampleSourceBounds) ||
          ((result3 = cache.acquireTile(value3, value4, result.zoom)),
          cache.markTileUsed(result3),
          cache.addLatest(result3));
      }
      result3 == null ? (value = false) : downsampleSources.push(result3);
    }
    if (!value) return false;
    let result2 = cache.acquireTile(arg2, arg3, arg1);
    cache.markTileUsed(result2);
    let value2 = false;
    for (let value3 of downsampleSources)
      (cache.markTileUsed(value3), value3.atlas != null && (value2 = true));
    if (value2) {
      if (!cache.ensureSlot(result2)) return (cache.removeEverywhere(result2), false);
      this.host.paintDownsample(result2, downsampleSources);
    }
    result2.outdated = arg1 === this.displayZoom;
    cache.addLatest(result2);
    return true;
  }
  isDone(arg1) {
    return arg1 != null && !arg1.outdated;
  }
};
function IC(arg1, arg2) {
  return arg1.find(OC.Latest, arg2.renderZoom, arg2.tileX, arg2.tileY);
}

var J0t = class {
  constructor(arg1) {
    this.frame = new R0t();
    if (ownEngineEnabled()) {
      const { BlockPainter } = require("../../../engine/own/painter.mjs");
      this.ownPainter = new BlockPainter(q, T6.Color, u6, m6);
    }
    this.atlases = [];
    this.atlasTilesPerRow = 0;
    this.paintSurface = void 0;
    this.resumeSurface = void 0;
    this.resampleSurface = void 0;
    this.blockWorldBounds = new Q4();
    this.blockTransform = new w6();
    this.pixelGridEffect = void 0;
    this.pixelGridBackground = void 0;
    this.backgroundInvalidation = 0;
    this.visibleConsumers = [];
    this.visibleCells = new E0t();
    this.sceneManager = arg1;
    this.frame.pixelRatio = arg1.camera.pixelRatio;
    this.latestBackground = arg1.getBackgroundColor();
    this.shownBackground = this.latestBackground;
    this.paintJob = {
      nodes: [],
      transform: this.blockTransform,
      cullBounds: this.blockWorldBounds,
      scale: 1,
      width: 0,
      height: 0,
      worldTransform: true,
      backgroundColor: arg1.getBackgroundColor(),
    };
    this.replacePaint = new q.Paint();
    this.replacePaint.setBlendMode(q.BlendMode.Src);
    this.backgroundPaint = new q.Paint();
    this.backgroundPaint.setBlendMode(q.BlendMode.Src);
    this.pixelGridPaint = new q.Paint();
    this.pixelGridPaint.setBlendMode(q.BlendMode.Src);
    let result = q.RuntimeEffect.MakeForShader(Y0t, {
      allowPrivateAccess: true,
    });
    result.effect == null
      ? v2(Error(`Failed to compile the pixel grid shader: ${result.error}`))
      : (this.pixelGridEffect = result.effect);
    this.tileCache = new A0t(this, this.frame);
    this.compositor = new N0t(this.tileCache, this.frame);
    this.scheduler = new q0t(this, this.tileCache, this.compositor, this.frame);
  }
  init() {
    if (this.isReady) return;
    let canvas = this.sceneManager.skiaRenderer.canvas,
      grContext = canvas.grContext;
    if (grContext == null) return;
    let result = Math.min(4, canvas.maxSamples);
    this.atlasTilesPerRow = Math.floor(Math.min(grContext.maxTextureSize(), _0t) / 256);
    this.paintSurface = new T0t(grContext, result, 512);
    this.resumeSurface = new T0t(grContext, result, 512);
    this.resampleSurface = new T0t(grContext, 0, 256);
  }
  handleContextRestored() {
    this.destroyResources();
  }
  destroy() {
    this.destroyResources();
    this.visibleConsumers.length = 0;
    if (ownEngineEnabled()) this.ownPainter.destroy();
    this.replacePaint.delete();
    this.backgroundPaint.delete();
    this.pixelGridPaint.delete();
    this.pixelGridEffect?.delete();
  }
  get isReady() {
    return this.paintSurface != null && this.resumeSurface != null && this.resampleSurface != null;
  }
  destroyResources() {
    this.scheduler.clear();
    this.compositor.clear();
    for (let value of this.atlases) value.destroy();
    this.atlases.length = 0;
    this.paintSurface != null && (this.paintSurface.destroy(), (this.paintSurface = void 0));
    this.resumeSurface != null && (this.resumeSurface.destroy(), (this.resumeSurface = void 0));
    this.resampleSurface != null && (this.resampleSurface.destroy(), (this.resampleSurface = void 0));
  }
  invalidateDamagedTiles() {
    this.scheduler.invalidateRects(this.sceneManager.damageTracker.takeDamage());
  }
  get showsAllDamage() {
    return this.tileCache.shownInvalidationNumber === this.tileCache.invalidationNumber;
  }
  invalidateAll() {
    this.sceneManager.backdropManager.clear();
    this.scheduler.invalidateAll();
    this.sceneManager.requestFrame();
  }
  clear() {
    this.sceneManager.backdropManager.clear();
    this.scheduler.clear();
    this.compositor.clear();
    this.sceneManager.requestFrame();
  }
  render(arg1) {
    if ((this.init(), !this.isReady)) {
      arg1.clear(this.sceneManager.getBackgroundColor());
      return;
    }
    {
      let value = this.nowMs + 6;
      this.beginUpdate();
      this.scheduler.update(value);
      this.reclaimEmptyAtlases();
      this.scheduler.needsAnotherFrame && this.sceneManager.requestFrame();
    }
    let zoom = this.sceneManager.camera.zoom,
      number = 0;
    !(this.sceneManager.stateManager.state instanceof RS) &&
      !(this.sceneManager.stateManager.state instanceof LS) &&
      !this.sceneManager.editingSvg &&
      this.sceneManager.config.data.showPixelGrid &&
      zoom > 4 &&
      (number = d3(0, u3(zoom, 4, 5.5, 0, 1), 1));
    this.compositeTiles(arg1, number);
  }
  paintScreen() {
    this.init();
    this.isReady && (this.beginUpdate(), this.scheduler.paintScreen(), this.reclaimEmptyAtlases());
  }
  beginUpdate() {
    let frame = this.frame,
      camera = this.sceneManager.camera,
      pixelRatio = camera.pixelRatio;
    pixelRatio !== frame.pixelRatio &&
      (this.scheduler.clear(), this.compositor.clear(), (frame.pixelRatio = pixelRatio));
    frame.zoom = camera.zoom;
    frame.view.copyFrom(camera.renderBounds);
    let value =
        2 *
        ((camera.screenWidth * pixelRatio) / 128 + 2) *
        ((camera.screenHeight * pixelRatio) / 128 + 2),
      value2 = this.atlasTilesPerRow * this.atlasTilesPerRow;
    frame.slotBudget = Math.ceil(value / value2) * value2;
    this.sceneManager.scenegraph.updateLayout();
    {
      let isolatedChild = this.sceneManager.activePage.isolatedChild,
        number = 0;
      isolatedChild != null && !isolatedChild.destroyed && (number = isolatedChild.localID);
      number !== this.tileCache.latestScope &&
        (this.sceneManager.backdropManager.clear(), this.scheduler.setScope(number));
    }
    this.invalidateDamagedTiles();
    let backgroundColor = this.sceneManager.getBackgroundColor();
    X0t(backgroundColor, this.latestBackground) ||
      ((this.latestBackground = backgroundColor),
      this.invalidateAll(),
      (this.backgroundInvalidation = this.tileCache.invalidationNumber));
  }
  get nowMs() {
    return performance.now();
  }
  allocateSlot(arg1) {
    let value;
    for (let value2 of this.atlases) value == null && value2.freeSlotCount() > 0 && (value = value2);
    if (value == null) {
      let grContext = this.sceneManager.skiaRenderer.canvas.grContext;
      if (this.atlases.length >= 16 || grContext == null) return false;
      value = new w0t(grContext, this.atlasTilesPerRow);
      this.atlases.push(value);
    }
    arg1.atlas = value;
    arg1.slotIndex = value.allocateSlot();
    return true;
  }
  get usedSlotCount() {
    let number = 0;
    for (let value of this.atlases) number += value.usedSlotCount;
    return number;
  }
  releaseSlot(arg1) {
    let atlas = arg1.atlas;
    atlas != null && (atlas.releaseSlot(arg1.slotIndex), (arg1.atlas = void 0), (arg1.slotIndex = -1));
  }
  reclaimEmptyAtlases() {
    let atlases = this.atlases,
      number = 0;
    for (let value of atlases)
      value.usedSlotCount === 0 ? value.destroy() : ((atlases[number] = value), (number += 1));
    atlases.length = number;
  }
  paintTileBlock(arg1, arg2) {
    let tiles = arg1.tiles,
      blockWorldBounds = this.blockWorldBounds;
    blockWorldBounds.reset();
    let value;
    for (let value8 of tiles)
      value8 != null && ((value ??= value8), blockWorldBounds.unionBounds(value8.worldBounds));
    let value2 = arg2 !== 1 / 0,
      value3 = value2 ? this.resumeSurface : this.paintSurface,
      value4 = arg1.nextNode > 0,
      assetManager = this.sceneManager.assetManager,
      nodes = arg1.nodes,
      value5 = nodes.length,
      value6 = true,
      number = 0,
      value7;
    try {
      if (value3 == null || value == null) return true;
      value4
        ? assetManager.continueFrame(value.assetConsumer)
        : assetManager.beginFrame(value.assetConsumer);
      try {
        if (!value4) {
          nodes.length = 0;
          let activePage = this.sceneManager.activePage;
          ownScene.collect(activePage, blockWorldBounds, nodes);
        }
        if (nodes.length > 0) {
          let canvas = value3.canvas,
            result = canvas.save();
          try {
            let value8 = value.renderZoom * this.frame.pixelRatio,
              value9 = (value.tileX - (value.tileX & 1)) * 256,
              value10 = (value.tileY - (value.tileY & 1)) * 256;
            this.blockTransform.set(value8, 0, 0, value8, -value9, -value10);
            let paintJob = this.paintJob;
            paintJob.nodes = nodes;
            paintJob.width = value3.size;
            paintJob.height = value3.size;
            paintJob.backgroundColor = this.latestBackground;
            let skiaRenderer = this.sceneManager.skiaRenderer,
              currentJob = skiaRenderer.currentJob,
              inheritedOpacity = skiaRenderer.inheritedOpacity;
            skiaRenderer.currentJob = paintJob;
            skiaRenderer.inheritedOpacity = 1;
            try {
              let nextNode = arg1.nextNode;
              if (ownEngineEnabled()) {
                value5 = this.ownPainter.render(
                  skiaRenderer, canvas, paintJob, value8, Ow.Canvas, nextNode, arg2,
                );
              } else for (
                nextNode === 0 && canvas.clear(paintJob.backgroundColor),
                  canvas.concat(this.blockTransform.toArray(skiaRenderer.matrixArrayScratch)),
                  value5 = nextNode;
                value5 < nodes.length && !(value2 && value5 > nextNode && this.nowMs > arg2);
                value5++
              ) {
                let value11 = nodes[value5];
                value11.destroyed ||
                  (canvas.save(),
                  value11.render(skiaRenderer, canvas, blockWorldBounds, value8, Ow.Canvas),
                  canvas.restore());
              }
            } finally {
              skiaRenderer.currentJob = currentJob;
              skiaRenderer.inheritedOpacity = inheritedOpacity;
            }
          } catch (error) {
            v2(error);
            value5 = nodes.length;
          } finally {
            canvas.restoreToCount(result);
          }
        }
      } finally {
        assetManager.endFrame();
      }
      if (
        (nodes.length > 0 && this.sceneManager.skiaRenderer.canvas.grContext?.flush(),
        value5 < nodes.length && ((value6 = false), (arg1.nextNode = value5)),
        value6 && nodes.length > 0)
      ) {
        value7 = value3.surface.makeImageSnapshot();
        for (let number2 = 0; number2 < 4; number2++) {
          let value8 = tiles[number2];
          if (value8 != null) {
            let value9 = false;
            for (let value10 of nodes)
              if (value10.getVisualWorldBounds().intersects(value8.worldBounds)) {
                value9 = true;
                break;
              }
            if (value9) {
              let value10 = (number2 & 1) * 256,
                value11 = (number2 >> 1) * 256,
                atlas = value8.atlas,
                result = atlas.slotX(value8.slotIndex),
                result2 = atlas.slotY(value8.slotIndex);
              atlas.canvas.drawImageRect(
                value7,
                [value10, value11, value10 + 256, value11 + 256],
                [result, result2, result + 256, result2 + 256],
                this.replacePaint,
                false,
                q.FilterMode.Nearest,
                q.MipmapMode.None,
              );
              number |= 1 << number2;
            }
            if (value8 !== value) {
              let demands = value8.assetConsumer.demands;
              demands.clear();
              for (let [value10, value11] of value.assetConsumer.demands) demands.set(value10, value11);
            }
          }
        }
      }
      return value6;
    } catch (error) {
      v2(error);
      value6 = true;
      return true;
    } finally {
      if (value6) {
        nodes.length = 0;
        arg1.nextNode = 0;
        for (let number2 = 0; number2 < 4; number2++) {
          let value8 = tiles[number2];
          value8 != null && !(number & (1 << number2)) && this.releaseSlot(value8);
        }
      }
      value7?.delete();
    }
  }
  documentBounds(arg1) {
    let activePage = this.sceneManager.activePage,
      value = false;
    for (let value2 of activePage.isolatedChildren()) {
      let visualWorldBounds = value2.getVisualWorldBounds();
      value ? arg1.unionBounds(visualWorldBounds) : (arg1.copyFrom(visualWorldBounds), (value = true));
    }
    return value;
  }
  allowsPrefetch() {
    let sceneManager = this.sceneManager,
      page = sceneManager?.activePage;
    if (!page) return true;
    let invalidation = this.tileCache.invalidationNumber;
    if (this.prefetchPage === page && this.prefetchInvalidation === invalidation)
      return this.prefetchAllowed;
    this.prefetchPage = page;
    this.prefetchInvalidation = invalidation;
    let count = 0,
      huge = false,
      stack = [page];
    while (stack.length && !huge) {
      let children = stack.pop().children;
      count += children.length;
      if (count > 20000) {
        huge = true;
        break;
      }
      for (let index = 0; index < children.length; index++)
        children[index].children.length > 0 && stack.push(children[index]);
    }
    this.prefetchAllowed = !huge;
    return this.prefetchAllowed;
  }
  hasNodesIn(arg1) {
    return ownScene.occupied(this.sceneManager.activePage, arg1);
  }
  paintDownsample(arg1, arg2) {
    if (this.resampleSurface == null) {
      this.releaseSlot(arg1);
      return;
    }
    let demands = arg1.assetConsumer.demands;
    demands.clear();
    for (let value of arg2) {
      let value2 = arg1.renderZoom / value.renderZoom;
      for (let [value3, value4] of value.assetConsumer.demands) {
        let result = demands.get(value3);
        result ?? ((result = new YIe()), demands.set(value3, result));
        result.dimension = Math.max(result.dimension, value4.dimension * value2);
        for (let value5 of value4.nodes) result.nodes.push(value5);
      }
    }
    try {
      let canvas = this.resampleSurface.canvas;
      canvas.clear(this.latestBackground);
      for (let number = 0; number < 4; number++) {
        let value = arg2[number],
          atlas2 = value.atlas;
        if (atlas2 != null) {
          let value2 = number & 1,
            value3 = (number >> 1) & 1,
            result3 = atlas2.slotX(value.slotIndex),
            result4 = atlas2.slotY(value.slotIndex);
          canvas.drawImageRect(
            atlas2.snapshot(),
            [result3, result4, result3 + 256, result4 + 256],
            [value2 * 128, value3 * 128, (value2 + 1) * 128, (value3 + 1) * 128],
            this.replacePaint,
            false,
            q.FilterMode.Linear,
            q.MipmapMode.None,
          );
        }
      }
      this.releaseAtlasSnapshots();
      let atlas = arg1.atlas,
        result = atlas.slotX(arg1.slotIndex),
        result2 = atlas.slotY(arg1.slotIndex);
      this.resampleSurface.surface.draw(
        atlas.canvas,
        result,
        result2,
        q.FilterMode.Nearest,
        q.MipmapMode.None,
        this.replacePaint,
      );
    } catch (error) {
      v2(error);
      this.releaseSlot(arg1);
    } finally {
      this.releaseAtlasSnapshots();
    }
  }
  releaseAtlasSnapshots() {
    for (let value of this.atlases) value.releaseSnapshot();
  }
  compositeTiles(arg1, arg2) {
    let number = 0;
    this.pixelGridEffect != null && (number = arg2);
    this.tileCache.shownInvalidationNumber >= this.backgroundInvalidation &&
      (this.shownBackground = this.latestBackground);
    let compositor = this.compositor;
    try {
      compositor.compositeTiles(this.scheduler.pyramidZoom, this.scheduler.exactZoom);
      compositor.drawCount === 0 && arg1.clear(this.shownBackground);
      let frame = this.frame,
        minX = frame.view.minX,
        minY = frame.view.minY,
        value = frame.zoom * frame.pixelRatio,
        draws = compositor.draws;
      for (let number2 = 0; number2 < compositor.drawCount; number2++) {
        let value2 = draws[number2],
          value3 = (value2.minX - minX) * value,
          value4 = (value2.minY - minY) * value,
          value5 = (value2.maxX - minX) * value,
          value6 = (value2.maxY - minY) * value,
          tile = value2.tile,
          atlas = tile?.atlas;
        if (tile != null && atlas != null) {
          let result = atlas.slotX(tile.slotIndex),
            result2 = atlas.slotY(tile.slotIndex),
            worldBounds = tile.worldBounds,
            value7 = (worldBounds.minX - minX) * value,
            value8 = (worldBounds.minY - minY) * value,
            value9 = (worldBounds.maxX - minX) * value,
            value10 = (worldBounds.maxY - minY) * value;
          number > 0
            ? this.drawPixelGridRect(
                arg1,
                number,
                atlas.shader(),
                result,
                result2,
                result + 256,
                result2 + 256,
                value7,
                value8,
                value9,
                value10,
                value3,
                value4,
                value5,
                value6,
              )
            : (arg1.save(),
              arg1.clipRect([value3, value4, value5, value6], q.ClipOp.Intersect, false),
              arg1.drawImageRect(
                atlas.snapshot(),
                [result, result2, result + 256, result2 + 256],
                [value7, value8, value9, value10],
                this.replacePaint,
                false,
                q.FilterMode.Linear,
                q.MipmapMode.None,
              ),
              arg1.restore());
        } else {
          let shownBackground = this.shownBackground;
          number > 0
            ? ((this.pixelGridBackground ??= q.Shader.MakeColor(shownBackground)),
              this.drawPixelGridRect(
                arg1,
                number,
                this.pixelGridBackground,
                0,
                0,
                1,
                1,
                value3,
                value4,
                value5,
                value6,
                value3,
                value4,
                value5,
                value6,
              ))
            : (this.backgroundPaint.setColorComponents(
                shownBackground[0],
                shownBackground[1],
                shownBackground[2],
                shownBackground[3],
              ),
              arg1.drawRect4f(value3, value4, value5, value6, this.backgroundPaint));
        }
      }
    } catch (error) {
      v2(error);
      arg1.clear(this.shownBackground);
    } finally {
      this.releaseAtlasSnapshots();
      this.pixelGridBackground != null &&
        (this.pixelGridBackground.delete(), (this.pixelGridBackground = void 0));
    }
    {
      let tileCache = this.tileCache,
        visibleConsumers = this.visibleConsumers;
      visibleConsumers.length = 0;
      let changeInProgress = tileCache.changeInProgress;
      for (let firstDrawn = compositor.firstDrawn; firstDrawn != null; firstDrawn = firstDrawn.drawnNext)
        if ((visibleConsumers.push(firstDrawn.assetConsumer), changeInProgress)) {
          let result2 = tileCache.find(
            OC.Latest,
            firstDrawn.renderZoom,
            firstDrawn.tileX,
            firstDrawn.tileY,
          );
          result2 != null && result2 !== firstDrawn && visibleConsumers.push(result2.assetConsumer);
        }
      let displayZoom = this.scheduler.displayZoom,
        visibleCells = this.visibleCells,
        frame = this.frame,
        result = visibleCells.collect(frame.view, displayZoom, frame.pixelRatio);
      for (let number2 = 0; number2 < result; number2++) {
        let value = visibleCells.coords[number2],
          result2 = tileCache.find(OC.Latest, displayZoom, value.x, value.y);
        result2 != null &&
          result2.drawnComposite !== compositor.compositeNumber &&
          visibleConsumers.push(result2.assetConsumer);
      }
    }
  }
  drawPixelGridRect(
    arg1,
    arg2,
    arg3,
    arg4,
    arg5,
    arg6,
    arg7,
    arg8,
    arg9,
    arg10,
    arg11,
    arg12,
    arg13,
    arg14,
    arg15,
  ) {
    let frame = this.frame,
      minX = frame.view.minX,
      minY = frame.view.minY,
      value = frame.zoom * frame.pixelRatio,
      result = this.pixelGridEffect.makeShaderWithChildren(
        [
          arg2,
          arg8,
          arg9,
          arg10,
          arg11,
          arg4,
          arg5,
          arg6,
          arg7,
          (Math.floor(minX) - minX) * value,
          (Math.floor(minY) - minY) * value,
          value,
        ],
        [arg3],
      );
    this.pixelGridPaint.setShader(result);
    arg1.drawRect4f(arg12, arg13, arg14, arg15, this.pixelGridPaint);
    this.pixelGridPaint.setShader(void 0);
    result.delete();
  }
  readPixel(arg1, arg2) {
    let shownBackground = this.shownBackground,
      value = new Uint8Array([
        Math.round(shownBackground[0] * 255),
        Math.round(shownBackground[1] * 255),
        Math.round(shownBackground[2] * 255),
        255,
      ]),
      result = this.sceneManager.camera.toWorld(arg1, arg2),
      result2 = this.compositor.findDrawnTile(result.x, result.y),
      atlas = result2?.atlas;
    if (result2 == null || atlas == null) return value;
    let value2 = result2.renderZoom * this.frame.pixelRatio,
      value3 = result.x - result2.worldBounds.minX,
      value4 = result.y - result2.worldBounds.minY,
      result3 = Math.min(255, Math.max(0, Math.floor(value3 * value2))),
      result4 = Math.min(255, Math.max(0, Math.floor(value4 * value2))),
      result5 = atlas.slotX(result2.slotIndex),
      result6 = atlas.slotY(result2.slotIndex);
    return atlas.surface.getCanvas().readPixels(result5 + result3, result6 + result4, {
      width: 1,
      height: 1,
      colorType: q.ColorType.RGBA_8888,
      alphaType: q.AlphaType.Opaque,
      colorSpace: q.ColorSpace.SRGB,
    });
  }
};
var Y0t = `
  uniform shader content;
  uniform half gridAlpha;
  uniform float4 dstRect;
  uniform float4 srcRect;
  uniform float2 gridOrigin;
  uniform float gridSpacing;

  half4 main(float2 coord) {
    float2 p = sk_FragCoord.xy;
    float2 t = (p - dstRect.xy) / (dstRect.zw - dstRect.xy);
    float2 uv = clamp(mix(srcRect.xy, srcRect.zw, t), srcRect.xy + 0.5, srcRect.zw - 0.5);
    half4 color = content.eval(uv);
    if (color.a <= 0.0) {
      return color;
    }

    float2 f = fract((p - gridOrigin) / gridSpacing);
    float2 cov = clamp(1.0 - min(f, 1.0 - f) * gridSpacing, 0.0, 1.0);
    half line = half(max(cov.x, cov.y)) * gridAlpha;

    half3 rgb = color.rgb / color.a;
    half luminance = dot(toLinearSrgb(rgb), half3(0.2126, 0.7152, 0.0722));
    half3 lineColor = luminance > 0.1791287847 ? rgb * 0.85 : mix(rgb, half3(1), 0.15);

    return half4(mix(color.rgb, lineColor * color.a, line), color.a);
  }
`;
function X0t(arg1, arg2) {
  return arg1[0] === arg2[0] && arg1[1] === arg2[1] && arg1[2] === arg2[2] && arg1[3] === arg2[3];
}

var Z0t = {
  type: `async`,
  importFFI: () =>
    O3(
      () => import(`./ffi.js`).then((result) => result.QuickJSAsyncFFI),
      __vite__mapDeps([0, 1]),
      import.meta.url,
    ),
  importModuleLoader: () =>
    O3(
      () => import(`./emscripten-module.browser.js`).then((result) => result.default),
      [],
      import.meta.url,
    ),
};
var Q0t = {
  type: `sync`,
  importFFI: () =>
    O3(() => import(`./ffi2.js`).then((result) => result.QuickJSFFI), [], import.meta.url),
  importModuleLoader: () =>
    O3(
      () => import(`./emscripten-module2.browser.js`).then((result) => result.default),
      [],
      import.meta.url,
    ),
};
async function $0t(arg1) {
  let result = LC(await arg1),
    [value, value2, { QuickJSWASMModule: value3 }] = await Promise.all([
      result.importModuleLoader().then(LC),
      result.importFFI(),
      O3(() => import(`./module-ES6BEMUI.js`).then(LC), __vite__mapDeps([2, 3, 1]), import.meta.url),
    ]),
    value4 = await value();
  value4.type = `sync`;
  return new value3(value4, new value2(value4));
}

async function evt(arg1) {
  let result = LC(await arg1),
    [value, value2, { QuickJSAsyncWASMModule: value3 }] = await Promise.all([
      result.importModuleLoader().then(LC),
      result.importFFI(),
      O3(
        () => import(`./module-asyncify-2EFITU5U.js`).then(LC),
        __vite__mapDeps([4, 3, 1]),
        import.meta.url,
      ),
    ]),
    value4 = await value();
  value4.type = `async`;
  return new value3(value4, new value2(value4));
}

function LC(arg1) {
  return arg1 && `default` in arg1 && arg1.default
    ? arg1.default && `default` in arg1.default && arg1.default.default
      ? arg1.default.default
      : arg1.default
    : arg1;
}

var tvt = class {
  async getSyncModule() {
    return this.syncModule == null
      ? this.syncModulePromise == null
        ? ((this.syncModulePromise = $0t(Q0t)),
          (this.syncModule = await this.syncModulePromise),
          (this.syncModulePromise = void 0),
          this.syncModule)
        : this.syncModulePromise
      : this.syncModule;
  }
  async getAsyncModule() {
    return evt(Z0t);
  }
};
function nvt(arg1) {
  switch (arg1) {
    case 0:
      return `identifier`;
    case 1:
      return `number`;
    case 2:
      return `string`;
    case 3:
      return `hash literal`;
    case 4:
      return `'('`;
    case 5:
      return `')'`;
    case 6:
      return `','`;
    case 7:
      return `':'`;
    case 8:
      return `'='`;
    case 9:
      return `'true'`;
    case 10:
      return `'false'`;
    case 11:
      return `end of input`;
    default:
      throw Error(`Unhandled token kind: ${arg1}`);
  }
}

function rvt(arg1) {
  return (
    arg1 === ` ` ||
    arg1 === `	` ||
    arg1 ===
      `
` ||
    arg1 === `\r`
  );
}

function RC(arg1) {
  return arg1 >= `0` && arg1 <= `9`;
}

function ivt(arg1) {
  return RC(arg1) || (arg1 >= `a` && arg1 <= `f`) || (arg1 >= `A` && arg1 <= `F`);
}

function avt(arg1) {
  return (arg1 >= `a` && arg1 <= `z`) || (arg1 >= `A` && arg1 <= `Z`) || arg1 === `_`;
}

function ovt(arg1) {
  return avt(arg1) || RC(arg1);
}

function svt(arg1) {
  return hvt.has(arg1);
}

var cvt = class {
  constructor(arg1) {
    this.pos = 0;
    this.line = 1;
    this.column = 1;
    this.peeked = void 0;
    this.source = arg1;
  }
  peek() {
    this.peeked ??= this.read();
    return this.peeked;
  }
  next() {
    if (this.peeked != null) {
      let peeked = this.peeked;
      this.peeked = void 0;
      return peeked;
    }
    return this.read();
  }
  eatWhitespace() {
    for (; this.pos < this.source.length && rvt(this.source[this.pos]); ) this.advance();
  }
  advance() {
    this.source[this.pos] ===
    `
`
      ? (this.line++, (this.column = 1))
      : this.column++;
    this.pos++;
  }
  advanceBy(arg1) {
    for (let number = 0; number < arg1; number++) this.advance();
  }
  matchesKeyword(arg1) {
    if (this.source.length - this.pos < arg1.length) return false;
    for (let number = 0; number < arg1.length; number++)
      if (this.source[this.pos + number] !== arg1[number]) return false;
    let value = this.source[this.pos + arg1.length];
    return value == null || !ovt(value);
  }
  makeToken(arg1, arg2, arg3, arg4, arg5) {
    return {
      kind: arg1,
      value: arg2,
      pos: arg3,
      line: arg4,
      column: arg5,
    };
  }
  read() {
    this.eatWhitespace();
    let pos = this.pos,
      line = this.line,
      column = this.column;
    if (this.pos >= this.source.length) return this.makeToken(11, ``, pos, line, column);
    let value = this.source[this.pos];
    if (value === `(`) return (this.advance(), this.makeToken(4, `(`, pos, line, column));
    if (value === `)`) return (this.advance(), this.makeToken(5, `)`, pos, line, column));
    if (value === `,`) return (this.advance(), this.makeToken(6, `,`, pos, line, column));
    if (value === `:`) return (this.advance(), this.makeToken(7, `:`, pos, line, column));
    if (value === `=`) return (this.advance(), this.makeToken(8, `=`, pos, line, column));
    if (value === `"`) return this.parseString(pos, line, column);
    if (value === `#`) return this.parseColor(pos, line, column);
    if (value === `-` || value === `.` || RC(value)) return this.parseNumber(value, pos, line, column);
    if (this.matchesKeyword(`true`))
      return (this.advanceBy(4), this.makeToken(9, `true`, pos, line, column));
    if (this.matchesKeyword(`false`))
      return (this.advanceBy(5), this.makeToken(10, `false`, pos, line, column));
    if (avt(value)) return this.parseIdent(pos, line, column);
    throw new VC(`Unexpected character '${value}'`);
  }
  parseString(arg1, arg2, arg3) {
    this.advance();
    let text = ``;
    for (; this.pos < this.source.length && this.source[this.pos] !== `"`; ) {
      let value = this.source[this.pos];
      value === `\\` && this.pos + 1 < this.source.length
        ? ((text += this.source[this.pos + 1]), this.advance(), this.advance())
        : ((text += value), this.advance());
    }
    if (this.pos >= this.source.length) throw new VC(`Unterminated string`);
    this.advance();
    return this.makeToken(2, text, arg1, arg2, arg3);
  }
  parseColor(arg1, arg2, arg3) {
    for (this.advance(); this.pos < this.source.length && ivt(this.source[this.pos]); ) this.advance();
    if (this.pos === arg1 + 1) throw new VC(`Expected hex digits after '#'`);
    return this.makeToken(3, this.source.slice(arg1, this.pos), arg1, arg2, arg3);
  }
  parseNumber(arg1, arg2, arg3, arg4) {
    for (
      (arg1 === `-` || arg1 === `.`) && this.advance();
      this.pos < this.source.length && RC(this.source[this.pos]);

    )
      this.advance();
    if (this.pos < this.source.length && this.source[this.pos] === `.`)
      for (this.advance(); this.pos < this.source.length && RC(this.source[this.pos]); ) this.advance();
    let result = this.source.slice(arg2, this.pos);
    if (result === `-` || result === `.`) throw new VC(`Invalid number '${result}'`);
    return this.makeToken(1, result, arg2, arg3, arg4);
  }
  parseIdent(arg1, arg2, arg3) {
    for (this.advance(); this.pos < this.source.length && ovt(this.source[this.pos]); ) this.advance();
    return this.makeToken(0, this.source.slice(arg1, this.pos), arg1, arg2, arg3);
  }
};
function zC(arg1) {
  return arg1.value.length > 0 ? `'${arg1.value}'` : nvt(arg1.kind);
}

var lvt = class {
  constructor(arg1) {
    this.lexer = new cvt(arg1);
  }
  parseInputDirective() {
    let result = this.lexer.next();
    if (result.kind !== 0) throw new VC(`@input must start with a name, got ${zC(result)}`);
    let value = result.value;
    this.expect(7, `@input '${value}'`);
    let result2 = this.lexer.next();
    if (result2.kind !== 0) throw new VC(`@input '${value}' is missing a type`);
    let items = [],
      value2 = new Map();
    this.lexer.peek().kind === 4 && (this.lexer.next(), this.parseArgList(value, items, value2));
    let value3;
    this.lexer.peek().kind === 8 && (this.lexer.next(), (value3 = this.lexer.next()));
    let result3 = this.lexer.peek();
    if (result3.kind !== 11)
      throw new VC(`@input '${value}' has unexpected trailing token ${zC(result3)}`);
    return {
      label: value,
      typeToken: result2,
      positional: items,
      named: value2,
      defaultToken: value3,
    };
  }
  parseArgList(arg1, arg2, arg3) {
    if (this.lexer.peek().kind === 5) this.lexer.next();
    else {
      for (;;) {
        let result = this.lexer.next();
        if (result.kind === 0 && this.lexer.peek().kind === 8) {
          this.lexer.next();
          let result2 = this.lexer.next();
          if (!uvt(result2))
            throw new VC(`@input '${arg1}' arg '${result.value}' must be a literal, got ${zC(result2)}`);
          arg3.set(result.value, {
            nameToken: result,
            valueToken: result2,
          });
        } else {
          if (!uvt(result)) throw new VC(`@input '${arg1}' arg must be a literal, got ${zC(result)}`);
          arg2.push(result);
        }
        if (this.lexer.peek().kind === 6) this.lexer.next();
        else break;
      }
      this.expect(5, `@input '${arg1}' arg list`);
    }
  }
  expect(arg1, arg2) {
    let result = this.lexer.next();
    if (result.kind !== arg1) throw new VC(`${arg2}: expected ${nvt(arg1)}, got ${zC(result)}`);
    return result;
  }
};
function uvt(arg1) {
  return (
    arg1.kind === 1 ||
    arg1.kind === 2 ||
    arg1.kind === 3 ||
    arg1.kind === 0 ||
    arg1.kind === 9 ||
    arg1.kind === 10
  );
}

function dvt(arg1) {
  let { label, typeToken, positional, named, defaultToken } = arg1;
  if (!svt(typeToken.value))
    throw new VC(`Invalid @input type '${typeToken.value}'. Must be one of: ${[...hvt].join(`, `)}`);
  let value = typeToken.value;
  switch (value) {
    case `number`: {
      fvt(label, value, positional);
      let options = {
        type: `number`,
        label,
        defaultValue: 0,
      };
      for (let [value2, value3] of named) {
        if (value2 !== `min` && value2 !== `max`)
          throw new VC(`@input number '${label}' has unknown arg '${value2}'. Valid args: min, max`);
        if (value3.valueToken.kind !== 1)
          throw new VC(
            `@input number '${label}' arg '${value2}' must be a number, got ${zC(value3.valueToken)}`,
          );
        options[value2] = parseFloat(value3.valueToken.value);
      }
      if (defaultToken != null) {
        if (defaultToken.kind !== 1)
          throw new VC(`@input '${label}' default must be a number, got ${zC(defaultToken)}`);
        options.defaultValue = parseFloat(defaultToken.value);
      }
      return options;
    }
    case `string`: {
      BC(label, value, positional, named);
      let text = ``;
      if (defaultToken != null) {
        if (defaultToken.kind !== 2)
          throw new VC(
            `@input '${label}' string default must be a quoted string, got ${zC(defaultToken)}`,
          );
        text = defaultToken.value;
      }
      return {
        type: `string`,
        label,
        defaultValue: text,
      };
    }
    case `boolean`: {
      BC(label, value, positional, named);
      let value2 = false;
      if (defaultToken != null) {
        if (defaultToken.kind === 9) value2 = true;
        else if (defaultToken.kind === 10) value2 = false;
        else
          throw new VC(`@input '${label}' default must be 'true' or 'false', got ${zC(defaultToken)}`);
      }
      return {
        type: `boolean`,
        label,
        defaultValue: value2,
      };
    }
    case `color`: {
      BC(label, value, positional, named);
      let text = `#000000`;
      if (defaultToken != null) {
        if (defaultToken.kind !== 3 && defaultToken.kind !== 2)
          throw new VC(
            `@input '${label}' color default must be a hex literal like #RRGGBB, got ${zC(defaultToken)}`,
          );
        text = defaultToken.value;
      }
      return {
        type: `color`,
        label,
        defaultValue: text,
      };
    }
    case `ref`: {
      BC(label, value, positional, named);
      let text = ``;
      if (defaultToken != null) {
        if (defaultToken.kind !== 2 && defaultToken.kind !== 0)
          throw new VC(
            `@input '${label}' ref default must be an identifier or quoted string, got ${zC(defaultToken)}`,
          );
        text = defaultToken.value;
      }
      return {
        type: `ref`,
        label,
        defaultValue: text,
      };
    }
    case `enum`: {
      if (named.size > 0) throw new VC(`@input enum '${label}' does not accept named arguments`);
      if (positional.length === 0)
        throw new VC(`@input enum '${label}' must specify at least one option`);
      let items = [];
      for (let value3 of positional) {
        if (value3.kind !== 2)
          throw new VC(`@input enum '${label}' option must be a quoted string, got ${zC(value3)}`);
        items.push(value3.value);
      }
      let value2 = items[0];
      if (defaultToken != null) {
        if (defaultToken.kind !== 2)
          throw new VC(
            `@input '${label}' enum default must be a quoted string, got ${zC(defaultToken)}`,
          );
        if (!items.includes(defaultToken.value))
          throw new VC(
            `@input enum '${label}' default '${defaultToken.value}' is not one of the options`,
          );
        value2 = defaultToken.value;
      }
      return {
        type: `enum`,
        label,
        defaultValue: value2,
        options: items,
      };
    }
    default:
      throw Error(`Unhandled input type: ${value}`);
  }
}

function fvt(arg1, arg2, arg3) {
  if (arg3.length > 0) throw new VC(`@input ${arg2} '${arg1}' does not accept positional arguments`);
}

function BC(arg1, arg2, arg3, arg4) {
  if (arg3.length > 0 || arg4.size > 0)
    throw new VC(`@input '${arg1}' of type '${arg2}' does not accept arguments`);
}

function pvt(arg1) {
  let options = {
      inputs: new Map(),
    },
    value = /\/\*\*([\s\S]*?)\*\//g,
    result = value.exec(arg1);
  for (; result != null; ) {
    let result2 = result[1].split(`
`);
    for (let value2 of result2) {
      let result3 = value2.replace(/^\s*\*\s?/, ``).trim();
      if (result3.length === 0) continue;
      let result4 = result3.match(/^@(\w+)\s*(.*)$/);
      if (result4 == null) continue;
      let value3 = result4[1],
        result5 = result4[2].trim();
      if (value3 === `schema`) options.schemaVersion = result5;
      else if (value3 === `input`) {
        let result6 = dvt(new lvt(result5).parseInputDirective());
        options.inputs.set(result6.label, result6);
      }
    }
    result = value.exec(arg1);
  }
  return options;
}

export { AgentCursorManager, EC, J0t, h0t, pvt, tvt };
