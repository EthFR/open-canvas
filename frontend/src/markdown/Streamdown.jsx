import {
  CodeActions,
  CodeLoader,
  CodeSettingsContext,
  CodeThemeContext,
  CopyCodeButton,
  D$n,
  DYn,
  DiagramActions,
  DiagramView,
  DownloadCodeButton,
  JYn,
  JZn,
  LinkPreview,
  LinkSafetyModal,
  M$n,
  MXn,
  MarkdownConfigContext,
  MarkdownIconProvider,
  MarkdownImage,
  MarkdownTable,
  Mqn,
  O3,
  OHn,
  React,
  SZn,
  Ser,
  UHn,
  WG,
  aYn,
  cer,
  fJ,
  jsxRuntime,
  k$n,
  pLn,
  q$n,
  ser,
  sq,
  xer,
  yJ,
} from "../runtime.js";

var renderMarkdownNode = (0, React.lazy)(() =>
  O3(
    () =>
      import(`./mermaid-GHXKKRXX.js`).then((result) => ({
        default: result.Mermaid,
      })),
    [],
    import.meta.url,
  ),
);
var wer = /language-([^\s]+)/;
function wJ(arg1, arg2) {
  if (!((arg1 != null && arg1.position) || (arg2 != null && arg2.position))) return true;
  if (!(arg1 != null && arg1.position && arg2 != null && arg2.position)) return false;
  let start = arg1.position.start,
    start2 = arg2.position.start,
    end = arg1.position.end,
    end2 = arg2.position.end;
  return (
    start?.line === start2?.line &&
    start?.column === start2?.column &&
    end?.line === end2?.line &&
    end?.column === end2?.column
  );
}

function TJ(arg1, arg2) {
  return arg1.className === arg2.className && wJ(arg1.node, arg2.node);
}

var Ter = (arg1, arg2) => (typeof arg1 == `boolean` ? arg1 : arg1[arg2] !== false);
var Eer = (arg1, arg2) => {
  if (typeof arg1 == `boolean`) return arg1;
  let table = arg1.table;
  return table === false ? false : table === true || table === void 0 || table[arg2] !== false;
};
var Der = (arg1, arg2) => {
  if (typeof arg1 == `boolean`) return arg1;
  let code = arg1.code;
  return code === false ? false : code === true || code === void 0 || code[arg2] !== false;
};
var EJ = (arg1, arg2) => {
  if (typeof arg1 == `boolean`) return arg1;
  let mermaid = arg1.mermaid;
  return mermaid === false ? false : mermaid === true || mermaid === void 0 || mermaid[arg2] !== false;
};
var OrderedList = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <ol
        className={result(`list-inside list-decimal whitespace-normal [li_&]:pl-6`, className)}
        data-streamdown="ordered-list"
        {...rest}
      >
        {children}
      </ol>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
OrderedList.displayName = `MarkdownOl`;
var ListItem = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <li className={result(`py-1 [&>p]:inline`, className)} data-streamdown="list-item" {...rest}>
        {children}
      </li>
    );
  },
  (arg1, arg2) => arg1.className === arg2.className && wJ(arg1.node, arg2.node),
);
ListItem.displayName = `MarkdownLi`;
var UnorderedList = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <ul
        className={result(`list-inside list-disc whitespace-normal [li_&]:pl-6`, className)}
        data-streamdown="unordered-list"
        {...rest}
      >
        {children}
      </ul>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
