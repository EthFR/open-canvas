import { ownEngineEnabled } from "../app/engine-mode.js";
const ownScene = ownEngineEnabled() ? require("../../../engine/own/scene.mjs") : null;
import {
  $4,
  C6,
  Dx,
  E3,
  GBe,
  J,
  J$e,
  Jn,
  Jpt,
  Logger,
  Nn,
  Nx,
  Ox,
  Q4,
  Q9,
  S3,
  SceneGraph,
  T5t,
  VBe,
  Xpt,
  _3,
  _5,
  _x,
  a3,
  a7,
  cmt,
  d3,
  dpt,
  e3,
  emt,
  ept,
  f3,
  fZe,
  g5,
  h3,
  hx,
  j4,
  jS,
  mpt,
  n3,
  npt,
  o3,
  qpt,
  r3,
  rpt,
  s3,
  sVe,
  t3,
  tpt,
  v2,
  v3,
  w3,
  w6,
  x3,
  zi,
} from "../runtime.js";

var selectionManagerLogger = new Logger(`pencil-editor:selection-manager`);
var tS = (function (arg1) {
  arg1[(arg1.Auto = 0)] = `Auto`;
  arg1[(arg1.AtPosition = 1)] = `AtPosition`;
  arg1[(arg1.ReplaceSelection = 2)] = `ReplaceSelection`;
  return arg1;
})({});
var SelectionManager = class {
  get selectedNodes() {
    return this.sm.activePage.selectedNodes;
  }
  constructor(arg1, arg2) {
    this.localPointScratch = new C6(0, 0);
    this.clipboardSourceId = crypto.randomUUID();
    this.hoveredNode = null;
    this.dragStartNodeParents = new Map();
    this.componentReturn = void 0;
    this.sm = arg1;
    this.confirmNewImport = arg2;
  }
  setHoveredNode(arg1) {
    this.hoveredNode = arg1;
  }
  handleCopy(arg1) {
    arg1.clipboardData != null &&
      (this.copyToDataTransfer(arg1.clipboardData),
      arg1.clipboardData.types.length > 0 && arg1.preventDefault());
  }
  handleCut(arg1) {
    arg1.clipboardData != null &&
      (this.cutToDataTransfer(arg1.clipboardData),
      arg1.clipboardData.types.length > 0 && arg1.preventDefault());
  }
  copyToDataTransfer(arg1) {
    if (
      (arg1.clearData(),
      this.sm.stateManager.state.onCopy?.(arg1) === a7.Consumed || this.selectedNodes.size === 0)
    )
      return;
    let result = Array.from(this.selectedNodes),
      result2 = ept(result, this.sm, this.clipboardSourceId),
      value =
        (result.length === 1 ? `Node ID: ` : `Node IDs: `) + result.map((item) => item.path).join(`, `);
    if (
      (arg1.setData(`text/html`, tpt(result2, value)),
      arg1.setData(`text/plain`, value),
      hx === `Cursor`)
    ) {
      let uri = this.sm.documentManager.document.uri,
        text = `Use Pencil mcp tools.`;
      uri && (text += `Current file ${uri}.`);
      text += `Selected node ids: ${result.map((item) => item.id).join(`, `)}`;
      let value2 = uri ? zi(uri) : `Pencil`,
        value3 =
          result.length === 1 && result[0].properties.resolved.name
            ? `${result[0].properties.resolved.name}`
            : `${result.length} layer${result.length > 1 ? `s` : ``}`;
      arg1.setData(
        `application/x-lexical-editor`,
        JSON.stringify({
          nodes: [
            {
              detail: 0,
              format: 0,
              mode: `segmented`,
              style: ``,
              text,
              mentionName: `${value2} (${value3})`,
              type: `mention`,
              version: 1,
              typeaheadType: `file`,
              metadata: {
                iconClasses: [
                  `file-icon`,
                  `name-file-icon`,
                  `pen-ext-file-icon`,
                  `ext-file-icon`,
                  `pencil-lang-file-icon`,
                ],
              },
            },
            {
              detail: 0,
              format: 0,
              mode: `normal`,
              style: ``,
              text: ` `,
              type: `text`,
              version: 1,
            },
          ],
        }),
      );
    }
  }
  cutToDataTransfer(arg1) {
    arg1.clearData();
    this.sm.stateManager.state.onCut?.(arg1) !== a7.Consumed &&
      (this.copyToDataTransfer(arg1), this.removeSelectedNodes());
  }
  async decodeClipboardNodes(arg1, arg2, arg3) {
    if (arg1.types.includes(`text/html`)) {
      let result = npt(arg1.getData(`text/html`));
      if (result)
        return rpt(
          result,
          this.sm,
          arg3,
          arg2,
          this.clipboardSourceId,
          this.confirmNewImport,
          this.sm.resolveVariableConflicts,
        );
    }
    if (arg1.types.includes(`text/html`)) {
      let result = qpt(arg1.getData(`text/html`));
      if (result) {
        let items = [],
          result2 = Jpt(result, new Map());
        if (result2 != null)
          for (let number = 0; number < result2.pages.length; number++)
            for (let value of Xpt(result2, number))
              items.push(this.sm.scenegraph.deserializeNode(arg2, value, arg3));
        return {
          nodes: items,
          createdNodeToSourceNode: new Map(),
        };
      }
    }
    if (arg1.types.includes(`text/plain`)) {
      let data = arg1.getData(`text/plain`);
      if (data) {
        let result = new DOMParser().parseFromString(data, `image/svg+xml`),
          value = result.documentElement.tagName === `svg` && !result.querySelector(`parsererror`),
          value2 = null;
        if (
          ((value2 = value
            ? await T5t(this.sm.skiaRenderer.fontManager, `Frame`, data, void 0, (arg12) =>
                Q9(this.sm, arg12),
              )
            : {
                type: `text`,
                id: SceneGraph.createUniqueID(),
                x: 0,
                y: 0,
                content: data,
                fontSize: 12,
                fontFamily: `Inter`,
                fill: `#000000`,
              }),
          !value2)
        )
          return;
        let result2 = this.sm.fileManager.insertNodes(arg2, arg3, void 0, [value2]),
          items = [];
        for (let value3 of result2) value3.parent?.isPage && items.push(value3);
        return {
          nodes: items,
          createdNodeToSourceNode: new Map(),
        };
      }
    }
    if (arg1.files.length) {
      let items = [];
      for (let value of arg1.files) {
        let value2 = await emt(arg2, this.sm, arg3, value, null, void 0);
        value2 && items.push(...value2.nodes);
      }
      return {
        nodes: items,
        createdNodeToSourceNode: new Map(),
      };
    }
  }
  async handlePaste(arg1) {
    arg1.clipboardData != null &&
      (await this.pasteDataTransfer(
        arg1.clipboardData,
        {
          kind: 0,
        },
        this.sm.activePage,
      ));
  }
  async pasteDataTransfer(arg1, arg2, arg3) {
    let value;
    if (
      (arg2.kind === 1 &&
        (value = {
          x: arg2.x,
          y: arg2.y,
        }),
      (!this.sm.scenegraph.isReadonly && (await this.pasteBrowserImport(arg1, arg3, value))) ||
        (this.sm.activePage === arg3 &&
          this.sm.stateManager.state.onPaste &&
          (await this.sm.stateManager.state.onPaste(arg1)) === a7.Consumed))
    )
      return;
    let result = this.sm.scenegraph.beginUpdate();
    if (result) {
      if (arg1.types.includes(`text/html`))
        try {
          let result2 = dpt(arg1.getData(`text/html`));
          if (result2 != null) {
            let { fills = [], effects = [] } = mpt(result2, this.sm, result);
            for (let value2 of arg3.selectedNodes)
              (fills.length > 0 &&
                value2.supportsProperty(J.fills) &&
                result.update(value2, {
                  fills: [...(value2.properties.fills ?? []), ...fills],
                }),
                effects.length > 0 &&
                  result.update(value2, {
                    effects: [...(value2.properties.effects ?? []), ...effects],
                  }));
            this.sm.scenegraph.commitBlock(result, {
              undo: true,
            });
            return;
          }
        } catch (error) {
          selectionManagerLogger.error(`Error during property paste operation:`, error);
          _x.error(
            j4().formatMessage({
              id: `clipboard.toast.pasteFailed`,
              defaultMessage: `Failed to paste from clipboard.`,
            }),
          );
          v2(error);
          this.sm.scenegraph.rollbackBlock(result);
          return;
        }
      try {
        let value2 = await this.decodeClipboardNodes(arg1, result, arg3);
        if (arg3.destroyed) throw Error(`Page '${arg3.id}' was deleted while pasting.`);
        value2 && value2.nodes.length > 0
          ? (this.placePastedNodes(result, value2, arg2, arg3),
            this.sm.trackCreatedNodes(value2.nodes, `paste`))
          : this.sm.scenegraph.rollbackBlock(result);
      } catch (error) {
        selectionManagerLogger.error(`Error during paste operation:`, error);
        _x.error(
          j4().formatMessage({
            id: `clipboard.toast.pasteContentFailed`,
            defaultMessage: `Failed to paste content from clipboard.`,
          }),
        );
        v2(error);
        this.sm.scenegraph.rollbackBlock(result);
      }
    }
  }
  placePastedNodes(arg1, arg2, arg3, arg4) {
    switch (arg3.kind) {
      case 0:
        this._placePastedNodesAuto(arg1, arg2, arg4);
        break;
      case 1:
        this._placePastedNodesAtPosition(arg1, arg2, arg3.x, arg3.y, arg4);
        break;
      case 2:
        this._replaceSelectionWithPastedNodes(arg1, arg2, arg4);
        break;
      default:
        throw Error(`Unknown paste placement: ${arg3}`);
    }
  }
  async pasteBrowserImport(arg1, arg2, arg3) {
    return arg1.types.includes(`web application/vnd.pen.dev.browser-import+json`)
      ? (await this.importBrowserClipboardData(arg1.getData(Nn), arg2, arg3), true)
      : false;
  }
  async importBrowserClipboardData(arg1, arg2, arg3) {
    let value;
    try {
      value = Jn(arg1);
    } catch (error) {
      _x.error(
        error instanceof Error
          ? error.message
          : j4().formatMessage({
              id: `clipboard.toast.invalidBrowserImport`,
              defaultMessage: `Invalid browser import data.`,
            }),
      );
      return false;
    }
    try {
      let value2 = await cmt(this.sm, arg2, value, arg3);
      value2.warnings.length > 0
        ? _x.warning(
            j4().formatMessage(
              {
                id: `clipboard.toast.browserImportWarnings`,
                defaultMessage: `{count, plural, one {Imported browser selection with # warning.} other {Imported browser selection with # warnings.}}`,
              },
              {
                count: value2.warnings.length,
              },
            ),
            {
              description: value2.warnings[0],
            },
          )
        : _x.info(
            j4().formatMessage({
              id: `clipboard.toast.browserImported`,
              defaultMessage: `Imported browser selection.`,
            }),
          );
      this.sm.eventEmitter.emit(`browser-import-completed`);
      return true;
    } catch (error) {
      selectionManagerLogger.error(`Error during browser import paste:`, error);
      _x.error(
        j4().formatMessage({
          id: `clipboard.toast.browserImportPasteFailed`,
          defaultMessage: `Failed to paste browser import.`,
        }),
      );
      v2(error);
      return false;
    }
  }
  async copyToClipboard() {
    let value = new DataTransfer();
    this.copyToDataTransfer(value);
    await this.writeDataTransferToClipboard(value);
  }
  async cutToClipboard() {
    let value = new DataTransfer();
    this.cutToDataTransfer(value);
    await this.writeDataTransferToClipboard(value);
  }
  async writeDataTransferToClipboard(arg1) {
    let options = {};
    for (let value of arg1.types)
      (value === `text/html` || value === `text/plain`) &&
        (options[value] = new Blob([arg1.getData(value)], {
          type: value,
        }));
    if (Object.keys(options).length !== 0)
      try {
        await navigator.clipboard.write([new ClipboardItem(options)]);
      } catch (error) {
        selectionManagerLogger.error(`Failed to write to clipboard:`, error);
        _x.error(
          j4().formatMessage({
            id: `clipboard.toast.copyFailed`,
            defaultMessage: `Failed to copy to clipboard.`,
          }),
        );
      }
  }
  async pasteFromClipboard(arg1) {
    let activePage = this.sm.activePage,
      value;
    try {
      value = await navigator.clipboard.read();
    } catch (error) {
      selectionManagerLogger.error(`Failed to read clipboard:`, error);
      _x.error(
        j4().formatMessage({
          id: `clipboard.toast.readFailed`,
          defaultMessage: `Failed to read clipboard.`,
        }),
      );
      return;
    }
    let value2 = new DataTransfer();
    for (let value3 of value)
      for (let value4 of value3.types) {
        let value5 = await value3.getType(value4);
        value4.startsWith(`image/`)
          ? value2.items.add(
              new File([value5], `clipboard`, {
                type: value4,
              }),
            )
          : value2.setData(value4, await value5.text());
      }
    await this.pasteDataTransfer(value2, arg1, activePage);
  }
  _placePastedNodesAuto(arg1, arg2, arg3) {
    let value = this.sm.activePage === arg3,
      result = this.sm.cameraBoundsOf(arg3),
      value2 = value ? this.sm.camera.centerX : result.centerX,
      value3 = value ? this.sm.camera.centerY : result.centerY,
      result2 = g5.calculateCombinedBoundsFromArray(arg2.nodes);
    if (result2) {
      let value4 = new Set(arg2.createdNodeToSourceNode.values()),
        value5 = false;
      for (let value8 of value4)
        if (result.intersects(value8.getWorldBounds())) {
          value5 = true;
          break;
        }
      let value6 = new Set();
      for (let value8 of arg3.selectedNodes)
        if (!value4.has(value8) && result.intersects(value8.getWorldBounds())) {
          for (let value9 = value8; value9 && !value9.isPage; value9 = value9.parent)
            if (value9.canAcceptChildren(arg2.nodes)) {
              value6.add(value9);
              break;
            }
        }
      let value7 = new Set(),
        items = [];
      for (let value8 of arg2.nodes) {
        let result3 = arg2.createdNodeToSourceNode.get(value8),
          result4 = value8.getWorldMatrix().clone();
        if (value6.size) {
          let number = 0;
          for (let value9 of value6) {
            number++ > 0 && (value8 = this.sm.scenegraph.components.copyNode(value8, value9));
            let result5 = result4.clone();
            if (!result3 || !value9.children.includes(result3)) {
              let worldBounds = value9.getWorldBounds(),
                value10 = worldBounds.centerX - result2.centerX,
                value11 = worldBounds.centerY - result2.centerY;
              result5.translate(value10, value11);
            }
            arg1.changeParent(value8, value9);
            value8.setWorldTransform(arg1, result5);
            value7.add(value8);
          }
        } else if (result3 && result3.page === arg3 && value5) {
          let parent = result3.parent;
          for (; !parent.canAcceptChildren(arg2.nodes); ) parent = parent.parent;
          arg1.changeParent(value8, parent);
          value8.setWorldTransform(arg1, result4);
          value7.add(value8);
          parent.isPage && items.push(value8);
        } else (value7.add(value8), items.push(value8), arg1.changeParent(value8, arg3));
      }
      if (items.length) {
        let result3 = g5.calculateCombinedBoundsFromArray(items);
        if (result3 && (value4.size === 0 || !result.intersects(result3))) {
          let value8 = value2 - result3.centerX,
            value9 = value3 - result3.centerY;
          for (let value11 of items) {
            let result5 = value11.getWorldMatrix().clone();
            result5.translate(value8, value9);
            value11.setWorldTransform(arg1, result5);
          }
          result3.centerX = value2;
          result3.centerY = value3;
          let result4 = value7.union(value4),
            value10 = arg3;
          for (
            let result5 = this.sm.selectionManager.findFrameForPosition(
              result3.centerX,
              result3.centerY,
              arg3,
              result4,
            );
            result5 && !result5.isPage;
            result5 = result5.parent
          )
            if (
              result5.type === `frame` &&
              !result5.hasLayout() &&
              result5.canAcceptChildren() &&
              result5.getWorldBounds().includes(result3)
            ) {
              value10 = result5;
              break;
            }
          for (let value11 of items) {
            let result5 = value11.getWorldMatrix().clone();
            arg1.changeParent(value11, value10);
            value11.setWorldTransform(arg1, result5);
          }
        }
      }
      if (value) {
        let result3 = g5.calculateCombinedBoundsNew(value7);
        result3 &&
          this.sm.camera.ensureVisible(result3, {
            animate: true,
          });
        this.setSelection(value7);
      }
      this.sm.scenegraph.commitBlock(arg1, {
        undo: true,
      });
    }
  }
  _placePastedNodesAtPosition(arg1, arg2, arg3, arg4, arg5) {
    let result = g5.calculateCombinedBoundsFromArray(arg2.nodes);
    if (!result) return;
    let value = new Set(arg2.nodes),
      value2 = arg5;
    for (
      let result2 = this.findFrameForPosition(arg3, arg4, arg5, value);
      result2 && !result2.isPage;
      result2 = result2.parent
    )
      if (result2.canAcceptChildren(arg2.nodes)) {
        value2 = result2;
        break;
      }
    let value3 = arg3 - result.x,
      value4 = arg4 - result.y,
      value5 = new Set();
    for (let value6 of arg2.nodes) {
      let result2 = value6.getWorldMatrix().clone();
      result2.translate(value3, value4);
      arg1.changeParent(value6, value2);
      value6.setWorldTransform(arg1, result2);
      value5.add(value6);
    }
    this.sm.activePage === arg5 && this.setSelection(value5);
    this.sm.scenegraph.commitBlock(arg1, {
      undo: true,
    });
  }
  _replaceSelectionWithPastedNodes(arg1, arg2, arg3) {
    let items = [];
    for (let value2 of arg3.selectedNodes)
      value2.isUnique &&
        value2.parent &&
        !this.isInTheSelectionTree(value2.parent) &&
        value2.parent.canAcceptChildren(arg2.nodes) &&
        items.push(value2);
    let result = g5.calculateCombinedBoundsFromArray(arg2.nodes);
    if (items.length === 0 || !result) {
      this.sm.scenegraph.rollbackBlock(arg1);
      return;
    }
    let value = new Set();
    for (let value2 of arg2.nodes) {
      let result2 = value2.getWorldMatrix().clone();
      for (let number = 0; number < items.length; number++) {
        let value3 = items[number],
          parent = value3.parent;
        number > 0 && (value2 = this.sm.scenegraph.components.copyNode(value2, parent));
        let worldBounds = value3.getWorldBounds(),
          result3 = result2.clone();
        result3.translate(worldBounds.minX - result.minX, worldBounds.minY - result.minY);
        arg1.changeParent(value2, parent, parent.childIndex(value3));
        arg1.update(value2, {
          layoutPosition: value3.properties.layoutPosition,
        });
        value2.setWorldTransform(arg1, result3);
        value.add(value2);
      }
    }
    for (let value2 of items) arg1.deleteNode(value2);
    this.sm.activePage === arg3 && this.setSelection(value);
    this.sm.scenegraph.commitBlock(arg1, {
      undo: true,
    });
  }
  isInTheSelectionTree(arg1) {
    let selectedNodes = arg1.page?.selectedNodes;
    if (selectedNodes == null) return false;
    for (let value = arg1; value && !value.isPage; value = value.parent)
      if (selectedNodes.has(value)) return true;
    return false;
  }
  getSingleSelectedNode() {
    if (this.selectedNodes.size === 1) {
      let [value] = this.selectedNodes;
      return value;
    }
  }
  goToComponent(arg1, arg2) {
    this.sm.showPageOf(arg2);
    this.componentReturn = {
      componentPath: arg2.path,
      instancePath: arg1.path,
      cachedInstance: arg1,
    };
    this.setSelection(new Set([arg2]));
  }
  getReturnInstance() {
    let componentReturn = this.componentReturn;
    if (!componentReturn) return;
    let singleSelectedNode = this.getSingleSelectedNode();
    if (!singleSelectedNode || singleSelectedNode.path !== componentReturn.componentPath) return;
    if (componentReturn.cachedInstance && !componentReturn.cachedInstance.destroyed)
      return componentReturn.cachedInstance;
    let nodeByPath = this.sm.scenegraph.getNodeByPath(componentReturn.instancePath);
    componentReturn.cachedInstance = nodeByPath;
    nodeByPath || (this.componentReturn = void 0);
    return nodeByPath;
  }
  returnToInstance() {
    let returnInstance = this.getReturnInstance();
    returnInstance &&
      ((this.componentReturn = void 0),
      this.sm.showPageOf(returnInstance),
      this.setSelection(new Set([returnInstance])));
    return returnInstance;
  }
  dismissReturnToInstance() {
    this.componentReturn = void 0;
    this.sm.actions.invalidate();
    this.sm.requestFrame();
  }
  subscribeSelectionChange(arg1) {
    this.sm.eventEmitter.on(`selectionChange`, arg1);
  }
  unsubscribeSelectionChange(arg1) {
    this.sm.eventEmitter.off(`selectionChange`, arg1);
  }
  notifySelectionChange() {
    this.onSelectionChange?.(this.selectedNodes);
    this.sm.eventEmitter.emit(`selectionChange`, this.selectedNodes);
  }
  selectNode(arg1, value = false, value2 = false) {
    if (arg1.destroyed || arg1.isPage || !this.sm.isOnActivePage(arg1)) return;
    selectionManagerLogger.debug(`selectNode`, arg1.path, arg1.properties.resolved.name, value, value2);
    let result = this.selectedNodes.has(arg1),
      value3 = false;
    value2
      ? (this.selectedNodes.size === 1 && this.selectedNodes.has(arg1)) ||
        (this.clearSelection(false), this.selectedNodes.add(arg1), (value3 = true))
      : value
        ? result
          ? (this.selectedNodes.delete(arg1), (value3 = true))
          : (this.selectedNodes.add(arg1), (value3 = true))
        : (!result || this.selectedNodes.size > 1) &&
          (this.clearSelection(false), this.selectedNodes.add(arg1), (value3 = true));
    value3 && this.notifySelectionChange();
  }
  deselectNode(arg1, value = true) {
    this.selectedNodes.delete(arg1) && value && this.notifySelectionChange();
  }
  clearSelection(value = true) {
    this.selectedNodes.size !== 0 &&
      (this.selectedNodes.clear(), this.sm.guidesGraph.clear(), value && this.notifySelectionChange());
  }
  removeSelectedNodes() {
    if (this.selectedNodes.size > 0) {
      let result = this.sm.scenegraph.beginUpdate();
      if (!result) return;
      for (let value of this.selectedNodes.values())
        value.isUnique
          ? this.sm.scenegraph.components.deleteRestoringClone(result, value)
          : result.update(value, {
              enabled: false,
            });
      this.sm.scenegraph.commitBlock(result, {
        undo: true,
      });
      this.selectedNodes.clear();
      this.sm.guidesGraph.clear();
      this.notifySelectionChange();
    }
  }
  setSelection(arg1) {
    let activePage = this.sm.activePage,
      value = false;
    for (let value2 of this.selectedNodes)
      arg1.has(value2) || (this.selectedNodes.delete(value2), (value = true));
    for (let value2 of arg1)
      value2.page === activePage &&
        !value2.isPage &&
        !this.selectedNodes.has(value2) &&
        (this.selectedNodes.add(value2), (value = true));
    value && this.notifySelectionChange();
  }
  getWorldspaceBounds() {
    return this.selectedNodes.size === 0 ? null : g5.calculateCombinedBoundsNew(this.selectedNodes);
  }
  getAllowedNestedSearch() {
    let value = new Set();
    for (let value2 of this.selectedNodes) {
      value2.type === `frame` && !value2.hasParent() && value.add(value2);
      for (
        let parent = value2.parent;
        parent && !parent.isPage && !value.has(parent);
        parent = parent.parent
      )
        value.add(parent);
    }
    return value;
  }
  selectForContextMenu(arg1, arg2) {
    if (this.sm.stateManager.state.contextMenuItems != null) return;
    let result = this.findNodeAtPosition(arg1, arg2, false, this.getAllowedNestedSearch(), null, {
      selectBackground: true,
      includeFrameTitle: true,
    });
    if (result == null) {
      let result2 = this.sm.camera.toWorld(arg1, arg2);
      this.sm.resizeHandles.selectionContainsPoint(result2.x, result2.y) || this.clearSelection();
    } else this.isInTheSelectionTree(result) || this.selectNode(result);
  }
  findNodeAtPosition(arg1, arg2, value = false, value2 = void 0, value3 = null, arg6) {
    let result = this.sm.camera.toWorld(arg1, arg2);
    return this.findNodeAtWorldPosition(result.x, result.y, value, value2, value3, arg6);
  }
  findNodeAtWorldPosition(arg1, arg2, value = false, value2 = void 0, value3 = null, arg6) {
    if ((this.sm.scenegraph.updateLayout(), arg6?.includeFrameTitle)) {
      let value4 = this.sm.guidesGraph.frameNamesManager?.handlePointerMove(arg1, arg2);
      if (value4) return value4.node;
    }
    value3 ??= this.sm.activePage;
    const candidates = ownEngineEnabled() ? ownScene.pick(value3, arg1, arg2) : value3.children;
    for (let value4 = candidates.length - 1; value4 >= 0; value4--) {
      let result = candidates[value4].pointerHitTest(value, value2, arg1, arg2, arg6);
      if (result) return result;
    }
    return null;
  }
  hasSelectedChildren(arg1) {
    for (let value of arg1.children) if (this.selectedNodes.has(value)) return true;
    return false;
  }
  findFrameForPosition(arg1, arg2, arg3, arg4) {
    arg3 ??= this.sm.activePage;
    const candidates = ownEngineEnabled() ? ownScene.pick(arg3, arg1, arg2) : arg3.children;
    for (let value = candidates.length - 1; value >= 0; value--) {
      let value2 = candidates[value];
      if (
        (value2.type === `frame` || value2.type === `group`) &&
        value2.properties.resolved.enabled &&
        !arg4?.has(value2) &&
        value2.containsPointInBoundingBox(arg1, arg2, this.localPointScratch)
      ) {
        let result = this.findFrameForPosition(arg1, arg2, value2, arg4);
        if (result?.canAcceptChildren()) return result;
        if (value2.type === `frame` && value2.canAcceptChildren()) return value2;
      }
    }
    return null;
  }
  duplicateSelectedNodes() {
    let result = this.sm.scenegraph.beginUpdate();
    if (!result) return;
    let value = new Set();
    for (let value2 of this.selectedNodes) {
      if (!value2.parent) continue;
      let parent = value2.parent;
      for (; parent && !parent.canAcceptChildren(); ) parent = parent.parent;
      parent ||= this.sm.activePage;
      let result3 = this.sm.scenegraph.components.copyNode(value2, parent);
      if (
        (parent !== value2.parent && result3.setWorldTransform(result, value2.getWorldMatrix()),
        this.selectedNodes.size === 1 && value2.type === `frame` && value2.parent.isPage)
      ) {
        let parentSpaceBounds = value2.getParentSpaceBounds(),
          { x, y } = this.sm.scenegraph.findEmptySpaceOnCanvas(
            value2,
            parentSpaceBounds.width,
            parentSpaceBounds.height,
            40,
            `right`,
          );
        result.update(result3, result3.layoutPositionToLocalPosition(x, y));
      }
      result.addNode(
        result3,
        parent,
        parent === value2.parent ? value2.parent.childIndex(value2) + 1 : void 0,
      );
      value.add(result3);
    }
    this.sm.scenegraph.commitBlock(result, {
      undo: true,
    });
    this.sm.trackCreatedNodes(result.topLevelAddedNodes(), `duplicate`);
    this.sm.scenegraph.updateLayout();
    let result2 = g5.calculateCombinedBoundsFromArray(Array.from(value));
    result2 &&
      this.sm.camera.ensureVisible(result2, {
        animate: true,
      });
    this.setSelection(value);
  }
};
var nS = (function (arg1) {
  arg1[(arg1.In = 1)] = `In`;
  arg1[(arg1.Out = 2)] = `Out`;
  return arg1;
})({});
var rS = [1, 2];
function iS(arg1) {
  return arg1 === 1 ? 2 : 1;
}

