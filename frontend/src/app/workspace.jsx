import {
  BTt,
  IpcSingleton,
  Logger,
  Mu,
  Qe,
  React,
  VTt,
  aEt,
  dDt,
  defineMessages,
  eEt,
  gD,
  iD,
  iEt,
  j4,
  nEt,
  oEt,
  platform,
  rD,
  rEt,
  tD,
  zTt,
} from "../runtime.js";

var agentWorkspaceLogger = new Logger(`editor:agent-workspace`);
var Zrn = new Set();
var AgentWorkspaceContext = (0, React.createContext)(void 0);
function mF() {
  let context = React.useContext(AgentWorkspaceContext);
  if (context == null) throw Error(`useAgentWorkspace must be used within an AgentWorkspaceProvider`);
  return context;
}

function AgentWorkspaceProvider({ initialWorkspace, children }) {
  let [state, setState] = React.useState(initialWorkspace);
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC();
    iPC.on(`agent-workspace-changed`, setState);
    return () => {
      iPC.off(`agent-workspace-changed`, setState);
    };
  }, []);
  return <AgentWorkspaceContext.Provider value={state}>{children}</AgentWorkspaceContext.Provider>;
}

var ein = {};
function tin() {
  let [state, setState] = React.useState(ein);
  React.useEffect(() => {
    if (!platform.isElectron) return;
    let iPC = IpcSingleton.getIPC(),
      value = true,
      handleAction = () => {
        iPC
          .request(`chat-workspace-folders`)
          .then((result) => {
            value && setState(result);
          })
          .catch((error) => {
            agentWorkspaceLogger.error(`Failed to list the folders of the chats`, error);
            Mu(error);
          });
      };
    handleAction();
    iPC.on(`chat-workspaces-changed`, handleAction);
    iPC.on(`agent-workspace-changed`, handleAction);
    return () => {
      value = false;
      iPC.off(`chat-workspaces-changed`, handleAction);
      iPC.off(`agent-workspace-changed`, handleAction);
    };
  }, []);
  return state;
}

function nin(arg1) {
  let [state, setState] = React.useState();
  if (
    (React.useEffect(() => {
      if (!platform.isElectron) return;
      let iPC = IpcSingleton.getIPC(),
        value = true,
        handleAction = () => {
          iPC
            .request(`chat-workspace-conversations`, arg1)
            .then((result) => {
              value &&
                setState({
                  key: arg1,
                  ids: new Set(result),
                });
            })
            .catch((error) => {
              agentWorkspaceLogger.error(`Failed to list the chats of the workspace`, error);
              Mu(error);
            });
        };
      handleAction();
      iPC.on(`chat-workspaces-changed`, handleAction);
      return () => {
        value = false;
        iPC.off(`chat-workspaces-changed`, handleAction);
      };
    }, [arg1]),
    platform.isElectron)
  )
    return state?.key === arg1 ? state.ids : Zrn;
}

var WorkspaceContext = (0, React.createContext)(void 0);
function rin() {
  return React.useContext(WorkspaceContext);
}

var DocumentContext = (0, React.createContext)(void 0);
function useDocumentState() {
  let context = React.useContext(DocumentContext);
  if (context == null) throw Error(`useDocumentState must be used within a DocumentStateProvider`);
  return context.state;
}

function DocumentProvider({ initialState, children }) {
  let [state, setState] = React.useState(initialState);
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC(),
      handleAction = (arg1) => {
        setState(arg1);
      };
    iPC.on(`document-state`, handleAction);
    return () => {
      iPC.off(`document-state`, handleAction);
    };
  }, []);
  let memo = React.useMemo(
    () => ({
      state,
    }),
    [state],
  );
  return <DocumentContext.Provider value={memo}>{children}</DocumentContext.Provider>;
}

var SceneManagerContext = (0, React.createContext)(void 0);
function useSceneManager() {
  let context = React.useContext(SceneManagerContext);
  if (!context) throw Error(`useSceneManager must be used within a SceneManagerContext.Provider`);
  return context;
}

function useOptionalSceneManager() {
  return React.useContext(SceneManagerContext);
}

function yF(arg1) {
  return !arg1.attachmentIds?.length || !arg1.draftToken
    ? {}
    : {
        referenceIds: arg1.attachmentIds,
        draftToken: arg1.draftToken,
      };
}

