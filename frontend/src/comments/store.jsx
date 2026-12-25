import {
  CF,
  GEt,
  HEt,
  KEt,
  Logger,
  Qe,
  Qj,
  React,
  UEt,
  WEt,
  apiHostName,
  bF,
  bin,
  can,
  cin,
  din,
  ean,
  gD,
  j4,
  kin,
  lw,
  min,
  qEt,
  sin,
  uin,
  va,
  vin,
  wF,
  xF,
  yF,
  yin,
} from "../runtime.js";

var threadStoreLogger = new Logger(`editor:thread-store`);
var lan = 6e4;
var AF = (function (arg1) {
  arg1[(arg1.Loading = 0)] = `Loading`;
  arg1[(arg1.Loaded = 1)] = `Loaded`;
  arg1[(arg1.Failed = 2)] = `Failed`;
  return arg1;
})({});
var uan = `The comment was not posted`;
function dan(arg1, arg2) {
  return {
    id: arg1.key,
    body: arg1.body,
    author: arg2 ?? {
      displayName: j4().formatMessage({
        id: `comments.thread.authorYou`,
        defaultMessage: `You`,
      }),
    },
    createdAt: arg1.createdAt,
    reactions: [],
    references: [],
    pending: arg1.state,
    error: arg1.error,
  };
}

function fan(arg1) {
  return {
    key: arg1.key,
    id: void 0,
    shareVersion: 0,
    target: arg1.target,
    status: `open`,
    kind: `comment`,
    createdAt: ``,
    updatedAt: ``,
    comments: [],
  };
}

function pan(arg1, arg2, arg3) {
  let items = [],
    value = new Map();
  for (let value2 of arg1) {
    let options = {
      ...value2,
    };
    items.push(options);
    value.set(options.key, options);
  }
  for (let value2 of arg2)
    switch (value2.kind) {
      case 0: {
        let options = {
          key: value2.threadKey,
          id: void 0,
          shareVersion: 0,
          target: value2.target,
          status: `open`,
          kind: `comment`,
          createdAt: value2.createdAt,
          updatedAt: value2.createdAt,
          comments: [dan(value2, arg3)],
          pending: value2.state,
          error: value2.error,
        };
        items.push(options);
        value.set(options.key, options);
        break;
      }
      case 1: {
        let result = value.get(value2.threadKey);
        result &&
          ((result.comments = [...result.comments, dan(value2, arg3)]),
          (result.updatedAt = value2.createdAt));
        break;
      }
      case 2: {
        let result = value.get(value2.threadKey);
        result && (result.target = value2.target);
        break;
      }
      case 3: {
        let result = value.get(value2.threadKey);
        result && ((result.status = value2.status), (result.updatedAt = value2.createdAt));
        break;
      }
      default: {
        let value3 = value2;
        threadStoreLogger.error(`Unhandled comment mutation`, value3);
      }
    }
  return items;
}

