import { ownEngineEnabled } from "../app/engine-mode.js";
import workerSource from "../workers/image-stitch.worker.js";
import {
  $2,
  $5,
  $Ze,
  A6,
  B3,
  Bb,
  Bx,
  Cn,
  Cx,
  E6,
  EC,
  Ee,
  Ex,
  FS,
  frt,
  Gb,
  Gx,
  H6,
  Hb,
  I6,
  Ib,
  KXe,
  Lb,
  Logger,
  M3,
  O4t,
  O6,
  Oe,
  P6,
  Q3,
  Q4,
  Qb,
  Rb,
  S6,
  SceneNode,
  Sn,
  Sx,
  T6,
  W6,
  TextNode,
  Vb,
  Wtt,
  Wx,
  X3,
  YBe,
  YC,
  Z4t,
  ZGe,
  ZWe,
  ZXe,
  Zx,
  _3,
  _4t,
  _6,
  a3t,
  a4,
  a7,
  c3,
  cursorColor,
  d3,
  d3t,
  dZe,
  defineMessages,
  e1,
  e4t,
  eT,
  f3,
  f6,
  fKe,
  fb,
  g4t,
  g6,
  h3,
  h6,
  i4,
  j4,
  k6,
  kXe,
  l3t,
  l4,
  lrt,
  lw,
  m3,
  m6,
  mw,
  mx,
  n6,
  o3,
  o3t,
  q,
  qx,
  r3t,
  r5,
  r6,
  rQe,
  s4,
  sUe,
  t6,
  u3,
  u6,
  v2,
  v6,
  w6,
  wx,
  x6,
  y3,
  z,
  z3,
  z6,
} from "../runtime.js";

var skiaRendererLogger = new Logger(`pencil-editor:skia-renderer`);
function Cw(arg1, arg2) {
  switch (arg2.property) {
    case `fills`:
      return arg1.localBounds();
    case `strokeFills`: {
      let result = arg1.localBounds().clone();
      arg1.unionStrokeBounds(result);
      return result;
    }
    case `effects`:
      return arg1.getVisualLocalBounds();
    default: {
      let property = arg2.property;
      throw Error(`Unknown shader binding: ${property}`);
    }
  }
}

var _3t = u6(cursorColor).slice(0, 3);
var v3t = `#30d15840`;
var y3t = `#ff9f0a66`;
var b3t = `#0a84ff2e`;
var x3t = `#ff453a66`;
var S3t = u6(v3t);
var C3t = u6(y3t);
var w3t = u6(b3t);
var T3t = u6(x3t);
var E3t = u6(`#00000040`);
var D3t = 0.45;
var O3t = 17;
var ww = new Float32Array(68);
var k3t = new Float32Array(O3t);
for (let number = 0; number < O3t; number++) {
  let value = number / 16;
  k3t[number] = value;
  ww[number * 4] = 1;
  ww[number * 4 + 1] = 1;
  ww[number * 4 + 2] = 1;
  ww[number * 4 + 3] = D3t * 0.5 * (1 - Math.cos(2 * Math.PI * value));
}
var A3t = 1600;
var Tw = 2 / Math.sqrt(5);
var Ew = 1 / Math.sqrt(5);
var Dw = new Float32Array([0, 0, 0, 0, 0, 0, 0, 0, 1]);
var Ow = (function (arg1) {
  arg1[(arg1.Canvas = 0)] = `Canvas`;
  arg1[(arg1.PDF = 1)] = `PDF`;
  arg1[(arg1.RasterImage = 2)] = `RasterImage`;
  arg1[(arg1.Prefetch = 3)] = `Prefetch`;
  arg1[(arg1.Backdrop = 4)] = `Backdrop`;
  return arg1;
})({});
function kw(arg1) {
  return arg1 === 0 || arg1 === 4;
}