function aS(arg1, arg2) {
  return arg2 === 1 ? arg1.in : arg1.out;
}

function oS(arg1, arg2, arg3) {
  arg2 === 1
    ? (arg1.in = {
        x: arg3.x,
        y: arg3.y,
      })
    : (arg1.out = {
        x: arg3.x,
        y: arg3.y,
      });
}

function sS(arg1, arg2) {
  arg2 === 1 ? (arg1.in = void 0) : (arg1.out = void 0);
}

function cS(arg1, arg2, arg3) {
  oS(arg1, arg2, {
    x: arg1.x * 2 - arg3.x,
    y: arg1.y * 2 - arg3.y,
  });
}

var pmt = 0.02;
var mmt = 0.05;
var hmt = 1e-6;
function gmt(arg1) {
  if (arg1.in == null || arg1.out == null) return;
  let result = n3(arg1.in, arg1),
    result2 = n3(arg1.out, arg1),
    result3 = t3(result),
    result4 = t3(result2);
  if (!(result3 < hmt || result4 < hmt))
    return {
      a: result,
      b: result2,
      aLength: result3,
      bLength: result4,
    };
}

function _mt(arg1) {
  let result = gmt(arg1);
  if (result == null) return false;
  let { a, b: b4, aLength, bLength } = result,
    value = v3(a.x, a.y, b4.x, b4.y) / (aLength * bLength),
    value2 = _3(a.x, a.y, b4.x, b4.y) / (aLength * bLength);
  return Math.abs(value) < mmt && value2 < 0;
}

