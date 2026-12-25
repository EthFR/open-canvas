import {
  ChevronRightIcon,
  ContextMenu,
  ErrorBoundary,
  EyeIcon,
  EyeOffIcon,
  FI,
  FormattedMessage,
  Gcn,
  Gdn,
  Jdn,
  Kdn,
  PI,
  React,
  ScrollContent,
  ScrollCorner,
  ScrollRoot,
  ScrollThumb,
  ScrollViewport,
  Scrollbar,
  Tooltip,
  Udn,
  VariableValue,
  Vcn,
  Wdn,
  Xdn,
  Y_t,
  Ydn,
  Zdn,
  bT,
  classNames,
  eln,
  gun,
  iL,
  jdn,
  jsxRuntime,
  m7,
  qdn,
  tln,
  uln,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function LayerRow({ node, isSelected, isParentSelected, onOpenChange }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    value = node.properties.resolved.enabled !== false,
    value2 = node.properties.enabled instanceof bT,
    value3;
  value3 = isSelected
    ? `before:bg-blue-500/18`
    : isParentSelected
      ? `before:bg-blue-500/8 group-hover:before:bg-foreground/6 group-data-[highlighted]:before:bg-foreground/6`
      : `group-hover:before:bg-foreground/6 group-data-[highlighted]:before:bg-foreground/6`;
  return (
    <VariableValue
      value={node.properties.enabled ?? true}
      className={classNames(
        `sticky right-0 shrink-0 h-[var(--layer-row-height)] w-[calc(var(--layer-row-height)+12px)] px-1.5 -ml-[calc(var(--layer-row-height)+18px)] mr-1.5 rounded-r`,
        `bg-island before:absolute before:inset-0 before:rounded-r before:pointer-events-none`,
        value3,
      )}
      onPick={(event, arg2) => {
        arg2.update(node, {
          enabled: event ?? value,
        });
      }}
      onOpenChange={onOpenChange}
    >
      <Tooltip
        content={
          value
            ? intl.formatMessage({
                id: `layers.row.hide`,
                defaultMessage: `Hide`,
                description: `Tooltip on the eye button that hides a layer`,
              })
            : intl.formatMessage({
                id: `layers.row.show`,
                defaultMessage: `Show`,
                description: `Tooltip on the eye button that shows a hidden layer`,
              })
        }
      >
        <button
          type="button"
          className={classNames(
            `relative flex size-[var(--layer-row-height)] items-center justify-center outline-none focus-visible:focus-ring`,
            value2 ? `text-purple` : `text-foreground/70 hover:text-foreground`,
          )}
          onMouseDown={(event) => {
            event.stopPropagation();
          }}
          onClick={(event) => {
            event.stopPropagation();
            FI(sceneManager, (arg1) => {
              arg1.update(node, {
                enabled: !value,
              });
            });
          }}
        >
          {value ? <EyeIcon className="size-4" /> : <EyeOffIcon className="size-4" />}
        </button>
      </Tooltip>
    </VariableValue>
  );
}

function LayerTreeItem({ item, manager, tree, isReadonly }) {
  let [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    node = item.getItemData().node;
  if (!node || node.destroyed) return;
  let result = item.isExpanded(),
    result2 = Zdn(node),
    result3 = manager.selectionManager.selectedNodes.has(node),
    value =
      !result3 &&
      node.parent &&
      !node.parent.isPage &&
      manager.selectionManager.isInTheSelectionTree(node.parent),
    result4 = item.isFolder(),
    result5 = item.isDragTarget(),
    result6 = item.isRenaming(),
    value2 = false,
    value3 = false;
  if (value || result3) {
    let value6 = item.getItemAbove()?.getItemData(),
      value7 = item.getItemBelow()?.getItemData(),
      value8 = value6 ? value6.node : null,
      value9 = value7 ? value7.node : null,
      value10 = value8 != null && manager.selectionManager.isInTheSelectionTree(value8),
      value11 = value9 != null && manager.selectionManager.isInTheSelectionTree(value9);
    value2 = value10;
    value3 = value11;
  }
  let result7 = jdn(node),
    value4 = node.properties.resolved.enabled !== false,
    value5 = !isReadonly && !result6 && (state || state2 || !value4);
  return jsxRuntime.jsxs(
    `div`,
    {
      ...item.getProps(),
      "data-layer-node-id": node.localID,
      onMouseEnter: () => {
        setState(true);
        manager.setHighlight(node);
      },
      onMouseLeave: () => {
        setState(false);
        manager.highlightedNode === node && manager.setHighlight();
      },
      onDoubleClick: (event) => {
        event.stopPropagation();
        item.startRenaming();
      },
      onMouseDown: (event) => {
        event.ctrlKey || event.metaKey
          ? item.toggleSelect()
          : event.shiftKey
            ? result3 || nfn(tree, item)
            : result3 || tree.setSelectedItems([item.getItemMeta().itemId]);
      },
      onClick: (event) => {
        aL(event);
        result3 &&
          !event.ctrlKey &&
          !event.metaKey &&
          !event.shiftKey &&
          tree.setSelectedItems([item.getItemMeta().itemId]);
      },
      className: classNames(
        `flex h-[var(--layer-row-height)] group transition-colors relative`,
        `before:absolute before:top-0 before:left-[6px] before:h-full before:w-[calc(100%-6px*2)] before:rounded`,
        `focus:outline-none focus:ring-0`,
        value2 && `before:rounded-t-none`,
        value3 && `before:rounded-b-none`,
        value && `before:bg-blue-500/8`,
        result3 && `before:bg-blue-500/18`,
        result5 && `before:border before:border-blue-500`,
        !result3 && `hover:before:bg-foreground/6`,
        !result3 && `data-[highlighted]:before:bg-foreground/6`,
      ),
      children: [
        <div
          style={{
            paddingLeft: `${item.getItemMeta().level * Wdn + 10}px`,
          }}
        />,
        <div
          className={classNames(
            `flex flex-w1 text-left text-xs items-center  rounded relative z-0 whitespace-nowrap min-w-0 w-full`,
            result3 && `text-blue-700 dark:text-blue-200`,
            !result3 && `text-foreground`,
            result4 && `font-medium`,
            result2
              ? `text-violet-600 dark:text-violet-400`
              : node.prototype && `text-indigo-500 dark:text-indigo-300`,
            !value4 && `opacity-40`,
          )}
        >
          {result4 && node.children.length ? (
            <button
              type="button"
              onDoubleClick={aL}
              onMouseDown={(event) => {
                aL(event);
                result ? item.collapse() : item.expand();
              }}
              className="flex items-center justify-center h-full flex-shrink-0 w-4"
            >
              <ChevronRightIcon
                className={classNames(`w-3 h-3 text-foreground/50`, result && `rotate-90`)}
              />
            </button>
          ) : (
            <div className="flex-shrink-0 w-4" />
          )}
          <div className="flex items-center justify-center px-1 h-full flex-shrink-0 relative">
            {jsxRuntime.jsx(result7, {
              className: `w-3.5 h-3.5`,
            })}
          </div>
          {result6 ? (
            <input
              ref={(element) => {
                element && element.focus();
              }}
              onFocus={(event) => {
                event.target.select();
              }}
              onBlur={() => {
                tree.completeRenaming();
              }}
              value={tree.getRenamingValue()}
              onChange={(event) => {
                tree.applySubStateUpdate(`renamingValue`, event.target?.value);
              }}
              type="text"
              onKeyDown={(event) => {
                event.key === `Enter`
                  ? (aL(event), tree.completeRenaming())
                  : event.key === `Escape` && (aL(event), tree.abortRenaming());
              }}
              className="bg-background outline-none rounded border text-xs border-blue-500 px-1 h-full leading-[var(--layer-row-height)]"
            />
          ) : (
            <div className="border border-transparent px-1 text-xs h-[var(--layer-row-height)] leading-[var(--layer-row-height)]">
              {item.getItemName()}
            </div>
          )}
        </div>,
        value5 ? (
          <div className="contents" onDoubleClick={aL} onContextMenu={aL}>
            <LayerRow
              node={node}
              isSelected={result3}
              isParentSelected={value === true}
              onOpenChange={setState2}
            />
          </div>
        ) : null,
      ],
    },
    item.getId(),
  );
}

var PageLayers = React.memo(() => {
  let result = gun();
  return <LayerTree page={result} key={result.localID} />;
});
function LayerTree({ page }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [selectedItems, setSelectedItems] = React.useState(() =>
      Array.from(sceneManager.selectionManager.selectedNodes).map((item) => String(item.localID)),
    ),
    [expandedItems, setExpandedItems] = React.useState([]),
    [items, setItems] = React.useState([]),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef(false),
    ref4 = React.useRef(false);
  function handleAction(arg1) {
    let result4 = arg1.target.closest(`[data-layer-node-id]`);
    if (result4 == null) {
      arg1.preventDefault();
      arg1.stopPropagation();
      return;
    }
    let result5 = sceneManager.scenegraph.nodeByLocalID.get(
      Number(result4.getAttribute(`data-layer-node-id`)),
    );
    result5 &&
      !sceneManager.selectionManager.selectedNodes.has(result5) &&
      sceneManager.selectionManager.selectNode(result5);
    setItems(Y_t(sceneManager));
  }
  let result = uln({
      indent: Wdn,
      rootItemId: String(page.localID),
      canReorder: !sceneManager.scenegraph.isReadonly,
      initialState: {
        selectedItems,
        expandedItems,
      },
      state: {
        selectedItems,
        expandedItems,
      },
      setSelectedItems: (arg1) => {
        let value = new Set();
        for (let value2 of arg1) {
          let result4 = sceneManager.scenegraph.nodeByLocalID.get(Number(value2));
          result4 && !result4.destroyed && value.add(result4);
        }
        ref3.current = true;
        sceneManager.selectionManager.setSelection(value);
        ref3.current = false;
      },
      setExpandedItems: (arg1) => {
        setExpandedItems(arg1);
      },
      scrollToItem: (arg1) => {
        let value = ref2.current,
          index = arg1.getItemMeta().index;
        value != null &&
          index >= 0 &&
          value.scrollToIndex(index, {
            align: `auto`,
          });
      },
      getItemName: (arg1) => {
        let node = arg1.getItemData().node;
        return node ? iL(node, intl) : `Unknown`;
      },
      isItemFolder: (arg1) => {
        let node = arg1.getItemData().node;
        return node ? node.type === `frame` || node.type === `group` : false;
      },
      setDragImage: () => ({
        imgElement: Xdn,
      }),
      canRename: () => !sceneManager.scenegraph.isReadonly,
      onRename: (event, arg2) => {
        let node = event.getItemData().node;
        if (!node || node.destroyed) return;
        let result4 = sceneManager.scenegraph.beginUpdate();
        result4 &&
          (result4.update(node, {
            name: arg2,
          }),
          sceneManager.scenegraph.commitBlock(result4, {
            undo: true,
          }));
      },
      canDrag(arg1) {
        return (
          !sceneManager.scenegraph.isReadonly &&
          arg1.some((item) => {
            let node = item.getItemData().node;
            return !node || node.destroyed
              ? false
              : node.parent?.prototype === void 0 || node.parent.prototype.childrenOverridden;
          })
        );
      },
      canDrop(arg1, arg2) {
        let node = arg2.item.getItemData().node;
        return !node || node.destroyed
          ? false
          : !sceneManager.scenegraph.isReadonly &&
              node.canAcceptChildren(
                arg1.map((item) => item.getItemData().node).filter((item) => item != null),
              );
      },
      onDrop(arg1, arg2) {
        let node = arg2.item.getItemData().node;
        if (!node || node.destroyed) return;
        let result4 = sceneManager.scenegraph.beginUpdate();
        if (!result4) return;
        let childIndex = arg2.childIndex,
          result5 = Ydn(node),
          value = childIndex;
        arg1.sort((left, right) => {
          let index = left.getItemMeta().index,
            index2 = right.getItemMeta().index;
          return result5 ? index - index2 : index2 - index;
        });
        result5 && value != null && (value = node.children.length - value);
        for (let value2 of arg1) {
          let node2 = value2.getItemData().node;
          if (!node2 || node2.destroyed) continue;
          let worldPosition = node2.getWorldPosition();
          if (node2.parent && node2.parent === node) {
            let result6 = node2.parent.childIndex(node2);
            value != null && result6 < value && --value;
          }
          if ((result4.changeParent(node2, node, value), node2.parent)) {
            let result6 = node2.parent.worldToLocal(worldPosition.x, worldPosition.y);
            result4.update(node2, {
              x: result6.x,
              y: result6.y,
            });
          }
        }
        sceneManager.scenegraph.commitBlock(result4, {
          undo: true,
        });
      },
      dataLoader: {
        getItem(arg1) {
          return rfn(sceneManager, Number(arg1));
        },
        getChildren: (arg1) => {
          let node = rfn(sceneManager, Number(arg1)).node;
          if (!node || node.destroyed) return [];
          let items3 = [];
          collectVisibleChildren(node, items3);
          return items3;
        },
      },
      features: [Gcn, Vcn, eln, tln],
    }),
    items2 = result.getItems(),
    result2 = PI({
      count: items2.length,
      getScrollElement: () => result.getElement() ?? null,
      estimateSize: () => Gdn,
      overscan: Kdn,
      paddingStart: qdn,
      paddingEnd: Jdn,
      getItemKey: (arg1) => items2[arg1].getId(),
    });
  React.useLayoutEffect(() => {
    ref2.current = result2;
  }, [result2]);
  let effectEvent = React.useEffectEvent(() => {
      let element = result.getElement();
      if (element == null) return;
      let items3 = [],
        selectedNodes = sceneManager.selectionManager.selectedNodes;
      if (selectedNodes.size > 0)
        for (let value of result.getItems()) {
          let node = value.getItemData().node;
          selectedNodes.has(node) && items3.push(value.getId());
        }
      Udn(element, result, result2, items3);
    }),
    effectEvent2 = React.useEffectEvent(() => {
      let value = ref.current;
      value != null && (value.removeAttribute(`data-highlighted`), (ref.current = null));
      let highlightedNode = sceneManager.highlightedNode;
      if (highlightedNode != null) {
        let element = result.getItemInstance(String(highlightedNode.localID)).getElement();
        element != null && (element.setAttribute(`data-highlighted`, ``), (ref.current = element));
      }
    });
  React.useEffect(() => {
    let value = true,
      value2 = false;
    function handleAction2() {
      if (value) {
        let selectedNodes = sceneManager.selectionManager.selectedNodes,
          value4 = new Set(result.getState().expandedItems);
        for (let value5 of selectedNodes)
          for (let parent = value5.parent; parent && !parent.isPage; parent = parent.parent)
            value4.add(String(parent.localID));
        let items3 = [];
        selectedNodes.size > 0 && collectVisibleSelected(page, selectedNodes, value4, items3);
        setSelectedItems(items3);
        setExpandedItems(Array.from(value4));
      }
      result.rebuildTree();
    }
    ref4.current = true;
    handleAction2();
    let value3;
    function handleAction3() {
      value3 ||= window.requestAnimationFrame(() => {
        handleAction2();
        value3 = void 0;
      });
    }
    function handleAction4() {
      value = true;
      ref3.current ||
        (sceneManager.stateManager.state instanceof m7 ? (value2 = true) : (ref4.current = true));
      handleAction3();
    }
    function handleAction5(arg1, arg2) {
      arg1.page === page &&
        (arg2 === `layoutMode` ||
          arg2 === `children` ||
          arg2 === `name` ||
          arg2 === `reusable` ||
          arg2 === `variants` ||
          arg2 === `prototype` ||
          arg2 === `enabled` ||
          arg2 === `textContent`) &&
        handleAction3();
    }
    function handleAction6() {
      effectEvent2();
    }
    function handleAction7() {
      value2 &&
        !(sceneManager.stateManager.state instanceof m7) &&
        ((value2 = false), (value = true), (ref4.current = true), handleAction3());
    }
    sceneManager.eventEmitter.on(`selectionChange`, handleAction4);
    sceneManager.eventEmitter.on(`nodeHighlightChange`, handleAction6);
    sceneManager.eventEmitter.on(`stateChange`, handleAction7);
    sceneManager.scenegraph.on(`nodePropertyChange`, handleAction5);
    return () => {
      value3 != null && window.cancelAnimationFrame(value3);
      sceneManager.eventEmitter.removeListener(`selectionChange`, handleAction4);
      sceneManager.eventEmitter.removeListener(`nodeHighlightChange`, handleAction6);
      sceneManager.eventEmitter.removeListener(`stateChange`, handleAction7);
      sceneManager.scenegraph.removeListener(`nodePropertyChange`, handleAction5);
    };
  }, [sceneManager, result, page]);
  React.useLayoutEffect(() => {
    effectEvent2();
    ref4.current && ((ref4.current = false), effectEvent());
  });
  let result3 = page.children.some((item) => !item.destroyed),
    containerProps = result.getContainerProps(),
    virtualItems = result2.getVirtualItems(),
    number = 0,
    number2 = 0;
  virtualItems.length > 0 &&
    ((number = virtualItems[0].start),
    (number2 = result2.getTotalSize() - virtualItems[virtualItems.length - 1].end));
  return (
    <ErrorBoundary
      fallback={() => (
        <div className="flex items-center justify-left px-3.5 py-4">
          <p className="text-center text-xs text-foreground/50">
            <FormattedMessage id="layers.loadFailed" defaultMessage="Failed to load layer list." />
          </p>
        </div>
      )}
    >
      <div className="relative h-full overflow-x-clip">
        <ContextMenu items={items} className="h-full" onContextMenuCapture={handleAction}>
          <ScrollRoot className="h-full mx-px">
            <ScrollViewport
              {...containerProps}
              style={{
                ...containerProps.style,
                "--layer-row-height": `${Gdn}px`,
              }}
              className="h-full"
            >
              <ScrollContent
                className={classNames(
                  !result3 && `flex h-full flex-col pr-[11px] pl-[9px] @min-[240px]:pl-[15px]`,
                )}
              >
                {result3 ? (
                  <div className="grid">
                    <div
                      style={{
                        height: `${number}px`,
                      }}
                    />
                    {virtualItems.map((item) => {
                      let value = items2[item.index];
                      return value ? (
                        <LayerTreeItem
                          item={value}
                          manager={sceneManager}
                          tree={result}
                          isReadonly={sceneManager.scenegraph.isReadonly}
                          key={value.getId()}
                        />
                      ) : null;
                    })}
                    <div
                      style={{
                        height: `${number2}px`,
                      }}
                    />
                  </div>
                ) : (
                  <div className="flex flex-1 flex-col gap-1 pt-1 pb-4 text-xs text-muted-foreground">
                    <p className="font-medium text-foreground">
                      <FormattedMessage id="layers.empty.title" defaultMessage="Empty canvas." />
                    </p>
                    <p>
                      <FormattedMessage
                        id="layers.empty.description"
                        defaultMessage="Draw something. Add frames or other objects to the canvas to see them here."
                      />
                    </p>
                  </div>
                )}
              </ScrollContent>
            </ScrollViewport>
            <Scrollbar
              orientation="vertical"
              className="flex w-[var(--scrollbar-size)] touch-none select-none p-[var(--scrollbar-thumb-inset)] opacity-0 data-[hovering]:opacity-100 data-[scrolling]:opacity-100 hover:bg-[var(--scrollbar-track-hover)]"
            >
              <ScrollThumb className="w-full rounded-full bg-[var(--scrollbar-thumb)] hover:bg-[var(--scrollbar-thumb-active)] active:bg-[var(--scrollbar-thumb-active)]" />
            </Scrollbar>
            <Scrollbar
              orientation="horizontal"
              className="flex h-[var(--scrollbar-size)] touch-none select-none p-[var(--scrollbar-thumb-inset)] opacity-0 data-[hovering]:opacity-100 data-[scrolling]:opacity-100 hover:bg-[var(--scrollbar-track-hover)]"
            >
              <ScrollThumb className="h-full rounded-full bg-[var(--scrollbar-thumb)] hover:bg-[var(--scrollbar-thumb-active)] active:bg-[var(--scrollbar-thumb-active)]" />
            </Scrollbar>
            <ScrollCorner />
          </ScrollRoot>
        </ContextMenu>
        <div style={result.getDragLineStyle()} className="h-[1px] bg-blue-500 rounded" />
      </div>
    </ErrorBoundary>
  );
}

function aL(arg1) {
  arg1.preventDefault();
  arg1.stopPropagation();
}

function nfn(arg1, arg2) {
  let selectedItems = arg1.getSelectedItems(),
    value = selectedItems[0];
  if (value == null) {
    arg1.setSelectedItems([arg2.getItemMeta().itemId]);
    return;
  }
  let index = arg2.getItemMeta().index,
    index2 = value.getItemMeta().index,
    result = Math.min(index, index2),
    result2 = Math.max(index, index2),
    value2 = new Set(),
    items = arg1.getItems();
  for (let value3 = result; value3 <= result2; value3++) {
    let value4 = items[value3];
    value2.add(value4.getItemMeta().itemId);
  }
  for (let value3 of selectedItems) value2.add(value3.getItemMeta().itemId);
  arg1.setSelectedItems(Array.from(value2));
}

function rfn(arg1, arg2) {
  return {
    node: arg1.scenegraph.nodeByLocalID.get(arg2),
  };
}

var LAYER_CHILD_LIMIT = 250;
function collectVisibleChildren(node, output) {
  let children = node.children,
    reverse = Ydn(node);
  if (reverse) {
    for (let index = children.length - 1; index >= 0 && output.length < LAYER_CHILD_LIMIT; index--) {
      let child = children[index];
      child.destroyed || output.push(String(child.localID));
    }
  } else {
    for (let index = 0; index < children.length && output.length < LAYER_CHILD_LIMIT; index++) {
      let child = children[index];
      child.destroyed || output.push(String(child.localID));
    }
  }
}
function collectVisibleSelected(node, selectedNodes, expanded, output) {
  let children = node.children,
    reverse = Ydn(node),
    count = 0;
  for (
    let index = reverse ? children.length - 1 : 0;
    reverse ? index >= 0 : index < children.length;
    index += reverse ? -1 : 1
  ) {
    let child = children[index];
    if (child.destroyed) continue;
    if (++count > LAYER_CHILD_LIMIT) break;
    let id = String(child.localID);
    selectedNodes.has(child) && output.push(id);
    expanded.has(id) && collectVisibleSelected(child, selectedNodes, expanded, output);
  }
}

export { PageLayers };