var SkiaRenderer = class {
  get sdfRenderer() {
    this._sdfRenderer ||= new d3t(this.canvas.grContext);
    return this._sdfRenderer;
  }
  constructor(arg1, arg2) {
    this.checkerBoardEffect = void 0;
    this.skeletonShimmerShader = void 0;
    this.hatchEffect = void 0;
    this.hatchMatrix = new w6()
      .scale(5, 5)
      .rotate((135 * Math.PI) / 180)
      .toArray(new Float32Array(9));
    this.matrixArrayScratch = new Float32Array(9);
    this.silhouetteRenderer = new dZe();
    this.blurRenderer = new g4t(this);
    this.layerBlurRenderer = new a3t(this);
    this.analyticShadowRenderer = new e4t();
    this.shadowRenderer = new l3t(this);
    this.backgroundBlurRenderer = new _4t(this);
    this.currentJob = void 0;
    this.inheritedOpacity = 1;
    this.canvasDPI = 0;
    if (ownEngineEnabled()) {
      const { NavigationSurface } = require("../../../engine/own/navigation.mjs");
      this.navigationSurface = new NavigationSurface(T6.Color, W6, frt);
    }
    this.flashes = [];
    this.recoveredAbandonedContext = false;
    this.sceneManager = arg1;
    this.generatingEffects = new O4t(arg1);
    this.glassRenderer = new Z4t(this, arg1);
    this.canvasDPI = arg1.camera.pixelRatio;
    this.canvas = arg2;
    this.canvas.on(`context-restored`, () => {
      this.sceneManager.backdropManager.clear();
      this.sceneManager.assetManager.destroyAllAssets();
      this.sceneManager.sdfManager.clearTextures();
      this.sceneManager.tileRenderer.handleContextRestored();
      this._sdfRenderer?.destroy();
      this._sdfRenderer = void 0;
      this.resize();
      this.sceneManager.requestFrame();
    });
    this.canvas.on(`context-restore-failed`, (arg12) => {
      this.sceneManager.failRenderLoop(arg12);
    });
    this.fontManager = new kXe(arg1, true);
    this.fontManager.events.on(`fontsChanged`, () => {
      for (let value of arg1.scenegraph.getNodes()) value.onFontsChanged();
    });
    this.skeletonShimmerShader = q.Shader.MakeLinearGradient(
      [0, 0],
      [1, 0],
      ww,
      k3t,
      q.TileMode.Clamp,
      void 0,
      1,
    );
    this.checkerBoardEffect = q.RuntimeEffect.Make(`
      uniform float2 scale;
      uniform half4 color1;
      uniform half4 color2;

      half4 main(float2 coord) {
        float2 cell = floor(coord / scale);
        float checker = mod(cell.x + cell.y, 2.0);
        return checker < 0.5 ? color1 : color2;
      }
    `).effect;
    this.hatchEffect = q.RuntimeEffect.Make(`
      #version 300

      uniform float ratio;
      uniform half4 color1;
      uniform half4 color2;

      inline float smoothbump(float a, float b, float x) {
        return smoothstep(a, b, abs(x));
      }

      half4 main(float2 coord) {
        float bump = fract(coord.x) * 2.0 - 1.0;
        float pixel = fwidth(coord.x * 2.0);
        return mix(color1, color2, smoothbump(ratio - 0.5 * pixel, ratio + 0.5 * pixel, bump));
      }
    `).effect;
  }
  destroy() {
    if (ownEngineEnabled()) this.navigationSurface.destroy();
    this.checkerBoardEffect?.delete();
    this.skeletonShimmerShader?.delete();
    this.hatchEffect?.delete();
    this._sdfRenderer?.destroy();
    this._sdfRenderer = void 0;
    this.shadowRenderer.destroy();
    this.analyticShadowRenderer.destroy();
    this.generatingEffects.destroy();
    this.blurRenderer.destroy();
    this.glassRenderer.destroy();
    this.silhouetteRenderer.destroy();
    this.surface && this.surface.delete();
    this.fontManager.destroy();
    this.canvas.destroy();
  }
  resize() {
    if (this.canvas.isContextLost || this.sceneManager.renderLoopStopped) return;
    let camera = this.sceneManager.camera,
      result = Math.floor(camera.screenWidth * camera.pixelRatio),
      result2 = Math.floor(camera.screenHeight * camera.pixelRatio);
    if (
      this.canvasDPI === camera.pixelRatio &&
      this.canvas.initialized &&
      result <= this.canvas.width &&
      result2 <= this.canvas.height
    ) {
      this.render();
      return;
    }
    this.canvasDPI !== camera.pixelRatio && this.sceneManager.sdfManager.clearTextures();
    this.canvasDPI = camera.pixelRatio;
    this.canvas.resize(
      result,
      result2,
      this.sceneManager.camera.screenWidth,
      this.sceneManager.camera.screenHeight,
    );
    this.surface && this.surface.delete();
    let result3 = this.canvas.createSurface();
    if (!result3) throw Error(`Unable to create a sufrace from skia.`);
    this.surface = result3;
    this.surfaceCanvas = result3.getCanvas();
    this.render();
  }
  setActive(arg1) {
    if (ownEngineEnabled() && !arg1) this.navigationSurface.destroy();
    this.canvas.setActive(arg1);
    this.resize();
  }
  render() {
    if (mx || this.sceneManager.renderLoopStopped || this.canvas.isContextLost) return;
    let documentLoadState = this.sceneManager.documentLoadState;
    switch (documentLoadState) {
      case lw.Opening:
      case lw.Preparing:
        return;
      case lw.Reopening:
      case lw.Ready:
        break;
      default:
        throw Error(`Unhandled document load state: ${documentLoadState}`);
    }
    if (ownEngineEnabled() && this.navigationSurface.render(this.sceneManager, this.canvas.htmlCanvas)) return;
    this.sceneManager.assetManager.flushUploads(false);
    let surfaceCanvas = this.surfaceCanvas;
    this.sceneManager.tileRenderer.render(surfaceCanvas);
    let camera = this.sceneManager.camera;
    surfaceCanvas.save();
    surfaceCanvas.scale(camera.pixelRatio, camera.pixelRatio);
    surfaceCanvas.save();
    surfaceCanvas.concat(camera.worldTransform.toArray(this.matrixArrayScratch));
    this.sceneManager.renderBrowserShadow(this, surfaceCanvas);
    this.sceneManager.assetManager.beginFrame(this.sceneManager.assetManager.overlayConsumer);
    this.sceneManager.render(this, surfaceCanvas);
    this.sceneManager.assetManager.endFrame();
    this.sceneManager.assetManager.reconcileScreen(this.sceneManager.tileRenderer.visibleConsumers);
    let isPresenting = this.sceneManager.stateManager.isPresenting;
    isPresenting ||
      (this.sceneManager.config.data.animationsAndEffectsEnabled &&
        this.generatingEffects.render(surfaceCanvas),
      this.renderFlashes(),
      this.sceneManager.browserManager?.renderCaptureIndicators(this, surfaceCanvas));
    surfaceCanvas.restore();
    isPresenting
      ? this.sceneManager.setCanvasTooltip(void 0)
      : (this.sceneManager.renderScreenspace(this, surfaceCanvas),
        this.sceneManager.agentCursors.render(this, surfaceCanvas, 0));
    this.sceneManager.scrollbars.render(surfaceCanvas);
    surfaceCanvas.restore();
    this.surface.flush();
    this.canvas.grContext?.isAbandoned() &&
      (this.recoveredAbandonedContext
        ? this.sceneManager.failRenderLoop(
            Error(`Skia abandoned the GPU context again after recovering`),
          )
        : ((this.recoveredAbandonedContext = true),
          v2(Error(`Skia abandoned the GPU context after a failed flush`)),
          this.canvas.loseContext()));
  }
  renderFlashes() {
    if (!this.flashes.length) return;
    let surfaceCanvas = this.surfaceCanvas,
      zoom = this.sceneManager.camera.zoom,
      paint = new q.Paint();
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setStrokeJoin(q.StrokeJoin.Round);
    paint.setAntiAlias(true);
    let paint2 = new q.Paint();
    paint2.setStyle(q.PaintStyle.Fill);
    paint2.setAlphaf(0.5);
    for (let value = this.flashes.length - 1; value >= 0; value--) {
      let value2 = this.flashes[value];
      if (!value2.node.destroyed) {
        let worldBounds = value2.node.getWorldBounds();
        value2.x = worldBounds.x;
        value2.y = worldBounds.y;
        value2.width = worldBounds.width;
        value2.height = worldBounds.height;
      }
      if (value2.node.destroyed) {
        this.flashes.splice(value, 1);
        continue;
      }
      let result = Ee({
          longHold: value2.longHold,
          heightPx: value2.height,
        }),
        value3 = value2.color[0],
        value4 = value2.color[1],
        value5 = value2.color[2],
        number = 1,
        number2 = 1,
        value6 = this.sceneManager.currentTime - value2.startTime,
        value7 = result.attackMs + result.holdMs;
      if (value6 < 0) continue;
      if (value6 < result.attackMs) {
        let result4 = YBe(d3(0, value6 / result.attackMs, 1), 2);
        number2 = u3(result4, 0, 1, 1, 0);
        number = result4;
      } else if (value6 < value7) ((number = 1), (number2 = 0));
      else if (value6 < result.totalMs) {
        let result4 = d3(0, (value6 - value7) / result.releaseMs, 1);
        number2 = u3(m3(result4), 0, 1, 0, 0.1);
        number = 1 - m3(result4);
      } else {
        this.flashes.splice(value, 1);
        continue;
      }
      if (value2.width <= 1 || value2.height <= 1 || !this.sceneManager.isOnActivePage(value2.node))
        continue;
      let value8 = 5 + (30 * number2) / zoom,
        result2 = Math.max(0, value2.width + value8),
        result3 = Math.max(0, value2.height + value8),
        value9 = value2.x + (value2.width - result2) / 2,
        value10 = value2.y + (value2.height - result3) / 2,
        value11 = Math.min(value2.width, value2.height) < 20 ? 0 : 3,
        value12 = new Float32Array([
          value9,
          value10,
          value9 + result2,
          value10 + result3,
          value11,
          value11,
          value11,
          value11,
          value11,
          value11,
          value11,
          value11,
        ]);
      if (
        (paint.setStyle(q.PaintStyle.Stroke),
        paint.setStrokeWidth(value2.strokeWidth / zoom),
        paint.setColorComponents(value3, value4, value5, number),
        surfaceCanvas.drawRRect(value12, paint),
        value2.scanLine && value6 > result.scanDelayMs)
      ) {
        let result4 = d3(0, ((value6 - result.scanDelayMs) / result.scanMs) % result.scanRepeat, 1),
          value13 = result3,
          result5 = h3(-value13 / 2, result3 + value13 / 2, result4),
          value14 = value10 + result5 - value13 / 2,
          value15 = value10 + result5 + value13 / 2,
          result6 = q.Shader.MakeLinearGradient(
            [0, value14],
            [0, value15],
            new Float32Array([0, 0, 0, 0, value3, value4, value5, 0.4 * number]),
            void 0,
            q.TileMode.Repeat,
            void 0,
            1,
          );
        result6 && (paint2.setShader(result6), result6.delete());
        surfaceCanvas.save();
        surfaceCanvas.clipRRect(value12, q.ClipOp.Intersect, false);
        surfaceCanvas.drawRect4f(value9, value14, value9 + result2, value15, paint2);
        surfaceCanvas.restore();
      }
    }
    paint.delete();
    paint2.delete();
    this.sceneManager.requestFrame();
  }
  startFlashes(arg1, arg2) {
    let value = new Set();
    for (let value3 of arg1) value3.startTime === 1 / 0 && value.add(value3.node);
    let value2 = new Set();
    for (let value3 of arg1) {
      if (value3.startTime !== 1 / 0) continue;
      let value4 = false;
      for (let parent = value3.node.parent; parent != null && !value4; parent = parent.parent)
        value4 = value.has(parent);
      if (value4) value3.startTime = -1 / 0;
      else {
        value3.startTime = arg2;
        for (let parent = value3.node.parent; parent != null; parent = parent.parent) value2.add(parent);
      }
    }
    for (let value3 of this.flashes) {
      if (value.has(value3.node) || !Number.isFinite(value3.startTime) || value3.startTime >= arg2)
        continue;
      let result = value2.has(value3.node);
      for (let parent = value3.node.parent; parent != null && !result; parent = parent.parent)
        result = value.has(parent);
      if (!result) continue;
      let result2 = Ee({
          longHold: value3.longHold,
          heightPx: value3.height,
        }),
        value4 = result2.attackMs + result2.holdMs;
      arg2 - value3.startTime < value4 && (value3.startTime = arg2 - value4);
    }
  }
  addFlash(arg1) {
    if (mx) return;
    let value = new Set();
    for (let value6 of arg1.nodes) value6.isPage || value.add(value6);
    let value2;
    switch (arg1.cursorAction) {
      case EC.Read:
        value2 = true;
        break;
      case EC.Create:
      case EC.Update:
        value2 = false;
    }
    let items = [];
    for (let value6 of value) {
      let value7 = false;
      for (let parent = value6.parent; value2 && parent != null && !value7; parent = parent.parent)
        value7 = value.has(parent);
      value7 || items.push(value6);
    }
    if (items.length === 0) return;
    let value3 = arg1.agentId
        ? this.sceneManager.chatManager?.getAgentProfile(arg1.agentId)?.color
        : void 0,
      items2 = [],
      value4;
    for (let value6 of items) {
      let worldBounds = value6.getWorldBounds(),
        options = {
          node: value6,
          x: worldBounds.x,
          y: worldBounds.y,
          width: worldBounds.width,
          height: worldBounds.height,
          startTime: 1 / 0,
          color: arg1.color ?? value3 ?? _3t,
          longHold: arg1.longHold ?? false,
          strokeWidth: arg1.strokeWidth ?? 2,
          scanLine: false,
        };
      items2.push(options);
      this.flashes.push(options);
      (value4 == null || options.width * options.height > value4.width * value4.height) &&
        (value4 = options);
    }
    value2 && value4 != null && (value4.scanLine = true);
    let value5 = value2 && value4 != null ? value4.node : items[items.length - 1];
    (arg1.agentId != null &&
      this.sceneManager.agentCursors.queueGesture(arg1.agentId, arg1.cursorAction, value5, items2)) ||
      this.startFlashes(items2, performance.now());
    this.sceneManager.requestFrame();
  }
  renderFills(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, value = `fills`) {
    if (!arg3) return false;
    for (let [value2, value3] of arg3.entries()) {
      if (
        arg9 &&
        arg9.node === arg8 &&
        arg9.binding?.property === value &&
        arg9.binding.index === value2
      )
        return true;
      if (!value3.enabled) continue;
      let paint = new q.Paint();
      if (
        (paint.setAntiAlias(true),
        value3.blendMode && paint.setBlendMode(f6(value3.blendMode)),
        this.inheritedOpacity < 1)
      ) {
        let result = q.ColorFilter.MakeBlend([0, 0, 0, this.inheritedOpacity], q.BlendMode.DstIn);
        paint.setColorFilter(result);
        result.delete();
      }
      let type = value3.type;
      switch (type) {
        case T6.Color:
          (paint.setColor(u6(value3.color)), arg1.drawPath(arg2, paint));
          break;
        case T6.RadialGradient:
        case T6.AngularGradient:
        case T6.LinearGradient: {
          let result = r3t(value3, arg4, arg5);
          if (!result) break;
          paint.setShader(result);
          paint.setDither(true);
          paint.setAlphaf(value3.opacityPercent / 100);
          result.delete();
          arg1.drawPath(arg2, paint);
          break;
        }
        case T6.MeshGradient:
          (arg1.save(),
            arg1.clipPath(arg2, q.ClipOp.Intersect, true),
            paint.setAlphaf(value3.opacityPercent / 100),
            this.renderMeshGradient(paint, arg1, arg4, arg5, value3.columns, value3.rows, value3.points),
            arg1.restore());
          break;
        case T6.Shader: {
          if (!arg8) {
            paint.delete();
            continue;
          }
          let result = this.sceneManager.shaderManager.loadAssetForNode(value3.url, arg8),
            state = result.state;
          if (value3.url.length === 0 || state.status === `init` || state.status === `loading`) {
            let value4 = this.checkerBoardEffect?.makeShader([8, 8, 1, 1, 1, 1, 0, 0, 0, 1]);
            paint.setAlphaf(0.1);
            paint.setShader(value4);
            value4?.delete();
            arg1.drawPath(arg2, paint);
            arg1.save();
            arg1.clipPath(arg2, q.ClipOp.Intersect, true);
            paint.setShader(void 0);
            paint.setAlphaf(1);
            paint.setColorComponents(128 / 255, 128 / 255, 128 / 255, 1);
            paint.setStyle(q.PaintStyle.Stroke);
            paint.setStrokeWidth(2);
            arg1.drawPath(arg2, paint);
            arg1.restore();
          } else {
            let value4;
            switch (state.status) {
              case `loaded`:
                ((value4 = this.makeNodeShader(
                  arg8,
                  result,
                  state.metadata,
                  {
                    property: value,
                    index: value2,
                  },
                  value3,
                  arg6,
                  arg7,
                  () => this.sceneManager.sdfManager.getSDF(arg2, arg4, arg5, arg10),
                )),
                  paint.setAlphaf(value3.opacityPercent / 100));
                break;
              case `error`:
                break;
              case `destroyed`:
                paint.delete();
                continue;
              default: {
                let value5 = state;
                skiaRendererLogger.warn(`Missing shader status in Skia renderer:`, value5);
                break;
              }
            }
            if (value4) (paint.setShader(value4), value4.delete(), arg1.drawPath(arg2, paint));
            else {
              if (this.hatchEffect && arg6 > 0.2 * this.sceneManager.camera.pixelRatio) {
                let result2 = this.hatchEffect.makeShader(
                  [0.2, 1, 0, 0, 1, 0, 0, 0, 0],
                  this.hatchMatrix,
                );
                paint.setShader(result2);
                result2.delete();
              } else paint.setColor([1, 0, 0, 0.2]);
              arg1.drawPath(arg2, paint);
              arg1.save();
              arg1.clipPath(arg2, q.ClipOp.Intersect, true);
              paint.setShader(void 0);
              paint.setColorComponents(1, 0, 0, 1);
              paint.setStyle(q.PaintStyle.Stroke);
              paint.setStrokeWidth(2);
              arg1.drawPath(arg2, paint);
              arg1.restore();
            }
          }
          break;
        }
        case T6.Image:
          if (arg8 != null) {
            let result = this.sceneManager.assetManager.requestAsset(value3.url, arg8),
              value4 = arg7 === 0 && result.source.kind === l4.Producer,
              value5 = this.inheritedOpacity < 1 && (value4 || result.status.kind === i4.Unavailable);
            if (value5) {
              paint.setColorFilter(void 0);
              let paint2 = new q.Paint();
              paint2.setAlphaf(this.inheritedOpacity);
              arg1.saveLayer(paint2, arg2.computeTightBounds());
              paint2.delete();
            }
            switch (result.status.kind) {
              case i4.Resolved: {
                let value6 = new w6();
                O6(value3, value6);
                let value7 = new w6();
                k6(value3.mode, value6, arg4, arg5, result.status.width, result.status.height, value7);
                arg1.save();
                arg1.clipPath(arg2, q.ClipOp.Intersect, true);
                arg1.concat(value7.toArray(this.matrixArrayScratch));
                A6(value3) && arg1.clipRect([0, 0, 1, 1], q.ClipOp.Intersect, true);
                arg1.concat(value6.toArray(this.matrixArrayScratch));
                value7.append(value6);
                let value8 =
                    M3t(
                      value7.a,
                      value7.b,
                      value7.c,
                      value7.d,
                      result.status.width,
                      result.status.height,
                    ) * arg6,
                  result2 = this.sceneManager.assetManager.requestImage(result, value8);
                result2 != null &&
                  (paint.setAlphaf(value3.opacityPercent / 100),
                  arg1.drawImageRect(
                    result2,
                    [0, 0, result2.width(), result2.height()],
                    [0, 0, 1, 1],
                    paint,
                    true,
                    q.FilterMode.Linear,
                    this.canvas.grContext == null ? q.MipmapMode.Linear : q.MipmapMode.None,
                  ));
                arg1.restore();
                result2 != null &&
                  this.sceneManager.showAssetStats &&
                  arg7 === 0 &&
                  (paint.setShader(void 0),
                  result.detail.state === a4.Ready && result.detail.image === result2
                    ? paint.setColor(S3t)
                    : this.sceneManager.assetManager.isBaseTooSmall(result, value8)
                      ? paint.setColor(C3t)
                      : paint.setColor(w3t),
                  arg1.drawPath(arg2, paint));
                break;
              }
              case i4.Unavailable:
                if (this.checkerBoardEffect) {
                  let result2 = this.checkerBoardEffect.makeShader([8, 8, 1, 1, 1, 1, 0, 0, 0, 1]);
                  paint.setAlphaf(0.1);
                  paint.setShader(result2);
                  result2.delete();
                  arg1.drawPath(arg2, paint);
                  arg1.save();
                  arg1.clipPath(arg2, q.ClipOp.Intersect, true);
                  paint.setShader(void 0);
                  paint.setAlphaf(1);
                  paint.setColorComponents(128 / 255, 128 / 255, 128 / 255, 1);
                  paint.setStyle(q.PaintStyle.Stroke);
                  paint.setStrokeWidth(2);
                  arg1.drawPath(arg2, paint);
                  arg1.restore();
                }
                break;
              case i4.Unresolved:
                (this.sceneManager.assetManager.requestImage(result, Math.max(arg4, arg5) * arg6),
                  this.sceneManager.showAssetStats &&
                    arg7 === 0 &&
                    (paint.setShader(void 0), paint.setColor(T3t), arg1.drawPath(arg2, paint)));
                break;
              default: {
                let status = result.status;
                skiaRendererLogger.warn(`Missing image asset status in Skia renderer:`, status);
                break;
              }
            }
            value4 &&
              this.drawSkeleton(arg1, arg2, arg4, arg5, paint, this.sceneManager.animationTimeMs);
            value5 && arg1.restore();
          } else (paint.setColor([0, 0, 0, 1]), arg1.drawPath(arg2, paint));
          break;
        default: {
          let value4 = type;
          skiaRendererLogger.debug(`Missing fill type in Skia renderer:`, value4);
        }
      }
      paint.delete();
    }
    return false;
  }
  makeNodeShader(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    let result = arg1.localBounds(),
      result2 = Cw(arg1, arg4),
      width = result.width,
      height = result.height,
      result3 = Q4.MakeXYWH(
        result2.minX - result.minX,
        result2.minY - result.minY,
        result2.width,
        result2.height,
      ),
      value;
    switch (arg7) {
      case 0:
      case 4: {
        let value3 = this.sceneManager.camera.zoom * this.canvasDPI;
        for (value = this.canvasDPI; value > value3 * 2; ) value *= 0.5;
        break;
      }
      case 1:
      case 2:
      case 3:
        value = arg6;
        break;
      default:
        throw Error(`Unknown render type: ${arg7}`);
    }
    let value2 = new Uint8Array(arg3.uniformSize),
      items = [];
    for (let value3 of arg3.uniforms)
      switch (value3.type) {
        case `resolution`:
          arg2.writeUniform(value2, value3, [width, height]);
          break;
        case `time`:
          arg2.writeUniform(value2, value3, kw(arg7) ? arg1.animationTime : 0);
          break;
        case `mouse`:
          arg2.writeUniform(
            value2,
            value3,
            kw(arg7)
              ? [arg1.animationMouse.x - result.minX, height - (arg1.animationMouse.y - result.minY)]
              : [width / 2, height / 2],
          );
          break;
        case `sampler2D`:
        case `sdf`: {
          let value4, value5, value6;
          if (value3.type === `sdf`)
            ((value4 = arg8(value)), (value5 = q.TileMode.Clamp), (value6 = q.MipmapMode.None));
          else {
            let result5 = Wtt(value3, arg5.uniforms?.[value3.name]);
            if (
              ((value6 = value3.mipmap ? q.MipmapMode.Linear : q.MipmapMode.None),
              result5 === `pencil:object`)
            )
              ((value4 = this.sceneManager.backdropManager.getContent(arg1, arg4, arg7, value)),
                (value5 = q.TileMode.Decal));
            else if (result5 === `pencil:background`)
              ((value4 = this.sceneManager.backdropManager.getBackdrop(arg1, arg4, arg7, value)),
                (value5 = q.TileMode.Mirror));
            else {
              let value8;
              if (result5 !== void 0) {
                let result6 = this.sceneManager.assetManager.requestAsset(result5, arg1);
                value8 = this.sceneManager.assetManager.requestImage(
                  result6,
                  Math.max(width, height) * arg6,
                );
              }
              let value9 = value8
                ? {
                    shader: value8.makeShaderOptions(
                      q.TileMode.Repeat,
                      q.TileMode.Repeat,
                      q.FilterMode.Linear,
                      value6,
                      [1, 0, 0, 0, 0, -1, 0, value8.height(), 0, 0, 1, 0, 0, 0, 0, 1],
                    ),
                    width: value8.width(),
                    height: value8.height(),
                  }
                : {
                    shader: X3.MakeColor([0, 0, 0, 0]),
                    width: 1,
                    height: 1,
                  };
              arg2.writeUniform(value2, value3, value9);
              items.push(value9);
              break;
            }
          }
          let value7;
          if (value4) {
            let result5 = value4.value.width(),
              result6 = value4.value.height(),
              result7 = Math.round(result5 * o3(width, result3.width)),
              result8 = Math.round(result6 * o3(height, result3.height)),
              result9 = o3(result7 * result3.width, result5 * width),
              result10 = o3(result8 * result3.height, result6 * height),
              result11 = o3(result7 * result3.minX, width),
              result12 = o3(result8 * (height - result3.minY), height);
            value7 = {
              shader: value4.value.makeShaderOptions(value5, value5, q.FilterMode.Linear, value6, [
                result9,
                0,
                0,
                result11,
                0,
                -result10,
                0,
                result12,
                0,
                0,
                1,
                0,
                0,
                0,
                0,
                1,
              ]),
              width: result7,
              height: result8,
            };
          } else
            value7 = {
              shader: X3.MakeColor([0, 0, 0, 0]),
              width: 1,
              height: 1,
            };
          arg2.writeUniform(value2, value3, value7);
          items.push(value7);
          value4?.unref();
          break;
        }
        case `float`:
        case `int`:
        case `bool`:
        case `vec`:
        case `color`:
          arg2.writeUniform(value2, value3, arg5.uniforms?.[value3.name]);
          break;
        default: {
          let value4 = value3;
          skiaRendererLogger.warn(`Missing shader uniform type in Skia renderer:`, value4);
          break;
        }
      }
    let result4 = arg2.makeShader(height, value2, items);
    for (let value3 of items) value3.shader.delete();
    return result4;
  }
  renderShaderEffect(arg1, arg2, arg3, arg4, arg5) {
    let value = arg2.properties.resolved.effects ?? [],
      value2 = value.length - 1;
    arg5?.node === arg2 && (value2 = arg5.binding?.property === `effects` ? arg5.binding.index - 1 : -1);
    let value3, value4, value5;
    for (; value2 >= 0; value2--) {
      let value6 = value[value2];
      if (
        value6.type === v6.Shader &&
        value6.enabled &&
        value6.url.length !== 0 &&
        ((value4 = this.sceneManager.shaderManager.loadAssetForNode(value6.url, arg2)),
        value4.state.status === `loaded`)
      ) {
        value3 = value6;
        value5 = value4.state.metadata;
        break;
      }
    }
    if (!value3 || !value4 || !value5 || (arg5 && arg5.node !== arg2 && arg5.node.isDescendandOf(arg2)))
      return false;
    let options = {
        property: `effects`,
        index: value2,
      },
      result = Cw(arg2, options),
      result2 = this.makeNodeShader(arg2, value4, value5, options, value3, arg3, arg4, (arg12) => {
        let content = this.sceneManager.backdropManager.getContent(arg2, options, arg4, arg12);
        if (!content) return;
        let value6;
        if (kw(arg4))
          value6 = this.sceneManager.sdfManager.getImageSDF(content.value, result.width, result.height);
        else {
          let result4 = this.sdfRenderer.generateSDFFromImage(
            content.value,
            result.width,
            result.height,
          );
          value6 = result4 && new YC(result4);
        }
        content.unref();
        return value6;
      });
    if (!result2) return false;
    let result3 = arg2.localBounds(),
      paint = new q.Paint();
    paint.setShader(result2);
    result2.delete();
    arg1.save();
    arg1.translate(result3.minX, result3.minY);
    arg1.drawRect4f(
      result.minX - result3.minX,
      result.minY - result3.minY,
      result.maxX - result3.minX,
      result.maxY - result3.minY,
      paint,
    );
    arg1.restore();
    paint.delete();
    return true;
  }
  renderNodeOutline(arg1, arg2) {
    if (arg1.destroyed || arg1.isPage) return;
    let uIColor = arg1.getUIColor(),
      surfaceCanvas = this.surfaceCanvas;
    surfaceCanvas.save();
    surfaceCanvas.concat(arg1.getWorldMatrix().toArray(this.matrixArrayScratch));
    let paint = new q.Paint();
    if (
      (paint.setStyle(q.PaintStyle.Stroke),
      paint.setColor(uIColor),
      paint.setStrokeWidth(arg2),
      paint.setAntiAlias(true),
      arg1.isInstanceBoundary)
    ) {
      let zoom = this.sceneManager.camera.zoom,
        value = 4 / zoom,
        value2 = 2 / zoom,
        result = q.PathEffect.MakeDash([value, value2]);
      result && (paint.setPathEffect(result), result.delete());
      let result2 = arg1.localBounds(),
        value3 = result2.minX - arg2 / 2,
        value4 = result2.minY - arg2 / 2,
        value5 = result2.maxX + arg2 / 2,
        value6 = result2.maxY + arg2 / 2;
      surfaceCanvas.drawLine(value3, value4, value5, value4, paint);
      surfaceCanvas.drawLine(value5, value4, value5, value6, paint);
      surfaceCanvas.drawLine(value5, value6, value3, value6, paint);
      surfaceCanvas.drawLine(value3, value6, value3, value4, paint);
    } else if (arg1 instanceof TextNode && !arg1.isTextHidden) {
      let paragraphPosition = arg1.getParagraphPosition(this),
        lineMetrics = arg1.getParagraph(this).getLineMetrics();
      for (let value of lineMetrics)
        (surfaceCanvas.drawLine(
          paragraphPosition[0] + value.left,
          paragraphPosition[1] + Math.round(value.ascent),
          paragraphPosition[0] + value.left + value.width,
          paragraphPosition[1] + Math.round(value.ascent),
          paint,
        ),
          (paragraphPosition[1] += value.height));
    } else if (arg1 instanceof Bx) surfaceCanvas.drawPath(arg1.getFillPath().path, paint);
    else if (arg1 instanceof qx) {
      let result = arg1.localBounds();
      surfaceCanvas.drawRRect(
        q.RRectXY(q.XYWHRect(result.minX, result.minY, result.width, result.height), 24, 24),
        paint,
      );
    } else if (arg1 instanceof Xw) {
      let resolved = arg1.properties.resolved,
        value = 1 / this.sceneManager.camera.zoom + arg2 / 2;
      surfaceCanvas.drawRRect(
        h6(m6(0, 0, resolved.width, resolved.height, resolved.cornerRadius), value),
        paint,
      );
    } else {
      let result = arg1.localBounds();
      surfaceCanvas.drawRect4f(
        result.minX - arg2 / 2,
        result.minY - arg2 / 2,
        result.maxX + arg2 / 2,
        result.maxY + arg2 / 2,
        paint,
      );
    }
    paint.delete();
    surfaceCanvas.restore();
  }
  renderSlot(arg1, arg2, arg3, arg4) {
    let value = arg3 ? Gb.PURPLE : Gb.MAGENTA;
    if (this.hatchEffect) {
      let paint = new q.Paint();
      if ((paint.setAntiAlias(true), arg4 > 0.2 * this.sceneManager.camera.pixelRatio)) {
        let result = this.hatchEffect.makeShader([0.2, ...value, 0, 0, 0, 0], this.hatchMatrix);
        paint.setShader(result);
        result.delete();
        arg1.drawPath(arg2, paint);
      } else (paint.setColor(value.toSpliced(3, 1, 0.2)), arg1.drawPath(arg2, paint));
      paint.setStyle(q.PaintStyle.Stroke);
      paint.setShader(void 0);
      paint.setColor(value);
      paint.setStrokeWidth(1);
      arg1.drawPath(arg2, paint);
      paint.delete();
    }
  }
  renderMeshGradient(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let result = o3t(32, arg3, arg4, arg5, arg6, arg7);
    if (!result) return;
    arg2.saveLayer(arg1, [0, 0, arg3, arg4]);
    let paint = new q.Paint();
    arg2.drawVertices(result, q.BlendMode.Dst, paint);
    paint.delete();
    arg2.restore();
    result.delete();
  }
  generateSDF(arg1, arg2, arg3, arg4, arg5) {
    return this.sdfRenderer.generateSDF(arg1, arg2, arg3, arg4, arg5);
  }
  backdropJob(arg1, arg2, arg3, arg4, arg5) {
    let page = arg1.page;
    if (page == null) throw Error(`A node outside a document has no backdrop`);
    let result = arg1.getWorldMatrix().clone();
    result.invert();
    result.translate(-arg2.minX, -arg2.minY);
    return {
      nodes: page.isolatedChildren(),
      transform: result,
      cullBounds: arg1.getVisualWorldBounds(),
      scale: arg5,
      width: arg3,
      height: arg4,
      worldTransform: true,
      backgroundColor: this.sceneManager.getBackgroundColor(),
      stopBefore: {
        node: arg1,
      },
    };
  }
  contentJob(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = arg1.getWorldMatrix().clone();
    result.invert();
    result.translate(-arg2.minX, -arg2.minY);
    return {
      nodes: [arg1],
      transform: result,
      cullBounds: arg1.getVisualWorldBounds(),
      scale: arg5,
      width: arg3,
      height: arg4,
      worldTransform: true,
      backgroundColor: [0, 0, 0, 0],
      stopBefore: arg6,
    };
  }
  usesGpuEffects(arg1) {
    return arg1 !== 1 && this.canvas.grContext != null;
  }
  effectRasterScale(arg1) {
    switch (arg1) {
      case 1:
        return 300 / 72;
      case 0:
      case 2:
      case 3:
      case 4:
        return 1;
      default:
        throw Error(`Unhandled render type: ${arg1}`);
    }
  }
  drawSkeleton(arg1, arg2, arg3, arg4, arg5, arg6) {
    if (
      (arg1.save(),
      arg1.clipPath(arg2, q.ClipOp.Intersect, true),
      arg5.setShader(void 0),
      arg5.setStyle(q.PaintStyle.Fill),
      arg5.setColor(E3t),
      arg1.drawPaint(arg5),
      this.skeletonShimmerShader != null)
    ) {
      let value = Math.max(arg3, arg4) * 0.5,
        value2 = arg3 * Tw + arg4 * Ew,
        value3 = (arg6 % A3t) / A3t,
        value4 = -value + value3 * (value2 + 2 * value);
      Dw[0] = Tw * value;
      Dw[1] = -Ew;
      Dw[2] = value4 * Tw;
      Dw[3] = Ew * value;
      Dw[4] = Tw;
      Dw[5] = value4 * Ew;
      arg1.concat(Dw);
      arg5.setColorComponents(1, 1, 1, 1);
      arg5.setShader(this.skeletonShimmerShader);
      arg1.drawPaint(arg5);
      arg5.setShader(void 0);
    }
    arg1.restore();
  }
};
function M3t(arg1, arg2, arg3, arg4, arg5, arg6) {
  let result = Math.max(
    o3(_3(arg1, arg2, arg1, arg2), arg5 * arg5),
    o3(_3(arg3, arg4, arg3, arg4), arg6 * arg6),
  );
  return Math.sqrt(result) * Math.max(arg5, arg6);
}