function lS(arg1) {
  let result = gmt(arg1);
  if (result == null) return false;
  let { a, b: b4, aLength, bLength } = result,
    value = pmt * Math.max(aLength, bLength);
  return Math.abs(a.x + b4.x) < value && Math.abs(a.y + b4.y) < value;
}

function vmt(arg1) {
  arg1.anchors.reverse();
  for (let value of arg1.anchors) {
    let value2 = value.in;
    value.in = value.out;
    value.out = value2;
  }
}

function uS(arg1) {
  return {
    x: arg1.x,
    y: arg1.y,
    in:
      arg1.in == null
        ? void 0
        : {
            x: arg1.in.x,
            y: arg1.in.y,
          },
    out:
      arg1.out == null
        ? void 0
        : {
            x: arg1.out.x,
            y: arg1.out.y,
          },
  };
}

function dS(arg1, arg2) {
  return arg1.anchors[arg2 === 1 ? 0 : arg1.anchors.length - 1];
}

function ymt(arg1, arg2, arg3) {
  arg2 === 1 ? arg1.anchors.unshift(arg3) : arg1.anchors.push(arg3);
}

function bmt(arg1, arg2) {
  arg2 === 1 ? arg1.anchors.shift() : arg1.anchors.pop();
}

function xmt(arg1, arg2, arg3) {
  let value = new Ox();
  for (let value2 of arg1)
    for (value.reset(value2); value.valid; value.next()) {
      let from = value.from,
        to2 = value.to;
      if ((from === arg2 && to2 === arg3) || (from === arg3 && to2 === arg2)) return true;
    }
  return false;
}

