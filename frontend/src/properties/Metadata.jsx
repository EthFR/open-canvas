import {
  AlignmentButton,
  BH,
  Button,
  ChevronsUpDownIcon,
  DialogDescriptionSlot,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  FormattedMessage,
  J,
  LH,
  Logger,
  MinusIcon,
  ModalContent,
  ModalHeader,
  ModalTitle,
  PropertyButton,
  PropertyGroup,
  PropertyRow,
  React,
  Tooltip,
  defineMessages,
  fQe,
  jsxRuntime,
  rw,
  useIntl,
  useProperty,
  useModal,
  useSceneManager,
  wL,
} from "../runtime.js";
import { buildPagesHtml } from "../../../engine/own/page.mjs";
import { PAGE_CLASSES } from "../../../engine/own/classes.mjs";

var metadataSectionLogger = new Logger(`editor:MetadataSection`);
var pPn = new Set([`type`, `sourceUrl`, `tag`, `htmlId`, `href`]);
function mPn(arg1) {
  return `data-${arg1.replace(/[A-Z]/g, (arg12) => `-${arg12.toLowerCase()}`)}`;
}

function MetadataRow({ label, children, title }) {
  return (
    <jsxRuntime.Fragment>
      <span className="text-muted-foreground">{label}</span>
      <Tooltip content={title} className="max-w-md break-all">
        <span className="truncate">{children}</span>
      </Tooltip>
    </jsxRuntime.Fragment>
  );
}

function MetadataSource({ metadata }) {
  let intl = useIntl(),
    value = typeof metadata.sourceUrl == `string` ? metadata.sourceUrl : void 0,
    value2 = typeof metadata.tag == `string` ? metadata.tag : void 0,
    value3 = typeof metadata.htmlId == `string` ? metadata.htmlId : void 0,
    value4 = typeof metadata.href == `string` ? metadata.href : void 0,
    value5;
  if (value4)
    try {
      value5 = new URL(value4, value).href;
    } catch {
      value5 = void 0;
    }
  let value6 = value;
  if (value)
    try {
      value6 = new URL(value).hostname || value;
    } catch {}
  let result = Object.entries(metadata).filter(
    (item) => !pPn.has(item[0]) && typeof item[1] == `string`,
  );
  return (
    <div className="grid grid-cols-[auto_minmax(0,1fr)] items-baseline gap-x-2 gap-y-1 text-xxs text-foreground">
      {value && (
        <MetadataRow
          label={intl.formatMessage({
            id: `properties.metadata.source`,
            defaultMessage: `Source`,
          })}
          title={value}
        >
          <a
            href={value}
            target="_blank"
            rel="noopener noreferrer"
            className="!text-foreground no-underline hover:underline"
          >
            {value6}
          </a>
        </MetadataRow>
      )}
      {value2 && (
        <MetadataRow
          label={intl.formatMessage({
            id: `properties.metadata.tag`,
            defaultMessage: `Tag`,
          })}
          title={value3 ? `${value2} #${value3}` : value2}
        >
          {value3 ? `${value2} #${value3}` : value2}
        </MetadataRow>
      )}
      {value4 && (
        <MetadataRow
          label={intl.formatMessage({
            id: `properties.metadata.link`,
            defaultMessage: `Link`,
          })}
          title={value4}
        >
          {value5 ? (
            <a
              href={value5}
              target="_blank"
              rel="noopener noreferrer"
              className="!text-foreground no-underline hover:underline"
            >
              {value4}
            </a>
          ) : (
            value4
          )}
        </MetadataRow>
      )}
      {result.map(([value7, value8]) => (
        <MetadataRow label={mPn(value7)} title={value8} key={value7}>
          {value8}
        </MetadataRow>
      ))}
    </div>
  );
}

function gPn(arg1) {
  try {
    let value = new URL(arg1);
    return value.protocol === `https:` && value.hostname === `unsplash.com` ? value : null;
  } catch {
    return null;
  }
}

function _Pn(arg1) {
  arg1.searchParams.set(`utm_source`, `pencil`);
  arg1.searchParams.set(`utm_medium`, `referral`);
  return arg1.toString();
}

function MetadataDetails({ metadata }) {
  switch (metadata.type) {
    case `dom-import`:
      return <MetadataSource metadata={metadata} />;
    case `unsplash`: {
      let result = gPn(metadata.link),
        author = metadata.author;
      return author == null || result == null ? (
        void 0
      ) : (
        <span className="text-xxs text-foreground">
          <FormattedMessage
            id="properties.metadata.unsplashCredit"
            defaultMessage={`Photo by <authorLink>{author}</authorLink> on <unsplashLink>Unsplash</unsplashLink>`}
            values={{
              author,
              authorLink: (arg1) => (
                <a
                  href={_Pn(result)}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="!text-foreground no-underline hover:underline"
                >
                  {arg1}
                </a>
              ),
              unsplashLink: (arg1) => (
                <a
                  href={_Pn(new URL(`https://unsplash.com/`))}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="!text-foreground no-underline hover:underline"
                >
                  {arg1}
                </a>
              ),
            }}
          />
        </span>
      );
    }
    default:
      metadataSectionLogger.warn(`Unhandled metadata type in display: ${metadata.type}`);
  }
}

