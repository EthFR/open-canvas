import {
  AppWindowIcon,
  FileCodeIcon,
  FormattedMessage,
  GlobeIcon,
  IpcSingleton,
  Logger,
  ModalContent,
  ModalTitle,
  Mu,
  Qj,
  React,
  ShaderExample,
  ShaderExamples,
  ShaderPreview,
  SmartphoneIcon,
  XO,
  a9n,
  classNames,
  defineMessages,
  eH,
  f9n,
  gwt,
  hx,
  i9n,
  jsxRuntime,
  l9n,
  nH,
  p9n,
  platform,
  r9n,
  rH,
  rin,
  shaderExamples,
  tH,
  useAnalytics,
  useIntl,
  useModal,
  useOptionalSceneManager,
  xwt,
} from "../runtime.js";

var goodiesLogger = new Logger(`editor:goodies`);
function GoodiesCategoryButton({ label, icon, isActive, onClick }) {
  return (
    <button
      type="button"
      onClick={onClick}
      aria-pressed={isActive}
      className={classNames(
        `inline-flex items-center gap-2 rounded-md px-3 py-1.5 text-xs transition-colors`,
        isActive
          ? `bg-background text-foreground shadow-sm`
          : `text-muted-foreground hover:text-foreground`,
      )}
    >
      {icon}
      {label}
    </button>
  );
}

function GoodiesHeading({ label }) {
  return (
    <div className="pointer-events-none absolute inset-0 flex items-center justify-center opacity-0 transition-opacity group-hover:opacity-100">
      <span className="rounded bg-zinc-950/55 px-2 py-0.5 text-[11px] font-medium text-white/90 shadow-sm dark:bg-zinc-50/65 dark:text-zinc-950/85">
        {label}
      </span>
    </div>
  );
}

var x9n = {
  fill: `object-fill`,
  cover: `object-cover`,
  contain: `object-contain`,
  none: `object-none`,
  "scale-down": `object-scale-down`,
};
var S9n = {
  "design-system": {
    width: `w-[320px]`,
    height: `h-[192px]`,
  },
  script: {
    width: `w-[400px]`,
    height: `h-[240px]`,
  },
  shader: {
    width: `w-[263px]`,
    height: `h-[148px]`,
  },
};
function GoodiesCard({ item, baseUri, onClick, actionLabel, onCopyShaderAsFill, copyingShaderAsFill }) {
  let intl = useIntl(),
    value = item.thumbnail ? rH(item.thumbnail, baseUri) : void 0,
    value2 = S9n[item.kind],
    value3 = item.kind === `shader`,
    value4 = item.kind === `script`,
    value5 = item.kind === `design-system`,
    value6 = false,
    text = `fill`;
  switch (item.kind) {
    case `design-system`:
      break;
    case `script`:
      value6 = true;
      break;
    case `shader`:
      text = item.thumbnailFit ?? `fill`;
      break;
    default: {
      let value7 = item;
      goodiesLogger.error(`Unknown goodie kind:`, value7);
      break;
    }
  }
  return (
    <div
      className={classNames(
        `@container/shader-card flex flex-col gap-2 flex-shrink-0 text-left group`,
        value2.width,
      )}
    >
      <div className="group/shader-preview relative">
        <button
          type="button"
          aria-label={intl.formatMessage(
            {
              id: `goodies.card.actionLabel`,
              defaultMessage: `{action}: {name}`,
            },
            {
              action: actionLabel,
              name: item.name,
            },
          )}
          onClick={() => onClick()}
          className="w-full focus:outline-none"
        >
          <div
            className={classNames(
              `w-full rounded-sm`,
              value2.height,
              (value || value3) && `group-hover:ring-2 group-hover:ring-light-blue`,
            )}
          >
            <div
              className={classNames(
                `h-full w-full overflow-hidden rounded-sm`,
                value3
                  ? classNames(
                      `bg-black`,
                      value && text === `contain` && `p-3`,
                      !value && `flex items-center justify-center`,
                    )
                  : value
                    ? value6
                      ? `bg-white bg-contain bg-center bg-no-repeat`
                      : `bg-cover bg-center bg-zinc-300 dark:bg-zinc-700`
                    : `bg-zinc-200 dark:bg-zinc-800 flex items-center justify-center`,
              )}
              style={
                value && !value3
                  ? {
                      backgroundImage: `url(${value})`,
                    }
                  : void 0
              }
            >
              {item.kind === `shader` && item.exampleFile ? (
                <ShaderPreview item={item} baseUri={baseUri} />
              ) : value && value3 ? (
                <img
                  src={value}
                  alt=""
                  draggable={false}
                  className={classNames(`h-full w-full`, x9n[text])}
                />
              ) : value ? null : (
                <FileCodeIcon className="w-8 h-8 text-zinc-400 dark:text-zinc-500" />
              )}
            </div>
          </div>
        </button>
        {item.kind === `shader` ? (
          <ShaderExample
            item={item}
            onSelect={onClick}
            onCopy={onCopyShaderAsFill}
            copying={copyingShaderAsFill}
          />
        ) : (
          <GoodiesHeading label={actionLabel} />
        )}
      </div>
      <div className="flex items-center justify-between gap-2">
        <span className="min-w-0 truncate text-xs font-medium leading-4 text-zinc-800 dark:text-zinc-200">
          {item.name}
        </span>
        {value5 && (
          <span className="shrink-0 rounded-full border border-foreground bg-card px-1.5 py-1 font-mono text-[10px] font-semibold leading-none text-foreground shadow-md">{`.pen`}</span>
        )}
        {value4 && (
          <span className="shrink-0 rounded-full border border-foreground bg-card px-1.5 py-1 font-mono text-[10px] font-semibold leading-none text-foreground shadow-md">{`.js`}</span>
        )}
        {value3 && (
          <span className="shrink-0 rounded-full border border-foreground bg-card px-1.5 py-1 font-mono text-[10px] font-semibold leading-none text-foreground shadow-md">{`.glsl`}</span>
        )}
      </div>
    </div>
  );
}

