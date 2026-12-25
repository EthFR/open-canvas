import {
  ChevronDownIcon,
  ChevronUpIcon,
  CloudIcon,
  Cr,
  Dr,
  EllipsisIcon,
  Er,
  FileIcon,
  FilePenIcon,
  HintContent,
  HintRoot,
  HintTrigger,
  IpcSingleton,
  LayoutGridIcon,
  Logger,
  MenuTrigger,
  Ni,
  PHt,
  PJ,
  React,
  VirtualGrid,
  VirtualList,
  XO,
  aa,
  aqt,
  classNames,
  defineMessages,
  gze,
  ia,
  oYt,
  oa,
  platform,
  useIntl,
  vXt,
  wi,
  ya,
} from "../runtime.js";

var cloudSectionLogger = new Logger(`editor:cloud-section`);
var afr = IpcSingleton.getIPC();
var nZ = defineMessages({
  signedOut: {
    id: `dashboard.cloud.signedOut`,
    defaultMessage: `Sign in to see your cloud documents.`,
  },
  loading: {
    id: `dashboard.cloud.loading`,
    defaultMessage: `Loading cloud documents…`,
  },
  loadFailed: {
    id: `dashboard.cloud.loadFailed`,
    defaultMessage: `OpenCanvas couldn't load your cloud documents.`,
  },
  empty: {
    id: `dashboard.cloud.empty`,
    defaultMessage: `No cloud files yet`,
  },
  emptyDescription: {
    id: `dashboard.cloud.emptyDescription`,
    defaultMessage: `Cloud files are synced across your machines. Create a new one, or right-click any local file and turn it into a cloud file.`,
  },
  createCloudFile: {
    id: `dashboard.cloud.createCloudFile`,
    defaultMessage: `New cloud file`,
  },
});
var rZ = (function (arg1) {
  arg1[(arg1.Loading = 0)] = `Loading`;
  arg1[(arg1.Loaded = 1)] = `Loaded`;
  arg1[(arg1.Failed = 2)] = `Failed`;
  return arg1;
})({});
var ofr = {
  status: 0,
};
function sfr(arg1, arg2, arg3) {
  let [state, setState] = React.useState(),
    [state2, setState2] = React.useState(0),
    ref = React.useRef(0),
    value = arg3 === `dashboard` ? arg1?.currentWorkspaceId : void 0,
    signedInAs = arg1?.signedInAs,
    value2 = arg1?.visible === true,
    result = JSON.stringify([signedInAs, arg3, value]),
    value3 = state?.key === result ? state.load : ofr;
  React.useEffect(() => {
    if (!arg2 || signedInAs === void 0 || !value2) return;
    let value4 = ref.current;
    afr
      .request(
        `dashboard:cloud-documents`,
        value
          ? {
              scope: arg3,
              workspaceId: value,
            }
          : {
              scope: arg3,
            },
      )
      .then(
        (result2) => {
          value4 === ref.current &&
            setState({
              key: result,
              load: {
                status: 1,
                documents: result2.documents,
              },
            });
        },
        (result2) => {
          value4 === ref.current &&
            (cloudSectionLogger.warn(`Failed to list cloud documents`, result2),
            setState({
              key: result,
              load: {
                status: 2,
              },
            }));
        },
      );
    return () => {
      ref.current++;
    };
  }, [arg2, signedInAs, value2, result, arg3, value, state2]);
  React.useEffect(() => {
    if (arg3 !== `recent` || signedInAs === void 0) return;
    let handleAction = () => {
      ref.current++;
      setState({
        key: result,
        load: {
          status: 1,
          documents: [],
        },
      });
      setState2((arg12) => arg12 + 1);
    };
    afr.on(`dashboard:cloud-recents-cleared`, handleAction);
    return () => afr.off(`dashboard:cloud-recents-cleared`, handleAction);
  }, [result, arg3, signedInAs]);
  let callback = React.useCallback(() => {
    setState((arg12) => (arg12?.load.status === 2 ? void 0 : arg12));
    setState2((arg12) => arg12 + 1);
  }, []);
  return {
    load: value3,
    reload: callback,
    forget: (arg12) => {
      value3.status === 1 &&
        value3.documents.some((item) => arg12.has(item.uri)) &&
        (setState((arg13) =>
          arg13?.key === result && arg13.load.status === 1
            ? {
                key: result,
                load: {
                  status: 1,
                  documents: arg13.load.documents.filter((item) => !arg12.has(item.uri)),
                },
              }
            : arg13,
        ),
        callback());
    },
  };
}