function fS(arg1, arg2) {
  for (let value of arg1)
    if (!value.closed) {
      if (value.anchors[value.anchors.length - 1] === arg2)
        return {
          contour: value,
          end: 2,
        };
      if (value.anchors[0] === arg2)
        return {
          contour: value,
          end: 1,
        };
    }
}

function Smt(arg1, arg2, arg3) {
  let value = arg1[arg2],
    anchors = value.anchors;
  if (!value.closed && (arg3 <= 0 || arg3 >= anchors.length - 1)) return false;
  let value2 = anchors[arg3],
    options = {
      x: value2.x,
      y: value2.y,
      in: value2.in,
    },
    options2 = {
      x: value2.x,
      y: value2.y,
      out: value2.out,
    };
  if (value.closed)
    ((value.anchors = [options2, ...anchors.slice(arg3 + 1), ...anchors.slice(0, arg3), options]),
      (value.closed = false));
  else {
    let items = [...anchors.slice(0, arg3), options],
      items2 = [options2, ...anchors.slice(arg3 + 1)];
    arg1.splice(
      arg2,
      1,
      {
        anchors: items,
        closed: false,
      },
      {
        anchors: items2,
        closed: false,
      },
    );
  }
  return true;
}

function Cmt(arg1, arg2, arg3) {
  let anchors = arg1.anchors,
    value = new Ox(),
    value2 = -1;
  for (value.reset(arg1); value.valid; value.next())
    if (arg2.has(value.from)) {
      value2 = value.index;
      break;
    }
  if (value2 < 0) return (arg3.push(arg1), false);
  let value3 = arg1.closed ? value2 + 1 : 0,
    result = fZe(arg1),
    items = [];
  for (let number = 0; number < anchors.length; number++) {
    let value4 = (value3 + number) % anchors.length,
      value5 = anchors[value4];
    items.push(value5);
    value4 < result &&
      arg2.has(value5) &&
      ((value5.out = void 0),
      (anchors[(value4 + 1) % anchors.length].in = void 0),
      items.length >= 2 &&
        arg3.push({
          anchors: items,
          closed: false,
        }),
      (items = []));
  }
  items.length >= 2 &&
    arg3.push({
      anchors: items,
      closed: false,
    });
  return true;
}

function pS(arg1) {
  return !!(
    arg1.anchors.length >= 2 ||
    (arg1.closed && arg1.anchors.length === 1 && Dx(arg1.anchors[0], arg1.anchors[0]))
  );
}

function wmt(arg1) {
  for (let value of arg1) if (pS(value)) return true;
  return false;
}

function Tmt(arg1, arg2, arg3, arg4, arg5, arg6) {
  arg3 === 1 && vmt(arg2);
  arg5 === 2 && vmt(arg4);
  let value = arg4.anchors[0];
  arg6 && ((value.in = arg2.anchors[arg2.anchors.length - 1].in), arg2.anchors.pop());
  for (let value2 of arg4.anchors) arg2.anchors.push(value2);
  let result = arg1.indexOf(arg4);
  result >= 0 && arg1.splice(result, 1);
  return value;
}

function Emt(arg1, arg2) {
  let anchors = arg1.anchors,
    value = anchors.length,
    value2;
  arg2 > 0 ? (value2 = anchors[arg2 - 1]) : arg1.closed && value > 1 && (value2 = anchors[value - 1]);
  let value3;
  arg2 < value - 1 ? (value3 = anchors[arg2 + 1]) : arg1.closed && value > 1 && (value3 = anchors[0]);
  return {
    previous: value2,
    next: value3,
  };
}

function Dmt(arg1, arg2) {
  let items = [],
    value = new Map();
  for (let value2 of arg1) {
    let anchors = value2.anchors,
      value3 = anchors.length,
      number = 0;
    if (value2.closed) {
      for (; number < value3 && arg2.has(anchors[number]); ) number++;
      if (number === value3) {
        if (pS(value2)) {
          let items2 = [];
          for (let value4 of anchors) {
            let result = uS(value4);
            value.set(value4, result);
            items2.push(result);
          }
          items.push({
            anchors: items2,
            closed: true,
          });
        }
        continue;
      }
    }
    let number2 = 0;
    for (let number3 = 0; number3 <= value3; number3++) {
      if (number3 < value3 && arg2.has(anchors[(number + number3) % value3])) {
        number2++;
        continue;
      }
      if (number2 === 0) continue;
      let value4 = (number + number3 - number2) % value3;
      if (number2 === 1) {
        let { previous, next } = Emt(value2, value4),
          items2 = [];
        previous != null && items2.push(uS(previous));
        let result = uS(anchors[value4]);
        items2.push(result);
        next != null && items2.push(uS(next));
        items2.length >= 2 &&
          (value.set(anchors[value4], result),
          items.push({
            anchors: items2,
            closed: false,
          }));
      } else {
        let items2 = [];
        for (let number4 = 0; number4 < number2; number4++) {
          let value5 = anchors[(value4 + number4) % value3],
            result = uS(value5);
          value.set(value5, result);
          items2.push(result);
        }
        items.push({
          anchors: items2,
          closed: false,
        });
      }
      number2 = 0;
    }
  }
  return {
    contours: items,
    clones: value,
  };
}

function mS(arg1, arg2, arg3) {
  arg1.x += arg2;
  arg1.y += arg3;
  arg1.in != null && ((arg1.in.x += arg2), (arg1.in.y += arg3));
  arg1.out != null && ((arg1.out.x += arg2), (arg1.out.y += arg3));
}

function Omt(arg1, arg2) {
  let result = arg2.apply(arg1);
  arg1.in != null && (arg1.in = arg2.apply(arg1.in));
  arg1.out != null && (arg1.out = arg2.apply(arg1.out));
  arg1.x = result.x;
  arg1.y = result.y;
}

function kmt(arg1) {
  let items = [1 / 0, -1 / 0],
    items2 = [1 / 0, -1 / 0],
    value = new Ox();
  for (let value2 of arg1) {
    for (let value3 of value2.anchors)
      ((items[0] = Math.min(items[0], value3.x)),
        (items[1] = Math.max(items[1], value3.x)),
        (items2[0] = Math.min(items2[0], value3.y)),
        (items2[1] = Math.max(items2[1], value3.y)));
    for (value.reset(value2); value.valid; value.next()) {
      let from = value.from,
        to2 = value.to;
      if (Dx(from, to2)) {
        let value3 = from.out ?? from,
          value4 = to2.in ?? to2;
        E3(from.x, value3.x, value4.x, to2.x, items);
        E3(from.y, value3.y, value4.y, to2.y, items2);
      }
    }
  }
  if (Number.isFinite(items[0])) return new Q4(items[0], items2[0], items[1], items2[1]);
}

var Amt = {
  p0: {
    x: 0,
    y: 0,
  },
  p1: {
    x: 0,
    y: 0,
  },
  p2: {
    x: 0,
    y: 0,
  },
  p3: {
    x: 0,
    y: 0,
  },
};
function jmt(arg1, arg2, arg3, arg4) {
  let result = hS(arg2, arg3, arg4, Amt);
  Dx(arg3, arg4)
    ? arg1.cubicTo(result.p1.x, result.p1.y, result.p2.x, result.p2.y, result.p3.x, result.p3.y)
    : arg1.lineTo(result.p3.x, result.p3.y);
}

function hS(arg1, arg2, arg3, arg4) {
  arg4 ??= {
    p0: {
      x: 0,
      y: 0,
    },
    p1: {
      x: 0,
      y: 0,
    },
    p2: {
      x: 0,
      y: 0,
    },
    p3: {
      x: 0,
      y: 0,
    },
  };
  arg1.apply(arg2, arg4.p0);
  arg1.apply(arg3, arg4.p3);
  Dx(arg2, arg3)
    ? (arg1.apply(arg2.out ?? arg2, arg4.p1), arg1.apply(arg3.in ?? arg3, arg4.p2))
    : ((arg4.p1.x = arg4.p0.x),
      (arg4.p1.y = arg4.p0.y),
      (arg4.p2.x = arg4.p3.x),
      (arg4.p2.y = arg4.p3.y));
  return arg4;
}

function Mmt(arg1, arg2, arg3, arg4) {
  let result = hS(arg1, arg2, arg3),
    items = [Math.min(result.p0.x, result.p3.x), Math.max(result.p0.x, result.p3.x)],
    items2 = [Math.min(result.p0.y, result.p3.y), Math.max(result.p0.y, result.p3.y)];
  Dx(arg2, arg3) &&
    (E3(result.p0.x, result.p1.x, result.p2.x, result.p3.x, items),
    E3(result.p0.y, result.p1.y, result.p2.y, result.p3.y, items2));
  return (
    items[0] >= arg4.minX && items[1] <= arg4.maxX && items2[0] >= arg4.minY && items2[1] <= arg4.maxY
  );
}

