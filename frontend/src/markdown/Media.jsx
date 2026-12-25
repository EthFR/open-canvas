import {
  $$n,
  Dh,
  MarkdownContext,
  MermaidDiagram,
  React,
  SJ,
  jsxRuntime,
  vJ,
  xJ,
  yJ,
} from "../runtime.js";

var MarkdownImage = ({ node, className, src, alt: alt2, onLoad, onError, ...rest }) => {
  let { DownloadIcon: DownloadIcon2 } = xJ(),
    result = yJ(),
    ref = React.useRef(null),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    result2 = SJ(),
    value = rest.width != null || rest.height != null,
    value2 = (state || value) && !state2,
    value3 = state2 && !value;
  React.useEffect(() => {
    let value4 = ref.current;
    if (value4 != null && value4.complete) {
      let value5 = value4.naturalWidth > 0;
      setState(value5);
      setState2(!value5);
    }
  }, []);
  let callback = React.useCallback(
      (arg1) => {
        setState(true);
        setState2(false);
        onLoad?.(arg1);
      },
      [onLoad],
    ),
    callback2 = React.useCallback(
      (arg1) => {
        setState(false);
        setState2(true);
        onError?.(arg1);
      },
      [onError],
    ),
    handleClick = async () => {
      if (src)
        try {
          let value4 = await (await fetch(src)).blob(),
            value5 = new URL(src, window.location.origin).pathname.split(`/`).pop() || ``,
            result3 = value5.split(`.`).pop(),
            value6 = value5.includes(`.`) && result3 !== void 0 && result3.length <= 4,
            text = ``;
          if (value6) text = value5;
          else {
            let type = value4.type,
              text2 = `png`;
            type.includes(`jpeg`) || type.includes(`jpg`)
              ? (text2 = `jpg`)
              : type.includes(`png`)
                ? (text2 = `png`)
                : type.includes(`svg`)
                  ? (text2 = `svg`)
                  : type.includes(`gif`)
                    ? (text2 = `gif`)
                    : type.includes(`webp`) && (text2 = `webp`);
            text = `${(alt2 || value5 || `image`).replace($$n, ``)}.${text2}`;
          }
          vJ(text, value4, value4.type);
        } catch {
          window.open(src, `_blank`);
        }
    };
  return src ? (
    <div className={result(`group relative my-4 inline-block`)} data-streamdown="image-wrapper">
      <img
        alt={alt2}
        className={result(`max-w-full rounded-lg`, value3 && `hidden`, className)}
        data-streamdown="image"
        onError={callback2}
        onLoad={callback}
        ref={ref}
        src={src}
        {...rest}
      />
      {value3 && (
        <span
          className={result(`text-muted-foreground text-xs italic`)}
          data-streamdown="image-fallback"
        >
          {result2.imageNotAvailable}
        </span>
      )}
      <div
        className={result(
          `pointer-events-none absolute inset-0 hidden rounded-lg bg-black/10 group-hover:block`,
        )}
      />
      {value2 && (
        <button
          className={result(
            `absolute right-2 bottom-2 flex h-8 w-8 cursor-pointer items-center justify-center rounded-md border border-border bg-background/90 shadow-sm backdrop-blur-sm transition-all duration-200 hover:bg-background`,
            `opacity-0 group-hover:opacity-100`,
          )}
          onClick={handleClick}
          title={result2.downloadImage}
          type="button"
        >
          <DownloadIcon2 size={14} />
        </button>
      )}
    </div>
  ) : null;
};
var CJ = 0;
var ter = () => {
  CJ += 1;
  CJ === 1 && (document.body.style.overflow = `hidden`);
};
var ner = () => {
  CJ = Math.max(0, CJ - 1);
  CJ === 0 && (document.body.style.overflow = ``);
};
var LinkSafetyModal = ({ url, isOpen, onClose, onConfirm }) => {
  let {
      CheckIcon: CheckIcon2,
      CopyIcon: CopyIcon2,
      ExternalLinkIcon: ExternalLinkIcon2,
      XIcon: XIcon2,
    } = xJ(),
    result = yJ(),
    [state, setState] = React.useState(false),
    result2 = SJ(),
    callback = React.useCallback(async () => {
      try {
        await navigator.clipboard.writeText(url);
        setState(true);
        setTimeout(() => setState(false), 2e3);
      } catch {}
    }, [url]),
    callback2 = React.useCallback(() => {
      onConfirm();
      onClose();
    }, [onConfirm, onClose]);
  React.useEffect(() => {
    if (isOpen) {
      ter();
      let handleAction = (arg1) => {
        arg1.key === `Escape` && onClose();
      };
      document.addEventListener(`keydown`, handleAction);
      return () => {
        document.removeEventListener(`keydown`, handleAction);
        ner();
      };
    }
  }, [isOpen, onClose]);
  return isOpen ? (
    <div
      className={result(
        `fixed inset-0 z-50 flex items-center justify-center bg-background/50 backdrop-blur-sm`,
      )}
      data-streamdown="link-safety-modal"
      onClick={onClose}
      onKeyDown={(event) => {
        event.key === `Escape` && onClose();
      }}
      role="button"
      tabIndex={0}
    >
      <div
        className={result(
          `relative mx-4 flex w-full max-w-md flex-col gap-4 rounded-xl border bg-background p-6 shadow-lg`,
        )}
        onClick={(event) => event.stopPropagation()}
        onKeyDown={(event) => event.stopPropagation()}
        role="presentation"
      >
        <button
          className={result(
            `absolute top-4 right-4 rounded-md p-1 text-muted-foreground transition-all hover:bg-muted hover:text-foreground`,
          )}
          onClick={onClose}
          title={result2.close}
          type="button"
        >
          <XIcon2 size={16} />
        </button>
        <div className={result(`flex flex-col gap-2`)}>
          <div className={result(`flex items-center gap-2 font-semibold text-lg`)}>
            <ExternalLinkIcon2 size={20} />
            <span>{result2.openExternalLink}</span>
          </div>
          <p className={result(`text-muted-foreground text-sm`)}>{result2.externalLinkWarning}</p>
        </div>
        <div
          className={result(
            `break-all rounded-md bg-muted p-3 font-mono text-sm`,
            url.length > 100 && `max-h-32 overflow-y-auto`,
          )}
        >
          {url}
        </div>
        <div className={result(`flex gap-2`)}>
          <button
            className={result(
              `flex flex-1 items-center justify-center gap-2 rounded-md border bg-background px-4 py-2 font-medium text-sm transition-all hover:bg-muted`,
            )}
            onClick={callback}
            type="button"
          >
            {state ? (
              <jsxRuntime.Fragment>
                <CheckIcon2 size={14} />
                <span>{result2.copied}</span>
              </jsxRuntime.Fragment>
            ) : (
              <jsxRuntime.Fragment>
                <CopyIcon2 size={14} />
                <span>{result2.copyLink}</span>
              </jsxRuntime.Fragment>
            )}
          </button>
          <button
            className={result(
              `flex flex-1 items-center justify-center gap-2 rounded-md bg-primary px-4 py-2 font-medium text-primary-foreground text-sm transition-all hover:bg-primary/90`,
            )}
            onClick={callback2}
            type="button"
          >
            <ExternalLinkIcon2 size={14} />
            <span>{result2.openLink}</span>
          </button>
        </div>
      </div>
    </div>
  ) : null;
};
var LinkPreview = (0, React.createContext)(null);
var aer = () => React.useContext(LinkPreview);
var oer = () => aer()?.code ?? null;
var ser = () => aer()?.mermaid ?? null;
var cer = (arg1) => {
  var value;
  let result = aer();
  return result != null &&
    result.renderers &&
    arg1 &&
    (value = result.renderers.find((item) =>
      Array.isArray(item.language) ? item.language.includes(arg1) : item.language === arg1,
    )) != null
    ? value
    : null;
};
var ler = (arg1, arg2) =>
  new Promise((arg12, arg22) => {
    let value = `data:image/svg+xml;base64,` + btoa(unescape(encodeURIComponent(arg1))),
      value2 = new Image();
    value2.crossOrigin = `anonymous`;
    value2.onload = () => {
      let result = document.createElement(`canvas`),
        value3 = value2.width * 5,
        value4 = value2.height * 5;
      result.width = value3;
      result.height = value4;
      let context = result.getContext(`2d`);
      context
        ? (context.drawImage(value2, 0, 0, value3, value4),
          result.toBlob((arg13) => {
            arg13 ? arg12(arg13) : arg22(Error(`Failed to create PNG blob`));
          }, `image/png`))
        : arg22(Error(`Failed to create 2D canvas context for PNG export`));
    };
    value2.onerror = () => arg22(Error(`Failed to load SVG image`));
    value2.src = value;
  });
