import {
  Afr,
  Button,
  CloudIcon,
  ConfirmationDialog,
  ContextMenu,
  ContextMenuRoot,
  DashboardNavigation,
  DialogCloseSlot,
  DialogDescriptionSlot,
  DocumentGrid,
  DocumentListHeader,
  FolderOpenIcon,
  FormattedMessage,
  Hi,
  IpcSingleton,
  Kfr,
  LayoutSwitcher,
  LearnSection,
  Logger,
  ModalContent,
  ModalTitle,
  Mu,
  PlusIcon,
  Qj,
  React,
  RecentChats,
  RenameDocument,
  TriangleAlertIcon,
  VP,
  Vfr,
  WebLoadingScreen,
  Xj,
  Yfr,
  Zdr,
  _fr,
  _nn,
  aZ,
  aa,
  cZ,
  ca,
  cfr,
  classNames,
  defineMessages,
  gZ,
  hZ,
  j4,
  jsxRuntime,
  kfr,
  la,
  mfr,
  nZ,
  oZ,
  oa,
  platform,
  qfr,
  rZ,
  sZ,
  sa,
  useAppShell,
  useDialogHost,
  useIntl,
  wi,
  xrn,
  ynn,
  zP,
  zfr,
} from "../runtime.js";

var dashboardLogger = new Logger(`editor:dashboard`);
var vZ = IpcSingleton.getIPC();
var $fr = Xj({
  id: `dashboard.navigation.learn`,
  defaultMessage: `Video Tutorials`,
});
var yZ = defineMessages({
  title: {
    id: `dashboard.deleteCloudDocument.title`,
    defaultMessage: `Delete “{name}” for everyone?`,
  },
  description: {
    id: `dashboard.deleteCloudDocument.description`,
    defaultMessage: `This removes the file from your OpenCanvas cloud, for you and everyone it's shared with. Download a local copy first if you want to keep it.`,
  },
  confirm: {
    id: `dashboard.deleteCloudDocument.confirm`,
    defaultMessage: `Delete file`,
  },
  deleted: {
    id: `dashboard.deleteCloudDocument.deleted`,
    defaultMessage: `“{name}” was deleted.`,
  },
  failed: {
    id: `dashboard.deleteCloudDocument.failed`,
    defaultMessage: `OpenCanvas couldn't delete “{name}”.`,
  },
});
var epr = {
  field: sZ.LastUsed,
  direction: cZ.Descending,
};
function tpr(arg1) {
  return arg1 === sZ.Name ? cZ.Ascending : cZ.Descending;
}

function npr(arg1, arg2, arg3) {
  let items = [];
  for (let value of arg1) {
    let result = arg2.kinds.includes(value.kind),
      value2 = value.timestamps?.lastOpenedAt != null;
    result && (value2 || !arg2.openedOnly) && items.push(value);
  }
  arg2.sorted && items.sort((left, right) => _fr(left, right, arg3));
  return items;
}

