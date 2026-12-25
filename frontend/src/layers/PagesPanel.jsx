import {
  BCn,
  BasePopoverPopup,
  BasePopoverPortal,
  BasePopoverPositioner,
  ContextMenu,
  ErrorBoundary,
  ExamplePrompts,
  HCn,
  HintRoot,
  HintTrigger,
  PlusIcon,
  React,
  ScrollRoot,
  ScrollThumb,
  ScrollViewport,
  Scrollbar,
  Tooltip,
  UCn,
  _un,
  classNames,
  d_t,
  defineMessages,
  gun,
  p_t,
  platform,
  q_t,
  useDialogHost,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function PanelSection({ kind, title, children }) {
  return (
    <div
      className={classNames(
        `flex flex-shrink-0 items-center justify-between gap-2 border-zinc-200 pl-2.5 pr-3 @min-[240px]:pl-4 dark:border-zinc-700/50`,
        GCn(kind),
      )}
    >
      <h2 className="min-w-0 truncate text-[13px] font-medium text-foreground/80 dark:text-foreground">
        {title}
      </h2>
      {children}
    </div>
  );
}

function GCn(arg1) {
  switch (arg1) {
    case 0:
      return `h-12 border-b pb-1`;
    case 1:
      return `h-9 pt-3`;
    default:
      throw Error(`Unhandled sidebar header kind: ${arg1}`);
  }
}

var KCn = (function (arg1) {
  arg1[(arg1.Sidebar = 0)] = `Sidebar`;
  arg1[(arg1.Popover = 1)] = `Popover`;
  return arg1;
})({});
var qCn = `pr-[6px] pl-2.5 @min-[240px]:pl-4 before:absolute before:top-px before:bottom-px before:left-[6px] before:w-[calc(100%-6px*2)] before:rounded`;
var JCn = `h-7 px-2.5 before:absolute before:inset-0 before:rounded-[calc(var(--radius-island)-6px)]`;
function PagesPanel({ placement }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = gun(),
    result2 = BCn(sceneManager),
    [state, setState] = React.useState(void 0),
    [items, setItems] = React.useState([]),
    ref = React.useRef(null),
    ref2 = React.useRef(void 0),
    isReadonly = sceneManager.scenegraph.isReadonly,
    result3 = HCn({
      containerRef: ref,
      items: result2,
      onChange: handleAction,
      activeIndex: result2.indexOf(result),
    }),
    result4 = intl.formatMessage(d_t.label),
    result5 = intl.formatMessage({
      id: `pages.panel.title`,
      defaultMessage: `Pages`,
    });
  function handleAction(arg1) {
    p_t(sceneManager, arg1);
  }
  function handleAction2() {
    let activePage = sceneManager.activePage;
    sceneManager.actions.run(d_t);
    sceneManager.activePage !== activePage && setState(sceneManager.activePage);
  }
  function handleAction3() {
    setState(void 0);
  }
  function handleAction4(arg1) {
    let result6 = xH(arg1.target);
    if (result6 == null) {
      arg1.preventDefault();
      arg1.stopPropagation();
      return;
    }
    let items2 = [];
    if (result3.isSelected(result6))
      for (let number = 0; number < result2.length; number++)
        result3.isSelected(number) && items2.push(result2[number]);
    else
      (result3.selectIndex(result6),
        sceneManager.selectionManager.clearSelection(),
        items2.push(result2[result6]));
    setItems(q_t(sceneManager, items2, () => setState(items2[0])));
  }
  function handleAction5() {
    let activeElement = document.activeElement;
    return !(activeElement instanceof HTMLInputElement && ref.current?.contains(activeElement) === true);
  }
  function handleAction6(arg1) {
    ref2.current = {
      x: arg1.clientX,
      y: arg1.clientY,
    };
    arg1.button === 0 &&
      (arg1.metaKey || arg1.ctrlKey || arg1.shiftKey) &&
      xH(arg1.target) != null &&
      sceneManager.selectionManager.clearSelection();
  }
  function handleAction7(arg1) {
    let value5 = ref2.current;
    if (
      ((ref2.current = void 0),
      (value5 != null && Math.hypot(arg1.clientX - value5.x, arg1.clientY - value5.y) >= 4) ||
        arg1.metaKey ||
        arg1.ctrlKey ||
        arg1.shiftKey)
    )
      return;
    let result6 = xH(arg1.target);
    result6 != null && result2[result6] !== state && sceneManager.setActivePage(result2[result6]);
  }
  function handleAction8(arg1) {
    let result6 = xH(arg1.target);
    result6 != null && !isReadonly && setState(result2[result6]);
  }
  let value, value2, value3, value4;
  switch (placement) {
    case 0:
      ((value = (
        <PanelSection kind={UCn.Panel} title={result5}>
          {isReadonly ? (
            void 0
          ) : (
            <Tooltip content={result4}>
              <button
                type="button"
                aria-label={result4}
                onClick={handleAction2}
                className="flex size-6 items-center justify-center rounded text-foreground/60 outline-none hover:bg-foreground/6 hover:text-foreground focus-visible:ring-[3px] focus-visible:ring-ring/50"
              >
                <PlusIcon className="size-3.5" />
              </button>
            </Tooltip>
          )}
        </PanelSection>
      )),
        (value3 = `max-h-[180px] outline-none`),
        (value4 = `py-1.5`));
      break;
    case 1:
      (isReadonly ||
        (value2 = (
          <div className="pb-1">
            <div className="mx-2.5 mb-1 h-px bg-border" />
            <button
              type="button"
              onClick={handleAction2}
              className={classNames(
                JCn,
                `relative flex w-full items-center gap-1.5 text-xs text-foreground/70 outline-none hover:text-foreground hover:before:bg-foreground/5 dark:hover:before:bg-foreground/10 focus-visible:before:ring-2 focus-visible:before:ring-ring`,
              )}
            >
              <PlusIcon className="relative size-3.5 shrink-0" />
              <span className="relative">{result4}</span>
            </button>
          </div>
        )),
        (value3 = `max-h-[min(420px,calc(var(--available-height)-var(--spacing)*11))] outline-none`),
        (value4 = `flex flex-col gap-px py-1`));
      break;
    default:
      throw Error(`Unhandled page list placement: ${placement}`);
  }
  return (
    <ErrorBoundary>
      <div className="flex flex-shrink-0 flex-col">
        {value}
        <ContextMenu items={items} onContextMenuCapture={handleAction4} finalFocus={handleAction5}>
          <ScrollRoot className="relative">
            <ScrollViewport className={value3}>
              <div
                ref={ref}
                className={value4}
                onPointerDownCapture={handleAction6}
                onClick={handleAction7}
                onDoubleClick={handleAction8}
              >
                {result2.map((item, index) => (
                  <PageRow
                    placement={placement}
                    page={item}
                    isActive={item === result}
                    isSelected={result3.isSelected(index)}
                    isRenaming={item === state}
                    isDragged={result3.isDragging(index)}
                    dropPosition={result3.getDropPosition(index)}
                    itemProps={result3.getItemProps(index)}
                    handleProps={isReadonly || item === state ? void 0 : result3.getHandleProps(index)}
                    onEndRename={handleAction3}
                    key={item.localID}
                  />
                ))}
              </div>
            </ScrollViewport>
            <Scrollbar
              orientation="vertical"
              className="flex w-[var(--scrollbar-size)] touch-none select-none p-[var(--scrollbar-thumb-inset)] opacity-0 data-[hovering]:opacity-100 data-[scrolling]:opacity-100 hover:bg-[var(--scrollbar-track-hover)]"
            >
              <ScrollThumb className="w-full rounded-full bg-[var(--scrollbar-thumb)] hover:bg-[var(--scrollbar-thumb-active)] active:bg-[var(--scrollbar-thumb-active)]" />
            </Scrollbar>
          </ScrollRoot>
        </ContextMenu>
        {value2}
      </div>
    </ErrorBoundary>
  );
}

function PageRow({
  placement,
  page,
  isActive,
  isSelected,
  isRenaming,
  isDragged,
  dropPosition,
  itemProps,
  handleProps,
  onEndRename,
}) {
  let sceneManager = useSceneManager(),
    ref = React.useRef(false),
    ref2 = React.useRef(null);
  React.useLayoutEffect(() => {
    isActive &&
      ref2.current?.scrollIntoView({
        block: `nearest`,
      });
  }, [isActive]);
  function handleAction(arg1) {
    let result = arg1.currentTarget.value.trim(),
      value6 = ref.current;
    if (
      ((ref.current = false),
      onEndRename(),
      value6 || page.destroyed || result.length === 0 || result === page.name)
    )
      return;
    let result2 = sceneManager.scenegraph.beginUpdate();
    result2 &&
      (result2.update(page, {
        name: result,
      }),
      sceneManager.scenegraph.commitBlock(result2, {
        undo: true,
      }));
  }
  function handleAction2(arg1) {
    arg1.stopPropagation();
    arg1.key === `Enter`
      ? (arg1.preventDefault(), arg1.currentTarget.blur())
      : arg1.key === `Escape` &&
        (arg1.preventDefault(), (ref.current = true), arg1.currentTarget.blur());
  }
  let value, value2, value3, value4;
  switch (placement) {
    case 0:
      ((value = qCn),
        (value2 = `inset-y-px right-[6px] left-[6px] rounded pr-1 pl-[3px] @min-[240px]:pl-[9px]`),
        (value3 = `before:bg-foreground/8 dark:before:bg-foreground/10`),
        (value4 = `hover:before:bg-foreground/6`));
      break;
    case 1:
      ((value = JCn),
        (value2 = `inset-0 rounded-[calc(var(--radius-island)-6px)] px-[9px]`),
        (value3 = `font-[550] before:bg-foreground/8 dark:before:bg-foreground/12`),
        (value4 = `hover:before:bg-foreground/5 dark:hover:before:bg-foreground/10`));
      break;
    default:
      throw Error(`Unhandled page list placement: ${placement}`);
  }
  let value5;
  value5 = isSelected
    ? `text-blue-700 before:bg-blue-500/18 dark:text-blue-200`
    : isActive
      ? value3
      : value4;
  return (
    <div
      ref={ref2}
      {...itemProps}
      {...handleProps}
      className={classNames(
        `relative flex h-7 touch-pan-y select-none items-center whitespace-nowrap text-xs text-foreground`,
        value,
        value5,
        isDragged && `opacity-50`,
      )}
    >
      <div className={classNames(`relative grid min-w-0`, isRenaming && `invisible`)}>
        <span className="col-start-1 row-start-1 truncate">{page.name}</span>
        <span aria-hidden className="invisible col-start-1 row-start-1 truncate font-[550]">
          {page.name}
        </span>
      </div>
      {isRenaming ? (
        <input
          ref={ZCn}
          defaultValue={page.name}
          type="text"
          aria-label={page.name}
          onBlur={handleAction}
          onKeyDown={handleAction2}
          className={classNames(
            `absolute border border-blue-500 bg-background text-xs text-foreground outline-none`,
            value2,
          )}
        />
      ) : (
        void 0
      )}
      {dropPosition == null ? (
        void 0
      ) : (
        <div
          className={classNames(
            `pointer-events-none absolute right-[6px] left-[6px] h-0.5 rounded-full bg-blue-500`,
            dropPosition === `above` ? `-top-px` : `-bottom-px`,
          )}
        />
      )}
    </div>
  );
}

function ZCn(arg1) {
  arg1 != null && (arg1.focus(), arg1.select());
}

function xH(arg1) {
  let result = arg1.closest(`[data-reorder-index]`);
  if (result != null) return Number(result.getAttribute(`data-reorder-index`));
}

var QCn = defineMessages({
  trigger: {
    id: `pages.switcher.trigger`,
    defaultMessage: `Pages`,
  },
});
var $Cn = {
  side: `none`,
  fallbackAxisSide: `none`,
};
function PagesButton() {
  let intl = useIntl(),
    result = _un(),
    dialogHost = useDialogHost(),
    ref = React.useRef(null),
    [open, setOpen] = React.useState(false),
    [initialFocus, setInitialFocus] = React.useState(false);
  function handleAction(arg1) {
    arg1.button === 0 &&
      (arg1.preventDefault(),
      open
        ? setOpen(false)
        : (setInitialFocus(false),
          setOpen(true),
          window.addEventListener(`pointerup`, handleAction2, {
            once: true,
          })));
  }
  function handleAction2(arg1) {
    let result2 = document.elementFromPoint(arg1.clientX, arg1.clientY),
      value = ref.current;
    if (result2 == null || value == null || !value.contains(result2)) return;
    let result3 = result2.closest(`[data-reorder-index]`);
    result3 == null ? result2.closest(`button`)?.click() : (result3.click(), setOpen(false));
  }
  function handleAction3(arg1) {
    arg1.detail === 0 && (setInitialFocus(true), setOpen(!open));
  }
  function handleAction4(arg1, arg2) {
    arg2.reason !== `trigger-press` && setOpen(arg1);
  }
  return (
    <div className="page-switcher relative flex items-center rounded-island island-shine bg-island p-0.5 select-none pointer-events-auto">
      <HintRoot open={open} onOpenChange={handleAction4}>
        <HintTrigger
          aria-label={intl.formatMessage(QCn.trigger)}
          className="flex h-7 max-w-48 items-center px-2.5 text-xs text-zinc-800 outline-none hover:bg-foreground/5 focus-visible:ring-2 focus-visible:ring-ring data-[popup-open]:bg-foreground/5 dark:text-zinc-100 dark:hover:bg-foreground/10 dark:data-[popup-open]:bg-foreground/10"
          onPointerDown={handleAction}
          onClick={handleAction3}
        >
          <span className="min-w-0 truncate">{result}</span>
        </HintTrigger>
        <BasePopoverPortal container={dialogHost ?? void 0}>
          <BasePopoverPositioner
            side="top"
            align="start"
            sideOffset={8}
            collisionPadding={8}
            collisionAvoidance={$Cn}
            className="z-50 outline-none"
          >
            <BasePopoverPopup
              ref={ref}
              initialFocus={initialFocus}
              finalFocus={false}
              data-pencil-allow-canvas-clipboard
              className="island-shine pointer-events-auto relative flex w-max before:z-10! min-w-40 max-w-72 origin-[var(--transform-origin)] flex-col overflow-hidden rounded-island bg-island px-1.5 py-0.5 text-foreground shadow-[0_4px_16px_#0000000d] outline-none transition-[transform,scale,opacity] data-[ending-style]:scale-95 data-[ending-style]:opacity-0 data-[starting-style]:scale-95 data-[starting-style]:opacity-0"
            >
              <PagesPanel placement={KCn.Popover} />
            </BasePopoverPopup>
          </BasePopoverPositioner>
        </BasePopoverPortal>
      </HintRoot>
    </div>
  );
}

function AgentInputPanel({
  clearance,
  chatManager,
  isWelcomeDocument,
  isAgentPanelVisible,
  promptsPosition,
  onSubmitPrompt,
}) {
  let value =
    (platform.isVSCode || (platform.isElectron && chatManager != null)) &&
    !(platform.isElectron && isAgentPanelVisible);
  return (
    <div
      data-canvas-bottom-control="pages"
      style={{ "--composer-clearance": clearance ? clearance + "px" : undefined }}
      className="pointer-events-none absolute right-[132px] bottom-2 left-2 z-40 flex items-end gap-3"
    >
      <PagesButton />
      {value ? (
        <ExamplePrompts
          chatManager={chatManager}
          isWelcomeDocument={isWelcomeDocument}
          position={promptsPosition}
          onSubmit={onSubmitPrompt}
        />
      ) : (
        void 0
      )}
    </div>
  );
}

var nwn = defineMessages({
  zoomTo: {
    id: `zoom.zoomTo`,
    defaultMessage: `Zoom to {percent, number, ::percent}`,
  },
});
var rwn = `island-shine pointer-events-auto relative flex min-w-48 origin-[var(--transform-origin)] flex-col gap-px rounded-island bg-island p-1.5 text-foreground shadow-[0_4px_16px_#0000000d] outline-none transition-[transform,scale,opacity] data-[ending-style]:scale-95 data-[ending-style]:opacity-0 data-[starting-style]:scale-95 data-[starting-style]:opacity-0`;
var iwn = `relative flex h-7 cursor-default select-none items-center gap-4 px-2.5 text-xs text-foreground outline-none before:absolute before:inset-0 before:rounded-[calc(var(--radius-island)-6px)] data-[highlighted]:before:bg-foreground/5 dark:data-[highlighted]:before:bg-foreground/10`;

export { AgentInputPanel, KCn, PagesPanel, PanelSection, iwn, nwn, rwn };