function MoreGoodiesCard({ kind, onClick }) {
  if (kind === `style`)
    return (
      <button
        type="button"
        onClick={onClick}
        className={classNames(
          `flex flex-col gap-2 flex-shrink-0 rounded-sm p-1 text-left group`,
          `w-[240px] h-[368px]`,
          `hover:bg-zinc-200 dark:hover:bg-zinc-800`,
          `focus:outline-none`,
        )}
      >
        <div
          className={classNames(
            `flex flex-1 min-h-0 items-center justify-center rounded-sm`,
            `bg-zinc-200 dark:bg-zinc-800`,
            `border border-dashed border-zinc-300 dark:border-zinc-600`,
            `group-hover:bg-zinc-300 dark:group-hover:bg-zinc-700`,
          )}
        >
          <span className="text-sm text-muted-foreground group-hover:text-foreground">
            <FormattedMessage id="goodies.card.more" defaultMessage="More…" />
          </span>
        </div>
      </button>
    );
  let value = S9n[kind];
  return (
    <button
      type="button"
      onClick={onClick}
      className={classNames(
        `flex flex-col gap-2 flex-shrink-0 text-left group focus:outline-none`,
        value.width,
      )}
    >
      <div
        className={classNames(
          `w-full rounded-sm overflow-hidden flex items-center justify-center`,
          `bg-zinc-200 dark:bg-zinc-800`,
          `border border-dashed border-zinc-300 dark:border-zinc-600`,
          `group-hover:bg-zinc-300 dark:group-hover:bg-zinc-700`,
          value.height,
        )}
      >
        <span className="text-sm text-muted-foreground group-hover:text-foreground">
          <FormattedMessage id="goodies.card.more" defaultMessage="More…" />
        </span>
      </div>
    </button>
  );
}

