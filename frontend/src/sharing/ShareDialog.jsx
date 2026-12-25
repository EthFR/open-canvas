import {
  Button,
  C3,
  ChevronRightIcon,
  DependencyList,
  FolderOpenIcon,
  FormattedMessage,
  JF,
  LF,
  LoaderCircleIcon,
  Lpn,
  Qe,
  React,
  ShareBody,
  ShareContainer,
  ShareHeader,
  ShareLinkField,
  SharePanelSection,
  ShareSection,
  ShareStatusMessage,
  ShareUpdateNotice,
  Tooltip,
  TrashIcon,
  TriangleAlertIcon,
  WhoCanAccess,
  ZKt,
  cI,
  cL,
  classNames,
  d3,
  f3,
  jsxRuntime,
  lL,
  lfn,
  mfn,
  pL,
  useIntl,
  xfn,
} from "../runtime.js";

function MakePrivateConfirmation({
  pendingConfirm,
  label,
  confirmLabel,
  isLoading,
  icon,
  disabled,
  onClick,
  tooltip,
}) {
  let value = null;
  isLoading
    ? (value = <LoaderCircleIcon className="h-3.5 w-3.5 shrink-0 animate-spin" />)
    : icon &&
      (value = jsxRuntime.jsx(icon, {
        className: `h-3.5 w-3.5 shrink-0`,
      }));
  return (
    <Tooltip
      side="bottom"
      className="max-w-[400px] text-wrap"
      content={tooltip}
      disabled={pendingConfirm || disabled}
    >
      <Button
        type="button"
        variant="outline"
        className={classNames(
          `relative h-11 w-full gap-1.5 overflow-hidden text-sm font-medium dark:bg-transparent`,
          pendingConfirm &&
            `border-destructive/50 text-destructive hover:bg-destructive/10 hover:text-destructive`,
        )}
        disabled={disabled}
        onClick={onClick}
        tabIndex={-1}
      >
        {pendingConfirm ? (
          <span
            aria-hidden
            className="share-make-private-confirm-fill pointer-events-none absolute inset-0 bg-destructive/15"
            style={{
              "--share-make-private-confirm-ms": `${Lpn}ms`,
            }}
            key={`confirm-countdown`}
          />
        ) : null}
        <span className="relative z-10 flex items-center justify-center gap-1.5">
          {value}
          {pendingConfirm ? confirmLabel : label}
        </span>
      </Button>
    </Tooltip>
  );
}

function ShareActionButton(value) {
  return (
    <button
      type="button"
      disabled={value.disabled}
      onClick={value.onClick}
      className={classNames(
        `flex w-full items-center gap-2 py-2.5 text-left outline-none transition-colors`,
        `hover:bg-muted/30 disabled:pointer-events-none disabled:opacity-50`,
      )}
    >
      <span className="min-w-0 flex-1 truncate text-[13px] font-medium text-foreground">
        {value.label}
        <span title={value.summary} className="ml-1.5 font-normal text-muted-foreground">
          {value.summary}
        </span>
      </span>
      <ChevronRightIcon className="size-4 shrink-0 text-muted-foreground" />
    </button>
  );
}

function ShareActionRow(value) {
  return (
    <div
      className={classNames(
        `flex flex-col divide-y divide-foreground/10 border-y border-foreground/10`,
        value.className,
      )}
    >
      {value.children}
    </div>
  );
}

function ShareNotice({ message }) {
  return (
    <div className={classNames(`flex items-center gap-2 rounded-lg bg-amber-500/10 px-3.5`, JF)}>
      <TriangleAlertIcon className="h-3.5 w-3.5 shrink-0 text-amber-600 dark:text-amber-400" />
      <span className="text-[13px] leading-none text-amber-600 dark:text-amber-400">{message}</span>
    </div>
  );
}