function cfr(arg1, arg2) {
  let result = sfr(arg1, arg2.recents, `recent`),
    result2 = sfr(arg1, arg2.cloud, `dashboard`);
  return {
    recents: result.load,
    cloud: result2.load,
    reload: () => {
      arg2.recents && result.reload();
      arg2.cloud && result2.reload();
    },
    forgetRecents: result.forget,
    forget: (arg12) => {
      result.forget(arg12);
      result2.forget(arg12);
    },
  };
}

var commandsLogger = new Logger(`editor:commands`);
var ufr = IpcSingleton.getIPC();
var iZ = defineMessages({
  open: {
    id: `dashboard.menu.open`,
    defaultMessage: `Open`,
  },
  turnIntoCloudFile: {
    id: `dashboard.menu.turnIntoCloudFile`,
    defaultMessage: `Turn into cloud file`,
  },
  rename: {
    id: `dashboard.menu.rename`,
    defaultMessage: `Rename document`,
  },
  copyDocument: {
    id: `dashboard.menu.copyDocument`,
    defaultMessage: `Copy document`,
  },
  revealInFinder: {
    id: `dashboard.menu.revealInFinder`,
    defaultMessage: `Reveal in Finder`,
  },
  showInExplorer: {
    id: `dashboard.menu.showInExplorer`,
    defaultMessage: `Show in Explorer`,
  },
  showInFileManager: {
    id: `dashboard.menu.showInFileManager`,
    defaultMessage: `Show in File Manager`,
  },
  removeFromRecents: {
    id: `dashboard.menu.removeFromRecents`,
    defaultMessage: `{count, plural, one {Remove from Recents} other {Remove # from Recents}}`,
  },
  deleteDrafts: {
    id: `dashboard.menu.deleteDrafts`,
    defaultMessage: `{count, plural, one {Delete Draft} other {Delete # Drafts}}`,
  },
  remove: {
    id: `dashboard.menu.remove`,
    defaultMessage: `Remove`,
  },
  deleteCloudDocument: {
    id: `dashboard.menu.deleteCloudDocument`,
    defaultMessage: `Delete file`,
  },
});
function aZ(arg1) {
  ufr.notify(`dashboard:open`, arg1);
}

function oZ(arg1) {
  aZ({
    kind: oa.Document,
    uri: arg1,
  });
}

function dfr() {
  return platform.isMac
    ? iZ.revealInFinder
    : platform.isElectronWindows
      ? iZ.showInExplorer
      : iZ.showInFileManager;
}

function ffr(arg1) {
  switch (arg1) {
    case aa.FromRecents:
      return iZ.removeFromRecents;
    case aa.Delete:
      return iZ.deleteDrafts;
    default: {
      let value = arg1;
      commandsLogger.error(`Unhandled dashboard removal: ${value}`);
      return iZ.remove;
    }
  }
}

function pfr(arg1, arg2) {
  switch (arg1) {
    case aa.FromRecents:
      return true;
    case aa.Delete:
      return arg2.kind === wi.Managed && arg2.cloud == null;
    default: {
      let value = arg1;
      commandsLogger.error(`Unhandled dashboard removal: ${value}`);
      return false;
    }
  }
}