var sH = defineMessages({
  landingPage: {
    id: `goodies.style.platform.landingPage`,
    defaultMessage: `Landing page`,
  },
  webApp: {
    id: `goodies.style.platform.webApp`,
    defaultMessage: `Web App`,
  },
  mobileApp: {
    id: `goodies.style.platform.mobileApp`,
    defaultMessage: `Mobile App`,
  },
});
var cH = defineMessages({
  useShaderExample: {
    id: `goodies.action.useShaderExample`,
    defaultMessage: `Use shader example`,
  },
  copyToAgent: {
    id: `goodies.action.copyToAgent`,
    defaultMessage: `Copy to Agent`,
  },
  openDocument: {
    id: `goodies.action.openDocument`,
    defaultMessage: `Open Document`,
  },
  insertToCanvas: {
    id: `goodies.action.insertToCanvas`,
    defaultMessage: `Insert to Canvas`,
  },
});
var lH = [
  {
    id: `landing-page`,
    label: sH.landingPage,
    icon: GlobeIcon,
  },
  {
    id: `web-app`,
    label: sH.webApp,
    icon: AppWindowIcon,
  },
  {
    id: `mobile-app`,
    label: sH.mobileApp,
    icon: SmartphoneIcon,
  },
];
function StyleCard({ style, baseUri, onClick, actionLabel, compact = false, previewPlatform }) {
  let intl = useIntl(),
    label = lH.find(({ id: id2 }) => id2 === previewPlatform)?.label,
    value =
      previewPlatform === `mobile-app`
        ? style.thumbnailMobile
        : previewPlatform === `web-app`
          ? style.thumbnailWebApp
          : style.thumbnailWeb;
  return (
    <button
      type="button"
      onClick={onClick}
      className={classNames(
        `flex flex-col gap-3 flex-shrink-0 rounded-sm text-left group`,
        `p-1`,
        previewPlatform
          ? compact
            ? `w-fit`
            : previewPlatform === `mobile-app`
              ? `w-full max-w-[460px] justify-self-center`
              : `w-full`
          : compact
            ? `w-[720px] h-[380px]`
            : `w-[800px] h-[420px]`,
        `focus:outline-none`,
      )}
    >
      {previewPlatform ? (
        <div className="relative w-full overflow-hidden rounded-sm bg-zinc-200 group-hover:ring-2 group-hover:ring-light-blue dark:bg-zinc-800">
          <img
            src={`${baseUri}${value}`}
            alt={intl.formatMessage(
              {
                id: `goodies.style.previewAlt`,
                defaultMessage: `{style} {platform} preview`,
              },
              {
                style: style.name,
                platform: label ? intl.formatMessage(label) : ``,
              },
            )}
            loading="lazy"
            decoding="async"
            draggable={false}
            className={compact ? `block h-[360px] w-auto max-w-none` : `block h-auto w-full`}
          />
          <GoodiesHeading label={actionLabel} />
        </div>
      ) : (
        <div className="relative grid grid-cols-[1fr_2.5fr_1fr] gap-4 flex-1 min-h-0 rounded-sm group-hover:ring-2 group-hover:ring-light-blue">
          {[
            {
              label: sH.landingPage,
              thumbnail: style.thumbnailWeb,
            },
            {
              label: sH.webApp,
              thumbnail: style.thumbnailWebApp,
            },
            {
              label: sH.mobileApp,
              thumbnail: style.thumbnailMobile,
            },
          ].map(({ label: label2, thumbnail }) => (
            <div className="flex min-h-0 min-w-0 flex-col gap-2" key={label2.id}>
              <div className="flex flex-1 min-h-0 items-center justify-center overflow-hidden rounded-sm bg-zinc-200 dark:bg-zinc-800">
                {thumbnail ? (
                  <img
                    src={`${baseUri}${thumbnail}`}
                    alt={intl.formatMessage(
                      {
                        id: `goodies.style.previewAlt`,
                        defaultMessage: `{style} {platform} preview`,
                      },
                      {
                        style: style.name,
                        platform: intl.formatMessage(label2),
                      },
                    )}
                    loading="lazy"
                    decoding="async"
                    draggable={false}
                    className="h-full w-full object-contain object-top"
                  />
                ) : (
                  <span className="text-xs text-muted-foreground">
                    <FormattedMessage
                      id="goodies.style.previewComingSoon"
                      defaultMessage="Preview coming soon"
                    />
                  </span>
                )}
              </div>
              <span className="text-[10px] text-muted-foreground">{intl.formatMessage(label2)}</span>
            </div>
          ))}
          <GoodiesHeading label={actionLabel} />
        </div>
      )}
      {!(compact && previewPlatform) && (
        <div className="flex items-center justify-center gap-2 text-center">
          <span className="min-w-0 truncate text-xs font-medium leading-4 text-zinc-800 dark:text-zinc-200">
            {style.name}
          </span>
          <span className="shrink-0 rounded-full border border-foreground bg-card px-1.5 py-1 font-mono text-[10px] font-semibold leading-none text-foreground shadow-md">{`.md`}</span>
        </div>
      )}
    </button>
  );
}