function Dashboard({
  className,
  showHeader = true,
  topInset = 0,
  hasDesignSystems = true,
  cloudDocuments,
}) {
  let intl = useIntl(),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState({
      status: 0,
    }),
    [state3, setState3] = React.useState(false),
    [selection, setSelection] = React.useState(hZ),
    value = cloudDocuments != null,
    memo = React.useMemo(() => {
      let value5 = hasDesignSystems ? Kfr : qfr;
      return value ? Yfr(value5) : value5;
    }, [hasDesignSystems, value]),
    [state4, setState4] = React.useState(memo[0]),
    value2 = memo.includes(state4) ? state4 : memo[0],
    { cloud, recents, reload, forget, forgetRecents } = cfr(cloudDocuments, {
      cloud: !state && value2.cloud === true,
      recents: !state && value2.openedOnly,
    }),
    result = xrn(),
    effectEvent = React.useEffectEvent(reload);
  React.useEffect(() => {
    result.settled > 0 && effectEvent();
  }, [result.settled]);
  let value3 = value2.openedOnly && cloudDocuments?.signedInAs !== void 0,
    items = [
      ...memo.map((item) => ({
        section: item,
        title: item.title,
      })),
      {
        section: void 0,
        title: $fr,
      },
    ],
    [layout, setLayout] = React.useState(zfr),
    [state5, setState5] = React.useState(epr),
    [scrollParent, setScrollParent] = React.useState(null),
    [state6, setState6] = React.useState(void 0),
    [state7, setState7] = React.useState(),
    value4 = layout.sortable ? state5 : epr,
    memo2 = React.useMemo(() => {
      if (value2.cloud)
        return cloud.status === rZ.Loaded
          ? [...cloud.documents].sort((left, right) => _fr(left, right, value4))
          : [];
      let value5 = state2.status === 1 ? state2.documents : [];
      return npr(
        value2.openedOnly && recents.status === rZ.Loaded ? [...value5, ...recents.documents] : value5,
        value2,
        value4,
      );
    }, [state2, cloud, recents, value2, value4]);
  React.useEffect(() => {
    if (state2.status === 0) {
      let value5 = false;
      vZ.request(`dashboard:load`).then(
        (result3) => {
          value5 ||
            setState2({
              status: 1,
              documents: result3,
            });
        },
        (result3) => {
          dashboardLogger.error(`Failed to read the dashboard documents`, result3);
          Mu(result3);
          value5 ||
            setState2({
              status: 2,
            });
        },
      );
      return () => {
        value5 = true;
      };
    }
  }, [state2.status]);
  let handleClick = () => {
      setState2({
        status: 0,
      });
    },
    handleAction = async (arg1, arg2) => {
      if (arg1.length === 0) return;
      let handleAction5 = () =>
        Qj.error(
          j4().formatMessage({
            id: `dashboard.toast.removeFailed`,
            defaultMessage: `OpenCanvas couldn't remove the selected documents.`,
          }),
        );
      try {
        let value5 = await vZ.request(
          `dashboard:remove`,
          {
            uris: arg1,
            removal: arg2,
          },
          -1,
        );
        if (value5.length > 0) {
          let value6 = new Set(value5);
          forgetRecents(value6);
          setState2((arg12) => {
            if (arg12.status !== 1) return arg12;
            let items3 = [];
            for (let value7 of arg12.documents)
              if (!value6.has(value7.uri)) items3.push(value7);
              else
                switch (arg2) {
                  case aa.FromRecents:
                    value7.timestamps != null &&
                      items3.push({
                        ...value7,
                        timestamps: {
                          ...value7.timestamps,
                          lastOpenedAt: void 0,
                        },
                      });
                    break;
                  case aa.Delete:
                    break;
                  default: {
                    let value8 = arg2;
                    dashboardLogger.error(`Unhandled dashboard removal: ${value8}`);
                  }
                }
            return {
              status: 1,
              documents: items3,
            };
          });
          setSelection((arg12) => {
            let value7 = new Set();
            for (let value8 of arg12.uris) value6.has(value8) || value7.add(value8);
            return {
              uris: value7,
              anchor: arg12.anchor,
            };
          });
        }
        arg2 === aa.FromRecents && value5.length < arg1.length && handleAction5();
      } catch (error) {
        dashboardLogger.error(`Failed to remove the selected documents`, error);
        Mu(error);
        handleAction5();
      }
    },
    handleAction2 = (arg1) =>
      new Promise((arg12) => {
        setState7({
          request: arg1,
          answer: (arg13) => {
            setState7(void 0);
            arg12(arg13);
          },
        });
      }),
    handleAction3 = async (arg1) => {
      let result3 = j4(),
        result4 = arg1.name.replace(/\.pen$/i, ``);
      if (
        await handleAction2({
          title: result3.formatMessage(yZ.title, {
            name: result4,
          }),
          description: result3.formatMessage(yZ.description),
          confirmLabel: result3.formatMessage(yZ.confirm),
        })
      ) {
        try {
          if (
            !(await vZ.request(
              `dashboard:delete-cloud-document`,
              {
                uri: arg1.uri,
              },
              -1,
            ))
          )
            return;
        } catch (error) {
          dashboardLogger.error(`Failed to delete the cloud document`, error);
          Mu(error);
          Qj.error(
            result3.formatMessage(yZ.failed, {
              name: result4,
            }),
          );
          return;
        }
        forget(new Set([arg1.uri]));
        setSelection((arg12) => (arg12.uris.has(arg1.uri) ? hZ : arg12));
        Qj.success(
          result3.formatMessage(yZ.deleted, {
            name: result4,
          }),
        );
      }
    },
    handleAction4 = (arg1) => {
      setState(arg1 == null);
      arg1 != null && setState4(arg1);
      setSelection(hZ);
    },
    handleChange = (arg1) => {
      setLayout(arg1);
      Vfr(arg1);
    },
    handleSort = (arg1) => {
      state5.field === arg1
        ? setState5({
            field: arg1,
            direction: state5.direction === cZ.Ascending ? cZ.Descending : cZ.Ascending,
          })
        : setState5({
            field: arg1,
            direction: tpr(arg1),
          });
    },
    items2 = [];
  for (let value5 of memo2) selection.uris.has(value5.uri) && items2.push(value5);
  let result2 = mfr(
      items2,
      value2.removals,
      (arg1, arg2) => {
        handleAction(arg1, arg2);
      },
      setState6,
      (arg1) => {
        handleAction3(arg1);
      },
      cloudDocuments?.signedInAs === void 0 ? void 0 : result,
    ),
    handlePointerDownCapture = (arg1) => {
      let result3 = kfr(arg1.target);
      if (result3 != null) {
        let result4 = gZ(result3);
        result4 != null &&
          setSelection({
            uris: new Set([result4]),
            anchor: result4,
          });
      }
    },
    handleContextMenuCapture = (arg1) => {
      let result3 = gZ(arg1.target);
      result3 == null
        ? (setSelection(hZ),
          (arg1.target instanceof Element && arg1.target.closest(`[data-conversation-id]`) != null) ||
            arg1.stopPropagation())
        : selection.uris.has(result3) ||
          setSelection({
            uris: new Set([result3]),
            anchor: result3,
          });
    },
    effectEvent2 = React.useEffectEvent((arg1) => {
      if (state) return;
      let target = arg1.target;
      if (target instanceof HTMLElement) {
        let tagName = target.tagName;
        if (
          tagName === `INPUT` ||
          tagName === `TEXTAREA` ||
          tagName === `SELECT` ||
          target.isContentEditable
        )
          return;
      }
      switch (arg1.key) {
        case `Escape`:
          setSelection(hZ);
          return;
        case `a`: {
          if (!arg1.metaKey && !arg1.ctrlKey) return;
          arg1.preventDefault();
          let value5 = new Set();
          for (let value6 of memo2) value5.add(value6.uri);
          setSelection({
            uris: value5,
            anchor: selection.anchor,
          });
          return;
        }
        case `Enter`:
          if (target instanceof HTMLElement && target.closest(`button`)) return;
          items2.length === 1 && oZ(items2[0].uri);
          return;
        default:
          return;
      }
    });
  React.useEffect(() => {
    window.addEventListener(`keydown`, effectEvent2);
    let handleAction5 = (arg1) => {
      setState2({
        status: 1,
        documents: arg1,
      });
    };
    vZ.on(`dashboard:documents-changed`, handleAction5);
    let handleAction6 = () => {
      setState2((arg1) => {
        if (arg1.status !== 1) return arg1;
        let items3 = [];
        for (let value5 of arg1.documents)
          value5.kind !== wi.File &&
            items3.push(
              value5.timestamps?.lastOpenedAt === void 0
                ? value5
                : {
                    ...value5,
                    timestamps: {
                      ...value5.timestamps,
                      lastOpenedAt: void 0,
                    },
                  },
            );
        return {
          status: 1,
          documents: items3,
        };
      });
    };
    vZ.on(`dashboard:local-recents-cleared`, handleAction6);
    let handleAction7 = (arg1) => {
      setState2((arg12) => {
        if (arg12.status === 1) {
          let items3 = [];
          for (let value5 of arg12.documents)
            value5.uri === arg1.uri
              ? items3.push({
                  ...value5,
                  preview: arg1.preview,
                })
              : items3.push(value5);
          return {
            status: 1,
            documents: items3,
          };
        }
        return arg12;
      });
    };
    vZ.on(`dashboard:preview-changed`, handleAction7);
    vZ.handle(
      `dashboard:confirm`,
      (arg1) =>
        new Promise((arg12) => {
          setState7({
            request: arg1,
            answer: (arg13) => {
              setState7(void 0);
              arg12(arg13);
            },
          });
        }),
    );
    return () => {
      window.removeEventListener(`keydown`, effectEvent2);
      vZ.off(`dashboard:documents-changed`, handleAction5);
      vZ.off(`dashboard:local-recents-cleared`, handleAction6);
      vZ.off(`dashboard:preview-changed`, handleAction7);
      vZ.unhandle(`dashboard:confirm`);
    };
  }, []);
  React.useEffect(() => {
    if (!window.electronAPI) return;
    let number = 0,
      handleAction5 = (arg1) => arg1?.types.includes(`Files`) ?? false,
      handleAction6 = (arg1) => {
        handleAction5(arg1.dataTransfer) && (number++, arg1.preventDefault(), setState3(true));
      },
      handleAction7 = (arg1) => {
        handleAction5(arg1.dataTransfer) &&
          (arg1.preventDefault(), (arg1.dataTransfer.dropEffect = `copy`));
      },
      handleAction8 = () => {
        number--;
        number <= 0 && ((number = 0), setState3(false));
      },
      handleAction9 = (arg1) => {
        number = 0;
        setState3(false);
        let files = arg1.dataTransfer?.files;
        if (files == null || files.length === 0) return;
        arg1.preventDefault();
        let value5 = files[0];
        value5.name.toLowerCase().endsWith(`.pen`)
          ? oZ(Hi(window.electronAPI.resolveFilePath(value5)).toString())
          : Qj.error(
              j4().formatMessage({
                id: `dashboard.toast.onlyPenFiles`,
                defaultMessage: `OpenCanvas can only open .pen files.`,
              }),
            );
      };
    document.addEventListener(`dragenter`, handleAction6);
    document.addEventListener(`dragover`, handleAction7);
    document.addEventListener(`dragleave`, handleAction8);
    document.addEventListener(`drop`, handleAction9);
    return () => {
      document.removeEventListener(`dragenter`, handleAction6);
      document.removeEventListener(`dragover`, handleAction7);
      document.removeEventListener(`dragleave`, handleAction8);
      document.removeEventListener(`drop`, handleAction9);
    };
  }, []);
  return (
    <div className={classNames(`flex text-foreground bg-card`, className)}>
      {state3 && (
        <div className="pointer-events-none absolute inset-0 z-50 flex items-center justify-center border-2 bg-foreground/50 border-primary/50">
          <span className="rounded-lg bg-background/90 px-4 py-2 text-sm font-medium shadow-sm">
            <FormattedMessage id="dashboard.dropToOpen" defaultMessage="Drop .pen file to open" />
          </span>
        </div>
      )}
      <div className="flex min-w-0 flex-1 flex-col">
        {showHeader && (
          <div className="drag relative flex h-12 w-full shrink-0 items-center gap-2 px-4 select-none">
            <span className="pointer-events-none text-sm font-medium">
              <FormattedMessage id="dashboard.title" defaultMessage="Dashboard" />
            </span>
            <div data-dashboard-actions className="relative z-10 ml-auto flex items-center gap-2">
              {!platform.isBrowser && (
                <Button
                  variant="ghost"
                  className="no-drag h-7 gap-1.5 px-2.5 text-muted-foreground text-xs hover:bg-foreground/5"
                  onClick={() =>
                    aZ({
                      kind: oa.OpenDialog,
                    })
                  }
                >
                  <FolderOpenIcon className="size-3.5" />
                  <FormattedMessage id="dashboard.header.openFile" defaultMessage="Open File" />
                </Button>
              )}
              <Button
                className="no-drag bg-foreground text-background hover:bg-foreground/70 hover:text-background dark:bg-white dark:text-black dark:hover:bg-white/90 dark:hover:text-black h-7 gap-1.5 px-2.5 text-xs"
                onClick={() =>
                  aZ({
                    kind: oa.NewFile,
                  })
                }
              >
                <PlusIcon className="size-3.5" />
                <FormattedMessage id="dashboard.header.newFile" defaultMessage="New File" />
              </Button>
            </div>
          </div>
        )}
        <div
          ref={setScrollParent}
          className={classNames(
            `no-drag flex min-h-0 flex-1 flex-col overflow-y-auto px-5 pb-6`,
            showHeader ? `pt-2` : `pt-2.5`,
          )}
          style={
            topInset > 0
              ? {
                  paddingTop: topInset + 10,
                }
              : void 0
          }
          onPointerDownCapture={handlePointerDownCapture}
        >
          <ContextMenu
            items={result2}
            className="flex flex-1 flex-col"
            onContextMenuCapture={handleContextMenuCapture}
          >
            <DashboardNavigation
              className={classNames(`relative flex-1 select-none`, value2.cloud && `flex flex-col`)}
              documents={state ? [] : memo2}
              selection={selection}
              onSelectionChange={setSelection}
              onOpen={oZ}
            >
              {state2.status === 2 && (
                <div className="flex flex-col items-center gap-4 rounded-lg border border-destructive/30 bg-destructive/5 px-6 py-20 text-center">
                  <span className="flex size-9 items-center justify-center rounded-full bg-destructive/10">
                    <TriangleAlertIcon className="size-4 text-destructive" />
                  </span>
                  <div className="flex flex-col gap-1">
                    <p className="text-sm font-medium">
                      <FormattedMessage
                        id="dashboard.loadFailed.title"
                        defaultMessage="OpenCanvas couldn't read your documents."
                      />
                    </p>
                    <p className="text-xs text-muted-foreground">
                      <FormattedMessage
                        id="dashboard.loadFailed.description"
                        defaultMessage="Restart OpenCanvas if the problem continues."
                      />
                    </p>
                  </div>
                  <Button variant="outline" size="sm" className="h-7 px-3 text-xs" onClick={handleClick}>
                    <FormattedMessage id="dashboard.loadFailed.retry" defaultMessage="Try Again" />
                  </Button>
                </div>
              )}
              <div
                className={classNames(
                  `flex flex-col gap-5 md:flex-row`,
                  value2.cloud ? `flex-1 md:items-stretch` : `md:items-start`,
                  platform.isElectron && `-mt-0.5`,
                )}
              >
                {(platform.isElectron || __PEN_PREVIEW__) && (
                  <RecentChats className="relative -left-3 md:w-[330px] md:shrink-0" />
                )}
                <section
                  className={classNames(`min-w-0 flex-1`, value2.cloud && `flex min-h-0 flex-col`)}
                >
                  <div className="mt-2 mb-3 flex min-h-11 flex-wrap items-center gap-x-4 gap-y-2">
                    <h2 className="flex min-h-11 items-center text-[15px] font-medium text-foreground/80 dark:text-foreground">
                      <FormattedMessage
                        id="dashboard.recentFiles.title"
                        defaultMessage="Files"
                        description="Headline beside the tabs that list the user's design files"
                      />
                    </h2>
                    <div
                      role="tablist"
                      aria-label={intl.formatMessage({
                        id: `dashboard.sections.label`,
                        defaultMessage: `Documents`,
                        description: `Accessible name of the document section tabs`,
                      })}
                      className="flex flex-wrap items-center gap-1"
                    >
                      {items.map((item) => {
                        let value5 = state ? item.section == null : item.section === value2;
                        return (
                          <button
                            type="button"
                            role="tab"
                            aria-selected={value5}
                            className={classNames(
                              `h-7 rounded-full px-3 text-xs font-medium outline-none transition-colors focus-visible:ring-2 focus-visible:ring-ring`,
                              value5
                                ? `bg-foreground/5 text-foreground dark:bg-foreground/10`
                                : `text-muted-foreground hover:bg-foreground/5 hover:text-foreground dark:hover:bg-foreground/10`,
                            )}
                            onClick={() => handleAction4(item.section)}
                            key={item.title.id}
                          >
                            {intl.formatMessage(item.title)}
                          </button>
                        );
                      })}
                    </div>
                    {!state && (
                      <div className="ml-auto flex items-center gap-2">
                        <LayoutSwitcher layout={layout} onChange={handleChange} />
                      </div>
                    )}
                  </div>
                  {state ? (
                    <LearnSection />
                  ) : (
                    <jsxRuntime.Fragment>
                      {value2.cloud ? (
                        <DashboardStatus
                          signedIn={cloudDocuments?.signedInAs !== void 0}
                          status={cloud.status}
                          isEmpty={memo2.length === 0}
                          onRetry={reload}
                          onCreateCloudFile={() =>
                            aZ({
                              kind: oa.NewCloudFile,
                            })
                          }
                        />
                      ) : (
                        state2.status === 1 &&
                        memo2.length === 0 &&
                        (!value3 || recents.status === rZ.Loaded) && (
                          <div className="rounded-lg border border-dashed border-border py-20 text-center text-sm text-muted-foreground">
                            <FormattedMessage
                              id="dashboard.empty"
                              defaultMessage="No documents here yet"
                            />
                          </div>
                        )
                      )}
                      {memo2.length > 0 && layout.sortable && (
                        <DocumentListHeader sort={value4} onSort={handleSort} />
                      )}
                      {memo2.length > 0 && scrollParent != null && (
                        <DocumentGrid
                          layout={layout}
                          documents={memo2}
                          selection={selection}
                          scrollParent={scrollParent}
                        />
                      )}
                      {value3 && recents.status === rZ.Loading && memo2.length === 0 && (
                        <div role="status" className="py-4 text-sm text-muted-foreground">
                          {intl.formatMessage(nZ.loading)}
                        </div>
                      )}
                      {value3 && recents.status === rZ.Failed && (
                        <div className="flex items-center gap-3 py-4 text-sm text-muted-foreground">
                          <span role="status">{intl.formatMessage(nZ.loadFailed)}</span>
                          <Button variant="outline" size="sm" onClick={reload}>
                            <FormattedMessage
                              id="dashboard.loadFailed.retry"
                              defaultMessage="Try Again"
                            />
                          </Button>
                        </div>
                      )}
                    </jsxRuntime.Fragment>
                  )}
                </section>
              </div>
            </DashboardNavigation>
          </ContextMenu>
        </div>
      </div>
      <ContextMenuRoot items={result2} handle={Afr} />
      <RenameDocument
        open={state6 != null}
        name={state6?.name ?? ``}
        cloud={state6?.cloud != null}
        onOpenChange={(event) => {
          event || setState6(void 0);
        }}
        onRename={(event) => {
          if (state6 != null) {
            let value5 = state6.cloud != null;
            Zdr(state6.uri, event).then((result3) => {
              result3 && value5 && reload();
            });
          }
          setState6(void 0);
        }}
      />
      <ConfirmationDialog
        open={state7 != null}
        title={state7?.request.title ?? ``}
        description={state7?.request.description}
        confirmLabel={state7?.request.confirmLabel ?? ``}
        onAnswer={(event) => state7?.answer(event)}
      />
    </div>
  );
}

