import {
  ContextMenu,
  Fi,
  FormattedMessage,
  Ign,
  IpcSingleton,
  Logger,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  PlusIcon,
  React,
  Tooltip,
  TriangleAlertIcon,
  XIcon,
  XO,
  _x,
  defineMessages,
  useIntl,
  useModal,
  useSceneManager,
  wL,
  zi,
} from "../runtime.js";

var librariesLogger = new Logger(`editor:libraries`);
var kir = [
  {
    id: `shadcn`,
    name: `Shadcn UI`,
  },
  {
    id: `lunaris`,
    name: `Lunaris`,
  },
  {
    id: `halo`,
    name: `Halo`,
  },
  {
    id: `nitro`,
    name: `Nitro`,
  },
];
var Air = [];
function CreateLibraryDialog({ fileName, onApprove }) {
  let { closeModal } = useModal();
  return (
    <ModalContent className="!animate-none !duration-0">
      <ModalHeader>
        <ModalTitle className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.turnIntoDialog.title"
            defaultMessage="Turn {fileName} into a library?"
            values={{
              fileName,
            }}
          />
        </ModalTitle>
        <ModalDescription className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.turnIntoDialog.description"
            defaultMessage="You can’t undo this action. Components and variables in this file will become available to add to other files."
          />
        </ModalDescription>
      </ModalHeader>
      <ModalFooter className="flex-row justify-between">
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-muted hover:bg-muted/80"
          onClick={closeModal}
        >
          <FormattedMessage id="libraries.dialog.cancel" defaultMessage="Cancel" />
        </button>
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-primary text-primary-foreground hover:bg-primary/90"
          onClick={() => {
            closeModal();
            onApprove();
          }}
        >
          <FormattedMessage id="libraries.turnIntoDialog.confirm" defaultMessage="Turn into a library" />
        </button>
      </ModalFooter>
    </ModalContent>
  );
}

function FixLibraryDialog({ fileName, onApprove }) {
  let { closeModal } = useModal();
  return (
    <ModalContent className="!animate-none !duration-0">
      <ModalHeader>
        <ModalTitle className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.fixBrokenDialog.title"
            defaultMessage="Locate the missing library?"
          />
        </ModalTitle>
        <ModalDescription className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.fixBrokenDialog.description"
            defaultMessage="The library {fileName} is missing. You can try repairing it by locating it in the file system."
            values={{
              fileName,
            }}
          />
        </ModalDescription>
      </ModalHeader>
      <ModalFooter className="flex-row justify-between">
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-muted hover:bg-muted/80"
          onClick={closeModal}
        >
          <FormattedMessage id="libraries.dialog.cancel" defaultMessage="Cancel" />
        </button>
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-primary text-primary-foreground hover:bg-primary/90"
          onClick={() => {
            closeModal();
            onApprove();
          }}
        >
          <FormattedMessage
            id="libraries.fixBrokenDialog.confirm"
            defaultMessage="Locate {fileName}"
            values={{
              fileName,
            }}
          />
        </button>
      </ModalFooter>
    </ModalContent>
  );
}

function RemoveLibraryDialog({ fileName, onApprove }) {
  let { closeModal } = useModal();
  return (
    <ModalContent className="!animate-none !duration-0">
      <ModalHeader>
        <ModalTitle className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.removeDialog.title"
            defaultMessage="Remove imported library?"
          />
        </ModalTitle>
        <ModalDescription className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.removeDialog.description"
            defaultMessage="Removing {fileName} will make any components and variables from this library unavailable. Are you sure?"
            values={{
              fileName,
            }}
          />
        </ModalDescription>
      </ModalHeader>
      <ModalFooter className="flex-row justify-between">
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-muted hover:bg-muted/80"
          onClick={closeModal}
        >
          <FormattedMessage id="libraries.dialog.cancel" defaultMessage="Cancel" />
        </button>
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-primary text-primary-foreground hover:bg-primary/90"
          onClick={() => {
            closeModal();
            onApprove();
          }}
        >
          <FormattedMessage
            id="libraries.removeDialog.confirm"
            defaultMessage="Remove {fileName}"
            values={{
              fileName,
            }}
          />
        </button>
      </ModalFooter>
    </ModalContent>
  );
}