function GoodiesItem({
  item,
  baseUri,
  onClick,
  compactStyle = false,
  onCopyShaderAsFill,
  copyingShaderAsFill,
}) {
  let result = useIntl().formatMessage(
    item.kind === `shader`
      ? cH.useShaderExample
      : item.kind === `style`
        ? cH.copyToAgent
        : item.kind === `design-system`
          ? cH.openDocument
          : cH.insertToCanvas,
  );
  switch (item.kind) {
    case `style`:
      return (
        <StyleCard
          style={item.style}
          baseUri={baseUri}
          actionLabel={result}
          compact={compactStyle}
          onClick={onClick}
        />
      );
    case `design-system`:
    case `script`:
    case `shader`:
      return (
        <GoodiesCard
          item={item}
          baseUri={baseUri}
          actionLabel={result}
          onClick={onClick}
          onCopyShaderAsFill={onCopyShaderAsFill}
          copyingShaderAsFill={copyingShaderAsFill}
        />
      );
    default: {
      let value = item;
      goodiesLogger.error(`Unknown goodie kind:`, value);
      return null;
    }
  }
}

function GoodiesGrid({
  items,
  baseUri,
  onSelect,
  align = `center`,
  onCopyShaderAsFill,
  copyingShaderAsFillId,
}) {
  return (
    <div
      className={classNames(
        `flex w-full flex-wrap gap-6 p-0.5`,
        align === `start` ? `justify-start` : `justify-center`,
      )}
    >
      {items.map((item) => (
        <GoodiesItem
          item={item}
          baseUri={baseUri}
          onClick={(event) => onSelect(event ?? item)}
          onCopyShaderAsFill={onCopyShaderAsFill}
          copyingShaderAsFill={copyingShaderAsFillId === item.id}
          key={item.id}
        />
      ))}
    </div>
  );
}

function GoodiesSection({ label, children }) {
  return (
    <div className="flex w-full flex-col gap-3">
      <h3 className="px-2 text-sm font-semibold text-zinc-900 dark:text-zinc-100">{label}</h3>
      {children}
    </div>
  );
}

var k9n = 10;
var A9n = 4;
function j9n() {
  return i9n.filter((item) => item.id !== `new` || platform.isVSCode);
}

function M9n(arg1, arg2) {
  let result = p9n(arg2),
    result2 = arg2.reduce((total, item) => total + item.examples.length, 0),
    result3 = i9n.filter((item) => item.id !== `new`).slice(0, k9n),
    value = j9n().length,
    result4 = arg1.filter(({ style }) => style.thumbnailWebApp).slice(0, A9n * lH.length);
  return [
    {
      section: `styles`,
      label: eH.styles,
      items: result4,
      moreKind: `style`,
      showMore: result4.length < arg1.length,
    },
    {
      section: `shaders`,
      label: eH.shaders,
      items: result,
      moreKind: `shader`,
      showMore: result.length < result2,
    },
    {
      section: `design-systems`,
      label: eH.designSystems,
      items: result3,
      moreKind: `design-system`,
      showMore: result3.length < value,
    },
    {
      section: `scripts`,
      label: eH.scripts,
      items: nH.slice(0, k9n),
      moreKind: `script`,
      showMore: nH.length > k9n,
    },
  ];
}

