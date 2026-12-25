import {
  FormattedMessage,
  IpcSingleton,
  Logger,
  PlayIcon,
  React,
  ZEt,
  apiHostName,
  classNames,
  defineMessages,
  iD,
  pD,
  useIntl,
} from "../runtime.js";

var tutorialsLogger = new Logger(`editor:tutorials`);
var uZ = [];
var dZ = defineMessages({
  all: {
    id: `dashboard.learn.all`,
    defaultMessage: `All tutorials`,
  },
  gettingStarted: {
    id: `dashboard.learn.gettingStarted`,
    defaultMessage: `Getting started`,
  },
  editorBasics: {
    id: `dashboard.learn.editorBasics`,
    defaultMessage: `Editor basics`,
  },
  designSystems: {
    id: `dashboard.learn.designSystems`,
    defaultMessage: `Design systems`,
  },
  designAndCode: {
    id: `dashboard.learn.designAndCode`,
    defaultMessage: `Design to code`,
  },
});
var fZ = [
  {
    value: pD.All,
    title: dZ.all,
  },
  {
    value: pD.GettingStarted,
    title: dZ.gettingStarted,
  },
  {
    value: pD.EditorBasics,
    title: dZ.editorBasics,
  },
  {
    value: pD.DesignSystems,
    title: dZ.designSystems,
  },
  {
    value: pD.DesignAndCode,
    title: dZ.designAndCode,
  },
];
function LearnSection() {
  let intl = useIntl(),
    [state, setState] = React.useState(pD.All),
    [state2, setState2] = React.useState(uZ),
    [state3, setState3] = React.useState(true),
    [state4, setState4] = React.useState([]);
  React.useEffect(() => {
    let value3 = new AbortController(),
      { signal } = value3;
    async function handleAction() {
      try {
        let value4 = await fetch(`${apiHostName}/public/tutorials`, {
          signal,
        });
        if (signal.aborted) return;
        let value5 = await iD(value4, ZEt);
        if (signal.aborted) return;
        uZ = fZ.flatMap(({ value: value6 }) => {
          let value7 =
            value5.find((item) => item.category === value6) ??
            uZ.find((item) => item.category === value6);
          return value7 ? [value7] : [];
        });
        setState2(uZ);
        setState4(
          fZ
            .filter(
              ({ value: value6 }) =>
                value6 !== pD.All && !value5.some((item) => item.category === value6),
            )
            .map(({ value: value6 }) => value6),
        );
      } catch (error) {
        value3.signal.aborted ||
          (tutorialsLogger.warn(`Unable to refresh tutorials`, error),
          setState4(fZ.map(({ value: value4 }) => value4)));
      } finally {
        value3.signal.aborted || setState3(false);
      }
    }
    handleAction();
    return () => value3.abort();
  }, []);
  let value = state === pD.All ? state4.length > 0 : state4.includes(state),
    result = state2.filter((item) => state === pD.All || item.category === state),
    value2 = new Set(),
    result2 = result
      .flatMap((item) => item.videos)
      .filter((item) => !value2.has(item.id) && (value2.add(item.id), true));
  return (
    <section data-no-box-select className="mx-auto w-full max-w-6xl pb-4">
      <div className="mb-6 space-y-2">
        <h1 className="text-2xl font-medium">
          <FormattedMessage id="dashboard.learn.title" defaultMessage="Learn OpenCanvas" />
        </h1>
        <p className="text-sm text-muted-foreground">
          <FormattedMessage
            id="dashboard.learn.description"
            defaultMessage="From your first design to reusable systems. Watch tutorials on YouTube."
          />
        </p>
      </div>
      <fieldset
        className="mb-6 flex flex-wrap gap-2"
        aria-label={intl.formatMessage({
          id: `dashboard.learn.categories`,
          defaultMessage: `Tutorial categories`,
        })}
      >
        {fZ.map((item) => (
          <button
            type="button"
            aria-pressed={state === item.value}
            onClick={() => setState(item.value)}
            className={classNames(
              `min-h-9 rounded-full px-3 py-2 text-xs font-medium outline-none focus-visible:ring-2 focus-visible:ring-foreground`,
              state === item.value
                ? `bg-foreground/10 text-foreground`
                : `text-muted-foreground hover:bg-foreground/5 hover:text-foreground`,
            )}
            key={item.value}
          >
            {intl.formatMessage(item.title)}
          </button>
        ))}
      </fieldset>
      {(value || result2.length === 0) && (
        <p role="status" className="mb-6 text-sm text-muted-foreground">
          {value ? (
            <FormattedMessage
              id="dashboard.learn.unavailable"
              defaultMessage="Some tutorials could not be refreshed. Reopen this section to try again."
            />
          ) : state3 ? (
            <FormattedMessage id="dashboard.learn.loading" defaultMessage="Loading tutorials…" />
          ) : (
            <FormattedMessage
              id="dashboard.learn.empty"
              defaultMessage="No tutorials in this category yet."
            />
          )}
        </p>
      )}
      <div className="grid grid-cols-1 gap-x-5 gap-y-7 sm:grid-cols-2">
        {result2.map((item) => {
          let text = `https://www.youtube.com/watch?v=${item.id}`;
          return (
            <a
              href={text}
              target="_blank"
              rel="noopener noreferrer"
              className="group min-w-0 rounded-lg outline-none focus-visible:ring-2 focus-visible:ring-foreground focus-visible:ring-offset-4 focus-visible:ring-offset-card"
              onClick={(event) => {
                event.preventDefault();
                IpcSingleton.getIPC().notify(`open-external-url`, {
                  url: text,
                });
              }}
              key={item.id}
            >
              <div className="relative mb-3 aspect-video overflow-hidden rounded-lg bg-foreground/5">
                <img
                  src={`https://i.ytimg.com/vi/${item.id}/maxresdefault.jpg`}
                  onLoad={(event) => {
                    let currentTarget = event.currentTarget;
                    currentTarget.naturalWidth <= 120 &&
                      currentTarget.src.endsWith(`/maxresdefault.jpg`) &&
                      (currentTarget.src = `https://i.ytimg.com/vi/${item.id}/hqdefault.jpg`);
                  }}
                  onError={(event) => {
                    let currentTarget = event.currentTarget;
                    currentTarget.src.endsWith(`/maxresdefault.jpg`) &&
                      (currentTarget.src = `https://i.ytimg.com/vi/${item.id}/hqdefault.jpg`);
                  }}
                  alt=""
                  loading="lazy"
                  decoding="async"
                  className="h-full w-full object-cover"
                />
                <span className="absolute bottom-3 right-3 flex size-8 items-center justify-center rounded-full bg-black/75 text-white group-hover:bg-black group-focus-visible:bg-black">
                  <PlayIcon className="size-4" aria-hidden="true" />
                </span>
              </div>
              <h2 className="text-sm font-medium group-hover:underline">{item.title}</h2>
            </a>
          );
        })}
      </div>
    </section>
  );
}

export { LearnSection };