function ImportLibraryDialog({ libraryURI, onApprove, onReject }) {
  let { closeModal } = useModal(),
    result = Rir(libraryURI);
  return (
    <ModalContent className="!animate-none !duration-0">
      <ModalHeader>
        <ModalTitle className="text-[13px] text-left">
          <FormattedMessage
            id="libraries.confirmImportDialog.title"
            defaultMessage="Import {libraryName}?"
            values={{
              libraryName: result,
            }}
          />
        </ModalTitle>
        <ModalDescription className="text-[13px] text-left">
          <p>
            <FormattedMessage
              id="libraries.confirmImportDialog.pasting"
              defaultMessage="You’re pasting reusable components from an OpenCanvas library: {libraryName}."
              values={{
                libraryName: result,
              }}
            />
          </p>
          <p>
            <FormattedMessage
              id="libraries.confirmImportDialog.description"
              defaultMessage="Would you like to import this library into the current document? This will preserve the pasted objects as instances of the library’s reusable components."
            />
          </p>
        </ModalDescription>
      </ModalHeader>
      <ModalFooter className="flex-row justify-between">
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-muted hover:bg-muted/80"
          onClick={() => {
            closeModal();
            onReject();
          }}
        >
          <FormattedMessage
            id="libraries.confirmImportDialog.reject"
            defaultMessage="No, paste verbatim copies"
          />
        </button>
        <button
          type="button"
          className="text-[13px] px-3 py-1.5 rounded bg-primary text-primary-foreground hover:bg-primary/90"
          onClick={() => {
            closeModal();
            onApprove();
          }}
        >
          <FormattedMessage
            id="libraries.confirmImportDialog.confirm"
            defaultMessage="Yes, import {libraryName}"
            values={{
              libraryName: result,
            }}
          />
        </button>
      </ModalFooter>
    </ModalContent>
  );
}