var Nmt = 0.001;
var Pmt = 1e-4;
var Fmt = 20;
function Imt(arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10, arg11) {
  let result = Math.min(arg4, arg6, arg8, arg10),
    result2 = Math.max(arg4, arg6, arg8, arg10),
    result3 = Math.min(arg5, arg7, arg9, arg11),
    result4 = Math.max(arg5, arg7, arg9, arg11);
  if (result2 < arg1.minX || result > arg1.maxX || result4 < arg1.minY || result3 > arg1.maxY)
    return false;
  if (result >= arg1.minX && result2 <= arg1.maxX && result3 >= arg1.minY && result4 <= arg1.maxY)
    return true;
  let value = arg10 - arg4,
    value2 = arg11 - arg5,
    result5 = Math.abs(v3(arg6 - arg4, arg7 - arg5, value, value2)),
    result6 = Math.abs(v3(arg8 - arg4, arg9 - arg5, value, value2));
  if (
    arg3 === 0 ||
    (result5 + result6) * (result5 + result6) <= arg2 * arg2 * (value * value + value2 * value2)
  )
    return arg1.intersectsLineSegment(
      {
        x: arg4,
        y: arg5,
      },
      {
        x: arg10,
        y: arg11,
      },
    );
  let value3 = (arg4 + arg6) / 2,
    value4 = (arg5 + arg7) / 2,
    value5 = (arg6 + arg8) / 2,
    value6 = (arg7 + arg9) / 2,
    value7 = (arg8 + arg10) / 2,
    value8 = (arg9 + arg11) / 2,
    value9 = (value3 + value5) / 2,
    value10 = (value4 + value6) / 2,
    value11 = (value5 + value7) / 2,
    value12 = (value6 + value8) / 2,
    value13 = (value9 + value11) / 2,
    value14 = (value10 + value12) / 2;
  return !!(
    Imt(arg1, arg2, arg3 - 1, arg4, arg5, value3, value4, value9, value10, value13, value14) ||
    Imt(arg1, arg2, arg3 - 1, value13, value14, value11, value12, value7, value8, arg10, arg11)
  );
}

function Lmt(arg1, arg2, arg3, arg4) {
  let result = hS(arg1, arg2, arg3);
  return Dx(arg2, arg3)
    ? Imt(
        arg4,
        Math.max(Pmt, (arg4.width + arg4.height) * Nmt),
        Fmt,
        result.p0.x,
        result.p0.y,
        result.p1.x,
        result.p1.y,
        result.p2.x,
        result.p2.y,
        result.p3.x,
        result.p3.y,
      )
    : arg4.intersectsLineSegment(result.p0, result.p3);
}

function Rmt(arg1, arg2, arg3) {
  if (!Dx(arg1, arg2))
    return {
      x: h3(arg1.x, arg2.x, arg3),
      y: h3(arg1.y, arg2.y, arg3),
    };
  let value = arg1.out ?? arg1,
    value2 = arg2.in ?? arg2,
    value3 = arg1.x + (value.x - arg1.x) * arg3,
    value4 = arg1.y + (value.y - arg1.y) * arg3,
    value5 = value.x + (value2.x - value.x) * arg3,
    value6 = value.y + (value2.y - value.y) * arg3,
    value7 = value2.x + (arg2.x - value2.x) * arg3,
    value8 = value2.y + (arg2.y - value2.y) * arg3,
    value9 = value3 + (value5 - value3) * arg3,
    value10 = value4 + (value6 - value4) * arg3,
    value11 = value5 + (value7 - value5) * arg3,
    value12 = value6 + (value8 - value6) * arg3,
    value13 = value9 + (value11 - value9) * arg3,
    value14 = value10 + (value12 - value10) * arg3;
  arg1.out =
    value === arg1
      ? void 0
      : {
          x: value3,
          y: value4,
        };
  arg2.in =
    value2 === arg2
      ? void 0
      : {
          x: value7,
          y: value8,
        };
  return {
    x: value13,
    y: value14,
    in: {
      x: value9,
      y: value10,
    },
    out: {
      x: value11,
      y: value12,
    },
  };
}

function gS(arg1, arg2, arg3) {
  if (!Dx(arg1, arg2))
    return {
      x: h3(arg1.x, arg2.x, arg3),
      y: h3(arg1.y, arg2.y, arg3),
    };
  let value = arg1.out ?? arg1,
    value2 = arg2.in ?? arg2;
  return {
    x: w3(arg1.x, value.x, value2.x, arg2.x, arg3),
    y: w3(arg1.y, value.y, value2.y, arg2.y, arg3),
  };
}

