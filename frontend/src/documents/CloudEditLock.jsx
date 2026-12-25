import {
  Button,
  EyeIcon,
  IpcSingleton,
  Logger,
  React,
  defineMessages,
  useIntl,
  useOptionalSceneManager,
} from "../runtime.js";

var cloudEditLockBannerLogger = new Logger(`editor:CloudEditLockBanner`);
var XX = defineMessages({
  editingElsewhere: {
    id: `cloudEditLock.editingElsewhere`,
    defaultMessage: `You're editing this document in another window.`,
  },
  couldNotStartEditing: {
    id: `cloudEditLock.couldNotStartEditing`,
    defaultMessage: `Couldn't start editing.`,
  },
  lostChanges: {
    id: `cloudEditLock.lostChanges`,
    defaultMessage: `Your latest changes may not have been saved.`,
  },
  editHere: {
    id: `cloudEditLock.editHere`,
    defaultMessage: `Edit here`,
  },
  takeOver: {
    id: `cloudEditLock.takeOver`,
    defaultMessage: `Take over`,
  },
  startEditing: {
    id: `cloudEditLock.startEditing`,
    defaultMessage: `Start editing`,
  },
  tryAgain: {
    id: `cloudEditLock.tryAgain`,
    defaultMessage: `Try again`,
  },
  claimFailed: {
    id: `cloudEditLock.claimFailed`,
    defaultMessage: `Couldn't start editing. Try again.`,
  },
});
function idr(arg1, arg2) {
  let { holder } = arg1;
  if (holder?.sameUser)
    return {
      message: arg2.formatMessage(XX.editingElsewhere),
      action: {
        label: arg2.formatMessage(XX.editHere),
        takeOver: true,
      },
    };
  if (holder && !holder.idle)
    return {
      message: arg2.formatMessage(
        {
          id: `cloudEditLock.editingByOther`,
          defaultMessage: `{name} is editing this document. It's read-only until they're done.`,
        },
        {
          name: holder.name,
        },
      ),
      action: arg1.canTakeOver
        ? {
            label: arg2.formatMessage(XX.takeOver),
            takeOver: true,
          }
        : void 0,
    };
  if (holder)
    return {
      message: arg2.formatMessage(
        {
          id: `cloudEditLock.stoppedEditing`,
          defaultMessage: `{name} stopped editing this document.`,
        },
        {
          name: holder.name,
        },
      ),
      action: {
        label: arg2.formatMessage(XX.startEditing),
        takeOver: false,
      },
    };
  if (arg1.claimFailed)
    return {
      message: arg2.formatMessage(XX.couldNotStartEditing),
      action: {
        label: arg2.formatMessage(XX.tryAgain),
        takeOver: false,
      },
    };
}

function CloudStatusBanner({ top }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    optionalSceneManager = useOptionalSceneManager(),
    [state, setState] = React.useState(),
    [disabled, setDisabled] = React.useState(false),
    [state2, setState2] = React.useState(false);
  React.useEffect(() => {
    let value3 = false,
      handleAction2 = (arg1) => setState(arg1);
    iPC.request(`cloud-document:edit-lock`).then(
      (result) => {
        value3 || setState(result);
      },
      (result) => {
        cloudEditLockBannerLogger.debug(`No edit lock for this document`, result);
      },
    );
    iPC.on(`cloud-document:edit-lock-changed`, handleAction2);
    return () => {
      value3 = true;
      iPC.off(`cloud-document:edit-lock-changed`, handleAction2);
    };
  }, [iPC]);
  let value = state?.held === true && optionalSceneManager?.scenegraph.isReadonly === true;
  if (state == null || !state.canEdit || (state.held && !value)) return null;
  let value2 = value
    ? {
        message: intl.formatMessage(XX.couldNotStartEditing),
        action: {
          label: intl.formatMessage(XX.tryAgain),
          takeOver: false,
        },
      }
    : idr(state, intl);
  if (!value2 && !state.lost) return null;
  let handleAction = (arg1) => {
    setDisabled(true);
    setState2(false);
    iPC
      .request(`cloud-document:claim-edit-lock`, {
        takeOver: arg1,
      })
      .then(
        (result) => setState(result),
        (result) => {
          cloudEditLockBannerLogger.warn(`Failed to claim the edit lock`, result);
          setState2(true);
        },
      )
      .finally(() => setDisabled(false));
  };
  return (
    <div
      className="pointer-events-none absolute inset-x-0 z-30 flex justify-center px-4"
      style={{
        top,
      }}
    >
      <div
        role="status"
        className="pointer-events-auto flex max-w-xl items-center gap-3 rounded-lg border bg-background/95 py-1.5 pr-1.5 pl-3 text-xs shadow-md backdrop-blur select-none"
      >
        <EyeIcon className="size-3.5 shrink-0 text-muted-foreground" />
        <div className="flex flex-col">
          {value2 && <span>{value2.message}</span>}
          {state.lost && (
            <span className={value2 ? `text-muted-foreground` : void 0}>
              {intl.formatMessage(XX.lostChanges)}
            </span>
          )}
          {state2 && !state.claimFailed && (
            <span className="text-destructive">{intl.formatMessage(XX.claimFailed)}</span>
          )}
        </div>
        {value2?.action && (
          <Button
            size="sm"
            className="text-[13px]"
            disabled={disabled}
            onClick={() => handleAction(value2.action.takeOver)}
          >
            {value2.action.label}
          </Button>
        )}
      </div>
    </div>
  );
}

export { CloudStatusBanner };