var man = class extends Qe.default {
  constructor(arg1, arg2) {
    super();
    this.stopBackend = void 0;
    this.serverThreads = [];
    this.pending = [];
    this.keyById = new Map();
    this.sending = false;
    this.writeGeneration = 0;
    this.refreshPromise = void 0;
    this.needsRefresh = false;
    this.pollTimer = void 0;
    this.running = false;
    this.subscribe = (arg12) => (
      this.on(`change`, arg12),
      () => {
        this.off(`change`, arg12);
      }
    );
    this.getState = () => this.state;
    this.onBackendChange = () => {
      this.rebuild();
    };
    this.refresh = () =>
      this.refreshPromise
        ? ((this.needsRefresh = true), this.refreshPromise)
        : ((this.refreshPromise = this.load().finally(() => {
            this.refreshPromise = void 0;
            this.runPendingRefresh();
          })),
          this.refreshPromise);
    this.backend = arg1;
    this.sceneManager = arg2;
    this.state = {
      threads: [],
      openThreads: [],
      canvasThreads: [],
      selectedThreadKey: void 0,
      hoveredThreadKey: void 0,
      draft: void 0,
      loadState: 0,
      loadError: void 0,
      shareStatus: arg1.shareStatus,
      displayName: arg1.author?.displayName ?? ``,
      unreadThreadKeys: [],
    };
    this.markerLayer = new can(arg2, this);
  }
  start() {
    this.running = true;
    this.stopBackend = this.backend.start(this.sceneManager);
    this.backend.on(`change`, this.onBackendChange);
    this.backend.on(`invalidate`, this.refresh);
    this.refresh();
  }
  stop() {
    this.running = false;
    this.backend.off(`change`, this.onBackendChange);
    this.backend.off(`invalidate`, this.refresh);
    this.stopBackend &&= (this.stopBackend(), void 0);
    this.syncPolling(false);
  }
  syncPolling(arg1) {
    arg1 &&
      this.running &&
      this.pollTimer == null &&
      (this.pollTimer = window.setInterval(() => {
        this.refresh();
      }, lan));
    !arg1 && this.pollTimer != null && (window.clearInterval(this.pollTimer), (this.pollTimer = void 0));
  }
  setState(arg1, arg2) {
    let state = this.state,
      options = {
        ...state,
        ...arg1,
      };
    if (
      ((options.shareStatus = this.backend.shareStatus),
      (options.displayName = this.backend.author?.displayName ?? ``),
      this.syncPolling(options.shareStatus === bF.Shared),
      arg2 && (options.threads = arg2),
      options.threads !== state.threads || options.draft !== state.draft)
    ) {
      let items = [];
      for (let value of options.threads) value.status === `open` && items.push(value);
      items.sort((left, right) => left.createdAt.localeCompare(right.createdAt));
      options.openThreads = items;
      options.canvasThreads = options.draft ? [...items, fan(options.draft)] : items;
    }
    if (
      (options.threads !== state.threads &&
        (options.unreadThreadKeys = this.backend.unreadThreadKeys(options.threads)),
      options.selectedThreadKey != null)
    ) {
      let value = false;
      for (let value2 of options.canvasThreads)
        if (value2.key === options.selectedThreadKey) {
          value = true;
          break;
        }
      value || (options.selectedThreadKey = void 0);
    }
    this.state = options;
    this.emit(`change`);
  }
  rebuild(value = {}) {
    this.setState(value, pan(this.serverThreads, this.pending, this.backend.author));
  }
  runPendingRefresh() {
    this.needsRefresh && !this.refreshPromise && ((this.needsRefresh = false), this.refresh());
  }
  async load() {
    this.setState({
      loadState: 0,
      loadError: void 0,
    });
    let writeGeneration = this.writeGeneration;
    try {
      let value = await this.backend.listThreads();
      if (this.writeGeneration !== writeGeneration) {
        this.needsRefresh = true;
        this.setState({
          loadState: 1,
        });
        return;
      }
      let items = [];
      for (let value2 of value) {
        let id2 = value2.id;
        id2 != null &&
          items.push({
            ...value2,
            key: this.keyById.get(id2) ?? id2,
          });
      }
      this.serverThreads = items;
      this.rebuild({
        loadState: 1,
      });
    } catch (error) {
      threadStoreLogger.error(`[ShareComments] failed to load threads`, String(error));
      this.setState({
        loadState: 2,
        loadError: cin(
          error,
          j4().formatMessage({
            id: `comments.panel.loadFailedDetail`,
            defaultMessage: `Failed to load comments`,
          }),
        ),
      });
    }
  }
  select(arg1) {
    let draft = this.state.draft;
    draft && arg1 !== draft.key
      ? this.setState({
          selectedThreadKey: arg1,
          draft: void 0,
        })
      : this.setState({
          selectedThreadKey: arg1,
        });
  }
  hover(arg1) {
    this.state.hoveredThreadKey !== arg1 &&
      this.setState({
        hoveredThreadKey: arg1,
      });
  }
  unhover(arg1) {
    this.state.hoveredThreadKey === arg1 &&
      this.setState({
        hoveredThreadKey: void 0,
      });
  }
  setDraft(arg1) {
    if (arg1) {
      let options = {
        key: crypto.randomUUID(),
        target: arg1,
      };
      this.setState({
        draft: options,
        selectedThreadKey: options.key,
      });
    } else
      this.setState({
        draft: void 0,
      });
  }
  moveDraft(arg1) {
    let draft = this.state.draft;
    draft != null &&
      this.setState({
        draft: {
          key: draft.key,
          target: arg1,
        },
      });
  }
  createThread(arg1) {
    let result = crypto.randomUUID();
    this.enqueue(
      {
        kind: 0,
        key: result,
        threadKey: result,
        state: CF.Queued,
        error: void 0,
        createdAt: new Date().toISOString(),
        target: arg1.target,
        body: arg1.body,
        attachmentIds: arg1.attachmentIds,
        draftToken: arg1.draftToken,
      },
      {
        draft: void 0,
        selectedThreadKey: void 0,
      },
    );
  }
  reply(arg1) {
    this.enqueue({
      kind: 1,
      key: crypto.randomUUID(),
      threadKey: arg1.threadKey,
      state: CF.Queued,
      error: void 0,
      createdAt: new Date().toISOString(),
      body: arg1.body,
      attachmentIds: arg1.attachmentIds,
      draftToken: arg1.draftToken,
    });
  }
  moveThread(arg1) {
    this.enqueue({
      kind: 2,
      key: crypto.randomUUID(),
      threadKey: arg1.threadKey,
      state: CF.Queued,
      error: void 0,
      createdAt: new Date().toISOString(),
      target: arg1.target,
    });
  }
  setThreadStatus(arg1) {
    this.enqueue({
      kind: 3,
      key: crypto.randomUUID(),
      threadKey: arg1.threadKey,
      state: CF.Queued,
      error: void 0,
      createdAt: new Date().toISOString(),
      status: arg1.status,
    });
  }
  retry(arg1) {
    let result = this.findMutation(arg1);
    result &&
      result.state === CF.Failed &&
      (this.updateMutation(arg1, {
        state: CF.Queued,
        error: void 0,
      }),
      this.pump());
  }
  discard(arg1) {
    let result = this.findMutation(arg1);
    result && result.state === CF.Failed && (this.removeMutation(arg1), this.pump());
  }
  enqueue(arg1, value = {}) {
    this.pending = [...this.pending, arg1];
    this.rebuild(value);
    this.pump();
  }
  findMutation(arg1) {
    for (let value of this.pending) if (value.key === arg1) return value;
  }
  updateMutation(arg1, arg2) {
    let items = [];
    for (let value of this.pending)
      value.key === arg1
        ? items.push({
            ...value,
            ...arg2,
          })
        : items.push(value);
    this.pending = items;
    this.rebuild();
  }
  removeMutation(arg1) {
    let items = [];
    for (let value of this.pending) value.key !== arg1 && items.push(value);
    this.pending = items;
    this.rebuild();
  }
  serverIdFor(arg1) {
    for (let value of this.serverThreads) if (value.key === arg1) return value.id;
  }
  createFor(arg1) {
    for (let value of this.pending) if (value.kind === 0 && value.threadKey === arg1) return value;
  }
  nextSendable() {
    for (let value of this.pending) {
      if (value.state !== CF.Queued) continue;
      if (value.kind === 0 || this.serverIdFor(value.threadKey) != null) return value;
      let result = this.createFor(value.threadKey);
      (result && result.state !== CF.Failed) || this.fail(value, Error(uan));
    }
  }
  fail(arg1, arg2) {
    let result = cin(
      arg2,
      j4().formatMessage({
        id: `comments.toast.updateFailed`,
        defaultMessage: `Failed to update comment`,
      }),
    );
    switch (
      (threadStoreLogger.error(`[ShareComments] mutation failed`, arg1.kind, String(arg2)), arg1.kind)
    ) {
      case 0:
      case 1:
        this.updateMutation(arg1.key, {
          state: CF.Failed,
          error: result,
        });
        break;
      case 2:
      case 3:
        (this.removeMutation(arg1.key), Qj.error(result));
        break;
      default: {
        let value = arg1;
        threadStoreLogger.error(`Unhandled comment mutation`, value);
      }
    }
  }
  pump() {
    if (this.sending) return;
    let result = this.nextSendable();
    result &&
      ((this.sending = true),
      this.updateMutation(result.key, {
        state: CF.Sending,
        error: void 0,
      }),
      this.send(result)
        .then(
          () => {
            this.removeMutation(result.key);
          },
          (result2) => {
            this.fail(result, result2);
          },
        )
        .finally(() => {
          this.sending = false;
          this.writeGeneration += 1;
          this.pump();
          this.runPendingRefresh();
        }));
  }
  requireServerId(arg1) {
    let result = this.serverIdFor(arg1);
    if (result == null) throw Error(uan);
    return result;
  }
  replaceServerThread(arg1, arg2) {
    let items = [];
    for (let value of this.serverThreads)
      value.key === arg1
        ? items.push({
            ...arg2,
            key: arg1,
          })
        : items.push(value);
    this.serverThreads = items;
  }
  async send(arg1) {
    switch (arg1.kind) {
      case 0: {
        let value = await this.backend.createThread({
          target: arg1.target,
          body: arg1.body,
          attachmentIds: arg1.attachmentIds,
          draftToken: arg1.draftToken,
        });
        value.id != null && this.keyById.set(value.id, arg1.threadKey);
        this.serverThreads = [
          ...this.serverThreads,
          {
            ...value,
            key: arg1.threadKey,
          },
        ];
        break;
      }
      case 1: {
        let result = this.requireServerId(arg1.threadKey),
          value = await this.backend.reply({
            threadId: result,
            body: arg1.body,
            attachmentIds: arg1.attachmentIds,
            draftToken: arg1.draftToken,
          }),
          items = [];
        for (let value2 of this.serverThreads)
          value2.key === arg1.threadKey
            ? items.push({
                ...value2,
                updatedAt: value.createdAt,
                comments: [...value2.comments, value],
              })
            : items.push(value2);
        this.serverThreads = items;
        break;
      }
      case 2: {
        let result = this.requireServerId(arg1.threadKey),
          value = await this.backend.moveThread({
            threadId: result,
            target: arg1.target,
          });
        this.replaceServerThread(arg1.threadKey, value);
        break;
      }
      case 3: {
        let result = this.requireServerId(arg1.threadKey),
          value = await this.backend.setThreadStatus({
            threadId: result,
            status: arg1.status,
          });
        this.replaceServerThread(arg1.threadKey, value);
        break;
      }
      default: {
        let value = arg1;
        threadStoreLogger.error(`Unhandled comment mutation`, value);
      }
    }
  }
};
var han = class {
  constructor(arg1) {
    this.store = arg1;
  }
  async load() {
    await this.store.refresh();
    return gan(this.store.getState());
  }
  current() {
    let state = this.store.getState();
    return state.loadState === AF.Loading ? void 0 : gan(state);
  }
  canPost() {
    return !!this.store.backend.author?.displayName.trim();
  }
  canResolve() {
    return this.store.backend.canManageThreads;
  }
  async reply(arg1, arg2) {
    let value = await this.store.backend.reply({
      threadId: arg1,
      body: arg2,
    });
    await this.store.refresh();
    return value;
  }
  async setStatus(arg1, arg2) {
    await this.store.backend.setThreadStatus({
      threadId: arg1,
      status: arg2,
    });
    await this.store.refresh();
  }
  async create(arg1, arg2) {
    let { id: id2 } = await this.store.backend.createThread({
      target: arg1,
      body: arg2,
    });
    if (id2 == null) throw Error(`The server didn't return the new thread.`);
    await this.store.refresh();
    return {
      id: id2,
    };
  }
  async fetchImage(arg1, arg2) {
    return kin(
      await ean({
        backend: this.store.backend,
        attachment: arg1,
        fileName: arg2,
      }),
      arg2,
    );
  }
};
function gan(arg1) {
  let items = [];
  for (let value of arg1.threads) yan(value) && items.push(_an(value));
  return {
    availability: van(arg1),
    threads: items,
  };
}

