import {
  $O,
  Button,
  FormattedMessage,
  Hi,
  Input,
  IpcSingleton,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  Qj,
  Qpr,
  React,
  Tooltip,
  bZ,
  createContextScope,
  i1,
  jsxRuntime,
  nmr,
  rP,
  rmr,
  useIntl,
  useModal,
  xZ,
} from "../runtime.js";

function ExtractSnapshotDialog() {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    { closeModal } = useModal(),
    ref = React.useRef(null),
    [state, setState] = React.useState(``),
    [state2, setState2] = React.useState(),
    [disabled, setDisabled] = React.useState(false),
    [state3, setState3] = React.useState(false);
  React.useEffect(() => {
    ref.current?.focus();
  }, []);
  let handleAction = async () => {
      setState3(true);
      try {
        let value4 = await iPC.request(`pick-snapshot-extract-directory`, {});
        if (!value4.supported) {
          Qj.error(intl.formatMessage(xZ.unsupported));
          return;
        }
        !value4.cancelled && value4.directoryPath && setState2(value4.directoryPath);
      } finally {
        setState3(false);
      }
    },
    handleAction2 = async () => {
      let result = state.trim();
      if (!result) {
        Qj.error(intl.formatMessage(xZ.missingUrl));
        return;
      }
      let value4 = state2?.trim();
      if (!value4) Qj.error(intl.formatMessage(xZ.missingFolder));
      else {
        setDisabled(true);
        try {
          let value5 = await nmr(
              await Qpr(
                rmr(result, {
                  allowedOrigin: $O,
                }),
              ),
            ),
            value6 = await iPC.request(`write-snapshot-import`, {
              destinationDir: value4,
              entries: value5.entries,
              rootPenRelativePath: value5.rootPenRelativePath,
            });
          if (!value6.supported) {
            Qj.error(intl.formatMessage(xZ.unsupported));
            return;
          }
          iPC.notify(`load-file`, {
            fileURI: Hi(value6.rootFilePath).toString(),
          });
          closeModal();
        } catch (error) {
          if (error instanceof bZ) {
            Qj.error(error.message);
            return;
          }
          Qj.error(error instanceof Error ? error.message : intl.formatMessage(xZ.failed));
        } finally {
          setDisabled(false);
        }
      }
    },
    value = state2?.trim() ?? ``,
    value2 = value.length > 0,
    value3 = state.trim().length > 0 && value2;
  return (
    <ModalContent
      className="!max-w-[min(520px,calc(100vw-16px))] p-4 !duration-0 data-[state=open]:!animate-none data-[state=closed]:!animate-none data-[state=open]:!zoom-in-100 data-[state=closed]:!zoom-out-100 data-[state=open]:!translate-x-[-50%] data-[state=closed]:!translate-x-[-50%] data-[state=open]:!translate-y-[-50%] data-[state=closed]:!translate-y-[-50%]"
      onOpenAutoFocus={(event) => event.preventDefault()}
    >
      <ModalHeader className="text-left">
        <ModalTitle className="text-base">
          <FormattedMessage id="snapshot.import.title" defaultMessage="Import Snapshot" />
        </ModalTitle>
        <ModalDescription className="text-xs">
          <FormattedMessage
            id="snapshot.import.description"
            defaultMessage="Paste a snapshot URL to download and open it in OpenCanvas."
          />
        </ModalDescription>
      </ModalHeader>
      <div className="mt-3">
        <label htmlFor="snapshot-url-input" className="mb-2 block text-xs font-medium text-foreground">
          <FormattedMessage id="snapshot.import.urlLabel" defaultMessage="Snapshot URL" />
        </label>
        <Input
          ref={ref}
          id="snapshot-url-input"
          type="text"
          placeholder={`${$O}/s/...`}
          className="w-full rounded-lg text-sm text-foreground"
          value={state}
          onChange={(event) => setState(event.target.value)}
          onKeyDown={(event) => {
            event.key === `Enter` && (event.preventDefault(), handleAction2());
            event.key === `Escape` && (event.preventDefault(), closeModal());
          }}
        />
      </div>
      <div className="mt-3 space-y-2">
        <div className="flex items-start justify-between gap-2">
          <p className="m-0 block text-xs font-medium text-foreground pt-0.5">
            <FormattedMessage
              id="snapshot.import.folderLabel"
              defaultMessage="Select snapshot directory"
            />
          </p>
          <Tooltip
            side="bottom"
            className="max-w-64 whitespace-pre-line"
            content={
              value2
                ? intl.formatMessage(
                    {
                      id: `snapshot.import.changeFolder`,
                      defaultMessage: `Change extract folder:
{path}`,
                    },
                    {
                      path: value,
                    },
                  )
                : intl.formatMessage({
                    id: `snapshot.import.chooseFolderHint`,
                    defaultMessage: `Choose the folder where the snapshot archive will be unpacked.`,
                  })
            }
          >
            <Button
              type="button"
              variant="ghost"
              size="sm"
              onClick={() => void handleAction()}
              disabled={disabled || state3}
              aria-label={intl.formatMessage({
                id: `snapshot.import.chooseFolder`,
                defaultMessage: `Choose snapshot folder`,
              })}
              className="h-5 px-3 flex-shrink-0 text-xxs font-medium bg-foreground/10 hover:bg-foreground/15 active:bg-foreground/20 rounded-full transition-colors"
              tabIndex={-1}
            >
              {value2
                ? i1.default.basename(value)
                : intl.formatMessage({
                    id: `snapshot.import.setFolder`,
                    defaultMessage: `Set Directory`,
                  })}
            </Button>
          </Tooltip>
        </div>
      </div>
      <ModalFooter className="mt-3 flex-row justify-end gap-2">
        <Button
          variant="outline"
          className="h-8 text-xs"
          onClick={closeModal}
          tabIndex={-1}
          disabled={disabled}
        >
          <FormattedMessage id="snapshot.import.cancel" defaultMessage="Cancel" />
        </Button>
        <Button
          className="h-8 text-xs"
          onClick={() => void handleAction2()}
          tabIndex={-1}
          disabled={disabled || !value3}
        >
          <FormattedMessage id="snapshot.import.submit" defaultMessage="Import" />
        </Button>
      </ModalFooter>
    </ModalContent>
  );
}

var ShortcutKeys = ({ keys, className = `` }) => (
  <jsxRuntime.Fragment>
    {(Array.isArray(keys) ? keys : [keys]).map((item) => (
      <span
        className={`inline-flex min-w-6 items-center justify-center rounded border border-border bg-muted px-1.5 py-0.5 text-xs font-medium text-foreground ${className}`}
        key={item}
      >
        {item}
      </span>
    ))}
  </jsxRuntime.Fragment>
);
var SZ = `Tabs`;
var [omr, smr] = createContextScope(SZ, [rP]);
var cmr = rP();
var [lmr, umr] = omr(SZ);

export { ExtractSnapshotDialog, SZ, ShortcutKeys, cmr, lmr, umr };
