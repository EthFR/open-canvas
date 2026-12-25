import {
  $e,
  Fi,
  Gtt,
  Ktt,
  Logger,
  S_t,
  T6,
  Ua,
  Vi,
  Wtt,
  Ztt,
  _x,
  ent,
  fb,
  j4,
  jtt,
  q,
  qa,
  u6,
  v2,
  v6,
  zi,
} from "../runtime.js";

var workerClientLogger = new Logger(`pencil-editor:worker-client`);
var nnt = class {
  constructor(arg1, arg2) {
    this.resolve = arg1;
    this.reject = arg2;
  }
};
var e7 = class {
  constructor(arg1) {
    this.started = false;
    this.worker = void 0;
    this.scriptURL = void 0;
    this.nextId = 1;
    this.pending = new Map();
    this.bundle = arg1;
  }
  start() {
    if (
      ((this.started = true),
      typeof Worker < `u` &&
        typeof Blob < `u` &&
        typeof URL < `u` &&
        typeof URL.createObjectURL == `function`)
    )
      try {
        this.scriptURL = URL.createObjectURL(
          new Blob([this.bundle.script], {
            type: `text/javascript`,
          }),
        );
        this.worker = new Worker(this.scriptURL, {
          name: this.bundle.name,
        });
      } catch (error) {
        workerClientLogger.warn(
          `Failed to create the ${this.bundle.name} worker, falling back to the main thread`,
          error,
        );
        this.revokeScriptURL();
      }
    this.worker != null &&
      ((this.worker.onmessage = (arg1) => {
        let data = arg1.data,
          result = this.pending.get(data.id);
        result != null &&
          (this.pending.delete(data.id),
          data.error == null ? result.resolve(data.result) : result.reject(Error(data.error)));
      }),
      (this.worker.onerror = (arg1) => {
        workerClientLogger.warn(
          `The ${this.bundle.name} worker died, falling back to the main thread`,
          arg1.message,
        );
        this.shutdown(Error(arg1.message || `Worker error`));
      }));
  }
  call(arg1, arg2) {
    let value = this.bundle.handlers[arg1];
    this.started || this.start();
    let worker = this.worker;
    return worker == null
      ? value.run(arg2)
      : new Promise((arg12, arg22) => {
          let value2 = this.nextId++;
          this.pending.set(value2, new nnt(arg12, arg22));
          let options = {
            id: value2,
            method: arg1,
            params: arg2,
          };
          worker.postMessage(options, value.transferParams(arg2));
        });
  }
  terminate() {
    this.shutdown(Error(`Worker was terminated`));
  }
  shutdown(arg1) {
    this.worker != null && (this.worker.terminate(), (this.worker = void 0));
    this.revokeScriptURL();
    for (let [value, value2] of this.pending) value2.reject(arg1);
    this.pending.clear();
  }
  revokeScriptURL() {
    this.scriptURL != null && (URL.revokeObjectURL(this.scriptURL), (this.scriptURL = void 0));
  }
};
var shaderManagerLogger = new Logger(`pencil-editor:shader-manager`);
function int(arg1) {
  switch (arg1) {
    case `fills`:
      return 0;
    case `strokeFills`:
      return 1;
    case `effects`:
      return 2;
    default:
      throw Error(`Unknown shader binding property: ${arg1}`);
  }
}

function ant(arg1, arg2) {
  return int(arg1.property) - int(arg2.property) || arg1.index - arg2.index;
}