var N3t = 20;
function Aw(arg1) {
  return arg1.isPage ? arg1.children : [arg1];
}

async function jw(arg1, arg2, value = {}) {
  let value2 = value.type ?? Ib.PNG,
    backgroundColor = value.backgroundColor;
  if (backgroundColor == null)
    switch (value2) {
      case Ib.JPEG:
      case Ib.PDF:
        backgroundColor = [1, 1, 1, 1];
        break;
      case Ib.PNG:
      case Ib.WEBP:
      case Ib.SVG:
        backgroundColor = [0, 0, 0, 0];
        break;
      default:
        throw Error(`Unsupported export format: ${value2}`);
    }
  let options = {
    type: value2,
    scale: value.scale ?? 2,
    resolution: value.resolution ?? L3t(arg1.skiaRenderer),
    resolutionMode: value.resolutionMode ?? Lb.Max,
    quality: value.quality,
    worldTransform: value.worldTransform ?? true,
    backgroundColor,
  };
  if (!options.worldTransform && arg2.length > 1)
    throw Error(`An upright export takes exactly one node`);
  switch (options.type) {
    case Ib.PNG:
    case Ib.JPEG:
    case Ib.WEBP:
      return I3t(arg1, arg2, options);
    case Ib.PDF:
      return B3t(arg1, arg2, options);
    case Ib.SVG:
      return u6t(arg1, arg2, options);
    default: {
      let type = options.type;
      throw Error(`Unsupported export format: ${type}`);
    }
  }
}

async function P3t(arg1, arg2, arg3) {
  let value, value2;
  switch (arg3.type) {
    case Ib.PNG:
      ((value = `png`), (value2 = `image/png`));
      break;
    case Ib.JPEG:
      ((value = `jpg`), (value2 = `image/jpeg`));
      break;
    case Ib.WEBP:
      ((value = `webp`), (value2 = `image/webp`));
      break;
    case Ib.PDF:
      ((value = `pdf`), (value2 = `application/pdf`));
      break;
    case Ib.SVG:
      ((value = `svg`), (value2 = `image/svg+xml`));
      break;
    default: {
      let type = arg3.type;
      throw Error(`Unsupported export format: ${type}`);
    }
  }
  let items = [];
  if (arg3.type === Ib.PDF) items.push(arg2);
  else for (let value3 of arg2) items.push([value3]);
  let options = {},
    text = ``;
  for (let value3 of items) {
    let { data } = await jw(arg1, value3, {
        type: arg3.type,
        scale: arg3.scale,
        quality: arg3.quality,
      }),
      text2 = `Export`;
    value3.length === 1 && (text2 = value3[0].properties.resolved.name || Pw(value3[0].type));
    let result = fKe(text2),
      text3 = `${result}.${value}`,
      number = 1;
    for (; text3 in options; ) ((text3 = `${result}-${number}.${value}`), number++);
    options[text3] = data;
    text = text3;
  }
  return items.length === 1
    ? {
        fileName: text,
        blob: new Blob([options[text]], {
          type: value2,
        }),
      }
    : {
        fileName: `export.zip`,
        blob: new Blob([ZGe(options)], {
          type: `application/zip`,
        }),
      };
}

var Mw = defineMessages({
  group: {
    id: `nodeType.group`,
    defaultMessage: `Group`,
  },
  frame: {
    id: `nodeType.frame`,
    defaultMessage: `Frame`,
  },
  text: {
    id: `nodeType.text`,
    defaultMessage: `Text`,
  },
  path: {
    id: `nodeType.path`,
    defaultMessage: `Path`,
  },
  rectangle: {
    id: `nodeType.rectangle`,
    defaultMessage: `Rectangle`,
  },
  ellipse: {
    id: `nodeType.ellipse`,
    defaultMessage: `Ellipse`,
  },
  line: {
    id: `nodeType.line`,
    defaultMessage: `Line`,
  },
  polygon: {
    id: `nodeType.polygon`,
    defaultMessage: `Polygon`,
  },
  note: {
    id: `nodeType.note`,
    defaultMessage: `Note`,
  },
  icon: {
    id: `nodeType.icon`,
    defaultMessage: `Icon`,
  },
  script: {
    id: `nodeType.script`,
    defaultMessage: `Script`,
  },
  browser: {
    id: `nodeType.browser`,
    defaultMessage: `Browser`,
  },
  brokenRef: {
    id: `nodeType.brokenRef`,
    defaultMessage: `Reference`,
  },
  page: {
    id: `nodeType.page`,
    defaultMessage: `Page`,
  },
  root: {
    id: `nodeType.root`,
    defaultMessage: `Root`,
  },
  unknown: {
    id: `nodeType.unknown`,
    defaultMessage: `Unknown`,
  },
});
function Nw(arg1) {
  switch (arg1) {
    case `group`:
      return Mw.group;
    case `frame`:
      return Mw.frame;
    case `text`:
      return Mw.text;
    case `path`:
      return Mw.path;
    case `rectangle`:
      return Mw.rectangle;
    case `ellipse`:
      return Mw.ellipse;
    case `line`:
      return Mw.line;
    case `polygon`:
      return Mw.polygon;
    case `note`:
      return Mw.note;
    case `icon`:
      return Mw.icon;
    case `script`:
      return Mw.script;
    case `browser`:
      return Mw.browser;
    case `broken_ref`:
      return Mw.brokenRef;
    case `page`:
      return Mw.page;
    case `root`:
      return Mw.root;
    default:
      return Mw.unknown;
  }
}

function Pw(arg1) {
  return j4().formatMessage(Nw(arg1));
}

function F3t(arg1) {
  let result = URL.createObjectURL(arg1.blob),
    result2 = document.createElement(`a`);
  result2.href = result;
  result2.download = arg1.fileName;
  result2.click();
  URL.revokeObjectURL(result);
}

async function I3t(arg1, arg2, arg3) {
  let skiaRenderer = arg1.skiaRenderer,
    assetManager = arg1.assetManager,
    result = assetManager.createConsumer(s4.RasterExport);
  try {
    let value = await Lw(arg1, result, () => {
        let result3 = R3t(arg2, arg3.worldTransform),
          scale = arg3.scale,
          result4 = Math.ceil(result3.width * scale),
          result5 = Math.ceil(result3.height * scale),
          result6 = Math.max(result4, result5),
          value2;
        switch (arg3.resolutionMode) {
          case Lb.Max:
            value2 = result6 > arg3.resolution;
            break;
          case Lb.Fit:
            value2 = true;
            break;
          default: {
            let resolutionMode = arg3.resolutionMode;
            throw Error(`Unsupported resolution mode: ${resolutionMode}`);
          }
        }
        if (value2) {
          let value3 = arg3.resolution / result6;
          result4 = Math.ceil(result4 * value3);
          result5 = Math.ceil(result5 * value3);
          scale *= value3;
        }
        let options = {
          nodes: arg2,
          transform: new w6().translate(-result3.minX, -result3.minY),
          cullBounds: result3,
          scale,
          width: Math.max(1, result4),
          height: Math.max(1, result5),
          worldTransform: arg3.worldTransform,
          backgroundColor: arg3.backgroundColor,
        };
        Iw(skiaRenderer, options);
        return options;
      }),
      result2 = z3t(skiaRenderer, value.width, value.height);
    try {
      arg1.withoutAnimations(() => {
        assetManager.beginFrame(result);
        Fw(skiaRenderer, result2.getCanvas(), value, Ow.RasterImage);
        assetManager.endFrame();
      });
      result2.flush();
      let value2 = await U3t(skiaRenderer, result2, arg3.type, arg3.quality);
      if (value2 == null) throw Error(`Unable to encode the image during export.`);
      return {
        data: value2,
        width: value.width,
        height: value.height,
      };
    } finally {
      result2.delete();
    }
  } finally {
    assetManager.disposeConsumer(result);
  }
}

function L3t(arg1) {
  return Math.min(8192, arg1.canvas.grContext?.maxTextureSize() ?? 8192);
}

function R3t(arg1, arg2) {
  let value = new Q4();
  for (let value2 of arg1)
    value2.properties.resolved.enabled &&
      (arg2
        ? value.unionBounds(value2.getVisualWorldBounds())
        : value.unionBounds(value2.getVisualLocalBounds()));
  if (!Number.isFinite(value.width) || !Number.isFinite(value.height))
    throw Error(`Export bounding box is invalid.`);
  return value;
}

function z3t(arg1, arg2, arg3) {
  let result = arg1.surface.makeSurface({
    width: arg2,
    height: arg3,
  });
  if (!result) throw Error(`Unable to create a ${arg2}x${arg3} export surface.`);
  return result;
}

async function B3t(arg1, arg2, arg3) {
  let skiaRenderer = arg1.skiaRenderer,
    assetManager = arg1.assetManager,
    result = assetManager.createConsumer(s4.PdfExport);
  try {
    let value = await Lw(arg1, result, () => {
        let value3 = new Map();
        for (let value4 of arg2) {
          let result2 = value3.get(value4.page);
          result2 ?? ((result2 = []), value3.set(value4.page, result2));
          result2.push(value4);
        }
        let items2 = [];
        for (let value4 of arg2) {
          let visualWorldBounds = value4.getVisualWorldBounds(),
            options = {
              nodes: value3.get(value4.page),
              transform: new w6().translate(-visualWorldBounds.minX, -visualWorldBounds.minY),
              cullBounds: visualWorldBounds,
              scale: 1,
              width: Math.floor(Math.max(1, visualWorldBounds.width)),
              height: Math.floor(Math.max(1, visualWorldBounds.height)),
              worldTransform: arg3.worldTransform,
              backgroundColor: arg3.backgroundColor,
            };
          Iw(skiaRenderer, options);
          items2.push(options);
        }
        return items2;
      }),
      items = [],
      number = 0,
      pDFDocument = new q.PDFDocument((arg12) => {
        items.push(arg12);
        number += arg12.length;
      });
    try {
      arg1.withoutAnimations(() => {
        assetManager.beginFrame(result);
        for (let value3 of value) {
          let result2 = pDFDocument.beginPage(value3.width, value3.height);
          Fw(skiaRenderer, result2, value3, Ow.PDF);
          pDFDocument.endPage();
        }
        assetManager.endFrame();
        pDFDocument.close();
      });
    } finally {
      pDFDocument.delete();
    }
    let value2 = new Uint8Array(number),
      number2 = 0;
    for (let value3 of items) (value2.set(value3, number2), (number2 += value3.length));
    return {
      data: value2,
    };
  } finally {
    assetManager.disposeConsumer(result);
  }
}

async function V3t(arg1, arg2, arg3, arg4, arg5) {
  let result = Math.max(1, arg5),
    result2 = Math.max(1, Math.ceil(arg3 * result)),
    result3 = Math.max(1, Math.ceil(arg4 * result)),
    skiaRenderer = arg1.skiaRenderer,
    assetManager = arg1.assetManager,
    result4 = assetManager.createConsumer(s4.RasterExport);
  try {
    await Lw(arg1, result4, () => {
      let value = new Q3(),
        result6 = value.beginRecording([0, 0, result2, result3]);
      H3t(skiaRenderer, result6, arg2, result, Ow.Prefetch);
      value.delete();
    });
    let result5 = z3t(skiaRenderer, result2, result3);
    try {
      let value = false;
      if (
        (arg1.withoutAnimations(() => {
          assetManager.beginFrame(result4);
          value = H3t(skiaRenderer, result5.getCanvas(), arg2, result, Ow.RasterImage);
          assetManager.endFrame();
        }),
        !value)
      )
        return;
      result5.flush();
      let value2 = await U3t(skiaRenderer, result5, Ib.WEBP, 85);
      if (value2 == null) throw Error(`Unable to encode the image during export.`);
      return value2;
    } finally {
      result5.delete();
    }
  } finally {
    assetManager.disposeConsumer(result4);
  }
}

function H3t(arg1, arg2, arg3, arg4, arg5) {
  let fillPath = arg1.silhouetteRenderer.describe(arg3).fillPath;
  if (fillPath == null) return false;
  let result = arg3.localBounds();
  arg2.save();
  arg2.scale(arg4, arg4);
  arg1.renderFills(
    arg2,
    fillPath,
    arg3.properties.resolved.fills,
    result.width,
    result.height,
    arg4,
    arg5,
    arg3,
  );
  arg2.restore();
  return true;
}

