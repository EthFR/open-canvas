import {
  ConversationList,
  FJ,
  IpcSingleton,
  Jnr,
  Logger,
  Mu,
  PJ,
  Q4,
  Qj,
  React,
  aZ,
  aa,
  classNames,
  defineMessages,
  fa,
  oa,
  useIntl,
  wi,
} from "../runtime.js";

var recentChatsLogger = new Logger(`editor:recent-chats`);
var pZ = IpcSingleton.getIPC();
function RecentChats({ className, style }) {
  let intl = useIntl(),
    [state, setState] = React.useState([]);
  React.useEffect(() => {
    let value = false;
    pZ.request(`dashboard:chats`).then(
      (result) => {
        value || setState(result);
      },
      (result) => {
        recentChatsLogger.error(`Failed to read the recent chats`, result);
        Mu(result);
      },
    );
    let handleAction = (arg1) => {
      setState(arg1);
    };
    pZ.on(`dashboard:chats-changed`, handleAction);
    return () => {
      value = true;
      pZ.off(`dashboard:chats-changed`, handleAction);
    };
  }, []);
  let memo = React.useMemo(
    () =>
      state.map((item) => ({
        id: item.id,
        title: item.title || intl.formatMessage(FJ.designAgent),
        subtitle: item.fileURI == null ? void 0 : fa(item.fileURI),
        fileURI: item.fileURI,
        folder: item.workspace,
        lastUpdatedAt: item.updatedAt,
        isRunning: false,
      })),
    [state, intl],
  );
  return (
    <div data-no-box-select className={classNames(`flex min-h-0 flex-col`, className)} style={style}>
      <ConversationList
        layout={Jnr.Island}
        titleClassName="text-[15px]"
        items={memo}
        onSelectConversation={(event) =>
          aZ({
            kind: oa.Chat,
            conversationId: event,
            fileURI: state.find((item) => item.id === event)?.fileURI,
          })
        }
        onCreateConversation={() =>
          aZ({
            kind: oa.Chat,
          })
        }
        onCreateInFolder={(event) =>
          aZ({
            kind: oa.Chat,
            workspace: {
              folder: event,
            },
          })
        }
        onCopyReference={PJ}
        onRenameConversation={(event, arg2) => {
          pZ.request(`dashboard:rename-chat`, {
            conversationId: event,
            title: arg2,
          }).catch((error) => {
            recentChatsLogger.error(`Failed to rename the chat`, error);
            Mu(error);
            Qj.error(
              intl.formatMessage({
                id: `dashboard.chats.renameFailed`,
                defaultMessage: `Couldn't rename the chat`,
              }),
            );
          });
        }}
      />
    </div>
  );
}

var mZ = defineMessages({
  recents: {
    id: `dashboard.sections.recents`,
    defaultMessage: `Recents`,
  },
  drafts: {
    id: `dashboard.sections.drafts`,
    defaultMessage: `Drafts`,
  },
  cloud: {
    id: `dashboard.sections.cloud`,
    defaultMessage: `Cloud`,
  },
  designSystems: {
    id: `dashboard.sections.designSystems`,
    defaultMessage: `Design Systems`,
  },
});
var Kfr = [
  {
    title: mZ.recents,
    kinds: [wi.Managed, wi.File],
    openedOnly: true,
    sorted: true,
    removals: __PEN_PREVIEW__ ? [] : [aa.FromRecents, aa.Delete],
  },
  {
    title: mZ.drafts,
    kinds: [wi.Managed],
    openedOnly: false,
    sorted: true,
    removals: [aa.Delete],
  },
  {
    title: mZ.designSystems,
    kinds: [wi.Bundled],
    openedOnly: false,
    sorted: false,
    removals: [],
  },
];
var qfr = Kfr.filter((item) => !item.kinds.includes(wi.Bundled));
var Jfr = {
  title: mZ.cloud,
  kinds: [],
  openedOnly: false,
  sorted: true,
  removals: [],
  cloud: true,
};
function Yfr(arg1) {
  let result = arg1.filter((item) => !item.kinds.includes(wi.Bundled)),
    result2 = arg1.filter((item) => item.kinds.includes(wi.Bundled));
  return [...result, Jfr, ...result2];
}

var hZ = {
  uris: new Set(),
};
function Xfr(arg1, arg2) {
  let boundingClientRect = arg1.getBoundingClientRect();
  for (let value of arg1.querySelectorAll(`[data-document-uri]`)) {
    let documentUri = value.dataset.documentUri;
    if (documentUri != null) {
      let boundingClientRect2 = value.getBoundingClientRect(),
        value2 = boundingClientRect2.left - boundingClientRect.left,
        value3 = boundingClientRect2.top - boundingClientRect.top;
      arg2.set(
        documentUri,
        new Q4(value2, value3, value2 + boundingClientRect2.width, value3 + boundingClientRect2.height),
      );
    }
  }
}

