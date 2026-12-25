import {
  Button,
  FormattedMessage,
  LoaderCircleIcon,
  Logger,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  Pan,
  Qj,
  React,
  ShareBody,
  ShareContainer,
  ShareHeader,
  ShareLinkField,
  SharePanelContent,
  SharePanelSection,
  ShareSection,
  Tfn,
  WF,
  WebLoadingScreen,
  WhoCanAccess,
  cL,
  createContextScope,
  defineMessages,
  jsxRuntime,
  lL,
  lfn,
  mL,
  useIntl,
  yon,
} from "../runtime.js";

var cloudDocumentShareDialogLogger = new Logger(`editor:CloudDocumentShareDialog`);
var gL = defineMessages({
  title: {
    id: `share.cloudDocument.title`,
    defaultMessage: `Share document`,
  },
  description: {
    id: `share.cloudDocument.description`,
    defaultMessage: `People with access can open this link in the web editor or the desktop app.`,
  },
  notOwner: {
    id: `share.cloudDocument.notOwner`,
    defaultMessage: `Only the document owner can change who has access.`,
  },
  loadFailed: {
    id: `share.cloudDocument.loadFailed`,
    defaultMessage: `Couldn't load who has access.`,
  },
  updateFailed: {
    id: `share.cloudDocument.updateFailed`,
    defaultMessage: `Failed to update permissions`,
  },
});
function ShareStatusPanel(value) {
  let { shareId, onGetShareStatus, onUpdateShareAccess } = value,
    intl = useIntl(),
    [state, setState] = React.useState({
      kind: `loading`,
    }),
    [disabled, setDisabled] = React.useState(false);
  React.useEffect(() => {
    let value3 = new AbortController();
    onGetShareStatus({
      shareId,
      signal: value3.signal,
    }).then(
      (result3) => {
        value3.signal.aborted ||
          setState({
            kind: `owner`,
            status: result3,
          });
      },
      (result3) => {
        value3.signal.aborted ||
          (result3 instanceof Pan
            ? setState({
                kind: `not-owner`,
              })
            : (cloudDocumentShareDialogLogger.warn(`Failed to load cloud document access`, result3),
              setState({
                kind: `error`,
                message: intl.formatMessage(gL.loadFailed),
              })));
      },
    );
    return () => value3.abort();
  }, [intl, onGetShareStatus, shareId]);
  let value2 = state.kind === `owner` ? state.status : void 0,
    result = lfn({
      access: value2?.access,
      allowDefaultSeed: false,
      disabled: disabled || !value2,
      allowEditSharing: true,
      allowDownloadSharing: false,
    }),
    result2 = WF(result.draft, value2?.access),
    callback = React.useCallback(async () => {
      if (value2) {
        setDisabled(true);
        try {
          let value3 = await onUpdateShareAccess({
            shareId,
            body: yon(result.draft),
          });
          setState({
            kind: `owner`,
            status: {
              ...value2,
              access: value3.access,
            },
          });
          Qj.success(intl.formatMessage(lL.permissionsUpdated), {
            classNames: {
              toast: `share-success-toast`,
            },
          });
        } catch (error) {
          Qj.error(mL(error, intl.formatMessage(gL.updateFailed)));
        } finally {
          setDisabled(false);
        }
      }
    }, [result.draft, intl, onUpdateShareAccess, shareId, value2]);
  return (
    <SharePanelContent>
      <ShareHeader
        title={intl.formatMessage(gL.title)}
        description={intl.formatMessage(gL.description)}
      />
      <SharePanelSection>
        <ShareLinkField
          shareUrl={value.link}
          onCopy={(event) => {
            Tfn(event);
          }}
          copyLabel={intl.formatMessage(cL.copyLink)}
        />
        {state.kind === `loading` ? (
          <div className="flex min-h-[120px] items-center justify-center">
            <WebLoadingScreen />
          </div>
        ) : state.kind === `owner` ? (
          <WhoCanAccess editor={result} />
        ) : state.kind === `not-owner` ? (
          <ShareBody>{intl.formatMessage(gL.notOwner)}</ShareBody>
        ) : (
          <p className="text-[13px] text-destructive">{state.message}</p>
        )}
      </SharePanelSection>
      {result2 ? (
        <ShareSection>
          <ShareContainer
            onClick={() => {
              callback();
            }}
            disabled={disabled}
            aria-busy={disabled}
          >
            <span className="relative">
              {disabled ? (
                <LoaderCircleIcon className="absolute top-1/2 right-[calc(100%+0.5rem)] size-4 -translate-y-1/2 animate-spin" />
              ) : null}
              {intl.formatMessage(cL.updatePermissions)}
            </span>
          </ShareContainer>
        </ShareSection>
      ) : null}
    </SharePanelContent>
  );
}