var bF = (function (arg1) {
  arg1[(arg1.Checking = 0)] = `Checking`;
  arg1[(arg1.SignedOut = 1)] = `SignedOut`;
  arg1[(arg1.NotShared = 2)] = `NotShared`;
  arg1[(arg1.Shared = 3)] = `Shared`;
  return arg1;
})({});
var xF = defineMessages({
  checkingShare: {
    id: `comments.checkingShare`,
    defaultMessage: `Checking whether this file is shared`,
  },
  signInToComment: {
    id: `comments.signInToComment`,
    defaultMessage: `Sign in to leave comments`,
  },
});
var sin = class extends Error {
  constructor(arg1) {
    super(String(arg1.defaultMessage));
    this.reason = arg1;
  }
};
function cin(arg1, arg2) {
  return arg1 instanceof sin
    ? j4().formatMessage(arg1.reason)
    : arg1 instanceof Error
      ? arg1.message
      : arg2;
}

function lin(arg1) {
  let result = uin(arg1);
  return result && j4().formatMessage(result);
}

function uin(arg1) {
  switch (arg1) {
    case 0:
      return xF.checkingShare;
    case 1:
      return xF.signInToComment;
    case 2:
    case 3:
      return;
  }
}

var din = class extends Qe.default {
  start(arg1) {
    return () => {};
  }
};
var fin = `pencil.shareComments.identity.v1`;
var pin = `pencil.shareComments.lastSeen.v1`;
function min(arg1) {
  return (arg1.split(`@`)[0]?.trim() || arg1).slice(0, 64);
}

function hin() {
  return crypto.randomUUID().replace(/-/g, ``);
}

function gin() {
  try {
    let item = localStorage.getItem(fin);
    if (item) {
      let result = JSON.parse(item);
      if (typeof result.authorToken == `string` && result.authorToken.length >= 16)
        return {
          displayName: typeof result.displayName == `string` ? result.displayName : ``,
          authorToken: result.authorToken,
        };
    }
  } catch {}
  let options = {
    displayName: ``,
    authorToken: hin(),
  };
  SF(options);
  return options;
}

function SF(arg1) {
  try {
    localStorage.setItem(fin, JSON.stringify(arg1));
  } catch {}
}

function _in() {
  try {
    let item = localStorage.getItem(pin);
    if (!item) return {};
    let result = JSON.parse(item),
      options = {};
    for (let [value, value2] of Object.entries(result))
      typeof value2 == `string` && (options[value] = value2);
    return options;
  } catch {
    return {};
  }
}

function vin(arg1) {
  if (arg1) return _in()[arg1];
}

function yin(arg1, arg2) {
  if (arg1)
    try {
      let result = _in();
      result[arg1] = arg2;
      localStorage.setItem(pin, JSON.stringify(result));
    } catch {}
}

function bin(arg1) {
  let value = arg1.lastSeenAt ? Date.parse(arg1.lastSeenAt) : NaN,
    items = [];
  for (let value2 of arg1.threads) {
    if (value2.status !== `open`) continue;
    let value3 = false;
    for (let value4 of value2.comments) {
      if (value4.deletedAt || (arg1.userId != null && value4.author.userId === arg1.userId)) continue;
      if (!Number.isFinite(value)) {
        value3 = true;
        break;
      }
      let result = Date.parse(value4.createdAt);
      if (Number.isFinite(result) && result > value) {
        value3 = true;
        break;
      }
    }
    value3 && items.push(value2.key);
  }
  return items;
}

var CF = (function (arg1) {
  arg1[(arg1.Queued = 0)] = `Queued`;
  arg1[(arg1.Sending = 1)] = `Sending`;
  arg1[(arg1.Failed = 2)] = `Failed`;
  return arg1;
})({});
function wF(arg1) {
  return {
    ...arg1,
    key: arg1.id,
    id: arg1.id,
    target: dDt(arg1.target),
  };
}

function xin(arg1, arg2) {
  return arg1.parent === arg2.parent && arg1.x === arg2.x && arg1.y === arg2.y;
}