function Fw(arg1, arg2, arg3, arg4) {
  let currentJob = arg1.currentJob,
    inheritedOpacity = arg1.inheritedOpacity;
  arg1.currentJob = arg3;
  arg1.inheritedOpacity = 1;
  try {
    arg2.clear(arg3.backgroundColor);
    let value = arg3.scale * Math.hypot(arg3.transform.a, arg3.transform.b);
    arg2.save();
    arg2.scale(arg3.scale, arg3.scale);
    arg2.concat(arg3.transform.toArray(arg1.matrixArrayScratch));
    for (let value2 of arg3.nodes) {
      arg2.save();
      let cullBounds = arg3.cullBounds;
      if (arg3.worldTransform) {
        let parent = value2.parent;
        parent &&
          !parent.isPage &&
          arg2.concat(parent.getWorldMatrix().toArray(arg1.matrixArrayScratch));
      } else {
        let parentSpaceBounds = value2.getParentSpaceBounds();
        arg2.translate(-parentSpaceBounds.x, -parentSpaceBounds.y);
        cullBounds = value2.getVisualWorldBounds();
      }
      let result = value2.render(arg1, arg2, cullBounds, value, arg4, arg3.stopBefore);
      if ((arg2.restore(), result)) break;
    }
    arg2.restore();
  } finally {
    arg1.currentJob = currentJob;
    arg1.inheritedOpacity = inheritedOpacity;
  }
}

function Iw(arg1, arg2) {
  let value = new Q3();
  Fw(arg1, value.beginRecording([0, 0, arg2.width, arg2.height]), arg2, Ow.Prefetch);
  value.delete();
}

async function Lw(arg1, arg2, arg3) {
  let assetManager = arg1.assetManager,
    number = 0,
    value,
    value2;
  do
    (await arg1.waitForRenderResources(),
      await assetManager.waitForLoads(arg2),
      assetManager.flushUploads(true),
      arg1.scenegraph.updateLayout(),
      (value = arg1.withoutAnimations(() => {
        assetManager.beginFrame(arg2);
        let descriptor = arg3();
        assetManager.endFrame();
        return descriptor;
      })),
      (value2 = !arg1.hasPendingRenderResources() && !assetManager.hasPendingLoads(arg2)),
      number++);
  while (!value2 && number < N3t);
  value2 || v2(Error(`Export assets did not settle after ${N3t} passes`));
  return value;
}

async function U3t(arg1, arg2, arg3, arg4) {
  if (typeof window < `u`) {
    let result3 = arg2.width(),
      result4 = arg2.height(),
      value = new ArrayBuffer(result3 * result4 * 4);
    if (
      !arg2.getCanvas().readPixels(
        0,
        0,
        {
          width: result3,
          height: result4,
          colorType: z3.RGBA_8888,
          alphaType: B3.Unpremul,
          colorSpace: M3.SRGB,
        },
        new Uint8Array(value),
      )
    )
      return;
    let result5 = document.createElement(`canvas`);
    result5.width = result3;
    result5.height = result4;
    let context = result5.getContext(`2d`, {
      willReadFrequently: true,
    });
    if (context == null) return;
    context.putImageData(new ImageData(new Uint8ClampedArray(value), result3, result4), 0, 0);
    let value2;
    arg4 != null && (value2 = arg4 / 100);
    let value3 = await new Promise((arg12) => {
      result5.toBlob(arg12, W3t(arg3), value2);
    });
    return value3 == null ? void 0 : new Uint8Array(await value3.arrayBuffer());
  }
  let result = arg2.makeImageSnapshot(),
    result2 = result.encodeToBytes(arg1.canvas.grContext, G3t(arg3), arg4);
  result.delete();
  return result2;
}

function W3t(arg1) {
  switch (arg1) {
    case Ib.JPEG:
      return `image/jpeg`;
    case Ib.PNG:
      return `image/png`;
    case Ib.WEBP:
      return `image/webp`;
    case Ib.PDF:
      return `application/pdf`;
    case Ib.SVG:
      return `image/svg+xml`;
    default:
      throw Error(`Unsupported export format: ${arg1}`);
  }
}

function G3t(arg1) {
  switch (arg1) {
    case Ib.PNG:
      return q.ImageFormat.PNG;
    case Ib.JPEG:
      return q.ImageFormat.JPEG;
    case Ib.WEBP:
      return q.ImageFormat.WEBP;
    case Ib.PDF:
      throw Error(`PDF is not a Skia image format`);
    case Ib.SVG:
      throw Error(`SVG is not a Skia image format`);
    default:
      throw Error(`Unsupported export format: ${arg1}`);
  }
}

function K3t(arg1) {
  let resolved = arg1.properties.resolved;
  return !arg1.destroyed && resolved.enabled && (resolved.opacity ?? 1) * arg1.visualOpacity > 0;
}

function q3t(arg1, arg2) {
  arg1.open(`rect`);
  let result = Vw(arg2.minX);
  result !== 0 && arg1.attr(`x`, result);
  let result2 = Vw(arg2.minY);
  result2 !== 0 && arg1.attr(`y`, result2);
  arg1.attr(`width`, Vw(arg2.width));
  arg1.attr(`height`, Vw(arg2.height));
}

function Rw(arg1, arg2, arg3) {
  arg1.attr(arg2, `userSpaceOnUse`);
  arg1.attr(`x`, Vw(arg3.minX));
  arg1.attr(`y`, Vw(arg3.minY));
  arg1.attr(`width`, Vw(arg3.width));
  arg1.attr(`height`, Vw(arg3.height));
}

function zw(arg1, arg2, arg3, arg4) {
  arg1.attr(arg2, `#${n6(arg4).toLowerCase()}`);
  let value = u6(arg4)[3];
  value < 1 && arg1.attr(arg3, Vw(value));
}

function J3t(arg1, arg2) {
  arg2 != null && arg2 !== `normal` && arg1.attr(`style`, `mix-blend-mode:${Bb(arg2)}`);
}

function Bw(arg1) {
  return `url(#${arg1})`;
}

function Y3t(arg1) {
  let result = Hw(arg1.a),
    result2 = Hw(arg1.b),
    result3 = Hw(arg1.c),
    result4 = Hw(arg1.d),
    result5 = Vw(arg1.tx),
    result6 = Vw(arg1.ty);
  return result === 1 && result2 === 0 && result3 === 0 && result4 === 1
    ? result5 === 0 && result6 === 0
      ? void 0
      : result6 === 0
        ? `translate(${result5})`
        : `translate(${result5} ${result6})`
    : `matrix(${result} ${result2} ${result3} ${result4} ${result5} ${result6})`;
}

function Vw(arg1) {
  return Math.round(arg1 * 1e4) / 1e4 || 0;
}

function Hw(arg1) {
  return Math.round(arg1 * 1e6) / 1e6 || 0;
}

var X3t = class {
  constructor() {
    this.xml = new r5();
    this.matrix = void 0;
    this.savedMatrices = [];
    this.elementMatrices = [];
    this.nextBlendMode = void 0;
    this.nextOpacity = 1;
  }
  transform(arg1) {
    this.matrix = this.matrix == null ? arg1 : this.matrix.clone().append(arg1);
  }
  save() {
    this.savedMatrices.push(this.matrix);
  }
  restore() {
    if (this.savedMatrices.length === 0) throw Error(`Restored a transform that was never saved`);
    this.matrix = this.savedMatrices.pop();
  }
  styleNextElement(arg1, arg2) {
    this.nextBlendMode = arg1;
    this.nextOpacity = arg2;
  }
  open(arg1, arg2) {
    let matrix = this.matrix;
    arg2 != null && (matrix = matrix == null ? arg2 : matrix.clone().append(arg2));
    let xml = this.xml;
    xml.open(arg1);
    matrix != null && xml.attr(`transform`, Y3t(matrix));
    J3t(xml, this.nextBlendMode);
    this.nextOpacity < 1 && xml.attr(`opacity`, Vw(this.nextOpacity));
    this.nextBlendMode = void 0;
    this.nextOpacity = 1;
    this.elementMatrices.push(this.matrix);
    this.matrix = void 0;
  }
  attr(arg1, arg2) {
    this.xml.attr(arg1, arg2);
  }
  close() {
    if (this.elementMatrices.length === 0) throw Error(`Closed an element that was never opened`);
    this.xml.close();
    this.matrix = this.elementMatrices.pop();
  }
  closeElements(arg1) {
    for (let number = 0; number < arg1; number++) this.close();
  }
  toString() {
    return this.xml.toString();
  }
};
function Z3t(arg1, arg2, arg3, arg4) {
  let result = arg2.isOval();
  if (result) {
    let result3 = Rb((result[2] - result[0]) / 2),
      result4 = Rb((result[3] - result[1]) / 2);
    arg1.open(result3 === result4 ? `circle` : `ellipse`);
    Uw(arg1, `cx`, (result[0] + result[2]) / 2);
    Uw(arg1, `cy`, (result[1] + result[3]) / 2);
    result3 === result4 ? arg1.attr(`r`, result3) : (arg1.attr(`rx`, result3), arg1.attr(`ry`, result4));
    return;
  }
  let result2 = arg2.isRect();
  if (result2 == null) {
    let result3 = arg2.isRRect();
    result3 && e6t(result3) && (result2 = result3);
  }
  if (result2) {
    if (
      (arg1.open(`rect`),
      Uw(arg1, `x`, result2[0]),
      Uw(arg1, `y`, result2[1]),
      arg1.attr(`width`, Rb(result2[2] - result2[0])),
      arg1.attr(`height`, Rb(result2[3] - result2[1])),
      result2.length > 4)
    ) {
      let result3 = Rb(result2[4]),
        result4 = Rb(result2[5]);
      result3 !== 0 && arg1.attr(`rx`, result3);
      result4 !== result3 && arg1.attr(`ry`, result4);
    }
    return;
  }
  let value = arg4?.get(arg2);
  value ?? ((value = Q3t(arg2)), arg4?.set(arg2, value));
  arg1.open(`path`);
  arg1.attr(`d`, value);
  arg2.getFillType() === q.FillType.EvenOdd && arg1.attr(arg3, `evenodd`);
}

function Q3t(arg1) {
  let result = arg1.readSegments(),
    value = new $3t(),
    number = 0,
    number2 = 0,
    number3 = 0;
  for (; number3 < result.length; ) {
    let value2 = result[number3++];
    switch (value2) {
      case q.PathVerb.Move:
        (value.command(`M`),
          value.moveTo(result[number3], result[number3 + 1]),
          value.number(value.x),
          value.number(value.y),
          (number = value.x),
          (number2 = value.y),
          (value.lastCommand = `L`),
          (number3 += 2));
        break;
      case q.PathVerb.Line: {
        let result2 = Rb(result[number3]),
          result3 = Rb(result[number3 + 1]);
        if (
          ((number3 += 2),
          (result[number3] === q.PathVerb.Close && result2 === number && result3 === number2) ||
            (result2 === value.x && result3 === value.y))
        )
          break;
        result3 === value.y
          ? (value.command(`h`), value.number(result2 - value.x))
          : result2 === value.x
            ? (value.command(`v`), value.number(result3 - value.y))
            : (value.command(`l`), value.point(result2, result3));
        value.moveTo(result2, result3);
        break;
      }
      case q.PathVerb.Quad:
        (value.command(`q`),
          value.point(result[number3], result[number3 + 1]),
          value.point(result[number3 + 2], result[number3 + 3]),
          value.moveTo(result[number3 + 2], result[number3 + 3]),
          (number3 += 4));
        break;
      case q.PathVerb.Cubic:
        (value.command(`c`),
          value.point(result[number3], result[number3 + 1]),
          value.point(result[number3 + 2], result[number3 + 3]),
          value.point(result[number3 + 4], result[number3 + 5]),
          value.moveTo(result[number3 + 4], result[number3 + 5]),
          (number3 += 6));
        break;
      case q.PathVerb.Close:
        (value.command(`z`), value.moveTo(number, number2));
        break;
      default:
        throw Error(`Unhandled path verb in SVG path data: ${value2}`);
    }
  }
  return value.d;
}

var $3t = class {
  constructor() {
    this.d = ``;
    this.x = 0;
    this.y = 0;
    this.lastCommand = ``;
    this.afterCommand = false;
  }
  command(arg1) {
    arg1 !== this.lastCommand &&
      ((this.d += arg1), (this.lastCommand = arg1), (this.afterCommand = true));
  }
  point(arg1, arg2) {
    this.number(Rb(arg1) - this.x);
    this.number(Rb(arg2) - this.y);
  }
  moveTo(arg1, arg2) {
    this.x = Rb(arg1);
    this.y = Rb(arg2);
  }
  number(arg1) {
    let result = String(Rb(arg1));
    result.startsWith(`0.`)
      ? (result = result.slice(1))
      : result.startsWith(`-0.`) && (result = `-${result.slice(2)}`);
    !this.afterCommand && !result.startsWith(`-`) && (this.d += ` `);
    this.d += result;
    this.afterCommand = false;
  }
};
function Uw(arg1, arg2, arg3) {
  let result = Rb(arg3);
  result !== 0 && arg1.attr(arg2, result);
}

function e6t(arg1) {
  for (let number = 6; number < 12; number += 2)
    if (Rb(arg1[number]) !== Rb(arg1[4]) || Rb(arg1[number + 1]) !== Rb(arg1[5])) return false;
  return true;
}

