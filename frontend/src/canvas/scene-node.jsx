import { ownEngineEnabled } from "../app/engine-mode.js";
const ownScene = ownEngineEnabled() ? require("../../../engine/own/scene.mjs") : null;
import {
  AKe,
  AWe,
  B6,
  C3,
  C6,
  CUe,
  E2,
  Gb,
  Ib,
  Lb,
  Logger,
  MKe,
  Ow,
  Q4,
  R6,
  S6,
  T6,
  Z2,
  _6,
  createCommonJS,
  f3,
  fT,
  ixt,
  j2,
  jw,
  kw,
  pUe,
  q,
  qbt,
  toESModule,
  v6,
  vUe,
  w6,
  x6,
  xKe,
  y6,
  z6,
} from "../runtime.js";

var sceneNodeLogger = new Logger(`pencil-editor:scene-node`);
var Qb = (function (arg1) {
  arg1[(arg1.Paint = 0)] = `Paint`;
  arg1[(arg1.Shape = 1)] = `Shape`;
  arg1[(arg1.Transform = 2)] = `Transform`;
  arg1[(arg1.None = 3)] = `None`;
  return arg1;
})({});
var HKe = 0;
var UKe = new Set();
var SceneNode = class {
  get supportedProperties() {
    return AWe(this.type);
  }
  supportsProperty(arg1) {
    return this.supportedProperties[arg1];
  }
  get prototype() {
    return this.componentState?.prototype;
  }
  get instances() {
    return this.componentState?.instances ?? UKe;
  }
  get isUnique() {
    return this.id !== this.componentState?.prototype?.node.id;
  }
  get uniqueAncestor() {
    for (let value = this; value; value = value.parent) if (value.isUnique) return value;
  }
  get uniqueSource() {
    return this.isUnique ? this : this.prototype.node.uniqueSource;
  }
  get isInstanceBoundary() {
    return this.uniqueSource.prototype !== void 0;
  }
  get resolvedPrototype() {
    let componentState = this.componentState;
    return (
      componentState?.prototype && (componentState.resolvedPrototype ?? componentState.prototype.node)
    );
  }
  get resolvedInstances() {
    return this.componentState?.resolvedInstances ?? UKe;
  }
  get overriddenNode() {
    return this.nodeOverride?.shown;
  }
  get overriddenChild() {
    return this.nodeOverride?.child;
  }
  get innerNodeOverride() {
    let nodeOverride = this.nodeOverride;
    return nodeOverride?.shownIsOverride ? nodeOverride.shown : void 0;
  }
  get nodeOverride() {
    let value = this.parent?.prototype;
    return this.isUnique && value && !value.childrenOverridden
      ? this.componentState?.overridden
      : void 0;
  }
  get hasSDFBasedShaders() {
    return this._hasSDFBasedShaders;
  }
  set hasSDFBasedShaders(arg1) {
    this._hasSDFBasedShaders !== arg1 &&
      ((this._hasSDFBasedShaders = arg1), (this.sdfPathsDirty = true));
  }
  get animatedShaderBinding() {
    return this._animatedShaderBinding;
  }
  set animatedShaderBinding(arg1) {
    this._animatedShaderBinding = arg1;
    this.updateHasAnimations();
  }
  get hasFilteringShaders() {
    return this._hasFilteringShaders;
  }
  set hasFilteringShaders(arg1) {
    this._hasFilteringShaders !== arg1 &&
      ((this._hasFilteringShaders = arg1),
      this.page?.trackNode(this),
      arg1 || this.manager?.backdropManager.clearForNode(this),
      this.manager?.scenegraph.notifyPropertyChange(this, `hasFilteringShaders`));
  }
  get hasAnimations() {
    return this._hasAnimations;
  }
  set hasAnimations(arg1) {
    this._hasAnimations !== arg1 &&
      ((this._hasAnimations = arg1),
      this.manager?.scenegraph.emit(`nodePropertyChange`, this, `hasAnimations`));
  }
  get readsBackdrop() {
    return this._readsBackdrop;
  }
  set readsBackdrop(arg1) {
    this._readsBackdrop !== arg1 &&
      ((this._readsBackdrop = arg1),
      this.page?.trackNode(this),
      this.manager?.scenegraph.notifyPropertyChange(this, `readsBackdrop`));
  }
  updateReadsBackdrop() {
    let effects = this._properties.resolved.effects;
    this.readsBackdrop = S6(effects) > 0 || y6(effects) != null;
  }
  get hasDeferredGeneration() {
    return this._hasDeferredGeneration;
  }
  set hasDeferredGeneration(arg1) {
    this._hasDeferredGeneration !== arg1 &&
      ((this._hasDeferredGeneration = arg1),
      this.page?.trackNode(this),
      this.manager?.scenegraph.notifyPropertyChange(this, `hasDeferredGeneration`));
  }
  updateHasDeferredGeneration() {
    this.hasDeferredGeneration = xKe(this);
  }
  updateHasAnimations() {
    this.hasAnimations = this._animatedShaderBinding !== void 0;
  }
  get animationMouse() {
    if (this._animationMouse != null) return this._animationMouse;
    let result = this.localBounds();
    return {
      x: Number.isFinite(result.width) ? result.width / 2 : 0,
      y: Number.isFinite(result.height) ? result.height / 2 : 0,
    };
  }
  get animationTime() {
    return this._animationTime;
  }
  advanceAnimation(arg1, arg2) {
    this._animationTime += arg1;
    arg2 &&
      (this._animationMouse = {
        x: C3(this.animationMouse.x, arg2.x, 5, arg1),
        y: C3(this.animationMouse.y, arg2.y, 5, arg1),
      });
  }
  invalidateLayout() {
    if (!this.manager?.scenegraph.isUpdatingLayout) {
      this.layout.dirty = true;
      for (let parent = this.parent; parent != null && !parent.layout.dirty; parent = parent.parent)
        parent.layout.dirty = true;
    }
  }
  get isPage() {
    return this.type === `page`;
  }
  get renderOnTop() {
    return this._renderOnTop;
  }
  set renderOnTop(arg1) {
    this._renderOnTop !== arg1 && ((this._renderOnTop = arg1), this.damage());
  }
  get visualOpacity() {
    return this._visualOpacity;
  }
  set visualOpacity(arg1) {
    this._visualOpacity !== arg1 && ((this._visualOpacity = arg1), this.damage());
  }
  get visualOffset() {
    return this._visualOffset;
  }
  get thumbnail() {
    return this._thumbnail;
  }
  async getThumbnail() {
    if (this._thumbnail) return this._thumbnail;
    if (this._thumbnailPromise) return this._thumbnailPromise;
    {
      let result = this.renderThumbnail();
      this._thumbnailPromise = result;
      let value = await result;
      this._thumbnailPromise === result &&
        ((this._thumbnailPromise = void 0), (this._thumbnail = value));
      return value;
    }
  }
  async renderThumbnail() {
    if (this.manager && !this.destroyed)
      try {
        let { data, width, height } = await jw(this.manager, [this], {
          scale: 1,
          type: Ib.PNG,
          resolution: 512,
          resolutionMode: Lb.Fit,
          worldTransform: false,
        });
        return {
          blob: new Blob([data.slice()], {
            type: `image/png`,
          }),
          width,
          height,
        };
      } catch (error) {
        sceneNodeLogger.error(`Failed to render thumbnail for ${this.id}`, error);
        return;
      }
  }
  invalidateVisual(arg1) {
    switch (arg1) {
      case 0:
      case 1:
      case 2: {
        let value = arg1 === 1;
        for (let value2 = this; value2 != null; value2 = value2.parent)
          ((value2._thumbnailPromise = void 0),
            (value2._thumbnail = void 0),
            value && (value2._flags |= 124),
            ownEngineEnabled() && value && ownScene.invalidate(value2),
            arg1 === 2 && (value = true));
        this.damage();
        break;
      }
      case 3:
        this.manager?.requestFrame();
        break;
      default:
        throw Error(`Unhandled visual change ${arg1}`);
    }
  }
  get scenegraph() {
    return this.manager?.scenegraph;
  }
  constructor(arg1, arg2, arg3) {
    this.localID = ++HKe;
    this._reusable = false;
    this.parent = null;
    this.page = void 0;
    this.componentState = void 0;
    this.searchWalkGeneration = 0;
    this.children = [];
    this._hasSDFBasedShaders = false;
    this.sdfPathsDirty = true;
    this._hasFilteringShaders = false;
    this._hasAnimations = false;
    this._readsBackdrop = false;
    this._hasDeferredGeneration = false;
    this._animationTime = 0;
    this.destroyed = true;
    this._renderOnTop = false;
    this._visualOffset = [0, 0];
    this._visualOpacity = 1;
    this._flags = 127;
    this._localMatrix = new w6();
    this._worldMatrix = new w6();
    this._localBounds = new Q4();
    this._worldBounds = new Q4();
    this._parentSpaceBounds = new Q4();
    this._silhouetteLocalBounds = new Q4();
    this._visualLocalBounds = new Q4();
    this._visualWorldBounds = new Q4();
    this.paintedBoundsInParent = new Q4();
    this.changedGeneration = 0;
    this.wholeDamagedGeneration = 0;
    this.descendantsChangedGeneration = 0;
    this.id = arg1;
    this.type = arg2;
    this._properties = new ixt(arg3, this);
    this.properties = this._properties;
    this.layout = new vUe();
    this.updateLayoutConfiguration();
  }
  onPropertyAssigned(arg1) {
    this.scenegraph?.components.propertyAssigned(this, arg1);
  }
  assign(arg1) {
    Object.assign(this._properties, arg1);
  }
  setInherited(arg1, arg2) {
    return this._properties[arg1] !== arg2 && ((this._properties[arg1] = arg2), true);
  }
  onEffectiveThemeChanged() {
    for (let value of this.children) value._properties.inheritedTheme = this._properties.effectiveTheme;
  }
  get reusable() {
    return this._reusable;
  }
  unsafeSetReusable(arg1) {
    this._reusable = arg1;
  }
  get variantClause() {
    return this._variantClause;
  }
  setVariantClause(arg1, arg2) {
    let _variantClause = this._variantClause;
    _variantClause !== arg2 &&
      (arg1?.push(new E2((arg12, arg22) => this.setVariantClause(arg22, _variantClause), this)),
      (this._variantClause = arg2),
      this.manager?.scenegraph.notifyPropertyChange(this, `variantClause`));
  }
  setId(arg1) {
    let id2 = this.id;
    this.id = arg1;
    this.manager?.scenegraph.idChanged(this, id2);
  }
  get canBeReusable() {
    return true;
  }
  get schemaType() {
    return this.type;
  }
  get path() {
    return this.getPath();
  }
  getPath(arg1) {
    if (!this.parent) throw Error(`This node (${this.id}) is not accessible!`);
    return Z2(this, arg1);
  }
  getInstancePath(arg1) {
    let id2 = this.id;
    for (let value = this; value.parent !== arg1 && !value.isUnique; value = value.parent)
      value.parent?.isInstanceBoundary && (id2 = `${value.parent.id}/${id2}`);
    return id2;
  }
  getNodeByPath(arg1) {
    if (arg1 === this.id) return this;
    let value = this;
    for (let value2 of arg1.split(`/`)) if (((value = value.descendantAt(value2)), !value)) return;
    return value;
  }
  descendantAt(arg1) {
    let handleAction = (arg12) => {
      for (let value of arg12.children) {
        if (value.id === arg1 && Z2(value, this) === arg1) return value;
        let result = handleAction(value);
        if (result) return result;
      }
    };
    return handleAction(this);
  }
  findDescendantsByName(arg1) {
    let items = [],
      handleAction = (arg12) => {
        for (let value of arg12.children)
          (!value.isPage && value.properties.name === arg1 && items.push(value), handleAction(value));
      };
    handleAction(this);
    let result = items.filter((item) => item.isUnique);
    return items.length > 1 && result.length === 1 ? result : items;
  }
  getWorldMatrix() {
    if (this._flags & 2) {
      let localMatrix = this.getLocalMatrix();
      this.parent && !this.parent.isPage
        ? this._worldMatrix.appendFrom(localMatrix, this.parent.getWorldMatrix())
        : this._worldMatrix.copyFrom(localMatrix);
      this._flags &= -3;
    }
    return this._worldMatrix;
  }
  getLocalMatrix() {
    this._flags & 1 &&
      (this.isPage ||
        this._localMatrix.setTransform(
          this._properties.resolved.x + this._visualOffset[0],
          this._properties.resolved.y + this._visualOffset[1],
          0,
          0,
          this._properties.resolved.flipX ? -1 : 1,
          this._properties.resolved.flipY ? -1 : 1,
          this._properties.resolved.rotation ?? 0,
          0,
          0,
        ),
      (this._flags &= -2));
    return this._localMatrix;
  }
  invalidateTransform() {
    this._flags |= 17;
    this.invalidateWorldMatrix();
  }
  invalidateWorldMatrix() {
    if (!(this._flags & 2)) {
      this._flags |= 74;
      if (ownEngineEnabled()) ownScene.invalidate(this);
      for (let value of this.children) value.invalidateWorldMatrix();
    }
  }
  setVisualOffset(arg1, arg2) {
    if (this._visualOffset[0] !== arg1 || this._visualOffset[1] !== arg2) {
      this._visualOffset[0] = arg1;
      this._visualOffset[1] = arg2;
      this.invalidateTransform();
      for (let parent = this.parent; parent != null; parent = parent.parent) {
        parent._flags |= 124;
        if (ownEngineEnabled()) ownScene.invalidate(parent);
      }
      this.damage();
    }
  }
  onInsertToScene(arg1) {
    this.manager = arg1;
    let value = this.prototype && this.isUnique ? j2(this.prototype.node) : void 0;
    value && arg1.scenegraph.components.markVariantsDirty(value);
    this._properties.attachVariableListeners();
    this.renderOnTop = false;
    this._visualOffset[0] = 0;
    this._visualOffset[1] = 0;
    this.visualOpacity = 1;
    this.invalidateTransform();
    arg1.shaderManager.load(this);
  }
  setPage(arg1) {
    if (this.page !== arg1) {
      this.page?.forgetNode(this);
      this.page = arg1;
      arg1?.trackNode(this);
      for (let value of this.children) value.setPage(arg1);
    }
  }
  onParentChange(arg1, arg2) {
    if (arg2) {
      this._properties.inheritedTheme = arg2._properties.effectiveTheme;
      let page = this.page,
        size = page?.selectedNodes.size;
      this.isPage ? this.setPage(this) : this.setPage(arg2.page);
      let manager = this.manager;
      manager != null &&
        page === manager.activePage &&
        page.selectedNodes.size !== size &&
        manager.selectionManager.notifySelectionChange();
    }
    arg1?.invalidateLayout();
    this.invalidateLayout();
    arg1 && this.manager?.damageTracker.addDetachedNode(this, arg1);
    this.invalidateVisual(1);
    this.manager?.scenegraph.emit(`nodePropertyChange`, this, `parent`);
  }
  classifyVisualChange(arg1) {
    switch (arg1) {
      case `width`:
      case `height`:
      case `effects`:
        return 1;
      case `x`:
      case `y`:
      case `flipX`:
      case `flipY`:
      case `rotation`:
      case `enabled`:
      case `parent`:
        return 2;
      case `theme`:
      case `name`:
      case `context`:
      case `metadata`:
      case `layoutMode`:
      case `layoutChildSpacing`:
      case `layoutPadding`:
      case `layoutJustifyContent`:
      case `layoutAlignItems`:
      case `layoutPosition`:
      case `layoutIncludeStroke`:
      case `horizontalSizing`:
      case `verticalSizing`:
        return 3;
    }
    return 0;
  }
  onPropertyChanged(arg1) {
    if (
      ((this.sdfPathsDirty = true),
      this.invalidateVisual(this.classifyVisualChange(arg1)),
      (arg1 === `fills` || arg1 === `strokeFills`) && this.updateHasDeferredGeneration(),
      (arg1 === `layoutIncludeStroke` ||
        arg1 === `layoutMode` ||
        arg1 === `layoutChildSpacing` ||
        arg1 === `layoutPadding` ||
        arg1 === `layoutJustifyContent` ||
        arg1 === `layoutAlignItems` ||
        arg1 === `horizontalSizing` ||
        arg1 === `verticalSizing` ||
        arg1 === `layoutPosition` ||
        arg1 === `enabled`) &&
        (this.updateLayoutConfiguration(), this.invalidateLayout()),
      (arg1 === `width` || arg1 === `height`) && this.invalidateLayout(),
      arg1 === `x` || arg1 === `y` || arg1 === `flipX` || arg1 === `flipY` || arg1 === `rotation`)
    ) {
      this.invalidateTransform();
      let parent = this.parent;
      parent != null && (this.isInLayout() || parent.resizesWithChildren()) && parent.invalidateLayout();
    }
    (arg1 === `fills` || arg1 === `strokeFills` || arg1 === `effects`) &&
      this.manager?.shaderManager.load(this);
    arg1 === `effects` && this.updateReadsBackdrop();
    this.manager?.scenegraph.notifyPropertyChange(this, arg1);
  }
  hasShaderBinding(arg1) {
    let value = this._properties.resolved[arg1.property]?.[arg1.index];
    switch (arg1.property) {
      case `fills`:
      case `strokeFills`:
        return value?.type === T6.Shader;
      case `effects`:
        return value?.type === v6.Shader;
      default: {
        let property = arg1.property;
        throw Error(`Unknown shader binding property: ${property}`);
      }
    }
  }
  getFirstShaderBinding() {
    let fills = this._properties.resolved.fills;
    if (fills) {
      for (let number = 0; number < fills.length; number++)
        if (fills[number].type === T6.Shader)
          return {
            property: `fills`,
            index: number,
          };
    }
    let strokeFills = this._properties.resolved.strokeFills;
    if (strokeFills) {
      for (let number = 0; number < strokeFills.length; number++)
        if (strokeFills[number].type === T6.Shader)
          return {
            property: `strokeFills`,
            index: number,
          };
    }
    let effects = this._properties.resolved.effects;
    if (effects) {
      for (let number = 0; number < effects.length; number++)
        if (effects[number].type === v6.Shader)
          return {
            property: `effects`,
            index: number,
          };
    }
  }
  getShaderURL(arg1) {
    switch (arg1.property) {
      case `fills`: {
        let value = this._properties.resolved.fills?.[arg1.index];
        if (value?.type === T6.Shader) return value.url;
        break;
      }
      case `strokeFills`: {
        let value = this._properties.resolved.strokeFills?.[arg1.index];
        if (value?.type === T6.Shader) return value.url;
        break;
      }
      case `effects`: {
        let value = this._properties.resolved.effects?.[arg1.index];
        if (value?.type === v6.Shader) return value.url;
        break;
      }
      default: {
        let property = arg1.property;
        throw Error(`Unknown shader binding property: ${property}`);
      }
    }
  }
  onFontsChanged() {}
  childIndex(arg1) {
    return this.children.indexOf(arg1);
  }
  setChildIndex(arg1, arg2) {
    let result = this.childIndex(arg1);
    if (result === -1)
      throw Error(`Cannot change the index of '${arg1.id}' as it is not a child of '${this.id}'!`);
    if (result !== arg2) {
      if (arg2 < 0)
        throw Error(
          `Cannot change the index of '${arg1.id}' to ${arg2} because negative values are invalid!`,
        );
      if (arg2 > this.children.length)
        throw Error(
          `Cannot change the index of '${arg1.id}' to ${arg2} because ${this.type === `root` ? `the document` : `'${this.id}'`} has only ${this.children.length} children!`,
        );
      this.children.splice(result, 1);
      if (ownEngineEnabled()) ownScene.structureChanged(this);
      arg2 === this.children.length ? this.children.push(arg1) : this.children.splice(arg2, 0, arg1);
      arg1.invalidateVisual(0);
      this.invalidateLayout();
      this.manager?.scenegraph.notifyPropertyChange(this, `children`);
    }
  }
  removeChild(arg1) {
    if (arg1.parent !== this) return false;
    arg1.invalidateVisual(1);
    let result = this.children.indexOf(arg1);
    result !== -1 && this.children.splice(result, 1);
    if (ownEngineEnabled()) ownScene.structureChanged(this);
    arg1.parent = null;
    arg1.invalidateWorldMatrix();
    arg1.onParentChange(this, null);
    this.onChildrenChanged();
    this.manager?.scenegraph.notifyPropertyChange(this, `children`);
    return true;
  }
  get isContainer() {
    return this.type === `page` || this.type === `frame` || this.type === `group`;
  }
  get canHaveChildren() {
    return this.isContainer || this.type === `script`;
  }
  canAcceptChildren(arg1) {
    if (
      !this.isContainer ||
      (this.prototype &&
        !this.prototype.childrenOverridden &&
        !(this.type === `frame` && this.isSlotInstance && this.children.length === 0))
    )
      return false;
    if (!arg1) return true;
    for (let value of arg1)
      if (!this.canBeParentOf(value.type) || !value.isUnique || (value.parent && qbt(value, this)))
        return false;
    return !fT(this, arg1);
  }
  addChild(arg1) {
    if (arg1.parent === this || (this.assertCanAddChild(arg1, null), this.isDescendandOf(arg1)))
      return false;
    let parent = arg1.parent;
    parent && parent.removeChild(arg1);
    arg1.parent = this;
    this.children.push(arg1);
    if (ownEngineEnabled()) ownScene.structureChanged(this);
    arg1.invalidateWorldMatrix();
    arg1.onParentChange(parent, this);
    this.onChildrenChanged();
    this.manager?.scenegraph.notifyPropertyChange(this, `children`);
    return true;
  }
  canBeParentOf(arg1) {
    switch (this.type) {
      case `root`:
        return arg1 === `page`;
      case `page`:
      case `frame`:
      case `group`:
      case `script`:
        return arg1 !== `page`;
      case `text`:
      case `path`:
      case `rectangle`:
      case `ellipse`:
      case `line`:
      case `polygon`:
      case `note`:
      case `icon`:
      case `browser`:
      case `broken_ref`:
        return false;
      default: {
        let type = this.type;
        throw Error(`Unhandled node type ${type}`);
      }
    }
  }
  assertCanAddChild(arg1, arg2) {
    if (!this.canBeParentOf(arg1.type))
      throw this.type === `root`
        ? Error(`Only pages can be children of the document. Put it inside one of its pages.`)
        : Error(`'${this.path}' is a ${this.type} and can't have a ${arg1.type} child.`);
    if (arg2 != null && (arg2 < 0 || arg2 > this.children.length))
      throw Error(
        `Can't put '${arg1.id}' at index ${arg2}, ${this.type === `root` ? `the document` : `'${this.id}'`} has ${this.children.length} children!`,
      );
  }
  isDescendandOf(arg1) {
    for (let value = this; value; value = value.parent) if (value === arg1) return true;
    return false;
  }
  hasParent() {
    return !(this.parent == null || this.parent.isPage);
  }
  getUIColor() {
    return this.prototype
      ? Gb.PURPLE
      : this.reusable
        ? Gb.MAGENTA
        : this.type === `script`
          ? Gb.GREEN
          : Gb.LIGHT_BLUE;
  }
  containsPointInBoundingBox(arg1, arg2, arg3) {
    let result = this.worldToLocal(arg1, arg2, arg3);
    return this.localBounds().containsPoint(result.x, result.y);
  }
  pointerHitTest(arg1, arg2, arg3, arg4, arg5) {
    return this.destroyed || !this._properties.resolved.enabled
      ? null
      : this.containsPointInBoundingBox(arg3, arg4)
        ? this
        : null;
  }
  localBounds() {
    this._flags & 4 && (this.computeLocalBounds(this._localBounds), (this._flags &= -5));
    return this._localBounds;
  }
  computeLocalBounds(arg1) {
    arg1.set(0, 0, this._properties.resolved.width, this._properties.resolved.height);
  }
  getWorldBounds() {
    this._flags & 8 &&
      (this._worldBounds.copyFrom(this.localBounds()),
      this._worldBounds.transform(this.getWorldMatrix()),
      (this._flags &= -9));
    return this._worldBounds;
  }
  getVisualLocalBounds() {
    this._flags & 32 &&
      (this.computeSilhouetteLocalBounds(this._silhouetteLocalBounds),
      this._visualLocalBounds.copyFrom(this._silhouetteLocalBounds),
      this.expandVisualLocalBounds(this._visualLocalBounds),
      pUe(this._properties.resolved.effects, this._silhouetteLocalBounds, this._visualLocalBounds),
      (this._flags &= -33));
    return this._visualLocalBounds;
  }
  getSilhouetteLocalBounds() {
    this.getVisualLocalBounds();
    return this._silhouetteLocalBounds;
  }
  computeSilhouetteLocalBounds(arg1) {
    arg1.copyFrom(this.localBounds());
  }
  clipsChildren() {
    return false;
  }
  isEnabledInTree() {
    for (let value = this; value != null; value = value.parent)
      if (!value.properties.resolved.enabled) return false;
    return true;
  }
  silhouetteIncludesBox(arg1, arg2) {
    return true;
  }
  isPainted() {
    return (
      !this.destroyed &&
      this._properties.resolved.enabled &&
      (this._properties.resolved.opacity ?? 1) * this.visualOpacity > 0
    );
  }
  damage(arg1) {
    if (ownEngineEnabled()) this.manager?.skiaRenderer?.navigationSurface?.invalidate();
    this.manager?.backdropManager.clearForNode(this, arg1);
    this.manager?.damageTracker.addChangedNode(this);
  }
  readbackChanged() {
    this.manager?.backdropManager.releaseBackdrop(this);
  }
  childDamageOutset(arg1) {
    let effects = this._properties.resolved.effects,
      value = false;
    if (effects != null) {
      for (let value2 of effects)
        if (value2.enabled)
          switch (value2.type) {
            case v6.LayerBlur:
              break;
            case v6.BackgroundBlur:
            case v6.DropShadow:
            case v6.InnerShadow:
              value = true;
              break;
            case v6.Glass:
              break;
            case v6.Shader:
              return 1 / 0;
            default:
              throw Error(`Unhandled effect: ${value2}`);
          }
    }
    if (value) {
      let result = this.getWorldMatrix().clone().invert();
      if (this.silhouetteIncludesBox(arg1, result)) return 1 / 0;
    }
    return _6(x6(effects));
  }
  readbackBounds(arg1) {
    let effects = this._properties.resolved.effects,
      result = S6(effects),
      result2 = y6(effects);
    if (result === 0 && result2 == null && !this.hasFilteringShaders) return false;
    let visualWorldBounds = this.getVisualWorldBounds();
    arg1.copyFrom(visualWorldBounds);
    this.mapBackdrop(arg1, false);
    this.hasFilteringShaders && arg1.unionBounds(visualWorldBounds);
    return true;
  }
  readbackDamage(arg1) {
    return (
      !this.hasFilteringShaders &&
      (this.mapBackdrop(arg1, true), arg1.inflate(_6(x6(this._properties.resolved.effects))), true)
    );
  }
  mapBackdrop(arg1, arg2) {
    let effects = this._properties.resolved.effects,
      result = y6(effects),
      glassRenderer = this.manager?.skiaRenderer.glassRenderer,
      value;
    result != null &&
      glassRenderer != null &&
      (value = arg2
        ? glassRenderer.preimage(this, result, arg1)
        : glassRenderer.image(this, result, arg1));
    let result2 = S6(effects);
    result2 > 0
      ? (arg1.inflate(_6(result2)), value && arg1.unionBounds(value))
      : value && arg1.copyFrom(value);
  }
  onChildrenChanged() {}
  onPrototypeChanged() {}
  onDetachingFromPrototype() {}
  expandVisualLocalBounds(arg1) {}
  unionSilhouetteBoundsOfChildren(arg1) {
    let value = new Q4(),
      value2 = false;
    for (let value3 of this.children)
      !value3.destroyed &&
        value3.properties.resolved.enabled &&
        (value.copyFrom(value3.getSilhouetteLocalBounds()),
        value.transform(value3.getLocalMatrix()),
        arg1.unionBounds(value),
        (value2 = true));
    return value2;
  }
  unionVisualBoundsOfChildren(arg1) {
    let value = new Q4();
    for (let value2 of this.children)
      !value2.destroyed &&
        value2.properties.resolved.enabled &&
        (value.copyFrom(value2.getVisualLocalBounds()),
        value.transform(value2.getLocalMatrix()),
        arg1.unionBounds(value));
  }
  getVisualWorldBounds() {
    this._flags & 64 &&
      (this._visualWorldBounds.copyFrom(this.getVisualLocalBounds()),
      this._visualWorldBounds.transform(this.getWorldMatrix()),
      (this._flags &= -65));
    return this._visualWorldBounds;
  }
  getParentSpaceBounds() {
    this._flags & 16 &&
      (this._parentSpaceBounds.copyFrom(this.localBounds()),
      this._parentSpaceBounds.transform(this.getLocalMatrix()),
      (this._flags &= -17));
    return this._parentSpaceBounds;
  }
  worldToParent(arg1, arg2, arg3) {
    let value = arg3 ?? new C6(0, 0);
    value.set(arg1, arg2);
    this.parent && this.parent.getWorldMatrix().applyInverse(value, value);
    return value;
  }
  worldToLocal(arg1, arg2, arg3) {
    let value = arg3 ?? new C6(0, 0);
    value.set(arg1, arg2);
    return this.getWorldMatrix().applyInverse(value, value);
  }
  parentToWorld(arg1, arg2, arg3) {
    let value = arg3 ?? new C6(0, 0);
    value.set(arg1, arg2);
    this.parent && this.parent.getWorldMatrix().apply(value, value);
    return value;
  }
  getWorldPosition(arg1) {
    return this.parentToWorld(
      this._properties.resolved.x + this.visualOffset[0],
      this._properties.resolved.y + this.visualOffset[1],
      arg1,
    );
  }
  destroy() {
    this.manager?.shaderManager.unload(this);
    this.manager?.sdfManager.updateSDFPathsForNode(this);
    this._properties.detachVariableListeners();
    this.destroyed = true;
  }
  overlapsNode(arg1) {
    let worldBounds = this.getWorldBounds(),
      worldBounds2 = arg1.getWorldBounds();
    return (
      worldBounds.maxX > worldBounds2.minX &&
      worldBounds.maxY > worldBounds2.minY &&
      worldBounds.minX < worldBounds2.maxX &&
      worldBounds.minY < worldBounds2.maxY
    );
  }
  includesNode(arg1) {
    let worldBounds = this.getWorldBounds(),
      worldBounds2 = arg1.getWorldBounds();
    return (
      worldBounds.minX <= worldBounds2.minX &&
      worldBounds.minY <= worldBounds2.minY &&
      worldBounds.maxX >= worldBounds2.maxX &&
      worldBounds.maxY >= worldBounds2.maxY
    );
  }
  intersectBounds(arg1) {
    return arg1.intersectsWithTransform(this.localBounds(), this.getWorldMatrix());
  }
  describeSilhouette(arg1) {}
  silhouetteIncludesChild(arg1) {
    return this.silhouetteIncludesBox(arg1.getSilhouetteLocalBounds(), arg1.getLocalMatrix());
  }
  silhouetteAsAnalyticShape(arg1, arg2) {
    return false;
  }
  updateSDFPaths() {
    this.sdfPathsDirty &&= (this.registerSDFPaths(), false);
  }
  registerSDFPaths() {}
  needsSDF() {
    return this.hasSDFBasedShaders || y6(this._properties.resolved.effects) != null;
  }
  shapePath() {}
  rendersContentIntoLayer() {
    return (this._properties.resolved.opacity ?? 1) * this.visualOpacity < 1;
  }
  render(arg1, arg2, arg3, arg4, arg5, arg6) {
    if (arg6?.node === this && !arg6.binding) return true;
    if (this.destroyed || !this._properties.resolved.enabled) return false;
    let value = (this._properties.resolved.opacity ?? 1) * this.visualOpacity;
    if (value <= 0) return false;
    let visualWorldBounds = this.getVisualWorldBounds();
    if (
      !arg3.intersects(visualWorldBounds) ||
      (kw(arg5) &&
        Math.max(visualWorldBounds.width, visualWorldBounds.height) * arg4 < 0.5 &&
        (arg6 == null || !arg6.node.isDescendandOf(this)))
    )
      return false;
    if (ownEngineEnabled() && arg1.ownPainter && arg5 === Ow.Canvas && !arg6 &&
        value === 1 && arg1.inheritedOpacity === 1 && arg1.ownPainter.drawSolid(this, arg2))
      return false;
    let value2 = arg6?.node === this,
      result = arg2.save();
    arg2.concat(this.getLocalMatrix().toArray(arg1.matrixArrayScratch));
    let inheritedOpacity = arg1.inheritedOpacity,
      value3 = inheritedOpacity;
    if (
      (this.rendersContentIntoLayer() && !(arg6 && arg6.node.isDescendandOf(this)) && (value3 *= value),
      value3 < 1 && (arg5 === Ow.PDF || this.hasOverlappingRendering()))
    ) {
      let paint = new q.Paint(),
        visualLocalBounds = this.getVisualLocalBounds(),
        items = [
          visualLocalBounds.minX,
          visualLocalBounds.minY,
          visualLocalBounds.maxX,
          visualLocalBounds.maxY,
        ];
      paint.setAlphaf(value3);
      arg2.saveLayer(paint, items);
      paint.delete();
      value3 = 1;
    }
    arg1.inheritedOpacity = value3;
    this.updateSDFPaths();
    let effects = this._properties.resolved.effects,
      result2 = S6(effects);
    result2 > 0 && !value2 && arg1.backgroundBlurRenderer.draw(arg2, this, result2, arg5);
    let result3 = y6(effects);
    result3 != null && !value2 && arg1.glassRenderer.draw(arg2, this, result3, arg5);
    let value4 = false;
    arg1.renderShaderEffect(arg2, this, arg4, arg5, arg6) ||
      (value4 = arg1.layerBlurRenderer.draw(arg2, this, x6(effects), arg3, arg4, arg5, arg6));
    arg1.inheritedOpacity = inheritedOpacity;
    arg2.restoreToCount(result);
    return value4;
  }
  hasOverlappingRendering() {
    return true;
  }
  renderShadowsAndContent(arg1, arg2, arg3, arg4, arg5, arg6) {
    arg1.shadowRenderer.drawDropShadows(arg2, this, arg4, arg5);
    return this.renderContent(arg1, arg2, arg3, arg4, arg5, arg6);
  }
  unionStrokeBounds(arg1) {}
  serialize(arg1) {
    return MKe(this, arg1);
  }
  updateLayoutConfiguration() {
    switch (
      ((this.layout.sizingBehavior[0] = this._properties.resolved.horizontalSizing ?? B6.Fixed),
      (this.layout.sizingBehavior[1] = this._properties.resolved.verticalSizing ?? B6.Fixed),
      this._properties.resolved.layoutMode)
    ) {
      case z6.None:
        this.layout.direction = void 0;
        break;
      case z6.Horizontal:
        this.layout.direction = R6.Horizontal;
        break;
      case z6.Vertical:
        this.layout.direction = R6.Vertical;
        break;
      default: {
        let layoutMode = this._properties.resolved.layoutMode;
        sceneNodeLogger.error(`Unknown layout mode: ${layoutMode}`);
      }
    }
    this.layout.childSpacing = this._properties.resolved.layoutChildSpacing ?? 0;
    this.layout.includeStroke = this._properties.resolved.layoutIncludeStroke ?? false;
    let layoutPadding = this._properties.resolved.layoutPadding;
    Array.isArray(layoutPadding)
      ? ((this.layout.padding[0] = layoutPadding[0]),
        (this.layout.padding[1] = layoutPadding[1]),
        (this.layout.padding[2] = layoutPadding[2 % layoutPadding.length]),
        (this.layout.padding[3] = layoutPadding[3 % layoutPadding.length]))
      : typeof layoutPadding == `number`
        ? ((this.layout.padding[0] = layoutPadding),
          (this.layout.padding[1] = layoutPadding),
          (this.layout.padding[2] = layoutPadding),
          (this.layout.padding[3] = layoutPadding))
        : ((this.layout.padding[0] = 0),
          (this.layout.padding[1] = 0),
          (this.layout.padding[2] = 0),
          (this.layout.padding[3] = 0));
    this.layout.justifyContent = this._properties.resolved.layoutJustifyContent;
    this.layout.alignItems = this._properties.resolved.layoutAlignItems;
    this.layout.enabled = this._properties.resolved.enabled;
    this.layout.position = this._properties.resolved.layoutPosition;
  }
  layoutCommitSize(arg1, arg2) {
    switch (arg1) {
      case R6.Horizontal:
        this._properties.width !== arg2 && ((this._properties.width = arg2), (this.layout.dirty = true));
        break;
      case R6.Vertical:
        this._properties.height !== arg2 &&
          ((this._properties.height = arg2), (this.layout.dirty = true));
    }
  }
  layoutInheritedSize(arg1) {
    let value = arg1 === R6.Horizontal ? `width` : `height`;
    if (!this.prototype?.overriddenProperties?.has(value))
      return this.prototype && AKe(this, value)?.properties[value];
  }
  layoutCommitPosition(arg1, arg2) {
    let parentSpaceBounds = this.getParentSpaceBounds(),
      localMatrix = this.getLocalMatrix(),
      value = arg1 - parentSpaceBounds.minX + localMatrix.tx,
      value2 = arg2 - parentSpaceBounds.minY + localMatrix.ty;
    this._properties.x !== value && (this._properties.x = value);
    this._properties.y !== value2 && (this._properties.y = value2);
  }
  layoutPositionToLocalPosition(arg1, arg2) {
    let parentSpaceBounds = this.getParentSpaceBounds(),
      localMatrix = this.getLocalMatrix();
    return {
      x: arg1 - parentSpaceBounds.minX + localMatrix.tx,
      y: arg2 - parentSpaceBounds.minY + localMatrix.ty,
    };
  }
  layoutGetOuterBounds() {
    return this.getParentSpaceBounds();
  }
  layoutGetOuterSize(arg1) {
    let result = this.layoutGetOuterBounds();
    switch (arg1) {
      case R6.Horizontal:
        return result.width;
      case R6.Vertical:
        return result.height;
      default:
        throw Error(`Unhandled axis: ${arg1}`);
    }
  }
  layoutGetInnerSize(arg1) {
    let result = this.localBounds(),
      padding = this.layout.padding;
    switch (arg1) {
      case R6.Horizontal:
        return result.width - (padding[1] + padding[3]);
      case R6.Vertical:
        return result.height - (padding[0] + padding[2]);
      default:
        throw Error(`Unhandled axis: ${arg1}`);
    }
  }
  hasLayout() {
    return this.layout.direction != null;
  }
  resizesWithChildren() {
    return (
      this.hasLayout() &&
      (this.layout.sizingBehavior[0] === B6.FitContent ||
        this.layout.sizingBehavior[1] === B6.FitContent)
    );
  }
  isInLayout() {
    return this.parent?.hasLayout() === true && this.layout.affectsLayout();
  }
  hasFixedSize(arg1) {
    let value = this.layout.sizingBehavior[arg1];
    switch (value) {
      case B6.Fixed:
        return true;
      case B6.FillContainer:
        return !this.isInLayout();
      case B6.FitContent: {
        let value2 = true;
        if (this.hasLayout()) {
          for (let value3 of this.children)
            if (
              value3.layout.affectsLayout() &&
              value3.layout.sizingBehavior[arg1] !== B6.FillContainer
            ) {
              value2 = false;
              break;
            }
        }
        return value2;
      }
      default:
        throw Error(`Unknown sizing behavior: ${value}`);
    }
  }
  getSnapPoints() {
    let worldBounds = this.getWorldBounds(),
      centerX = worldBounds.centerX,
      centerY = worldBounds.centerY;
    return [
      [worldBounds.left, worldBounds.top],
      [worldBounds.right, worldBounds.top],
      [centerX, worldBounds.top],
      [centerX, worldBounds.bottom],
      [worldBounds.left, centerY],
      [worldBounds.right, centerY],
      [worldBounds.left, worldBounds.bottom],
      [worldBounds.right, worldBounds.bottom],
    ];
  }
  getFirstFillColor() {
    if (!this._properties.resolved.fills) return null;
    for (let value of this._properties.resolved.fills) if (value.type === T6.Color) return value.color;
  }
  supportsImageFill() {
    return false;
  }
  handleViewClick(arg1, arg2, arg3) {
    return false;
  }
  handleCursorForView(arg1, arg2) {}
  getViewAtPoint(arg1, arg2) {}
  findInsertionIndexInLayout(arg1, arg2, arg3) {
    let result = this.worldToLocal(arg1, arg2);
    return CUe(this, result.x, result.y, arg3);
  }
  setWorldTransform(arg1, arg2) {
    let result = e8(this.parent ? this.parent.getWorldMatrix().clone().invert().append(arg2) : arg2),
      options = {};
    f3(this._properties.resolved.x, result.x) || (options.x = result.x);
    f3(this._properties.resolved.y, result.y) || (options.y = result.y);
    this._properties.resolved.flipX !== result.flipX && (options.flipX = result.flipX);
    this._properties.resolved.flipY !== result.flipY && (options.flipY = result.flipY);
    f3(this._properties.resolved.rotation, result.rotation) || (options.rotation = result.rotation);
    arg1.update(this, options);
  }
};
function e8(arg1) {
  let { a, b: b4, c, d, tx: tx2, ty: ty2 } = arg1;
  return a * d - b4 * c >= 0
    ? {
        x: tx2,
        y: ty2,
        flipX: false,
        flipY: false,
        rotation: Math.atan2(b4, a),
      }
    : {
        x: tx2,
        y: ty2,
        flipX: true,
        flipY: false,
        rotation: Math.atan2(-b4, -a),
      };
}