var ont = class {
  get loadingPromise() {
    return this._loadingPromise?.promise;
  }
  constructor(arg1, arg2, arg3, arg4) {
    this.uriString = arg1;
    this.manager = arg2;
    this.parser = arg3;
    this.onChange = arg4;
    this._state = {
      status: `init`,
    };
    this.nodes = new Set();
    this._loadingPromise = void 0;
    this.disposeWatcher = void 0;
    let result = Fi.from(arg1);
    result && (this.disposeWatcher = arg2.resourceLoader.watchFile(result, () => this.reload()));
    this.load();
  }
  get isAnimated() {
    return (
      this.state.status === `loaded` &&
      this.state.metadata.uniforms.some((item) => item.type === `time` || item.type === `mouse`)
    );
  }
  get isSDFBased() {
    return (
      this.state.status === `loaded` && this.state.metadata.uniforms.some((item) => item.type === `sdf`)
    );
  }
  isFiltering(arg1, arg2) {
    return (
      this.state.status === `loaded` &&
      this.state.metadata.uniforms.some(
        (item) =>
          item.type === `sampler2D` &&
          Gtt(Wtt(item, arg1.properties.resolveVariables(arg2.uniforms?.[item.name]))),
      )
    );
  }
  writeUniform(arg1, arg2, arg3) {
    if (this.state.status !== `loaded`) throw Error(`Shader not loaded yet: ${this.uriDisplayString()}`);
    let { effect } = this.state,
      value = new Float32Array(arg1.buffer, arg1.byteOffset, arg1.byteLength / 4),
      value2 = new Int32Array(arg1.buffer, arg1.byteOffset, arg1.byteLength / 4);
    switch (arg2.type) {
      case `float`:
        value[arg2.offset / 4] = typeof arg3 == `number` ? arg3 : arg2.defaultValue;
        break;
      case `int`:
        value2[arg2.offset / 4] = Math.trunc(typeof arg3 == `number` ? arg3 : arg2.defaultValue);
        break;
      case `bool`:
        value2[arg2.offset / 4] = (
          typeof arg3 == `boolean` ? arg3 : typeof arg3 == `number` ? arg3 !== 0 : arg2.defaultValue
        )
          ? 1
          : 0;
        break;
      case `vec`:
        if (Array.isArray(arg3))
          for (let number = 0; number < Math.min(arg2.dimension, arg3.length); number++)
            (arg2.integer ? value2 : value)[arg2.offset / 4 + number] =
              typeof arg3[number] == `number` ? arg3[number] : arg2.defaultValue[number];
        else
          for (let number = 0; number < arg2.dimension; number++)
            (arg2.integer ? value2 : value)[arg2.offset / 4 + number] = arg2.defaultValue[number];
        break;
      case `color`: {
        let [value3, value4, value5, value6] = u6(typeof arg3 == `string` ? arg3 : arg2.defaultValue);
        value[arg2.offset / 4] = value3;
        value[arg2.offset / 4 + 1] = value4;
        value[arg2.offset / 4 + 2] = value5;
        arg2.alpha && (value[arg2.offset / 4 + 3] = value6);
        break;
      }
      case `mouse`:
      case `resolution`:
        (((arg2.integer ? value2 : value)[arg2.offset / 4] = arg3[0]),
          ((arg2.integer ? value2 : value)[arg2.offset / 4 + 1] = arg3[1]));
        break;
      case `time`:
        value[arg2.offset / 4] = arg3;
        break;
      case `sampler2D`:
      case `sdf`:
        effect.updateUniformsWithTexture(arg1, arg2.name, arg3);
        break;
      default: {
        let value3 = arg2;
        shaderManagerLogger.warn(`Unhandled uniform input variant:`, value3);
        break;
      }
    }
  }
  get hasNodes() {
    return this.nodes.size !== 0;
  }
  addNode(arg1) {
    this.nodes.add(arg1);
  }
  removeNode(arg1) {
    this.nodes.delete(arg1);
    return this.nodes.size === 0;
  }
  makeShader(arg1, arg2, arg3) {
    if (this.state.status === `loaded`) return this.state.effect.makeShader(arg1, arg2, arg3);
  }
  uriDisplayString() {
    return Vi(this.uriString, this.manager.documentManager.document.uri);
  }
  get state() {
    return this._state;
  }
  set state(arg1) {
    this._state.status === `loaded` && this._state.effect.delete();
    this._state = arg1;
    let value = this._state.status !== `init` && this._state.status !== `loading`;
    if (this._loadingPromise) {
      if (value) {
        let resolve = this._loadingPromise.resolve;
        this._loadingPromise = void 0;
        resolve();
      }
    } else if (!value) {
      let value2,
        value3 = new Promise((arg12) => {
          value2 = arg12;
        });
      this._loadingPromise = {
        promise: value3,
        resolve: value2,
      };
    }
    this.onChange();
    for (let value2 of this.nodes) value2.damage();
  }
  async load() {
    if (!this.uriString.length) {
      this.state = {
        status: `error`,
      };
      return;
    }
    let result = Fi.from(this.uriString);
    if (!result) {
      this.state = {
        status: `error`,
        error: `Invalid URI`,
      };
      _x.error(
        j4().formatMessage(
          {
            id: `shaders.toast.invalidUri`,
            defaultMessage: `Invalid shader URI: “{uri}”`,
          },
          {
            uri: this.uriDisplayString(),
          },
        ),
      );
      return;
    }
    let result2 = this.manager.resourceLoader.readTextFile(result, fb.Script).then((result3) =>
      this.parser.call(Ztt.Parse, {
        source: result3,
      }),
    );
    this.state = {
      status: `loading`,
      promise: result2,
    };
    try {
      let value = await result2;
      if (this.state.status !== `loading` || this.state.promise !== result2) return;
      let value2 = new jtt(q, value);
      this.state = {
        status: `loaded`,
        effect: value2,
        metadata: Ktt(value.declarations, value2),
      };
    } catch (error) {
      if (this.state.status !== `loading` || this.state.promise !== result2) return;
      shaderManagerLogger.error(error);
      let result3 = this.uriDisplayString(),
        value,
        result4 = j4().formatMessage(
          {
            id: `shaders.toast.loadFailed`,
            defaultMessage: `Failed to load “{uri}”`,
          },
          {
            uri: result3,
          },
        );
      if (error instanceof Ua)
        switch (error.code) {
          case qa.NotFound:
            ((value = j4().formatMessage(
              {
                id: `shaders.toast.notFound`,
                defaultMessage: `Shader file not found: “{uri}”`,
              },
              {
                uri: result3,
              },
            )),
              (result4 = value));
            break;
          case qa.NotPermitted:
            ((value = j4().formatMessage(
              {
                id: `shaders.toast.permissionDenied`,
                defaultMessage: `Permission denied: “{uri}”`,
              },
              {
                uri: result3,
              },
            )),
              (result4 = value));
            break;
          case qa.IsFolder:
            ((value = j4().formatMessage(
              {
                id: `shaders.toast.isFolder`,
                defaultMessage: `Shader path is a folder: “{uri}”`,
              },
              {
                uri: result3,
              },
            )),
              (result4 = value));
            break;
          case `TIMEOUT`:
            ((value = j4().formatMessage(
              {
                id: `shaders.toast.timedOut`,
                defaultMessage: `Timed out loading “{uri}”`,
              },
              {
                uri: result3,
              },
            )),
              (result4 = value));
            break;
          default:
            ((value = error.message), v2(error));
        }
      else
        error instanceof Error
          ? ((value = error.message), v2(error))
          : ((value = String(error)), v2(error));
      this.state = {
        status: `error`,
        error: value,
      };
      _x.error(result4);
    }
  }
  reload() {
    this.state.status !== `destroyed` && this.load();
  }
  dispose() {
    this.disposeWatcher?.();
    this.disposeWatcher = void 0;
    this.state = {
      status: `destroyed`,
    };
  }
};
var snt = class extends $e {
  constructor(arg1) {
    super();
    this.assets = new Map();
    this.assetsByNode = new Map();
    this.cleanupScheduled = false;
    this.parser = new e7(ent);
    this.manager = arg1;
  }
  load(arg1) {
    let value = new Set();
    for (let { shader } of cnt(arg1)) {
      let result2 = arg1.properties.resolveVariables(shader.url);
      value.add(this.loadAssetForNodeImpl(result2, arg1));
    }
    let result = this.assetsByNode.get(arg1);
    for (let value2 of result?.difference(value) ?? [])
      (result?.delete(value2), this.removeNodeFromAsset(value2, arg1));
    result?.size === 0 && this.unload(arg1);
  }
  unload(arg1) {
    let result = this.assetsByNode.get(arg1);
    this.assetsByNode.delete(arg1);
    for (let value of result ?? []) this.removeNodeFromAsset(value, arg1);
    this.updateNode(arg1);
  }
  removeNodeFromAsset(arg1, arg2) {
    arg1.removeNode(arg2) && (this.scheduleCleanup(), this.emit(`shaders-changed`));
  }
  hasShaders(arg1) {
    return this.assetsByNode.has(arg1);
  }
  getShaders() {
    return [...this.assets.values()].filter((item) => item.hasNodes).map((item) => item.uriString);
  }
  getShadersWithUniforms() {
    let value = new Map();
    for (let value2 of this.getShaders()) value.set(value2, []);
    for (let value2 of this.assetsByNode.keys())
      for (let { shader } of cnt(value2))
        value.get(value2.properties.resolveVariables(shader.url)).push(shader.uniforms);
    return value;
  }
  getAsset(arg1) {
    return this.assets.get(arg1);
  }
  async loadAsset(arg1) {
    let orCreateAsset = this.getOrCreateAsset(arg1);
    await orCreateAsset.loadingPromise;
    return orCreateAsset;
  }
  loadAssetForNode(arg1, arg2) {
    return this.loadAssetForNodeImpl(arg1, arg2);
  }
  getOrCreateAsset(arg1) {
    let result = this.assets.get(arg1);
    result ||
      ((result = new ont(arg1, this.manager, this.parser, () => {
        if (result) {
          for (let value of result.nodes) this.updateNode(value);
          this.emit(`shader-changed`, result);
        }
      })),
      this.assets.set(arg1, result),
      this.emit(`shader-changed`, result));
    return result;
  }
  loadAssetForNodeImpl(arg1, arg2) {
    let orCreateAsset = this.getOrCreateAsset(arg1),
      result = this.assetsByNode.get(arg2);
    result || ((result = new Set()), this.assetsByNode.set(arg2, result));
    result.add(orCreateAsset);
    let hasNodes = orCreateAsset.hasNodes;
    orCreateAsset.addNode(arg2);
    hasNodes || this.emit(`shaders-changed`);
    this.updateNode(arg2);
    return orCreateAsset;
  }
  updateNode(arg1) {
    let value,
      value2 = false,
      value3 = false,
      result = this.assetsByNode.get(arg1);
    if (result)
      for (let { binding, shader } of cnt(arg1)) {
        let result2 = this.assets.get(arg1.properties.resolveVariables(shader.url));
        result2 &&
          result.has(result2) &&
          (result2.isAnimated && (value ??= binding),
          (value3 ||= result2.isFiltering(arg1, shader)),
          result2.isSDFBased && (binding.property === `effects` ? (value3 = true) : (value2 = true)));
      }
    arg1.animatedShaderBinding = value;
    arg1.hasSDFBasedShaders = value2;
    arg1.hasFilteringShaders = value3;
  }
  scheduleCleanup() {
    this.cleanupScheduled ||
      ((this.cleanupScheduled = true),
      queueMicrotask(() => {
        this.cleanupScheduled = false;
        this.assets.forEach((item, index) => {
          item.hasNodes || (item.dispose(), this.assets.delete(index));
        });
      }));
  }
  get hasLoadingAssets() {
    for (let [value, value2] of this.assets) if (value2.loadingPromise) return true;
    return false;
  }
  async waitForAllAssetsLoaded() {
    let items = [];
    for (let [value, value2] of this.assets) {
      let loadingPromise = value2.loadingPromise;
      loadingPromise && items.push(loadingPromise);
    }
    await Promise.allSettled(items);
  }
  dispose() {
    for (let [value, value2] of this.assets) value2.dispose();
    this.assets.clear();
    for (let [value] of this.assetsByNode) value.animatedShaderBinding = void 0;
    this.assetsByNode.clear();
    this.parser.terminate();
  }
};
function t7(arg1) {
  let text = ``,
    result = Fi.from(arg1);
  result && (text = zi(result));
  text === `` && (text = `Shader`);
  return text;
}