function DashboardStatus({ signedIn, status, isEmpty, onRetry, onCreateCloudFile }) {
  let intl = useIntl(),
    text = `rounded-lg border border-dashed border-border py-20 text-center text-sm text-muted-foreground`;
  if (!signedIn) return <div className={text}>{intl.formatMessage(nZ.signedOut)}</div>;
  switch (status) {
    case rZ.Loading:
      return (
        <div role="status" className="flex min-h-[200px] flex-1 items-center justify-center">
          <span aria-hidden="true">
            <WebLoadingScreen />
          </span>
          <span className="sr-only">{intl.formatMessage(nZ.loading)}</span>
        </div>
      );
    case rZ.Failed:
      return (
        <div className={classNames(text, `flex flex-col items-center gap-3`)}>
          <span>{intl.formatMessage(nZ.loadFailed)}</span>
          <Button variant="outline" size="sm" className="h-7 px-3 text-xs" onClick={onRetry}>
            <FormattedMessage id="dashboard.loadFailed.retry" defaultMessage="Try Again" />
          </Button>
        </div>
      );
    case rZ.Loaded:
      return isEmpty ? (
        <div className="flex min-h-[480px] flex-1 flex-col items-center justify-center rounded-xl border border-border px-6 py-12 text-center">
          <div className="mb-6 flex size-20 items-center justify-center rounded-2xl bg-blue-500/10 text-blue-500 dark:bg-blue-400/10 dark:text-blue-400">
            <CloudIcon className="size-8" />
          </div>
          <h3 className="mb-2 text-xl font-semibold text-foreground">{intl.formatMessage(nZ.empty)}</h3>
          <p className="max-w-lg text-sm leading-6 text-muted-foreground">
            {intl.formatMessage(nZ.emptyDescription)}
          </p>
          <Button className="mt-6 h-10 gap-2 rounded-lg px-5" onClick={onCreateCloudFile}>
            <PlusIcon className="size-4" />
            {intl.formatMessage(nZ.createCloudFile)}
          </Button>
        </div>
      ) : null;
    default: {
      let value = status;
      dashboardLogger.error(`Unhandled cloud load status: ${value}`);
      return null;
    }
  }
}