var Fir = defineMessages({
  reload: {
    id: `libraries.menu.reload`,
    defaultMessage: `Reload`,
  },
  remove: {
    id: `libraries.menu.remove`,
    defaultMessage: `Remove`,
  },
});
function LibrariesPanel() {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    sceneManager = useSceneManager(),
    result = XO(),
    [state, setState] = React.useState(() => Lir(sceneManager.documentManager)),
    [state2, setState2] = React.useState(Air),
    [state3, setState3] = React.useState(),
    value = sceneManager.documentManager.document.uri && zi(sceneManager.documentManager.document.uri),
    value2 = value?.toLowerCase().endsWith(`.lib.pen`) ?? false;
  React.useEffect(() => {
    let handleAction2 = () => setState(Lir(sceneManager.documentManager));
    sceneManager.documentManager.addListener(handleAction2);
    return () => {
      sceneManager.documentManager.removeListener(handleAction2);
    };
  }, [sceneManager]);
  React.useEffect(() => {
    (async () => {
      try {
        let result2 = (await iPC.request(`find-libraries`)).sort().map((item) => Fi.from(item));
        Air = result2;
        setState2(result2);
      } catch (error) {
        librariesLogger.error(`Failed to find libraries`, error);
      }
    })();
  }, [iPC]);
  let memo = React.useMemo(() => new Set(state.map((item) => item.document.uri.toString())), [state]),
    handleAction = (arg1) => {
      wL.emit(
        `openModal`,
        <RemoveLibraryDialog
          fileName={zir(arg1)}
          onApprove={async () => {
            let result2 = sceneManager.scenegraph.beginUpdate();
            result2 &&
              (sceneManager.fileManager.removeImport(result2, arg1),
              sceneManager.scenegraph.commitBlock(result2, {
                undo: true,
              }));
          }}
        />,
      );
    },
    value3 = state3
      ? [
          {
            kind: `action`,
            id: `reload`,
            label: Fir.reload,
            run: () => Ign(sceneManager, state3),
          },
          {
            kind: `separator`,
            id: `separator-remove`,
          },
          {
            kind: `action`,
            id: `remove`,
            label: Fir.remove,
            destructive: true,
            run: () => handleAction(state3),
          },
        ]
      : [],
    handleContextMenuCapture = (arg1) => {
      let value4 =
          arg1.target instanceof Element
            ? arg1.target.closest(`[data-library-id]`)?.dataset.libraryId
            : void 0,
        value5 = value4 === void 0 ? void 0 : sceneManager.documentManager.documents.get(value4);
      value5 || arg1.stopPropagation();
      setState3(value5);
    },
    callback = React.useCallback(
      async (arg1) => {
        if (sceneManager.documentManager.getDocumentByURI(arg1)) {
          _x.error(
            intl.formatMessage({
              id: `libraries.toast.alreadyImported`,
              defaultMessage: `Already imported`,
            }),
            {
              description: intl.formatMessage({
                id: `libraries.toast.alreadyImportedDescription`,
                defaultMessage: `The selected library is already imported!`,
              }),
            },
          );
          return;
        }
        let result2 = sceneManager.scenegraph.beginUpdate();
        if (result2)
          try {
            await sceneManager.fileManager.loadFile(result2, arg1);
            sceneManager.scenegraph.commitBlock(result2, {
              undo: true,
            });
          } catch {
            sceneManager.scenegraph.rollbackBlock(result2);
          }
      },
      [intl, sceneManager],
    ),
    callback2 = React.useCallback(async () => {
      if (sceneManager.scenegraph.isReadonly) {
        sceneManager.scenegraph.emit(`rejectedUpdates`);
        return;
      }
      let value4 = await iPC.request(
        `browse-libraries`,
        {
          multiple: false,
        },
        -1,
      );
      if (value4 === void 0) return;
      let result2 = Fi.from(value4[0]);
      result2.decodedPath.toLowerCase().endsWith(`.lib.pen`)
        ? callback(result2)
        : _x.error(
            intl.formatMessage({
              id: `libraries.toast.notLibrary`,
              defaultMessage: `Not a library`,
            }),
            {
              description: intl.formatMessage({
                id: `libraries.toast.notLibraryDescription`,
                defaultMessage: `The selected file is not an OpenCanvas library.`,
              }),
            },
          );
    }, [intl, iPC, callback, sceneManager]),
    callback3 = React.useCallback(
      (arg1) => {
        iPC.notify(`load-file`, {
          fileURI: arg1.uri.toString(),
        });
      },
      [iPC],
    ),
    callback4 = React.useCallback(
      async (arg1, arg2) => {
        wL.emit(
          `openModal`,
          <FixLibraryDialog
            fileName={arg1}
            onApprove={async () => {
              let value4 = await iPC.request(
                `browse-libraries`,
                {
                  multiple: false,
                },
                -1,
              );
              if (value4 === void 0) return;
              let result2 = Fi.from(value4[0]);
              if (!result2.decodedPath.toLowerCase().endsWith(`.lib.pen`)) {
                _x.error(
                  intl.formatMessage({
                    id: `libraries.toast.notLibrary`,
                    defaultMessage: `Not a library`,
                  }),
                  {
                    description: intl.formatMessage({
                      id: `libraries.toast.notLibraryDescription`,
                      defaultMessage: `The selected file is not an OpenCanvas library.`,
                    }),
                  },
                );
                return;
              }
              let result3 = sceneManager.scenegraph.beginUpdate();
              if (result3)
                try {
                  await sceneManager.fileManager.loadFile(result3, result2, arg2.id);
                  sceneManager.scenegraph.commitBlock(result3, {
                    undo: true,
                  });
                } catch {
                  sceneManager.scenegraph.rollbackBlock(result3);
                }
            }}
          />,
        );
      },
      [intl, iPC, sceneManager],
    );
  return value2 ? (
    <div className="flex flex-col text-center p-2 pt-4 pb-2 items-center justify-center">
      <p className="font-bold text-[13px]">
        <FormattedMessage id="libraries.panel.isLibraryTitle" defaultMessage="This file is a library" />
      </p>
      <p className="text-[13px] text-muted-foreground p-2">
        <FormattedMessage
          id="libraries.panel.isLibraryDescription"
          defaultMessage="You can now add it to other files. Changes to components and variables in this file will update everywhere you use them."
        />
      </p>
    </div>
  ) : (
    <div className="flex h-full flex-col overflow-hidden pt-2">
      <div className="flex-[0_0_auto] flex flex-col pt-3 pb-2 overflow-hidden max-h-[25%]">
        <div className="flex flex-row px-3.5 group">
          <div className="py-1 text-[13px] font-bold">
            {state.length === 0 ? (
              <FormattedMessage id="libraries.panel.noImported" defaultMessage="No imported libraries" />
            ) : (
              <FormattedMessage id="libraries.panel.imported" defaultMessage="Imported Libraries" />
            )}
          </div>
          <button
            type="button"
            className="flex flex-col items-center justify-center ml-auto w-5 h-5 opacity-0 group-hover:opacity-100"
            onClick={callback2}
          >
            <PlusIcon className="w-3 h-3" />
          </button>
        </div>
        <ContextMenu
          items={value3}
          disabled={value3.length === 0}
          className="flex flex-col pt-1 overflow-y-auto"
          onContextMenuCapture={handleContextMenuCapture}
        >
          {state.map((item) => (
            <div
              data-library-id={item.document.id}
              className="group flex-shrink-0 flex items-center h-7 px-3.5 hover:bg-muted/50 w-full"
              onClick={() => {
                item.isBroken ? callback4(item.name, item.document) : callback3(item.document);
              }}
              key={item.document.id}
            >
              <Tooltip
                content={
                  item.isBroken
                    ? intl.formatMessage(
                        {
                          id: `libraries.panel.missing`,
                          defaultMessage: `{name} is missing`,
                        },
                        {
                          name: item.name,
                        },
                      )
                    : void 0
                }
              >
                <span className="text-[13px] text-foreground text-left truncate">{item.name}</span>
              </Tooltip>
              {item.isBroken && <TriangleAlertIcon className="w-3 h-3 m-1 ml-2 text-red-500" />}
              <Tooltip
                content={intl.formatMessage(
                  {
                    id: `libraries.panel.remove`,
                    defaultMessage: `Remove {name}`,
                  },
                  {
                    name: item.name,
                  },
                )}
              >
                <button
                  type="button"
                  className="ml-auto opacity-0 group-hover:opacity-100 flex items-center justify-center w-5 h-5 text-muted-foreground hover:text-foreground"
                  onClick={(event) => {
                    event.stopPropagation();
                    handleAction(item.document);
                  }}
                >
                  <XIcon className="w-3 h-3" />
                </button>
              </Tooltip>
            </div>
          ))}
        </ContextMenu>
      </div>
      {state2.length > 0 && (
        <div className="flex-[0_0_auto] flex flex-col py-2 overflow-hidden max-h-[25%]">
          <div className="px-3.5 py-1 text-[13px] font-bold">
            <FormattedMessage id="libraries.panel.yours" defaultMessage="Your Libraries" />
          </div>
          <div className="flex flex-col pt-1 overflow-y-auto">
            {state2.map((item) => {
              let result2 = Rir(item);
              return (
                !memo.has(item.toString()) && (
                  <Tooltip
                    content={intl.formatMessage(
                      {
                        id: `libraries.panel.add`,
                        defaultMessage: `Add {name}`,
                      },
                      {
                        name: result2,
                      },
                    )}
                    key={item.toString()}
                  >
                    <div
                      className="group flex-shrink-0 flex items-center h-7 px-3.5 hover:bg-muted/50 w-full"
                      onClick={() => callback(item)}
                    >
                      <span className="text-[13px]">{result2}</span>
                    </div>
                  </Tooltip>
                )
              );
            })}
          </div>
        </div>
      )}
      <div className="flex-[1_1_auto] flex flex-col border-border overflow-hidden">
        <div className="px-3.5 py-1 text-[13px] font-bold">
          <FormattedMessage id="libraries.panel.builtIn" defaultMessage="Libraries by OpenCanvas" />
        </div>
        <div className="flex flex-col gap-2 px-3.5 py-1 overflow-y-auto">
          {kir.map(({ name, id: id2 }) => {
            let text = `pencil:${id2}.lib.pen`,
              text2 = `${result}images/design-kit-${id2}.png`;
            return (
              !memo.has(text) && (
                <Tooltip
                  content={intl.formatMessage(
                    {
                      id: `libraries.panel.add`,
                      defaultMessage: `Add {name}`,
                    },
                    {
                      name,
                    },
                  )}
                  key={id2}
                >
                  <button
                    type="button"
                    className="flex flex-col gap-1 group"
                    onClick={() => {
                      callback(Fi.from(text));
                    }}
                  >
                    <div className="relative w-full aspect-[4/3] bg-muted rounded overflow-hidden">
                      <div
                        className="absolute inset-0 bg-cover bg-center"
                        style={{
                          backgroundImage: `url(${text2})`,
                        }}
                      />
                      <div className="absolute inset-0 flex items-center justify-center transition-opacity bg-black/40 opacity-0 group-hover:opacity-100">
                        <PlusIcon className="w-4 h-4 text-white" />
                      </div>
                    </div>
                    <span className="text-[13px] text-left text-muted-foreground leading-tight w-full truncate">
                      {name}
                    </span>
                  </button>
                </Tooltip>
              )
            );
          })}
        </div>
      </div>
      {!value2 && value && memo.size === 0 && (
        <div className="flex-[0_0_auto] py-2 border-t border-border px-3.5">
          <button
            type="button"
            className="text-[13px] bg-muted hover:text-sidebar-foreground rounded p-1 w-full"
            onClick={() => {
              sceneManager.scenegraph.isReadonly
                ? sceneManager.scenegraph.emit(`rejectedUpdates`)
                : wL.emit(
                    `openModal`,
                    <CreateLibraryDialog
                      fileName={value}
                      onApprove={() => iPC.notify(`turn-into-library`)}
                    />,
                  );
            }}
          >
            <FormattedMessage
              id="libraries.panel.turnInto"
              defaultMessage="Turn this file into a library"
            />
          </button>
        </div>
      )}
    </div>
  );
}

function Lir(arg1) {
  return Array.from(arg1.documents.values())
    .filter((item) => item.id !== void 0 && item.uri !== void 0)
    .map((item) => ({
      document: item,
      name: zir(item),
      isBroken: item.isBroken(),
    }))
    .sort((left, right) => left.name.localeCompare(right.name));
}

function Rir(arg1) {
  return zi(arg1);
}

function zir(arg1) {
  return arg1.uri && Rir(arg1.uri);
}

export { ImportLibraryDialog, LibrariesPanel };
