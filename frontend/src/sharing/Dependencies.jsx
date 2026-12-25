import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
  CodeXmlIcon,
  FormattedMessage,
  Han,
  ImageIcon,
  JF,
  LayersIcon,
  LoaderCircleIcon,
  Logger,
  React,
  RefreshCwIcon,
  SXt,
  Tooltip,
  TypeIcon,
  Zan,
  classNames,
  i1,
  jsxRuntime,
  lL,
  useIntl,
} from "../runtime.js";

var dependencyListLogger = new Logger(`editor:dependency-list`);
function kpn(arg1) {
  switch (arg1) {
    case 0:
      return LayersIcon;
    case 1:
      return ImageIcon;
    case 2:
      return TypeIcon;
    case 3:
      return CodeXmlIcon;
    case 4:
      return SXt;
  }
}

function Apn(arg1, arg2) {
  let options = {
    count: arg2.files.length,
  };
  switch (arg2.kind) {
    case 0:
      return arg1.formatMessage(
        {
          id: `snapshot.dependencies.libraries`,
          defaultMessage: `{count, plural, one {# library} other {# libraries}}`,
        },
        options,
      );
    case 1:
      return arg1.formatMessage(
        {
          id: `snapshot.dependencies.images`,
          defaultMessage: `{count, plural, one {# image} other {# images}}`,
        },
        options,
      );
    case 2:
      return arg1.formatMessage(
        {
          id: `snapshot.dependencies.fonts`,
          defaultMessage: `{count, plural, one {# font} other {# fonts}}`,
        },
        options,
      );
    case 3:
      return arg1.formatMessage(
        {
          id: `snapshot.dependencies.scripts`,
          defaultMessage: `{count, plural, one {# script} other {# scripts}}`,
        },
        options,
      );
    case 4:
      return arg1.formatMessage(
        {
          id: `snapshot.dependencies.shaders`,
          defaultMessage: `{count, plural, one {# shader} other {# shaders}}`,
        },
        options,
      );
  }
}

function DependencyFile({ filePath }) {
  let result = i1.default.basename(filePath),
    result2 = i1.default.dirname(filePath);
  return (
    <Tooltip content={filePath} className="max-w-md break-all">
      <li className="border-foreground/[0.04] border-b px-3.5 py-2 last:border-b-0">
        <div className="min-w-0">
          <div className="truncate text-xs font-medium text-foreground/80">{result}</div>
          {result2 !== `.` && result2 !== filePath ? (
            <div className="mt-0.5 truncate font-mono text-[11px] text-foreground/40">{result2}</div>
          ) : null}
        </div>
      </li>
    </Tooltip>
  );
}

function Mpn(arg1, arg2, arg3) {
  let result = Zan(arg1),
    result2 = [
      {
        kind: 0,
        files: result.libraries.map((item) => item.decodedPath),
      },
      {
        kind: 1,
        files: result.images.map((item) => item.decodedPath),
      },
      {
        kind: 2,
        files: result.fonts.map((item) => item.decodedPath),
      },
      {
        kind: 3,
        files: result.scripts.map((item) => item.decodedPath),
      },
      {
        kind: 4,
        files: result.shaders.map((item) => item.decodedPath),
      },
    ].filter((item) => item.files.length > 0);
  return {
    draft: arg1,
    fileToken: arg2,
    documentPath: result.document.decodedPath,
    rootContentSha256: arg3,
    dependencyGroups: result2,
  };
}

function Npn(arg1) {
  let intl = useIntl(),
    [loading, setLoading] = React.useState(true),
    [state, setState] = React.useState(false),
    [snapshot, setSnapshot] = React.useState();
  React.useEffect(() => {
    let value = false;
    (async () => {
      try {
        let result = arg1.fileManager.draftSnapshot(),
          fileToken = arg1.fileManager.fileToken;
        if (fileToken == null) throw Error(`No document is open`);
        let value2 = await Han(result);
        if (value) return;
        setSnapshot(Mpn(result, fileToken, value2));
        setState(false);
      } catch (error) {
        if (value) return;
        dependencyListLogger.error(`Snapshot preparation failed`, {
          error,
        });
        setState(true);
      } finally {
        value || setLoading(false);
      }
    })();
    return () => {
      value = true;
    };
  }, [arg1]);
  return {
    loading,
    errorMessage: state
      ? intl.formatMessage({
          id: `snapshot.dependencies.loadFailed`,
          defaultMessage: `Failed to gather snapshot dependencies.`,
        })
      : void 0,
    snapshot,
  };
}

