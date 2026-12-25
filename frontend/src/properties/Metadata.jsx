import {
  AlignmentButton,
  BH,
  FormattedMessage,
  J,
  LH,
  Logger,
  MinusIcon,
  PropertyGroup,
  PropertyRow,
  Tooltip,
  defineMessages,
  fQe,
  jsxRuntime,
  rw,
  useIntl,
  useProperty,
} from "../runtime.js";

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

export { bPn, xPn };
