import {
  Dh,
  MarkdownContext,
  React,
  SJ,
  fer,
  ger,
  jsxRuntime,
  mer,
  ner,
  per,
  ter,
  vJ,
  xJ,
  yJ,
} from "../runtime.js";

var CopyTable = ({ children, className, onCopy, onError, timeout = 2e3 }) => {
  let result = yJ(),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    ref = React.useRef(null),
    ref2 = React.useRef(0),
    { isAnimating } = React.useContext(MarkdownContext),
    result2 = SJ(),
    handleAction = async (arg1) => {
      var value2;
      if (
        typeof window > `u` ||
        !((value2 = navigator == null ? void 0 : navigator.clipboard) != null && value2.write)
      )
        onError?.(Error(`Clipboard API not available`));
      else
        try {
          let value3 = ref.current?.closest(`[data-streamdown="table-wrapper"]`)?.querySelector(`table`);
          if (!value3) {
            onError?.(Error(`Table not found`));
            return;
          }
          let result4 = fer(value3),
            result5 = (
              {
                csv: per,
                tsv: mer,
                md: ger,
              }[arg1] || ger
            )(result4),
            value4 = new ClipboardItem({
              "text/plain": new Blob([result5], {
                type: `text/plain`,
              }),
              "text/html": new Blob([value3.outerHTML], {
                type: `text/html`,
              }),
            });
          await navigator.clipboard.write([value4]);
          setState2(true);
          setState(false);
          onCopy?.(arg1);
          ref2.current = window.setTimeout(() => setState2(false), timeout);
        } catch (error) {
          onError?.(error);
        }
    };
  React.useEffect(() => {
    let handleAction2 = (arg1) => {
      let result4 = arg1.composedPath();
      ref.current && !result4.includes(ref.current) && setState(false);
    };
    document.addEventListener(`mousedown`, handleAction2);
    return () => {
      document.removeEventListener(`mousedown`, handleAction2);
      window.clearTimeout(ref2.current);
    };
  }, []);
  let result3 = xJ(),
    value = state2 ? result3.CheckIcon : result3.CopyIcon;
  return (
    <div className={result(`relative`)} ref={ref}>
      <button
        className={result(
          `cursor-pointer p-1 text-muted-foreground transition-all hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
          className,
        )}
        disabled={isAnimating}
        onClick={() => setState(!state)}
        title={result2.copyTable}
        type="button"
      >
        {children ??
          jsxRuntime.jsx(value, {
            height: 14,
            width: 14,
          })}
      </button>
      {state ? (
        <div
          className={result(
            `absolute top-full right-0 z-20 mt-1 min-w-[120px] overflow-hidden rounded-md border border-border bg-background shadow-lg`,
          )}
        >
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`md`)}
            title={result2.copyTableAsMarkdown}
            type="button"
          >
            {result2.tableFormatMarkdown}
          </button>
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`csv`)}
            title={result2.copyTableAsCsv}
            type="button"
          >
            {result2.tableFormatCsv}
          </button>
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`tsv`)}
            title={result2.copyTableAsTsv}
            type="button"
          >
            {result2.tableFormatTsv}
          </button>
        </div>
      ) : null}
    </div>
  );
};
var DownloadTable = ({ children, className, onDownload, onError }) => {
  let result = yJ(),
    [state, setState] = React.useState(false),
    ref = React.useRef(null),
    { isAnimating } = React.useContext(MarkdownContext),
    result2 = SJ(),
    result3 = xJ(),
    handleAction = (arg1) => {
      try {
        let value = ref.current?.closest(`[data-streamdown="table-wrapper"]`)?.querySelector(`table`);
        if (!value) {
          onError?.(Error(`Table not found`));
          return;
        }
        let result4 = fer(value),
          value2 = arg1 === `csv` ? per(result4) : ger(result4);
        vJ(
          `table.${arg1 === `csv` ? `csv` : `md`}`,
          value2,
          arg1 === `csv` ? `text/csv` : `text/markdown`,
        );
        setState(false);
        onDownload?.(arg1);
      } catch (error) {
        onError?.(error);
      }
    };
  React.useEffect(() => {
    let handleAction2 = (arg1) => {
      let result4 = arg1.composedPath();
      ref.current && !result4.includes(ref.current) && setState(false);
    };
    document.addEventListener(`mousedown`, handleAction2);
    return () => {
      document.removeEventListener(`mousedown`, handleAction2);
    };
  }, []);
  return (
    <div className={result(`relative`)} ref={ref}>
      <button
        className={result(
          `cursor-pointer p-1 text-muted-foreground transition-all hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
          className,
        )}
        disabled={isAnimating}
        onClick={() => setState(!state)}
        title={result2.downloadTable}
        type="button"
      >
        {children ?? <result3.DownloadIcon size={14} />}
      </button>
      {state ? (
        <div
          className={result(
            `absolute top-full right-0 z-20 mt-1 min-w-[120px] overflow-hidden rounded-md border border-border bg-background shadow-lg`,
          )}
        >
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`csv`)}
            title={result2.downloadTableAsCsv}
            type="button"
          >
            {result2.tableFormatCsv}
          </button>
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`markdown`)}
            title={result2.downloadTableAsMarkdown}
            type="button"
          >
            {result2.tableFormatMarkdown}
          </button>
        </div>
      ) : null}
    </div>
  );
};
var TableFullscreen = ({ children, className, showCopy = true, showDownload = true }) => {
  let { Maximize2Icon: Maximize2Icon2, XIcon: XIcon2 } = xJ(),
    result = yJ(),
    [state, setState] = React.useState(false),
    { isAnimating } = React.useContext(MarkdownContext),
    result2 = SJ(),
    handleClick = () => {
      setState(true);
    },
    handleClick2 = () => {
      setState(false);
    };
  React.useEffect(() => {
    if (state) {
      ter();
      let handleAction = (arg1) => {
        arg1.key === `Escape` && setState(false);
      };
      document.addEventListener(`keydown`, handleAction);
      return () => {
        document.removeEventListener(`keydown`, handleAction);
        ner();
      };
    }
  }, [state]);
  return (
    <jsxRuntime.Fragment>
      <button
        className={result(
          `cursor-pointer p-1 text-muted-foreground transition-all hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
          className,
        )}
        disabled={isAnimating}
        onClick={handleClick}
        title={result2.viewFullscreen}
        type="button"
      >
        <Maximize2Icon2 size={14} />
      </button>
      {state
        ? (0, Dh.createPortal)(
            <div
              aria-label={result2.viewFullscreen}
              aria-modal="true"
              className={result(`fixed inset-0 z-50 flex flex-col bg-background`)}
              data-streamdown="table-fullscreen"
              onClick={handleClick2}
              onKeyDown={(event) => {
                event.key === `Escape` && handleClick2();
              }}
              role="dialog"
            >
              <div
                className={result(`flex h-full flex-col`)}
                onClick={(event) => event.stopPropagation()}
                onKeyDown={(event) => event.stopPropagation()}
                role="presentation"
              >
                <div className={result(`flex items-center justify-end gap-1 p-4`)}>
                  {showCopy ? <CopyTable /> : null}
                  {showDownload ? <DownloadTable /> : null}
                  <button
                    className={result(
                      `rounded-md p-1 text-muted-foreground transition-all hover:bg-muted hover:text-foreground`,
                    )}
                    onClick={handleClick2}
                    title={result2.exitFullscreen}
                    type="button"
                  >
                    <XIcon2 size={20} />
                  </button>
                </div>
                <div
                  className={result(
                    `flex-1 overflow-auto p-4 pt-0 [&_thead]:sticky [&_thead]:top-0 [&_thead]:z-10`,
                  )}
                >
                  <table
                    className={result(`w-full border-collapse border border-border`)}
                    data-streamdown="table"
                  >
                    {children}
                  </table>
                </div>
              </div>
            </div>,
            document.body,
          )
        : null}
    </jsxRuntime.Fragment>
  );
};
var MarkdownTable = ({
  children,
  className,
  showControls,
  showCopy = true,
  showDownload = true,
  showFullscreen = true,
  ...rest
}) => {
  let result = yJ(),
    value = showControls && showCopy,
    value2 = showControls && showDownload,
    value3 = showControls && showFullscreen,
    value4 = value || value2 || value3;
  return (
    <div
      className={result(`my-4 flex flex-col gap-2 rounded-lg border border-border bg-sidebar p-2`)}
      data-streamdown="table-wrapper"
    >
      {value4 ? (
        <div className={result(`flex items-center justify-end gap-1`)}>
          {value ? <CopyTable /> : null}
          {value2 ? <DownloadTable /> : null}
          {value3 ? (
            <TableFullscreen showCopy={value} showDownload={value2}>
              {children}
            </TableFullscreen>
          ) : null}
        </div>
      ) : null}
      <div
        className={result(
          `border-collapse overflow-x-auto overflow-y-auto rounded-md border border-border bg-background`,
        )}
      >
        <table
          className={result(`w-full divide-y divide-border`, className)}
          data-streamdown="table"
          {...rest}
        >
          {children}
        </table>
      </div>
    </div>
  );
};
var xer = /startLine=(\d+)/;
var Ser = /\bnoLineNumbers\b/;

export { MarkdownTable, Ser, xer };