function MetadataSection() {
  let intl = useIntl(),
    [value, value2] = useProperty(J.metadata),
    value3 = value === rw ? void 0 : value.value;
  return value3 == null ? null : (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.metadata.title`,
          defaultMessage: `Metadata`,
        })}
      >
        <AlignmentButton
          icon={MinusIcon}
          tooltip={intl.formatMessage({
            id: `properties.metadata.remove`,
            defaultMessage: `Remove metadata`,
          })}
          onClick={() => {
            value2(void 0);
          }}
        />
      </PropertyRow>
      <MetadataDetails metadata={value3} />
    </PropertyGroup>
  );
}

var bPn = {
  name: `Metadata`,
  useAvailable() {
    let result = BH(),
      result2 = LH(J.metadata);
    return result === 1 && result2 !== rw && result2.value != null;
  },
  Panel: MetadataSection,
};
var OG = defineMessages({
  yellow: {
    id: `properties.note.colorYellow`,
    defaultMessage: `Yellow`,
  },
  orange: {
    id: `properties.note.colorOrange`,
    defaultMessage: `Orange`,
  },
  coral: {
    id: `properties.note.colorCoral`,
    defaultMessage: `Coral`,
  },
  pink: {
    id: `properties.note.colorPink`,
    defaultMessage: `Pink`,
  },
  purple: {
    id: `properties.note.colorPurple`,
    defaultMessage: `Purple`,
  },
  blue: {
    id: `properties.note.colorBlue`,
    defaultMessage: `Blue`,
  },
  green: {
    id: `properties.note.colorGreen`,
    defaultMessage: `Green`,
  },
  gray: {
    id: `properties.note.colorGray`,
    defaultMessage: `Gray`,
  },
});
var xPn = [
  {
    label: OG.yellow,
    color: fQe,
  },
  {
    label: OG.orange,
    color: `#FFCC98`,
  },
  {
    label: OG.coral,
    color: `#FFBEB2`,
  },
  {
    label: OG.pink,
    color: `#FDC0D7`,
  },
  {
    label: OG.purple,
    color: `#DCC5F9`,
  },
  {
    label: OG.blue,
    color: `#AEDEFF`,
  },
  {
    label: OG.green,
    color: `#B3EBBD`,
  },
  {
    label: OG.gray,
    color: `#DBDEE1`,
  },
];


