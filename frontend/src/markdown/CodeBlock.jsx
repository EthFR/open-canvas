import { F$n, MarkdownContext, O3, P$n, React, jsxRuntime, vJ, yJ } from "../runtime.js";

var HighlightedCode = (0, React.memo)(
  ({ children, result, language, className, startLine, lineNumbers = true, ...rest }) => {
    let result2 = yJ(),
      memo = React.useMemo(() => result2(P$n), [result2]),
      memo2 = React.useMemo(() => {
        let options = {};
        result.bg && (options[`--sdm-bg`] = result.bg);
        result.fg && (options[`--sdm-fg`] = result.fg);
        result.rootStyle && Object.assign(options, F$n(result.rootStyle));
        return options;
      }, [result.bg, result.fg, result.rootStyle]);
    return (
      <div
        className={result2(
          className,
          `overflow-x-auto rounded-md border border-border bg-background p-4 text-sm`,
        )}
        data-language={language}
        data-streamdown="code-block-body"
        {...rest}
      >
        <pre
          className={result2(
            className,
            `bg-[var(--sdm-bg,inherit]`,
            `dark:bg-[var(--shiki-dark-bg,var(--sdm-bg,inherit)]`,
          )}
          style={memo2}
        >
          <code
            className={lineNumbers ? result2(`[counter-increment:line_0] [counter-reset:line]`) : void 0}
            style={
              lineNumbers && startLine && startLine > 1
                ? {
                    counterReset: `line ${startLine - 1}`,
                  }
                : void 0
            }
          >
            {result.tokens.map((item, index) => (
              <span className={lineNumbers ? memo : void 0} key={index}>
                {item.length === 0 || (item.length === 1 && item[0].content === ``)
                  ? `
`
                  : item.map((item2, index2) => {
                      let options = {},
                        value = !!item2.bgColor;
                      if (
                        (item2.color && (options[`--sdm-c`] = item2.color),
                        item2.bgColor && (options[`--sdm-tbg`] = item2.bgColor),
                        item2.htmlStyle)
                      )
                        for (let [value2, value3] of Object.entries(item2.htmlStyle))
                          value2 === `color`
                            ? (options[`--sdm-c`] = value3)
                            : value2 === `background-color`
                              ? ((options[`--sdm-tbg`] = value3), (value = true))
                              : (options[value2] = value3);
                      return jsxRuntime.jsx(
                        `span`,
                        {
                          className: result2(
                            `text-[var(--sdm-c,inherit)]`,
                            `dark:text-[var(--shiki-dark,var(--sdm-c,inherit))]`,
                            value && `bg-[var(--sdm-tbg)]`,
                            value && `dark:bg-[var(--shiki-dark-bg,var(--sdm-tbg))]`,
                          ),
                          style: options,
                          ...item2.htmlAttrs,
                          children: item2.content,
                        },
                        index2,
                      );
                    })}
              </span>
            ))}
          </code>
        </pre>
      </div>
    );
  },
  (arg1, arg2) =>
    arg1.result === arg2.result &&
    arg1.language === arg2.language &&
    arg1.className === arg2.className &&
    arg1.startLine === arg2.startLine &&
    arg1.lineNumbers === arg2.lineNumbers,
);
var CodeContainer = ({ className, language, style, isIncomplete, ...rest }) => {
  let result = yJ();
  return (
    <div
      className={result(
        `my-4 flex w-full flex-col gap-2 rounded-xl border border-border bg-sidebar p-2`,
        className,
      )}
      data-incomplete={isIncomplete || void 0}
      data-language={language}
      data-streamdown="code-block"
      style={{
        contentVisibility: `auto`,
        containIntrinsicSize: `auto 200px`,
        ...style,
      }}
      {...rest}
    />
  );
};
var CodeToolbar = (0, React.createContext)({
  code: ``,
});
var z$n = () => React.useContext(CodeToolbar);
var CodeHeader = ({ language }) => {
  let result = yJ();
  return (
    <div
      className={result(`flex h-8 items-center text-muted-foreground text-xs`)}
      data-language={language}
      data-streamdown="code-block-header"
    >
      <span className={result(`ml-1 font-mono lowercase`)}>{language}</span>
    </div>
  );
};
var V$n = (arg1) => {
  let value = arg1.length;
  for (
    ;
    value > 0 &&
    arg1[value - 1] ===
      `
`;

  )
    value--;
  return arg1.slice(0, value);
};
var CodeBlock = (0, React.lazy)(() =>
  O3(
    () =>
      import(`./highlighted-body-OFNGDK62.js`).then((result) => ({
        default: result.HighlightedCodeBlockBody,
      })),
    [],
    import.meta.url,
  ),
);
var CodeActions = ({
  code,
  language,
  className,
  children,
  isIncomplete = false,
  startLine,
  lineNumbers,
  ...rest
}) => {
  let result = yJ(),
    memo = React.useMemo(() => V$n(code), [code]),
    memo2 = React.useMemo(
      () => ({
        bg: `transparent`,
        fg: `inherit`,
        tokens: memo
          .split(
            `
`,
          )
          .map((item) => [
            {
              content: item,
              color: `inherit`,
              bgColor: `transparent`,
              htmlStyle: {},
              offset: 0,
            },
          ]),
      }),
      [memo],
    );
  return (
    <CodeToolbar.Provider
      value={{
        code,
      }}
    >
      <CodeContainer isIncomplete={isIncomplete} language={language}>
        <CodeHeader language={language} />
        {children ? (
          <div
            className={result(
              `pointer-events-none sticky top-2 z-10 -mt-10 flex h-8 items-center justify-end`,
            )}
          >
            <div
              className={result(
                `pointer-events-auto flex shrink-0 items-center gap-2 rounded-md border border-sidebar bg-sidebar/80 px-1.5 py-1 supports-[backdrop-filter]:bg-sidebar/70 supports-[backdrop-filter]:backdrop-blur`,
              )}
              data-streamdown="code-block-actions"
            >
              {children}
            </div>
          </div>
        ) : null}
        <React.Suspense
          fallback={
            <HighlightedCode
              className={className}
              language={language}
              lineNumbers={lineNumbers}
              result={memo2}
              startLine={startLine}
              {...rest}
            />
          }
        >
          <CodeBlock
            className={className}
            code={memo}
            language={language}
            lineNumbers={lineNumbers}
            raw={memo2}
            startLine={startLine}
            {...rest}
          />
        </React.Suspense>
      </CodeContainer>
    </CodeToolbar.Provider>
  );
};
var MarkdownIcons = {
  CheckIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M15.5607 3.99999L15.0303 4.53032L6.23744 13.3232C5.55403 14.0066 4.44599 14.0066 3.76257 13.3232L4.2929 12.7929L3.76257 13.3232L0.969676 10.5303L0.439346 9.99999L1.50001 8.93933L2.03034 9.46966L4.82323 12.2626C4.92086 12.3602 5.07915 12.3602 5.17678 12.2626L13.9697 3.46966L14.5 2.93933L15.5607 3.99999Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  CopyIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M2.75 0.5C1.7835 0.5 1 1.2835 1 2.25V9.75C1 10.7165 1.7835 11.5 2.75 11.5H3.75H4.5V10H3.75H2.75C2.61193 10 2.5 9.88807 2.5 9.75V2.25C2.5 2.11193 2.61193 2 2.75 2H8.25C8.38807 2 8.5 2.11193 8.5 2.25V3H10V2.25C10 1.2835 9.2165 0.5 8.25 0.5H2.75ZM7.75 4.5C6.7835 4.5 6 5.2835 6 6.25V13.75C6 14.7165 6.7835 15.5 7.75 15.5H13.25C14.2165 15.5 15 14.7165 15 13.75V6.25C15 5.2835 14.2165 4.5 13.25 4.5H7.75ZM7.5 6.25C7.5 6.11193 7.61193 6 7.75 6H13.25C13.3881 6 13.5 6.11193 13.5 6.25V13.75C13.5 13.8881 13.3881 14 13.25 14H7.75C7.61193 14 7.5 13.8881 7.5 13.75V6.25Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  DownloadIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M8.75 1V1.75V8.68934L10.7197 6.71967L11.25 6.18934L12.3107 7.25L11.7803 7.78033L8.70711 10.8536C8.31658 11.2441 7.68342 11.2441 7.29289 10.8536L4.21967 7.78033L3.68934 7.25L4.75 6.18934L5.28033 6.71967L7.25 8.68934V1.75V1H8.75ZM13.5 9.25V13.5H2.5V9.25V8.5H1V9.25V14C1 14.5523 1.44771 15 2 15H14C14.5523 15 15 14.5523 15 14V9.25V8.5H13.5V9.25Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  ExternalLinkIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M13.5 10.25V13.25C13.5 13.3881 13.3881 13.5 13.25 13.5H2.75C2.61193 13.5 2.5 13.3881 2.5 13.25L2.5 2.75C2.5 2.61193 2.61193 2.5 2.75 2.5H5.75H6.5V1H5.75H2.75C1.7835 1 1 1.7835 1 2.75V13.25C1 14.2165 1.7835 15 2.75 15H13.25C14.2165 15 15 14.2165 15 13.25V10.25V9.5H13.5V10.25ZM9 1H9.75H14.2495C14.6637 1 14.9995 1.33579 14.9995 1.75V6.25V7H13.4995V6.25V3.56066L8.53033 8.52978L8 9.06011L6.93934 7.99945L7.46967 7.46912L12.4388 2.5H9.75H9V1Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  Loader2Icon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path d="M8 0V4" stroke="currentColor" strokeWidth="1.5" />
      <path d="M8 16V12" opacity="0.5" stroke="currentColor" strokeWidth="1.5" />
      <path d="M3.29773 1.52783L5.64887 4.7639" opacity="0.9" stroke="currentColor" strokeWidth="1.5" />
      <path d="M12.7023 1.52783L10.3511 4.7639" opacity="0.1" stroke="currentColor" strokeWidth="1.5" />
      <path d="M12.7023 14.472L10.3511 11.236" opacity="0.4" stroke="currentColor" strokeWidth="1.5" />
      <path d="M3.29773 14.472L5.64887 11.236" opacity="0.6" stroke="currentColor" strokeWidth="1.5" />
      <path d="M15.6085 5.52783L11.8043 6.7639" opacity="0.2" stroke="currentColor" strokeWidth="1.5" />
      <path d="M0.391602 10.472L4.19583 9.23598" opacity="0.7" stroke="currentColor" strokeWidth="1.5" />
      <path d="M15.6085 10.4722L11.8043 9.2361" opacity="0.3" stroke="currentColor" strokeWidth="1.5" />
      <path d="M0.391602 5.52783L4.19583 6.7639" opacity="0.8" stroke="currentColor" strokeWidth="1.5" />
    </svg>
  ),
  Maximize2Icon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M1 5.25V6H2.5V5.25V2.5H5.25H6V1H5.25H2C1.44772 1 1 1.44772 1 2V5.25ZM5.25 14.9994H6V13.4994H5.25H2.5V10.7494V9.99939H1V10.7494V13.9994C1 14.5517 1.44772 14.9994 2 14.9994H5.25ZM15 10V10.75V14C15 14.5523 14.5523 15 14 15H10.75H10V13.5H10.75H13.5V10.75V10H15ZM10.75 1H10V2.5H10.75H13.5V5.25V6H15V5.25V2C15 1.44772 14.5523 1 14 1H10.75Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  RotateCcwIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M13.5 8C13.5 4.96643 11.0257 2.5 7.96452 2.5C5.42843 2.5 3.29365 4.19393 2.63724 6.5H5.25H6V8H5.25H0.75C0.335787 8 0 7.66421 0 7.25V2.75V2H1.5V2.75V5.23347C2.57851 2.74164 5.06835 1 7.96452 1C11.8461 1 15 4.13001 15 8C15 11.87 11.8461 15 7.96452 15C5.62368 15 3.54872 13.8617 2.27046 12.1122L1.828 11.5066L3.03915 10.6217L3.48161 11.2273C4.48831 12.6051 6.12055 13.5 7.96452 13.5C11.0257 13.5 13.5 11.0336 13.5 8Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  XIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M12.4697 13.5303L13 14.0607L14.0607 13L13.5303 12.4697L9.06065 7.99999L13.5303 3.53032L14.0607 2.99999L13 1.93933L12.4697 2.46966L7.99999 6.93933L3.53032 2.46966L2.99999 1.93933L1.93933 2.99999L2.46966 3.53032L6.93933 7.99999L2.46966 12.4697L1.93933 13L2.99999 14.0607L3.53032 13.5303L7.99999 9.06065L12.4697 13.5303Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  ZoomInIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M1.5 6.5C1.5 3.73858 3.73858 1.5 6.5 1.5C9.26142 1.5 11.5 3.73858 11.5 6.5C11.5 9.26142 9.26142 11.5 6.5 11.5C3.73858 11.5 1.5 9.26142 1.5 6.5ZM6.5 0C2.91015 0 0 2.91015 0 6.5C0 10.0899 2.91015 13 6.5 13C8.02469 13 9.42677 12.475 10.5353 11.596L13.9697 15.0303L14.5 15.5607L15.5607 14.5L15.0303 13.9697L11.596 10.5353C12.475 9.42677 13 8.02469 13 6.5C13 2.91015 10.0899 0 6.5 0ZM4.125 5.875H4.75H5.875V4.75V4.125H7.125V4.75V5.875H8.25H8.875V7.125H8.25H7.125V8.25V8.875H5.875V8.25V7.125H4.75H4.125V5.875Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
  ZoomOutIcon: (arg1) => (
    <svg
      color="currentColor"
      height={16}
      strokeLinejoin="round"
      viewBox="0 0 16 16"
      width={16}
      {...arg1}
    >
      <path
        clipRule="evenodd"
        d="M1.5 6.5C1.5 3.73858 3.73858 1.5 6.5 1.5C9.26142 1.5 11.5 3.73858 11.5 6.5C11.5 9.26142 9.26142 11.5 6.5 11.5C3.73858 11.5 1.5 9.26142 1.5 6.5ZM6.5 0C2.91015 0 0 2.91015 0 6.5C0 10.0899 2.91015 13 6.5 13C8.02469 13 9.42677 12.475 10.5353 11.596L13.9697 15.0303L14.5 15.5607L15.5607 14.5L15.0303 13.9697L11.596 10.5353C12.475 9.42677 13 8.02469 13 6.5C13 2.91015 10.0899 0 6.5 0ZM4.125 5.875H4.75H8.25H8.875V7.125H8.25H4.75H4.125V5.875Z"
        fill="currentColor"
        fillRule="evenodd"
      />
    </svg>
  ),
};
var MarkdownIconsContext = (0, React.createContext)(MarkdownIcons);
var G$n = (arg1, arg2) => {
  if (arg1 === arg2) return true;
  if (!(arg1 && arg2)) return arg1 === arg2;
  let result = Object.keys(arg1),
    result2 = Object.keys(arg2);
  return result.length === result2.length && result.every((item) => arg1[item] === arg2[item]);
};
var MarkdownIconProvider = ({ icons, children }) => {
  let ref = React.useRef(icons),
    ref2 = React.useRef(
      icons
        ? {
            ...MarkdownIcons,
            ...icons,
          }
        : MarkdownIcons,
    );
  G$n(ref.current, icons) ||
    ((ref.current = icons),
    (ref2.current = icons
      ? {
          ...MarkdownIcons,
          ...icons,
        }
      : MarkdownIcons));
  let value = ref2.current;
  return <MarkdownIconsContext.Provider value={value}>{children}</MarkdownIconsContext.Provider>;
};
var xJ = () => React.useContext(MarkdownIconsContext);
var q$n = {
  copyCode: `Copy Code`,
  downloadFile: `Download file`,
  downloadDiagram: `Download diagram`,
  downloadDiagramAsSvg: `Download diagram as SVG`,
  downloadDiagramAsPng: `Download diagram as PNG`,
  downloadDiagramAsMmd: `Download diagram as MMD`,
  viewFullscreen: `View fullscreen`,
  exitFullscreen: `Exit fullscreen`,
  mermaidFormatSvg: `SVG`,
  mermaidFormatPng: `PNG`,
  mermaidFormatMmd: `MMD`,
  copyTable: `Copy table`,
  copyTableAsMarkdown: `Copy table as Markdown`,
  copyTableAsCsv: `Copy table as CSV`,
  copyTableAsTsv: `Copy table as TSV`,
  downloadTable: `Download table`,
  downloadTableAsCsv: `Download table as CSV`,
  downloadTableAsMarkdown: `Download table as Markdown`,
  tableFormatMarkdown: `Markdown`,
  tableFormatCsv: `CSV`,
  tableFormatTsv: `TSV`,
  imageNotAvailable: `Image not available`,
  downloadImage: `Download image`,
  openExternalLink: `Open external link?`,
  externalLinkWarning: `You're about to visit an external website.`,
  close: `Close`,
  copyLink: `Copy link`,
  copied: `Copied`,
  openLink: `Open link`,
};
var MarkdownConfigContext = (0, React.createContext)(q$n);
var SJ = () => React.useContext(MarkdownConfigContext);
var CopyCodeButton = ({ onCopy, onError, timeout = 2e3, children, className, code, ...rest }) => {
  let result = yJ(),
    [state, setState] = React.useState(false),
    ref = React.useRef(0),
    { code: code2 } = z$n(),
    { isAnimating } = React.useContext(MarkdownContext),
    result2 = SJ(),
    value = code ?? code2,
    handleClick = async () => {
      var value3;
      if (
        typeof window > `u` ||
        !((value3 = navigator == null ? void 0 : navigator.clipboard) != null && value3.writeText)
      )
        onError?.(Error(`Clipboard API not available`));
      else
        try {
          state ||
            (await navigator.clipboard.writeText(value),
            setState(true),
            onCopy?.(),
            (ref.current = window.setTimeout(() => setState(false), timeout)));
        } catch (error) {
          onError?.(error);
        }
    };
  React.useEffect(
    () => () => {
      window.clearTimeout(ref.current);
    },
    [],
  );
  let result3 = xJ(),
    value2 = state ? result3.CheckIcon : result3.CopyIcon;
  return (
    <button
      className={result(
        `cursor-pointer p-1 text-muted-foreground transition-all hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
        className,
      )}
      data-streamdown="code-block-copy-button"
      disabled={isAnimating}
      onClick={handleClick}
      title={result2.copyCode}
      type="button"
      {...rest}
    >
      {children ??
        jsxRuntime.jsx(value2, {
          size: 14,
        })}
    </button>
  );
};
var X$n = {
  "1c": `1c`,
  "1c-query": `1cq`,
  abap: `abap`,
  "actionscript-3": `as`,
  ada: `ada`,
  adoc: `adoc`,
  "angular-html": `html`,
  "angular-ts": `ts`,
  apache: `conf`,
  apex: `cls`,
  apl: `apl`,
  applescript: `applescript`,
  ara: `ara`,
  asciidoc: `adoc`,
  asm: `asm`,
  astro: `astro`,
  awk: `awk`,
  ballerina: `bal`,
  bash: `sh`,
  bat: `bat`,
  batch: `bat`,
  be: `be`,
  beancount: `beancount`,
  berry: `berry`,
  bibtex: `bib`,
  bicep: `bicep`,
  blade: `blade.php`,
  bsl: `bsl`,
  c: `c`,
  "c#": `cs`,
  "c++": `cpp`,
  cadence: `cdc`,
  cairo: `cairo`,
  cdc: `cdc`,
  clarity: `clar`,
  clj: `clj`,
  clojure: `clj`,
  "closure-templates": `soy`,
  cmake: `cmake`,
  cmd: `cmd`,
  cobol: `cob`,
  codeowners: `CODEOWNERS`,
  codeql: `ql`,
  coffee: `coffee`,
  coffeescript: `coffee`,
  "common-lisp": `lisp`,
  console: `sh`,
  coq: `v`,
  cpp: `cpp`,
  cql: `cql`,
  crystal: `cr`,
  cs: `cs`,
  csharp: `cs`,
  css: `css`,
  csv: `csv`,
  cue: `cue`,
  cypher: `cql`,
  d: `d`,
  dart: `dart`,
  dax: `dax`,
  desktop: `desktop`,
  diff: `diff`,
  docker: `dockerfile`,
  dockerfile: `dockerfile`,
  dotenv: `env`,
  "dream-maker": `dm`,
  edge: `edge`,
  elisp: `el`,
  elixir: `ex`,
  elm: `elm`,
  "emacs-lisp": `el`,
  erb: `erb`,
  erl: `erl`,
  erlang: `erl`,
  f: `f`,
  "f#": `fs`,
  f03: `f03`,
  f08: `f08`,
  f18: `f18`,
  f77: `f77`,
  f90: `f90`,
  f95: `f95`,
  fennel: `fnl`,
  fish: `fish`,
  fluent: `ftl`,
  for: `for`,
  "fortran-fixed-form": `f`,
  "fortran-free-form": `f90`,
  fs: `fs`,
  fsharp: `fs`,
  fsl: `fsl`,
  ftl: `ftl`,
  gdresource: `tres`,
  gdscript: `gd`,
  gdshader: `gdshader`,
  genie: `gs`,
  gherkin: `feature`,
  "git-commit": `gitcommit`,
  "git-rebase": `gitrebase`,
  gjs: `js`,
  gleam: `gleam`,
  "glimmer-js": `js`,
  "glimmer-ts": `ts`,
  glsl: `glsl`,
  gnuplot: `plt`,
  go: `go`,
  gql: `gql`,
  graphql: `graphql`,
  groovy: `groovy`,
  gts: `gts`,
  hack: `hack`,
  haml: `haml`,
  handlebars: `hbs`,
  haskell: `hs`,
  haxe: `hx`,
  hbs: `hbs`,
  hcl: `hcl`,
  hjson: `hjson`,
  hlsl: `hlsl`,
  hs: `hs`,
  html: `html`,
  "html-derivative": `html`,
  http: `http`,
  hxml: `hxml`,
  hy: `hy`,
  imba: `imba`,
  ini: `ini`,
  jade: `jade`,
  java: `java`,
  javascript: `js`,
  jinja: `jinja`,
  jison: `jison`,
  jl: `jl`,
  js: `js`,
  json: `json`,
  json5: `json5`,
  jsonc: `jsonc`,
  jsonl: `jsonl`,
  jsonnet: `jsonnet`,
  jssm: `jssm`,
  jsx: `jsx`,
  julia: `jl`,
  kotlin: `kt`,
  kql: `kql`,
  kt: `kt`,
  kts: `kts`,
  kusto: `kql`,
  latex: `tex`,
  lean: `lean`,
  lean4: `lean`,
  less: `less`,
  liquid: `liquid`,
  lisp: `lisp`,
  lit: `lit`,
  llvm: `ll`,
  log: `log`,
  logo: `logo`,
  lua: `lua`,
  luau: `luau`,
  make: `mak`,
  makefile: `mak`,
  markdown: `md`,
  marko: `marko`,
  matlab: `m`,
  md: `md`,
  mdc: `mdc`,
  mdx: `mdx`,
  mediawiki: `wiki`,
  mermaid: `mmd`,
  mips: `s`,
  mipsasm: `s`,
  mmd: `mmd`,
  mojo: `mojo`,
  move: `move`,
  nar: `nar`,
  narrat: `narrat`,
  nextflow: `nf`,
  nf: `nf`,
  nginx: `conf`,
  nim: `nim`,
  nix: `nix`,
  nu: `nu`,
  nushell: `nu`,
  objc: `m`,
  "objective-c": `m`,
  "objective-cpp": `mm`,
  ocaml: `ml`,
  pascal: `pas`,
  perl: `pl`,
  perl6: `p6`,
  php: `php`,
  plsql: `pls`,
  po: `po`,
  polar: `polar`,
  postcss: `pcss`,
  pot: `pot`,
  potx: `potx`,
  powerquery: `pq`,
  powershell: `ps1`,
  prisma: `prisma`,
  prolog: `pl`,
  properties: `properties`,
  proto: `proto`,
  protobuf: `proto`,
  ps: `ps`,
  ps1: `ps1`,
  pug: `pug`,
  puppet: `pp`,
  purescript: `purs`,
  py: `py`,
  python: `py`,
  ql: `ql`,
  qml: `qml`,
  qmldir: `qmldir`,
  qss: `qss`,
  r: `r`,
  racket: `rkt`,
  raku: `raku`,
  razor: `cshtml`,
  rb: `rb`,
  reg: `reg`,
  regex: `regex`,
  regexp: `regexp`,
  rel: `rel`,
  riscv: `s`,
  rs: `rs`,
  rst: `rst`,
  ruby: `rb`,
  rust: `rs`,
  sas: `sas`,
  sass: `sass`,
  scala: `scala`,
  scheme: `scm`,
  scss: `scss`,
  sdbl: `sdbl`,
  sh: `sh`,
  shader: `shader`,
  shaderlab: `shader`,
  shell: `sh`,
  shellscript: `sh`,
  shellsession: `sh`,
  smalltalk: `st`,
  solidity: `sol`,
  soy: `soy`,
  sparql: `rq`,
  spl: `spl`,
  splunk: `spl`,
  sql: `sql`,
  "ssh-config": `config`,
  stata: `do`,
  styl: `styl`,
  stylus: `styl`,
  svelte: `svelte`,
  swift: `swift`,
  "system-verilog": `sv`,
  systemd: `service`,
  talon: `talon`,
  talonscript: `talon`,
  tasl: `tasl`,
  tcl: `tcl`,
  templ: `templ`,
  terraform: `tf`,
  tex: `tex`,
  tf: `tf`,
  tfvars: `tfvars`,
  toml: `toml`,
  ts: `ts`,
  "ts-tags": `ts`,
  tsp: `tsp`,
  tsv: `tsv`,
  tsx: `tsx`,
  turtle: `ttl`,
  twig: `twig`,
  typ: `typ`,
  typescript: `ts`,
  typespec: `tsp`,
  typst: `typ`,
  v: `v`,
  vala: `vala`,
  vb: `vb`,
  verilog: `v`,
  vhdl: `vhdl`,
  vim: `vim`,
  viml: `vim`,
  vimscript: `vim`,
  vue: `vue`,
  "vue-html": `html`,
  "vue-vine": `vine`,
  vy: `vy`,
  vyper: `vy`,
  wasm: `wasm`,
  wenyan: `wy`,
  wgsl: `wgsl`,
  wiki: `wiki`,
  wikitext: `wiki`,
  wit: `wit`,
  wl: `wl`,
  wolfram: `wl`,
  xml: `xml`,
  xsl: `xsl`,
  yaml: `yaml`,
  yml: `yml`,
  zenscript: `zs`,
  zig: `zig`,
  zsh: `zsh`,
  文言: `wy`,
};
var DownloadCodeButton = ({ onDownload, onError, language, children, className, code, ...rest }) => {
  let result = yJ(),
    { code: code2 } = z$n(),
    { isAnimating } = React.useContext(MarkdownContext),
    result2 = SJ(),
    result3 = xJ(),
    value = code ?? code2,
    text = `file.${language && language in X$n ? X$n[language] : `txt`}`;
  return (
    <button
      className={result(
        `cursor-pointer p-1 text-muted-foreground transition-all hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
        className,
      )}
      data-streamdown="code-block-download-button"
      disabled={isAnimating}
      onClick={() => {
        try {
          vJ(text, value, `text/plain`);
          onDownload?.();
        } catch (error) {
          onError?.(error);
        }
      }}
      title={result2.downloadFile}
      type="button"
      {...rest}
    >
      {children ?? <result3.DownloadIcon size={14} />}
    </button>
  );
};
var CodeLoader = () => {
  let { Loader2Icon } = xJ(),
    result = yJ();
  return (
    <div
      className={result(`w-full divide-y divide-border overflow-hidden rounded-xl border border-border`)}
    >
      <div className={result(`h-[46px] w-full bg-muted/80`)} />
      <div className={result(`flex w-full items-center justify-center p-4`)}>
        <Loader2Icon className={result(`size-4 animate-spin`)} />
      </div>
    </div>
  );
};
var $$n = /\.[^/.]+$/;

export {
  $$n,
  CodeActions,
  CodeLoader,
  CopyCodeButton,
  DownloadCodeButton,
  HighlightedCode,
  MarkdownConfigContext,
  MarkdownIconProvider,
  SJ,
  q$n,
  xJ,
};