function FeaturedGoodies({
  baseUri,
  styles,
  shaderCategories,
  onNavigate,
  onSelect,
  onCopyShaderAsFill,
  copyingShaderAsFillId,
}) {
  let intl = useIntl();
  return (
    <div className="flex w-full flex-col gap-8">
      {M9n(styles, shaderCategories).map((item) =>
        item.section === `styles` ? (
          <GoodiesSection label={intl.formatMessage(item.label)} key={item.section}>
            <div className="flex w-full flex-nowrap items-start gap-2 overflow-x-auto px-2 py-2">
              {lH.flatMap(({ id: id2 }, index) =>
                item.items
                  .slice(index * A9n, (index + 1) * A9n)
                  .map((item2) =>
                    item2.kind === `style` ? (
                      <StyleCard
                        style={item2.style}
                        baseUri={baseUri}
                        previewPlatform={id2}
                        compact
                        actionLabel={intl.formatMessage(cH.copyToAgent)}
                        onClick={() => onSelect(item2)}
                        key={`${id2}-${item2.id}`}
                      />
                    ) : (
                      void 0
                    ),
                  ),
              )}
              {item.showMore && <MoreGoodiesCard kind="style" onClick={() => onNavigate(`styles`)} />}
            </div>
          </GoodiesSection>
        ) : (
          <GoodiesSection label={intl.formatMessage(item.label)} key={item.section}>
            <div className="flex w-full flex-nowrap gap-6 overflow-x-auto px-2 pt-0.5 pb-2">
              {item.items.map((item2) => (
                <GoodiesItem
                  item={item2}
                  baseUri={baseUri}
                  compactStyle
                  onClick={(event) => onSelect(event ?? item2)}
                  onCopyShaderAsFill={onCopyShaderAsFill}
                  copyingShaderAsFill={copyingShaderAsFillId === item2.id}
                  key={item2.id}
                />
              ))}
              {item.showMore && (
                <MoreGoodiesCard kind={item.moreKind} onClick={() => onNavigate(item.section)} />
              )}
            </div>
          </GoodiesSection>
        ),
      )}
    </div>
  );
}

function GoodiesCategories({
  baseUri,
  categories,
  onSelect,
  onCopyShaderAsFill,
  copyingShaderAsFillId,
}) {
  return (
    <ShaderExamples
      baseUri={baseUri}
      categories={categories}
      onSelect={onSelect}
      onCopy={onCopyShaderAsFill}
      copyingId={copyingShaderAsFillId}
    />
  );
}

function StyleGallery({ baseUri, styles, onSelect, onPlatformChange }) {
  let intl = useIntl(),
    [previewPlatform, setPreviewPlatform] = React.useState(`landing-page`),
    result = styles.filter(({ style }) => previewPlatform !== `web-app` || style.thumbnailWebApp);
  return (
    <div
      className={classNames(
        `@container flex w-full flex-col items-center gap-10 py-8 sm:gap-12 sm:py-10`,
        previewPlatform === `web-app`
          ? `px-[clamp(16px,calc((100%_-_900px)/4),288px)]`
          : `px-[clamp(16px,calc((100%_-_900px)/8),144px)]`,
      )}
    >
      <nav
        className="sticky top-0 z-10 inline-flex gap-1 rounded-lg border bg-muted p-1"
        aria-label={intl.formatMessage({
          id: `goodies.style.platformsLabel`,
          defaultMessage: `Style platforms`,
        })}
      >
        {lH.map(({ id: id2, label, icon }) => (
          <GoodiesCategoryButton
            label={intl.formatMessage(label)}
            icon={jsxRuntime.jsx(icon, {
              className: `size-4`,
            })}
            isActive={previewPlatform === id2}
            onClick={() => {
              id2 !== previewPlatform && (setPreviewPlatform(id2), onPlatformChange());
            }}
            key={id2}
          />
        ))}
      </nav>
      <div
        className={classNames(
          `grid items-start gap-x-16`,
          previewPlatform === `web-app` ? `grid-cols-2` : `grid-cols-3`,
          previewPlatform === `mobile-app` ? `w-5/6` : `w-full`,
          previewPlatform === `web-app`
            ? `gap-y-[clamp(24px,4cqw,64px)]`
            : `gap-y-[clamp(20px,3cqw,48px)]`,
          previewPlatform === `mobile-app` && `max-w-[1024px]`,
        )}
      >
        {result.map((item) => (
          <StyleCard
            style={item.style}
            baseUri={baseUri}
            onClick={() => onSelect(item)}
            actionLabel={intl.formatMessage(cH.copyToAgent)}
            previewPlatform={previewPlatform}
            key={`${previewPlatform}-${item.id}`}
          />
        ))}
      </div>
    </div>
  );
}