function PagePreviewDialog({ html }) {
  let { closeModal } = useModal();
  return (
    <DialogDescriptionSlot
      open
      onOpenChange={(open) => {
        open || closeModal();
      }}
    >
      <ModalContent className="!max-w-[min(1200px,calc(100vw-32px))] w-full gap-3 p-3">
        <ModalHeader className="flex items-center justify-between text-left">
          <ModalTitle className="text-base">Interactive page preview</ModalTitle>
          <Button type="button" variant="outline" className="h-7 text-xs" onClick={onClose}>
            Close
          </Button>
        </ModalHeader>
        <iframe
          title="Interactive page preview"
          srcDoc={html}
          sandbox="allow-scripts"
          className="h-[75vh] w-full rounded-lg border border-border bg-white"
        />
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

function CssSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [value, value2] = useProperty(J.metadata),
    meta = value?.resolved && typeof value.resolved === "object" ? value.resolved : {},
    [text, setText] = React.useState(typeof meta.css === "string" ? meta.css : "");
  React.useEffect(() => {
    setText(typeof meta.css === "string" ? meta.css : "");
  }, [meta.css]);
  let remap = (patch) => {
    let base = meta && typeof meta === "object" ? { ...meta } : {};
    text.trim() ? (base.css = text) : delete base.css;
    for (let [key, next] of Object.entries(patch)) {
      next == null || next === `` ? delete base[key] : (base[key] = next);
    }
    return Object.keys(base).length ? base : void 0;
  };
  let commit = () => {
    value2(remap({}));
  };
  let pickedClass = meta && typeof meta.class === "string" ? meta.class : ``;
  let pickedGoto = meta && typeof meta.goto === "string" ? meta.goto : ``;
  let classLabel =
    PAGE_CLASSES.find((item) => item.id === pickedClass)?.label ?? "None";
  let frameNames = [];
  for (let node of sceneManager?.activePage?.children ?? []) {
    if (
      node &&
      !node.destroyed &&
      (node.type === "frame" || node.type === "group") &&
      node.properties?.resolved?.enabled !== false &&
      (node.children?.length ?? 0) > 0
    ) {
      let name = node.properties?.name ?? node.properties?.resolved?.name;
      name && frameNames.push(name);
    }
  }
  pickedGoto && frameNames.includes(pickedGoto) === false && frameNames.push(pickedGoto);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.css.title`,
          defaultMessage: `CSS & Animation`,
          description: `Custom CSS for the selected element`,
        })}
      />
      <div className="mb-2 flex items-center justify-between gap-2">
        <span className="text-muted-foreground">
          <FormattedMessage id="properties.css.class" defaultMessage="Class" />
        </span>
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <button
              type="button"
              className="inline-flex h-7 shrink-0 items-center gap-1.5 rounded-[7px] border border-border bg-background pr-2 pl-2.5 text-xs font-medium transition-colors hover:bg-accent focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring/40"
            >
              {classLabel}
              <ChevronsUpDownIcon className="size-3 text-muted-foreground/70" />
            </button>
          </DropdownMenuTrigger>
          <DropdownMenuContent
            align="end"
            className="max-h-72 min-w-[10rem] overflow-y-auto dark:bg-[color-mix(in_oklab,var(--accent)_60%,var(--popover))]"
          >
            <DropdownMenuItem onSelect={() => value2(remap({ class: `` }))}>
              None
            </DropdownMenuItem>
            {PAGE_CLASSES.map((item) => (
              <DropdownMenuItem
                onSelect={() => value2(remap({ class: item.id }))}
                key={item.id}
              >
                <span className="flex flex-col">
                  <span>{item.label}</span>
                  <span className="text-xxs text-muted-foreground">{item.description}</span>
                </span>
              </DropdownMenuItem>
            ))}
          </DropdownMenuContent>
        </DropdownMenu>
      </div>
      {frameNames.length > 0 && (
        <div className="mb-2 flex items-center justify-between gap-2">
          <span className="text-muted-foreground">
            <FormattedMessage id="properties.css.goto" defaultMessage="Opens page" />
          </span>
          <DropdownMenu>
            <DropdownMenuTrigger asChild>
              <button
                type="button"
                className="inline-flex h-7 shrink-0 items-center gap-1.5 rounded-[7px] border border-border bg-background pr-2 pl-2.5 text-xs font-medium transition-colors hover:bg-accent focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring/40"
              >
                {pickedGoto || "None"}
                <ChevronsUpDownIcon className="size-3 text-muted-foreground/70" />
              </button>
            </DropdownMenuTrigger>
            <DropdownMenuContent
              align="end"
              className="min-w-[10rem] dark:bg-[color-mix(in_oklab,var(--accent)_60%,var(--popover))]"
            >
              <DropdownMenuItem onSelect={() => value2(remap({ goto: `` }))}>
                None
              </DropdownMenuItem>
              {frameNames.map((name) => (
                <DropdownMenuItem
                  onSelect={() => value2(remap({ goto: name }))}
                  key={name}
                >
                  {name}
                </DropdownMenuItem>
              ))}
            </DropdownMenuContent>
          </DropdownMenu>
        </div>
      )}
      <textarea
        value={text}
        onChange={(event) => setText(event.target.value)}
        onBlur={commit}
        spellCheck={false}
        rows={5}
        placeholder={intl.formatMessage({
          id: `properties.css.placeholder`,
          defaultMessage: `[data-name="Button"]:hover { transform: scale(1.05); }`,
        })}
        className="w-full resize-y rounded-md border border-border bg-background px-2 py-1.5 font-mono text-[11px] text-foreground outline-none focus-visible:ring-2 focus-visible:ring-ring/40"
      />
      <div className="mt-1.5 mb-2 text-xxs leading-[1.4] text-muted-foreground">
        <FormattedMessage
          id="properties.css.tip"
          defaultMessage={`Use selectors like [data-name="Button"]:hover { ... }, transitions and @keyframes. Elements with metadata goto switch pages on click.`}
        />
      </div>
      <PropertyButton
        className="w-full"
        onClick={() => {
          commit();
          wL.emit(`openModal`, <PagePreviewDialog html={buildPagesHtml(sceneManager)} />);
        }}
      >
        <FormattedMessage id="properties.css.preview" defaultMessage="Preview interactive page" />
      </PropertyButton>
    </PropertyGroup>
  );
}

var cPn = {
  name: `CSS & Animation`,
  useAvailable() {
    let result = BH(),
      available = zH(J.metadata);
    return result === 1 && available;
  },
  Panel: CssSection,
};

export { bPn, xPn, cPn };