function mfr(arg1, arg2, arg3, arg4, arg5, arg6) {
  let items = [];
  if (arg1.length === 1) {
    let value3 = arg1[0];
    items.push({
      kind: `action`,
      id: `open`,
      label: iZ.open,
      run: () => oZ(value3.uri),
    });
    arg6 &&
      platform.isElectron &&
      Ni(value3.uri, value3.kind) &&
      items.push({
        kind: `action`,
        id: `turn-into-cloud-file`,
        label: iZ.turnIntoCloudFile,
        disabled: arg6.active.has(value3.uri),
        run: () =>
          arg6.start({
            uri: value3.uri,
            name: value3.name,
          }),
      });
    value3.kind !== wi.Bundled &&
      !platform.isBrowser &&
      value3.cloud == null &&
      items.push({
        kind: `action`,
        id: `reveal`,
        label: dfr(),
        run: () =>
          ufr.notify(`dashboard:reveal`, {
            uri: value3.uri,
          }),
      });
    value3.kind !== wi.Bundled &&
      !platform.isBrowser &&
      value3.cloud?.canEdit !== false &&
      items.push({
        kind: `action`,
        id: `rename`,
        label: iZ.rename,
        run: () => arg4(value3),
      });
    platform.isElectron &&
      items.push({
        kind: `action`,
        id: `copy-reference`,
        label: iZ.copyDocument,
        run: () => {
          PJ({
            kind: ya.Document,
            uri: value3.uri,
          });
        },
      });
  }
  let value = items.length;
  for (let value3 of arg2) {
    let items2 = [];
    for (let value4 of arg1) pfr(value3, value4) && items2.push(value4.uri);
    items2.length > 0 &&
      (items.length === value &&
        value > 0 &&
        items.push({
          kind: `separator`,
          id: `separator-actions`,
        }),
      items.push({
        kind: `action`,
        id: `remove-${value3}`,
        label: ffr(value3),
        labelValues: {
          count: items2.length,
        },
        destructive: value3 === aa.Delete,
        run: () => arg3(items2, value3),
      }));
  }
  let value2 = arg1.length === 1 ? arg1[0] : void 0;
  platform.isElectron &&
    value2?.cloud?.isOwner === true &&
    (items.length === value &&
      value > 0 &&
      items.push({
        kind: `separator`,
        id: `separator-actions`,
      }),
    items.push({
      kind: `action`,
      id: `delete-cloud-document`,
      label: iZ.deleteCloudDocument,
      destructive: true,
      run: () => arg5(value2),
    }));
  return items;
}

var sortLogger = new Logger(`editor:sort`);
var sZ = (function (arg1) {
  arg1[(arg1.Name = 0)] = `Name`;
  arg1[(arg1.LastUsed = 1)] = `LastUsed`;
  arg1[(arg1.Created = 2)] = `Created`;
  return arg1;
})({});
var cZ = (function (arg1) {
  arg1[(arg1.Ascending = 0)] = `Ascending`;
  arg1[(arg1.Descending = 1)] = `Descending`;
  return arg1;
})({});
function gfr(arg1) {
  let { cloud, timestamps } = arg1;
  if (!timestamps) return;
  let { lastOpenedAt, lastEditedAt } = timestamps;
  return cloud ? (lastOpenedAt ?? lastEditedAt) : Math.max(lastOpenedAt ?? lastEditedAt, lastEditedAt);
}

function _fr(arg1, arg2, arg3) {
  let number = 0;
  switch (arg3.field) {
    case 0:
      number = arg1.name.localeCompare(arg2.name);
      break;
    case 2:
      number = (arg1.timestamps?.createdAt ?? 0) - (arg2.timestamps?.createdAt ?? 0);
      break;
    case 1:
      number = (gfr(arg1) ?? 0) - (gfr(arg2) ?? 0);
      break;
    default: {
      let field = arg3.field;
      sortLogger.error(`Unhandled dashboard sort field: ${field}`);
      break;
    }
  }
  return arg3.direction === 1 ? -number : number;
}