function cnt(arg1) {
  let items = [],
    handleAction = (arg12, arg2) => {
      for (let [value, value2] of (arg2 ?? []).entries())
        value2.type === T6.Shader &&
          items.push({
            binding: {
              property: arg12,
              index: value,
            },
            shader: value2,
          });
    };
  handleAction(`fills`, arg1.properties.fills);
  handleAction(`strokeFills`, arg1.properties.strokeFills);
  for (let [value, value2] of (arg1.properties.effects ?? []).entries())
    value2.type === v6.Shader &&
      items.push({
        binding: {
          property: `effects`,
          index: value,
        },
        shader: value2,
      });
  return items;
}

var lnt = `#f59e0b`;
var unt = `#d97706`;
var dnt = `#1c1300`;
function fnt(arg1, arg2) {
  let value = arg2 == null || arg2.destroyed,
    value2 = arg1;
  for (; value2 != null; ) {
    if (!value2.properties.resolved.enabled) return false;
    value2 === arg2 && (value = true);
    value2 = value2.parent;
  }
  return value;
}

var pnt = class {
  constructor(arg1) {
    this.sceneManager = arg1;
    this.outline = new q.Paint();
    this.matrixArray = new Float32Array(9);
    this.outline.setAntiAlias(true);
    this.outline.setStyle(q.PaintStyle.Stroke);
    this.outline.setColor(u6(lnt));
  }
  destroy() {
    this.outline.delete();
  }
  render(arg1) {
    let activePage = this.sceneManager.activePage;
    if (activePage.nodesWithDeferredGenerations.size === 0 || this.sceneManager.scenegraph.isReadonly)
      return;
    let zoom = this.sceneManager.camera.zoom;
    if (this.outlineZoom !== zoom) {
      this.outlineZoom = zoom;
      this.outline.setStrokeWidth(1.5 / zoom);
      let result = q.PathEffect.MakeDash([4 / zoom, 3 / zoom], 0);
      this.outline.setPathEffect(result);
      result.delete();
    }
    let renderBounds = this.sceneManager.camera.renderBounds,
      isolatedChild = activePage.isolatedChild;
    for (let value of activePage.nodesWithDeferredGenerations) {
      if (!renderBounds.intersects(value.getVisualWorldBounds()) || !fnt(value, isolatedChild)) continue;
      let result = value.localBounds(),
        x = result.x,
        y = result.y,
        value2 = result.x + result.width,
        value3 = result.y + result.height;
      arg1.save();
      arg1.concat(value.getWorldMatrix().toArray(this.matrixArray));
      arg1.drawLine(x, y, value2, y, this.outline);
      arg1.drawLine(x, value3, value2, value3, this.outline);
      arg1.drawLine(x, y, x, value3, this.outline);
      arg1.drawLine(value2, y, value2, value3, this.outline);
      arg1.restore();
    }
  }
};
function n7(arg1, arg2) {
  return {
    title: arg1,
    onSelect: (event) => {
      event.eventEmitter.emit(`promptAgent`, {
        prompt: arg2,
      });
    },
  };
}