function GoodiesContent({
  section,
  baseUri,
  styles,
  shaderCategories,
  onSelect,
  onNavigate,
  onStylePlatformChange,
  onCopyShaderAsFill,
  copyingShaderAsFillId,
}) {
  switch (section) {
    case `featured`:
      return (
        <FeaturedGoodies
          baseUri={baseUri}
          styles={styles}
          shaderCategories={shaderCategories}
          onNavigate={onNavigate}
          onSelect={onSelect}
          onCopyShaderAsFill={onCopyShaderAsFill}
          copyingShaderAsFillId={copyingShaderAsFillId}
        />
      );
    case `shaders`:
      return (
        <GoodiesCategories
          baseUri={baseUri}
          categories={shaderCategories}
          onSelect={onSelect}
          onCopyShaderAsFill={onCopyShaderAsFill}
          copyingShaderAsFillId={copyingShaderAsFillId}
        />
      );
    case `styles`:
      return (
        <StyleGallery
          baseUri={baseUri}
          styles={styles}
          onSelect={onSelect}
          onPlatformChange={onStylePlatformChange}
        />
      );
    case `design-systems`: {
      let result = j9n();
      return <GoodiesGrid items={result} baseUri={baseUri} onSelect={onSelect} />;
    }
    case `scripts`:
      return <GoodiesGrid items={nH} baseUri={baseUri} onSelect={onSelect} />;
    default: {
      let value = section;
      goodiesLogger.error(`Unknown goodies section:`, value);
      return null;
    }
  }
}