function _an(arg1) {
  let items = [];
  for (let value of arg1.comments) value.pending ?? items.push(value);
  return items.length === arg1.comments.length
    ? arg1
    : {
        ...arg1,
        comments: items,
      };
}

function van(arg1) {
  switch (arg1.shareStatus) {
    case bF.Checking:
      return `loading`;
    case bF.SignedOut:
      return `session-rejected`;
    case bF.NotShared:
      return `not-shared`;
    case bF.Shared:
      return arg1.loadState === AF.Failed ? `failed` : `ready`;
    default: {
      let shareStatus = arg1.shareStatus;
      throw Error(`Unhandled share status ${shareStatus}.`);
    }
  }
}

function yan(arg1) {
  return arg1.id != null && arg1.pending == null;
}

var jF = `pencil.shareLinks.v2`;
var MF = new Qe.default();
function NF(arg1) {
  if (arg1)
    try {
      let item = localStorage.getItem(jF);
      if (!item) return;
      let value = JSON.parse(item)[arg1];
      return !value ||
        typeof value.shareId != `string` ||
        (value.shareUrl != null && typeof value.shareUrl != `string`)
        ? void 0
        : value;
    } catch {
      return;
    }
}

function ban(arg1, arg2) {
  return !arg1?.shareId || !arg1.sharedRootContentSha256 || !arg2
    ? false
    : arg2 !== arg1.sharedRootContentSha256;
}