var apr = `[role="menu"], [role="listbox"], [data-radix-popper-content-wrapper]:not(:has([role="tooltip"]))`;
function DashboardDialog({ open, onOpenChange }) {
  let dialogHost = useDialogHost();
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange} modal={false}>
      {open && (
        <DialogCloseSlot container={dialogHost ?? void 0}>
          <div
            className={classNames(
              dialogHost ? `absolute pointer-events-auto` : `fixed`,
              `inset-0 z-50 bg-black/60`,
            )}
          />
        </DialogCloseSlot>
      )}
      <ModalContent
        className="w-[calc(100%-2rem)] max-w-[1100px] h-[min(720px,calc(100%-4rem))] grid-rows-[1fr] p-0 gap-0 overflow-hidden"
        closeButtonClassName="top-[15px] z-20"
        onOpenAutoFocus={(event) => event.preventDefault()}
        onInteractOutside={(event) => {
          event.target instanceof Element && event.target.closest(apr) && event.preventDefault();
        }}
      >
        <ModalTitle className="sr-only">
          <FormattedMessage id="dashboard.title" defaultMessage="Dashboard" />
        </ModalTitle>
        <Dashboard className={`relative h-full w-full min-h-0 [&_[data-dashboard-actions]]:mr-8`} />
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