var DiagramActions = ({ chart, children, className, onDownload, config, onError }) => {
  let result = yJ(),
    [state, setState] = React.useState(false),
    ref = React.useRef(null),
    { isAnimating } = React.useContext(MarkdownContext),
    result2 = xJ(),
    result3 = ser(),
    result4 = SJ(),
    handleAction = async (arg1) => {
      try {
        if (arg1 === `mmd`) {
          vJ(`diagram.mmd`, chart, `text/plain`);
          setState(false);
          onDownload?.(arg1);
          return;
        }
        if (!result3) {
          onError?.(Error(`Mermaid plugin not available`));
          return;
        }
        let mermaid = result3.getMermaid(config),
          result5 = chart
            .split(``)
            .reduce((total, item) => ((total << 5) - total + item.charCodeAt(0)) | 0, 0),
          text = `mermaid-${Math.abs(result5)}-${Date.now()}-${Math.random().toString(36).substring(2, 9)}`,
          { svg } = await mermaid.render(text, chart);
        if (!svg) {
          onError?.(Error(`SVG not found. Please wait for the diagram to render.`));
          return;
        }
        if (arg1 === `svg`) {
          vJ(`diagram.svg`, svg, `image/svg+xml`);
          setState(false);
          onDownload?.(arg1);
          return;
        }
        if (arg1 === `png`) {
          vJ(`diagram.png`, await ler(svg), `image/png`);
          onDownload?.(arg1);
          setState(false);
          return;
        }
      } catch (error) {
        onError?.(error);
      }
    };
  React.useEffect(() => {
    let handleAction2 = (arg1) => {
      let result5 = arg1.composedPath();
      ref.current && !result5.includes(ref.current) && setState(false);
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
        title={result4.downloadDiagram}
        type="button"
      >
        {children ?? <result2.DownloadIcon size={14} />}
      </button>
      {state ? (
        <div
          className={result(
            `absolute top-full right-0 z-10 mt-1 min-w-[120px] overflow-hidden rounded-md border border-border bg-background shadow-lg`,
          )}
        >
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`svg`)}
            title={result4.downloadDiagramAsSvg}
            type="button"
          >
            {result4.mermaidFormatSvg}
          </button>
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`png`)}
            title={result4.downloadDiagramAsPng}
            type="button"
          >
            {result4.mermaidFormatPng}
          </button>
          <button
            className={result(`w-full px-3 py-2 text-left text-sm transition-colors hover:bg-muted/40`)}
            onClick={() => handleAction(`mmd`)}
            title={result4.downloadDiagramAsMmd}
            type="button"
          >
            {result4.mermaidFormatMmd}
          </button>
        </div>
      ) : null}
    </div>
  );
};
var DiagramView = ({ chart, config, onFullscreen, onExit, className, ...rest }) => {
  let { Maximize2Icon: Maximize2Icon2, XIcon: XIcon2 } = xJ(),
    result = yJ(),
    [state, setState] = React.useState(false),
    { isAnimating, controls } = React.useContext(MarkdownContext),
    result2 = SJ(),
    result3 = (() => {
      if (typeof controls == `boolean`) return controls;
      let mermaid = controls.mermaid;
      return mermaid === false
        ? false
        : mermaid === true || mermaid === void 0 || mermaid.panZoom !== false;
    })(),
    handleClick = () => {
      setState(!state);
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
  React.useEffect(() => {
    state ? onFullscreen?.() : onExit && onExit();
  }, [state, onFullscreen, onExit]);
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
        {...rest}
      >
        <Maximize2Icon2 size={14} />
      </button>
      {state
        ? (0, Dh.createPortal)(
            <div
              className={result(
                `fixed inset-0 z-50 flex items-center justify-center bg-background/95 backdrop-blur-sm`,
              )}
              onClick={handleClick}
              onKeyDown={(event) => {
                event.key === `Escape` && handleClick();
              }}
              role="button"
              tabIndex={0}
            >
              <button
                className={result(
                  `absolute top-4 right-4 z-10 rounded-md p-2 text-muted-foreground transition-all hover:bg-muted hover:text-foreground`,
                )}
                onClick={handleClick}
                title={result2.exitFullscreen}
                type="button"
              >
                <XIcon2 size={20} />
              </button>
              <div
                className={result(`flex size-full items-center justify-center p-4`)}
                onClick={(event) => event.stopPropagation()}
                onKeyDown={(event) => event.stopPropagation()}
                role="presentation"
              >
                <MermaidDiagram
                  chart={chart}
                  className={result(`size-full [&_svg]:h-auto [&_svg]:w-auto`)}
                  config={config}
                  fullscreen
                  showControls={result3}
                />
              </div>
            </div>,
            document.body,
          )
        : null}
    </jsxRuntime.Fragment>
  );
};
var fer = (arg1) => {
  let items = [],
    items2 = [],
    result = arg1.querySelectorAll(`thead th`);
  for (let value of result) items.push(value.textContent?.trim() || ``);
  let result2 = arg1.querySelectorAll(`tbody tr`);
  for (let value of result2) {
    let items3 = [],
      result3 = value.querySelectorAll(`td`);
    for (let value2 of result3) items3.push(value2.textContent?.trim() || ``);
    items2.push(items3);
  }
  return {
    headers: items,
    rows: items2,
  };
};
var per = (arg1) => {
  let { headers, rows } = arg1,
    handleAction = (arg12) => {
      let value2 = false,
        value3 = false;
      for (let value4 of arg12) {
        if (value4 === `"`) {
          value2 = true;
          value3 = true;
          break;
        }
        (value4 === `,` ||
          value4 ===
            `
`) &&
          (value2 = true);
      }
      return value2 ? (value3 ? `"${arg12.replace(/"/g, `""`)}"` : `"${arg12}"`) : arg12;
    },
    value = headers.length > 0 ? rows.length + 1 : rows.length,
    result = Array(value),
    number = 0;
  headers.length > 0 && ((result[number] = headers.map(handleAction).join(`,`)), (number += 1));
  for (let value2 of rows) ((result[number] = value2.map(handleAction).join(`,`)), (number += 1));
  return result.join(`
`);
};
var mer = (arg1) => {
  let { headers, rows } = arg1,
    handleAction = (arg12) => {
      let value2 = false;
      for (let value3 of arg12)
        if (
          value3 === `	` ||
          value3 ===
            `
` ||
          value3 === `\r`
        ) {
          value2 = true;
          break;
        }
      if (!value2) return arg12;
      let items = [];
      for (let value3 of arg12)
        value3 === `	`
          ? items.push(`\\t`)
          : value3 ===
              `
`
            ? items.push(`\\n`)
            : value3 === `\r`
              ? items.push(`\\r`)
              : items.push(value3);
      return items.join(``);
    },
    value = headers.length > 0 ? rows.length + 1 : rows.length,
    result = Array(value),
    number = 0;
  headers.length > 0 && ((result[number] = headers.map(handleAction).join(`	`)), (number += 1));
  for (let value2 of rows) ((result[number] = value2.map(handleAction).join(`	`)), (number += 1));
  return result.join(`
`);
};
var her = (arg1) => {
  let value = false;
  for (let value2 of arg1)
    if (value2 === `\\` || value2 === `|`) {
      value = true;
      break;
    }
  if (!value) return arg1;
  let items = [];
  for (let value2 of arg1)
    value2 === `\\` ? items.push(`\\\\`) : value2 === `|` ? items.push(`\\|`) : items.push(value2);
  return items.join(``);
};
var ger = (arg1) => {
  let { headers, rows } = arg1;
  if (headers.length === 0) return ``;
  let result = Array(rows.length + 2),
    number = 0,
    result2 = headers.map((item) => her(item));
  result[number] = `| ${result2.join(` | `)} |`;
  number += 1;
  let result3 = Array(headers.length);
  for (let number2 = 0; number2 < headers.length; number2 += 1) result3[number2] = `---`;
  result[number] = `| ${result3.join(` | `)} |`;
  number += 1;
  for (let value of rows)
    if (value.length < headers.length) {
      let result4 = Array(headers.length);
      for (let number2 = 0; number2 < headers.length; number2 += 1)
        result4[number2] = number2 < value.length ? her(value[number2]) : ``;
      result[number] = `| ${result4.join(` | `)} |`;
      number += 1;
    } else {
      let result4 = value.map((item) => her(item));
      result[number] = `| ${result4.join(` | `)} |`;
      number += 1;
    }
  return result.join(`
`);
};

export {
  DiagramActions,
  DiagramView,
  LinkPreview,
  LinkSafetyModal,
  MarkdownImage,
  cer,
  fer,
  ger,
  mer,
  ner,
  oer,
  per,
  ser,
  ter,
};