var ShareStateContext = (0, React.createContext)(null);
function ShareStateProvider({ value, children }) {
  return <ShareStateContext.Provider value={value}>{children}</ShareStateContext.Provider>;
}

function Mfn() {
  let context = React.useContext(ShareStateContext);
  if (!context) throw Error(`useShareDialogHost must be used within ShareDialogHostProvider`);
  return context;
}

function MissingFilesWarning({
  missingPaths,
  variant,
  isContinuing = false,
  fillAvailableHeight = false,
  onCancel,
  onContinue,
}) {
  let intl = useIntl(),
    value = missingPaths.length,
    value2 =
      variant === `share`
        ? intl.formatMessage({
            id: `snapshot.missing.shareIncomplete`,
            defaultMessage: `If you continue, the shared snapshot will be incomplete. Recipients may not be able to open the design correctly.`,
          })
        : intl.formatMessage({
            id: `snapshot.missing.exportIncomplete`,
            defaultMessage: `If you continue, the snapshot ZIP will be incomplete and may not reopen correctly on another machine.`,
          }),
    result = (
      <jsxRuntime.Fragment>
        <ModalHeader className={fillAvailableHeight ? `shrink-0 text-left` : `text-left`}>
          <ModalTitle className="text-base">
            <FormattedMessage id="snapshot.missing.title" defaultMessage="Missing dependencies" />
          </ModalTitle>
          <ModalDescription className="text-xs">
            <FormattedMessage
              id="snapshot.missing.description"
              defaultMessage="{count, plural, one {# file could not be read from disk.} other {# files could not be read from disk.}} {incomplete}"
              values={{
                count: value,
                incomplete: value2,
              }}
            />
          </ModalDescription>
        </ModalHeader>
        <div
          className={
            fillAvailableHeight
              ? `mt-2 min-h-0 flex-1 overflow-y-auto rounded border border-destructive/30 bg-destructive/5 p-2`
              : `mt-2 max-h-72 overflow-y-auto rounded border border-destructive/30 bg-destructive/5 p-2`
          }
        >
          <ul className="space-y-1 pl-1">
            {missingPaths.map((item) => (
              <li className="font-mono text-[11px] break-all" key={item}>
                {item}
              </li>
            ))}
          </ul>
        </div>
        <ModalFooter
          className={
            fillAvailableHeight
              ? `mt-auto shrink-0 flex-row justify-end gap-2 pt-3`
              : `mt-3 flex-row justify-end gap-2`
          }
        >
          <Button
            variant="outline"
            className="h-8 text-xs"
            onClick={onCancel}
            tabIndex={-1}
            disabled={isContinuing}
          >
            <FormattedMessage id="snapshot.missing.cancel" defaultMessage="Cancel" />
          </Button>
          <Button
            variant="ghost"
            className="h-8 bg-white text-xs font-medium text-black shadow-none hover:bg-white/90 hover:text-black dark:bg-white dark:text-black dark:hover:bg-white/90 dark:hover:text-black"
            onClick={onContinue}
            tabIndex={-1}
            disabled={isContinuing}
          >
            {isContinuing ? (
              <FormattedMessage id="snapshot.missing.continuing" defaultMessage="Continuing…" />
            ) : (
              <FormattedMessage id="snapshot.missing.continue" defaultMessage="Continue anyway" />
            )}
          </Button>
        </ModalFooter>
      </jsxRuntime.Fragment>
    );
  return fillAvailableHeight ? <div className="flex min-h-0 flex-1 flex-col">{result}</div> : result;
}

var _L = `Collapsible`;
var [Pfn, Ffn] = createContextScope(_L);
var [Ifn, Lfn] = Pfn(_L);

export { Ffn, Ifn, Lfn, Mfn, MissingFilesWarning, ShareStateProvider, ShareStatusPanel, _L };