function ShareDialogBody() {
  let {
      copy,
      viewState,
      shareIntent,
      primaryButtonLabel,
      snapshot,
      loading,
      errorMessage,
      uploadTask,
      shareUrlForField,
      showMakePrivateButton,
      hasStoredShareId,
      isLoadingShareStatus,
      isCreatingShareLink,
      isDeletingShare,
      isUpdatingAccess,
      isSyncingAccessAfterUpload,
      hasUnsavedAccessChanges,
      makePrivatePendingConfirm,
      showDependencyList,
      showChangesSinceShareBanner,
      showPathMismatchBanner,
      remoteShareStatus,
      pendingAccessDraft,
      onCopyShareLink,
      onCreateShareLink,
      onPersistShareAccess,
      onMakePrivateClick,
      onAccessDraftChange,
    } = cI(),
    intl = useIntl(),
    [state, setState] = React.useState(),
    value =
      isLoadingShareStatus ||
      isDeletingShare ||
      isCreatingShareLink ||
      isUpdatingAccess ||
      LF(uploadTask) ||
      viewState === `success_preparing` ||
      viewState === `create_submitting`,
    result = lfn({
      access: remoteShareStatus?.access,
      initialDraft: pendingAccessDraft,
      allowDefaultSeed: !isLoadingShareStatus,
      disabled: value,
      onAccessDraftChange,
    }),
    value2 =
      hasUnsavedAccessChanges &&
      hasStoredShareId &&
      viewState === `success_complete` &&
      !isSyncingAccessAfterUpload,
    value3 = value2 ? intl.formatMessage(cL.updatePermissions) : primaryButtonLabel,
    result2 = intl.formatMessage(lL.makePrivateTooltip),
    result3 = intl.formatMessage({
      id: `share.dialog.dependencies`,
      defaultMessage: `Dependencies`,
    }),
    value4 = (copy.showPrimaryButton && primaryButtonLabel) || value2 || showMakePrivateButton,
    result4 = xfn(copy.accessNotice, shareUrlForField, viewState, shareIntent),
    result5 = mfn(viewState),
    value5 = showChangesSinceShareBanner && !!copy.changesSinceShareMessage,
    value6 = showPathMismatchBanner,
    handleAction = (arg1) => (arg1 ? ` mb-3` : ``),
    memo = React.useMemo(
      () =>
        snapshot ? snapshot.dependencyGroups.reduce((total, item) => total + item.files.length, 0) : 0,
      [snapshot],
    ),
    value7;
  value7 =
    state?.kind === `dependencies` ? (
      <jsxRuntime.Fragment>
        <ShareHeader title={result3} onBack={() => setState(void 0)} />
        <SharePanelSection className="mt-4 min-h-0 flex-1 overflow-y-auto">
          {showDependencyList || loading || errorMessage ? (
            <DependencyList
              loading={loading}
              errorMessage={errorMessage}
              snapshot={snapshot}
              expandSectionsByDefault={false}
              fillAvailableHeight={false}
              sectionLabelClassName="text-zinc-400 dark:text-zinc-500"
            />
          ) : (
            <p className="text-[13px] text-muted-foreground">
              <FormattedMessage
                id="share.dialog.noDependencies"
                defaultMessage="No dependencies to include."
              />
            </p>
          )}
        </SharePanelSection>
      </jsxRuntime.Fragment>
    ) : (
      <jsxRuntime.Fragment>
        <ShareHeader
          title={intl.formatMessage(copy.title)}
          description={<ShareStatusMessage message={copy.description} />}
        />
        <SharePanelSection>
          {value6 || value5 || shareUrlForField ? (
            <div className="flex flex-col gap-2">
              {value6 ? (
                <div className={`shrink-0${handleAction(value5 || !!shareUrlForField)}`}>
                  <ShareNotice message={intl.formatMessage(lL.pathMismatch)} />
                </div>
              ) : null}
              {value5 ? (
                <div className={`shrink-0${handleAction(!!shareUrlForField)}`}>
                  <ShareUpdateNotice
                    message={intl.formatMessage(copy.changesSinceShareMessage)}
                    updateLabel={intl.formatMessage(cL.updateSnapshot)}
                    onUpdate={() => {
                      onCreateShareLink();
                    }}
                    disabled={loading || !snapshot || value}
                  />
                </div>
              ) : null}
              {shareUrlForField ? (
                <div className="shrink-0">
                  <ShareLinkField
                    shareUrl={shareUrlForField}
                    onCopy={(event) => {
                      onCopyShareLink(event);
                    }}
                    copyLabel={intl.formatMessage(copy.copyLinkLabel)}
                    copyDisabled={value}
                  />
                </div>
              ) : null}
            </div>
          ) : null}
          {result4 ? (
            <div className="flex flex-col gap-4">
              <WhoCanAccess editor={result} />
              {showDependencyList ? (
                <ShareActionRow>
                  <ShareActionButton
                    label={result3}
                    summary={
                      loading
                        ? intl.formatMessage({
                            id: `share.dialog.gatheringFiles`,
                            defaultMessage: `Gathering files…`,
                          })
                        : intl.formatMessage(
                            {
                              id: `share.dialog.dependenciesSummary`,
                              defaultMessage: `{count, plural, =0 {No items} one {# item} other {# items}}`,
                            },
                            {
                              count: memo,
                            },
                          )
                    }
                    disabled={value}
                    onClick={() =>
                      setState({
                        kind: `dependencies`,
                      })
                    }
                  />
                </ShareActionRow>
              ) : null}
            </div>
          ) : null}
          {copy.showStatusSection ? (
            <div className="shrink-0 text-xs text-muted-foreground">
              {copy.statusMessage ? <div>{intl.formatMessage(copy.statusMessage)}</div> : null}
              {uploadTask.status === `error` && uploadTask.errorMessage ? (
                <div className="mt-1 text-destructive">{uploadTask.errorMessage}</div>
              ) : null}
            </div>
          ) : null}
        </SharePanelSection>
        {value4 ? (
          <ShareSection>
            {(copy.showPrimaryButton && primaryButtonLabel) || value2 ? (
              <ShareContainer
                onClick={() => {
                  value2 ? onPersistShareAccess() : onCreateShareLink();
                }}
                disabled={value || (value2 ? false : loading || !snapshot)}
                aria-busy={value2 && isUpdatingAccess}
              >
                {value2 ? (
                  <span className="relative">
                    {isUpdatingAccess ? (
                      <LoaderCircleIcon className="absolute top-1/2 right-[calc(100%+0.5rem)] size-4 -translate-y-1/2 animate-spin" />
                    ) : null}
                    {value3}
                  </span>
                ) : (
                  value3
                )}
              </ShareContainer>
            ) : null}
            {showMakePrivateButton ? (
              <div className="flex w-full flex-col gap-4">
                <MakePrivateConfirmation
                  pendingConfirm={makePrivatePendingConfirm}
                  label={intl.formatMessage(copy.makePrivateButtonLabel)}
                  confirmLabel={intl.formatMessage(copy.makePrivateConfirmButtonLabel)}
                  isLoading={isDeletingShare}
                  icon={TrashIcon}
                  disabled={value || !hasStoredShareId}
                  onClick={onMakePrivateClick}
                  tooltip={result2}
                />
                {makePrivatePendingConfirm ? <ShareBody centered>{result2}</ShareBody> : null}
              </div>
            ) : null}
            {result5 ? (
              <ShareBody centered className="mt-1">
                {intl.formatMessage(lL.uploadBackgroundHint)}
              </ShareBody>
            ) : null}
          </ShareSection>
        ) : null}
      </jsxRuntime.Fragment>
    );
  return value7;
}