var mnt = [
  n7(
    `Layout Variation`,
    `Design another variation of the selected frames, but make it inspired. Approach it like a thoughtful product designer: identify a relevant source of inspiration, it must be relevant to the project. Then research it, dissect it and use insights to inform the design, it's up to you how. Keep the final outcome as simple and clean as possible. Important: Use the existing style guide from the original design. Do not request or create a new one. Feel free to reuse the same images from the original design or create new if you feel like it.`,
  ),
  n7(
    `Style Variation`,
    `Design another variation of the selected frames, but make it inspired. Approach it like a thoughtful product designer: identify a relevant source of inspiration, it must be relevant to the project. Then research it, dissect it and use insights to inform the design, it's up to you how. Keep the final outcome as simple and clean as possible. Important: Request a new style guide from Pencil for this variation. Do not use the style guide from the original design. Feel free to reuse the same images from the original design or create new if you feel like it.`,
  ),
  n7(
    `Color Variation`,
    `Look at the selected frames. Come up with a new color palette and apply it to the design. Create a new design for it.`,
  ),
  n7(
    `Explore Typography`,
    `Look at the selected frames. Switch the typography to explore a new typographic direction. Create a new design for it.`,
  ),
  n7(
    `Surprise Me`,
    `Surprise me! Iterate on the selected frames, think about its structure and get inspired. Come up with an idea for an alternative design that will be significantly improved.`,
  ),
  {
    title: `Export HTML`,
    onSelect: (event) => {
      event.actions.run(S_t);
    },
  },
];

export { ant, dnt, e7, lnt, mnt, pnt, snt, t7, unt };