var t6t = class {
  constructor(arg1, arg2) {
    this.renderer = arg1;
    this.idPrefix = arg2;
    this.defs = new r5();
    this.nextId = 0;
    this.idsByMarkup = new Map();
    this.pathDataCache = new Map();
    this.images = [];
    this.imagesByUrl = new Map();
  }
  get imageUrls() {
    return this.imagesByUrl.keys();
  }
  writeTo(arg1) {
    if (!(this.defs.isEmpty && this.images.length === 0)) {
      arg1.open(`defs`);
      arg1.raw(this.defs.toString());
      for (let value of this.images) {
        if (value.href.length === 0) throw Error(`SVG image ${value.id} has no pixels`);
        arg1.open(`image`);
        arg1.attr(`id`, value.id);
        value.x !== 0 && arg1.attr(`x`, value.x);
        value.y !== 0 && arg1.attr(`y`, value.y);
        arg1.attr(`width`, value.width);
        arg1.attr(`height`, value.height);
        arg1.attr(`preserveAspectRatio`, `none`);
        arg1.attr(`href`, value.href);
        arg1.close();
      }
      arg1.close();
    }
  }
  setImageUrls(arg1) {
    for (let [value, value2] of this.imagesByUrl) {
      let result = arg1.get(value);
      result != null && (value2.href = result);
    }
  }
  openShape(arg1, arg2, arg3) {
    Z3t(arg1, arg2, arg3, this.pathDataCache);
  }
  image(arg1, arg2, arg3) {
    let result = this.imagesByUrl.get(arg1);
    result ?? ((result = this.addImage(0, 0, arg2, arg3, arg1)), this.imagesByUrl.set(arg1, result));
    return result.id;
  }
  addImage(arg1, arg2, arg3, arg4, arg5) {
    let options = {
      id: this.nextDefId(`i`),
      x: arg1,
      y: arg2,
      width: arg3,
      height: arg4,
      href: arg5,
    };
    this.images.push(options);
    return options;
  }
  clip(arg1) {
    let value = new r5();
    value.open(`clipPath`);
    this.openShape(value, arg1, `clip-rule`);
    value.close();
    value.close();
    return this.define(`c`, value);
  }
  clipRect(arg1) {
    let value = new r5();
    value.open(`clipPath`);
    q3t(value, arg1);
    value.close();
    value.close();
    return this.define(`c`, value);
  }
  strokeClip(arg1, arg2) {
    switch (arg1.op) {
      case q.ClipOp.Intersect:
        return {
          attribute: `clip-path`,
          id: this.clip(arg1.path),
        };
      case q.ClipOp.Difference:
        return {
          attribute: `mask`,
          id: this.cutout(arg1.path, arg2),
        };
      default:
        throw Error(`Unhandled stroke clip: ${arg1.op}`);
    }
  }
  cutout(arg1, arg2) {
    let result = arg2.computeTightBounds(),
      value = new Q4(result[0], result[1], result[2], result[3]);
    value.inflate(1);
    let value2 = new r5();
    value2.open(`mask`);
    Rw(value2, `maskUnits`, value);
    q3t(value2, value);
    value2.attr(`fill`, `#fff`);
    value2.close();
    this.openShape(value2, arg1, `fill-rule`);
    value2.attr(`fill`, `#000`);
    value2.close();
    value2.close();
    return this.define(`m`, value2);
  }
  silhouetteMask(arg1, arg2) {
    let result = this.silhouette(arg1, Ex.Full),
      value = new r5();
    value.open(`mask`);
    Rw(value, `maskUnits`, arg2);
    value.open(`use`);
    value.attr(`href`, `#${result}`);
    value.attr(`fill`, `#fff`);
    value.close();
    value.close();
    return this.define(`m`, value);
  }
  gradient(arg1, arg2, arg3) {
    let value = new r5();
    n6t(value, arg1, arg2, arg3, void 0);
    return this.define(`g`, value);
  }
  blur(arg1, arg2) {
    let value = new r5();
    value.open(`filter`);
    Rw(value, `filterUnits`, arg1);
    value.attr(`color-interpolation-filters`, `sRGB`);
    value.open(`feGaussianBlur`);
    value.attr(`stdDeviation`, Vw(arg2));
    value.close();
    value.close();
    return this.define(`f`, value);
  }
  shadow(arg1, arg2) {
    let result = g6(arg2.radius),
      result2 = arg1.getSilhouetteLocalBounds().clone(),
      value = Math.abs(arg2.offsetX) + _6(result),
      value2 = Math.abs(arg2.offsetY) + _6(result);
    result2.minX -= value;
    result2.minY -= value2;
    result2.maxX += value;
    result2.maxY += value2;
    let value3 = new r5();
    value3.open(`filter`);
    Rw(value3, `filterUnits`, result2);
    value3.attr(`color-interpolation-filters`, `sRGB`);
    let text = `SourceAlpha`;
    result > 0 &&
      (value3.open(`feGaussianBlur`),
      value3.attr(`in`, text),
      value3.attr(`stdDeviation`, Vw(result)),
      value3.attr(`result`, `moved`),
      value3.close(),
      (text = `moved`));
    (Vw(arg2.offsetX) !== 0 || Vw(arg2.offsetY) !== 0) &&
      (value3.open(`feOffset`),
      value3.attr(`in`, text),
      value3.attr(`dx`, Vw(arg2.offsetX)),
      value3.attr(`dy`, Vw(arg2.offsetY)),
      value3.attr(`result`, `moved`),
      value3.close(),
      (text = `moved`));
    let value4, value5;
    switch (arg2.type) {
      case v6.DropShadow:
        ((value4 = text),
          this.renderer.silhouetteRenderer.silhouetteIsOpaque(arg1) || (value5 = `SourceAlpha`));
        break;
      case v6.InnerShadow:
        ((value4 = `SourceAlpha`), (value5 = text));
        break;
      default:
        throw Error(`Unhandled shadow: ${arg2.type}`);
    }
    value3.open(`feFlood`);
    zw(value3, `flood-color`, `flood-opacity`, arg2.color);
    value3.close();
    value3.open(`feComposite`);
    value3.attr(`in2`, value4);
    value3.attr(`operator`, `in`);
    value3.close();
    value5 != null &&
      (value3.open(`feComposite`),
      value3.attr(`in2`, value5),
      value3.attr(`operator`, `out`),
      value3.close());
    value3.close();
    return this.define(`f`, value3);
  }
  silhouette(arg1, arg2) {
    let value = new X3t();
    value.open(`g`);
    this.writeSilhouette(value, arg1, arg2);
    value.close();
    return this.define(`s`, value);
  }
  writeSilhouette(arg1, arg2, arg3) {
    let result = this.renderer.silhouetteRenderer.describe(arg2),
      fillPath = result.fillPath,
      strokePath = result.strokePath,
      strokeClip = result.strokeClip,
      childrenClip = result.childrenClip,
      value = false,
      value2 = false,
      value3 = false;
    switch (arg3) {
      case Ex.Full:
        ((value = result.fillIncluded), (value2 = true), (value3 = result.childrenIncluded));
        break;
      case Ex.OwnPaint:
        throw Error(`The SVG export has no own paint silhouettes`);
      case Ex.Interior:
        ((value = true), (value2 = false), (value3 = result.childrenIncluded && fillPath == null));
        break;
      default:
        throw Error(`Unhandled silhouette kind: ${arg3}`);
    }
    if (
      (value &&
        fillPath &&
        !fillPath.isEmpty() &&
        (this.openShape(arg1, fillPath, `fill-rule`), arg1.close()),
      value2 && strokePath && !strokePath.isEmpty())
    ) {
      let value4;
      strokeClip &&
        ((value4 = this.strokeClip(strokeClip, strokePath)),
        arg1.open(`g`),
        arg1.attr(value4.attribute, Bw(value4.id)));
      this.openShape(arg1, strokePath, `fill-rule`);
      arg1.close();
      value4 && arg1.close();
    }
    if (value3) {
      if (childrenClip) {
        let result2 = this.clip(childrenClip);
        arg1.open(`g`);
        arg1.attr(`clip-path`, Bw(result2));
      }
      for (let value4 of arg2.children)
        K3t(value4) &&
          arg2.silhouetteIncludesChild(value4) &&
          (arg1.save(),
          arg1.transform(value4.getLocalMatrix()),
          this.writeSilhouette(arg1, value4, Ex.Full),
          arg1.restore());
      childrenClip && arg1.close();
    }
  }
  define(arg1, arg2) {
    let result = arg2.toString(),
      result2 = this.idsByMarkup.get(result);
    if (result2 == null) {
      result2 = this.nextDefId(arg1);
      let number = 1;
      for (
        ;
        number < result.length &&
        result[number] !== ` ` &&
        result[number] !== `>` &&
        result[number] !== `/`;

      )
        number++;
      this.defs.raw(`${result.slice(0, number)} id="${result2}"${result.slice(number)}`);
      this.idsByMarkup.set(result, result2);
    }
    return result2;
  }
  nextDefId(arg1) {
    this.nextId++;
    return `${this.idPrefix}${arg1}${this.nextId}`;
  }
};
function n6t(arg1, arg2, arg3, arg4, arg5) {
  let result = I6(arg2, arg3, arg4),
    result2 = new w6().set(
      result.end[0] - result.start[0],
      result.end[1] - result.start[1],
      result.ellipsePoint[0] - result.start[0] || 1e-6,
      result.ellipsePoint[1] - result.start[1] || 1e-6,
      result.start[0],
      result.start[1],
    ),
    type = arg2.type;
  switch (type) {
    case T6.LinearGradient:
      (arg1.open(`linearGradient`), arg1.attr(`id`, arg5), arg1.attr(`x1`, -1), arg1.attr(`x2`, 1));
      break;
    case T6.RadialGradient:
      (arg1.open(`radialGradient`),
        arg1.attr(`id`, arg5),
        arg1.attr(`cx`, 0),
        arg1.attr(`cy`, 0),
        arg1.attr(`r`, 1));
      break;
    case T6.AngularGradient:
      throw Error(`SVG has no angular gradient`);
    default:
      throw Error(`Unhandled gradient type: ${type}`);
  }
  arg1.attr(`gradientUnits`, `userSpaceOnUse`);
  arg1.attr(`gradientTransform`, Y3t(result2));
  r6t(arg1, arg2);
  arg1.close();
}

function r6t(arg1, arg2) {
  let value = arg2.opacityPercent / 100,
    result = arg2.stops.toSorted((arg12, arg22) => arg12.position - arg22.position);
  for (let number = 0; number < result.length; number++) {
    let value2 = result[number],
      value3 = u6(value2.color)[3];
    if (value3 > 0) i6t(arg1, value2.position, value2.color, value3 * value);
    else {
      let value4 = result[number - 1] ?? result[number + 1] ?? value2,
        value5 = result[number + 1] ?? value4;
      i6t(arg1, value2.position, value4.color, 0);
      n6(value5.color) !== n6(value4.color) && i6t(arg1, value2.position, value5.color, 0);
    }
  }
}

function i6t(arg1, arg2, arg3, arg4) {
  arg1.open(`stop`);
  arg1.attr(`offset`, Vw(arg2));
  arg1.attr(`stop-color`, `#${n6(arg3).toLowerCase()}`);
  arg4 < 1 && arg1.attr(`stop-opacity`, Vw(arg4));
  arg1.close();
}

var a6t = class {
  constructor(arg1, arg2) {
    this.sceneManager = arg1;
    this.settings = arg2;
    this.body = new X3t();
    this.leafOpacity = 1;
    this.paintClips = [];
    this.rasterRequests = [];
    this.backdrop = void 0;
    this.node = void 0;
    this.nodeClips = [];
    this.effectsFrames = [];
    this.holdsBackdrop = false;
    this.skipContent = false;
    this.contentOnlyNode = void 0;
    this.renderer = arg1.skiaRenderer;
    this.defs = new t6t(this.renderer, arg2.idPrefix);
  }
  writeNodes(arg1, arg2, arg3) {
    let body = this.body,
      backgroundColor = this.settings.backgroundColor;
    backgroundColor[3] > 0 &&
      (body.open(`rect`),
      body.attr(`width`, Vw(arg2.width)),
      body.attr(`height`, Vw(arg2.height)),
      zw(body, `fill`, `fill-opacity`, t6(backgroundColor)),
      body.close());
    let result = new w6().translate(-arg2.minX, -arg2.minY);
    for (let value of arg1) {
      let result2 = result.clone();
      if (arg3) {
        let parent = value.parent;
        parent && !parent.isPage && result2.append(parent.getWorldMatrix());
      } else {
        let parentSpaceBounds = value.getParentSpaceBounds();
        result2.append(new w6().translate(-parentSpaceBounds.x, -parentSpaceBounds.y));
      }
      body.save();
      body.transform(result2);
      this.writeNode(value);
      body.restore();
    }
  }
  get imageUrls() {
    return this.defs.imageUrls;
  }
  async resolveRasters() {
    let rasterRequests = this.rasterRequests;
    if (rasterRequests.length === 0) return;
    let sceneManager = this.sceneManager,
      assetManager = sceneManager.assetManager,
      result = assetManager.createConsumer(s4.RasterExport);
    try {
      await Lw(sceneManager, result, () => {
        for (let value of rasterRequests) {
          let value2 = new Q3(),
            result2 = value2.beginRecording([0, 0, value.pixelWidth, value.pixelHeight]);
          this.drawRaster(result2, value, Ow.Prefetch);
          value2.delete();
        }
      });
      for (let value of rasterRequests) {
        let value2 = await this.rasterize(value, result);
        value.image.href = `data:image/png;base64,${Oe(value2)}`;
      }
    } finally {
      assetManager.disposeConsumer(result);
      this.dispose();
    }
  }
  dispose() {
    for (let value of this.rasterRequests) s6t(value.part);
    this.rasterRequests.length = 0;
  }
  setImageUrls(arg1) {
    this.defs.setImageUrls(arg1);
  }
  writeContentTo(arg1) {
    this.defs.writeTo(arg1);
    arg1.raw(this.body.toString());
  }
  async rasterize(arg1, arg2) {
    let sceneManager = this.sceneManager,
      assetManager = sceneManager.assetManager,
      result = z3t(this.renderer, arg1.pixelWidth, arg1.pixelHeight);
    try {
      sceneManager.withoutAnimations(() => {
        assetManager.beginFrame(arg2);
        this.drawRaster(result.getCanvas(), arg1, Ow.RasterImage);
        assetManager.endFrame();
      });
      result.flush();
      let value = await U3t(this.renderer, result, Ib.PNG, void 0);
      if (value == null) throw Error(`Unable to encode a raster of node ${arg1.node.id}`);
      return value;
    } finally {
      result.delete();
    }
  }
  drawRaster(arg1, arg2, arg3) {
    let renderer = this.renderer,
      node = arg2.node,
      area = arg2.area,
      scale = arg2.scale,
      part = arg2.part;
    switch (part.kind) {
      case 0:
        Fw(
          renderer,
          arg1,
          renderer.contentJob(node, area, arg2.pixelWidth, arg2.pixelHeight, scale),
          arg3,
        );
        break;
      case 1:
        (arg1.save(),
          arg1.scale(scale, scale),
          arg1.translate(-area.minX, -area.minY),
          node.renderContent(renderer, arg1, node.getVisualWorldBounds(), scale, arg3),
          arg1.restore());
        break;
      case 2: {
        let value = node.properties.resolved[part.property];
        if (value == null) break;
        let items = [];
        for (let number = 0; number < value.length; number++)
          number === part.fillIndex
            ? items.push(value[number])
            : items.push({
                ...value[number],
                enabled: false,
              });
        let result = node.localBounds();
        arg1.save();
        arg1.scale(scale, scale);
        arg1.translate(-area.minX, -area.minY);
        renderer.renderFills(
          arg1,
          part.path,
          items,
          result.width,
          result.height,
          scale,
          arg3,
          node,
          void 0,
          part.clip,
          part.property,
        );
        arg1.restore();
        break;
      }
      default:
        throw Error(`Unhandled raster: ${part.kind}`);
    }
  }
  writeNodeContent(arg1) {
    let contentOnlyNode = this.contentOnlyNode;
    this.contentOnlyNode = arg1;
    this.exportNode(arg1);
    this.contentOnlyNode = contentOnlyNode;
  }
  beginEffects() {
    let result = this.currentNode(),
      options = {
        groups: 0,
        outerLeafOpacity: this.leafOpacity,
        outerSkipContent: this.skipContent,
      };
    this.effectsFrames.push(options);
    result !== this.contentOnlyNode && !this.skipContent && this.openEffects(result, options);
  }
  endEffects() {
    let result = this.effectsFrames.pop();
    if (result == null) throw Error(`Ended effects that were never begun`);
    this.body.closeElements(result.groups);
    this.leafOpacity = result.outerLeafOpacity;
    this.skipContent = result.outerSkipContent;
  }
  fills(arg1) {
    this.skipContent || this.writePaint(this.currentNode(), `fills`, arg1, void 0);
  }
  strokes(arg1, arg2) {
    if (this.skipContent) return;
    let path = arg1.getPath(arg2);
    path != null && this.writePaint(this.currentNode(), `strokeFills`, path, arg1.getClip(arg2));
  }
  innerShadows() {
    this.skipContent || this.writeShadows(this.currentNode(), v6.InnerShadow);
  }
  children() {
    if (!this.skipContent) for (let value of this.currentNode().children) this.writeNode(value);
  }
  raster() {
    if (this.skipContent || this.backdrop?.reached) return;
    let result = this.currentNode();
    this.writeRaster(
      result,
      {
        kind: 1,
      },
      result.getVisualLocalBounds(),
      void 0,
    );
  }
  clip(arg1) {
    arg1 == null || this.skipContent
      ? this.nodeClips.push(void 0)
      : (this.body.open(`g`),
        this.body.attr(`clip-path`, Bw(this.defs.clip(arg1))),
        this.nodeClips.push(arg1));
  }
  endClip() {
    if (this.nodeClips.length === 0) throw Error(`Ended a clip that was never begun`);
    this.nodeClips.pop() != null && this.body.close();
  }
  currentNode() {
    if (this.node == null) throw Error(`No node is being exported to SVG`);
    return this.node;
  }
  writeNode(arg1) {
    if (!K3t(arg1)) return;
    let value = false,
      backdrop = this.backdrop;
    if (backdrop) {
      if (backdrop.reached) return;
      if (arg1 === backdrop.node) {
        backdrop.reached = true;
        return;
      }
      if (!backdrop.cull.intersects(arg1.getVisualWorldBounds())) return;
      value = backdrop.node.isDescendandOf(arg1);
    }
    let holdsBackdrop = this.holdsBackdrop;
    this.holdsBackdrop = value;
    this.body.save();
    this.body.transform(arg1.getLocalMatrix());
    this.exportNode(arg1);
    this.body.restore();
    this.holdsBackdrop = holdsBackdrop;
  }
  exportNode(arg1) {
    let node = this.node,
      value = this.nodeClips.length,
      value2 = this.effectsFrames.length;
    if (((this.node = arg1), arg1.exportSvg(this), this.nodeClips.length !== value))
      throw Error(`Node ${arg1.id} has unbalanced clips in its SVG export`);
    if (this.effectsFrames.length !== value2)
      throw Error(`Node ${arg1.id} has unbalanced effects in its SVG export`);
    this.node = node;
  }
  openEffects(arg1, arg2) {
    let body = this.body,
      resolved = arg1.properties.resolved,
      effects = resolved.effects,
      holdsBackdrop = this.holdsBackdrop;
    if (o6t(effects) && !holdsBackdrop) {
      this.writeRaster(
        arg1,
        {
          kind: 0,
        },
        arg1.getVisualLocalBounds(),
        void 0,
      );
      this.skipContent = true;
      return;
    }
    let result = S6(effects);
    this.backdrop != null && (result = 0);
    let result2 = x6(effects);
    holdsBackdrop && (result2 = 0);
    let leafOpacity = this.leafOpacity;
    if (
      (arg1.rendersContentIntoLayer() &&
        !holdsBackdrop &&
        (leafOpacity *= (resolved.opacity ?? 1) * arg1.visualOpacity),
      leafOpacity < 1 &&
        arg1.hasOverlappingRendering() &&
        (result2 === 0 || result > 0) &&
        (body.open(`g`), body.attr(`opacity`, Vw(leafOpacity)), (leafOpacity = 1), arg2.groups++),
      (this.leafOpacity = leafOpacity),
      result > 0 && this.writeBackgroundBlur(arg1, result),
      result2 > 0)
    ) {
      let result3 = this.defs.blur(arg1.getVisualLocalBounds(), result2);
      body.open(`g`);
      body.attr(`filter`, Bw(result3));
      this.leafOpacity < 1 && (body.attr(`opacity`, Vw(this.leafOpacity)), (this.leafOpacity = 1));
      arg2.groups++;
    }
    this.writeShadows(arg1, v6.DropShadow);
  }
  writePaint(arg1, arg2, arg3, arg4) {
    if (this.backdrop?.reached) return;
    let value = arg1.properties.resolved[arg2];
    if (value == null || !P6(value) || arg3.isEmpty()) return;
    let result = this.nodeClips.at(-1),
      value2;
    arg4 &&
      (arg4.op !== q.ClipOp.Intersect || arg4.path !== result) &&
      ((value2 = this.defs.strokeClip(arg4, arg3)), this.paintClips.push(value2));
    let body = this.body,
      result2 = arg1.localBounds();
    for (let number = 0; number < value.length; number++) {
      let value3 = value[number];
      if (!value3.enabled) continue;
      let type = value3.type;
      switch (type) {
        case T6.Color: {
          let result3 = this.openLeaf(value3.blendMode, this.leafOpacity);
          this.defs.openShape(body, arg3, `fill-rule`);
          zw(body, `fill`, `fill-opacity`, value3.color);
          body.close();
          this.body.closeElements(result3);
          break;
        }
        case T6.LinearGradient:
        case T6.RadialGradient: {
          let result3 = this.defs.gradient(value3, result2.width, result2.height),
            result4 = this.openLeaf(value3.blendMode, this.leafOpacity);
          this.defs.openShape(body, arg3, `fill-rule`);
          body.attr(`fill`, Bw(result3));
          body.close();
          this.body.closeElements(result4);
          break;
        }
        case T6.Image: {
          let result3 = this.sceneManager.assetManager.requestAsset(value3.url, arg1),
            status = result3.status;
          switch (status.kind) {
            case i4.Resolved:
              this.writeImageFill(
                arg3,
                value3,
                result3.url,
                result2,
                arg3 === result,
                status.width,
                status.height,
              );
              break;
            case i4.Unresolved:
            case i4.Unavailable:
              this.writePaintRaster(arg1, arg2, number, arg3, arg4, value3);
              break;
            default:
              throw Error(`Unhandled asset status: ${status}`);
          }
          break;
        }
        case T6.AngularGradient:
        case T6.MeshGradient:
        case T6.Shader:
          this.writePaintRaster(arg1, arg2, number, arg3, arg4, value3);
          break;
        default:
          throw Error(`Unhandled fill type in SVG export: ${type}`);
      }
    }
    value2 && this.paintClips.pop();
  }
  writePaintRaster(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = arg4.computeTightBounds(),
      value;
    arg5 &&
      (value = {
        path: arg5.path.copy(),
        op: arg5.op,
      });
    this.writeRaster(
      arg1,
      {
        kind: 2,
        property: arg2,
        fillIndex: arg3,
        path: arg4.copy(),
        clip: value,
      },
      new Q4(result[0], result[1], result[2], result[3]),
      arg6.blendMode,
    );
  }
  writeImageFill(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    let value = new w6();
    O6(arg2, value);
    let value2 = new w6();
    k6(arg2.mode, value, arg4.width, arg4.height, arg6, arg7, value2);
    let result = value2
        .clone()
        .append(
          new w6().set(
            value.a / arg6,
            value.b / arg6,
            value.c / arg7,
            value.d / arg7,
            value.tx,
            value.ty,
          ),
        ),
      result2 = this.defs.image(arg3, arg6, arg7),
      number = 0;
    if (
      (arg5 ||
        (this.paintClips.push({
          attribute: `clip-path`,
          id: this.defs.clip(arg1),
        }),
        number++),
      A6(arg2))
    ) {
      let value3 = new Q4(value2.tx, value2.ty, value2.tx + value2.a, value2.ty + value2.d);
      this.paintClips.push({
        attribute: `clip-path`,
        id: this.defs.clipRect(value3),
      });
      number++;
    }
    let body = this.body,
      result3 = this.openLeaf(arg2.blendMode, (this.leafOpacity * arg2.opacityPercent) / 100);
    this.paintClips.length -= number;
    body.open(`use`, result);
    body.attr(`href`, `#${result2}`);
    body.close();
    this.body.closeElements(result3);
  }
  writeShadows(arg1, arg2) {
    if (!this.backdrop?.reached)
      for (let value of arg1.properties.resolved.effects ?? [])
        value.enabled && value.type === arg2 && this.writeShadow(arg1, value);
  }
  writeShadow(arg1, arg2) {
    if (u6(arg2.color)[3] <= 0) return;
    let value;
    switch (arg2.type) {
      case v6.DropShadow:
        value = Ex.Full;
        break;
      case v6.InnerShadow:
        value = Ex.Interior;
        break;
      default:
        throw Error(`Unhandled shadow: ${arg2.type}`);
    }
    let result = this.defs.silhouette(arg1, value),
      result2 = this.defs.shadow(arg1, arg2),
      body = this.body,
      result3 = this.openLeaf(arg2.blendMode, this.leafOpacity);
    body.open(`use`);
    body.attr(`href`, `#${result}`);
    body.attr(`filter`, Bw(result2));
    body.close();
    this.body.closeElements(result3);
  }
  writeBackgroundBlur(arg1, arg2) {
    let page = arg1.page;
    if (page == null) throw Error(`A node outside a document has no backdrop`);
    let result = arg1.getSilhouetteLocalBounds().clone();
    result.inflate(_6(arg2));
    let result2 = this.defs.silhouetteMask(arg1, result),
      result3 = this.defs.blur(result, arg2),
      body = this.body;
    body.open(`g`);
    body.attr(`filter`, Bw(result3));
    body.attr(`mask`, Bw(result2));
    let backgroundColor = this.settings.backgroundColor;
    backgroundColor[3] > 0 &&
      (q3t(body, result), zw(body, `fill`, `fill-opacity`, t6(backgroundColor)), body.close());
    let worldMatrix = arg1.getWorldMatrix(),
      result4 = result.clone();
    result4.transform(worldMatrix);
    let result5 = worldMatrix.clone();
    result5.invert();
    let leafOpacity = this.leafOpacity;
    this.backdrop = {
      node: arg1,
      cull: result4,
      reached: false,
    };
    this.leafOpacity = 1;
    for (let value of page.isolatedChildren())
      (body.save(), body.transform(result5), this.writeNode(value), body.restore());
    this.backdrop = void 0;
    this.leafOpacity = leafOpacity;
    body.close();
  }
  writeRaster(arg1, arg2, arg3, arg4) {
    let result = Math.max(arg3.width, arg3.height);
    if (!Number.isFinite(result) || result <= 0) {
      s6t(arg2);
      return;
    }
    let result2 = Math.min(1, L3t(this.renderer) / result),
      value = new Q4(
        Math.floor(arg3.minX * result2) / result2,
        Math.floor(arg3.minY * result2) / result2,
        Math.ceil(arg3.maxX * result2) / result2,
        Math.ceil(arg3.maxY * result2) / result2,
      ),
      result3 = this.defs.addImage(
        Vw(value.minX),
        Vw(value.minY),
        Vw(value.width),
        Vw(value.height),
        ``,
      ),
      body = this.body,
      result4 = this.openLeaf(arg4, this.leafOpacity);
    body.open(`use`);
    body.attr(`href`, `#${result3.id}`);
    body.close();
    body.closeElements(result4);
    this.rasterRequests.push({
      node: arg1,
      part: arg2,
      area: value,
      scale: result2,
      pixelWidth: Math.max(1, Math.ceil(value.width * result2)),
      pixelHeight: Math.max(1, Math.ceil(value.height * result2)),
      image: result3,
    });
  }
  openLeaf(arg1, arg2) {
    let body = this.body;
    body.styleNextElement(arg1, arg2);
    for (let value of this.paintClips) (body.open(`g`), body.attr(value.attribute, Bw(value.id)));
    return this.paintClips.length;
  }
};
function o6t(arg1) {
  if (arg1 == null) return false;
  for (let value of arg1)
    if (value.type === v6.Shader && value.enabled && value.url.length > 0) return true;
  return false;
}

