import { ownEngineEnabled } from "../app/engine-mode.js";
const ownScene = ownEngineEnabled() ? require("../../../engine/own/scene.mjs") : null;
import workerSource from "../workers/image-codec.worker.js";
import {
  $5,
  CBe,
  Fi,
  Gb,
  LIe,
  Logger,
  SceneGraph,
  f3,
  fb,
  lb,
  mft,
  pvt,
  q,
  qb,
  v2,
  xXe,
  xdt,
  z6,
} from "../runtime.js";

var scriptNodeRunnerLogger = new Logger(`pencil-editor:script-node-runner`);
var VC = class extends Error {
  constructor(arg1, arg2, arg3) {
    super(arg1);
    this.name = `ScriptError`;
    this.description = arg2;
    this.code = arg3;
  }
};
var hvt = new Set([`number`, `string`, `boolean`, `color`, `ref`, `enum`]);
var gvt = 16777216;
var _vt = 524288;
var vvt = 2e3;
var yvt = 1e3;
function bvt(arg1, arg2) {
  if (typeof arg1 != `object` || !arg1)
    return {
      description: String(arg1),
      code: void 0,
    };
  let value = arg1,
    value2;
  if (typeof value.name == `string` && typeof value.message == `string`)
    value2 = `${value.name}: ${value.message}`;
  else if (typeof value.message == `string`) value2 = value.message;
  else {
    let value4;
    try {
      value4 = JSON.stringify(arg1);
    } catch {
      value4 = String(arg1);
    }
    return {
      description: value4,
      code: void 0,
    };
  }
  typeof value.stack == `string` && value.stack.length > 0 && (value2 += `\n${value.stack}`);
  let value3;
  if (arg2 != null && typeof value.stack == `string`) {
    let result = value.stack.match(/:(\d+):/);
    if (result != null) {
      let result2 = arg2.split(`
`),
        result3 = parseInt(result[1], 10),
        result4 = Math.max(0, result3 - 3),
        result5 = Math.min(result2.length, result3 + 2);
      value3 = ``;
      for (let value4 = result4; value4 < result5; value4++) {
        let value5 = value4 === result3 - 1 ? `>` : ` `;
        value3.length > 0 &&
          (value3 += `
`);
        value3 += `${value5} ${value4 + 1}: ${result2[value4]}`;
      }
    }
  }
  return {
    description: value2,
    code: value3,
  };
}