var _S = (function (arg1) {
  arg1[(arg1.SelectionBoxHandle = 0)] = `SelectionBoxHandle`;
  arg1[(arg1.SelectionBoxInterior = 1)] = `SelectionBoxInterior`;
  arg1[(arg1.Anchor = 2)] = `Anchor`;
  arg1[(arg1.Handle = 3)] = `Handle`;
  arg1[(arg1.Segment = 4)] = `Segment`;
  arg1[(arg1.SegmentMidpoint = 5)] = `SegmentMidpoint`;
  arg1[(arg1.ViewBoxEdge = 6)] = `ViewBoxEdge`;
  return arg1;
})({});
var zmt = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.creationBlock = void 0;
    this.writingNode = false;
    this.cachedMatrix = new w6();
    this.cachedWorldMatrix = new w6();
    this.cachedWidth = NaN;
    this.cachedHeight = NaN;
    this.cachedViewBox = new Q4();
    this.manager = arg1;
    this.node = arg2;
    this.contours = arg3;
    this.creationBlock = arg4;
    this.viewBox = this.computeViewBox();
  }
  computeViewBox() {
    return this.node.geometryViewBox();
  }
  get hasExplicitViewBox() {
    return this.node.properties.resolved.pathViewBox != null;
  }
  setViewBoxExplicit(arg1, arg2) {
    this.hasExplicitViewBox !== arg2 &&
      (arg2
        ? (this.ensurePathNode(arg1),
          this.updateNode(arg1, {
            pathViewBox: [this.viewBox.minX, this.viewBox.minY, this.viewBox.width, this.viewBox.height],
          }))
        : (this.updateNode(arg1, {
            pathViewBox: void 0,
          }),
          this.write(arg1)));
  }
  resizeViewBox(arg1, arg2, arg3, arg4) {
    this.viewBox = arg2;
    this.ensurePathNode(arg1);
    let result = arg3.apply({
        x: arg2.minX,
        y: arg2.minY,
      }),
      result2 = this.node.worldToParent(result.x, result.y);
    this.updateNode(arg1, {
      pathViewBox: [arg2.minX, arg2.minY, arg2.width, arg2.height],
      x: result2.x,
      y: result2.y,
      width: arg2.width * arg4.x,
      height: arg2.height * arg4.y,
    });
  }
  get fillRule() {
    return this.node.properties.resolved.fillRule ?? `nonzero`;
  }
  setFillRule(arg1, arg2) {
    this.fillRule !== arg2 &&
      (this.ensurePathNode(arg1),
      this.updateNode(arg1, {
        fillRule: arg2,
      }));
  }
  isGeometryProperty(arg1) {
    return arg1 === `pathData` || arg1 === `pathViewBox`
      ? true
      : this.node.type === `path`
        ? false
        : arg1 === `width` ||
          arg1 === `height` ||
          arg1 === `cornerRadius` ||
          arg1 === `polygonCount` ||
          arg1 === `ellipseInnerRadius` ||
          arg1 === `ellipseStartAngle` ||
          arg1 === `ellipseSweep`;
  }
  viewBoxScale() {
    return {
      x: s3(this.node.properties.resolved.width, this.viewBox.width),
      y: s3(this.node.properties.resolved.height, this.viewBox.height),
    };
  }
  geometryToWorld() {
    let worldMatrix = this.node.getWorldMatrix(),
      width = this.node.properties.resolved.width,
      height = this.node.properties.resolved.height;
    return this.cachedWidth === width &&
      this.cachedHeight === height &&
      this.cachedViewBox.equals(this.viewBox) &&
      this.cachedWorldMatrix.equals(worldMatrix)
      ? this.cachedMatrix
      : ((this.cachedWidth = width),
        (this.cachedHeight = height),
        this.cachedViewBox.copyFrom(this.viewBox),
        this.cachedWorldMatrix.copyFrom(worldMatrix),
        this.node.geometryToWorldMatrix(this.viewBox, this.cachedMatrix));
  }
  hasAnchor(arg1) {
    for (let value of this.contours) for (let value2 of value.anchors) if (value2 === arg1) return true;
    return false;
  }
  hitAnchor(arg1, arg2) {
    let result = this.geometryToWorld(),
      options = {
        x: 0,
        y: 0,
      };
    for (let number = 0; number < this.contours.length; number++) {
      let anchors = this.contours[number].anchors;
      for (let number2 = 0; number2 < anchors.length; number2++) {
        result.apply(anchors[number2], options);
        let result2 = e3(arg1, options);
        result2 <= arg2.distanceSq &&
          ((arg2.distanceSq = result2),
          (arg2.hit = {
            kind: _S.Anchor,
            model: this,
            anchor: anchors[number2],
            contourIndex: number,
            index: number2,
          }));
      }
    }
  }
  hitHandle(arg1, arg2, arg3, arg4) {
    let result = this.geometryToWorld(),
      options = {
        x: 0,
        y: 0,
      },
      options2 = {
        x: 0,
        y: 0,
      };
    for (let value of arg2) {
      result.apply(value, options);
      for (let value2 of rS) {
        let result2 = aS(value, value2);
        if (result2 == null) continue;
        result.apply(result2, options2);
        let result3 = e3(arg1, options2);
        result3 <= arg4.distanceSq &&
          e3(options, options2) > arg3 &&
          ((arg4.distanceSq = result3),
          (arg4.hit = {
            kind: _S.Handle,
            model: this,
            anchor: value,
            side: value2,
          }));
      }
    }
  }
  hitSegment(arg1, arg2, arg3, arg4) {
    let result = this.geometryToWorld(),
      result2 = Math.sqrt(arg4.distanceSq),
      value = new Ox();
    for (let number = 0; number < this.contours.length; number++) {
      let value2 = this.contours[number];
      for (value.reset(value2); value.valid; value.next()) {
        let from = value.from,
          to2 = value.to;
        if (arg2 != null && (arg2.has(from) || arg2.has(to2))) continue;
        let result3 = hS(result, from, to2, arg3),
          result4 = Dx(from, to2),
          result5 = Math.min(result3.p0.x, result3.p3.x, result3.p1.x, result3.p2.x),
          result6 = Math.max(result3.p0.x, result3.p3.x, result3.p1.x, result3.p2.x),
          result7 = Math.min(result3.p0.y, result3.p3.y, result3.p1.y, result3.p2.y),
          result8 = Math.max(result3.p0.y, result3.p3.y, result3.p1.y, result3.p2.y);
        for (let number2 = 0; number2 < arg1.length; number2++) {
          let value3 = arg1[number2];
          if (
            value3.x < result5 - result2 ||
            value3.x > result6 + result2 ||
            value3.y < result7 - result2 ||
            value3.y > result8 + result2
          )
            continue;
          let value4, value5;
          if (result4) {
            let result9 = sVe(result3.p0, result3.p1, result3.p2, result3.p3, value3);
            value4 = result9.t;
            value5 = result9.distanceSq;
          } else {
            let value6 = result3.p3.x - result3.p0.x,
              value7 = result3.p3.y - result3.p0.y;
            value4 = d3(
              0,
              o3(
                (value3.x - result3.p0.x) * value6 + (value3.y - result3.p0.y) * value7,
                value6 * value6 + value7 * value7,
              ),
              1,
            );
            let value8 = h3(result3.p0.x, result3.p3.x, value4) - value3.x,
              value9 = h3(result3.p0.y, result3.p3.y, value4) - value3.y;
            value5 = value8 * value8 + value9 * value9;
          }
          value5 < arg4.distanceSq &&
            ((arg4.distanceSq = value5),
            (result2 = Math.sqrt(value5)),
            (arg4.hit = {
              kind: _S.Segment,
              model: this,
              contourIndex: number,
              segmentIndex: value.index,
              from,
              to: to2,
              t: value4,
              geometryPoint: gS(from, to2, value4),
              pointIndex: number2,
            }));
        }
      }
    }
  }
  appendAnchorCandidates(arg1, arg2) {
    let result = this.geometryToWorld(),
      options = {
        x: 0,
        y: 0,
      };
    for (let value of this.contours)
      for (let value2 of value.anchors)
        arg2?.has(value2) || (result.apply(value2, options), arg1.push([options.x, options.y]));
  }
  appendViewBoxCandidates(arg1) {
    if (!this.hasExplicitViewBox) return;
    let result = this.geometryToWorld(),
      viewBox = this.viewBox,
      options = {
        x: 0,
        y: 0,
      };
    options.x = viewBox.minX;
    options.y = viewBox.minY;
    result.apply(options, options);
    arg1.push([options.x, options.y]);
    options.x = viewBox.minX;
    options.y = viewBox.maxY;
    result.apply(options, options);
    arg1.push([options.x, options.y]);
    options.x = viewBox.maxX;
    options.y = viewBox.minY;
    result.apply(options, options);
    arg1.push([options.x, options.y]);
    options.x = viewBox.maxX;
    options.y = viewBox.maxY;
    result.apply(options, options);
    arg1.push([options.x, options.y]);
  }
  commitCreationBlock() {
    this.creationBlock != null &&
      (this.manager.scenegraph.commitBlock(this.creationBlock, {
        undo: true,
      }),
      this.manager.trackCreatedNodes(this.creationBlock.topLevelAddedNodes(), `tool`),
      (this.creationBlock = void 0));
  }
  get hasPendingCreation() {
    return this.creationBlock != null;
  }
  rollbackCreation() {
    this.creationBlock != null &&
      (this.manager.scenegraph.rollbackBlock(this.creationBlock), (this.creationBlock = void 0));
  }
  ensurePathNode(arg1) {
    this.node.type !== `path` && this.write(arg1);
  }
  updateNode(arg1, arg2) {
    this.writingNode = true;
    arg1.update(this.node, arg2);
    this.writingNode = false;
  }
  write(arg1) {
    this.node.type !== `path` &&
      ((this.writingNode = true), arg1.changeShapeType(this.node, `path`), (this.writingNode = false));
    let items = [];
    for (let value of this.contours) pS(value) && items.push(value);
    if (items.length === 0) {
      if (this.creationBlock == null) {
        let result = Nx(this.contours);
        result !== `` &&
          result !== this.node.properties.resolved.pathData &&
          this.updateNode(arg1, {
            pathData: result,
          });
      }
      return;
    }
    this.commitCreationBlock();
    let options = {
      pathData: Nx(items),
    };
    if (this.hasExplicitViewBox)
      options.pathViewBox = [
        this.viewBox.minX,
        this.viewBox.minY,
        this.viewBox.width,
        this.viewBox.height,
      ];
    else {
      options.pathViewBox = void 0;
      let result = kmt(items);
      if (result != null) {
        let result2 = this.viewBoxScale(),
          value = (result.minX - this.viewBox.minX) * result2.x,
          value2 = (result.minY - this.viewBox.minY) * result2.y,
          value3 = result.width * result2.x,
          value4 = result.height * result2.y;
        this.viewBox = result;
        let value5 =
          !f3(value3, this.node.properties.resolved.width, 1e-6) ||
          !f3(value4, this.node.properties.resolved.height, 1e-6);
        if (!f3(value, 0, 1e-6) || !f3(value2, 0, 1e-6)) {
          let result3 = this.node.getWorldMatrix().apply({
              x: value,
              y: value2,
            }),
            result4 = this.node.worldToParent(result3.x, result3.y);
          options.x = result4.x;
          options.y = result4.y;
        }
        value5 && ((options.width = value3), (options.height = value4));
      }
    }
    this.updateNode(arg1, options);
  }
};
var Bmt = class value {
  constructor() {
    this.anchors = new Set();
    this.segments = new Set();
    this.handles = new Map();
  }
  clear() {
    this.anchors.clear();
    this.handles.clear();
    this.segments.clear();
  }
  clone() {
    let createObject2 = new value();
    createObject2.copyFrom(this);
    return createObject2;
  }
  copyFrom(arg1) {
    this.anchors = new Set(arg1.anchors);
    this.handles = new Map(arg1.handles);
    this.segments = new Set(arg1.segments);
  }
  toggleAnchor(arg1) {
    this.anchors.has(arg1) ? this.anchors.delete(arg1) : this.anchors.add(arg1);
  }
  toggleSegment(arg1) {
    this.segments.has(arg1) ? this.segments.delete(arg1) : this.segments.add(arg1);
  }
  toggleHandles(arg1, arg2) {
    let value2 = (this.handles.get(arg1) ?? 0) ^ arg2;
    value2 === 0 ? this.handles.delete(arg1) : this.handles.set(arg1, value2);
  }
  removeAnchors(arg1) {
    for (let value2 of arg1)
      (this.anchors.delete(value2), this.handles.delete(value2), this.segments.delete(value2));
  }
  remap(arg1) {
    let value2 = new Set();
    for (let value5 of this.anchors) {
      let result = arg1.get(value5);
      result != null && value2.add(result);
    }
    let value3 = new Set();
    for (let value5 of this.segments) {
      let result = arg1.get(value5);
      result != null && value3.add(result);
    }
    let value4 = new Map();
    for (let [value5, value6] of this.handles) {
      let result = arg1.get(value5);
      result != null && value4.set(result, value6);
    }
    this.anchors = value2;
    this.segments = value3;
    this.handles = value4;
  }
  hasAny() {
    return this.anchors.size > 0 || this.handles.size > 0 || this.segments.size > 0;
  }
  hasPoints() {
    return this.anchors.size > 0 || this.segments.size > 0;
  }
  handleCount() {
    let number = 0;
    for (let value2 of this.handles.values())
      ((value2 & nS.In) !== 0 && number++, (value2 & nS.Out) !== 0 && number++);
    return number;
  }
  anchorsToMove(arg1) {
    let items = [],
      value2 = new Set();
    for (let value3 of arg1)
      for (let value4 of value3.anchors)
        this.anchors.has(value4) && !value2.has(value4) && (value2.add(value4), items.push(value4));
    for (let value3 of this.resolveSegments(arg1))
      for (let value4 of value3) value2.has(value4) || (value2.add(value4), items.push(value4));
    return items;
  }
  resolveSegments(arg1) {
    let items = [];
    if (this.segments.size === 0) return items;
    let value2 = new Ox();
    for (let value3 of arg1)
      for (value2.reset(value3); value2.valid; value2.next())
        this.segments.has(value2.from) && items.push([value2.from, value2.to]);
    return items;
  }
  isHitSelected(arg1) {
    switch (arg1.kind) {
      case _S.Anchor:
        return this.anchors.has(arg1.anchor);
      case _S.Handle:
        return ((this.handles.get(arg1.anchor) ?? 0) & arg1.side) !== 0;
      case _S.Segment:
        return this.segments.has(arg1.from);
      default:
        throw Error(`Unhandled hit target: ${arg1.kind}`);
    }
  }
  deselectHit(arg1) {
    switch (arg1.kind) {
      case _S.Anchor:
        this.anchors.delete(arg1.anchor);
        break;
      case _S.Handle: {
        let value2 = (this.handles.get(arg1.anchor) ?? 0) & ~arg1.side;
        value2 === 0 ? this.handles.delete(arg1.anchor) : this.handles.set(arg1.anchor, value2);
        break;
      }
      case _S.Segment:
        this.segments.delete(arg1.from);
        break;
      default:
        throw Error(`Unhandled hit target: ${arg1.kind}`);
    }
  }
  addHit(arg1) {
    switch (arg1.kind) {
      case _S.Anchor:
        this.anchors.add(arg1.anchor);
        break;
      case _S.Handle: {
        let value2 = this.handles.get(arg1.anchor) ?? 0;
        this.handles.set(arg1.anchor, value2 | arg1.side);
        break;
      }
      case _S.Segment:
        this.segments.add(arg1.from);
        break;
      default:
        throw Error(`Unhandled hit target: ${arg1.kind}`);
    }
  }
  addAllAnchors(arg1) {
    for (let value2 of arg1) for (let value3 of value2.anchors) this.anchors.add(value3);
  }
  addContour(arg1) {
    for (let value3 of arg1.anchors) this.anchors.add(value3);
    let value2 = new Ox();
    for (value2.reset(arg1); value2.valid; value2.next()) this.segments.add(value2.from);
  }
};
var Vmt = `<defs><filter id='s' x='-40%' y='-40%' width='180%' height='180%'><feDropShadow dx='0' dy='1' stdDeviation='0.75' flood-color='black' flood-opacity='0.3'/></filter></defs>`;
function vS(arg1, arg2, arg3, arg4, arg5, arg6) {
  let value = arg1;
  arg2 !== `` && (value += `<g transform='translate(${arg3} ${arg3})'>${arg2}</g>`);
  let text = `<svg xmlns='http://www.w3.org/2000/svg' width='32' height='32'>${Vmt}<g filter='url(#s)'>${value}</g></svg>`;
  return `url("data:image/svg+xml,${encodeURIComponent(text)}") ${arg4} ${arg5}, ${arg6}`;
}