var documentItemsLogger = new Logger(`editor:document-items`);
var yfr = `dashboard-layout`;
var bfr = `grid w-full items-center gap-4 [grid-template-columns:minmax(0,1fr)_110px_80px_24px] lg:[grid-template-columns:minmax(0,1fr)_140px_140px_24px]`;
var xfr = `grid gap-5 [grid-template-columns:repeat(auto-fill,minmax(280px,1fr))]`;
var Sfr = defineMessages({
  name: {
    id: `dashboard.table.name`,
    defaultMessage: `Name`,
    description: `Column header for the document name`,
  },
  lastUsed: {
    id: `dashboard.table.lastUsed`,
    defaultMessage: `Last Used`,
    description: `Column header for when the document was last opened or edited`,
  },
  created: {
    id: `dashboard.table.created`,
    defaultMessage: `Created`,
    description: `Column header for when the document was created`,
  },
});
var Cfr = defineMessages({
  grid: {
    id: `dashboard.layout.grid`,
    defaultMessage: `Grid view`,
  },
  list: {
    id: `dashboard.layout.list`,
    defaultMessage: `List view`,
  },
});
function wfr(arg1, arg2) {
  let result = gfr(arg2);
  if (result === void 0) return;
  let result2 = gze(arg1, result, `narrow`);
  return (
    arg2.cloud ? arg2.timestamps?.lastOpenedAt !== void 0 : result !== arg2.timestamps?.lastEditedAt
  )
    ? arg1.formatMessage(
        {
          id: `dashboard.document.opened`,
          defaultMessage: `Opened {time}`,
          description: `When the document was last opened, like 'Opened 5m ago'`,
        },
        {
          time: result2,
        },
      )
    : arg1.formatMessage(
        {
          id: `dashboard.document.edited`,
          defaultMessage: `Edited {time}`,
          description: `When the document was last edited, like 'Edited 5m ago'`,
        },
        {
          time: result2,
        },
      );
}

function Tfr(arg1, arg2) {
  let result = Er(arg2),
    value = result === void 0 ? void 0 : Dr(result);
  if (value !== void 0)
    switch (value.category) {
      case Cr.ComponentKit:
        return arg1.formatMessage(
          {
            id: `dashboard.bundled.componentKit`,
            defaultMessage: `{name} component kit`,
          },
          {
            name: value.title,
          },
        );
      case Cr.DesignSystem:
        return arg1.formatMessage(
          {
            id: `dashboard.bundled.designSystem`,
            defaultMessage: `{name} design system`,
          },
          {
            name: value.title,
          },
        );
    }
}

var lZ = defineMessages({
  cloud: {
    id: `dashboard.badge.cloud`,
    defaultMessage: `Cloud file`,
  },
  cloudDescription: {
    id: `dashboard.badge.cloudDescription`,
    defaultMessage: `Stored in the OpenCanvas cloud, so it opens on any device.`,
  },
  shared: {
    id: `dashboard.badge.shared`,
    defaultMessage: `Shared with me`,
  },
  sharedEditDescription: {
    id: `dashboard.badge.sharedEditDescription`,
    defaultMessage: `Owned by someone else. You can edit it.`,
  },
  sharedViewDescription: {
    id: `dashboard.badge.sharedViewDescription`,
    defaultMessage: `Owned by someone else. You can view it.`,
  },
  draft: {
    id: `dashboard.badge.draft`,
    defaultMessage: `Draft`,
  },
  draftDescription: {
    id: `dashboard.badge.draftDescription`,
    defaultMessage: `Kept on this computer until you save it to a folder.`,
  },
  file: {
    id: `dashboard.badge.file`,
    defaultMessage: `Local file`,
  },
  fileDescription: {
    id: `dashboard.badge.fileDescription`,
    defaultMessage: `Saved in a folder on this computer.`,
  },
  bundled: {
    id: `dashboard.badge.bundled`,
    defaultMessage: `Built in`,
  },
  bundledDescription: {
    id: `dashboard.badge.bundledDescription`,
    defaultMessage: `Comes with OpenCanvas.`,
  },
});
function Efr(arg1) {
  if (arg1.cloud) {
    let options = {
      Icon: CloudIcon,
      tone: 1,
      title: lZ.cloud,
      description: lZ.cloudDescription,
    };
    return arg1.cloud.isOwner
      ? [options]
      : [
          {
            Icon: vXt,
            tone: 0,
            title: lZ.shared,
            description: arg1.cloud.canEdit ? lZ.sharedEditDescription : lZ.sharedViewDescription,
          },
          options,
        ];
  }
  switch (arg1.kind) {
    case wi.Managed:
      return [
        {
          Icon: FilePenIcon,
          tone: 0,
          title: lZ.draft,
          description: lZ.draftDescription,
        },
      ];
    case wi.File:
      return [
        {
          Icon: FileIcon,
          tone: 0,
          title: lZ.file,
          description: lZ.fileDescription,
        },
      ];
    case wi.Bundled:
      return [
        {
          Icon: oYt,
          tone: 0,
          title: lZ.bundled,
          description: lZ.bundledDescription,
        },
      ];
    default: {
      let kind = arg1.kind;
      documentItemsLogger.error(`Unhandled document kind: ${kind}`);
      return [];
    }
  }
}