var Sin = class extends din {
  constructor(arg1) {
    super();
    this.canManageThreads = false;
    this.canApplyComments = false;
    this.needsDisplayName = true;
    this.tracksUnread = false;
    this.canAttachFromWorkspace = false;
    this.shareVersion = void 0;
    this.identity = gin();
    this.webHostName = arg1.webHostName;
    this.shareToken = arg1.shareToken;
    this.shareVersion = arg1.shareVersion;
    this.identity.displayName.trim() === `` &&
      arg1.verifiedViewerEmail &&
      ((this.identity = {
        ...this.identity,
        displayName: min(arg1.verifiedViewerEmail),
      }),
      SF(this.identity));
  }
  get shareStatus() {
    return bF.Shared;
  }
  get author() {
    return {
      displayName: this.identity.displayName,
    };
  }
  setDisplayName(arg1) {
    this.identity = {
      ...this.identity,
      displayName: arg1,
    };
    SF(this.identity);
    this.emit(`change`);
  }
  isOwnComment(arg1) {
    return arg1.pending != null;
  }
  unreadThreadKeys() {
    return [];
  }
  markCommentsSeen() {}
  async resolveAttachmentAuth() {
    return {
      kind: `anonymous`,
      webHostName: this.webHostName,
      shareToken: this.shareToken,
      authorToken: this.identity.authorToken,
    };
  }
  async listThreads() {
    let { threads } = await iD(
      await tD({
        api: zTt,
        pathParams: {
          token: this.shareToken,
        },
        body: void 0,
        config: {
          baseUrl: this.webHostName,
          credentials: `include`,
        },
      }),
      zTt.responseSchema,
    );
    return threads.map(wF);
  }
  async createThread(arg1) {
    let { displayName, authorToken } = this.requireIdentity();
    return wF(
      await iD(
        await tD({
          api: BTt,
          pathParams: {
            token: this.shareToken,
          },
          body: {
            target: gD(arg1.target),
            body: arg1.body,
            displayName,
            authorToken,
            shareVersion: this.shareVersion,
            ...yF(arg1),
          },
          config: {
            baseUrl: this.webHostName,
            credentials: `include`,
          },
        }),
        BTt.responseSchema,
      ),
    );
  }
  async reply(arg1) {
    let { displayName, authorToken } = this.requireIdentity();
    return iD(
      await tD({
        api: VTt,
        pathParams: {
          token: this.shareToken,
          threadId: arg1.threadId,
        },
        body: {
          body: arg1.body,
          displayName,
          authorToken,
          ...yF(arg1),
        },
        config: {
          baseUrl: this.webHostName,
          credentials: `include`,
        },
      }),
      VTt.responseSchema,
    );
  }
  async moveThread(arg1) {
    let { displayName, authorToken } = this.requireIdentity();
    return wF(
      await iD(
        await tD({
          api: eEt,
          pathParams: {
            token: this.shareToken,
            threadId: arg1.threadId,
          },
          body: {
            target: gD(arg1.target),
            displayName,
            authorToken,
          },
          config: {
            baseUrl: this.webHostName,
            credentials: `include`,
          },
        }),
        eEt.responseSchema,
      ),
    );
  }
  async setThreadStatus() {
    throw Error(`Only the share owner can change a thread's status`);
  }
  requireIdentity() {
    let result = this.identity.displayName.trim();
    if (!result) throw Error(`Enter your name before commenting`);
    return {
      displayName: result.slice(0, 64),
      authorToken: this.identity.authorToken,
    };
  }
};
var Cin = class extends din {
  constructor(arg1) {
    super();
    this.identity = gin();
    this._shareStatus = bF.Shared;
    this.webHostName = arg1.webHostName;
    this.shareId = arg1.shareId;
    this.sessionManager = arg1.sessionManager;
    this.credentials = arg1.credentials;
    this.attachFromWorkspace = arg1.canAttachFromWorkspace;
    this.canManageThreads = arg1.canManage;
    this.canApplyComments = arg1.canManage;
    this.lastSeenAt = vin(this.lastSeenKey);
  }
  get lastSeenKey() {
    return `cloud:${this.shareId}`;
  }
  get signedIn() {
    return this.sessionManager.session != null;
  }
  get needsDisplayName() {
    return !this.signedIn;
  }
  get tracksUnread() {
    return this.signedIn;
  }
  get canAttachFromWorkspace() {
    return this.attachFromWorkspace && this.signedIn;
  }
  get shareStatus() {
    return this._shareStatus;
  }
  get author() {
    let user = this.sessionManager.session?.user;
    return user
      ? {
          displayName: user.realName?.trim() || min(user.email),
          userId: user.id,
        }
      : {
          displayName: this.identity.displayName,
        };
  }
  setDisplayName(arg1) {
    this.identity = {
      ...this.identity,
      displayName: arg1,
    };
    SF(this.identity);
    this.emit(`change`);
  }
  isOwnComment(arg1) {
    if (arg1.pending != null) return true;
    let id2 = this.sessionManager.session?.user.id;
    return id2 != null && arg1.author.userId === id2;
  }
  unreadThreadKeys(arg1) {
    let id2 = this.sessionManager.session?.user.id;
    return id2 == null
      ? []
      : bin({
          threads: arg1,
          lastSeenAt: this.lastSeenAt,
          userId: id2,
        });
  }
  markCommentsSeen() {
    if (!this.signedIn) return;
    let result = new Date().toISOString();
    yin(this.lastSeenKey, result);
    this.lastSeenAt = result;
    this.emit(`change`);
  }
  start(arg1) {
    let token = this.sessionManager.session?.token,
      handleAction = () => {
        let token2 = this.sessionManager.session?.token;
        token2 === token
          ? this.emit(`change`)
          : ((token = token2), this.setShareStatus(bF.Shared), this.emit(`invalidate`));
      };
    this.sessionManager.on(`change`, handleAction);
    return () => {
      this.sessionManager.off(`change`, handleAction);
    };
  }
  setShareStatus(arg1) {
    this._shareStatus !== arg1 && ((this._shareStatus = arg1), this.emit(`change`));
  }
  config() {
    return {
      baseUrl: this.webHostName,
      authToken: this.sessionManager.session?.token,
      credentials: this.credentials,
    };
  }
  reviewer() {
    if (this.signedIn) return {};
    let result = this.identity.displayName.trim();
    if (!result) throw Error(`Enter your name before commenting`);
    return {
      displayName: result.slice(0, 64),
      authorToken: this.identity.authorToken,
    };
  }
  async resolveAttachmentAuth() {
    return {
      kind: `cloud`,
      webHostName: this.webHostName,
      shareId: this.shareId,
      authToken: this.sessionManager.session?.token,
      credentials: this.credentials,
      authorToken: this.signedIn ? void 0 : this.identity.authorToken,
    };
  }
  async listThreads() {
    try {
      let { threads } = await iD(
        await tD({
          api: nEt,
          pathParams: {
            id: this.shareId,
          },
          body: void 0,
          config: this.config(),
        }),
        nEt.responseSchema,
      );
      this.setShareStatus(bF.Shared);
      return threads.map(wF);
    } catch (error) {
      if (error instanceof rD && error.status === 401) return (this.setShareStatus(bF.SignedOut), []);
      throw error;
    }
  }
  async createThread(arg1) {
    return wF(
      await iD(
        await tD({
          api: rEt,
          pathParams: {
            id: this.shareId,
          },
          body: {
            target: gD(arg1.target),
            body: arg1.body,
            ...this.reviewer(),
            ...yF(arg1),
          },
          config: this.config(),
        }),
        rEt.responseSchema,
      ),
    );
  }
  async reply(arg1) {
    return iD(
      await tD({
        api: iEt,
        pathParams: {
          id: this.shareId,
          threadId: arg1.threadId,
        },
        body: {
          body: arg1.body,
          ...this.reviewer(),
          ...yF(arg1),
        },
        config: this.config(),
      }),
      iEt.responseSchema,
    );
  }
  async moveThread(arg1) {
    return wF(
      await iD(
        await tD({
          api: oEt,
          pathParams: {
            id: this.shareId,
            threadId: arg1.threadId,
          },
          body: {
            target: gD(arg1.target),
            authorToken: this.signedIn ? void 0 : this.identity.authorToken,
          },
          config: this.config(),
        }),
        oEt.responseSchema,
      ),
    );
  }
  async setThreadStatus(arg1) {
    return wF(
      await iD(
        await tD({
          api: aEt,
          pathParams: {
            id: this.shareId,
            threadId: arg1.threadId,
          },
          body: {
            status: arg1.status,
          },
          config: this.config(),
        }),
        aEt.responseSchema,
      ),
    );
  }
};

export {
  AgentWorkspaceProvider,
  CF,
  Cin,
  DocumentProvider,
  SceneManagerContext,
  Sin,
  WorkspaceContext,
  bF,
  bin,
  cin,
  din,
  lin,
  mF,
  min,
  nin,
  rin,
  sin,
  tin,
  uin,
  useDocumentState,
  useOptionalSceneManager,
  useSceneManager,
  vin,
  wF,
  xF,
  xin,
  yF,
  yin,
};
