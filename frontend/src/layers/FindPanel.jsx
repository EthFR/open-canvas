import {
  $C,
  ATn,
  BCn,
  DTn,
  FormattedMessage,
  LoaderCircleIcon,
  OTn,
  PI,
  React,
  ScrollContent,
  ScrollRoot,
  ScrollThumb,
  ScrollViewport,
  Scrollbar,
  SearchIcon,
  SearchXIcon,
  ToggleGroup,
  ToolbarToggle,
  Tooltip,
  XIcon,
  classNames,
  h7,
  iL,
  jTn,
  jdn,
  jsxRuntime,
  kTn,
  oU,
  oyt,
  syt,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function FindPanel({ openRequest }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    documentSearch = sceneManager.documentSearch,
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    result = BCn(sceneManager);
  React.useSyncExternalStore(documentSearch.subscribe, documentSearch.getVersion);
  let ref3 = React.useRef(documentSearch.resultsQuery),
    effectEvent = React.useEffectEvent(() => {
      let results2 = documentSearch.results,
        value2 = documentSearch.resultsQuery !== ref3.current;
      ref3.current = documentSearch.resultsQuery;
      sceneManager.canvasSpotlight.setMarked(results2);
      documentSearch.current ??
        (value2 && results2.length > 0 ? handleAction(0) : sceneManager.canvasSpotlight.clearFocus());
    });
  React.useEffect(() => {
    sceneManager.canvasSpotlight.setMarked(documentSearch.results);
    documentSearch.current != null && sceneManager.canvasSpotlight.setFocused(documentSearch.current);
    let result6 = documentSearch.subscribe(effectEvent);
    return () => {
      result6();
      sceneManager.canvasSpotlight.clearFocus();
      sceneManager.canvasSpotlight.setMarked(void 0);
      sceneManager.setHighlight();
    };
  }, [sceneManager, documentSearch]);
  let results = documentSearch.results,
    result2 = PI({
      count: results.length,
      getScrollElement: () => ref2.current,
      estimateSize: () => OTn,
      overscan: kTn,
      paddingStart: oU,
      paddingEnd: oU,
      scrollPaddingStart: oU,
      scrollPaddingEnd: oU,
    });
  React.useLayoutEffect(() => {
    openRequest > 0 &&
      (ref.current?.focus(),
      ref.current?.select(),
      documentSearch.currentIndex !== -1 &&
        result2.scrollToIndex(documentSearch.currentIndex, {
          align: `center`,
        }));
  }, [openRequest, documentSearch, result2]);
  function handleAction(arg1) {
    let value2 = documentSearch.results[arg1];
    value2 == null ||
      value2.destroyed ||
      (sceneManager.showPageOf(value2),
      documentSearch.setCurrent(arg1),
      sceneManager.canvasSpotlight.focus(value2),
      result2.scrollToIndex(arg1, {
        align: `auto`,
      }));
  }
  function handleAction2(arg1) {
    let value2 = documentSearch.results.length;
    if (value2 === 0) return;
    let currentIndex2 = documentSearch.currentIndex;
    handleAction(
      currentIndex2 === -1 && arg1 < 0 ? value2 - 1 : (currentIndex2 + arg1 + value2) % value2,
    );
  }
  function handleAction3() {
    documentSearch.close();
  }
  function handleAction4() {
    let value2 = documentSearch.current ?? documentSearch.results[0];
    value2 != null &&
      !value2.destroyed &&
      (sceneManager.showPageOf(value2),
      value2 !== sceneManager.canvasSpotlight.focused && sceneManager.canvasSpotlight.focus(value2),
      sceneManager.selectionManager.selectNode(value2));
    handleAction3();
  }
  function handleAction5() {
    documentSearch.setScope($C.Page);
  }
  function handleAction6() {
    documentSearch.setScope($C.Document);
  }
  function handleAction7(arg1) {
    documentSearch.setQuery(arg1.target.value);
  }
  function handleAction8(arg1) {
    if ((arg1.stopPropagation(), !arg1.nativeEvent.isComposing))
      switch (arg1.keyCode) {
        case h7.Enter:
          arg1.target === ref.current && (arg1.preventDefault(), handleAction4());
          break;
        case h7.ArrowDown:
          (arg1.preventDefault(), handleAction2(1));
          break;
        case h7.ArrowUp:
          (arg1.preventDefault(), handleAction2(-1));
          break;
        case h7.Escape:
          (arg1.preventDefault(), handleAction3());
      }
  }
  function handleAction9(arg1) {
    arg1.target !== ref.current && arg1.preventDefault();
  }
  function handleAction10(arg1) {
    let relatedTarget = arg1.relatedTarget;
    !(relatedTarget instanceof Node && arg1.currentTarget.contains(relatedTarget)) &&
      document.hasFocus() &&
      handleAction3();
  }
  function handleAction11(arg1) {
    handleAction(arg1);
    ref.current?.focus();
  }
  let currentIndex = documentSearch.currentIndex,
    text = ``;
  results.length > 0 &&
    (text =
      currentIndex === -1
        ? intl.formatMessage(
            {
              id: `find.counter.matches`,
              defaultMessage: `{count, plural, one {# match} other {# matches}}`,
            },
            {
              count: results.length,
            },
          )
        : intl.formatMessage(
            {
              id: `find.counter.position`,
              defaultMessage: `{current} of {total}`,
            },
            {
              current: currentIndex + 1,
              total: results.length,
            },
          ));
  let totalSize = result2.getTotalSize(),
    result3 = Math.min(totalSize, 332),
    value;
  value =
    documentSearch.query.length === 0 ? (
      <div className="px-4 py-6 text-center text-xs text-muted-foreground">
        <FormattedMessage id="find.hint" defaultMessage="Searches names, text, and IDs" />
      </div>
    ) : results.length > 0 ? (
      <ScrollRoot className="relative min-h-0">
        <ScrollViewport
          ref={ref2}
          className="overscroll-contain"
          style={{
            height: `${result3}px`,
          }}
        >
          <ScrollContent>
            <div
              className="relative"
              style={{
                height: `${totalSize}px`,
              }}
            >
              {result2.getVirtualItems().map((item) => (
                <div
                  className="absolute inset-x-0"
                  style={{
                    top: `${item.start}px`,
                    height: `${item.size}px`,
                  }}
                  key={item.key}
                >
                  <FindResult
                    node={results[item.index]}
                    index={item.index}
                    isCurrent={item.index === currentIndex}
                    onClick={handleAction11}
                  />
                </div>
              ))}
            </div>
          </ScrollContent>
        </ScrollViewport>
        <Scrollbar
          orientation="vertical"
          className="my-1.5 flex w-[var(--scrollbar-size)] touch-none select-none p-[var(--scrollbar-thumb-inset)] opacity-0 transition-opacity data-[hovering]:opacity-100 data-[scrolling]:opacity-100"
        >
          <ScrollThumb className="w-full rounded-full bg-[var(--scrollbar-thumb)] hover:bg-[var(--scrollbar-thumb-active)] active:bg-[var(--scrollbar-thumb-active)]" />
        </Scrollbar>
      </ScrollRoot>
    ) : documentSearch.resultsPattern == null ? (
      <div className="flex flex-col items-center gap-2 px-4 py-8 text-center text-xs text-muted-foreground">
        <LoaderCircleIcon className="size-4 animate-spin" />
        <span>
          <FormattedMessage id="find.searching" defaultMessage="Searching…" />
        </span>
      </div>
    ) : (
      <div className="flex flex-col items-center gap-2 px-4 py-8 text-center text-xs text-muted-foreground">
        <SearchXIcon className="size-4" />
        <span className="max-w-full truncate">
          <FormattedMessage
            id="find.noResults"
            defaultMessage="No layers match “{query}”"
            values={{
              query: documentSearch.resultsQuery,
            }}
          />
        </span>
      </div>
    );
  let result4 = intl.formatMessage({
      id: `find.input.placeholder`,
      defaultMessage: `Find layers`,
    }),
    result5 = intl.formatMessage({
      id: `find.close`,
      defaultMessage: `Close`,
    });
  return (
    <div
      className="text-xs"
      onMouseDown={handleAction9}
      onKeyDown={handleAction8}
      onBlur={handleAction10}
    >
      <div className="flex h-11 shrink-0 items-center gap-2.5 pr-3 pl-4">
        <SearchIcon className="size-3.5 shrink-0 text-muted-foreground" />
        <input
          ref={ref}
          type="text"
          spellCheck={false}
          autoComplete="off"
          aria-label={result4}
          placeholder={result4}
          defaultValue={documentSearch.query}
          maxLength={oyt}
          onChange={handleAction7}
          className="h-full min-w-0 flex-1 bg-transparent text-xs outline-none placeholder:text-muted-foreground"
        />
        {text.length > 0 ? (
          <span className="shrink-0 text-xxs text-muted-foreground tabular-nums">{text}</span>
        ) : null}
        <Tooltip
          content={
            <span className="flex items-center gap-1.5">
              {result5}
              <span className="opacity-60">{`esc`}</span>
            </span>
          }
        >
          <button
            type="button"
            aria-label={result5}
            onClick={handleAction3}
            className="flex size-6 shrink-0 items-center justify-center rounded-md text-muted-foreground outline-none hover:bg-control hover:text-foreground focus-visible:focus-ring"
          >
            <XIcon className="size-3.5" />
          </button>
        </Tooltip>
      </div>
      {result.length > 1 ? (
        <fieldset aria-label={intl.formatMessage(DTn.label)} className="mx-3 mb-3 min-w-0">
          <ToggleGroup>
            <ToolbarToggle active={documentSearch.scope === $C.Page} onClick={handleAction5}>
              {intl.formatMessage(DTn.page)}
            </ToolbarToggle>
            <ToolbarToggle active={documentSearch.scope === $C.Document} onClick={handleAction6}>
              {intl.formatMessage(DTn.document)}
            </ToolbarToggle>
          </ToggleGroup>
        </fieldset>
      ) : (
        void 0
      )}
      <div className="border-t border-border">{value}</div>
    </div>
  );
}

function FindResult({ node, index, isCurrent, onClick }) {
  let intl = useIntl(),
    sceneManager = useSceneManager();
  if (node.destroyed) return null;
  let resultsPattern = sceneManager.documentSearch.resultsPattern,
    result = iL(node, intl),
    result2 = jdn(node),
    value = result,
    value2,
    result3 = sceneManager.documentSearch.matchResult(node);
  switch (result3) {
    case syt.Name:
      value = highlightMatches(result, resultsPattern);
      break;
    case syt.Text:
      value = highlightMatches(node.properties.resolved.textContent ?? ``, resultsPattern);
      break;
    case syt.Id:
      value2 = highlightMatches(node.path, resultsPattern);
      break;
    case void 0:
      break;
    default:
      throw Error(`Unhandled search field: ${result3}`);
  }
  value2 == null && sceneManager.documentSearch.scope === $C.Document && (value2 = node.page?.name);
  function handleAction() {
    sceneManager.isOnActivePage(node) && sceneManager.setHighlight(node);
  }
  function handleAction2() {
    sceneManager.highlightedNode === node && sceneManager.setHighlight();
  }
  function handleAction3() {
    onClick(index);
  }
  return (
    <button
      type="button"
      tabIndex={-1}
      onMouseEnter={handleAction}
      onMouseLeave={handleAction2}
      onClick={handleAction3}
      className={classNames(
        `mx-1.5 flex h-full w-[calc(100%-12px)] cursor-default select-none items-center gap-2.5 rounded-md px-2.5 text-left text-xs outline-none`,
        isCurrent ? `bg-accent-active text-white` : `text-foreground hover:bg-accent`,
      )}
    >
      {jsxRuntime.jsx(result2, {
        className: classNames(`size-3.5 shrink-0`, isCurrent ? `text-white` : `text-muted-foreground`),
      })}
      <span className="min-w-0 flex-1 truncate">{value}</span>
      {value2 == null ? null : (
        <span
          className={classNames(
            `max-w-[45%] shrink-0 truncate text-xxs`,
            isCurrent ? `text-white/70` : `text-muted-foreground`,
          )}
        >
          {value2}
        </span>
      )}
    </button>
  );
}

function highlightMatches(arg1, arg2) {
  if (arg2 == null) return arg1;
  let result = arg2.exec(arg1);
  if (result == null) return arg1;
  let index = result.index,
    value = index + result[0].length,
    result2 = arg1.slice(0, index);
  index > ATn && (result2 = `…${arg1.slice(index - ATn, index)}`);
  return (
    <jsxRuntime.Fragment>
      {result2}
      <mark className="bg-transparent text-inherit underline decoration-current/50 underline-offset-2">
        {arg1.slice(index, value)}
      </mark>
      {arg1.slice(value, value + jTn)}
    </jsxRuntime.Fragment>
  );
}

function ITn() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`actionStateChangeDebounced`, arg1),
        () => {
          sceneManager.eventEmitter.off(`actionStateChangeDebounced`, arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => sceneManager.actions.getState());
}

function sU(arg1) {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg12) => (
        sceneManager.eventEmitter.on(`actionStateChangeDebounced`, arg12),
        () => {
          sceneManager.eventEmitter.off(`actionStateChangeDebounced`, arg12);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => arg1.enabled(sceneManager.actions.getState()));
}

var cU = (function (arg1) {
  arg1[(arg1.Regular = 0)] = `Regular`;
  arg1[(arg1.Fill = 1)] = `Fill`;
  return arg1;
})({});
function LTn(arg1) {
  switch (arg1) {
    case 0:
      return `size-6 shrink-0 self-center rounded-sm`;
    case 1:
      return `h-full flex-1 first:rounded-l-sm last:rounded-r-sm`;
    default:
      throw Error(`Unknown icon button size: "${arg1}"`);
  }
}

export { FindPanel, ITn, LTn, cU, sU };