function s6t(arg1) {
  switch (arg1.kind) {
    case 0:
    case 1:
      break;
    case 2:
      (arg1.path.delete(), arg1.clip?.path.delete());
      break;
    default:
      throw Error(`Unhandled raster: ${arg1.kind}`);
  }
}

function c6t(arg1, arg2, arg3) {
  let value = new r5();
  value.open(`svg`);
  value.attr(`xmlns`, `http://www.w3.org/2000/svg`);
  value.attr(`width`, Vw(arg2));
  value.attr(`height`, Vw(arg3));
  value.open(`defs`);
  n6t(value, arg1, arg2, arg3, `g`);
  value.close();
  value.open(`rect`);
  value.attr(`width`, Vw(arg2));
  value.attr(`height`, Vw(arg3));
  value.attr(`fill`, Bw(`g`));
  value.close();
  value.close();
  return value.toString();
}

function l6t(arg1, arg2, arg3) {
  let value = new r5();
  value.open(`svg`);
  value.attr(`xmlns`, `http://www.w3.org/2000/svg`);
  value.attr(`viewBox`, `0 0 ${Vw(arg2)} ${Vw(arg3)}`);
  value.attr(`preserveAspectRatio`, `none`);
  Z3t(value, arg1, `fill-rule`, void 0);
  value.close();
  value.close();
  return value.toString();
}

async function u6t(arg1, arg2, arg3) {
  let skiaRenderer = arg1.skiaRenderer,
    assetManager = arg1.assetManager,
    result = assetManager.createConsumer(s4.RasterExport);
  try {
    let value = await Lw(arg1, result, () => {
        let result4 = R3t(arg2, arg3.worldTransform);
        Iw(skiaRenderer, {
          nodes: arg2,
          transform: new w6().translate(-result4.minX, -result4.minY),
          cullBounds: result4,
          scale: 1,
          width: Math.max(1, Math.ceil(+result4.width)),
          height: Math.max(1, Math.ceil(+result4.height)),
          worldTransform: arg3.worldTransform,
          backgroundColor: arg3.backgroundColor,
        });
        return result4;
      }),
      value2 = new a6t(arg1, {
        idPrefix: ``,
        backgroundColor: arg3.backgroundColor,
      });
    arg1.withoutAnimations(() => {
      assetManager.beginFrame(result);
      try {
        value2.writeNodes(arg2, value, arg3.worldTransform);
      } finally {
        assetManager.endFrame();
      }
    });
    await value2.resolveRasters();
    let value3 = new Map();
    for (let value5 of value2.imageUrls) {
      let value6;
      try {
        value6 = await arg1.resourceLoader.fetch(value5, fb.ExportAsset);
      } catch (error) {
        throw Error(`Unable to embed the image ${value5}.`, {
          cause: error,
        });
      }
      value3.set(value5, ZWe(value6));
    }
    value2.setImageUrls(value3);
    let result2 = Vw(value.width),
      result3 = Vw(value.height),
      value4 = new r5();
    value4.open(`svg`);
    value4.attr(`xmlns`, `http://www.w3.org/2000/svg`);
    value4.attr(`width`, result2);
    value4.attr(`height`, result3);
    value4.attr(`viewBox`, `0 0 ${result2} ${result3}`);
    value2.writeContentTo(value4);
    value4.close();
    return {
      data: new TextEncoder().encode(value4.toString()),
      width: value.width,
      height: value.height,
    };
  } finally {
    assetManager.disposeConsumer(result);
  }
}

function d6t(arg1) {
  return arg1?.find((arg12) => arg12.enabled);
}

function f6t(arg1, arg2, arg3) {
  switch (arg1.type) {
    case T6.LinearGradient:
    case T6.RadialGradient:
      return k6t(arg1, arg2, arg3).image;
    case T6.AngularGradient:
      return N6t(arg1);
    default: {
      let type = arg1.type;
      throw Error(`Unhandled gradient fill type: ${JSON.stringify(type)}`);
    }
  }
}

function Ww(arg1, arg2, value = {}) {
  let { writer, node, properties } = arg2,
    value2 = value.fills ?? properties.fills,
    value3 = value.width ?? properties.width,
    value4 = value.height ?? properties.height,
    value5 = value.node ?? node,
    value6 = value2?.filter((arg12) => arg12.enabled) ?? [];
  if (value6.length === 0) return;
  if (w6t(value6)) {
    let result2 = writer.renderFillsImage(value3, value4, value5);
    arg1.backgroundImage = {
      toString: () => `url('${Vb(result2.value)}')`,
    };
    arg1.backgroundRepeat = `no-repeat`;
    arg1.backgroundSize = `100% 100%`;
    return;
  }
  let items = [...value6],
    value7 = items[0];
  value7 !== void 0 &&
    value7.type === T6.Color &&
    ((arg1.backgroundColor = value7.color), items.shift());
  let result = items
    .reverse()
    .map((item) => E6t(writer, item, value3, value4))
    .filter((item) => item !== void 0);
  result.length > 0 &&
    ((arg1.backgroundImage = result.map((item) => item.image).join(`, `)),
    (arg1.backgroundRepeat = result.map((item) => item.repeat).join(`, `)),
    (arg1.backgroundSize = result.map((item) => item.size).join(`, `)),
    result.map((item) => item.position).filter((item) => item !== void 0).length > 0 &&
      (arg1.backgroundPosition = result.map((item) => item.position ?? `0% 0%`).join(`, `)));
  T6t(arg1, value6, value7?.type === T6.Color);
}

function p6t(arg1, arg2) {
  let value = arg2.properties.fills?.filter((arg12) => arg12.enabled) ?? [];
  if (value.length === 0) return ((arg1.color = `transparent`), false);
  if (value.length === 1) {
    let [value2] = value;
    if (value2.type === T6.Color) return ((arg1.color = value2.color), false);
  }
  Ww(arg1, arg2);
  C6t(arg1);
  return true;
}

function m6t(arg1, arg2) {
  let value = arg2.properties.fills?.filter((arg12) => arg12.enabled) ?? [];
  if (value.length !== 1) return;
  let [value2] = value,
    blendMode = value2?.blendMode;
  blendMode && blendMode !== `normal` && (arg1.mixBlendMode = Bb(blendMode));
}

function h6t(arg1) {
  switch (arg1.type) {
    case T6.Color:
    case T6.LinearGradient:
    case T6.RadialGradient:
    case T6.AngularGradient:
      return 0;
    case T6.Image:
      return arg1.opacityPercent === 100 && arg1.transform == null ? 0 : 1;
    case T6.MeshGradient:
    case T6.Shader:
      return 2;
    default:
      throw Error(`Unhandled fill type: ${JSON.stringify(arg1)}`);
  }
}

function g6t(arg1) {
  let value = arg1?.filter((arg12) => arg12.enabled) ?? [];
  if (value.length === 0) return;
  let value2 = false;
  for (let value3 of value) {
    let result2 = h6t(value3);
    if (result2 === 2) return;
    result2 === 1 && (value2 = true);
  }
  let result = value.some((item) => item.blendMode !== void 0 && item.blendMode !== `normal`);
  if ((value.length > 1 && result && !_6t(value[0]) && (value2 = true), value2)) return value;
}

function _6t(arg1) {
  return (
    arg1.type === T6.Color &&
    (arg1.blendMode === void 0 || arg1.blendMode === `normal`) &&
    u6(arg1.color)[3] >= 1
  );
}

function v6t(arg1, arg2, arg3, arg4, arg5) {
  for (let value of arg3)
    value.type === T6.Image
      ? S6t(arg1, arg2, value, arg4, arg5)
      : arg1.element(`div`, {
          style: b6t(arg1, value, arg4, arg5),
        });
}

function y6t(arg1) {
  let options = {
    position: `absolute`,
    top: 0,
    left: 0,
    width: `100%`,
    height: `100%`,
  };
  arg1.blendMode !== void 0 &&
    arg1.blendMode !== `normal` &&
    (options.mixBlendMode = Bb(arg1.blendMode));
  return options;
}

function b6t(arg1, arg2, arg3, arg4) {
  let result = y6t(arg2);
  if (arg2.type === T6.Color) result.backgroundColor = arg2.color;
  else {
    let result2 = E6t(arg1, arg2, arg3, arg4);
    result2 &&
      ((result.backgroundImage = result2.image),
      (result.backgroundRepeat = result2.repeat),
      (result.backgroundSize = result2.size),
      result2.position !== void 0 && (result.backgroundPosition = result2.position));
  }
  return result;
}

function x6t(arg1, arg2, arg3, arg4, arg5) {
  let value;
  if (arg3.transform != null) {
    let value2 = new w6();
    O6(arg3, value2);
    let mode = arg3.mode;
    switch (mode) {
      case E6.Stretch: {
        let value3 = new w6();
        k6(mode, value2, arg4, arg5, 0, 0, value3);
        value = {
          regionBox: value3,
          transform: value2,
          clips: A6(arg3),
        };
        break;
      }
      case E6.Cover:
      case E6.Contain: {
        let status = arg1.sceneManager.assetManager.requestAsset(arg3.url, arg2).status;
        switch (status.kind) {
          case i4.Resolved: {
            let value3 = new w6();
            k6(mode, value2, arg4, arg5, status.width, status.height, value3);
            value = {
              regionBox: value3,
              transform: value2,
              clips: A6(arg3),
            };
            break;
          }
          case i4.Unresolved:
          case i4.Unavailable:
            break;
          default:
            throw Error(`Unhandled asset status: ${JSON.stringify(status)}`);
        }
        break;
      }
      default:
        throw Error(`Unhandled stretch mode: ${mode}`);
    }
  }
  return value;
}

function S6t(arg1, arg2, arg3, arg4, arg5) {
  let result = y6t(arg3);
  arg3.opacityPercent !== 100 && (result.opacity = Rb(arg3.opacityPercent / 100));
  let text = `url('${Vb(arg1.resolveImageUrl(arg3.url))}')`,
    result2 = x6t(arg1, arg2, arg3, arg4, arg5);
  if (result2 == null) {
    let result3 = D6t(arg3.mode);
    arg1.element(`div`, {
      style: {
        ...result,
        backgroundImage: text,
        backgroundRepeat: `no-repeat`,
        backgroundSize: result3.size,
        backgroundPosition: result3.position,
      },
    });
  } else {
    let regionBox = result2.regionBox,
      options = {
        position: `absolute`,
        top: 0,
        left: 0,
        width: `100%`,
        height: `100%`,
        transformOrigin: `0 0`,
        backgroundImage: text,
        backgroundRepeat: `no-repeat`,
        backgroundSize: `100% 100%`,
      };
    result.overflow = `hidden`;
    result.borderRadius = `inherit`;
    result2.clips
      ? ((options.transform = O6t(result2.transform, regionBox.a, regionBox.d)),
        arg1.element(`div`, {
          style: result,
          children: () => {
            arg1.element(`div`, {
              style: {
                position: `absolute`,
                left: qw(o3(regionBox.tx, arg4)),
                top: qw(o3(regionBox.ty, arg5)),
                width: qw(o3(regionBox.a, arg4)),
                height: qw(o3(regionBox.d, arg5)),
                overflow: `hidden`,
              },
              children: () => {
                arg1.element(`div`, {
                  style: options,
                });
              },
            });
          },
        }))
      : ((options.transform = O6t(
          new w6().set(o3(1, arg4), 0, 0, o3(1, arg5), 0, 0).append(regionBox).append(result2.transform),
          arg4,
          arg5,
        )),
        arg1.element(`div`, {
          style: result,
          children: () => {
            arg1.element(`div`, {
              style: options,
            });
          },
        }));
  }
}