function WorkspaceCaption({ icon, caption, workspaceName, action, hint, className }) {
  return (
    <div
      className={classNames(
        `flex flex-col gap-3 rounded-lg border border-foreground/10 p-3.5`,
        className,
      )}
    >
      <div className="flex items-start gap-2.5">
        {jsxRuntime.jsx(icon, {
          className: `mt-0.5 h-4 w-4 shrink-0 text-muted-foreground`,
        })}
        <div className="min-w-0">
          <p className="text-[11px] font-medium tracking-[0.08em] text-zinc-400 uppercase dark:text-zinc-500">
            {caption}
          </p>
          <p className="mt-1 text-[13px] font-medium text-foreground/90">{workspaceName}</p>
        </div>
      </div>
      <div className="flex flex-col gap-2">
        <ShareBody>{hint}</ShareBody>
        {action}
      </div>
    </div>
  );
}

function WorkspaceMismatchDialog() {
  let { mismatchStatus, moveSharePendingConfirm, onUploadToOriginal, onMoveToCurrent } = cI(),
    intl = useIntl(),
    memo = React.useMemo(
      () =>
        mismatchStatus
          ? [
              {
                key: `original-workspace`,
                icon: ZKt,
                caption: intl.formatMessage(pL.shareLinkWorkspaceCaption),
                workspaceName: mismatchStatus.workspaceName,
                hint: intl.formatMessage(pL.keepLinkHint),
                action: (
                  <ShareContainer onClick={onUploadToOriginal}>
                    {intl.formatMessage(cL.updateSnapshot)}
                  </ShareContainer>
                ),
              },
              {
                key: `current-workspace`,
                icon: FolderOpenIcon,
                caption: intl.formatMessage(pL.currentWorkspaceCaption),
                workspaceName: mismatchStatus.targetWorkspaceName,
                hint: intl.formatMessage(pL.moveShareHint),
                action: (
                  <MakePrivateConfirmation
                    pendingConfirm={moveSharePendingConfirm}
                    label={intl.formatMessage(cL.createShareLink)}
                    confirmLabel={intl.formatMessage(pL.moveShareConfirm)}
                    onClick={onMoveToCurrent}
                  />
                ),
              },
            ]
          : [],
      [intl, mismatchStatus, moveSharePendingConfirm, onMoveToCurrent, onUploadToOriginal],
    );
  return mismatchStatus ? (
    <jsxRuntime.Fragment>
      <ShareHeader title={intl.formatMessage(pL.title)} />
      <SharePanelSection>
        {memo.map((item) => (
          <WorkspaceCaption
            icon={item.icon}
            caption={item.caption}
            workspaceName={item.workspaceName}
            hint={item.hint}
            action={item.action}
            key={item.key}
          />
        ))}
      </SharePanelSection>
    </jsxRuntime.Fragment>
  ) : null;
}