var WKe = toESModule(
  createCommonJS((arg1) => {
    arg1.toByteArray = handleAction3;
    for (
      var items = [],
        items2 = [],
        value = typeof Uint8Array < `u` ? Uint8Array : Array,
        text = `ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/`,
        number = 0,
        value2 = text.length;
      number < value2;
      ++number
    )
      ((items[number] = text[number]), (items2[text.charCodeAt(number)] = number));
    items2[45] = 62;
    items2[95] = 63;
    function handleAction(arg12) {
      var value3 = arg12.length;
      if (value3 % 4 > 0) throw Error(`Invalid string. Length must be a multiple of 4`);
      var result = arg12.indexOf(`=`);
      result === -1 && (result = value3);
      var value4 = result === value3 ? 0 : 4 - (result % 4);
      return [result, value4];
    }
    function handleAction2(arg12, arg2, arg3) {
      return ((arg2 + arg3) * 3) / 4 - arg3;
    }
    function handleAction3(arg12) {
      for (
        var value3,
          result = handleAction(arg12),
          value4 = result[0],
          value5 = result[1],
          ownNames = new value(handleAction2(arg12, value4, value5)),
          number2 = 0,
          value6 = value5 > 0 ? value4 - 4 : value4,
          number3 = 0;
        number3 < value6;
        number3 += 4
      )
        ((value3 =
          (items2[arg12.charCodeAt(number3)] << 18) |
          (items2[arg12.charCodeAt(number3 + 1)] << 12) |
          (items2[arg12.charCodeAt(number3 + 2)] << 6) |
          items2[arg12.charCodeAt(number3 + 3)]),
          (ownNames[number2++] = (value3 >> 16) & 255),
          (ownNames[number2++] = (value3 >> 8) & 255),
          (ownNames[number2++] = value3 & 255));
      value5 === 2 &&
        ((value3 =
          (items2[arg12.charCodeAt(number3)] << 2) | (items2[arg12.charCodeAt(number3 + 1)] >> 4)),
        (ownNames[number2++] = value3 & 255));
      value5 === 1 &&
        ((value3 =
          (items2[arg12.charCodeAt(number3)] << 10) |
          (items2[arg12.charCodeAt(number3 + 1)] << 4) |
          (items2[arg12.charCodeAt(number3 + 2)] >> 2)),
        (ownNames[number2++] = (value3 >> 8) & 255),
        (ownNames[number2++] = value3 & 255));
      return ownNames;
    }
  })(),
);
var GKe = 4;
var KKe = 0;
var qKe = 1;
var JKe = 2;
function t8(arg1) {
  let value = arg1.length;
  for (; --value >= 0; ) arg1[value] = 0;
}