function xan(arg1) {
  if (arg1)
    try {
      let item = localStorage.getItem(jF);
      if (!item) return;
      let result = JSON.parse(item);
      delete result[arg1];
      localStorage.setItem(jF, JSON.stringify(result));
      MF.emit(`change`, arg1);
    } catch {}
}

function San(arg1, arg2) {
  if (arg1)
    try {
      let item = localStorage.getItem(jF),
        value = item ? JSON.parse(item) : {},
        options = {
          ...value[arg1],
          ...arg2,
          shareId: arg2.shareId,
          ...(arg2.lastSeenPath
            ? {
                lastSeenPath: va(arg2.lastSeenPath),
              }
            : {}),
        };
      arg2.shareUrl || delete options.shareUrl;
      value[arg1] = options;
      localStorage.setItem(jF, JSON.stringify(value));
      MF.emit(`change`, arg1);
    } catch {}
}

// Local documents keep their comments in this browser profile instead of
// Pen's share service. Comments work without an account and stay on this PC.
var localCommentsKey = `pencil.localComments.v1`;
var localIdentityKey = `pencil.shareComments.identity.v1`;
function readLocalIdentity() {
  try {
    let value = JSON.parse(localStorage.getItem(localIdentityKey) || `null`);
    if (value && typeof value.authorToken == `string` && value.authorToken.length >= 16)
      return {
        displayName: typeof value.displayName == `string` ? value.displayName : ``,
        authorToken: value.authorToken,
      };
  } catch {}
  let result = {
    displayName: ``,
    authorToken: crypto.randomUUID().replace(/-/g, ``),
  };
  writeLocalIdentity(result);
  return result;
}
function writeLocalIdentity(arg1) {
  try {
    localStorage.setItem(localIdentityKey, JSON.stringify(arg1));
  } catch {}
}
function readLocalComments(arg1) {
  try {
    let value = JSON.parse(localStorage.getItem(localCommentsKey) || `{}`);
    let result = value?.[arg1];
    return Array.isArray(result) ? result : [];
  } catch {
    return [];
  }
}
function writeLocalComments(arg1, arg2) {
  try {
    let value = JSON.parse(localStorage.getItem(localCommentsKey) || `{}`);
    if (!value || typeof value != `object`) value = {};
    arg2.length === 0 ? delete value[arg1] : (value[arg1] = arg2);
    localStorage.setItem(localCommentsKey, JSON.stringify(value));
  } catch {}
}