function GoodiesDialog({ title: value, initialSection: value2 = `featured` } = {}) {
  let intl = useIntl(),
    value3 =
      value ??
      intl.formatMessage({
        id: `goodies.dialog.title`,
        defaultMessage: `Goodies`,
      }),
    iPC = IpcSingleton.getIPC(),
    result = XO(),
    analytics = useAnalytics(),
    { closeModal } = useModal(),
    optionalSceneManager = useOptionalSceneManager(),
    result2 = rin(),
    [section, setSection] = React.useState(value2),
    ref = React.useRef(null),
    [state, setState] = React.useState(false),
    [copyingShaderAsFillId, setCopyingShaderAsFillId] = React.useState(void 0),
    callback = React.useCallback(
      (arg1) => {
        goodiesLogger.debug(`Goodies design system: ${arg1.id}`);
        analytics.capture(`handleOpenTemplate:${arg1.id}`);
        let value4 = arg1.id === `welcome` && platform.isElectron ? `new` : arg1.id;
        iPC.notify(`open-temporary-document`, value4);
        closeModal();
      },
      [closeModal, iPC, analytics],
    ),
    callback2 = React.useCallback(
      async (arg1) => {
        let options = {
          type: `style`,
          name: arg1.name,
          description: [
            arg1.style,
            ...Object.entries(arg1.params).map(([value4, value5]) => `- ${value4}: ${value5}`),
          ].join(`
`),
        };
        if (result2) result2.emit(`addToChat`, gwt(options));
        else if (hx === `Cursor`) iPC.notify(`add-to-chat`, xwt(options));
        else
          try {
            await navigator.clipboard.writeText(xwt(options));
            Qj.success(
              intl.formatMessage({
                id: `goodies.toast.styleCopied`,
                defaultMessage: `Style guide copied to clipboard. Paste it into the agent chat.`,
              }),
            );
          } catch (error) {
            goodiesLogger.error(`Failed to copy to clipboard:`, error);
            Qj.error(
              intl.formatMessage({
                id: `goodies.toast.copyFailed`,
                defaultMessage: `Failed to copy to clipboard`,
              }),
            );
          }
        closeModal();
      },
      [closeModal, intl, iPC, result2],
    ),
    callback3 = React.useCallback(
      async (arg1) => {
        if (!state && optionalSceneManager) {
          setState(true);
          try {
            (await f9n(optionalSceneManager, arg1)) &&
              (analytics.capture(`goodies:insert-${arg1.kind}:${arg1.id}`), closeModal());
          } catch (error) {
            goodiesLogger.error(`Failed to insert goodie:`, error);
            Mu(error);
            Qj.error(
              intl.formatMessage(
                {
                  id: `goodies.toast.insertFailed`,
                  defaultMessage: `Failed to insert {name}`,
                },
                {
                  name: arg1.name,
                },
              ),
            );
          } finally {
            setState(false);
          }
        }
      },
      [closeModal, state, analytics, intl, optionalSceneManager],
    ),
    callback4 = React.useCallback(
      async (arg1) => {
        if (!copyingShaderAsFillId && optionalSceneManager) {
          setCopyingShaderAsFillId(arg1.id);
          try {
            let value4 = await l9n(optionalSceneManager, arg1),
              value5 = arg1.placement === tH.Effect ? `Effect` : `Fill`;
            value4
              ? (analytics.capture(`goodies:copy-shader-${value5.toLowerCase()}:${arg1.id}`),
                Qj.success(
                  intl.formatMessage(
                    {
                      id: `goodies.toast.propertyCopied`,
                      defaultMessage: `{property, select, effect {Effect copied to clipboard} other {Fill copied to clipboard}}`,
                    },
                    {
                      property: value5.toLowerCase(),
                    },
                  ),
                ))
              : Qj.error(
                  intl.formatMessage({
                    id: `goodies.toast.copyFillFailed`,
                    defaultMessage: `Failed to copy fill to clipboard`,
                  }),
                );
          } catch (error) {
            goodiesLogger.error(`Failed to copy shader property:`, error);
            Mu(error);
            Qj.error(
              intl.formatMessage(
                {
                  id: `goodies.toast.copyItemFailed`,
                  defaultMessage: `Failed to copy {name}`,
                },
                {
                  name: arg1.name,
                },
              ),
            );
          } finally {
            setCopyingShaderAsFillId(void 0);
          }
        }
      },
      [copyingShaderAsFillId, analytics, intl, optionalSceneManager],
    ),
    callback5 = React.useCallback(
      (arg1) => {
        switch (arg1.kind) {
          case `design-system`:
            callback(arg1);
            break;
          case `style`:
            callback2(arg1.style);
            break;
          case `script`:
          case `shader`:
            callback3(arg1);
            break;
          default: {
            let value4 = arg1;
            goodiesLogger.error(`Unknown goodie kind:`, value4);
            break;
          }
        }
      },
      [callback, callback3, callback2],
    );
  return (
    <ModalContent
      className={classNames(
        `flex h-[min(90%,90vh,calc(100%-8.25rem),calc(100vh-8.25rem))] w-full max-h-[min(90%,90vh,calc(100%-8.25rem),calc(100vh-8.25rem))] max-w-[calc(100%-2rem)] flex-col overflow-hidden p-0 gap-0`,
        `data-[state=open]:animate-none data-[state=closed]:animate-none`,
        `duration-0`,
        `bg-zinc-50 dark:bg-zinc-900 border border-zinc-200 dark:border-zinc-800`,
        `[&>button]:top-[16px] [&>button]:right-4`,
      )}
      onOpenAutoFocus={(event) => event.preventDefault()}
    >
      <ModalTitle className="sr-only">{value3}</ModalTitle>
      <div className="flex shrink-0 flex-row justify-between items-center border-b border-zinc-200 dark:border-zinc-800 px-4 py-2 text-center">
        <span className="text-[18px] font-medium leading-[28px] text-zinc-900 dark:text-zinc-100">
          {value3}
        </span>
        <nav
          className="inline-flex max-w-full flex-wrap justify-center gap-1 rounded-lg border bg-muted p-1"
          aria-label={intl.formatMessage({
            id: `goodies.dialog.sectionsLabel`,
            defaultMessage: `Goodies sections`,
          })}
        >
          {r9n.map((item) => (
            <GoodiesCategoryButton
              label={intl.formatMessage(item.label)}
              isActive={section === item.id}
              onClick={() => setSection(item.id)}
              key={item.id}
            />
          ))}
        </nav>
        <div>{`\xA0`}</div>
      </div>
      <div ref={ref} className="flex flex-1 min-h-0 flex-col items-center overflow-y-auto p-2">
        <GoodiesContent
          section={section}
          baseUri={result}
          styles={a9n}
          shaderCategories={shaderExamples}
          onSelect={callback5}
          onNavigate={setSection}
          onStylePlatformChange={() =>
            ref.current?.scrollTo({
              top: 0,
              left: 0,
              behavior: `instant`,
            })
          }
          onCopyShaderAsFill={callback4}
          copyingShaderAsFillId={copyingShaderAsFillId}
        />
      </div>
    </ModalContent>
  );
}

export { GoodiesDialog };