var YKe = 29;
var XKe = 256;
var ZKe = 286;
var n8 = 30;
var QKe = 19;
var $Ke = 573;
var r8 = 15;
var eqe = 16;
var tqe = 7;
var nqe = 256;
var rqe = 16;
var iqe = 17;
var aqe = 18;
var oqe = new Uint8Array([
  0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0,
]);
var i8 = new Uint8Array([
  0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13,
]);
var sqe = new Uint8Array([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 7]);
var cqe = new Uint8Array([16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]);
var lqe = 512;
var a8 = Array(576);
t8(a8);
var o8 = Array(60);
t8(o8);
var s8 = Array(lqe);
t8(s8);
var c8 = Array(256);
t8(c8);
var uqe = Array(YKe);
t8(uqe);
var l8 = Array(n8);
t8(l8);
function dqe(arg1, arg2, arg3, arg4, arg5) {
  this.static_tree = arg1;
  this.extra_bits = arg2;
  this.extra_base = arg3;
  this.elems = arg4;
  this.max_length = arg5;
  this.has_stree = arg1 && arg1.length;
}

var fqe;
var pqe;
var mqe;
function hqe(arg1, arg2) {
  this.dyn_tree = arg1;
  this.max_code = 0;
  this.stat_desc = arg2;
}