function DependencyList({
  loading,
  errorMessage,
  snapshot,
  expandSectionsByDefault = true,
  sectionLabelClassName = `text-muted-foreground`,
  fillAvailableHeight = false,
}) {
  let intl = useIntl(),
    value = (snapshot?.dependencyGroups.length ?? 0) > 0;
  if (!(loading || errorMessage || value)) return null;
  let value2 = loading ? (
    <div className="flex items-center gap-2 px-3.5 py-2.5 text-xs text-muted-foreground">
      <LoaderCircleIcon className="h-4 w-4 animate-spin" />
      <FormattedMessage id="snapshot.dependencies.loading" defaultMessage="Gathering dependencies…" />
    </div>
  ) : errorMessage ? (
    <div className="px-3.5 py-2.5 text-xs text-destructive">{errorMessage}</div>
  ) : (
    <Accordion
      type="multiple"
      defaultValue={
        expandSectionsByDefault ? snapshot?.dependencyGroups.map((arg1) => String(arg1.kind)) : []
      }
      className="w-full"
    >
      {snapshot?.dependencyGroups.map((arg1) => {
        let result = kpn(arg1.kind);
        return (
          <AccordionItem
            value={String(arg1.kind)}
            className="border-foreground/[0.04] border-b last:border-b-0"
            key={arg1.kind}
          >
            <AccordionTrigger
              className={`gap-2.5 px-3.5 py-2.5 text-[13px] hover:no-underline items-center [&>svg:last-child]:size-3.5 [&>svg:last-child]:translate-y-0`}
            >
              <span className="flex min-w-0 flex-1 items-center gap-2.5">
                {jsxRuntime.jsx(result, {
                  className: `h-3.5 w-3.5 shrink-0 text-foreground/50`,
                })}
                <span className="font-medium text-foreground/80">{Apn(intl, arg1)}</span>
              </span>
            </AccordionTrigger>
            <AccordionContent className="pb-0">
              <ul
                className={
                  arg1.files.length > 4
                    ? `max-h-36 overflow-y-auto border-t border-foreground/[0.04]`
                    : `border-t border-foreground/[0.04]`
                }
              >
                {arg1.files.map((item) => (
                  <DependencyFile filePath={item} key={item} />
                ))}
              </ul>
            </AccordionContent>
          </AccordionItem>
        );
      })}
    </Accordion>
  );
  return (
    <div className={classNames(`flex flex-col gap-2`, fillAvailableHeight ? `min-h-0 flex-1` : `mt-2`)}>
      <div
        className={classNames(
          `shrink-0 text-[11px] font-medium tracking-[0.08em]`,
          sectionLabelClassName,
        )}
      >
        <span className="uppercase">
          <FormattedMessage id="snapshot.dependencies.title" defaultMessage="Dependencies" />
        </span>
      </div>
      <div
        className={classNames(
          `rounded-lg border border-foreground/8`,
          fillAvailableHeight ? `max-h-full overflow-y-auto` : `max-h-72 overflow-y-auto`,
        )}
      >
        {value2}
      </div>
    </div>
  );
}

function ShareUpdateNotice({ message, updateLabel, onUpdate, disabled }) {
  return (
    <div className={classNames(`flex items-center gap-2 rounded-lg bg-amber-500/10 px-3.5`, JF)}>
      <RefreshCwIcon className="h-3.5 w-3.5 shrink-0 text-amber-600 dark:text-amber-400" />
      <span className="text-[13px] leading-none text-amber-600 dark:text-amber-400">{message}</span>
      {onUpdate && updateLabel ? (
        <button
          type="button"
          onClick={onUpdate}
          disabled={disabled}
          tabIndex={-1}
          className="ml-auto shrink-0 text-[13px] font-medium leading-none text-amber-600 underline underline-offset-2 hover:text-amber-700 disabled:opacity-50 dark:text-amber-400 dark:hover:text-amber-300"
        >
          {updateLabel}
        </button>
      ) : null}
    </div>
  );
}

function ShareStatusMessage({ message }) {
  let intl = useIntl();
  return (
    <jsxRuntime.Fragment>
      {intl.formatMessage(message, {
        frozen: (arg1) => (
          <Tooltip
            side="bottom"
            delay={0}
            className="max-w-[280px]"
            content={intl.formatMessage(lL.snapshotFrozenTooltip)}
          >
            <span className="cursor-default underline decoration-foreground/40 decoration-dotted decoration-[1px] underline-offset-4">
              {arg1}
            </span>
          </Tooltip>
        ),
      })}
    </jsxRuntime.Fragment>
  );
}

var Lpn = 1e4;

export { DependencyList, Lpn, Npn, ShareStatusMessage, ShareUpdateNotice };
