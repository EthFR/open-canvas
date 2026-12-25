import {
  $e,
  $x,
  B8t,
  Bx,
  C8t,
  GFe,
  H8t,
  IUe,
  J,
  KFe,
  Logger,
  Q4,
  Qx,
  R8t,
  SUe,
  TextNode,
  U8t,
  V8t,
  W8t,
  Xw,
  Xx,
  YFe,
  Z8t,
  bT,
  oT,
  qx,
  ro,
  ub,
  v2,
  yIe,
  z2,
} from "../runtime.js";

var sceneGraphLogger = new Logger(`pencil-editor:scene-graph`);
var CT = [];
for (let number = 0; J[number] != null; number++) CT.push(J[number]);
var nxt = new Map();
var rxt = class {
  constructor(arg1) {
    this.storage = arg1;
  }
};
for (let value of CT) {
  let value2 = J[value];
  Object.defineProperty(rxt.prototype, value, {
    get() {
      let storage = this.storage;
      return storage.variableBindings == null ? storage.values[value2] : storage.resolveProperty(value2);
    },
  });
}
var ixt = class {
  constructor(arg1, arg2) {
    this.variableBindings = void 0;
    this.listening = true;
    this._inheritedTheme = void 0;
    this.owner = arg2;
    this.values = Array(CT.length);
    for (let number = 0; number < CT.length; number++) {
      let value = arg1[CT[number]];
      value !== void 0 &&
        ((this.values[number] = value), wT(value) && this.updateVariableListeners(number));
    }
    this._effectiveTheme = this.computeEffectiveTheme();
    this.resolved = new rxt(this);
  }
  get inheritedTheme() {
    return this._inheritedTheme;
  }
  set inheritedTheme(arg1) {
    this._inheritedTheme !== arg1 && ((this._inheritedTheme = arg1), this.updateEffectiveTheme());
  }
  get effectiveTheme() {
    return this._effectiveTheme;
  }
  computeEffectiveTheme() {
    let theme = this.theme;
    if (theme && this._inheritedTheme) {
      let value = new Map(this._inheritedTheme);
      for (let [value2, value3] of theme) value.set(value2, value3);
      return value;
    }
    return theme ?? this._inheritedTheme ?? nxt;
  }
  updateEffectiveTheme() {
    let result = this.computeEffectiveTheme();
    if (
      !Z8t(this._effectiveTheme, result) &&
      ((this._effectiveTheme = result),
      this.owner.onEffectiveThemeChanged(),
      this.variableBindings != null)
    )
      for (let [value, value2] of this.variableBindings)
        ((value2.resolvedValue = void 0), this.owner.onPropertyChanged(CT[value]));
  }
  onPropertySet(arg1) {
    let value = CT[arg1];
    this.updateVariableListeners(arg1);
    this.owner.onPropertyAssigned(value);
    this.owner.onPropertyChanged(value);
    arg1 === J.theme && this.updateEffectiveTheme();
  }
  resolveProperty(arg1) {
    let value = this.variableBindings?.get(arg1);
    if (value == null) return this.values[arg1];
    if (value.resolvedValue != null) return value.resolvedValue;
    let result = IUe(arg1, this.resolveVariables(this.values[arg1]));
    value.resolvedValue = result;
    return result;
  }
  updateVariableListeners(arg1) {
    let variableBindings = this.variableBindings;
    if (variableBindings != null) {
      let result = variableBindings.get(arg1);
      if (result != null) {
        for (let value2 of result.variables) value2.removeBinding(result);
        variableBindings.delete(arg1);
        variableBindings.size === 0 && ((this.variableBindings = void 0), (variableBindings = void 0));
      }
    }
    let value = this.values[arg1];
    if (wT(value)) {
      let options = {
        storage: this,
        property: arg1,
        variables: new Set(),
        resolvedValue: void 0,
      };
      if (this.listening) {
        options.variables = TT(value);
        for (let value2 of options.variables) value2.addBinding(options);
      }
      variableBindings ?? ((variableBindings = new Map()), (this.variableBindings = variableBindings));
      variableBindings.set(arg1, options);
    }
  }
  variableChanged(arg1) {
    arg1.resolvedValue = void 0;
    this.owner.onPropertyChanged(CT[arg1.property]);
  }
  attachVariableListeners() {
    if (!this.listening && ((this.listening = true), this.variableBindings != null))
      for (let [value, value2] of this.variableBindings) {
        value2.variables = TT(this.values[value]);
        for (let value3 of value2.variables) value3.addBinding(value2);
        value2.resolvedValue = void 0;
        this.owner.onPropertyChanged(CT[value]);
      }
  }
  detachVariableListeners() {
    if (this.variableBindings != null)
      for (let value of this.variableBindings.values()) {
        for (let value2 of value.variables) value2.removeBinding(value);
        value.variables.clear();
      }
    this.listening = false;
  }
  resolveVariables(arg1) {
    if (arg1 == null) return arg1;
    if (arg1 instanceof bT) return arg1.resolveValue(this._effectiveTheme);
    if (Array.isArray(arg1)) {
      let number = 0;
      for (let value of arg1) {
        let result = this.resolveVariables(value);
        if (!Object.is(value, result))
          return arg1.toSpliced(
            number,
            arg1.length - number,
            result,
            ...arg1.slice(number + 1).map((item) => this.resolveVariables(item)),
          );
        number++;
      }
      return arg1;
    }
    if (typeof arg1 == `object`) {
      let number = 0,
        result = Object.entries(arg1);
      for (let [value, value2] of result) {
        let result2 = this.resolveVariables(value2);
        if (!Object.is(value2, result2))
          return Object.fromEntries(
            result.toSpliced(
              number,
              result.length - number,
              [value, result2],
              ...result
                .slice(number + 1)
                .map(([value3, value4]) => [value3, this.resolveVariables(value4)]),
            ),
          );
        number++;
      }
      return arg1;
    }
    return arg1;
  }
  resolveVariable(arg1, arg2) {
    if (arg1 == null) return arg1;
    if (arg1 instanceof bT) return Object.is(arg1, arg2) ? arg2.getValue(this._effectiveTheme) : arg1;
    if (Array.isArray(arg1)) {
      let number = 0;
      for (let value of arg1) {
        let result = this.resolveVariable(value, arg2);
        if (!Object.is(value, result))
          return arg1.toSpliced(
            number,
            arg1.length - number,
            result,
            ...arg1.slice(number + 1).map((item) => this.resolveVariable(item, arg2)),
          );
        number++;
      }
      return arg1;
    }
    if (typeof arg1 == `object`) {
      let number = 0,
        result = Object.entries(arg1);
      for (let [value, value2] of result) {
        let result2 = this.resolveVariable(value2, arg2);
        if (!Object.is(value2, result2))
          return Object.fromEntries(
            result.toSpliced(
              number,
              result.length - number,
              [value, result2],
              ...result
                .slice(number + 1)
                .map(([value3, value4]) => [value3, this.resolveVariable(value4, arg2)]),
            ),
          );
        number++;
      }
      return arg1;
    }
    return arg1;
  }
  getUsedVariables(value = new Set()) {
    for (let value2 of this.values) TT(value2, value);
    return value;
  }
};
for (let value of CT) {
  let value2 = J[value];
  Object.defineProperty(ixt.prototype, value, {
    get() {
      return this.values[value2];
    },
    set(arg1) {
      this.values[value2] !== arg1 && ((this.values[value2] = arg1), this.onPropertySet(value2));
    },
  });
}
function wT(arg1) {
  if (arg1 == null) return false;
  if (arg1 instanceof bT) return true;
  if (Array.isArray(arg1)) {
    for (let value of arg1) if (wT(value)) return true;
    return false;
  }
  if (typeof arg1 == `object`) {
    for (let value in arg1) if (wT(arg1[value])) return true;
    return false;
  }
  return false;
}