var Hmt = `M8 2.5 L8 13.5 M2.5 8 L13.5 8`;
var Umt = vS(
  `<path d='${Hmt}' fill='none' stroke='white' stroke-width='3.25' stroke-linecap='round'/><path d='${Hmt}' fill='none' stroke='black' stroke-width='1.25' stroke-linecap='round'/>`,
  ``,
  8,
  8,
  8,
  `crosshair`,
);
var yS = `M3 3L7.66667 17L10 10L17 7.66667L3 3Z`;
var bS = `<path d='${yS}' fill='black' stroke='white' stroke-width='2' stroke-linejoin='round'/><path d='${yS}' fill='black'/>`;
var Wmt = `M0 -5L2.4 -2.6L1 -2.6L1 -1L2.6 -1L2.6 -2.4L5 0L2.6 2.4L2.6 1L1 1L1 2.6L2.4 2.6L0 5L-2.4 2.6L-1 2.6L-1 1L-2.6 1L-2.6 2.4L-5 0L-2.6 -2.4L-2.6 -1L-1 -1L-1 -2.6L-2.4 -2.6Z`;
var Gmt = `<path d='${Wmt}' fill='black' stroke='white' stroke-width='2' stroke-linejoin='round'/><path d='${Wmt}' fill='black'/>`;
var Kmt = `M0.55 1.5 C1.75 5.2 3.65 8.5 5.25 12.1 C6.6 15.6 4.6 18.6 0 18.6 C-4.6 18.6 -6.6 15.6 -5.25 12.1 C-3.65 8.5 -1.75 5.2 -0.55 1.5 L-0.55 10.68 L0.55 10.68 Z`;
var qmt = `<g transform='translate(2 2) rotate(-45)'><path d='${Kmt}' fill='black' stroke='white' stroke-width='2' stroke-linejoin='round'/><path d='${Kmt}' fill='black'/><circle cx='0' cy='12.6' r='2' fill='white'/></g>`;
function xS(arg1) {
  return `<path d='${arg1}' fill='none' stroke='white' stroke-width='3.5' stroke-linecap='round' stroke-linejoin='round'/><path d='${arg1}' fill='none' stroke='black' stroke-width='1.5' stroke-linecap='round' stroke-linejoin='round'/>`;
}

function SS(arg1, arg2) {
  let text = `M${arg1} ${arg2 - 2.1} L${arg1 + 2.1} ${arg2} L${arg1} ${arg2 + 2.1} L${arg1 - 2.1} ${arg2} Z`;
  return `<path d='${text}' fill='black' stroke='white' stroke-width='2' stroke-linejoin='round'/><path d='${text}' fill='black'/>`;
}

function Jmt(arg1, arg2) {
  return `<circle cx='${arg1}' cy='${arg2}' r='2' fill='black' stroke='white' stroke-width='2'/><circle cx='${arg1}' cy='${arg2}' r='2' fill='black'/>`;
}

var CS = vS(bS, ``, 21, 3, 3, `default`);
var Ymt = vS(bS, Gmt, 21, 3, 3, `default`);
var wS = vS(
  `<g transform='translate(5 0)'><path d='${yS}' fill='#3D99FF' stroke='white' stroke-width='2' stroke-linejoin='round'/><path d='${yS}' fill='#3D99FF'/></g><g transform='translate(0 5)'>${bS}</g>`,
  ``,
  21,
  3,
  8,
  `copy`,
);
var Xmt = vS(
  bS,
  `<circle r='3.6' fill='none' stroke='white' stroke-width='3.5'/><circle r='3.6' fill='none' stroke='black' stroke-width='1.5'/>`,
  21,
  3,
  3,
  `default`,
);
var TS = vS(qmt, ``, 22, 2, 2, `crosshair`);
var Zmt = vS(qmt, xS(`M0 -4 L0 4 M-4 0 L4 0`), 22, 2, 2, `copy`);
var Qmt = vS(
  qmt,
  `<circle r='3.6' fill='none' stroke='white' stroke-width='3.5'/><circle r='3.6' fill='none' stroke='black' stroke-width='1.5'/>`,
  22,
  2,
  2,
  `crosshair`,
);
var ES = vS(bS, xS(`M-3.8 3.8 L3.8 -3.8`) + SS(-3.8, 3.8) + SS(3.8, -3.8), 21, 3, 3, `default`);
var $mt = vS(
  bS,
  xS(`M-4.5 2.5 L-0.55 -1.4 L4.5 -2.5`) + SS(-4.5, 2.5) + SS(4.5, -2.5),
  21,
  3,
  3,
  `default`,
);
var eht = vS(
  bS,
  xS(`M-3.8 -3.8 L3.8 3.8 M3.8 -3.8 L-3.8 3.8`) + Jmt(-3.8, 3.8) + Jmt(3.8, 3.8),
  21,
  3,
  3,
  `crosshair`,
);
var tht = vS(bS, xS(`M-4 3.3 Q0 -5.6 4 3.3`), 21, 3, 3, `default`);
var DS = 1;
var OS = (function (arg1) {
  arg1[(arg1.MovePoints = 0)] = `MovePoints`;
  arg1[(arg1.Handle = 1)] = `Handle`;
  arg1[(arg1.ConnectHandle = 2)] = `ConnectHandle`;
  arg1[(arg1.BendSegment = 3)] = `BendSegment`;
  arg1[(arg1.ResizeSelection = 4)] = `ResizeSelection`;
  arg1[(arg1.RotateSelection = 5)] = `RotateSelection`;
  arg1[(arg1.MoveHandles = 6)] = `MoveHandles`;
  arg1[(arg1.ResizeViewBox = 7)] = `ResizeViewBox`;
  arg1[(arg1.BoxSelect = 8)] = `BoxSelect`;
  return arg1;
})({});
function nht(arg1, arg2) {
  for (let value of arg1.entries) {
    let result = value.model.geometryToWorld(),
      result2 = result.clone().invert();
    result2.append(arg2);
    result2.append(result);
    let movedAnchors = value.movedAnchors,
      movedOrigins = value.movedOrigins;
    for (let number = 0; number < movedAnchors.length; number++) {
      let value2 = movedOrigins[number],
        value3 = movedAnchors[number],
        result3 = result2.apply(value2, {
          x: 0,
          y: 0,
        });
      value3.x = result3.x;
      value3.y = result3.y;
      value3.in =
        value2.in == null
          ? void 0
          : result2.apply(value2.in, {
              x: 0,
              y: 0,
            });
      value3.out =
        value2.out == null
          ? void 0
          : result2.apply(value2.out, {
              x: 0,
              y: 0,
            });
    }
  }
}

function rht(arg1, arg2, arg3) {
  let result = arg2.matrix.applyInverse(arg3),
    value = arg2.dirX === -1 ? result.x : arg2.origMin.x,
    value2 = arg2.dirX === 1 ? result.x : arg2.origMax.x,
    value3 = arg2.dirY === -1 ? result.y : arg2.origMin.y,
    value4 = arg2.dirY === 1 ? result.y : arg2.origMax.y;
  if (arg1.manager.snapManager.shouldSnap()) {
    let result2 = arg1.anchorSnapCandidates(),
      result3 = arg2.matrix.apply({
        x: arg2.dirX === 1 ? value2 : value,
        y: arg2.dirY === 1 ? value4 : value3,
      }),
      result4 = arg1.snapToCandidates([result3], result2, [arg2.dirX !== 0, arg2.dirY !== 0]);
    if (result4.x !== 0 || result4.y !== 0) {
      let result5 = arg2.matrix.applyInverse({
        x: result3.x + result4.x,
        y: result3.y + result4.y,
      });
      arg2.dirX === -1 ? (value = result5.x) : arg2.dirX === 1 && (value2 = result5.x);
      arg2.dirY === -1 ? (value3 = result5.y) : arg2.dirY === 1 && (value4 = result5.y);
    }
  }
  arg2.dirX === -1
    ? (value = Math.min(value, value2 - DS))
    : arg2.dirX === 1 && (value2 = Math.max(value2, value + DS));
  arg2.dirY === -1
    ? (value3 = Math.min(value3, value4 - DS))
    : arg2.dirY === 1 && (value4 = Math.max(value4, value3 + DS));
  arg2.model.resizeViewBox(
    arg1.updateBatch,
    new Q4(value, value3, value2, value4),
    arg2.matrix,
    arg2.scale,
  );
}