function DocumentBadge({ badge, size }) {
  let intl = useIntl(),
    id2 = React.useId(),
    result = intl.formatMessage(badge.title),
    result2 = intl.formatMessage(badge.description),
    value = badge.tone === 1;
  return (
    <HintRoot modal={false}>
      <HintTrigger
        openOnHover
        delay={300}
        aria-label={result}
        aria-describedby={id2}
        className={classNames(
          `flex shrink-0 items-center justify-center rounded-lg outline-none focus-visible:focus-ring`,
          size === 0
            ? classNames(
                `size-7`,
                value
                  ? `bg-light-blue/25 text-blue-600 dark:text-light-blue`
                  : `bg-foreground/10 text-foreground`,
              )
            : classNames(
                `size-4 rounded-sm`,
                value ? `text-blue-600 dark:text-light-blue` : `text-muted-foreground/70`,
              ),
        )}
      >
        <badge.Icon className={size === 0 ? `size-3.5` : `size-3`} />
        <span id={id2} className="sr-only">
          {result2}
        </span>
      </HintTrigger>
      <HintContent
        side="top"
        sideOffset={6}
        collisionPadding={8}
        initialFocus={false}
        className="max-w-[232px] gap-[3px] rounded-lg border-input px-2.5 py-2 text-xs"
      >
        <span className="font-semibold">{result}</span>
        <span className="text-[11px] leading-[1.45] text-muted-foreground">{result2}</span>
      </HintContent>
    </HintRoot>
  );
}

function DocumentIcon({ item, size }) {
  let result = Efr(item);
  return (
    <span
      className={classNames(
        `flex shrink-0 items-center self-center`,
        size === 0 ? `gap-1.5` : `-ml-1 gap-1`,
      )}
    >
      {result.map((item2, index) => (
        <span
          className={classNames(`flex`, size === 1 && index > 0 && `hidden lg:flex`)}
          key={item2.title.id}
        >
          <DocumentBadge badge={item2} size={size} />
        </span>
      ))}
    </span>
  );
}

function kfr(arg1) {
  if (arg1 instanceof Element) return arg1.closest(`[data-document-menu]`) ?? void 0;
}

var Afr = PHt();
function DocumentMenu({ isSelected, className }) {
  let intl = useIntl();
  return (
    <MenuTrigger
      handle={Afr}
      aria-label={intl.formatMessage({
        id: `dashboard.document.moreActions`,
        defaultMessage: `More actions`,
      })}
      data-document-menu=""
      className={classNames(
        `flex size-6 shrink-0 self-center items-center justify-center rounded-md bg-foreground/5 text-foreground opacity-0 hover:bg-foreground/15 group-hover:opacity-100 data-[popup-open]:opacity-100`,
        isSelected && `opacity-100`,
        className,
      )}
    >
      <EllipsisIcon className="size-3.5" />
    </MenuTrigger>
  );
}