function spr(arg1) {
  return {
    getBoundingClientRect: () =>
      DOMRect.fromRect({
        x: arg1.x,
        y: arg1.y,
        width: arg1.width,
        height: arg1.height,
      }),
  };
}

function cpr(arg1) {
  let iPC = IpcSingleton.getIPC(),
    appShell = useAppShell(),
    [open, setOpen] = React.useState(false),
    [anchor, setAnchor] = React.useState(),
    syncExternalStore = React.useSyncExternalStore(_nn, VP),
    openAction = arg1.openAction;
  openAction == null && appShell.settingsOpen
    ? (openAction = sa.Settings)
    : openAction == null && open && (openAction = sa.Account);
  let options = {
      disabled: arg1.disabled,
      isChatEntry: arg1.isChatEntry,
      isSignedIn: appShell.signedIn,
      isOffline: arg1.isOffline ?? appShell.isOffline,
      share: arg1.share ?? ca.Hidden,
      shareProgress: arg1.shareProgress ?? 0,
      needsProfileCompletion: appShell.needsProfileCompletion,
      account: appShell.accountSummary,
      browserViewOpen: arg1.browserViewOpen ?? false,
      browserViewUrl: arg1.browserViewUrl,
      sidebarOpen: arg1.sidebarOpen,
      sidebarHasBrokenImports: arg1.sidebarHasBrokenImports,
      ideName: arg1.ideName,
      openAction,
      cover: lpr(arg1.covered ?? false, syncExternalStore),
    },
    result = JSON.stringify(options);
  React.useLayoutEffect(() => {
    iPC.notify(`titlebar-state`, JSON.parse(result));
  }, [iPC, result]);
  let handleAction = (arg12) => {
      arg1.closePopups?.(arg12);
      arg12 !== sa.Settings && appShell.settingsOpen && appShell.setSettingsOpen(false);
      arg12 !== sa.Account && setOpen(false);
    },
    effectEvent = React.useEffectEvent((arg12) => {
      if (!(arg1.disabled && arg12.action !== sa.Rename))
        switch ((arg12.open && handleAction(arg12.action), arg12.action)) {
          case sa.Account:
            (setAnchor(spr(arg12.anchor)),
              setOpen(arg12.open),
              arg12.open && appShell.accountManager.refreshBilling());
            break;
          case sa.Settings:
            arg12.open ? appShell.openSettings(`general`) : appShell.setSettingsOpen(false);
            break;
          case sa.SignIn:
            appShell.showActivation();
            break;
          case sa.Share:
          case sa.Goodies:
          case sa.Present:
          case sa.BrowserView:
          case sa.WorkspaceMenu:
          case sa.Rename:
          case sa.AddToIDE:
          case sa.ToggleSidebar:
            arg1.onAction?.(arg12);
            break;
          default:
            return arg12.action;
        }
    }),
    effectEvent2 = React.useEffectEvent(() => handleAction());
  React.useEffect(
    () => (
      iPC.on(`titlebar-action`, effectEvent),
      iPC.on(`titlebar-dismiss`, effectEvent2),
      iPC.on(`titlebar-dismiss-dialog`, ynn),
      () => {
        iPC.off(`titlebar-action`, effectEvent);
        iPC.off(`titlebar-dismiss`, effectEvent2);
        iPC.off(`titlebar-dismiss-dialog`, ynn);
      }
    ),
    [iPC],
  );
  return appShell.renderAccountMenu({
    open,
    onOpenChange: setOpen,
    anchor,
  });
}

function lpr(arg1, arg2) {
  if (arg1) return la.Hidden;
  switch (arg2) {
    case void 0:
      return la.None;
    case zP.Dialog:
      return la.Dialog;
    case zP.SignIn:
      return la.SignIn;
    default:
      return arg2;
  }
}

export { Dashboard, DashboardDialog, cpr, spr };