var xvt = class {
  constructor(arg1) {
    this.source = ``;
    this.schemaVersion = ``;
    this.parameters = new Map();
    this.nodes = new Set();
    this.error = void 0;
    this.ready = Promise.resolve();
    this.runtime = void 0;
    this.context = void 0;
    this.fnHandle = void 0;
    this.disposeWatcher = void 0;
    this.uri = arg1;
  }
  get isCompiled() {
    return this.fnHandle != null;
  }
  disposeRuntime() {
    this.fnHandle != null && (this.fnHandle.dispose(), (this.fnHandle = void 0));
    this.context != null && (this.context.dispose(), (this.context = void 0));
    this.runtime != null && (this.runtime.dispose(), (this.runtime = void 0));
  }
  setCompileError(arg1) {
    this.disposeRuntime();
    this.parameters = new Map();
    this.source = ``;
    this.schemaVersion = ``;
    this.error = arg1;
  }
  compile(arg1, arg2, arg3, arg4, arg5) {
    this.disposeRuntime();
    this.source = arg3;
    this.schemaVersion = arg4;
    this.parameters = arg5;
    let result = arg1.newRuntime();
    result.setMemoryLimit(gvt);
    result.setMaxStackSize(_vt);
    let result2 = result.newContext();
    result2.evalCode(
      `(function() {let state = 0;function mulberry32() {  state = (state + 0x6D2B79F5) | 0;  let t = Math.imul(state ^ (state >>> 15), 1 | state);  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;}globalThis.__resetRng = function(seed) { state = seed | 0; };Math.random = mulberry32;})()`,
    );
    let text = `(function(__input) {globalThis.__resetRng(0);const result = ((pencil)=>{${arg3}})(JSON.parse(__input));if (result === undefined) { throw new Error("Script must return an array of nodes. Add a 'return [...]' statement at the end of your script."); }return JSON.stringify(result);})`,
      result3 = result2.evalCode(text, arg2, {
        backtraceBarrier: true,
      });
    if (result3.error) {
      let result4 = result2.dump(result3.error);
      result3.error.dispose();
      result2.dispose();
      result.dispose();
      let result5 = bvt(result4, arg3);
      throw new VC(`Script compile error`, result5.description, result5.code);
    }
    this.runtime = result;
    this.context = result2;
    this.fnHandle = result3.value;
    this.error = void 0;
  }
  execute(arg1, arg2, arg3) {
    let runtime = this.runtime,
      context = this.context,
      fnHandle = this.fnHandle;
    if (runtime == null || context == null || fnHandle == null)
      throw Error(`Script has not been compiled`);
    let result = Object.create(null);
    for (let [value2, value3] of this.parameters) {
      let value4 = arg1[value2] ?? value3.defaultValue,
        type = value3.type;
      switch (type) {
        case `boolean`:
        case `string`:
        case `color`:
        case `ref`:
          break;
        case `number`: {
          let value5 = typeof value4 == `number` ? value4 : parseFloat(String(value4));
          Number.isNaN(value5) && (value5 = value3.min ?? 0);
          value3.min != null && value5 < value3.min && (value5 = value3.min);
          value3.max != null && value5 > value3.max && (value5 = value3.max);
          value4 = value5;
          break;
        }
        case `enum`:
          if (!value3.options.includes(value4))
            throw new VC(
              `Invalid input value`,
              `Value '${String(value4)}' is not allowed for input '${value2}'. Must be one of: ${value3.options.join(`, `)}`,
            );
          break;
        default:
          throw Error(`Invalid script input type: ${type}`);
      }
      result[value2] = value4;
    }
    let value = Date.now() + vvt;
    runtime.setInterruptHandler(() => Date.now() > value);
    let result2 = context.newString(
        JSON.stringify({
          width: arg2,
          height: arg3,
          input: result,
        }),
      ),
      result3 = context.callFunction(fnHandle, context.undefined, result2);
    if ((result2.dispose(), runtime.removeInterruptHandler(), result3.error)) {
      let result4 = context.dump(result3.error);
      result3.error.dispose();
      let result5 = bvt(result4, this.source);
      throw new VC(`Script runtime error`, result5.description, result5.code);
    }
    let string = context.getString(result3.value);
    result3.value.dispose();
    return this.prepareScriptOutput(JSON.parse(string));
  }
  destroy() {
    this.disposeWatcher != null && (this.disposeWatcher(), (this.disposeWatcher = void 0));
    this.disposeRuntime();
  }
  prepareScriptOutput(arg1) {
    if (!Array.isArray(arg1))
      throw new VC(`Invalid script output`, `Script must return an array of nodes.`);
    let value = arg1;
    if (this.schemaVersion !== `2.28`) {
      let result = xdt({
          version: this.schemaVersion,
          children: value,
        }),
        value2 = result.children[0];
      value = value2?.type === `page` ? (value2.children ?? []) : result.children;
    }
    let number = 0;
    for (let value2 of value)
      (qb(value2, (arg12) => {
        if ((number++, number > yvt))
          throw new VC(`Too many nodes`, `Script output cannot exceed ${yvt} nodes.`);
        if (`reusable` in arg12 && arg12.reusable)
          throw new VC(`Invalid script output`, `Reusable nodes are not supported in script outputs.`);
        if (arg12.type === `connection`)
          throw new VC(`Invalid script output`, `Connection nodes are not supported in script outputs.`);
        arg12.id = void 0;
      }),
        mft(value2, (arg12) => {
          throw new VC(`Error inserting script children`, void 0, arg12);
        }));
    return value;
  }
};
var Svt = class {
  constructor(arg1) {
    this.manager = arg1;
    this.scripts = new Map();
    this.pending = new Set();
    this.queue = new Set();
    this.drainPromise = void 0;
    this.isInsertingScriptOutput = false;
    this.disabled = false;
  }
  load(arg1) {
    if (this.disabled) return;
    this.unload(arg1);
    let scriptUri = arg1.properties.resolved.scriptUri;
    if (!scriptUri) {
      arg1.setViewStatus({
        kind: `empty`,
        title: `No script file selected`,
        description: void 0,
      });
      return;
    }
    let result = Fi.from(scriptUri);
    if (result == null) {
      arg1.setViewStatus({
        kind: `error`,
        title: `Cannot resolve script path: ${scriptUri}`,
        description: void 0,
        code: void 0,
      });
      return;
    }
    let result2 = result.toString(),
      result3 = this.scripts.get(result2);
    result3 ??
      ((result3 = new xvt(result)),
      this.scripts.set(result2, result3),
      (result3.disposeWatcher = this.manager.resourceLoader.watchFile(result, (arg12) => {
        this.reloadScript(arg12);
      })),
      this.compileEntry(result3));
    result3.nodes.add(arg1);
    arg1.compiledScript = result3;
    let result4 = (async () => {
      await result3.ready;
      arg1.compiledScript === result3 &&
        (result3.error == null
          ? (arg1.setViewStatus(void 0), this.scheduleExecution(arg1))
          : arg1.setViewStatus({
              kind: `error`,
              title: result3.error.title,
              description: result3.error.description,
              code: result3.error.code,
            }));
    })();
    this.pending.add(result4);
    result4.finally(() => this.pending.delete(result4));
  }
  unload(arg1) {
    this.queue.delete(arg1);
    let compiledScript = arg1.compiledScript;
    compiledScript &&
      ((arg1.compiledScript = void 0),
      compiledScript.nodes.delete(arg1),
      compiledScript.nodes.size === 0 &&
        (this.scripts.delete(compiledScript.uri.toString()), compiledScript.destroy()));
  }
  async reloadScript(arg1) {
    let result = this.scripts.get(arg1.toString());
    if (
      result != null &&
      (await this.compileEntry(result), this.scripts.get(arg1.toString()) === result)
    )
      for (let value of result.nodes)
        result.error == null
          ? (value.setViewStatus(void 0), this.scheduleExecution(value))
          : value.setViewStatus({
              kind: `error`,
              title: result.error.title,
              description: result.error.description,
              code: result.error.code,
            });
  }
  scheduleExecution(arg1) {
    if (!this.disabled) {
      if (arg1.compiledScript == null) this.load(arg1);
      else if ((this.queue.add(arg1), this.drainPromise == null)) {
        let result = this.drainLoop();
        this.drainPromise = result;
        this.pending.add(result);
        result.finally(() => this.pending.delete(result));
      }
    }
  }
  explode(arg1, arg2) {
    let parent = arg2.parent;
    if (parent == null) throw Error(`Cannot explode a script node without a parent`);
    let result = parent.childIndex(arg2),
      result2 = this.manager.scenegraph.createAndInsertNode(
        arg1,
        void 0,
        `frame`,
        lb(`frame`, {
          name: arg2.properties.name,
          x: arg2.properties.x,
          y: arg2.properties.y,
          width: arg2.properties.width,
          height: arg2.properties.height,
          horizontalSizing: arg2.properties.horizontalSizing,
          verticalSizing: arg2.properties.verticalSizing,
          rotation: arg2.properties.rotation,
          opacity: arg2.properties.opacity,
          effects: arg2.properties.effects,
          context: arg2.properties.context,
          layoutMode: z6.None,
          clip: arg2.properties.clip,
        }),
        parent,
      );
    for (let value of arg2.children) {
      let result3 = this.manager.scenegraph.components.createInstancesFromSubtree(value);
      result3.id = SceneGraph.createUniqueID();
      this.manager.scenegraph.components.copy.pullBack(result3, () => false, null);
      arg1.addNode(result3, result2);
    }
    arg1.deleteNode(arg2);
    result != null && arg1.changeParent(result2, parent, result);
    return result2;
  }
  get hasPendingScripts() {
    return this.pending.size > 0;
  }
  async waitForCompletion() {
    for (; this.pending.size > 0; ) await Promise.allSettled(this.pending);
  }
  async drainLoop() {
    try {
      for (let value of this.queue)
        if (
          (await new Promise((arg1) => setTimeout(arg1, 0)),
          this.queue.delete(value),
          value.compiledScript != null)
        )
          try {
            this.runScript(value);
          } catch (error) {
            this.handleError(value, error);
          }
    } finally {
      this.drainPromise = void 0;
    }
  }
  handleError(arg1, arg2) {
    arg2 instanceof VC
      ? arg1.setViewStatus({
          kind: `error`,
          title: arg2.message,
          description: arg2.description,
          code: arg2.code,
        })
      : (scriptNodeRunnerLogger.error(`Unexpected script error`, arg2),
        v2(arg2),
        arg1.setViewStatus({
          kind: `error`,
          title: `An internal error occurred`,
          description: void 0,
          code: void 0,
        }));
  }
  runScript(arg1) {
    if (!arg1.destroyed && arg1.compiledScript != null && arg1.compiledScript.isCompiled) {
      this.isInsertingScriptOutput = true;
      try {
        this.manager.scenegraph.components.unsafeClearChildren(arg1, null);
        let result = arg1.localBounds(),
          result2 = arg1.compiledScript.execute(
            arg1.properties.resolved.scriptInputs ?? {},
            result.width,
            result.height,
          ),
          result3 = this.manager.scenegraph.beginUpdate();
        if (result3 == null) return;
        try {
          this.manager.fileManager.insertNodesIntoParents(
            result3,
            new Map([
              [
                arg1,
                {
                  index: void 0,
                  nodes: result2,
                },
              ],
            ]),
            (arg12) => arg12,
            (arg12) => arg12,
            this.manager.documentManager.document.uri,
            (arg12) => {
              throw new VC(`Error inserting script children`, void 0, arg12);
            },
            (arg12) => {
              throw new VC(`Invalid property`, `Property '${arg12}' is not recognized.`);
            },
            (arg12) => {
              throw new VC(`Component not found`, `Component '${arg12}' could not be resolved.`);
            },
            (arg12, arg2, arg3) => {
              throw new VC(
                `Invalid override path`,
                `Override path '${arg3}' is not valid for reference '${arg12}'.`,
              );
            },
          );
          this.manager.scenegraph.commitBlock(result3, {
            undo: false,
          });
        } catch (error) {
          throw (this.manager.scenegraph.rollbackBlock(result3), error);
        }
        arg1.setViewStatus(void 0);
      } finally {
        this.isInsertingScriptOutput = false;
      }
    }
  }
  compileEntry(arg1) {
    let result = arg1.uri.toString(),
      result2 = arg1.ready.then(async () => {
        if (this.scripts.get(result) === arg1) {
          try {
            let value = await this.prepareCompile(arg1.uri);
            if (this.scripts.get(result) !== arg1) return;
            arg1.compile(
              value.module,
              value.displayName,
              value.source,
              value.schemaVersion,
              value.inputs,
            );
          } catch (error) {
            if (this.scripts.get(result) !== arg1) return;
            error instanceof VC
              ? arg1.setCompileError({
                  title: error.message,
                  description: error.description,
                  code: error.code,
                })
              : (scriptNodeRunnerLogger.error(`Unexpected script error`, error),
                v2(error),
                arg1.setCompileError({
                  title: `An internal error occurred`,
                  description: void 0,
                  code: void 0,
                }));
          }
          for (let value of arg1.nodes)
            this.manager.scenegraph.emit(`nodePropertyChange`, value, `scriptParameters`);
        }
      });
    arg1.ready = result2;
    this.pending.add(result2);
    result2.finally(() => this.pending.delete(result2));
    return result2;
  }
  async prepareCompile(arg1) {
    let value;
    try {
      value = await this.manager.resourceLoader.readTextFile(arg1, fb.Script);
    } catch {
      let uri2 = this.manager.documentManager.document.uri;
      throw new VC(
        `Script not found`,
        `We could not find “${uri2 == null ? arg1 : arg1.relativeTo(uri2)}” at this path. Check for typos or missing folders.`,
      );
    }
    let result = pvt(value);
    if (result.schemaVersion == null)
      throw new VC(
        `Missing @schema version tag`,
        `Add /** @schema ${xXe() ? `...` : CBe} */ to the top of the script.`,
      );
    let value2 = await this.manager.scriptManager.getSyncModule(),
      uri = this.manager.documentManager.document.uri,
      value3 = uri == null ? arg1.toString() : arg1.relativeTo(uri).toString();
    return {
      source: value,
      schemaVersion: result.schemaVersion,
      inputs: result.inputs,
      module: value2,
      displayName: value3,
    };
  }
  destroy() {
    for (let value of this.scripts.values()) value.destroy();
    this.scripts.clear();
    this.queue.clear();
    this.pending.clear();
    this.drainPromise = void 0;
  }
};
var Cvt = 1;
var wvt = 4;
var Tvt = 5;
var Evt = class {
  constructor(arg1) {
    this.bestDeltaPerAxis = [1 / 0, 1 / 0];
    this.recordedSnaps = [[], []];
    this.renderSnappedPoints = true;
    this.manager = arg1;
  }
  reset() {
    this.bestDeltaPerAxis[0] = 1 / 0;
    this.bestDeltaPerAxis[1] = 1 / 0;
    this.recordedSnaps[0].length = 0;
    this.recordedSnaps[1].length = 0;
    this.renderSnappedPoints = true;
  }
  shouldSnap() {
    return this.manager.config.data.snapToObjects && this.manager.input?.modifiers.ctrl !== true;
  }
  snapBounds(arg1, arg2, arg3, value = [true, true]) {
    return this.snap(this.snapPointsForBounds(arg1), arg2, arg3, value);
  }
  snapPoint(arg1, arg2, arg3, value = [true, true]) {
    return this.snap([arg1], arg2, arg3, value);
  }
  snapPointsToCandidates(arg1, arg2, value = [true, true]) {
    if ((this.reset(), !this.shouldSnap())) return [0, 0];
    let value2 = Tvt / this.manager.camera.zoom;
    this.findBestCandidate(arg2, arg1, value2, value);
    return [
      Number.isFinite(this.bestDeltaPerAxis[0]) ? this.bestDeltaPerAxis[0] : 0,
      Number.isFinite(this.bestDeltaPerAxis[1]) ? this.bestDeltaPerAxis[1] : 0,
    ];
  }
  snapPointAlongRay(arg1, arg2, arg3, arg4) {
    if ((this.reset(), !this.shouldSnap())) return;
    let value = arg2[0] - arg1[0],
      value2 = arg2[1] - arg1[1],
      result = Math.hypot(value, value2),
      value3 = Math.abs(value) > 1e-6,
      value4 = Math.abs(value2) > 1e-6,
      value5,
      value6 = arg4,
      number = 0,
      number2 = 0;
    for (let value7 of arg3) {
      if (value3) {
        let value8 = (value7[0] - arg1[0]) / value,
          value9 = Math.abs(value8 - 1) * result;
        value8 > 0 &&
          value9 <= value6 &&
          ((value6 = value9), (value5 = value8), (number = 0), (number2 = value7[0]));
      }
      if (value4) {
        let value8 = (value7[1] - arg1[1]) / value2,
          value9 = Math.abs(value8 - 1) * result;
        value8 > 0 &&
          value9 <= value6 &&
          ((value6 = value9), (value5 = value8), (number = 1), (number2 = value7[1]));
      }
    }
    if (value5 == null) return;
    let items = [arg1[0] + value * value5, arg1[1] + value2 * value5];
    this.recordedSnaps[number].push({
      anchorPoints: arg3,
      pointsToSnap: [items],
      position: number2,
    });
    return items;
  }
  snap(arg1, arg2, arg3, arg4) {
    if ((this.reset(), !this.manager.config.data.snapToObjects)) return [0, 0];
    let value = arg2.values().next().value;
    if (!value?.parent) return [0, 0];
    let parent = value.parent;
    for (let value3 of arg2) if (value3.isInLayout()) return [0, 0];
    this.renderSnappedPoints = arg3;
    let value2 = Tvt / this.manager.camera.zoom;
    parent.type === `frame` &&
      this.findBestCandidate(this.snapPointsForNode(parent), arg1, value2, arg4);
    this.findBestCandidateInContainer(arg2, parent, arg1, value2, arg4);
    return [
      Number.isFinite(this.bestDeltaPerAxis[0]) ? this.bestDeltaPerAxis[0] : 0,
      Number.isFinite(this.bestDeltaPerAxis[1]) ? this.bestDeltaPerAxis[1] : 0,
    ];
  }
  findBestCandidateInContainer(arg1, arg2, arg3, arg4, arg5) {
    const candidates = ownEngineEnabled() ? ownScene.candidates(arg2, this.manager.camera.bounds) : arg2.children;
    for (let value of candidates)
      arg1.has(value) ||
        (this.manager.camera.bounds.intersects(value.getWorldBounds()) &&
          (value.type === `group`
            ? this.findBestCandidateInContainer(arg1, value, arg3, arg4, arg5)
            : this.findBestCandidate(this.snapPointsForNode(value), arg3, arg4, arg5)));
  }
  findBestCandidate(arg1, arg2, arg3, arg4) {
    for (let value of arg2)
      for (let value2 of arg1)
        for (let number = 0; number < 2; number++) {
          if (!arg4[number]) continue;
          let value3 = value2[number] - value[number],
            value4 = this.bestDeltaPerAxis[number];
          Math.abs(value3) < arg3 &&
            Math.abs(value3) <= Math.abs(value4) &&
            (value4 !== value3 && (this.recordedSnaps[number].length = 0),
            this.recordedSnaps[number].push({
              anchorPoints: arg1,
              pointsToSnap: arg2,
              position: value2[number],
            }),
            (this.bestDeltaPerAxis[number] = value3));
        }
  }
  drawSnapPoint(arg1, arg2, arg3, arg4, arg5) {
    if (arg1 === 1) {
      let value2 = arg2;
      arg2 = arg3;
      arg3 = value2;
    }
    let value = wvt / 2 / this.manager.camera.zoom;
    arg4.drawLine(arg2 - value, arg3 - value, arg2 + value, arg3 + value, arg5);
    arg4.drawLine(arg2 + value, arg3 - value, arg2 - value, arg3 + value, arg5);
  }
  drawSnapLine(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
    arg1 === 0
      ? arg6.drawLine(arg2, arg3, arg4, arg5, arg7)
      : arg6.drawLine(arg3, arg2, arg5, arg4, arg7);
  }
  render(arg1) {
    let zoom = this.manager.camera.zoom,
      paint = new q.Paint();
    paint.setAntiAlias(true);
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setStrokeWidth(Cvt / zoom);
    paint.setColor(Gb.SNAP);
    paint.setStrokeCap(q.StrokeCap.Round);
    for (let number = 0; number < 2; number++) {
      let value = +(number === 0),
        value2 = Number.isFinite(this.bestDeltaPerAxis[number]) ? this.bestDeltaPerAxis[number] : 0,
        value3 = Number.isFinite(this.bestDeltaPerAxis[value]) ? this.bestDeltaPerAxis[value] : 0;
      for (let value4 of this.recordedSnaps[number]) {
        let value5 = 1 / 0,
          value6 = -1 / 0;
        if (this.renderSnappedPoints) {
          for (let value9 of value4.pointsToSnap)
            if (f3(value2 + value9[number], value4.position)) {
              let value10 = value3 + value9[value];
              value10 < value5 && (value5 = value10);
              value10 > value6 && (value6 = value10);
            }
        }
        let value7 = 1 / 0,
          value8 = -1 / 0;
        for (let value9 of value4.anchorPoints)
          if (f3(value9[number], value4.position)) {
            let value10 = value9[value];
            value10 < value7 && (value7 = value10);
            value10 > value8 && (value8 = value10);
          }
        let result = Math.min(value7, value5),
          result2 = Math.max(value8, value6);
        Number.isFinite(result) &&
          Number.isFinite(result2) &&
          (this.drawSnapPoint(number, value4.position, value5, arg1, paint),
          value5 !== value6 && this.drawSnapPoint(number, value4.position, value6, arg1, paint),
          this.drawSnapPoint(number, value4.position, value7, arg1, paint),
          value7 !== value8 && this.drawSnapPoint(number, value4.position, value8, arg1, paint),
          this.drawSnapLine(number, value4.position, result, value4.position, result2, arg1, paint));
      }
    }
    paint.delete();
  }
  snapPointsForNode(arg1) {
    let snapPoints = arg1.getSnapPoints();
    this.roundSnapPoints(snapPoints);
    return snapPoints;
  }
  snapPointsForBounds(arg1) {
    let value = arg1.left + arg1.width / 2,
      value2 = arg1.top + arg1.height / 2,
      items = [
        [arg1.left, arg1.top],
        [arg1.right, arg1.top],
        [value, value2],
        [arg1.left, arg1.bottom],
        [arg1.right, arg1.bottom],
      ];
    this.roundSnapPoints(items);
    return items;
  }
  roundSnapPoints(arg1) {
    if (this.manager.config.data.roundToPixels)
      for (let value of arg1) ((value[0] = Math.round(value[0])), (value[1] = Math.round(value[1])));
  }
};
var Dvt = $5(
  LIe,
  workerSource,
);

export { Dvt, Evt, Svt, VC, hvt };