var Can = class extends din {
  constructor(arg1) {
    super();
    this.canManageThreads = true;
    this.canApplyComments = true;
    this.needsDisplayName = true;
    this.tracksUnread = true;
    this.canAttachFromWorkspace = true;
    this.sceneManager = void 0;
    this._shareStatus = bF.Checking;
    this.lastSeenAt = void 0;
    this.draftShare = void 0;
    this.sessionManager = arg1;
    this.identity = readLocalIdentity();
  }
  get shareStatus() {
    return this._shareStatus;
  }
  get fileToken() {
    let sceneManager = this.sceneManager;
    if (sceneManager != null && sceneManager.documentLoadState === lw.Ready)
      return sceneManager.fileManager.fileToken;
  }
  get author() {
    let user = this.sessionManager.session?.user;
    if (user) {
      let value = user.realName?.trim();
      return value
        ? {
            displayName: value,
            userId: user.id,
          }
        : {
            displayName: min(user.email),
            userId: user.id,
          };
    }
    return {
      displayName: this.identity.displayName,
      authorToken: this.identity.authorToken,
    };
  }
  setDisplayName(arg1) {
    let value = String(arg1 ?? ``).trim();
    if (value === ``) return;
    this.identity = {
      ...this.identity,
      displayName: min(value),
    };
    writeLocalIdentity(this.identity);
    this.emit(`change`);
  }
  isOwnComment(arg1) {
    if (arg1.pending != null) return true;
    let user = this.sessionManager.session?.user;
    if (user) return arg1.author.userId === user.id;
    return arg1.author.authorToken === this.identity.authorToken;
  }
  unreadThreadKeys(arg1) {
    return bin({
      threads: arg1,
      lastSeenAt: this.lastSeenAt,
      userId: this.sessionManager.session?.user.id,
    });
  }
  markCommentsSeen() {
    if (!this.fileToken) return;
    let result = new Date().toISOString();
    yin(this.fileToken, result);
    this.lastSeenAt = result;
    this.emit(`change`);
  }
  start(arg1) {
    this.sceneManager = arg1;
    let handleAction = () => {
      let fileToken = this.fileToken;
      this.lastSeenAt = fileToken ? vin(fileToken) : void 0;
      this.setShareStatus(fileToken ? bF.Shared : bF.Checking);
      this.emit(`invalidate`);
    };
    handleAction();
    arg1.eventEmitter.on(`document-load-state-changed`, handleAction);
    return () => {
      arg1.eventEmitter.off(`document-load-state-changed`, handleAction);
      this.setShareStatus(bF.Checking);
      this.sceneManager = void 0;
    };
  }
  setShareStatus(arg1) {
    this._shareStatus !== arg1 && ((this._shareStatus = arg1), this.emit(`change`));
  }
  localComment(arg1) {
    return {
      id: crypto.randomUUID(),
      body: String(arg1 ?? ``),
      author: this.author ?? {
        displayName: ``,
      },
      createdAt: new Date().toISOString(),
      reactions: [],
      references: [],
    };
  }
  localThreads() {
    let fileToken = this.fileToken;
    if (!fileToken) throw new sin(xF.checkingShare);
    return {
      fileToken,
      threads: readLocalComments(fileToken),
    };
  }
  localFind(arg1, arg2) {
    let result = arg1.threads.find((item) => item.id === arg2);
    if (!result) throw Error(`The comment thread was not found`);
    return result;
  }
  async resolveAttachmentAuth() {
    return {
      kind: `anonymous`,
      webHostName: `https://pen.dev`,
      shareToken: ``,
      authorToken: this.identity.authorToken,
    };
  }
  async listThreads() {
    let fileToken = this.fileToken;
    if (!fileToken) return (this.setShareStatus(bF.Checking), []);
    this.setShareStatus(bF.Shared);
    return readLocalComments(fileToken).map(wF);
  }
  async createThread(arg1) {
    let { fileToken, threads } = this.localThreads();
    let now = new Date().toISOString();
    let thread = {
      id: crypto.randomUUID(),
      shareVersion: 0,
      target: gD(arg1.target),
      status: `open`,
      kind: `comment`,
      createdAt: now,
      updatedAt: now,
      comments: [this.localComment(arg1.body)],
    };
    writeLocalComments(fileToken, [...threads, thread]);
    this.setShareStatus(bF.Shared);
    return wF(thread);
  }
  async reply(arg1) {
    let { fileToken, threads } = this.localThreads();
    let thread = this.localFind({ threads }, arg1.threadId);
    let comment = this.localComment(arg1.body);
    thread.comments = [...thread.comments, comment];
    thread.updatedAt = comment.createdAt;
    writeLocalComments(fileToken, threads);
    return comment;
  }
  async moveThread(arg1) {
    let { fileToken, threads } = this.localThreads();
    let thread = this.localFind({ threads }, arg1.threadId);
    thread.target = gD(arg1.target);
    thread.updatedAt = new Date().toISOString();
    writeLocalComments(fileToken, threads);
    return wF(thread);
  }
  async setThreadStatus(arg1) {
    let { fileToken, threads } = this.localThreads();
    let thread = this.localFind({ threads }, arg1.threadId);
    thread.status = arg1.status;
    thread.updatedAt = new Date().toISOString();
    writeLocalComments(fileToken, threads);
    return wF(thread);
  }
};
function PF(arg1) {
  return {
    baseUrl: apiHostName,
    authToken: arg1,
  };
}

var WebHostContext = (0, React.createContext)(void 0);

export { AF, Can, NF, San, WebHostContext, ban, han, man, xan };
