import {
  ChatDialog,
  Di,
  DialogDescriptionSlot,
  FolderOpenIcon,
  FolderPlusIcon,
  FolderXIcon,
  FormattedMessage,
  GX,
  GoodiesDialog,
  Gpn,
  IpcSingleton,
  LF,
  Logger,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  O_t,
  React,
  RenameDocument,
  ShareModalContext,
  VS,
  WebLoadingScreen,
  Xi,
  Zdr,
  ca,
  classNames,
  cmn,
  cpr,
  fa,
  i1,
  jsxRuntime,
  mF,
  sa,
  spr,
  useAppShell,
  useDocumentState,
  useIntl,
  wi,
} from "../runtime.js";

var desktopTitlebarBridgeLogger = new Logger(`editor:desktop-titlebar-bridge`);
var dpr = `flex cursor-default select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white data-[disabled]:pointer-events-none data-[disabled]:opacity-50`;
function WorkspaceActions(value) {
  let iPC = IpcSingleton.getIPC(),
    sceneManager = value.sceneManager,
    { signedIn } = useAppShell(),
    documentState = useDocumentState(),
    {
      shareUploadTask,
      openShareDialog,
      closeShareDialog,
      isShareDialogOpen,
      isCloudSharingEnabled,
      autoPublishShares,
    } = cmn(),
    [state, setState] = React.useState(value.restoredBrowserUrl ?? ``),
    browserPanel = value.browserPanel;
  React.useEffect(() => {
    if (!browserPanel) return;
    let value3 = false,
      handleAction = ({ url }) => {
        let result3 = GX(url);
        value3 ||= result3;
        value3 && setState(result3 ? url : ``);
      };
    handleAction(browserPanel.getState());
    return browserPanel.subscribe(handleAction);
  }, [browserPanel]);
  let [anchor, setAnchor] = React.useState(),
    [open, setOpen] = React.useState(false),
    [state2, setState2] = React.useState(false),
    [open2, setOpen2] = React.useState(false),
    [pending, setPending] = React.useState(false),
    [state3, setState3] = React.useState(),
    result = Gpn(shareUploadTask.progress ?? 0),
    Hidden = ca.Hidden;
  signedIn &&
    !value.isReadonly &&
    isCloudSharingEnabled &&
    !autoPublishShares &&
    (Hidden = LF(shareUploadTask) ? ca.Uploading : shareUploadTask.errorMessage ? ca.Failed : ca.Idle);
  let value2;
  isShareDialogOpen
    ? (value2 = sa.Share)
    : state2
      ? (value2 = sa.Goodies)
      : open
        ? (value2 = sa.WorkspaceMenu)
        : (open2 || state3 != null) && (value2 = sa.Rename);
  let result2 = cpr({
    disabled: value.disabled,
    isChatEntry: value.isChatEntry,
    isOffline: value.isOffline,
    share: Hidden,
    shareProgress: Hidden === ca.Uploading ? Math.max(0, Math.min(100, Math.round(result))) : 0,
    browserViewOpen: value.browserViewOpen,
    browserViewUrl: value.browserViewOpen ? state : void 0,
    sidebarOpen: value.sidebarOpen,
    sidebarHasBrokenImports: value.sidebarHasBrokenImports,
    covered: value.covered,
    ideName: value.ideName,
    openAction: value2,
    closePopups: (arg1) => {
      arg1 !== sa.Share && isShareDialogOpen && closeShareDialog();
      arg1 !== sa.Goodies && setState2(false);
      arg1 !== sa.WorkspaceMenu && setOpen(false);
      arg1 !== sa.Rename && !pending && (setOpen2(false), setState3(void 0));
    },
    onAction: (event) => {
      switch (event.action) {
        case sa.Share:
          event.open ? openShareDialog() : closeShareDialog();
          break;
        case sa.Goodies:
          setState2(event.open);
          break;
        case sa.WorkspaceMenu:
          (setAnchor(spr(event.anchor)), setOpen(event.open));
          break;
        case sa.Rename:
          if (documentState) !pending && !value.isReadonly && setOpen2(event.open);
          else {
            let value3 = value.chatManager?.getSnapshot(),
              value4 = value3?.conversations.find((arg1) => arg1.id === value3.activeConversationId);
            setState3(
              event.open && value4?.title
                ? {
                    id: value4.id,
                    title: value4.title,
                  }
                : void 0,
            );
          }
          break;
        case sa.Present:
          value.onPresent();
          break;
        case sa.BrowserView:
          value.onToggleBrowserView();
          break;
        case sa.AddToIDE:
          iPC.notify(`add-extension-to-ide`, value.ideName);
          break;
        case sa.ToggleSidebar:
          sceneManager?.actions.run(O_t);
          break;
        case sa.Account:
        case sa.Settings:
        case sa.SignIn:
          break;
        default: {
          let action = event.action;
          desktopTitlebarBridgeLogger.error(`Unhandled titlebar action: ${action}`);
          break;
        }
      }
    },
  });
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = (arg1) => {
      arg1 === VS.RenameFile && setOpen2(true);
    };
    sceneManager.eventEmitter.on(`uiCommand`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`uiCommand`, handleAction);
    };
  }, [sceneManager]);
  let memo = React.useMemo(
    () => ({
      closeModal: () => setState2(false),
    }),
    [],
  );
  return (
    <jsxRuntime.Fragment>
      {result2}
      <WorkspaceMenu open={open} onOpenChange={setOpen} anchor={anchor} />
      {state2 && sceneManager && (
        <DialogDescriptionSlot open onOpenChange={setState2}>
          <ShareModalContext.Provider value={memo}>
            <GoodiesDialog />
          </ShareModalContext.Provider>
        </DialogDescriptionSlot>
      )}
      <ChatDialog
        open={state3 != null}
        title={state3?.title ?? ``}
        onOpenChange={(event) => {
          event || setState3(void 0);
        }}
        onRename={(event) => {
          state3 != null && value.chatManager?.renameConversation(state3.id, event);
        }}
      />
      {documentState && (
        <RenameDocument
          open={open2}
          name={fa(documentState.fileURI)}
          onOpenChange={setOpen2}
          willReload
          cloud={Xi(documentState.fileURI, `https://pen.dev`) !== void 0}
          pending={pending}
          onRename={async (event) => {
            setPending(true);
            (await Zdr(documentState.fileURI, event)) || setPending(false);
          }}
        />
      )}
    </jsxRuntime.Fragment>
  );
}