function Gpn(arg1) {
  let [state, setState] = React.useState(() => Math.round(arg1)),
    ref = React.useRef(arg1);
  React.useEffect(() => {
    if (arg1 < ref.current) {
      ref.current = arg1;
      setState(Math.round(arg1));
      return;
    }
    if (arg1 === ref.current) return;
    let number = 0,
      number2 = 0,
      handleAction = (arg12) => {
        number === 0 && (number = arg12);
        let result = d3(0, (arg12 - number) / 1e3, 0.1);
        number = arg12;
        let result2 = Math.round(ref.current),
          result3 = C3(ref.current, arg1, 5, result),
          result4 = f3(result3, arg1, 0.5);
        result4 ? (ref.current = arg1) : (ref.current = result3);
        let result5 = Math.round(ref.current);
        result5 !== result2 && setState(result5);
        result4 || (number2 = requestAnimationFrame(handleAction));
      };
    number2 = requestAnimationFrame(handleAction);
    return () => {
      cancelAnimationFrame(number2);
    };
  }, [arg1]);
  return state;
}

var SL = {
  DialogOpened: `share-dialog-opened`,
  DialogClosed: `share-dialog-closed`,
  UploadRequested: `share-upload-requested`,
  UploadFinished: `share-upload-finished`,
  UploadFailed: `share-upload-failed`,
  LinkCopied: `share-link-copied`,
  Deleted: `share-deleted`,
  Opened: `share-opened`,
  DownloadFileClicked: `share-download-file-clicked`,
};
function Kpn(arg1) {
  let { shareId, shareToken, ...rest } = arg1;
  return {
    ...rest,
    ...(shareId
      ? {
          shareId,
        }
      : {}),
  };
}

function CL(arg1, arg2, arg3) {
  arg1?.capture(arg2, Kpn(arg3 ?? {}));
}

var wL = new Qe.default();
var ShareModalContext = (0, React.createContext)(null);

export { CL, Gpn, SL, ShareDialogBody, ShareModalContext, WorkspaceMismatchDialog, wL };