function C6t(arg1) {
  arg1.backgroundClip = `text`;
  arg1.WebkitBackgroundClip = `text`;
  arg1.WebkitTextFillColor = `transparent`;
  arg1.color = `transparent`;
}

function w6t(arg1) {
  for (let value of arg1) if (h6t(value) !== 0) return true;
  return false;
}

function T6t(arg1, arg2, arg3) {
  if (arg2.length <= 1) return;
  let value = arg3 ? arg2.slice(1) : arg2;
  if (value.length === 0) return;
  let result = [...value].reverse().map((item) => Bb(item.blendMode ?? `normal`));
  result.every((item) => item === `normal`) || (arg1.backgroundBlendMode = result.join(`, `));
}

function E6t(arg1, arg2, arg3, arg4) {
  switch (arg2.type) {
    case T6.Color:
      return {
        image: `linear-gradient(${arg2.color}, ${arg2.color})`,
        repeat: `no-repeat`,
        size: `100% 100%`,
      };
    case T6.Image:
      return {
        image: `url('${Vb(arg1.resolveImageUrl(arg2.url))}')`,
        repeat: `no-repeat`,
        ...D6t(arg2.mode),
      };
    case T6.LinearGradient:
    case T6.RadialGradient:
      return k6t(arg2, arg3, arg4);
    case T6.AngularGradient:
      return {
        image: N6t(arg2),
        repeat: `no-repeat`,
        size: `100% 100%`,
      };
    case T6.MeshGradient:
    case T6.Shader:
      return;
    default:
      throw Error(`Unhandled fill type: ${JSON.stringify(arg2)}`);
  }
}

function D6t(arg1) {
  switch (arg1) {
    case E6.Stretch:
      return {
        size: `100% 100%`,
      };
    case E6.Cover:
      return {
        size: `cover`,
        position: `center`,
      };
    case E6.Contain:
      return {
        size: `contain`,
        position: `center`,
      };
    default:
      throw Error(`Unhandled stretch mode: ${arg1}`);
  }
}

function O6t(arg1, arg2, arg3) {
  let result = new w6()
    .set(arg2, 0, 0, arg3, 0, 0)
    .append(arg1)
    .append(new w6().set(o3(1, arg2), 0, 0, o3(1, arg3), 0, 0));
  return `matrix(${Rb(result.a)}, ${Rb(result.b)}, ${Rb(result.c)}, ${Rb(result.d)}, ${Rb(result.tx)}, ${Rb(result.ty)})`;
}

function k6t(arg1, arg2, arg3) {
  let result = I6(arg1, arg2, arg3);
  return arg1.type === T6.RadialGradient && arg1.rotationDegrees !== 0
    ? {
        image: `url("${Vb(A6t(arg1, arg2, arg3))}")`,
        repeat: `no-repeat`,
        size: `100% 100%`,
      }
    : {
        image:
          arg1.type === T6.LinearGradient
            ? j6t(arg1, arg2, arg3, result)
            : M6t(arg1, arg2, arg3, result),
        repeat: `no-repeat`,
        size: `100% 100%`,
      };
}

function A6t(arg1, arg2, arg3) {
  let result = c6t(arg1, Math.max(1, arg2), Math.max(1, arg3));
  return `data:image/svg+xml,${encodeURIComponent(result)}`;
}

function j6t(arg1, arg2, arg3, arg4) {
  let result = Gw(arg4.end, arg4.start);
  return Kw(result) < 1e-6
    ? `linear-gradient(0deg, ${P6t(arg1, arg4, arg2, arg3)})`
    : `linear-gradient(${Rb(c3(Math.atan2(result[0], -result[1])))}deg, ${P6t(arg1, arg4, arg2, arg3)})`;
}

function M6t(arg1, arg2, arg3, arg4) {
  let result = Gw(arg4.end, arg4.start);
  return `radial-gradient(ellipse ${qw(Kw(Gw(arg4.ellipsePoint, arg4.start)) / Math.max(arg2, 1e-6))} ${qw(Kw(result) / Math.max(arg3, 1e-6))} at ${qw(arg1.center[0])} ${qw(arg1.center[1])}, ${F6t(arg1)})`;
}

function N6t(arg1) {
  return `conic-gradient(from ${Rb(-arg1.rotationDegrees)}deg at ${qw(arg1.center[0])} ${qw(arg1.center[1])}, ${F6t(arg1)})`;
}

function P6t(arg1, arg2, arg3, arg4) {
  let result = Gw(arg2.end, arg2.start),
    result2 = Kw(result);
  if (result2 < 1e-6) return F6t(arg1);
  let items = [result[0] / result2, result[1] / result2],
    items2 = [arg3 / 2, arg4 / 2],
    value = Math.abs(arg3 * items[0]) + Math.abs(arg4 * items[1]) || 1e-6;
  return arg1.stops
    .toSorted((arg12, arg22) => arg12.position - arg22.position)
    .map((item) => {
      let result3 = Rb(
        (0.5 + z6t(Gw(L6t(arg2.start, R6t(result, 2 * item.position - 1)), items2), items) / value) *
          100,
      );
      return `${I6t(arg1, item.color)} ${result3}%`;
    })
    .join(`, `);
}

function F6t(arg1) {
  return arg1.stops
    .toSorted((arg12, arg2) => arg12.position - arg2.position)
    .map((item) => `${I6t(arg1, item.color)} ${qw(item.position)}`)
    .join(`, `);
}

function I6t(arg1, arg2) {
  return r6(arg2, arg1.opacityPercent / 100);
}

function Gw(arg1, arg2) {
  return [arg1[0] - arg2[0], arg1[1] - arg2[1]];
}

function L6t(arg1, arg2) {
  return [arg1[0] + arg2[0], arg1[1] + arg2[1]];
}

function R6t(arg1, arg2) {
  return [arg1[0] * arg2, arg1[1] * arg2];
}

function z6t(arg1, arg2) {
  return arg1[0] * arg2[0] + arg1[1] * arg2[1];
}

function Kw(arg1) {
  return Math.hypot(arg1[0], arg1[1]);
}

function qw(arg1) {
  return `${Rb(arg1 * 100)}%`;
}

var Jw = 1200;
var Yw = 1200;
var B6t = 8;
var V6t = `#00000073`;
var H6t = 28;
var U6t = 20;
var W6t = 4;
var G6t = 360;
var K6t = `#8a8a8f`;
var q6t = 280;
var J6t = 24;
function Y6t(arg1, arg2) {
  let paint = new q.Paint();
  paint.setAntiAlias(true);
  paint.setStyle(q.PaintStyle.Stroke);
  paint.setStrokeWidth(2);
  paint.setColor(u6(K6t));
  arg1.save();
  arg1.clipPath(arg2, q.ClipOp.Intersect, true);
  arg1.drawPath(arg2, paint);
  arg1.restore();
  paint.delete();
}

