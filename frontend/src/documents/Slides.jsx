import {
  Button,
  ChevronDownIcon,
  DI,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  ErrorBoundary,
  FormattedMessage,
  Gcn,
  Ib,
  Logger,
  Nw,
  PI,
  PlayIcon,
  Qj,
  React,
  SidebarContent,
  Udn,
  Vcn,
  cNt,
  classNames,
  eln,
  gun,
  jsxRuntime,
  jw,
  m7,
  uln,
  useIntl,
  useSceneManager,
} from "../runtime.js";

var slidesLogger = new Logger(`editor:slides`);
var Vir = 16 / 9;
var Hir = 160;
var Uir = 4;
var Wir = 12;
var Gir = 4;
function Kir(arg1) {
  let result = Math.max(arg1 - 24, 0);
  return Math.min(result / Vir, Hir);
}

function qir(arg1, arg2) {
  let result = URL.createObjectURL(arg1),
    result2 = document.createElement(`a`);
  result2.href = result;
  result2.download = arg2;
  result2.click();
  URL.revokeObjectURL(result);
}

function VJ(arg1) {
  return arg1.getSelectedSlides().map((item) => String(item.localID));
}

var PagePanel = React.memo(() => {
  let result = gun();
  return <SlidesPanel page={result} key={result.localID} />;
});
function SlidesPanel({ page }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    selectionManager = sceneManager.selectionManager,
    slidesManager = sceneManager.slidesManager,
    [selectedItems, setSelectedItems] = React.useState(VJ(slidesManager)),
    ref = React.useRef(false),
    ref2 = React.useRef(false);
  React.useEffect(() => {
    let value2 = new Set(selectionManager.selectedNodes);
    for (let value3 of slidesManager.getSelectedSlides()) value2.delete(value3);
    for (let value3 of selectedItems) {
      let result3 = sceneManager.scenegraph.nodeByLocalID.get(Number(value3));
      result3 && !result3.destroyed && value2.add(result3);
    }
    ref.current = true;
    selectionManager.setSelection(value2);
    ref.current = false;
  }, [sceneManager, selectionManager, slidesManager, selectedItems]);
  React.useEffect(() => {
    let value2 = false;
    function handleAction() {
      ref.current ||
        (sceneManager.stateManager.state instanceof m7 ? (value2 = true) : (ref2.current = true),
        setSelectedItems(VJ(slidesManager)));
    }
    function handleAction2() {
      value2 &&
        !(sceneManager.stateManager.state instanceof m7) &&
        ((value2 = false), (ref2.current = true), setSelectedItems(VJ(slidesManager)));
    }
    sceneManager.eventEmitter.on(`selectionChange`, handleAction);
    sceneManager.eventEmitter.on(`stateChange`, handleAction2);
    return () => {
      sceneManager.eventEmitter.off(`selectionChange`, handleAction);
      sceneManager.eventEmitter.off(`stateChange`, handleAction2);
    };
  }, [sceneManager, slidesManager]);
  let result = uln({
    rootItemId: `root`,
    canReorder: !sceneManager.scenegraph.isReadonly,
    state: {
      selectedItems,
    },
    setSelectedItems,
    scrollToItem: (arg1) => {
      let value2 = ref4.current,
        index = arg1.getItemMeta().index;
      value2 != null &&
        index >= 0 &&
        value2.scrollToIndex(index, {
          align: `auto`,
        });
    },
    getItemName: (arg1) => {
      let itemData = arg1.getItemData();
      return itemData.properties.resolved.name ?? intl.formatMessage(Nw(itemData.type));
    },
    isItemFolder: () => false,
    canDrag: () => !sceneManager.scenegraph.isReadonly,
    canDrop: (arg1, arg2) => arg2.item.getItemMeta().itemId === `root`,
    onDrop(arg1, arg2) {
      if (!DI(arg2)) return;
      let value2 = new Set(arg1.map((item) => item.getId())),
        result3 = arg2.item.getChildren().filter((item) => !value2.has(item.getId())),
        value3 =
          arg2.insertionIndex === result3.length
            ? page.childIndex(result3[result3.length - 1].getItemData()) + 1
            : page.childIndex(result3[arg2.insertionIndex].getItemData());
      for (let value4 of arg1) page.childIndex(value4.getItemData()) < value3 && value3--;
      let result4 = arg1.map((item) => item.getItemData());
      result4.sort((left, right) => page.childIndex(right) - page.childIndex(left));
      let result5 = sceneManager.scenegraph.beginUpdate();
      for (let value4 of result4) result5.changeParent(value4, page, value3);
      sceneManager.scenegraph.commitBlock(result5, {
        undo: true,
      });
    },
    dataLoader: {
      getItem: (arg1) =>
        arg1 === `root` ? page : sceneManager.scenegraph.nodeByLocalID.get(Number(arg1)),
      getChildren: (arg1) =>
        arg1 === `root`
          ? sceneManager.slidesManager.getSlideFrames().map((item) => String(item.localID))
          : [],
    },
    features: [Gcn, eln, Vcn],
  });
  React.useEffect(() => {
    let handleAction = (arg1, arg2) => {
      ((arg1 === page && arg2 === `children`) ||
        (slidesManager.isSlideFrame(arg1) && arg2 === `enabled`)) &&
        result.rebuildTree();
    };
    sceneManager.scenegraph.on(`nodePropertyChange`, handleAction);
    return () => {
      sceneManager.scenegraph.off(`nodePropertyChange`, handleAction);
    };
  }, [sceneManager, slidesManager, result, page]);
  let ref3 = React.useRef(null),
    ref4 = React.useRef(null),
    [height, setHeight] = React.useState(Hir),
    ref5 = React.useRef(new Map()),
    [state, setState] = React.useState(),
    callback = React.useCallback(
      (arg1, arg2) => {
        state && (ref5.current.set(arg1, arg2), state.observe(arg1));
      },
      [state],
    ),
    callback2 = React.useCallback(
      (arg1) => {
        state && (ref5.current.delete(arg1), state.unobserve(arg1));
      },
      [state],
    ),
    callback3 = React.useCallback((arg1) => {
      if (((ref3.current = arg1), arg1 == null)) return;
      let value2 = new IntersectionObserver(
        (arg12) => {
          for (let value4 of arg12) ref5.current.get(value4.target)?.(value4.isIntersecting);
        },
        {
          root: arg1,
        },
      );
      for (let value4 of ref5.current.keys()) value2.observe(value4);
      setState(value2);
      setHeight(Kir(arg1.clientWidth));
      let value3 = new ResizeObserver(() => {
        setHeight(Kir(arg1.clientWidth));
      });
      value3.observe(arg1);
      return () => {
        value2.disconnect();
        value3.disconnect();
      };
    }, []),
    callback4 = React.useCallback(
      (arg1) => {
        selectionManager.selectedNodes.size === 0
          ? sceneManager.slidesManager.zoomToSlideAfterLayoutChange(arg1)
          : selectionManager.getSingleSelectedNode() === arg1
            ? sceneManager.slidesManager.zoomToCurrentSlide({
                animate: true,
              })
            : sceneManager.eventEmitter.once(`selectionChangeDebounced`, () => {
                sceneManager.slidesManager.zoomToCurrentSlide({
                  animate: true,
                });
              });
      },
      [sceneManager, selectionManager],
    ),
    callback5 = React.useCallback(
      (arg1) => {
        switch (arg1.key) {
          case `ArrowUp`:
          case `ArrowLeft`:
            sceneManager.slidesManager.stepSlides(-1);
            break;
          case `ArrowDown`:
          case `ArrowRight`:
            sceneManager.slidesManager.stepSlides(1);
            break;
          default:
            return;
        }
        arg1.preventDefault();
        arg1.stopPropagation();
      },
      [sceneManager],
    ),
    callback6 = React.useCallback(
      async (arg1) => {
        try {
          let value2 =
            arg1 === `all` ? slidesManager.getSlideFrames() : slidesManager.getSelectedSlides();
          if (value2.length === 0) return;
          Qj.info(
            intl.formatMessage(
              {
                id: `slides.toast.exporting`,
                defaultMessage: `Exporting {count, plural, one {# slide} other {# slides}} to PDF…`,
              },
              {
                count: value2.length,
              },
            ),
          );
          let { data } = await jw(sceneManager, value2, {
              type: Ib.PDF,
              scale: 1,
            }),
            value3 = cNt(page.properties.resolved.name || `slides`) || `slides`;
          qir(
            new Blob([data], {
              type: `application/pdf`,
            }),
            `${value3}.pdf`,
          );
        } catch (error) {
          slidesLogger.error(`PDF export failed`, {
            error,
          });
          Qj.error(
            intl.formatMessage({
              id: `slides.toast.exportFailed`,
              defaultMessage: `Failed to export slides to PDF`,
            }),
          );
        }
      },
      [intl, sceneManager, slidesManager, page],
    ),
    items = result.getItems(),
    value = items.length > 0,
    result2 = PI({
      count: items.length,
      getScrollElement: () => ref3.current,
      estimateSize: () => height,
      gap: Uir,
      overscan: Gir,
      paddingStart: Wir,
      paddingEnd: Wir,
      getItemKey: (arg1) => items[arg1].getId(),
    });
  React.useLayoutEffect(() => {
    height > 0 && result2.measure();
  }, [result2, height]);
  React.useEffect(() => {
    ref4.current = result2;
  }, [result2]);
  let effectEvent = React.useEffectEvent(() => {
    let value2 = ref3.current;
    value2 != null && Udn(value2, result, result2, VJ(slidesManager));
  });
  React.useLayoutEffect(() => {
    ref2.current && ((ref2.current = false), effectEvent());
  });
  let virtualItems = result2.getVirtualItems();
  return (
    <ErrorBoundary
      fallback={() => (
        <div className="flex items-center justify-left px-3.5 py-4">
          <p className="text-center text-[13px] text-muted-foreground">
            <FormattedMessage id="slides.panel.loadFailed" defaultMessage="Failed to load Slides." />
          </p>
        </div>
      )}
    >
      <div className="h-full flex flex-col">
        <div ref={callback3} className="flex-1 min-h-0 overflow-y-auto" onKeyDown={callback5}>
          <div
            {...result.getContainerProps()}
            className={classNames(`px-3`, !value && `flex min-h-full flex-col`)}
          >
            {value ? (
              <jsxRuntime.Fragment>
                <div
                  className="relative w-full"
                  style={{
                    height: `${result2.getTotalSize()}px`,
                  }}
                >
                  {virtualItems.map((item) => {
                    let value2 = items[item.index];
                    return value2 ? (
                      <SidebarContent
                        item={value2}
                        offsetTop={item.start}
                        height={height}
                        slideNumber={item.index + 1}
                        observeVisibility={callback}
                        unobserveVisibility={callback2}
                        onExclusiveSelect={callback4}
                        key={value2.getId()}
                      />
                    ) : null;
                  })}
                </div>
                <div style={result.getDragLineStyle()} className="h-[2px] bg-foreground rounded" />
              </jsxRuntime.Fragment>
            ) : (
              <div className="flex flex-1 flex-col justify-center gap-2 py-4 text-[13px] text-muted-foreground">
                <p className="font-medium text-foreground">
                  <FormattedMessage id="slides.panel.emptyTitle" defaultMessage="No frames yet." />
                </p>
                <p>
                  <FormattedMessage
                    id="slides.panel.emptyDescription"
                    defaultMessage="Add frames to the canvas to see them here as slides. Frames appear in document order and can be reordered by dragging."
                  />
                </p>
              </div>
            )}
          </div>
        </div>
        {value && (
          <div className="p-2 flex gap-1.5">
            <Button
              variant="secondary"
              size="sm"
              className="flex-1 h-8 rounded-[calc(var(--radius-island)-8px)] text-[13px]"
              onClick={() => slidesManager.startPresentation()}
            >
              <PlayIcon className="size-3 mr-1" />
              {` `}
              <FormattedMessage id="slides.panel.present" defaultMessage="Present" />
            </Button>
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <Button
                  variant="secondary"
                  size="sm"
                  className={`flex-1 h-8 rounded-[calc(var(--radius-island)-8px)] px-3 has-[>svg]:px-3 text-[13px]`}
                >
                  <FormattedMessage id="slides.panel.exportPdf" defaultMessage="Export PDF" />
                  <ChevronDownIcon className="ml-auto size-3" />
                </Button>
              </DropdownMenuTrigger>
              <DropdownMenuContent align="start" className="min-w-[10rem]">
                <DropdownMenuItem className="text-[13px]" onSelect={() => callback6(`all`)}>
                  <FormattedMessage id="slides.panel.exportAll" defaultMessage="Export all slides" />
                </DropdownMenuItem>
                <DropdownMenuItem
                  className="text-[13px]"
                  disabled={selectedItems.length === 0}
                  onSelect={() => callback6(`selected`)}
                >
                  <FormattedMessage
                    id="slides.panel.exportSelected"
                    defaultMessage="Export selected slides ({count})"
                    values={{
                      count: selectedItems.length,
                    }}
                  />
                </DropdownMenuItem>
              </DropdownMenuContent>
            </DropdownMenu>
          </div>
        )}
      </div>
    </ErrorBoundary>
  );
}

export { PagePanel };