function DocumentPreview({ preview, children }) {
  switch (preview.kind) {
    case ia.None:
      return children;
    case ia.Snapshot:
      return (
        <img
          src={preview.url}
          loading="lazy"
          alt=""
          className="pointer-events-none max-h-full max-w-full select-none object-center"
        />
      );
    case ia.Artwork:
      return (
        <img
          src={`${XO()}images/${preview.imageName}.png`}
          loading="lazy"
          alt=""
          className="pointer-events-none size-full select-none object-cover object-center"
        />
      );
    default: {
      let value = preview;
      documentItemsLogger.error(`Unhandled dashboard preview: ${value}`);
      return children;
    }
  }
}

var Nfr = [
  {
    label: Sfr.name,
    field: sZ.Name,
  },
  {
    label: Sfr.lastUsed,
    field: sZ.LastUsed,
  },
  {
    label: Sfr.created,
    field: sZ.Created,
  },
];
function DocumentListHeader({ sort, onSort }) {
  let intl = useIntl();
  return (
    <div
      className={classNames(
        bfr,
        `border-b border-border px-3 pb-2 text-[10px] font-semibold uppercase tracking-wide text-muted-foreground/70`,
      )}
    >
      {Nfr.map((item) => (
        <button
          type="button"
          onClick={() => onSort(item.field)}
          className={classNames(
            `flex items-center gap-1 text-left uppercase`,
            sort.field === item.field ? `text-foreground` : `text-muted-foreground/70`,
          )}
          key={item.field}
        >
          {intl.formatMessage(item.label)}
          {sort.field === item.field &&
            (sort.direction === cZ.Ascending ? (
              <ChevronUpIcon className="size-3" />
            ) : (
              <ChevronDownIcon className="size-3" />
            ))}
        </button>
      ))}
    </div>
  );
}