var gqe = (arg1) => (arg1 < 256 ? s8[arg1] : s8[256 + (arg1 >>> 7)]);
var u8 = (arg1, arg2) => {
  arg1.pending_buf[arg1.pending++] = arg2 & 255;
  arg1.pending_buf[arg1.pending++] = (arg2 >>> 8) & 255;
};
var d8 = (arg1, arg2, arg3) => {
  arg1.bi_valid > eqe - arg3
    ? ((arg1.bi_buf |= (arg2 << arg1.bi_valid) & 65535),
      u8(arg1, arg1.bi_buf),
      (arg1.bi_buf = arg2 >> (eqe - arg1.bi_valid)),
      (arg1.bi_valid += arg3 - eqe))
    : ((arg1.bi_buf |= (arg2 << arg1.bi_valid) & 65535), (arg1.bi_valid += arg3));
};
var f8 = (arg1, arg2, arg3) => {
  d8(arg1, arg3[arg2 * 2], arg3[arg2 * 2 + 1]);
};
var _qe = (arg1, arg2) => {
  let number = 0;
  do ((number |= arg1 & 1), (arg1 >>>= 1), (number <<= 1));
  while (--arg2 > 0);
  return number >>> 1;
};
var vqe = (arg1) => {
  arg1.bi_valid === 16
    ? (u8(arg1, arg1.bi_buf), (arg1.bi_buf = 0), (arg1.bi_valid = 0))
    : arg1.bi_valid >= 8 &&
      ((arg1.pending_buf[arg1.pending++] = arg1.bi_buf & 255),
      (arg1.bi_buf >>= 8),
      (arg1.bi_valid -= 8));
};
var yqe = (arg1, arg2) => {
  let dyn_tree = arg2.dyn_tree,
    max_code = arg2.max_code,
    static_tree = arg2.stat_desc.static_tree,
    has_stree = arg2.stat_desc.has_stree,
    extra_bits = arg2.stat_desc.extra_bits,
    extra_base = arg2.stat_desc.extra_base,
    max_length = arg2.stat_desc.max_length,
    value,
    value2,
    value3,
    value4,
    value5,
    value6,
    number = 0;
  for (value4 = 0; value4 <= r8; value4++) arg1.bl_count[value4] = 0;
  for (dyn_tree[arg1.heap[arg1.heap_max] * 2 + 1] = 0, value = arg1.heap_max + 1; value < $Ke; value++)
    ((value2 = arg1.heap[value]),
      (value4 = dyn_tree[dyn_tree[value2 * 2 + 1] * 2 + 1] + 1),
      value4 > max_length && ((value4 = max_length), number++),
      (dyn_tree[value2 * 2 + 1] = value4),
      value2 > max_code ||
        (arg1.bl_count[value4]++,
        (value5 = 0),
        value2 >= extra_base && (value5 = extra_bits[value2 - extra_base]),
        (value6 = dyn_tree[value2 * 2]),
        (arg1.opt_len += value6 * (value4 + value5)),
        has_stree && (arg1.static_len += value6 * (static_tree[value2 * 2 + 1] + value5))));
  if (number !== 0) {
    do {
      for (value4 = max_length - 1; arg1.bl_count[value4] === 0; ) value4--;
      arg1.bl_count[value4]--;
      arg1.bl_count[value4 + 1] += 2;
      arg1.bl_count[max_length]--;
      number -= 2;
    } while (number > 0);
    for (value4 = max_length; value4 !== 0; value4--)
      for (value2 = arg1.bl_count[value4]; value2 !== 0; )
        ((value3 = arg1.heap[--value]),
          value3 > max_code ||
            (dyn_tree[value3 * 2 + 1] !== value4 &&
              ((arg1.opt_len += (value4 - dyn_tree[value3 * 2 + 1]) * dyn_tree[value3 * 2]),
              (dyn_tree[value3 * 2 + 1] = value4)),
            value2--));
  }
};
var bqe = (arg1, arg2, arg3) => {
  let result = Array(16),
    number = 0,
    value,
    value2;
  for (value = 1; value <= r8; value++)
    ((number = (number + arg3[value - 1]) << 1), (result[value] = number));
  for (value2 = 0; value2 <= arg2; value2++) {
    let value3 = arg1[value2 * 2 + 1];
    value3 !== 0 && (arg1[value2 * 2] = _qe(result[value3]++, value3));
  }
};
var xqe = () => {
  let value,
    value2,
    value3,
    value4,
    value5,
    result = Array(16);
  for (value3 = 0, value4 = 0; value4 < 28; value4++)
    for (uqe[value4] = value3, value = 0; value < 1 << oqe[value4]; value++) c8[value3++] = value4;
  for (c8[value3 - 1] = value4, value5 = 0, value4 = 0; value4 < 16; value4++)
    for (l8[value4] = value5, value = 0; value < 1 << i8[value4]; value++) s8[value5++] = value4;
  for (value5 >>= 7; value4 < n8; value4++)
    for (l8[value4] = value5 << 7, value = 0; value < 1 << (i8[value4] - 7); value++)
      s8[256 + value5++] = value4;
  for (value2 = 0; value2 <= r8; value2++) result[value2] = 0;
  for (value = 0; value <= 143; ) ((a8[value * 2 + 1] = 8), value++, result[8]++);
  for (; value <= 255; ) ((a8[value * 2 + 1] = 9), value++, result[9]++);
  for (; value <= 279; ) ((a8[value * 2 + 1] = 7), value++, result[7]++);
  for (; value <= 287; ) ((a8[value * 2 + 1] = 8), value++, result[8]++);
  for (bqe(a8, 287, result), value = 0; value < n8; value++)
    ((o8[value * 2 + 1] = 5), (o8[value * 2] = _qe(value, 5)));
  fqe = new dqe(a8, oqe, 257, ZKe, r8);
  pqe = new dqe(o8, i8, 0, n8, r8);
  mqe = new dqe([], sqe, 0, QKe, tqe);
};
var Sqe = (arg1) => {
  let number = 0;
  for (; number < ZKe; number++) arg1.dyn_ltree[number * 2] = 0;
  for (number = 0; number < n8; number++) arg1.dyn_dtree[number * 2] = 0;
  for (number = 0; number < QKe; number++) arg1.bl_tree[number * 2] = 0;
  arg1.dyn_ltree[nqe * 2] = 1;
  arg1.opt_len = arg1.static_len = 0;
  arg1.sym_next = arg1.matches = 0;
};
var Cqe = (arg1) => {
  arg1.bi_valid > 8
    ? u8(arg1, arg1.bi_buf)
    : arg1.bi_valid > 0 && (arg1.pending_buf[arg1.pending++] = arg1.bi_buf);
  arg1.bi_buf = 0;
  arg1.bi_valid = 0;
};

export {
  $Ke,
  Cqe,
  GKe,
  JKe,
  KKe,
  Qb,
  SceneNode,
  Sqe,
  WKe,
  XKe,
  a8,
  aqe,
  bqe,
  c8,
  cqe,
  d8,
  e8,
  f8,
  fqe,
  gqe,
  hqe,
  i8,
  iqe,
  l8,
  mqe,
  nqe,
  o8,
  oqe,
  pqe,
  qKe,
  rqe,
  u8,
  uqe,
  vqe,
  xqe,
  yqe,
};