function WorkspaceMenu({ open, onOpenChange, anchor }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    documentState = useDocumentState(),
    result = mF(),
    value = documentState?.kind === wi.Bundled,
    folder = result.folder,
    value2 = folder
      ? i1.default.basename(folder)
      : intl.formatMessage({
          id: `titlebar.workspace.notSet`,
          defaultMessage: `Workspace (code repository) not set`,
        }),
    value3 =
      folder ??
      intl.formatMessage({
        id: `titlebar.workspace.chooseHint`,
        defaultMessage: `Choose a folder where agent can generate code`,
      }),
    handleAction = (arg1) => {
      iPC.notify(`change-workspace-folder`, arg1);
    };
  return value ? null : (
    <MenuRoot open={open} onOpenChange={onOpenChange}>
      <MenuPortal>
        <MenuPositioner align="start" sideOffset={12} anchor={anchor} className="z-250 outline-none">
          <MenuPopup className="w-72 rounded-md bg-popover p-1 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10">
            <div className="min-w-0 px-2 py-1.5">
              <span className="block truncate text-xs font-medium">{value2}</span>
              <span className="mt-0.5 block truncate text-xxs text-muted-foreground" title={folder}>
                {value3}
              </span>
            </div>
            <MenuSeparator className="-mx-1 my-1 h-px bg-border" />
            <MenuItem
              disabled={!folder}
              className={dpr}
              onClick={() => iPC.notify(`open-workspace-folder`)}
            >
              <FolderOpenIcon className="size-3.5" />
              <FormattedMessage
                id="titlebar.workspace.openFolder"
                defaultMessage="Open Workspace Folder"
              />
            </MenuItem>
            <MenuItem
              className={dpr}
              onClick={() =>
                handleAction({
                  kind: Di.Choose,
                })
              }
            >
              <FolderPlusIcon className="size-3.5" />
              <span
                aria-hidden="true"
                className={classNames(
                  `size-[5px] shrink-0 rounded-full bg-blue-500`,
                  folder && `hidden`,
                )}
              />
              {folder ? (
                <FormattedMessage id="titlebar.workspace.change" defaultMessage="Change Workspace…" />
              ) : (
                <FormattedMessage id="titlebar.workspace.set" defaultMessage="Set Workspace…" />
              )}
            </MenuItem>
            {result.chosen && (
              <MenuItem
                className={dpr}
                onClick={() =>
                  handleAction({
                    kind: Di.Clear,
                  })
                }
              >
                <FolderXIcon className="size-3.5" />
                <FormattedMessage
                  id="titlebar.workspace.clear"
                  defaultMessage="Remove Workspace"
                  description="Menu item that makes the document stop using the workspace folder the user picked for it."
                />
              </MenuItem>
            )}
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

function DropOverlay() {
  return (
    <div
      className="absolute inset-0 flex items-center justify-center bg-canvas-bg"
      style={{
        zIndex: 30,
      }}
      onDragOver={hpr}
      onDrop={hpr}
    >
      <WebLoadingScreen />
    </div>
  );
}

function hpr(arg1) {
  arg1.preventDefault();
}

export { DropOverlay, WorkspaceActions };