var DocumentListRow = (0, React.memo)(function ({ item, isSelected }) {
  let intl = useIntl();
  return (
    <div
      data-document-uri={item.uri}
      className={classNames(
        bfr,
        `no-drag group border-b border-border px-3 py-2.5 text-left text-[13px] outline-none`,
        isSelected && `bg-blue-500/15 dark:bg-blue-400/15`,
      )}
    >
      <span className="flex min-w-0 items-center gap-3">
        <span className="flex h-11 w-16 shrink-0 items-center justify-center overflow-hidden rounded bg-muted/70">
          <DocumentPreview preview={item.preview}>
            <FileIcon className="size-3.5 text-muted-foreground/50" />
          </DocumentPreview>
        </span>
        <span className="min-w-0 flex-1 truncate">
          {item.folderName != null && (
            <span className="text-muted-foreground/70">
              {item.folderName}
              {` /`}
              {` `}
            </span>
          )}
          <span className="font-medium">{item.name}</span>
        </span>
        <DocumentIcon item={item} size={1} />
      </span>
      <span className="truncate text-[12px] text-muted-foreground/70">{wfr(intl, item) ?? `—`}</span>
      <span className="truncate text-[12px] text-muted-foreground/70">
        {item.timestamps ? intl.formatDate(item.timestamps.createdAt) : `—`}
      </span>
      <DocumentMenu isSelected={isSelected} />
    </div>
  );
});
var DocumentCard = (0, React.memo)(function ({ item, isSelected }) {
  let intl = useIntl(),
    value = item.description ?? Tfr(intl, item.uri);
  value == null && item.timestamps && (value = wfr(intl, item));
  return (
    <div
      data-document-uri={item.uri}
      className={classNames(
        `no-drag group flex w-full flex-col overflow-hidden rounded-xl border bg-background text-left outline-none`,
        isSelected
          ? `border-blue-500 ring-1 ring-blue-500 dark:border-blue-400 dark:ring-blue-400`
          : `border-border dark:border-input/50`,
      )}
    >
      <div
        className={classNames(
          `relative flex aspect-[16/10] w-full items-center justify-center overflow-hidden bg-canvas-bg`,
          item.preview.kind === ia.Snapshot && `p-4`,
        )}
      >
        <DocumentPreview preview={item.preview}>
          <svg
            width="36"
            height="46"
            viewBox="0 0 36 46"
            className="h-[46px] w-[36px] text-[#D0D0D0] dark:text-[#404040] pointer-events-none select-none"
            fill="none"
            aria-hidden="true"
          >
            <path
              d="M35.1494 0.383791L35.1494 26.8516L35.0449 26.9629L18.0674 45.0303L17.7881 45.3271L17.5088 45.0303L0.486327 26.9629L0.381835 26.8525L0.381836 0.383789L35.1494 0.383791Z"
              stroke="currentColor"
              strokeWidth="1"
            />
          </svg>
        </DocumentPreview>
        <DocumentMenu
          isSelected={isSelected}
          className="absolute right-2 top-2 size-7 rounded-lg border border-input bg-popover text-muted-foreground shadow-sm hover:bg-accent hover:text-foreground"
        />
      </div>
      <div className="flex items-top gap-3 border-t border-border dark:border-input/30 bg-background dark:bg-island/25 p-3 h-[60px]">
        <div className="min-w-0 flex-1">
          <div className="flex items-center text-[12px] leading-snug">
            <span className="min-w-0 truncate">
              {item.folderName != null && (
                <span className="font-normal text-muted-foreground/70">
                  {item.folderName}
                  {` /`}
                  {` `}
                </span>
              )}
              <span className="font-semibold">{item.name}</span>
            </span>
          </div>
          {value != null && (
            <div className="mt-1 truncate text-[11px] leading-snug text-muted-foreground/70">
              {value}
            </div>
          )}
        </div>
        <DocumentIcon item={item} size={0} />
      </div>
    </div>
  );
});
var Lfr = [
  {
    kind: 0,
    label: Cfr.grid,
    storedValue: `grid`,
    Icon: LayoutGridIcon,
    sortable: false,
  },
  {
    kind: 1,
    label: Cfr.list,
    storedValue: `list`,
    Icon: aqt,
    sortable: true,
  },
];
function DocumentGrid({ layout, documents, selection, scrollParent }) {
  switch (layout.kind) {
    case 0:
      return (
        <VirtualGrid
          customScrollParent={scrollParent}
          totalCount={documents.length}
          computeItemKey={(arg1) => documents[arg1].uri}
          listClassName={xfr}
          itemContent={(arg1) => {
            let value = documents[arg1];
            return <DocumentCard item={value} isSelected={selection.uris.has(value.uri)} />;
          }}
        />
      );
    case 1:
      return (
        <VirtualList
          customScrollParent={scrollParent}
          totalCount={documents.length}
          computeItemKey={(arg1) => documents[arg1].uri}
          itemContent={(arg1) => {
            let value = documents[arg1];
            return <DocumentListRow item={value} isSelected={selection.uris.has(value.uri)} />;
          }}
        />
      );
    default: {
      let kind = layout.kind;
      documentItemsLogger.error(`Unhandled dashboard layout: ${kind}`);
      return null;
    }
  }
}

function zfr() {
  let item = localStorage.getItem(yfr);
  for (let value of Lfr) if (value.storedValue === item) return value;
  return Lfr[0];
}

function LayoutSwitcher({ layout, onChange }) {
  let intl = useIntl();
  return (
    <div className="flex items-center gap-0.5 rounded-lg bg-foreground/5 p-0.5">
      {Lfr.map((item) => (
        <button
          type="button"
          aria-label={intl.formatMessage(item.label)}
          onClick={() => onChange(item)}
          className={classNames(
            `flex size-6 items-center justify-center rounded-md`,
            item === layout ? `bg-background text-foreground shadow-sm` : `text-muted-foreground`,
          )}
          key={item.storedValue}
        >
          <item.Icon className="size-3.5" />
        </button>
      ))}
    </div>
  );
}

function Vfr(arg1) {
  localStorage.setItem(yfr, arg1.storedValue);
}

export {
  Afr,
  DocumentGrid,
  DocumentListHeader,
  LayoutSwitcher,
  Vfr,
  _fr,
  aZ,
  cZ,
  cfr,
  kfr,
  mfr,
  nZ,
  oZ,
  rZ,
  sZ,
  zfr,
};
