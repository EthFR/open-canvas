import {
  ArrowLeftIcon,
  ChevronDownIcon,
  ChevronRightIcon,
  DialogDescriptionSlot,
  FilePlusIcon,
  FileTextIcon,
  FolderIcon,
  FolderOpenIcon,
  FolderPlusIcon,
  IpcSingleton,
  ModalContent,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  PencilIcon,
  React,
  RotateCwIcon,
  TrashIcon,
  classNames,
} from "../runtime.js";

function joinPath(dir, name) {
  return dir ? `${dir}/${name}` : name;
}

function baseName(value) {
  let index = value.lastIndexOf(`/`);
  return index < 0 ? value : value.slice(index + 1);
}

function parentPath(value) {
  let index = value.lastIndexOf(`/`);
  return index < 0 ? `` : value.slice(0, index);
}

function isSameOrInside(path, folderPath) {
  return path === folderPath || path.startsWith(`${folderPath}/`);
}

function remapPath(path, from, to) {
  if (path === from) return to;
  if (path.startsWith(`${from}/`)) return `${to}${path.slice(from.length)}`;
  return path;
}

function FilesPanel() {
  let iPC = IpcSingleton.getIPC(),
    [folder, setFolder] = React.useState(null),
    [folderName, setFolderName] = React.useState(``),
    [tree, setTree] = React.useState({}),
    [expanded, setExpanded] = React.useState(() => new Set()),
    [error, setError] = React.useState(``),
    [openFile, setOpenFile] = React.useState(null),
    [loadingFile, setLoadingFile] = React.useState(false),
    [dialog, setDialog] = React.useState(null),
    [dialogName, setDialogName] = React.useState(``),
    [dialogError, setDialogError] = React.useState(``),
    [saving, setSaving] = React.useState(false),
    [menuPath, setMenuPath] = React.useState(null);

  let loadDir = React.useCallback(
    async (dir) => {
      try {
        let result = await iPC.request(`files-panel-list`, { path: dir });
        if (dir === ``) {
          setFolder(result.folder);
          setFolderName(result.name);
        }
        setTree((prev) => ({ ...prev, [dir]: result.entries }));
      } catch (e) {
        setError(String(e?.message ?? e));
      }
    },
    [iPC],
  );

  let refresh = React.useCallback(
    async (keepExpanded) => {
      try {
        let result = await iPC.request(`files-panel-list`, { path: `` });
        setFolder(result.folder);
        setFolderName(result.name);
        let next = { "": result.entries };
        if (keepExpanded) {
          for (let dir of expanded) {
            try {
              let child = await iPC.request(`files-panel-list`, { path: dir });
              next[dir] = child.entries;
            } catch {
              // The folder may be gone after a rename or delete.
            }
          }
        }
        setTree(next);
        keepExpanded || setExpanded(new Set());
      } catch (e) {
        setError(String(e?.message ?? e));
      }
    },
    [iPC, expanded],
  );

  React.useEffect(() => {
    refresh(true);
  }, []);

  React.useEffect(() => {
    let handleWorkspace = () => {
      setTree({});
      setExpanded(new Set());
      setOpenFile(null);
      iPC
        .request(`files-panel-list`, { path: `` })
        .then((result) => {
          setFolder(result.folder);
          setFolderName(result.name);
          setTree({ "": result.entries });
        })
        .catch((e) => setError(String(e?.message ?? e)));
    };
    iPC.on(`agent-workspace-changed`, handleWorkspace);
    return () => {
      iPC.off(`agent-workspace-changed`, handleWorkspace);
    };
  }, [iPC]);

  React.useEffect(() => {
    let dismiss = () => setMenuPath(null);
    window.addEventListener(`click`, dismiss);
    return () => window.removeEventListener(`click`, dismiss);
  }, []);

  let toggleDir = async (dir) => {
    if (expanded.has(dir)) {
      let next = new Set(expanded);
      next.delete(dir);
      setExpanded(next);
      return;
    }
    let next = new Set(expanded);
    next.add(dir);
    setExpanded(next);
    if (tree[dir] == null) await loadDir(dir);
  };

  let openPath = async (path) => {
    setError(``);
    setLoadingFile(true);
    try {
      let content = await iPC.request(`files-panel-read`, { path });
      setOpenFile({ path, content, saved: content });
    } catch (e) {
      setError(String(e?.message ?? e));
    } finally {
      setLoadingFile(false);
    }
  };

  let saveFile = React.useCallback(async () => {
    if (!openFile || openFile.content === openFile.saved) return;
    setSaving(true);
    setError(``);
    try {
      await iPC.request(`files-panel-write`, { path: openFile.path, content: openFile.content });
      setOpenFile((prev) => (prev ? { ...prev, saved: prev.content } : prev));
    } catch (e) {
      setError(String(e?.message ?? e));
    } finally {
      setSaving(false);
    }
  }, [iPC, openFile]);

  let openDialog = (next) => {
    setDialog(next);
    setDialogName(next.name ?? ``);
    setDialogError(``);
  };

  let submitDialog = async () => {
    if (!dialog) return;
    let name = dialogName.trim();
    if (!name) {
      setDialogError(`Enter a name.`);
      return;
    }
    try {
      if (dialog.kind === `new-file` || dialog.kind === `new-folder`) {
        await iPC.request(`files-panel-create`, {
          dir: dialog.dir,
          name,
          kind: dialog.kind === `new-folder` ? `folder` : `file`,
        });
        setDialog(null);
        await refresh(true);
        if (dialog.dir && !expanded.has(dialog.dir)) {
          let next = new Set(expanded);
          next.add(dialog.dir);
          setExpanded(next);
          await loadDir(dialog.dir);
        }
        if (dialog.kind === `new-file`) await openPath(joinPath(dialog.dir, name));
      } else if (dialog.kind === `rename`) {
        await iPC.request(`files-panel-rename`, { path: dialog.path, name });
        let renamed = joinPath(parentPath(dialog.path), name);
        setOpenFile((prev) => (prev ? { ...prev, path: remapPath(prev.path, dialog.path, renamed) } : prev));
        setDialog(null);
        await refresh(true);
      }
    } catch (e) {
      setDialogError(String(e?.message ?? e));
    }
  };

  let deletePath = async (path) => {
    try {
      await iPC.request(`files-panel-delete`, { path });
      setOpenFile((prev) => (prev && isSameOrInside(prev.path, path) ? null : prev));
      setMenuPath(null);
      await refresh(true);
    } catch (e) {
      setError(String(e?.message ?? e));
    }
  };

  let renderEntries = (dir, depth) => {
    let entries = tree[dir];
    if (!entries) return null;
    if (entries.length === 0) {
      return (
        <div
          className="px-2 py-1 text-[11px] text-muted-foreground"
          style={{ paddingLeft: 10 + depth * 14 }}
        >
          Empty folder
        </div>
      );
    }
    return entries.map((entry) => {
      let isOpen = expanded.has(entry.path),
        isActive = openFile?.path === entry.path;
      return (
        <React.Fragment key={entry.path}>
          <div
            className={classNames(
              `group flex items-center gap-1 rounded-md pr-1 text-[12px] cursor-pointer`,
              isActive
                ? `bg-blue-500/18 text-foreground`
                : `hover:bg-foreground/6 text-foreground/85`,
            )}
            style={{ paddingLeft: 4 + depth * 12 }}
            onClick={() => (entry.isDirectory ? toggleDir(entry.path) : openPath(entry.path))}
          >
            <span className="flex h-5 w-4 flex-shrink-0 items-center justify-center text-muted-foreground">
              {entry.isDirectory &&
                (isOpen ? (
                  <ChevronDownIcon className="size-3" />
                ) : (
                  <ChevronRightIcon className="size-3" />
                ))}
            </span>
            {entry.isDirectory ? (
              isOpen ? (
                <FolderOpenIcon className="size-3.5 flex-shrink-0 text-amber-500" />
              ) : (
                <FolderIcon className="size-3.5 flex-shrink-0 text-amber-500" />
              )
            ) : (
              <FileTextIcon className="size-3.5 flex-shrink-0 text-muted-foreground" />
            )}
            <span className="min-w-0 flex-1 truncate py-1">{entry.name}</span>
            <button
              type="button"
              className="hidden h-5 w-5 flex-shrink-0 items-center justify-center rounded text-muted-foreground hover:bg-foreground/10 hover:text-foreground group-hover:flex"
              aria-label="More actions"
              onClick={(event) => {
                event.stopPropagation();
                setMenuPath(menuPath === entry.path ? null : entry.path);
              }}
            >
              <PencilIcon className="size-3" />
            </button>
          </div>
          {menuPath === entry.path && (
            <div
              className="relative z-20"
              style={{ marginLeft: 12 + depth * 12 }}
              onClick={(event) => event.stopPropagation()}
            >
              <div className="absolute left-0 top-0 w-40 rounded-md border border-border bg-popover p-1 text-[12px] text-popover-foreground shadow-md">
                {entry.isDirectory && (
                  <React.Fragment>
                    <button
                      type="button"
                      className="flex w-full items-center gap-2 rounded px-2 py-1 text-left hover:bg-control"
                      onClick={() => {
                        setMenuPath(null);
                        openDialog({ kind: `new-file`, dir: entry.path });
                      }}
                    >
                      <FilePlusIcon className="size-3" /> New file here
                    </button>
                    <button
                      type="button"
                      className="flex w-full items-center gap-2 rounded px-2 py-1 text-left hover:bg-control"
                      onClick={() => {
                        setMenuPath(null);
                        openDialog({ kind: `new-folder`, dir: entry.path });
                      }}
                    >
                      <FolderPlusIcon className="size-3" /> New folder here
                    </button>
                  </React.Fragment>
                )}
                <button
                  type="button"
                  className="flex w-full items-center gap-2 rounded px-2 py-1 text-left hover:bg-control"
                  onClick={() => {
                    setMenuPath(null);
                    iPC.notify(`files-panel-reveal`, { path: entry.path });
                  }}
                >
                  <FolderOpenIcon className="size-3" /> Show in folder
                </button>
                <button
                  type="button"
                  className="flex w-full items-center gap-2 rounded px-2 py-1 text-left hover:bg-control"
                  onClick={() => {
                    setMenuPath(null);
                    openDialog({ kind: `rename`, path: entry.path, name: entry.name });
                  }}
                >
                  <PencilIcon className="size-3" /> Rename
                </button>
                <button
                  type="button"
                  className="flex w-full items-center gap-2 rounded px-2 py-1 text-left text-red-600 hover:bg-control dark:text-red-400"
                  onClick={() => deletePath(entry.path)}
                >
                  <TrashIcon className="size-3" /> Delete
                </button>
              </div>
            </div>
          )}
          {entry.isDirectory && isOpen && renderEntries(entry.path, depth + 1)}
        </React.Fragment>
      );
    });
  };

  let chooseWorkspace = () => {
    // WorkspaceFolderChangeKind.Choose = 2
    iPC.notify(`change-workspace-folder`, { kind: 2 });
  };

  let dirty = openFile != null && openFile.content !== openFile.saved;

  return (
    <div className="flex min-h-0 flex-1 flex-col">
      <div className="flex items-center gap-1 border-b border-zinc-200 px-3 py-2 dark:border-zinc-700/50">
        {openFile ? (
          <button
            type="button"
            className="flex h-6 w-6 flex-shrink-0 items-center justify-center rounded text-muted-foreground hover:bg-foreground/10 hover:text-foreground"
            aria-label="Back to files"
            onClick={() => setOpenFile(null)}
          >
            <ArrowLeftIcon className="size-3.5" />
          </button>
        ) : (
          <FolderIcon className="size-3.5 flex-shrink-0 text-amber-500" />
        )}
        <span className="min-w-0 flex-1 truncate text-[12px] font-medium" title={openFile ? openFile.path : folder ?? ``}>
          {openFile ? baseName(openFile.path) : folderName || `Files`}
        </span>
        {!openFile && !folder && (
          <button
            type="button"
            className="flex h-6 items-center gap-1 rounded-md bg-blue-500 px-2 text-[11px] font-medium text-white hover:bg-blue-600"
            title="Set the workspace folder for agents and files"
            onClick={chooseWorkspace}
          >
            <FolderPlusIcon className="size-3" />
            Set workspace
          </button>
        )}
        {openFile ? (
          <button
            type="button"
            disabled={!dirty || saving}
            className={classNames(
              `rounded-md px-2 py-0.5 text-[11px] font-medium transition-colors`,
              dirty
                ? `bg-blue-500 text-white hover:bg-blue-600`
                : `border border-border text-muted-foreground`,
            )}
            onClick={saveFile}
          >
            {saving ? `Saving…` : dirty ? `Save` : `Saved`}
          </button>
        ) : (
          <React.Fragment>
            <button
              type="button"
              disabled={!folder}
              className="flex h-6 w-6 items-center justify-center rounded text-muted-foreground hover:bg-foreground/10 hover:text-foreground disabled:opacity-40"
              aria-label="New file"
              title="New file"
              onClick={() => openDialog({ kind: `new-file`, dir: `` })}
            >
              <FilePlusIcon className="size-3.5" />
            </button>
            <button
              type="button"
              disabled={!folder}
              className="flex h-6 w-6 items-center justify-center rounded text-muted-foreground hover:bg-foreground/10 hover:text-foreground disabled:opacity-40"
              aria-label="New folder"
              title="New folder"
              onClick={() => openDialog({ kind: `new-folder`, dir: `` })}
            >
              <FolderPlusIcon className="size-3.5" />
            </button>
            <button
              type="button"
              className="flex h-6 w-6 items-center justify-center rounded text-muted-foreground hover:bg-foreground/10 hover:text-foreground"
              aria-label="Refresh files"
              title="Refresh"
              onClick={() => refresh(true)}
            >
              <RotateCwIcon className="size-3.5" />
            </button>
          </React.Fragment>
        )}
      </div>
      {error && (
        <div
          className="mx-2 mt-2 flex items-start gap-2 rounded-md border border-red-300 bg-red-50 px-2 py-1.5 text-[11px] text-red-700 dark:border-red-800 dark:bg-red-950/40 dark:text-red-300"
          onClick={() => setError(``)}
        >
          <span className="min-w-0 flex-1 break-words">{error}</span>
          <span className="flex-shrink-0 opacity-60">✕</span>
        </div>
      )}
      {openFile ? (
        <div className="flex min-h-0 flex-1 flex-col">
          <div className="truncate px-3 py-1 text-[10px] text-muted-foreground">{openFile.path}</div>
          <textarea
            className="min-h-0 flex-1 resize-none bg-transparent px-3 py-1 font-mono text-[11px] leading-[1.5] outline-none"
            spellCheck={false}
            wrap="off"
            value={openFile.content}
            onChange={(event) =>
              setOpenFile((prev) => (prev ? { ...prev, content: event.target.value } : prev))
            }
            onKeyDown={(event) => {
              if ((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === `s`) {
                event.preventDefault();
                saveFile();
              }
            }}
          />
        </div>
      ) : loadingFile ? (
        <div className="p-3 text-[12px] text-muted-foreground">Loading…</div>
      ) : folder ? (
        <div className="min-h-0 flex-1 overflow-y-auto px-1 py-1" onClick={() => setMenuPath(null)}>
          <div className="truncate px-2 pb-1 text-[10px] text-muted-foreground" title={folder}>
            {folder}
          </div>
          {renderEntries(``, 0)}
        </div>
      ) : (
        <div className="flex flex-col items-start gap-3 p-3 text-[12px] leading-relaxed text-muted-foreground">
          <span>
            This tab has no workspace folder. Open a file on disk or pick a workspace folder to see
            its files here.
          </span>
          <button
            type="button"
            className="flex h-7 items-center gap-1.5 rounded-md bg-blue-500 px-3 text-[12px] font-medium text-white hover:bg-blue-600"
            onClick={chooseWorkspace}
          >
            <FolderPlusIcon className="size-3.5" />
            Set workspace
          </button>
        </div>
      )}
      <DialogDescriptionSlot
        open={dialog != null}
        onOpenChange={(value) => {
          if (!value) setDialog(null);
        }}
      >
        {dialog && (
          <ModalContent className="!max-w-[min(380px,calc(100vw-16px))] gap-3 p-4">
            <ModalHeader className="text-left">
              <ModalTitle className="text-base">
                {dialog.kind === `rename`
                  ? `Rename “${baseName(dialog.path)}”`
                  : dialog.kind === `new-folder`
                    ? `New folder`
                    : `New file`}
              </ModalTitle>
            </ModalHeader>
            <input
              autoFocus
              value={dialogName}
              placeholder={dialog.kind === `new-folder` ? `Folder name` : `File name, e.g. index.html`}
              className="h-8 w-full rounded-md border border-input bg-transparent px-2 text-[13px] outline-none focus-visible:border-ring focus-visible:ring-[3px] focus-visible:ring-ring/50"
              onChange={(event) => {
                setDialogName(event.target.value);
                setDialogError(``);
              }}
              onKeyDown={(event) => {
                if (event.key === `Enter`) {
                  event.preventDefault();
                  submitDialog();
                }
              }}
            />
            {dialogError && <div className="text-[11px] text-red-600 dark:text-red-400">{dialogError}</div>}
            <ModalFooter className="flex-row justify-end gap-2">
              <button
                type="button"
                className="h-8 rounded-md border border-border px-3 text-[12px] hover:bg-control"
                onClick={() => setDialog(null)}
              >
                Cancel
              </button>
              <button
                type="button"
                className="h-8 rounded-md bg-blue-500 px-3 text-[12px] font-medium text-white hover:bg-blue-600"
                onClick={submitDialog}
              >
                {dialog.kind === `rename` ? `Rename` : `Create`}
              </button>
            </ModalFooter>
          </ModalContent>
        )}
      </DialogDescriptionSlot>
    </div>
  );
}

export { FilesPanel };