UnorderedList.displayName = `MarkdownUl`;
var HorizontalRule = (0, React.memo)(
  ({ className, node, ...rest }) => {
    let result = yJ();
    return (
      <hr
        className={result(`my-6 border-border`, className)}
        data-streamdown="horizontal-rule"
        {...rest}
      />
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HorizontalRule.displayName = `MarkdownHr`;
var MarkdownParagraph = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <span className={result(`font-semibold`, className)} data-streamdown="strong" {...rest}>
        {children}
      </span>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
MarkdownParagraph.displayName = `MarkdownStrong`;
var MarkdownLink = (0, React.memo)(
  ({ children, className, href, node, ...rest }) => {
    let result = yJ(),
      { linkSafety } = React.useContext(MarkdownContext),
      [isOpen, setIsOpen] = React.useState(false),
      value = href === `streamdown:incomplete-link`,
      callback = React.useCallback(
        async (arg1) => {
          if (linkSafety != null && linkSafety.enabled && href && !value) {
            if (
              (arg1.preventDefault(), linkSafety.onLinkCheck && (await linkSafety.onLinkCheck(href)))
            ) {
              window.open(href, `_blank`, `noreferrer`);
              return;
            }
            setIsOpen(true);
          }
        },
        [linkSafety, href, value],
      ),
      callback2 = React.useCallback(() => {
        href && window.open(href, `_blank`, `noreferrer`);
      }, [href]),
      callback3 = React.useCallback(() => {
        setIsOpen(false);
      }, []),
      options = {
        url: href ?? ``,
        isOpen,
        onClose: callback3,
        onConfirm: callback2,
      };
    return linkSafety != null && linkSafety.enabled && href ? (
      <jsxRuntime.Fragment>
        <button
          className={result(
            `wrap-anywhere appearance-none text-left font-medium text-primary underline`,
            className,
          )}
          data-incomplete={value}
          data-streamdown="link"
          onClick={callback}
          type="button"
        >
          {children}
        </button>
        {linkSafety.renderModal ? linkSafety.renderModal(options) : <LinkSafetyModal {...options} />}
      </jsxRuntime.Fragment>
    ) : (
      <a
        className={result(`wrap-anywhere font-medium text-primary underline`, className)}
        data-incomplete={value}
        data-streamdown="link"
        href={href}
        rel="noreferrer"
        target="_blank"
        {...rest}
      >
        {children}
      </a>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2) && arg1.href === arg2.href,
);
MarkdownLink.displayName = `MarkdownA`;
var MarkdownStrong = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <h1
        className={result(`mt-6 mb-2 font-semibold text-3xl`, className)}
        data-streamdown="heading-1"
        {...rest}
      >
        {children}
      </h1>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
MarkdownStrong.displayName = `MarkdownH1`;
var HeadingOne = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <h2
        className={result(`mt-6 mb-2 font-semibold text-2xl`, className)}
        data-streamdown="heading-2"
        {...rest}
      >
        {children}
      </h2>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HeadingOne.displayName = `MarkdownH2`;
var HeadingTwo = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <h3
        className={result(`mt-6 mb-2 font-semibold text-xl`, className)}
        data-streamdown="heading-3"
        {...rest}
      >
        {children}
      </h3>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HeadingTwo.displayName = `MarkdownH3`;
var HeadingThree = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <h4
        className={result(`mt-6 mb-2 font-semibold text-lg`, className)}
        data-streamdown="heading-4"
        {...rest}
      >
        {children}
      </h4>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HeadingThree.displayName = `MarkdownH4`;
var HeadingFour = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <h5
        className={result(`mt-6 mb-2 font-semibold text-base`, className)}
        data-streamdown="heading-5"
        {...rest}
      >
        {children}
      </h5>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HeadingFour.displayName = `MarkdownH5`;
var HeadingFive = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <h6
        className={result(`mt-6 mb-2 font-semibold text-sm`, className)}
        data-streamdown="heading-6"
        {...rest}
      >
        {children}
      </h6>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HeadingFive.displayName = `MarkdownH6`;
var HeadingSix = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let { controls } = React.useContext(MarkdownContext),
      result = Ter(controls, `table`),
      result2 = Eer(controls, `copy`),
      result3 = Eer(controls, `download`),
      result4 = Eer(controls, `fullscreen`);
    return (
      <MarkdownTable
        className={className}
        showControls={result}
        showCopy={result2}
        showDownload={result3}
        showFullscreen={result4}
        {...rest}
      >
        {children}
      </MarkdownTable>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
HeadingSix.displayName = `MarkdownTable`;
var TableHead = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <thead className={result(`bg-muted/80`, className)} data-streamdown="table-header" {...rest}>
        {children}
      </thead>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
TableHead.displayName = `MarkdownThead`;
var TableBodyMarkdown = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <tbody
        className={result(`divide-y divide-border`, className)}
        data-streamdown="table-body"
        {...rest}
      >
        {children}
      </tbody>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
TableBodyMarkdown.displayName = `MarkdownTbody`;
var TableRow = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <tr className={result(`border-border`, className)} data-streamdown="table-row" {...rest}>
        {children}
      </tr>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
TableRow.displayName = `MarkdownTr`;
var TableHeaderCell = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <th
        className={result(`whitespace-nowrap px-4 py-2 text-left font-semibold text-sm`, className)}
        data-streamdown="table-header-cell"
        {...rest}
      >
        {children}
      </th>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
TableHeaderCell.displayName = `MarkdownTh`;
var TableCell = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <td className={result(`px-4 py-2 text-sm`, className)} data-streamdown="table-cell" {...rest}>
        {children}
      </td>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
TableCell.displayName = `MarkdownTd`;
var MarkdownQuote = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <blockquote
        className={result(
          `my-4 border-muted-foreground/30 border-l-4 pl-4 text-muted-foreground italic`,
          className,
        )}
        data-streamdown="blockquote"
        {...rest}
      >
        {children}
      </blockquote>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
MarkdownQuote.displayName = `MarkdownBlockquote`;
var MarkdownPre = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <sup className={result(`text-sm`, className)} data-streamdown="superscript" {...rest}>
        {children}
      </sup>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
MarkdownPre.displayName = `MarkdownSup`;
var Footnotes = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    let result = yJ();
    return (
      <sub className={result(`text-sm`, className)} data-streamdown="subscript" {...rest}>
        {children}
      </sub>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
Footnotes.displayName = `MarkdownSub`;
var FootnoteLink = (0, React.memo)(
  ({ children, className, node, ...rest }) => {
    if (`data-footnotes` in rest) {
      let handleAction = (arg1) => {
          if (!(0, React.isValidElement)(arg1)) return false;
          let value2 = Array.isArray(arg1.props.children) ? arg1.props.children : [arg1.props.children],
            value3 = false,
            value4 = false;
          for (let value5 of value2)
            if (value5) {
              if (typeof value5 == `string`) value5.trim() !== `` && (value3 = true);
              else if ((0, React.isValidElement)(value5)) {
                if (value5.props?.[`data-footnote-backref`] !== void 0) value4 = true;
                else {
                  let value6 = Array.isArray(value5.props.children)
                    ? value5.props.children
                    : [value5.props.children];
                  for (let value7 of value6)
                    if (
                      (typeof value7 == `string` && value7.trim() !== ``) ||
                      ((0, React.isValidElement)(value7) &&
                        value7.props?.[`data-footnote-backref`] === void 0)
                    ) {
                      value3 = true;
                      break;
                    }
                }
              }
            }
          return value4 && !value3;
        },
        value = Array.isArray(children)
          ? children.map((item) => {
              if (!(0, React.isValidElement)(item)) return item;
              if (item.type === OrderedList) {
                let result = (
                  Array.isArray(item.props.children) ? item.props.children : [item.props.children]
                ).filter((item2) => !handleAction(item2));
                return result.length === 0
                  ? null
                  : {
                      ...item,
                      props: {
                        ...item.props,
                        children: result,
                      },
                    };
              }
              return item;
            })
          : children;
      return (Array.isArray(value) ? value.some((item) => item !== null) : value !== null) ? (
        <section className={className} {...rest}>
          {value}
        </section>
      ) : null;
    }
    return (
      <section className={className} {...rest}>
        {children}
      </section>
    );
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
FootnoteLink.displayName = `MarkdownSection`;
var MarkdownCode = (0, React.memo)(
  ({ node, className, children, ...rest }) => {
    let result = yJ(),
      value = !(`data-block` in rest),
      { mermaid, controls, lineNumbers } = React.useContext(MarkdownContext),
      result2 = ser(),
      result3 = k$n(),
      value2 = className?.match(wer)?.at(1) ?? ``,
      result4 = cer(value2);
    if (value)
      return (
        <code
          className={result(`rounded bg-muted px-1.5 py-0.5 font-mono text-sm`, className)}
          data-streamdown="inline-code"
          {...rest}
        >
          {children}
        </code>
      );
    let metastring = node?.properties?.metastring,
      value3 = metastring?.match(xer),
      value4 = value3 ? Number.parseInt(value3[1], 10) : void 0,
      value5 = value4 !== void 0 && value4 >= 1 ? value4 : void 0,
      value6 = !(metastring && Ser.test(metastring)) && lineNumbers !== false,
      text = ``;
    if (
      ((0, React.isValidElement)(children) &&
      children.props &&
      typeof children.props == `object` &&
      `children` in children.props &&
      typeof children.props.children == `string`
        ? (text = children.props.children)
        : typeof children == `string` && (text = children),
      result4)
    ) {
      let component = result4.component;
      return (
        <React.Suspense fallback={<CodeLoader />}>
          {jsxRuntime.jsx(component, {
            code: text,
            isIncomplete: result3,
            language: value2,
            meta: metastring,
          })}
        </React.Suspense>
      );
    }
    if (value2 === `mermaid` && result2) {
      let result8 = Ter(controls, `mermaid`),
        result9 = EJ(controls, `download`),
        result10 = EJ(controls, `copy`),
        result11 = EJ(controls, `fullscreen`),
        result12 = EJ(controls, `panZoom`),
        value7 = result8 && (result9 || result10 || result11);
      return (
        <React.Suspense fallback={<CodeLoader />}>
          <div
            className={result(
              `group relative my-4 flex w-full flex-col gap-2 rounded-xl border border-border bg-sidebar p-2`,
              className,
            )}
            data-streamdown="mermaid-block"
          >
            <div className={result(`flex h-8 items-center text-muted-foreground text-xs`)}>
              <span className={result(`ml-1 font-mono lowercase`)}>{`mermaid`}</span>
            </div>
            {value7 ? (
              <div
                className={result(
                  `pointer-events-none sticky top-2 z-10 -mt-10 flex h-8 items-center justify-end`,
                )}
              >
                <div
                  className={result(
                    `pointer-events-auto flex shrink-0 items-center gap-2 rounded-md border border-sidebar bg-sidebar/80 px-1.5 py-1 supports-[backdrop-filter]:bg-sidebar/70 supports-[backdrop-filter]:backdrop-blur`,
                  )}
                  data-streamdown="mermaid-block-actions"
                >
                  {result9 ? <DiagramActions chart={text} config={mermaid?.config} /> : null}
                  {result10 ? <CopyCodeButton code={text} /> : null}
                  {result11 ? <DiagramView chart={text} config={mermaid?.config} /> : null}
                </div>
              </div>
            ) : null}
            <div className={result(`rounded-md border border-border bg-background`)}>
              {jsxRuntime.jsx(renderMarkdownNode, {
                chart: text,
                config: mermaid?.config,
                showControls: result12,
              })}
            </div>
          </div>
        </React.Suspense>
      );
    }
    let result5 = Ter(controls, `code`),
      result6 = Der(controls, `download`),
      result7 = Der(controls, `copy`);
    return (
      <CodeActions
        className={className}
        code={text}
        isIncomplete={result3}
        language={value2}
        lineNumbers={value6}
        startLine={value5}
      >
        {result5 ? (
          <jsxRuntime.Fragment>
            {result6 ? <DownloadCodeButton code={text} language={value2} /> : null}
            {result7 ? <CopyCodeButton /> : null}
          </jsxRuntime.Fragment>
        ) : null}
      </CodeActions>
    );
  },
  (arg1, arg2) => arg1.className === arg2.className && wJ(arg1.node, arg2.node),
);
MarkdownCode.displayName = `MarkdownCode`;
var Zer = (0, React.memo)(
  MarkdownImage,
  (arg1, arg2) => arg1.className === arg2.className && wJ(arg1.node, arg2.node),
);
Zer.displayName = `MarkdownImg`;
var MarkdownBlock = (0, React.memo)(
  ({ children, node, ...rest }) => {
    let result = (Array.isArray(children) ? children : [children]).filter(
      (item) => item != null && item !== ``,
    );
    if (result.length === 1 && (0, React.isValidElement)(result[0])) {
      let tagName = result[0].props.node?.tagName;
      if (tagName === `img` || (tagName === `code` && `data-block` in result[0].props))
        return <jsxRuntime.Fragment>{children}</jsxRuntime.Fragment>;
    }
    return <p {...rest}>{children}</p>;
  },
  (arg1, arg2) => TJ(arg1, arg2),
);
MarkdownBlock.displayName = `MarkdownParagraph`;
var $er = {
  ol: OrderedList,
  li: ListItem,
  ul: UnorderedList,
  hr: HorizontalRule,
  strong: MarkdownParagraph,
  a: MarkdownLink,
  h1: MarkdownStrong,
  h2: HeadingOne,
  h3: HeadingTwo,
  h4: HeadingThree,
  h5: HeadingFour,
  h6: HeadingFive,
  table: HeadingSix,
  thead: TableHead,
  tbody: TableBodyMarkdown,
  tr: TableRow,
  th: TableHeaderCell,
  td: TableCell,
  blockquote: MarkdownQuote,
  code: MarkdownCode,
  img: Zer,
  pre: ({ children }) =>
    (0, React.isValidElement)(children)
      ? (0, React.cloneElement)(children, {
          "data-block": `true`,
        })
      : children,
  sup: MarkdownPre,
  sub: Footnotes,
  p: MarkdownBlock,
  section: FootnoteLink,
};
var etr = /[\u0590-\u08FF\uFB1D-\uFDFF\uFE70-\uFEFF]/;
var ttr = /\p{L}/u;
function ntr(arg1) {
  let result = arg1
    .replace(/^#{1,6}\s+/gm, ``)
    .replace(/(\*{1,3}|_{1,3})/g, ``)
    .replace(/`[^`]*`/g, ``)
    .replace(/\[([^\]]*)\]\([^)]*\)/g, `$1`)
    .replace(/^[\s>*\-+\d.]+/gm, ``);
  for (let value of result) {
    if (etr.test(value)) return `rtl`;
    if (ttr.test(value)) return `ltr`;
  }
  return `ltr`;
}

var rtr = /^[ \t]{0,3}(`{3,}|~{3,})/;
var itr = /^\|?[ \t]*:?-{1,}:?[ \t]*(\|[ \t]*:?-{1,}:?[ \t]*)*\|?$/;
var atr = (arg1) => {
  let result = arg1.split(`
`),
    value = null,
    number = 0;
  for (let value2 of result) {
    let result2 = rtr.exec(value2);
    if (value === null) {
      if (result2) {
        let value3 = result2[1];
        value = value3[0];
        number = value3.length;
      }
    } else if (result2) {
      let value3 = result2[1],
        value4 = value3[0],
        value5 = value3.length;
      value4 === value && value5 >= number && ((value = null), (number = 0));
    }
  }
  return value !== null;
};
var otr = (arg1) => {
  let result = arg1.split(`
`);
  for (let value of result) {
    let result2 = value.trim();
    if (result2.length > 0 && result2.includes(`|`) && itr.test(result2)) return true;
  }
  return false;
};
var str = () => (arg1) => {
  WG(arg1, `html`, (arg12, arg2, arg3) => {
    !arg3 ||
      typeof arg2 != `number` ||
      (arg3.children[arg2] = {
        type: `text`,
        value: arg12.value,
      });
  });
};
var ctr = [];
var ltr = {
  allowDangerousHtml: true,
};
var DJ = new WeakMap();
var utr = new (class {
  constructor() {
    this.cache = new Map();
    this.keyCache = new WeakMap();
    this.maxSize = 100;
  }
  generateCacheKey(arg1) {
    let result = this.keyCache.get(arg1);
    if (result) return result;
    let rehypePlugins = arg1.rehypePlugins,
      remarkPlugins = arg1.remarkPlugins,
      remarkRehypeOptions = arg1.remarkRehypeOptions;
    if (!(rehypePlugins || remarkPlugins || remarkRehypeOptions)) {
      let text2 = `default`;
      this.keyCache.set(arg1, text2);
      return text2;
    }
    let handleAction = (arg12) => {
        if (!arg12 || arg12.length === 0) return ``;
        let text2 = ``;
        for (let number = 0; number < arg12.length; number += 1) {
          let value = arg12[number];
          if ((number > 0 && (text2 += `,`), Array.isArray(value))) {
            let [value2, value3] = value;
            if (typeof value2 == `function`) {
              let result3 = DJ.get(value2);
              result3 || ((result3 = value2.name), DJ.set(value2, result3));
              text2 += result3;
            } else text2 += String(value2);
            text2 += `:`;
            text2 += JSON.stringify(value3);
          } else if (typeof value == `function`) {
            let result3 = DJ.get(value);
            result3 || ((result3 = value.name), DJ.set(value, result3));
            text2 += result3;
          } else text2 += String(value);
        }
        return text2;
      },
      result2 = handleAction(rehypePlugins),
      text = `${handleAction(remarkPlugins)}::${result2}::${remarkRehypeOptions ? JSON.stringify(remarkRehypeOptions) : ``}`;
    this.keyCache.set(arg1, text);
    return text;
  }
  get(arg1) {
    let result = this.generateCacheKey(arg1),
      result2 = this.cache.get(result);
    result2 && (this.cache.delete(result), this.cache.set(result, result2));
    return result2;
  }
  set(arg1, arg2) {
    let result = this.generateCacheKey(arg1);
    if (this.cache.size >= this.maxSize) {
      let value = this.cache.keys().next().value;
      value && this.cache.delete(value);
    }
    this.cache.set(result, arg2);
  }
  clear() {
    this.cache.clear();
  }
})();
var MarkdownRenderer = (arg1) => {
  let result = ftr(arg1),
    value = arg1.children || ``;
  return ytr(result.runSync(result.parse(value), value), arg1);
};
var ftr = (arg1) => {
  let result = utr.get(arg1);
  if (result) return result;
  let result2 = mtr(arg1);
  utr.set(arg1, result2);
  return result2;
};
var ptr = (arg1) => arg1.some((item) => (Array.isArray(item) ? item[0] === OHn : item === OHn));
var mtr = (arg1) => {
  let value = arg1.rehypePlugins || ctr,
    value2 = arg1.remarkPlugins || ctr,
    value3 = ptr(value) ? value2 : [...value2, str],
    value4 = arg1.remarkRehypeOptions
      ? {
          ...ltr,
          ...arg1.remarkRehypeOptions,
        }
      : ltr;
  return JZn().use(MXn).use(value3).use(SZn, value4).use(value);
};
var htr = (arg1) => arg1;
var gtr = (arg1, arg2, arg3, arg4) => {
  arg3
    ? arg1.children.splice(arg2, 1)
    : (arg1.children[arg2] = {
        type: `text`,
        value: arg4,
      });
};
var _tr = (arg1, arg2) => {
  for (let value in JYn)
    if (Object.hasOwn(JYn, value) && Object.hasOwn(arg1.properties, value)) {
      let value2 = arg1.properties[value],
        value3 = JYn[value];
      (value3 === null || value3.includes(arg1.tagName)) &&
        (arg1.properties[value] = arg2(String(value2 || ``), value, arg1) ?? void 0);
    }
};
var vtr = (arg1, arg2, arg3, arg4, arg5, arg6) => {
  let value = false;
  arg4 ? (value = !arg4.includes(arg1.tagName)) : arg5 && (value = arg5.includes(arg1.tagName));
  !value && arg6 && typeof arg2 == `number` && (value = !arg6(arg1, arg2, arg3));
  return value;
};
var ytr = (arg1, arg2) => {
  let { allowElement, allowedElements, disallowedElements, skipHtml, unwrapDisallowed, urlTransform } =
    arg2;
  if (allowElement || allowedElements || disallowedElements || skipHtml || urlTransform) {
    let value = urlTransform || htr;
    WG(arg1, (arg12, arg22, arg3) => {
      if (arg12.type === `raw` && arg3 && typeof arg22 == `number`)
        return (gtr(arg3, arg22, skipHtml, arg12.value), arg22);
      if (
        arg12.type === `element` &&
        (_tr(arg12, value),
        vtr(arg12, arg22, arg3, allowedElements, disallowedElements, allowElement) &&
          arg3 &&
          typeof arg22 == `number`)
      )
        return (
          unwrapDisallowed && arg12.children
            ? arg3.children.splice(arg22, 1, ...arg12.children)
            : arg3.children.splice(arg22, 1),
          arg22
        );
    });
  }
  return DYn(arg1, {
    Fragment: jsxRuntime.Fragment,
    components: arg2.components,
    ignoreInvalidStyle: true,
    jsx: jsxRuntime.jsx,
    jsxs: jsxRuntime.jsxs,
    passKeys: true,
    passNode: true,
  });
};
var btr = /\[\^[\w-]{1,200}\](?!:)/;
var xtr = /\[\^[\w-]{1,200}\]:/;
var Str = /<(\w+)[\s>]/;
var Ctr = new Set([
  `area`,
  `base`,
  `br`,
  `col`,
  `embed`,
  `hr`,
  `img`,
  `input`,
  `link`,
  `meta`,
  `param`,
  `source`,
  `track`,
  `wbr`,
]);
var wtr = new Map();
var Ttr = new Map();
var Etr = (arg1) => {
  let result = arg1.toLowerCase(),
    result2 = wtr.get(result);
  if (result2) return result2;
  let result3 = RegExp(`<${result}(?=[\\s>/])[^>]*>`, `gi`);
  wtr.set(result, result3);
  return result3;
};
var Dtr = (arg1) => {
  let result = arg1.toLowerCase(),
    result2 = Ttr.get(result);
  if (result2) return result2;
  let result3 = RegExp(`</${result}(?=[\\s>])[^>]*>`, `gi`);
  Ttr.set(result, result3);
  return result3;
};
var Otr = (arg1, arg2) => {
  if (Ctr.has(arg2.toLowerCase())) return 0;
  let result = arg1.match(Etr(arg2));
  if (!result) return 0;
  let number = 0;
  for (let value of result) value.trimEnd().endsWith(`/>`) || (number += 1);
  return number;
};
var ktr = (arg1, arg2) => {
  let result = arg1.match(Dtr(arg2));
  return result ? result.length : 0;
};
var Atr = (arg1) => {
  let number = 0;
  for (let number2 = 0; number2 < arg1.length - 1; number2 += 1)
    arg1[number2] === `$` && arg1[number2 + 1] === `$` && ((number += 1), (number2 += 1));
  return number;
};
var jtr = (arg1) => {
  let result = btr.test(arg1),
    result2 = xtr.test(arg1);
  if (result || result2) return [arg1];
  let result3 = fJ.lex(arg1, {
      gfm: true,
    }),
    items = [],
    items2 = [],
    value = false;
  for (let value2 of result3) {
    let raw = value2.raw,
      value3 = items.length;
    if (items2.length > 0) {
      items[value3 - 1] += raw;
      let result4 = items2.at(-1),
        result5 = Otr(raw, result4),
        result6 = ktr(raw, result4);
      for (let number = 0; number < result5; number += 1) items2.push(result4);
      for (let number = 0; number < result6; number += 1)
        items2.length > 0 && items2.at(-1) === result4 && items2.pop();
    } else {
      if (value2.type === `html` && value2.block) {
        let result4 = raw.match(Str);
        if (result4) {
          let value4 = result4[1];
          Otr(raw, value4) > ktr(raw, value4) && items2.push(value4);
        }
      }
      if (value3 > 0 && !value) {
        let value4 = items[value3 - 1];
        if (Atr(value4) % 2 == 1) {
          items[value3 - 1] = value4 + raw;
          continue;
        }
      }
      items.push(raw);
      value2.type !== `space` && (value = value2.type === `code`);
    }
  }
  return items;
};
var Mtr = (arg1, arg2) => {
  if (!arg2.length) return arg1;
  let value = arg1;
  for (let value2 of arg2) {
    let result = RegExp(`(<${value2}(?=[\\s>/])[^>]*>)([\\s\\S]*?)(</${value2}\\s*>)`, `gi`);
    value = value.replace(result, (arg12, arg22, arg3, arg4) => {
      if (
        !arg3.includes(`

`)
      )
        return arg22 + arg3 + arg4;
      let result2 = arg3.replace(
        /\n\n/g,
        `
<!---->
`,
      );
      return `${arg22}${
        (result2.startsWith(`
`)
          ? ``
          : `
`) +
        result2 +
        (result2.endsWith(`
`)
          ? ``
          : `
`)
      }${arg4}

`;
    });
  }
  return value;
};
var Ntr = /([\\`*_~[\]|])/g;
var Ptr = (arg1) => arg1.replace(Ntr, `\\$1`);
var Ftr = (arg1, arg2) => {
  if (!arg2.length) return arg1;
  let value = arg1;
  for (let value2 of arg2) {
    let result = RegExp(`(<${value2}(?=[\\s>/])[^>]*>)([\\s\\S]*?)(</${value2}\\s*>)`, `gi`);
    value = value.replace(
      result,
      (arg12, arg22, arg3, arg4) => arg22 + Ptr(arg3).replace(/\n\n/g, `&#10;&#10;`) + arg4,
    );
  }
  return value;
};
var Itr = (arg1) =>
  arg1.type === `text`
    ? arg1.value
    : `children` in arg1 && Array.isArray(arg1.children)
      ? arg1.children.map(Itr).join(``)
      : ``;
var Ltr = (arg1) => (arg12) => {
  if (!arg1 || arg1.length === 0) return;
  let value = new Set(arg1.map((item) => item.toLowerCase()));
  WG(arg12, `element`, (arg13) => {
    if (value.has(arg13.tagName.toLowerCase())) {
      let result = Itr(arg13);
      arg13.children = result
        ? [
            {
              type: `text`,
              value: result,
            },
          ]
        : [];
    }
  });
};
var Rtr = () => (arg1) => {
  WG(arg1, `code`, (arg12) => {
    arg12.meta &&
      ((arg12.data = arg12.data ?? {}),
      (arg12.data.hProperties = {
        ...(arg12.data.hProperties ?? {}),
        metastring: arg12.meta,
      }));
  });
};
var ztr = /^[ \t]*<[\w!/?-]/;
var Btr = /(^|\n)[ \t]{4,}(?=<[\w!/?-])/g;
var Vtr = (arg1) =>
  typeof arg1 != `string` || arg1.length === 0 || !ztr.test(arg1) ? arg1 : arg1.replace(Btr, `$1`);
var OJ = {
  ...sq,
  protocols: {
    ...sq.protocols,
    href: [...(sq.protocols?.href ?? []), `tel`],
  },
  attributes: {
    ...sq.attributes,
    code: [...(sq.attributes?.code ?? []), `metastring`],
  },
};
var kJ = {
  raw: OHn,
  sanitize: [UHn, OJ],
  harden: [
    pLn,
    {
      allowedImagePrefixes: [`*`],
      allowedLinkPrefixes: [`*`],
      allowedProtocols: [`*`],
      defaultOrigin: void 0,
      allowDataImages: true,
    },
  ],
};
var Htr = {
  gfm: [Mqn, {}],
  codeMeta: Rtr,
};
var Utr = Object.values(kJ);
var Wtr = Object.values(Htr);
var Gtr = {
  block: ` ▋`,
  circle: ` ●`,
};
var Ktr = [`github-light`, `github-dark`];
var qtr = {
  enabled: true,
};
var MarkdownContext = (0, React.createContext)({
  shikiTheme: Ktr,
  controls: true,
  isAnimating: false,
  lineNumbers: true,
  mode: `streaming`,
  mermaid: void 0,
  linkSafety: qtr,
});
var StreamBlock = (0, React.memo)(
  ({
    content,
    shouldParseIncompleteMarkdown,
    shouldNormalizeHtmlIndentation,
    index,
    isIncomplete,
    dir: dir2,
    animatePlugin,
    ...rest
  }) => {
    if (animatePlugin) {
      let lastRenderCharCount = animatePlugin.getLastRenderCharCount();
      animatePlugin.setPrevContentLength(lastRenderCharCount);
    }
    let value = typeof content == `string` && shouldNormalizeHtmlIndentation ? Vtr(content) : content,
      result = <MarkdownRenderer {...rest}>{value}</MarkdownRenderer>;
    return (
      <CodeThemeContext.Provider value={isIncomplete}>
        {dir2 ? (
          <div
            dir={dir2}
            style={{
              display: `contents`,
            }}
          >
            {result}
          </div>
        ) : (
          result
        )}
      </CodeThemeContext.Provider>
    );
  },
  (arg1, arg2) => {
    if (
      arg1.content !== arg2.content ||
      arg1.shouldNormalizeHtmlIndentation !== arg2.shouldNormalizeHtmlIndentation ||
      arg1.index !== arg2.index ||
      arg1.isIncomplete !== arg2.isIncomplete ||
      arg1.dir !== arg2.dir
    )
      return false;
    if (arg1.components !== arg2.components) {
      let result = Object.keys(arg1.components || {}),
        result2 = Object.keys(arg2.components || {});
      if (
        result.length !== result2.length ||
        result.some((item) => arg1.components?.[item] !== arg2.components?.[item])
      )
        return false;
    }
    return arg1.rehypePlugins === arg2.rehypePlugins && arg1.remarkPlugins === arg2.remarkPlugins;
  },
);
StreamBlock.displayName = `Block`;
var Streamdown = (0, React.memo)(
  ({
    children,
    mode = `streaming`,
    dir: dir2,
    parseIncompleteMarkdown = true,
    normalizeHtmlIndentation = false,
    components,
    rehypePlugins = Utr,
    remarkPlugins = Wtr,
    className,
    shikiTheme = Ktr,
    mermaid,
    controls = true,
    isAnimating = false,
    animated,
    BlockComponent = StreamBlock,
    parseMarkdownIntoBlocksFn = jtr,
    caret,
    plugins,
    remend,
    linkSafety = qtr,
    lineNumbers = true,
    allowedTags,
    literalTagContent,
    translations,
    icons,
    prefix,
    onAnimationStart,
    onAnimationEnd,
    ...rest
  }) => {
    let id2 = React.useId(),
      [value, value2] = React.useTransition(),
      memo = React.useMemo(() => M$n(prefix), [prefix]),
      ref = React.useRef(null),
      ref2 = React.useRef(onAnimationStart),
      ref3 = React.useRef(onAnimationEnd);
    ref2.current = onAnimationStart;
    ref3.current = onAnimationEnd;
    React.useEffect(() => {
      var value4, value5, value6;
      if (mode === `static`) return;
      let value7 = ref.current;
      ref.current = isAnimating;
      value7 === null
        ? isAnimating && ((value4 = ref2.current) == null || value4.call(ref2))
        : isAnimating && !value7
          ? (value5 = ref2.current) == null || value5.call(ref2)
          : !isAnimating && value7 && ((value6 = ref3.current) == null || value6.call(ref3));
    }, [isAnimating, mode]);
    let memo2 = React.useMemo(() => (allowedTags ? Object.keys(allowedTags) : []), [allowedTags]),
      memo3 = React.useMemo(() => {
        if (typeof children != `string`) return ``;
        let value4 = mode === `streaming` && parseIncompleteMarkdown ? aYn(children, remend) : children;
        literalTagContent && literalTagContent.length > 0 && (value4 = Ftr(value4, literalTagContent));
        memo2.length > 0 && (value4 = Mtr(value4, memo2));
        return value4;
      }, [children, mode, parseIncompleteMarkdown, remend, memo2, literalTagContent]),
      memo4 = React.useMemo(() => parseMarkdownIntoBlocksFn(memo3), [memo3, parseMarkdownIntoBlocksFn]),
      [state, setState] = React.useState(memo4);
    React.useEffect(() => {
      mode === `streaming` && !memo8
        ? value2(() => {
            setState(memo4);
          })
        : setState(memo4);
    }, [memo4, mode]);
    let value3 = mode === `streaming` ? state : memo4,
      memo5 = React.useMemo(() => (dir2 === `auto` ? value3.map(ntr) : void 0), [value3, dir2]),
      memo6 = React.useMemo(() => value3.map((item, index) => `${id2}-${index}`), [value3.length, id2]),
      memo7 = React.useMemo(
        () => (animated === true ? `true` : animated ? JSON.stringify(animated) : ``),
        [animated],
      ),
      memo8 = React.useMemo(() => (memo7 ? (memo7 === `true` ? D$n() : D$n(animated)) : null), [memo7]),
      memo9 = React.useMemo(
        () => ({
          shikiTheme: plugins?.code?.getThemes() ?? shikiTheme,
          controls,
          isAnimating,
          lineNumbers,
          mode,
          mermaid,
          linkSafety,
        }),
        [shikiTheme, controls, isAnimating, lineNumbers, mode, mermaid, linkSafety, plugins?.code],
      ),
      memo10 = React.useMemo(() => (translations ? JSON.stringify(translations) : ``), [translations]),
      memo11 = React.useMemo(
        () => ({
          ...q$n,
          ...translations,
        }),
        [memo10],
      ),
      memo12 = React.useMemo(() => {
        let { inlineCode, ...rest2 } = components ?? {},
          options = {
            ...$er,
            ...rest2,
          };
        if (inlineCode) {
          let code = options.code;
          options.code = (arg1) =>
            `data-block` in arg1
              ? code
                ? (0, React.createElement)(code, arg1)
                : null
              : (0, React.createElement)(inlineCode, arg1);
        }
        return options;
      }, [components]),
      memo13 = React.useMemo(() => {
        let items = [];
        plugins != null && plugins.cjk && (items = [...items, ...plugins.cjk.remarkPluginsBefore]);
        items = [...items, ...remarkPlugins];
        plugins != null && plugins.cjk && (items = [...items, ...plugins.cjk.remarkPluginsAfter]);
        plugins != null && plugins.math && (items = [...items, plugins.math.remarkPlugin]);
        return items;
      }, [remarkPlugins, plugins?.math, plugins?.cjk]),
      memo14 = React.useMemo(() => {
        let value4 = rehypePlugins;
        if (allowedTags && Object.keys(allowedTags).length > 0 && rehypePlugins === Utr) {
          let options = {
            ...OJ,
            tagNames: [...(OJ.tagNames ?? []), ...Object.keys(allowedTags)],
            attributes: {
              ...OJ.attributes,
              ...allowedTags,
            },
          };
          value4 = [kJ.raw, [UHn, options], kJ.harden];
        }
        literalTagContent &&
          literalTagContent.length > 0 &&
          (value4 = [...value4, [Ltr, literalTagContent]]);
        plugins != null && plugins.math && (value4 = [...value4, plugins.math.rehypePlugin]);
        memo8 && isAnimating && (value4 = [...value4, memo8.rehypePlugin]);
        return value4;
      }, [rehypePlugins, plugins?.math, memo8, isAnimating, allowedTags, literalTagContent]),
      memo15 = React.useMemo(() => {
        if (!isAnimating || value3.length === 0) return false;
        let result = value3.at(-1);
        return atr(result) || otr(result);
      }, [isAnimating, value3]),
      memo16 = React.useMemo(
        () =>
          caret && isAnimating && !memo15
            ? {
                "--streamdown-caret": `"${Gtr[caret]}"`,
              }
            : void 0,
        [caret, isAnimating, memo15],
      );
    return mode === `static` ? (
      <MarkdownConfigContext.Provider value={memo11}>
        <LinkPreview.Provider value={plugins ?? null}>
          <MarkdownContext.Provider value={memo9}>
            <MarkdownIconProvider icons={icons}>
              <CodeSettingsContext.Provider value={memo}>
                <div
                  className={memo(
                    `space-y-4 whitespace-normal [&>*:first-child]:mt-0 [&>*:last-child]:mb-0`,
                    className,
                  )}
                  dir={dir2 === `auto` ? ntr(memo3) : dir2}
                >
                  <MarkdownRenderer
                    components={memo12}
                    rehypePlugins={memo14}
                    remarkPlugins={memo13}
                    {...rest}
                  >
                    {memo3}
                  </MarkdownRenderer>
                </div>
              </CodeSettingsContext.Provider>
            </MarkdownIconProvider>
          </MarkdownContext.Provider>
        </LinkPreview.Provider>
      </MarkdownConfigContext.Provider>
    ) : (
      <MarkdownConfigContext.Provider value={memo11}>
        <LinkPreview.Provider value={plugins ?? null}>
          <MarkdownContext.Provider value={memo9}>
            <MarkdownIconProvider icons={icons}>
              <CodeSettingsContext.Provider value={memo}>
                <div
                  className={memo(
                    `space-y-4 whitespace-normal [&>*:first-child]:mt-0 [&>*:last-child]:mb-0`,
                    caret && !memo15
                      ? `[&>*:last-child]:after:inline [&>*:last-child]:after:align-baseline [&>*:last-child]:after:content-[var(--streamdown-caret)]`
                      : null,
                    className,
                  )}
                  style={memo16}
                >
                  {value3.length === 0 && caret && isAnimating && <span />}
                  {value3.map((item, index) => {
                    let value4 = index === value3.length - 1,
                      value5 = isAnimating && value4 && atr(item);
                    return jsxRuntime.jsx(
                      BlockComponent,
                      {
                        animatePlugin: memo8,
                        components: memo12,
                        content: item,
                        dir: memo5?.[index] ?? (dir2 === `auto` ? void 0 : dir2),
                        index,
                        isIncomplete: value5,
                        rehypePlugins: memo14,
                        remarkPlugins: memo13,
                        shouldNormalizeHtmlIndentation: normalizeHtmlIndentation,
                        shouldParseIncompleteMarkdown: parseIncompleteMarkdown,
                        ...rest,
                      },
                      memo6[index],
                    );
                  })}
                </div>
              </CodeSettingsContext.Provider>
            </MarkdownIconProvider>
          </MarkdownContext.Provider>
        </LinkPreview.Provider>
      </MarkdownConfigContext.Provider>
    );
  },
  (arg1, arg2) =>
    arg1.children === arg2.children &&
    arg1.shikiTheme === arg2.shikiTheme &&
    arg1.isAnimating === arg2.isAnimating &&
    arg1.animated === arg2.animated &&
    arg1.mode === arg2.mode &&
    arg1.plugins === arg2.plugins &&
    arg1.className === arg2.className &&
    arg1.linkSafety === arg2.linkSafety &&
    arg1.lineNumbers === arg2.lineNumbers &&
    arg1.normalizeHtmlIndentation === arg2.normalizeHtmlIndentation &&
    arg1.literalTagContent === arg2.literalTagContent &&
    JSON.stringify(arg1.translations) === JSON.stringify(arg2.translations) &&
    arg1.prefix === arg2.prefix &&
    arg1.dir === arg2.dir,
);
Streamdown.displayName = `Streamdown`;

export { MarkdownContext, Streamdown, kJ };