function TT(arg1, value = new Set()) {
  if (arg1 != null) {
    if (arg1 instanceof bT) value.add(arg1);
    else if (typeof arg1 == `object`) {
      if (Array.isArray(arg1)) for (let value2 of arg1) TT(value2, value);
      else for (let value2 in arg1) TT(arg1[value2], value);
    }
  }
  return value;
}

function axt(arg1) {
  return arg1.isUnique || arg1.children.some(axt);
}

function ET(arg1) {
  return (
    arg1.isUnique ||
    (arg1.prototype?.overriddenProperties?.size ?? 0) !== 0 ||
    arg1.prototype?.childrenOverridden === true ||
    (arg1 instanceof oT && arg1.ownData !== void 0) ||
    arg1.children.some(ET)
  );
}

function oxt(arg1) {
  return (
    !arg1.destroyed &&
    arg1.prototype !== void 0 &&
    !arg1.prototype.childrenOverridden &&
    z2(arg1) !== void 0 &&
    z2(arg1) !== arg1.resolvedPrototype
  );
}

var SceneGraph = class value extends $e {
  get isUpdatingLayout() {
    return this._isUpdatingLayout;
  }
  static createUniqueID() {
    return ro();
  }
  get isReadonly() {
    return this.forcedReadonly || this.sceneManager.documentManager.document.isReadonly;
  }
  setReadonly(arg1) {
    this.forcedReadonly = arg1;
  }
  constructor(arg1) {
    super();
    this.nodeByLocalID = new Map();
    this.nodesByName = new Map();
    this.uniqueNodesById = new Map();
    this.indexedNames = new Map();
    this.nameListeners = new Set();
    this.namesChanged = false;
    this.components = new C8t(this);
    this._isUpdatingLayout = false;
    this.forcedReadonly = false;
    this.subscribeToNames = (arg12) => (
      this.nameListeners.add(arg12),
      () => {
        this.nameListeners.delete(arg12);
      }
    );
    this.nodes = new Set();
    this.nodesWithAnimations = new Set();
    this.sceneManager = arg1;
  }
  getNodeByPath(arg1) {
    return this.sceneManager.documentManager.getNodeByPath(arg1);
  }
  createRootNode(arg1) {
    let value2 = new H8t(arg1);
    this.components.unsafeApplyChanges(
      value2,
      {
        theme: this.sceneManager.variableManager.defaultTheme,
      },
      null,
    );
    value2.destroyed = false;
    value2.onInsertToScene(this.sceneManager);
    return value2;
  }
  reparentNode(arg1, arg2, arg3, arg4) {
    let result = arg2.getWorldMatrix().clone();
    arg1.changeParent(arg2, arg3, arg4);
    arg2.parent === arg3 && arg2.setWorldTransform(arg1, result);
  }
  static createNode(arg1, arg2, arg3) {
    switch ((arg1 === void 0 && (arg1 = value.createUniqueID()), arg2)) {
      case `text`:
        return new TextNode(arg1, arg3);
      case `icon`:
        return new B8t(arg1, arg3);
      case `group`:
        return new R8t(arg1, arg3);
      case `frame`:
        return new Xx(arg1, arg3);
      case `note`:
        return new qx(arg1, arg2, arg3);
      case `path`:
      case `rectangle`:
      case `ellipse`:
      case `line`:
      case `polygon`:
        return new Bx(arg1, arg2, arg3);
      case `script`:
        return new Qx(arg1, arg3);
      case `browser`:
        return new Xw(arg1, arg3);
      case `broken_ref`:
        return new oT(arg1, arg3);
      case `page`:
        return new V8t(arg1, arg3);
      case `root`:
        throw Error(`Root nodes are created by the document`);
      default:
        throw Error(`Invalid node type '${arg2}'`);
    }
  }
  unsafeInsertNode(arg1, arg2, arg3, arg4, value2 = true, value3 = false) {
    let value4 = arg2 != null && arg1.parent !== arg2;
    value4 && arg2.assertCanAddChild(arg1, arg3);
    arg4 && arg4.push(new KFe(arg1, false));
    value4 &&
      (!value3 &&
        arg2.prototype?.node &&
        !arg2.prototype.childrenOverridden &&
        arg2.children.length === 0 &&
        this.components.setChildrenOverridden(arg2, arg4, true),
      arg2.addChild(arg1),
      arg3 != null && arg2.setChildIndex(arg1, arg3));
    arg1.parent != null &&
      !arg1.parent.destroyed &&
      (value4 || arg1.destroyed) &&
      (this.registerSubtree(arg1), this.components.nodeAdded(arg1));
    value4 &&
      value2 &&
      (this.components.insertInstanceClones(arg1, arg2, arg3, arg4),
      value3 ||
        this.components.updatePrototypeChainInstances(
          [arg2],
          arg4,
          arg1.isUnique && arg2.prototype !== void 0,
        ));
  }
  registerSubtree(arg1) {
    arg1.destroyed = false;
    this.nodeByLocalID.set(arg1.localID, arg1);
    arg1.isPage || (this.nodes.add(arg1), this.components.nodeRegistered(arg1), this.indexName(arg1));
    this.indexId(arg1);
    arg1.hasAnimations ? this.nodesWithAnimations.add(arg1) : this.nodesWithAnimations.delete(arg1);
    arg1.updateReadsBackdrop();
    arg1.updateHasDeferredGeneration();
    arg1.onInsertToScene(this.sceneManager);
    for (let value2 of arg1.children) this.registerSubtree(value2);
    arg1.damage();
    this.emit(`nodeAdded`, arg1);
    this.documentModified();
  }
  unsafeRemoveNode(arg1, arg2, arg3, value2 = true, value3 = false) {
    if (!arg1.parent) return;
    let parent = arg1.parent,
      isUnique = arg1.isUnique,
      result = arg1.parent.childIndex(arg1);
    if (arg1.isPage) {
      if (
        arg1.parent.children.length === 1 &&
        arg1.parent === this.sceneManager.documentManager.document.rootNode
      )
        throw Error(
          `A document needs at least one page. Insert a new page before deleting the last one.`,
        );
      if (arg1 === this.sceneManager.activePage) {
        let children = arg1.parent.children,
          value4 = children[result - 1] ?? children[result + 1];
        this.sceneManager.setActivePage(value4);
        arg2 && arg2.push(new YFe(arg1, value4));
      }
    }
    arg2 && arg2.push(new GFe(arg1, arg1.parent, result, false));
    this.sceneManager.selectionManager.deselectNode(arg1);
    arg3 && this.components.detachInstancesOfRemoved(arg1, arg2);
    for (let value4 of arg1.children) this.unsafeRemoveNode(value4, arg2, false, value2);
    if (arg3) {
      let parent2 = arg1.parent;
      arg1.parent.removeChild(arg1);
      arg1.isPage || arg1.setPage(void 0);
      value2 && this.components.removeInstanceClones(parent2, result, arg2);
    }
    this.components.detachFromPrototype(arg1, arg2);
    arg1.destroyed || arg1.destroy();
    this.nodeByLocalID.delete(arg1.localID);
    this.nodes.delete(arg1);
    this.components.nodeRemoved(arg1);
    this.unindexName(arg1, parent);
    this.unindexId(arg1, arg1.id);
    this.nodesWithAnimations.delete(arg1);
    this.sceneManager.backdropManager.clearForNode(arg1);
    this.emit(`nodeRemoved`, arg1);
    this.documentModified();
    arg3 &&
      value2 &&
      !value3 &&
      this.components.updatePrototypeChainInstances(
        [parent],
        arg2,
        isUnique && parent.prototype !== void 0,
      );
  }
  notifyPropertyChange(arg1, arg2) {
    if (
      (this.components.propertyChanged(arg1, arg2),
      (arg2 === `name` || arg2 === `prototype` || arg2 === `reusable`) &&
        this.nodes.has(arg1) &&
        (this.indexName(arg1), this.indexId(arg1), arg2 === `name`))
    )
      for (let value2 of arg1.instances) this.nodes.has(value2) && this.indexName(value2);
    if (
      (arg2 === `hasAnimations` &&
        (arg1.hasAnimations
          ? this.nodesWithAnimations.add(arg1)
          : this.nodesWithAnimations.delete(arg1)),
      this.emit(`nodePropertyChange`, arg1, arg2),
      arg1 instanceof H8t && arg2 === `children`)
    )
      this.emit(`pagesChange`, arg1.document);
    else if (arg1 instanceof V8t && arg2 === `name`) {
      let document2 = arg1.document;
      document2 != null && this.emit(`pagesChange`, document2);
    }
    arg2 !== `hasAnimations` &&
      arg2 !== `readsBackdrop` &&
      arg2 !== `hasFilteringShaders` &&
      arg2 !== `hasDeferredGeneration` &&
      this.documentModified();
  }
  createAndInsertNode(arg1, arg2, arg3, arg4, arg5, arg6) {
    let result = value.createNode(arg2, arg3, arg4);
    arg1.addNode(result, arg5 ?? null, arg6);
    return result;
  }
  documentModified() {
    this.sceneManager.isOpeningDocument ||
      this.isUpdatingLayout ||
      this.sceneManager.scriptNodeRunner.isInsertingScriptOutput ||
      this.sceneManager.documentModified();
  }
  reorderNodesInParents(arg1, arg2, arg3) {
    let value2 = new Map();
    for (let value3 of arg2) {
      let parent = value3.parent;
      if (!parent) continue;
      let options = {
          node: value3,
          index: parent.childIndex(value3),
        },
        result = value2.get(parent);
      result ? result.push(options) : value2.set(parent, [options]);
    }
    for (let [value3, value4] of value2)
      switch ((value4.sort((left, right) => left.index - right.index), arg3)) {
        case $x.SendToBack:
          for (let value5 = value4.length - 1; value5 >= 0; value5--)
            arg1.changeParent(value4[value5].node, value3, 0);
          break;
        case $x.BringToFront:
          for (let number = 0; number < value4.length; number++)
            arg1.changeParent(value4[number].node, value3, value3.children.length);
          break;
        case $x.BringForward: {
          let value5 = value3.children.length - 1;
          for (let value6 = value4.length - 1; value6 >= 0; value6--) {
            let value7 = value4[value6],
              value8 = value7.index + 1;
            value8 > value5 && ((value8 = value5), (value5 = value8 - 1));
            arg1.changeParent(value7.node, value3, value8);
          }
          break;
        }
        case $x.SendBackward: {
          let number = 0;
          for (let number2 = 0; number2 < value4.length; number2++) {
            let value5 = value4[number2],
              value6 = value5.index - 1;
            value6 < number && ((value6 = number), (number = value6 + 1));
            arg1.changeParent(value5.node, value3, value6);
          }
          break;
        }
      }
  }
  beginUpdate() {
    if (!this.sceneManager.destroyed) {
      if (!this.sceneManager.isOpeningDocument && this.isReadonly) this.emit(`rejectedUpdates`);
      else return new U8t(this.sceneManager);
    }
  }
  createUpdateBatch() {
    return new W8t(this.sceneManager);
  }
  commitBlock(arg1, arg2) {
    try {
      this.components.resolveInstances(arg1);
    } catch (error) {
      throw (this.rollbackBlock(arg1), error);
    }
    this.components.finishBlock(arg1);
    arg2.undo && this.sceneManager.undoManager.pushUndo(arg1.rollback);
  }
  rollbackBlock(arg1) {
    this.sceneManager.undoManager.replay(arg1.rollback, null);
    arg1.rollback.length = 0;
  }
  getNodes() {
    return this.nodes;
  }
  clear() {
    for (let value2 of this.nodeByLocalID.values())
      (value2.destroyed || value2.destroy(),
        this.components.nodeRemoved(value2),
        this.emit(`nodeRemoved`, value2));
    this.nodesWithAnimations.clear();
    this.nodeByLocalID.clear();
    this.nodes.clear();
    this.nodesByName.clear();
    this.indexedNames.clear();
    this.uniqueNodesById.clear();
    this.markNamesChanged();
  }
  getNodeByUniqueName(arg1) {
    let result = this.nodesByName.get(arg1);
    if (result == null) return;
    let value2;
    for (let value3 of result)
      if (value3.page?.document === this.sceneManager.documentManager.document) {
        if (value2 != null) return;
        value2 = value3;
      }
    return value2;
  }
  notifyNameListeners() {
    if (this.namesChanged) {
      this.namesChanged = false;
      for (let value2 of this.nameListeners) value2();
    }
  }
  getUniqueNodesById(arg1) {
    return this.uniqueNodesById.get(arg1);
  }
  idChanged(arg1, arg2) {
    this.nodes.has(arg1) && (this.unindexId(arg1, arg2), this.indexId(arg1));
  }
  indexId(arg1) {
    if (arg1.isUnique) {
      let result = this.uniqueNodesById.get(arg1.id);
      result || ((result = new Set()), this.uniqueNodesById.set(arg1.id, result));
      result.add(arg1);
    } else this.unindexId(arg1, arg1.id);
  }
  unindexId(arg1, arg2) {
    let result = this.uniqueNodesById.get(arg2);
    result?.delete(arg1) && result.size === 0 && this.uniqueNodesById.delete(arg2);
  }
  indexName(arg1) {
    let value2 = arg1.properties.resolved.name || void 0,
      result = this.indexedNames.get(arg1);
    if (
      (result !== value2 &&
        (this.unindexName(arg1),
        value2 !== void 0 &&
          (this.indexedNames.set(arg1, value2),
          this.components.nameChanged(value2, arg1.parent),
          result === void 0 && this.components.nameChanged(arg1, arg1.parent))),
      value2 === void 0)
    )
      return;
    let value3 = arg1.prototype?.node.properties.resolved.name !== value2,
      result2 = this.nodesByName.get(value2);
    value3 && !result2?.has(arg1)
      ? (result2 ?? ((result2 = new Set()), this.nodesByName.set(value2, result2)),
        result2.add(arg1),
        this.markNamesChanged())
      : value3 || this.removeFromNodesByName(arg1, value2);
  }
  unindexName(arg1, value2 = arg1.parent) {
    let result = this.indexedNames.get(arg1);
    result !== void 0 &&
      (this.indexedNames.delete(arg1),
      this.components.nameChanged(result, value2),
      this.removeFromNodesByName(arg1, result));
  }
  removeFromNodesByName(arg1, arg2) {
    let result = this.nodesByName.get(arg2);
    result?.delete(arg1) &&
      (result.size === 0 && this.nodesByName.delete(arg2), this.markNamesChanged());
  }
  markNamesChanged() {
    !this.namesChanged &&
      this.nameListeners.size > 0 &&
      ((this.namesChanged = true), this.sceneManager.requestFrame());
  }
  normalizeGroup(arg1, arg2) {
    if (arg2.type !== `group`) return;
    let items = [];
    for (let value2 of arg2.children) items.push(value2.getWorldPosition());
    let result = arg2.localBounds(),
      x = result.x,
      y = result.y;
    arg1.update(arg2, {
      x: arg2.properties.resolved.x + x,
      y: arg2.properties.resolved.y + y,
    });
    for (let number = 0; number < arg2.children.length; number++) {
      let value2 = arg2.children[number],
        value3 = items[number],
        result2 = arg2.worldToLocal(value3.x, value3.y);
      arg1.update(value2, {
        x: result2.x,
        y: result2.y,
      });
    }
  }
  deserializePastedNode(arg1, arg2, arg3, arg4, arg5) {
    if (arg4.type === `connection` || arg4.type === `ref`) return;
    let result = ub(arg4, {
        resolveVariable: (arg12, arg22) =>
          this.sceneManager.variableManager.getVariable(arg1(arg12), arg22),
        baseURI: this.sceneManager.documentManager.document.uri,
        mapTheme: arg2,
      }),
      result2 = this.createAndInsertNode(arg3, void 0, result.type, result.properties, arg5);
    if (
      (this.sceneManager.fileManager.setReusableFromData(
        null,
        result2,
        `reusable` in arg4 && arg4.type !== `variants` ? arg4.reusable : void 0,
      ),
      arg4.type === `frame` && arg4.slot
        ? result2.setSlot(arg3.rollback, [])
        : arg4.type === `variants` &&
          this.components.setVariants(result2, arg3.rollback, yIe(arg4.reusable)),
      (arg4.type === `group` || arg4.type === `frame` || arg4.type === `variants`) &&
        arg4.children &&
        arg4.children.length > 0)
    ) {
      for (let value2 of arg4.children) this.deserializePastedNode(arg1, arg2, arg3, value2, result2);
      this.normalizeGroup(arg3, result2);
    }
    return result2;
  }
  deserializeNode(arg1, arg2, arg3) {
    if (arg3.destroyed) throw Error(`'${arg3.id}' is no longer in the document.`);
    let result = this.createAndInsertNode(
      arg1,
      void 0,
      arg2.type,
      structuredClone(arg2.properties),
      arg3,
    );
    if (
      (this.components.rebase.setReusable(result, null, arg2.reusable),
      arg2.children && arg2.children.length > 0 && (result.type === `group` || result.type === `frame`))
    ) {
      for (let value2 of arg2.children) this.deserializeNode(arg1, value2, result);
      this.normalizeGroup(arg1, result);
    }
    return result;
  }
  updateLayout() {
    if (!this._isUpdatingLayout) {
      this._isUpdatingLayout = true;
      try {
        for (let value2 of this.sceneManager.documentManager.documents.values()) {
          let rootNode = value2.rootNode;
          rootNode && SUe(rootNode);
        }
      } catch (error) {
        sceneGraphLogger.error(`Failed to update the layout`, error);
        v2(error);
      } finally {
        this._isUpdatingLayout = false;
      }
    }
  }
  getNextFrameNumber(arg1) {
    let options = {
      max: 0,
    };
    this.findHighestFrameNumber(arg1, options);
    return options.max + 1;
  }
  findHighestFrameNumber(arg1, arg2) {
    if (arg1.type === `frame` && arg1.properties.resolved.name) {
      let result = arg1.properties.resolved.name.match(/^Frame (\d+)$/);
      if (result) {
        let result2 = parseInt(result[1], 10);
        arg2.max = Math.max(arg2.max, result2);
      }
    }
    for (let value2 of arg1.children) this.findHighestFrameNumber(value2, arg2);
  }
  findEmptySpaceOnCanvas(arg1, arg2, arg3, arg4, arg5) {
    let handleAction = (arg12, arg22) => {
      switch (arg5) {
        case `top`:
          arg12.y = Math.min(arg12.y, arg22.top - arg4 - arg12.height);
          break;
        case `right`:
          arg12.x = Math.max(arg12.x, arg22.right + arg4);
          break;
        case `bottom`:
          arg12.y = Math.max(arg12.y, arg22.bottom + arg4);
          break;
        case `left`:
          arg12.x = Math.min(arg12.x, arg22.left - arg4 - arg12.width);
      }
    };
    this.updateLayout();
    let value2, value3;
    if (arg1.isPage) {
      let worldBounds = arg1.getWorldBounds();
      value2 = worldBounds.isEmpty() ? void 0 : worldBounds;
      value3 = arg1;
    } else if (arg1.parent != null) ((value2 = arg1.getParentSpaceBounds()), (value3 = arg1.parent));
    else throw Error(`'${arg1.id}' is not in the document.`);
    if (!value2)
      return {
        x: 0,
        y: 0,
        parent: value3,
      };
    let result = Q4.MakeXYWH(value2.x, value2.y, arg2, arg3);
    if ((handleAction(result, value2), value3)) {
      let children = value3.children;
      switch (arg5) {
        case `top`:
          children = children.toSorted(
            (arg12, arg22) => arg22.getParentSpaceBounds().y - arg12.getParentSpaceBounds().y,
          );
          break;
        case `right`:
          children = children.toSorted(
            (arg12, arg22) => arg12.getParentSpaceBounds().x - arg22.getParentSpaceBounds().x,
          );
          break;
        case `bottom`:
          children = children.toSorted(
            (arg12, arg22) => arg12.getParentSpaceBounds().y - arg22.getParentSpaceBounds().y,
          );
          break;
        case `left`:
          children = children.toSorted(
            (arg12, arg22) => arg22.getParentSpaceBounds().x - arg12.getParentSpaceBounds().x,
          );
      }
      for (let value4 of children) {
        if (value4 === arg1) continue;
        let parentSpaceBounds = value4.getParentSpaceBounds();
        result.intersects(parentSpaceBounds) && handleAction(result, parentSpaceBounds);
      }
    }
    return {
      x: result.x,
      y: result.y,
      parent: value3,
    };
  }
};

export { CT, ET, SceneGraph, TT, axt, ixt, oxt };