function gZ(arg1) {
  if (arg1 instanceof Element) return arg1.closest(`[data-document-uri]`)?.dataset.documentUri;
}

function Zfr(arg1) {
  if (arg1 instanceof Element)
    return (
      arg1.closest(
        `button, input, textarea, select, a, [contenteditable='true'], [role='textbox'], [data-no-box-select]`,
      ) ?? void 0
    );
}

function DashboardNavigation({ documents, selection, onSelectionChange, onOpen, className, children }) {
  let ref = React.useRef(null),
    ref2 = React.useRef(void 0),
    [state, setState] = React.useState(void 0),
    handleClick = (arg1) => {
      let result = gZ(arg1.target);
      if (result != null && Zfr(arg1.target) == null) {
        if (__PEN_PREVIEW__) return onOpen(result);
        if (arg1.metaKey || arg1.ctrlKey) {
          let value = new Set(selection.uris);
          value.has(result) ? value.delete(result) : value.add(result);
          onSelectionChange({
            uris: value,
            anchor: result,
          });
        } else {
          let value = -1,
            value2 = -1;
          if (arg1.shiftKey && selection.anchor != null)
            for (let number = 0; number < documents.length; number++) {
              let uri = documents[number].uri;
              uri === selection.anchor && (value = number);
              uri === result && (value2 = number);
            }
          if (value >= 0 && value2 >= 0) {
            let result2 = Math.min(value, value2),
              result3 = Math.max(value, value2),
              value3 = new Set();
            for (let value4 = result2; value4 <= result3; value4++) value3.add(documents[value4].uri);
            onSelectionChange({
              uris: value3,
              anchor: selection.anchor,
            });
          } else
            onSelectionChange({
              uris: new Set([result]),
              anchor: result,
            });
        }
      }
    },
    handleDoubleClick = (arg1) => {
      let result = gZ(arg1.target);
      result != null && onOpen(result);
    },
    handlePointerDown = (arg1) => {
      if (arg1.button !== 0) return;
      let value = ref.current;
      if (
        !value ||
        !(arg1.target instanceof Node && value.contains(arg1.target)) ||
        Zfr(arg1.target) != null ||
        gZ(arg1.target) != null
      )
        return;
      let boundingClientRect = value.getBoundingClientRect(),
        value2 = arg1.shiftKey || arg1.metaKey || arg1.ctrlKey;
      ref2.current = {
        startX: arg1.clientX - boundingClientRect.left,
        startY: arg1.clientY - boundingClientRect.top,
        base: value2 ? new Set(selection.uris) : new Set(),
        measured: new Map(),
      };
      value2 ||
        onSelectionChange({
          uris: new Set(),
          anchor: selection.anchor,
        });
      value.setPointerCapture(arg1.pointerId);
    },
    handlePointerMove = (arg1) => {
      let value = ref2.current,
        value2 = ref.current;
      if (!value || !value2) return;
      let boundingClientRect = value2.getBoundingClientRect(),
        value3 = arg1.clientX - boundingClientRect.left,
        value4 = arg1.clientY - boundingClientRect.top,
        value5 = new Q4(
          Math.min(value.startX, value3),
          Math.min(value.startY, value4),
          Math.max(value.startX, value3),
          Math.max(value.startY, value4),
        );
      setState(value5);
      Xfr(value2, value.measured);
      let value6 = new Set(value.base);
      for (let [value7, value8] of value.measured) value8.intersects(value5) && value6.add(value7);
      onSelectionChange({
        uris: value6,
        anchor: selection.anchor,
      });
    },
    handlePointerUp = (arg1) => {
      ref2.current &&
        ((ref2.current = void 0), setState(void 0), ref.current?.releasePointerCapture(arg1.pointerId));
    };
  return (
    <div
      ref={ref}
      className={className}
      onClick={handleClick}
      onDoubleClick={handleDoubleClick}
      onPointerDown={handlePointerDown}
      onPointerMove={handlePointerMove}
      onPointerUp={handlePointerUp}
      onPointerCancel={handlePointerUp}
    >
      {children}
      {state && (
        <div
          className="pointer-events-none absolute z-40 rounded-sm border border-blue-500 bg-blue-500/15 dark:border-blue-400 dark:bg-blue-400/15"
          style={{
            left: state.left,
            top: state.top,
            width: state.width,
            height: state.height,
          }}
        />
      )}
    </div>
  );
}

export { DashboardNavigation, Kfr, RecentChats, Yfr, gZ, hZ, qfr };