function iht(arg1, arg2, arg3) {
  arg2.endPoint.x = arg3.x;
  arg2.endPoint.y = arg3.y;
  let result = a3(arg2.startPoint.x, arg2.startPoint.y, arg2.endPoint.x, arg2.endPoint.y),
    selection = arg1.selection;
  selection.copyFrom(arg2.selectionBase);
  let value = false,
    options = {
      x: 0,
      y: 0,
    };
  for (let value3 of arg1.models) {
    let result2 = value3.geometryToWorld();
    for (let value4 of value3.contours)
      for (let value5 of value4.anchors)
        (result2.apply(value5, options),
          result.containsPoint(options.x, options.y) &&
            ((value = true), selection.toggleAnchor(value5)));
  }
  for (let value3 of arg1.models) {
    let result2 = value3.geometryToWorld();
    for (let value4 of arg1.handleDisplayAnchors(value3)) {
      let number = 0;
      for (let value5 of rS) {
        let result3 = aS(value4, value5);
        result3 != null &&
          (result2.apply(result3, options),
          result.containsPoint(options.x, options.y) && (number |= value5));
      }
      number !== 0 && selection.toggleHandles(value4, number);
    }
  }
  let value2 = new Ox();
  for (let value3 of arg1.models) {
    let result2 = value3.geometryToWorld();
    for (let value4 of value3.contours)
      for (value2.reset(value4); value2.valid; value2.next()) {
        let from = value2.from,
          to2 = value2.to;
        (value ? Mmt(result2, from, to2, result) : Lmt(result2, from, to2, result)) &&
          selection.toggleSegment(from);
      }
  }
}

function aht(arg1, arg2, arg3, arg4) {
  if (arg1.manager.input.modifiers.shift) {
    let result = arg2.apply(arg3),
      result2 = GBe(result, arg4, Math.PI / 4);
    arg4.x = result2.x;
    arg4.y = result2.y;
    arg1.manager.roundToPixelGridAlongRay(result, arg4, jS);
  } else {
    let value = new Set();
    value.add(arg3);
    let items = [
        {
          x: arg4.x,
          y: arg4.y,
        },
      ],
      result = arg1.translationSnapOffset(items, void 0, value);
    arg4.x += result.x;
    arg4.y += result.y;
  }
}

function oht(arg1) {
  let items = [],
    value = new Map();
  for (let value2 of arg1.models) {
    let value3 = new Set(arg1.selection.anchorsToMove(value2.contours)),
      result = Dmt(value2.contours, value3);
    if (result.contours.length !== 0) {
      for (let value4 of result.contours) value2.contours.push(value4);
      for (let [value4, value5] of result.clones) value.set(value4, value5);
      items.push({
        model: value2,
        fragments: result,
      });
    }
  }
  items.length === 0 || arg1.selection.remap(value);
  return items;
}

function sht(arg1, arg2) {
  oht(arg1).length !== 0 && (arg2.capture = arg1.captureSelectionOrigins());
}

function cht(arg1, arg2, arg3) {
  let modifiers = arg1.manager.input.modifiers,
    options = {
      x: arg3.x,
      y: arg3.y,
    },
    items = [];
  switch (arg2.kind) {
    case 7:
      rht(arg1, arg2, arg3);
      break;
    case 8:
      iht(arg1, arg2, arg3);
      break;
    case 2: {
      let result = arg2.model.geometryToWorld();
      aht(arg1, result, arg2.anchor, options);
      let result2 = result.applyInverse(options);
      cS(arg2.anchor, arg2.side, result2);
      items.push(arg2.model);
      break;
    }
    case 1: {
      let result = arg2.model.geometryToWorld();
      aht(arg1, result, arg2.anchor, options);
      let result2 = result.applyInverse(options);
      modifiers.platformMod ? (arg2.mirrored = true) : modifiers.alt && (arg2.mirrored = false);
      let anchor = arg2.anchor;
      oS(anchor, arg2.side, result2);
      arg2.mirrored && cS(anchor, iS(arg2.side), result2);
      items.push(arg2.model);
      break;
    }
    case 0: {
      let value = false,
        value2 = false;
      if (modifiers.shift) {
        let value6 = options.x - arg2.startWorld.x,
          value7 = options.y - arg2.startWorld.y;
        Math.abs(value6) >= Math.abs(value7)
          ? ((options.y = arg2.startWorld.y), (value2 = true))
          : ((options.x = arg2.startWorld.x), (value = true));
      }
      let value3 = options.x - arg2.startWorld.x,
        value4 = options.y - arg2.startWorld.y,
        items2 = [];
      for (let value6 of arg2.capture.entries) {
        let result2 = value6.model.geometryToWorld();
        for (let value7 of value6.movedOrigins) {
          let result3 = result2.apply(value7);
          items2.push({
            x: result3.x + value3,
            y: result3.y + value4,
          });
        }
      }
      let result = arg1.translationSnapOffset(items2, arg2.capture.movedSet, arg2.capture.movedSet);
      value && (result.x = 0);
      value2 && (result.y = 0);
      value3 += result.x;
      value4 += result.y;
      let value5 = new w6();
      value5.translate(value3, value4);
      nht(arg2.capture, value5);
      for (let value6 of arg2.capture.entries) items.push(value6.model);
      break;
    }
    case 3: {
      let result = arg2.model.geometryToWorld().applyInverse(options),
        from = arg2.from,
        to2 = arg2.to,
        t = arg2.t;
      Dx(from, to2) ||
        ((from.out = {
          x: from.x + (to2.x - from.x) / 3,
          y: from.y + (to2.y - from.y) / 3,
        }),
        (to2.in = {
          x: to2.x + (from.x - to2.x) / 3,
          y: to2.y + (from.y - to2.y) / 3,
        }));
      let result2 = gS(from, to2, t),
        value = result.x - result2.x,
        value2 = result.y - result2.y,
        value3 = 1 - t,
        value4 = 3 * value3 * value3 * t,
        value5 = 3 * value3 * t * t,
        value6 = value4 * value4 + value5 * value5,
        value7 = from.out ?? from,
        value8 = to2.in ?? to2,
        options2 = {
          x: value7.x + (value * value4) / value6,
          y: value7.y + (value2 * value4) / value6,
        },
        options3 = {
          x: value8.x + (value * value5) / value6,
          y: value8.y + (value2 * value5) / value6,
        };
      if (
        ((from.out = options2),
        (to2.in = options3),
        modifiers.alt &&
          ((arg2.fromMirrored = false),
          (arg2.toMirrored = false),
          (arg2.fromAngleSmooth = false),
          (arg2.toAngleSmooth = false)),
        arg2.fromMirrored)
      )
        from.in = VBe(from, options2);
      else if (arg2.fromAngleSmooth && from.in != null) {
        let result3 = n3(options2, from),
          result4 = t3(result3);
        if (result4 > 1e-6) {
          let result5 = $4(from.in, from);
          from.in = {
            x: from.x - (result3.x / result4) * result5,
            y: from.y - (result3.y / result4) * result5,
          };
        }
      }
      if (arg2.toMirrored) to2.out = VBe(to2, options3);
      else if (arg2.toAngleSmooth && to2.out != null) {
        let result3 = n3(options3, to2),
          result4 = t3(result3);
        if (result4 > 1e-6) {
          let result5 = $4(to2.out, to2);
          to2.out = {
            x: to2.x - (result3.x / result4) * result5,
            y: to2.y - (result3.y / result4) * result5,
          };
        }
      }
      items.push(arg2.model);
      break;
    }
    case 4: {
      arg1.manager.roundToPixelGrid(options, jS);
      let result = J$e(
        _5(arg2.box, {
          dx: arg2.dirX,
          dy: arg2.dirY,
          point: options,
          proportional: modifiers.shift,
          symmetric: modifiers.alt,
        }),
      );
      nht(arg2.capture, result);
      for (let value of arg2.capture.entries) items.push(value.model);
      break;
    }
    case 5: {
      let value = r3(arg2.center, options) - arg2.startAngle;
      modifiers.shift && (value = S3(value, Math.PI / 12));
      let value2 = new w6();
      value2.translate(-arg2.center.x, -arg2.center.y);
      value2.rotate(value);
      value2.translate(arg2.center.x, arg2.center.y);
      nht(arg2.capture, value2);
      for (let value3 of arg2.capture.entries) items.push(value3.model);
      break;
    }
    case 6: {
      let value = new Set(),
        items2 = [];
      for (let value2 of arg2.entries) {
        value.add(value2.anchor);
        let result2 = value2.model.geometryToWorld().apply(value2.origin);
        items2.push({
          x: result2.x + options.x - arg2.startWorld.x,
          y: result2.y + options.y - arg2.startWorld.y,
        });
      }
      let result = arg1.translationSnapOffset(items2, void 0, value);
      options.x += result.x;
      options.y += result.y;
      let options2 = {
        x: options.x - arg2.startWorld.x,
        y: options.y - arg2.startWorld.y,
      };
      for (let value2 of arg2.entries) {
        let result2 = x3(value2.model.geometryToWorld(), options2),
          anchor = value2.anchor,
          options3 = {
            x: value2.origin.x + result2.x,
            y: value2.origin.y + result2.y,
          };
        oS(anchor, value2.side, options3);
        !modifiers.alt && value2.mirrored && cS(anchor, iS(value2.side), options3);
        items.includes(value2.model) || items.push(value2.model);
      }
      break;
    }
    default:
      throw Error(`Unhandled pen drag kind: ${arg2.kind}`);
  }
  arg1.updateCursor();
  for (let value of items) value.write(arg1.updateBatch);
}

export {
  $mt,
  Bmt,
  CS,
  Cmt,
  Dmt,
  ES,
  Emt,
  OS,
  Omt,
  Qmt,
  Rmt,
  SelectionManager,
  Smt,
  TS,
  Tmt,
  Umt,
  Xmt,
  Ymt,
  Zmt,
  _S,
  _mt,
  aS,
  bmt,
  cS,
  cht,
  dS,
  eht,
  fS,
  gS,
  hS,
  iS,
  jmt,
  kmt,
  lS,
  mS,
  nS,
  oS,
  oht,
  pS,
  rS,
  sS,
  sht,
  tS,
  tht,
  uS,
  wS,
  wmt,
  xmt,
  ymt,
  zmt,
};