var X6t = `M12 2a10 10 0 1 0 0 20a10 10 0 1 0 0-20 M12 2a14.5 14.5 0 0 0 0 20a14.5 14.5 0 0 0 0-20 M2 12h20`;
var Xw = class extends SceneNode {
  get canBeReusable() {
    return false;
  }
  constructor(arg1, arg2) {
    super(arg1, `browser`, arg2);
    this._fillPath = null;
    this.strokePath = new $Ze(this);
    this._isLive = false;
    this._isInteracting = false;
    this._hasPointer = false;
    this._isLoading = false;
    this._canGoBack = false;
    this._canGoForward = false;
    this._hasPage = false;
    this._isPicking = false;
    this._snapshotFragments = [];
    this._snapshotPersisted = false;
    this._snapshotStale = false;
    this.capturing = false;
  }
  onInsertToScene(arg1) {
    super.onInsertToScene(arg1);
    arg1.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
  }
  onParentChange(arg1, arg2) {
    super.onParentChange(arg1, arg2);
    arg2 && this.manager?.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
  }
  onPropertyChanged(arg1) {
    super.onPropertyChanged(arg1);
    (arg1 === `cornerRadius` || arg1 === `width` || arg1 === `height`) &&
      (this._fillPath?.delete(), (this._fillPath = null));
    this.strokePath.onPropertyChanged(arg1);
    arg1 === `enabled` && this.manager?.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `strokeFills`:
      case `strokeWidth`:
      case `strokeAlignment`:
      case `lineCap`:
      case `lineDash`:
        return Qb.Shape;
    }
    return super.classifyVisualChange(arg1);
  }
  unionStrokeBounds(arg1) {
    this.strokePath.unionBoundsInto(this.getFillPath(), arg1);
  }
  computeSilhouetteLocalBounds(arg1) {
    arg1.copyFrom(this.localBounds());
    P6(this.properties.resolved.strokeFills) && this.unionStrokeBounds(arg1);
  }
  getFillPath() {
    if (this._fillPath) return this._fillPath;
    let pathBuilder = new q.PathBuilder();
    sUe(
      pathBuilder,
      0,
      0,
      this.properties.resolved.width,
      this.properties.resolved.height,
      this.properties.resolved.cornerRadius,
    );
    this._fillPath = pathBuilder.detachAndDelete();
    return this._fillPath;
  }
  pointerHitTest(arg1, arg2, arg3, arg4, arg5) {
    if (this.destroyed || !this.properties.resolved.enabled) return null;
    if (this.containsPointInBoundingBox(arg3, arg4)) return this;
    if (!this.getVisualWorldBounds().containsPoint(arg3, arg4)) return null;
    let result = this.worldToLocal(arg3, arg4);
    return P6(this.properties.resolved.strokeFills) &&
      this.strokePath.containsPoint(this.getFillPath(), result.x, result.y)
      ? this
      : null;
  }
  describeSilhouette(arg1) {
    let fillPath = this.getFillPath();
    arg1.fillPath = fillPath;
    arg1.fillIncluded = true;
    this.strokePath.describeSilhouette(arg1, fillPath);
  }
  silhouetteAsAnalyticShape(arg1, arg2) {
    return rQe(this, arg1, true, arg2);
  }
  get isHandedOff() {
    return this.manager?.handedOffBrowserNode === this;
  }
  setDevice(arg1, arg2) {
    let value = this.properties.resolved.deviceId ?? `responsive`,
      value2 = this.properties.resolved.pageZoom ?? 1;
    arg1.update(this, {
      deviceId: arg2 === `responsive` ? void 0 : arg2,
    });
    let result = Cn(arg2);
    z(result)
      ? arg1.update(this, {
          width: result.width * value2,
          height: result.height * value2,
        })
      : arg2 !== value &&
        arg1.update(this, {
          width: Jw * value2,
          height: Yw * value2,
        });
  }
  setPageZoom(arg1, arg2) {
    arg1.update(this, {
      pageZoom: arg2 === 1 ? void 0 : arg2,
    });
    let result = Cn(this.properties.resolved.deviceId ?? `responsive`);
    z(result) &&
      arg1.update(this, {
        width: result.width * arg2,
        height: result.height * arg2,
      });
  }
  cycleViewportDevice(arg1) {
    let value = Sn,
      value2 = this.properties.resolved.deviceId ?? `responsive`,
      result = value.findIndex((item) => item.id === value2);
    this.setDevice(arg1, value[(result + 1) % value.length].id);
  }
  get isCapturing() {
    return this.capturing;
  }
  clearPageState() {
    this.hasPage = false;
    this.isLive = false;
    this.isInteracting = false;
    this.hasPointer = false;
    this.isLoading = false;
    this.setNavigationState(false, false);
    this.setPickerState(false, void 0);
  }
  get hasPage() {
    return this._hasPage;
  }
  set hasPage(arg1) {
    this._hasPage !== arg1 && ((this._hasPage = arg1), this.manager?.requestFrame());
  }
  get canGoBack() {
    return this._canGoBack;
  }
  get canGoForward() {
    return this._canGoForward;
  }
  setNavigationState(arg1, arg2) {
    (this._canGoBack !== arg1 || this._canGoForward !== arg2) &&
      ((this._canGoBack = arg1), (this._canGoForward = arg2), this.manager?.requestFrame());
  }
  get isLoading() {
    return this._isLoading;
  }
  set isLoading(arg1) {
    this._isLoading !== arg1 && ((this._isLoading = arg1), this.manager?.requestFrame());
  }
  get isPicking() {
    return this._isPicking;
  }
  get pick() {
    return this._pick;
  }
  get isPickerEngaged() {
    return this._isPicking || this._pick !== void 0;
  }
  setPickerState(arg1, arg2) {
    (this._isPicking !== arg1 || this._pick !== arg2) &&
      ((this._isPicking = arg1),
      (this._pick = arg2),
      this.manager?.scenegraph.emit(`nodePropertyChange`, this, `browserPick`),
      this.manager?.requestFrame());
  }
  get isInteracting() {
    return this._isInteracting;
  }
  set isInteracting(arg1) {
    this._isInteracting !== arg1 &&
      ((this._isInteracting = arg1), this.manager?.actions.invalidate(), this.manager?.requestFrame());
  }
  get hasPointer() {
    return this._hasPointer;
  }
  set hasPointer(arg1) {
    this._hasPointer !== arg1 && ((this._hasPointer = arg1), this.manager?.requestFrame());
  }
  getUIColor() {
    return this._hasPointer
      ? this.manager?.colorScheme === `dark`
        ? Gb.BROWSER_BORDER_DARK
        : Gb.BROWSER_BORDER_LIGHT
      : super.getUIColor();
  }
  get isLive() {
    return this._isLive;
  }
  get viewport() {
    let resolved = this.properties.resolved,
      value = resolved.pageZoom ?? 1;
    return {
      width: resolved.width / value,
      height: resolved.height / value,
    };
  }
  set isLive(arg1) {
    this._isLive !== arg1 &&
      ((this._isLive = arg1),
      arg1 && (this.clearSnapshot(), (this._snapshotStale = true)),
      this.damage());
  }
  get hasSnapshot() {
    return this._snapshotFragments.length > 0;
  }
  setCapturing(arg1) {
    this.capturing !== arg1 &&
      ((this.capturing = arg1), (this.captureProgress = arg1 ? 0 : void 0), this.damage());
  }
  setCaptureProgress(arg1) {
    this.capturing &&
      ((this.captureProgress = Math.min(1, Math.max(0, arg1))), this.manager?.requestFrame());
  }
  async updateSnapshotPixels(arg1, arg2, arg3, arg4, arg5) {
    let value = await this.manager?.assetManager.imageFromRawPixels(arg1, arg2, arg3, arg4);
    !value || this.destroyed
      ? value?.delete()
      : (arg5
          ? (this._snapshotFragments.unshift({
              image: value,
              rect: arg5,
            }),
            (this._snapshotPersisted = false))
          : this.replaceWithFullCover(value),
        this.damage());
  }
  updateSnapshot(arg1) {
    let result = q.Images.deferredFromEncodedData(arg1, q.AlphaType.Premul);
    return result ? (this.replaceWithFullCover(result), this.damage(), true) : false;
  }
  replaceWithFullCover(arg1) {
    this.deleteSnapshotFragments();
    this._snapshotFragments.push({
      image: arg1,
    });
    this._snapshotPersisted = false;
    this._snapshotStale = false;
  }
  markSnapshotPersisted() {
    this._snapshotPersisted ||
      ((this._snapshotPersisted = true), (this._snapshotStale = false), this.damage());
  }
  deleteSnapshotFragments() {
    for (let value of this._snapshotFragments) value.image.delete();
    this._snapshotFragments = [];
  }
  clearSnapshot() {
    this._snapshotFragments.length !== 0 &&
      (this.deleteSnapshotFragments(), (this._snapshotPersisted = false), this.damage());
  }
  get canPunchHole() {
    let resolved = this.properties.resolved;
    return resolved.opacity < 1
      ? false
      : !resolved.effects?.some(
          (arg1) => arg1.enabled && (arg1.type === v6.LayerBlur || arg1.type === v6.BackgroundBlur),
        );
  }
  renderContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = this.localBounds(),
      fillPath = this.getFillPath(),
      value = this.hasSDFBasedShaders ? this.strokePath.getPath(fillPath) : void 0;
    this.manager?.sdfManager.updateSDFPathsForNode(
      this,
      value && [
        {
          path: value,
          width: result.width,
          height: result.height,
          clip: this.strokePath.getClip(fillPath),
        },
      ],
    );
    let value2 = this.isLive && arg5 === Ow.Canvas && this.canPunchHole ? 1 : 0,
      value3 =
        value2 === 0 &&
        (this.isHandedOff || this.capturing || (arg5 === Ow.Canvas && this.needsDesktopApp));
    arg2.save();
    arg2.clipPath(fillPath, q.ClipOp.Intersect, true);
    let result2 = arg1.layerBlurRenderer.beginBlur(arg2, result, value3 ? B6t : 0, mw.Clamp, arg5),
      result3 = this.renderPage(
        result2.canvas,
        result.width,
        result.height,
        arg4,
        1,
        value2,
        this.properties.resolved.cornerRadius,
      );
    if (
      (arg1.layerBlurRenderer.endBlur(),
      arg2.restore(),
      result3 ||
        (Y6t(arg2, fillPath),
        !this.capturing &&
          this.properties.resolved.url &&
          this.renderPlaceholder(arg1, arg2, arg5, result.width, result.height)),
      value2 === 0 && arg5 === Ow.Canvas && this.needsDesktopApp)
    ) {
      let paint = new q.Paint();
      paint.setAntiAlias(true);
      paint.setColor(u6(V6t));
      arg2.drawPath(fillPath, paint);
      paint.delete();
    }
    arg1.shadowRenderer.drawInnerShadows(arg2, this, arg4, arg5);
    return this.strokePath.render(arg2, fillPath, arg1, result, arg4, arg5, arg6);
  }
  renderCaptureIndicator(arg1, arg2) {
    let captureProgress = this.captureProgress;
    if (!this.capturing || captureProgress === void 0 || !this.manager) return;
    let camera = this.manager.camera;
    if (!this.isEnabledInTree() || !camera.renderBounds.intersects(this.getVisualWorldBounds())) return;
    arg2.save();
    arg2.concat(this.getWorldMatrix().toArray(arg1.matrixArrayScratch));
    let result = this.localBounds(),
      value = 1 / (camera.zoom || 1),
      value2 = result.minX + result.width / 2,
      value3 = result.minY + result.height / 2,
      value4 = U6t * value,
      paint = new q.Paint();
    paint.setAntiAlias(true);
    paint.setStyle(q.PaintStyle.Fill);
    paint.setColorComponents(20 / 255, 20 / 255, 20 / 255, 0.45);
    arg2.drawCircle(value2, value3, H6t * value, paint);
    paint.delete();
    let paint2 = new q.Paint();
    paint2.setAntiAlias(true);
    paint2.setStyle(q.PaintStyle.Stroke);
    paint2.setStrokeWidth(W6t * value);
    paint2.setColorComponents(1, 1, 1, 0.25);
    arg2.drawCircle(value2, value3, value4, paint2);
    paint2.delete();
    let paint3 = new q.Paint();
    paint3.setAntiAlias(true);
    paint3.setStyle(q.PaintStyle.Stroke);
    paint3.setStrokeWidth(W6t * value);
    paint3.setStrokeCap(q.StrokeCap.Round);
    paint3.setColorComponents(1, 1, 1, 1);
    let items = [value2 - value4, value3 - value4, value2 + value4, value3 + value4];
    if (captureProgress <= 0) {
      this.manager.requestFrame();
      let value5 = ((performance.now() / 1e3) * G6t) % 360;
      arg2.drawArc(items, value5, 90, false, paint3);
    } else arg2.drawArc(items, -90, 360 * captureProgress, false, paint3);
    paint3.delete();
    arg2.restore();
  }
  renderPlaceholder(arg1, arg2, arg3, arg4, arg5) {
    let result = e1(this.properties.resolved.url ?? ``, false, this.page?.document?.uri),
      placeholderView = this.getPlaceholderView(arg1, result),
      nodeBounds = placeholderView.getNodeBounds();
    if (nodeBounds.width <= 0 || nodeBounds.height <= 0) return;
    let result2 = Math.min(1, (arg4 - 32) / nodeBounds.width, (arg5 - 32) / nodeBounds.height);
    result2 <= 0 ||
      (arg2.save(),
      arg2.translate((arg4 - nodeBounds.width * result2) / 2, (arg5 - nodeBounds.height * result2) / 2),
      arg2.scale(result2, result2),
      placeholderView.render(arg1, arg2, arg3),
      arg2.restore());
  }
  getPlaceholderView(arg1, arg2) {
    (this.placeholderView && this.placeholderUrl === arg2) ||
      (this.placeholderView?.destroy(),
      (this.placeholderUrl = arg2),
      (this.placeholderView = new Wx({
        width: q6t,
        height: `fit`,
        layout: z6.Vertical,
        alignItems: H6.Center,
        childSpacing: 8,
        children: [
          new Zx({
            width: J6t,
            height: J6t,
            path: X6t,
            pathBounds: Q4.MakeXYWH(0, 0, 24, 24),
            outlineColor: K6t,
            outlineWidth: 1.5,
          }),
          new Gx(arg1, {
            width: q6t,
            fontSize: 12,
            fontFamily: `Inter`,
            fontWeight: `500`,
            content: arg2,
            color: K6t,
            lineHeight: 16,
            textAlign: `center`,
            textGrowth: `fixed-width`,
            maxLines: 1,
            ellipsis: `…`,
            renderAsPath: true,
          }),
        ],
      })),
      this.placeholderView.performLayout());
    return this.placeholderView;
  }
  get needsDesktopApp() {
    let manager = this.manager;
    return (
      manager !== void 0 &&
      manager.browserManager === void 0 &&
      !!this.properties.resolved.url &&
      manager.selectionManager.selectedNodes.has(this)
    );
  }
  renderPage(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
    let value = arg5 > 0 && arg6 < 1 ? (arg8 ?? this.stillLayers(Math.max(arg2, arg3) * arg4)) : [],
      paint = new q.Paint();
    if ((paint.setAntiAlias(true), value.length > 0)) {
      let result = arg1.save();
      arg5 < 1 && (paint.setAlphaf(arg5), arg1.saveLayer(paint));
      paint.setColorComponents(1, 1, 1, 1);
      let value2 = 1 / arg4;
      arg1.drawRRect(h6(m6(0, 0, arg2, arg3, arg7), -value2), paint);
      this.drawStillLayers(arg1, value, arg2, arg3, paint);
      arg1.restoreToCount(result);
    }
    arg6 > 0 &&
      (paint.setBlendMode(q.BlendMode.DstOut),
      paint.setAlphaf(arg6),
      arg1.drawRect4f(0, 0, arg2, arg3, paint));
    paint.delete();
    return arg6 > 0 || value.length > 0;
  }
  drawStillLayers(arg1, arg2, arg3, arg4, arg5) {
    let { width, height } = this.properties.resolved;
    arg1.save();
    let image = arg2.find((item) => !item.rect)?.image;
    if (image) {
      let options = {
          width: image.width(),
          height: image.height(),
        },
        result = y3(options, Q4.MakeXYWH(0, 0, width, height)),
        result2 = y3(options, Q4.MakeXYWH(0, 0, arg3, arg4)),
        value = result2.width / result.width;
      arg1.translate(result2.x - result.x * value, result2.y - result.y * value);
      arg1.scale(value, value);
    }
    for (let { image: image2, rect } of arg2) {
      if (image2.width() <= 0 || image2.height() <= 0) continue;
      let value;
      if (rect) value = [rect.x, rect.y, rect.x + rect.width, rect.y + rect.height];
      else {
        let result = y3(
          {
            width: image2.width(),
            height: image2.height(),
          },
          Q4.MakeXYWH(0, 0, width, height),
        );
        value = [result.left, result.top, result.right, result.bottom];
      }
      arg1.drawImageRect(
        image2,
        [0, 0, image2.width(), image2.height()],
        value,
        arg5,
        false,
        q.FilterMode.Linear,
        q.MipmapMode.Linear,
      );
    }
    arg1.restore();
  }
  stillLayers(arg1) {
    let _snapshotFragments = this._snapshotFragments,
      value =
        (_snapshotFragments.length === 0 || this._snapshotPersisted) && !this._snapshotStale
          ? eT(this)
          : void 0;
    if (value && this.manager) {
      let result = this.manager.assetManager.requestAsset(value, this, {
          optional: true,
        }),
        value2 =
          result.status.kind === i4.Resolved
            ? this.manager.assetManager.requestImage(result, arg1, {
                allowDowngrade: _snapshotFragments.length === 0,
              })
            : void 0;
      value2 &&
        (this.deleteSnapshotFragments(),
        (_snapshotFragments = [
          {
            image: value2,
          },
        ]));
    }
    return _snapshotFragments;
  }
  exportSvg(arg1) {
    arg1.beginEffects();
    arg1.raster();
    arg1.endEffects();
  }
  exportCode(arg1) {
    if (!arg1.canExportNode(this)) return;
    let options = {},
      result = Hb(arg1, this),
      result2 = eT(this);
    Cx(options, result, Sx.Box);
    wx(options, result);
    result2 &&
      Ww(options, result, {
        fills: [
          {
            type: T6.Image,
            enabled: true,
            url: result2,
            mode: E6.Cover,
            opacityPercent: 100,
          },
        ],
      });
    KXe(options, result);
    ZXe(options, result);
    let result3 = arg1.elementFor(this, `div`, {
      style: options,
    });
    arg1.markRelativeStackingIfNeeded(result3);
  }
  destroy() {
    super.destroy();
    this._fillPath?.delete();
    this._fillPath = null;
    this.strokePath.destroy();
    this.manager?.guidesGraph.frameNamesManager?.frameVisibilityChanged(this);
    this.deleteSnapshotFragments();
    this._snapshotPersisted = false;
    this._snapshotStale = false;
    this.placeholderView?.destroy();
    this.placeholderView = void 0;
  }
};
var Z6t = new Set();
var Q6t = class {
  constructor(arg1, arg2) {
    this.manager = arg1;
    this.source = arg2;
    this.bounds = new Q4();
    this.overCanvas = false;
  }
  onEnter() {
    this.manager.input?.adoptPress();
    this.manager.setHighlight();
  }
  onExit() {
    this.manager.input?.dropAdoptedPress();
    this.manager.snapManager.reset();
    this.manager.requestFrame();
  }
  onPointerDown() {}
  onPointerMove(arg1) {
    arg1.buttons & 1 ? (this.overCanvas = this.place()) : this.cancel();
  }
  onPointerLeave() {
    this.overCanvas = false;
    this.container = void 0;
    this.index = void 0;
    this.manager.snapManager.reset();
  }
  onPointerUp() {
    let value = this.overCanvas && this.place(),
      { container, bounds, index } = this;
    this.cancel();
    value && this.source.drop(container, bounds.x, bounds.y, index);
  }
  onWindowBlur() {
    this.cancel();
  }
  onKeyDown(arg1) {
    return arg1.key === `Escape` ? (this.cancel(), a7.Consumed) : a7.NotConsumed;
  }
  cancel() {
    this.manager.stateManager.transitionTo(new FS(this.manager));
  }
  place() {
    let manager = this.manager,
      input = manager.input,
      result = this.source.pickedElement();
    if (!input || !result || result.width <= 0 || result.height <= 0)
      return ((this.container = void 0), (this.index = void 0), false);
    let { width, height } = result,
      result2 = Math.min(width, Math.max(0, this.source.pressX - (result.x ?? 0))),
      result3 = Math.min(height, Math.max(0, this.source.pressY - (result.y ?? 0))),
      worldMouse = input.worldMouse,
      value = worldMouse.x - result2,
      value2 = worldMouse.y - result3;
    manager.config.data.roundToPixels && ((value = Math.round(value)), (value2 = Math.round(value2)));
    this.bounds.set(value, value2, value + width, value2 + height);
    let [value3, value4] = manager.snapManager.snapBounds(this.bounds, Z6t, true);
    this.bounds.set(value + value3, value2 + value4, value + value3 + width, value2 + value4 + height);
    this.container = void 0;
    this.index = void 0;
    for (
      let result4 = manager.selectionManager.findFrameForPosition(
        worldMouse.x,
        worldMouse.y,
        void 0,
        void 0,
      );
      result4 && !result4.isPage;
      result4 = result4.parent
    )
      if (result4.canAcceptChildren()) {
        this.container = result4;
        result4.hasLayout() &&
          (this.index = result4.findInsertionIndexInLayout(worldMouse.x, worldMouse.y, void 0));
        break;
      }
    return true;
  }
  render(arg1, arg2) {
    if (!this.overCanvas) return;
    let zoom = this.manager.camera.zoom;
    this.container && lrt(arg2, this.container, this.index, zoom);
    let paint = new q.Paint();
    paint.setColor(Gb.LIGHT_BLUE);
    paint.setAntiAlias(true);
    let { left, top, right, bottom } = this.bounds;
    paint.setStyle(q.PaintStyle.Fill);
    paint.setAlphaf(0.15);
    arg2.drawRect4f(left, top, right, bottom, paint);
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setAlphaf(1);
    paint.setStrokeWidth(1 / zoom);
    arg2.drawRect4f(left, top, right, bottom, paint);
    paint.delete();
  }
};
var Zw = (function (arg1) {
  arg1[(arg1.Begin = 0)] = `Begin`;
  arg1[(arg1.Blit = 1)] = `Blit`;
  arg1[(arg1.Finish = 2)] = `Finish`;
  arg1[(arg1.Abort = 3)] = `Abort`;
  return arg1;
})({});
var $6t = 16384;
var Qw = new Map();
async function ebt(arg1) {
  let result = Qw.get(arg1.id);
  if (!result) return;
  let result2 = Math.min(arg1.width / arg1.rect.width, $6t / result.width, $6t / result.height);
  if (
    !result.context &&
    ((result.canvas = new OffscreenCanvas(
      Math.max(1, Math.round(result.width * result2)),
      Math.max(1, Math.round(result.height * result2)),
    )),
    (result.context = result.canvas.getContext(`2d`) ?? void 0),
    !result.context)
  )
    return;
  let value = new Uint32Array(arg1.pixels);
  for (let number = 0; number < value.length; number++) {
    let value3 = value[number],
      value4 = value3 >>> 24;
    if (value4 === 0 || value4 === 255)
      value[number] = (value3 & 0xff00ff00) | ((value3 & 0xff0000) >>> 16) | ((value3 & 255) << 16);
    else {
      let value5 = value4 << 8,
        value6 = $2[value5 | ((value3 >>> 16) & 255)],
        value7 = $2[value5 | ((value3 >>> 8) & 255)],
        value8 = $2[value5 | (value3 & 255)];
      value[number] = ((value4 << 24) | (value8 << 16) | (value7 << 8) | value6) >>> 0;
    }
  }
  let value2 = await createImageBitmap(
      new ImageData(new Uint8ClampedArray(arg1.pixels), arg1.width, arg1.height, {
        colorSpace: arg1.colorSpace,
      }),
    ),
    { rect } = arg1,
    result3 = Math.round(rect.x * result2),
    result4 = Math.round(rect.y * result2);
  try {
    result.context.drawImage(
      value2,
      result3,
      result4,
      Math.round((rect.x + rect.width) * result2) - result3,
      Math.round((rect.y + rect.height) * result2) - result4,
    );
  } finally {
    value2.close();
  }
}

async function tbt(arg1) {
  let result = Qw.get(arg1);
  Qw.delete(arg1);
  return !result?.canvas || !result.context
    ? null
    : ((result.context.globalCompositeOperation = `destination-over`),
      (result.context.fillStyle = `#ffffff`),
      result.context.fillRect(0, 0, result.canvas.width, result.canvas.height),
      {
        bytes: await (
          await result.canvas.convertToBlob({
            type: `image/jpeg`,
            quality: 0.85,
          })
        ).arrayBuffer(),
      });
}

var nbt = $5(
  {
    name: `image-stitch`,
    handlers: {
      0: {
        run: async ({ id: id2, width, height }) => {
          Qw.set(id2, {
            width,
            height,
          });
        },
        transferParams: () => [],
        transferResult: () => [],
      },
      1: {
        run: async (arg1) => {
          await ebt(arg1);
        },
        transferParams: (arg1) => [arg1.pixels],
        transferResult: () => [],
      },
      2: {
        run: ({ id: id2 }) => tbt(id2),
        transferParams: () => [],
        transferResult: (arg1) => (arg1 ? [arg1.bytes] : []),
      },
      3: {
        run: async ({ id: id2 }) => {
          Qw.delete(id2);
        },
        transferParams: () => [],
        transferResult: () => [],
      },
    },
  },
  workerSource,
);
var rbt = 40;
function ibt(arg1, arg2, arg3) {
  let result = Math.max(arg1.zoom, Math.min(1, arg1.fitZoom(arg2, rbt))),
    value = !f3(arg1.zoom, result, result * 1e-4),
    value2 = arg1.visibleScreenWidth / result,
    value3 = arg1.visibleScreenHeight / result,
    value4 = rbt / result;
  function handleAction(arg12, arg22, arg32, arg4, arg5) {
    let value5 = (arg12 + arg22) / 2,
      value6 = arg5 ?? value5,
      value7 = ((value6 - arg32) * arg1.zoom) / result,
      value8 = Math.abs(arg4 - 2 * value4 - (arg22 - arg12)) / 2,
      result5 = d3(value5 - value8, value6 - value7, value5 + value8);
    return arg5 === void 0
      ? result5
      : d3(
          arg12 + Math.min(value4, arg5 - arg12) - value7,
          result5,
          arg22 - Math.min(value4, arg22 - arg5) - value7,
        );
  }
  let result2 = handleAction(arg2.minX, arg2.maxX, arg1.centerX, value2, arg3?.x),
    result3 = handleAction(arg2.minY, arg2.maxY, arg1.centerY, value3, arg3?.y);
  if (
    !value &&
    (arg1.bounds.includes(arg2) ||
      (f3(result2, arg1.centerX, 0.5 / result) && f3(result3, arg1.centerY, 0.5 / result)))
  ) {
    arg1.isAnimating && arg1.setZoom(arg1.zoom, true);
    return;
  }
  let result4 = Q4.MakeXYWH(result2 - value2 / 2, result3 - value3 / 2, value2, value3);
  value
    ? arg1.zoomToBounds(result4, 0, {
        animate: true,
        maxZoom: result,
      })
    : arg1.ensureVisible(result4, {
        animate: true,
        padding: 0,
      });
}

export {
  Aw,
  Cw,
  F3t,
  Fw,
  Iw,
  Jw,
  Lw,
  M3t,
  Nw,
  Ow,
  P3t,
  Pw,
  Q6t,
  SkiaRenderer,
  V3t,
  Ww,
  Xw,
  Y6t,
  Yw,
  Zw,
  a6t,
  b3t,
  d6t,
  f6t,
  g6t,
  ibt,
  jw,
  kw,
  l6t,
  m6t,
  nbt,
  p6t,
  v3t,
  v6t,
  x3t,
  y3t,
};
