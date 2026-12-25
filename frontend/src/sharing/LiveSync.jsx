import {
  CL,
  DialogDescriptionSlot,
  Fan,
  Ian,
  IpcSingleton,
  Jan,
  LF,
  Logger,
  Mu,
  Qj,
  RF,
  React,
  SL,
  SceneShareDialog,
  ShareModalContext,
  ShareStateProvider,
  ShareStatusPanel,
  Tfn,
  Uan,
  VS,
  Wan,
  Zan,
  apiHostName,
  cM,
  ha,
  j4,
  lw,
  platform,
  qan,
  useAnalytics,
  useOptionalSceneManager,
  zi,
} from "../runtime.js";

var liveShareSyncLogger = new Logger(`editor:live-share-sync`);
var nmn = 3e3;
var rmn = 3e5;
var imn = 3;
var amn = 300;
var omn = class {
  constructor(arg1) {
    this.disposed = false;
    this.dirty = false;
    this.running = false;
    this.suspended = false;
    this.recreatedShare = false;
    this.failedPublishes = 0;
    this.reportedPublishFailure = false;
    this.syncState = `pending`;
    this.lastPreviewAt = 0;
    this.agentsWereRunning = false;
    this.options = arg1;
    this.role = arg1.role ?? 0;
    this.onDocumentModified = () => this.handleDocumentModified();
    this.onDidSignIn = () => {
      this.suspended = false;
      this.schedule({
        immediate: true,
      });
    };
    this.onAgentActivityChanged = () => this.handleAgentActivityChanged();
    arg1.sceneManager.eventEmitter.on(`document-modified`, this.onDocumentModified);
    IpcSingleton.getIPC().on(`did-sign-in`, this.onDidSignIn);
    this.ensureAgentActivitySubscription();
    this.ready = this.restorePersistedShare();
  }
  dispose() {
    this.disposed = true;
    this.debounceTimer !== void 0 && (clearTimeout(this.debounceTimer), (this.debounceTimer = void 0));
    this.chatUnsubscribe?.();
    this.chatUnsubscribe = void 0;
    this.options.sceneManager.eventEmitter.off(`document-modified`, this.onDocumentModified);
    IpcSingleton.getIPC().off(`did-sign-in`, this.onDidSignIn);
  }
  getSyncState() {
    return this.syncState;
  }
  setSyncState(arg1) {
    this.syncState !== arg1 && ((this.syncState = arg1), this.options.onSyncStateChanged?.(arg1));
  }
  resolveAgentActivity() {
    if (this.options.getAgentActivity) return this.options.getAgentActivity();
    let chatManager = this.options.sceneManager.chatManager;
    if (chatManager)
      return {
        subscribe: chatManager.subscribe,
        isAnyAgentRunning: () =>
          Array.from(chatManager.conversations.values()).some((item) => item.isRunning),
      };
  }
  ensureAgentActivitySubscription() {
    if (this.chatUnsubscribe || this.disposed) return;
    let result = this.resolveAgentActivity();
    result &&
      ((this.agentsWereRunning = result.isAnyAgentRunning()),
      (this.chatUnsubscribe = result.subscribe(this.onAgentActivityChanged)));
  }
  areAgentsRunning() {
    this.ensureAgentActivitySubscription();
    return this.resolveAgentActivity()?.isAnyAgentRunning() ?? false;
  }
  handleDocumentModified() {
    this.disposed ||
      this.suspended ||
      ((this.dirty = true),
      !this.running && this.syncState !== `synced` && this.setSyncState(`pending`),
      this.areAgentsRunning() ? this.clearDebounceTimer() : this.schedule());
  }
  handleAgentActivityChanged() {
    if (this.disposed || this.suspended) return;
    let result = this.areAgentsRunning(),
      agentsWereRunning = this.agentsWereRunning;
    this.agentsWereRunning = result;
    !agentsWereRunning && result
      ? this.clearDebounceTimer()
      : agentsWereRunning &&
        !result &&
        this.dirty &&
        this.schedule({
          immediate: true,
        });
  }
  clearDebounceTimer() {
    this.debounceTimer !== void 0 && (clearTimeout(this.debounceTimer), (this.debounceTimer = void 0));
  }
  schedule(arg1) {
    this.disposed ||
      this.suspended ||
      ((this.dirty = true),
      !this.running && this.syncState !== `synced` && this.setSyncState(`pending`),
      this.clearDebounceTimer(),
      (arg1?.immediate || !this.areAgentsRunning()) &&
        (arg1?.immediate
          ? this.flushPendingPublish()
          : (this.debounceTimer = setTimeout(() => {
              this.debounceTimer = void 0;
              this.flushPendingPublish();
            }, nmn))));
  }
  scheduleRetry(value = nmn) {
    this.disposed ||
      this.suspended ||
      ((this.dirty = true),
      !this.running && this.syncState !== `synced` && this.setSyncState(`pending`),
      this.clearDebounceTimer(),
      (this.debounceTimer = setTimeout(() => {
        this.debounceTimer = void 0;
        this.flushPendingPublish();
      }, value)));
  }
  markSyncedIfClean() {
    this.dirty ? this.setSyncState(`pending`) : this.setSyncState(`synced`);
  }
  async restorePersistedShare() {
    let value = await this.options.loadPersistedMeta?.();
    value?.shareId &&
      (this.options.setShareUploadTask((arg1) => ({
        ...arg1,
        status: arg1.status === `idle` ? `complete` : arg1.status,
        progress: arg1.status === `idle` ? 100 : arg1.progress,
        shareId: value.shareId,
        shareToken: value.shareToken,
        shareUrl: value.shareUrl,
        mode: arg1.mode ?? `live`,
      })),
      (this.shareId = value.shareId),
      (this.lastFingerprint = value.fingerprint));
    this.schedule({
      immediate: true,
    });
  }
  clearOrphanInProgressUpload(arg1) {
    liveShareSyncLogger.warn(`[LiveShareSync]`, arg1);
    Mu(Error(arg1), {
      tags: {
        component: `LiveShareSync`,
        operation: `in-progress-watchdog`,
      },
    });
    this.options.setShareUploadTask((arg12) =>
      LF(arg12)
        ? {
            ...arg12,
            status: arg12.shareUrl ? `complete` : `idle`,
            progress: arg12.shareUrl ? 100 : 0,
            errorMessage: void 0,
          }
        : arg12,
    );
  }
  async flushPendingPublish() {
    if ((await this.ready, this.disposed || this.running || !this.dirty || this.areAgentsRunning()))
      return;
    if (LF(this.options.getShareUploadTask())) {
      if (
        (this.inProgressBlockedAt === void 0 && (this.inProgressBlockedAt = Date.now()),
        Date.now() - this.inProgressBlockedAt < 3e5)
      ) {
        this.scheduleRetry();
        return;
      }
      this.clearOrphanInProgressUpload(`Share upload task stuck in progress; clearing for retry`);
      this.inProgressBlockedAt = void 0;
    } else this.inProgressBlockedAt = void 0;
    if (this.role === 1 && !this.shareId) {
      this.suspend(Error(`Editor role needs a persisted shareId`));
      return;
    }
    this.running = true;
    this.dirty = false;
    this.setSyncState(`publishing`);
    let value = false;
    try {
      let token = (await IpcSingleton.getIPC().request(`get-session`))?.token;
      if (!token) {
        this.dirty = true;
        value = true;
        this.setSyncState(`waiting-for-sign-in`);
        return;
      }
      let result = this.options.sceneManager.fileManager.draftSnapshot(),
        { fingerprint, hashed } = await Uan(result),
        result2 = Date.now(),
        value2 = this.lastPreviewAt === 0 || result2 - this.lastPreviewAt >= 3e5;
      if (
        this.shareId &&
        this.lastFingerprint !== void 0 &&
        fingerprint === this.lastFingerprint &&
        !value2
      ) {
        this.failedPublishes = 0;
        this.reportedPublishFailure = false;
        this.markSyncedIfClean();
        return;
      }
      let decodedPath = Zan(result).document.decodedPath,
        fileToken = this.options.sceneManager.fileManager.fileToken;
      if (!fileToken) {
        liveShareSyncLogger.warn(`[LiveShareSync] Missing fileToken; skipping publish`);
        this.dirty = true;
        this.setSyncState(`pending`);
        return;
      }
      let value3 = await qan({
        params: {
          draft: result,
          documentPath: decodedPath,
          fileToken,
          ...(this.role === 0
            ? {
                sourcePathAtShare: decodedPath,
              }
            : {}),
          ...(this.shareId
            ? {
                shareId: this.shareId,
              }
            : {}),
          ...(this.options.workspaceId && !this.shareId
            ? {
                workspaceId: this.options.workspaceId,
              }
            : {}),
          includePreview: value2,
          mode: `live`,
          snapshotShareOutcome: this.shareId ? `updated` : `created`,
          precomputedHashed: hashed,
        },
        sceneManager: this.options.sceneManager,
        token,
        backendHostname: this.options.backendHostname,
        setShareUploadTask: this.options.setShareUploadTask,
        awaitCompletion: true,
        onBackgroundError: (event) => {
          liveShareSyncLogger.warn(`[LiveShareSync]`, event);
        },
      });
      this.shareId = value3.shareId;
      this.lastFingerprint = fingerprint;
      this.recreatedShare = false;
      this.failedPublishes = 0;
      this.reportedPublishFailure = false;
      value2 && (this.lastPreviewAt = Date.now());
      await this.persistShareMeta(value3, fingerprint);
      this.markSyncedIfClean();
    } catch (error) {
      liveShareSyncLogger.warn(
        `[LiveShareSync] publish failed`,
        error instanceof Error ? error.message : String(error),
      );
      this.options.setShareUploadTask((arg1) =>
        LF(arg1)
          ? {
              ...arg1,
              status: arg1.shareUrl ? `complete` : `idle`,
              progress: arg1.shareUrl ? 100 : 0,
              errorMessage: void 0,
            }
          : arg1,
      );
      error instanceof RF
        ? error.status === 401
          ? ((this.dirty = true), (value = true), this.setSyncState(`waiting-for-sign-in`))
          : error.status === 404 && this.role === 0 && !this.recreatedShare
            ? ((this.recreatedShare = true),
              (this.shareId = void 0),
              (this.lastFingerprint = void 0),
              (this.dirty = true),
              this.setSyncState(`pending`))
            : this.role === 1 && (error.status === 403 || error.status === 404)
              ? this.loseEditAccess(error)
              : [400, 403, 404].includes(error.status)
                ? this.suspend(error)
                : ((this.dirty = true), this.failedPublishes++, this.setSyncState(`pending`))
        : ((this.dirty = true),
          this.failedPublishes++,
          this.setSyncState(`pending`),
          this.reportedPublishFailure ||
            ((this.reportedPublishFailure = true),
            Mu(error, {
              tags: {
                component: `LiveShareSync`,
                operation: `publish`,
              },
            })));
    } finally {
      this.running = false;
      !this.dirty ||
        this.disposed ||
        value ||
        this.suspended ||
        this.areAgentsRunning() ||
        (this.failedPublishes > 0
          ? this.scheduleRetry(Math.min(nmn * 2 ** (this.failedPublishes - 1), rmn))
          : this.schedule());
    }
  }
  suspend(arg1) {
    this.suspended = true;
    this.setSyncState(`error`);
    liveShareSyncLogger.warn(`[LiveShareSync] suspending auto-publish`, arg1.message);
    Mu(arg1, {
      tags: {
        component: `LiveShareSync`,
        operation: `publish`,
      },
    });
  }
  loseEditAccess(arg1) {
    this.suspended = true;
    this.setSyncState(`edit-access-lost`);
    liveShareSyncLogger.warn(`[LiveShareSync] edit access lost`, arg1.message);
    Qj.error(
      j4().formatMessage({
        id: `cloudSync.toast.editAccessLost`,
        defaultMessage: `You no longer have edit access; your local changes are kept`,
      }),
    );
  }
  async persistShareMeta(arg1, arg2) {
    let persistMeta = this.options.persistMeta;
    if (!persistMeta) return;
    let options = {
        shareId: arg1.shareId,
        shareToken: arg1.shareToken,
        shareUrl: arg1.shareUrl,
        fingerprint: arg2,
        ...(arg1.sharedRootContentSha256
          ? {
              sharedRootContentSha256: arg1.sharedRootContentSha256,
            }
          : {}),
        ...(this.dirty
          ? {
              pendingLocalChanges: true,
            }
          : {}),
      },
      value;
    for (let number = 1; number <= imn; number++)
      try {
        await persistMeta(options);
        return;
      } catch (error) {
        value = error;
        number < imn && (await new Promise((arg12) => setTimeout(arg12, amn * number)));
      }
    liveShareSyncLogger.warn(
      `[LiveShareSync] failed to persist share meta`,
      value instanceof Error ? value.message : String(value),
    );
    Mu(value, {
      tags: {
        component: `LiveShareSync`,
        operation: `persist-meta`,
      },
      extra: {
        shareId: options.shareId,
        attempts: imn,
      },
    });
  }
};
var ShareControllerContext = (0, React.createContext)(null);
function cmn() {
  let context = React.useContext(ShareControllerContext);
  if (!context) throw Error(`useShareUpload must be used within ShareUploadProvider`);
  return context;
}

var lmn = 4e3;
function ShareController({
  sceneManager,
  needsActiveSession,
  isCloudSharingEnabled,
  currentWorkspace,
  autoPublishShares = false,
  shareRole,
  cloudDocument,
  children,
}) {
  let analytics = useAnalytics(),
    [uploadTask, setUploadTask] = React.useState({
      status: `idle`,
      progress: 0,
    }),
    [isShareDialogOpen, setIsShareDialogOpen] = React.useState(false),
    [liveShareSyncState, setLiveShareSyncState] = React.useState(void 0),
    ref = React.useRef(uploadTask.status),
    ref2 = React.useRef(`created`),
    ref3 = React.useRef(void 0),
    ref4 = React.useRef(uploadTask);
  ref4.current = uploadTask;
  let ref5 = React.useRef(void 0),
    value = !(!sceneManager || needsActiveSession);
  React.useEffect(() => {
    if (!autoPublishShares || !sceneManager || needsActiveSession) return;
    let iPC = IpcSingleton.getIPC(),
      value2 = new omn({
        sceneManager,
        backendHostname: apiHostName,
        setShareUploadTask: setUploadTask,
        getShareUploadTask: () => ref4.current,
        role: shareRole,
        workspaceId: currentWorkspace?.workspaceId,
        loadPersistedMeta: async () => {
          try {
            return await iPC.request(`get-local-share-meta`);
          } catch {
            return;
          }
        },
        persistMeta: async (arg1) => {
          await iPC.request(`set-local-share-meta`, arg1);
        },
        onSyncStateChanged: setLiveShareSyncState,
      });
    ref5.current = value2;
    setLiveShareSyncState(value2.getSyncState());
    return () => {
      ref5.current = void 0;
      value2.dispose();
      setLiveShareSyncState(void 0);
    };
  }, [autoPublishShares, sceneManager, needsActiveSession, shareRole, currentWorkspace?.workspaceId]);
  React.useEffect(() => {
    IpcSingleton.getIPC().notify(`share-upload-changed`, {
      inProgress: LF(uploadTask),
    });
  }, [uploadTask]);
  React.useEffect(() => {
    let value2 = ref.current,
      status = uploadTask.status,
      value3 = value2 === `creating` || value2 === `uploading` || value2 === `finalizing`;
    if (value2 !== status) {
      if (status === `complete` && value3) {
        if (
          (CL(analytics, SL.UploadFinished, {
            source: `editor`,
            shareId: uploadTask.shareId,
            mode: uploadTask.mode ?? `snapshot`,
          }),
          !platform.isBrowser && !autoPublishShares)
        ) {
          let shareUrl = uploadTask.shareUrl;
          if (shareUrl) {
            let value4 = ref3.current,
              value5 = value4 == null ? shareUrl : ha(shareUrl, value4);
            (async () => {
              (await Tfn(value5, {
                snapshotOutcome: ref2.current,
              })) &&
                CL(analytics, SL.LinkCopied, {
                  source: `editor-dialog`,
                  shareId: uploadTask.shareId,
                });
            })();
          }
        }
      } else
        status === `error` &&
          CL(analytics, SL.UploadFailed, {
            source: `editor`,
            shareId: uploadTask.shareId,
            errorMessage: uploadTask.errorMessage,
            mode: uploadTask.mode ?? `snapshot`,
          });
    }
    ref.current = status;
  }, [
    analytics,
    autoPublishShares,
    uploadTask.status,
    uploadTask.shareId,
    uploadTask.shareUrl,
    uploadTask.errorMessage,
    uploadTask.mode,
  ]);
  let callback = React.useCallback(() => {
    setUploadTask(Ian);
  }, []);
  React.useEffect(() => {
    if (uploadTask.status !== `error`) return;
    let result = setTimeout(() => {
      callback();
    }, lmn);
    return () => clearTimeout(result);
  }, [uploadTask.status, callback]);
  let callback2 = React.useCallback(() => {
      setUploadTask({
        status: `idle`,
        progress: 0,
      });
    }, []),
    callback3 = React.useCallback(
      async (arg1) => {
        if (LF(uploadTask)) throw Error(`A share upload is already in progress`);
        if (!sceneManager) throw Error(`Editor not ready`);
        try {
          ref2.current = arg1.snapshotShareOutcome ?? `created`;
          ref3.current = sceneManager.nodeToLink().getPath();
          setUploadTask({
            status: `creating`,
            progress: 0,
          });
          let { token } = await IpcSingleton.getIPC().request(`get-session`);
          if (!token) throw Error(`No session token available`);
          return (
            await qan({
              params: {
                ...arg1,
                workspaceId: arg1.workspaceId ?? (arg1.shareId ? void 0 : currentWorkspace?.workspaceId),
              },
              sceneManager,
              token,
              backendHostname: apiHostName,
              setShareUploadTask: setUploadTask,
              onBackgroundError: (event) => {
                Qj.error(event);
              },
            })
          ).shareUrl;
        } catch (error) {
          let value2 = error instanceof Error ? error.message : `Failed to create share link`;
          throw (
            setUploadTask((arg12) => ({
              ...arg12,
              status: `error`,
              progress: 0,
              errorMessage: value2,
              mode: arg12.mode ?? `snapshot`,
            })),
            error
          );
        }
      },
      [uploadTask, currentWorkspace?.workspaceId, sceneManager],
    ),
    callback4 = React.useCallback(async (arg1) => {
      let { token } = await IpcSingleton.getIPC().request(`get-session`);
      if (!token) throw Error(`No session token available`);
      return Fan({
        ...arg1,
        token,
        backendHostname: apiHostName,
      });
    }, []),
    callback5 = React.useCallback(
      async (arg1) => {
        let { token } = await IpcSingleton.getIPC().request(`get-session`);
        if (!token) throw Error(`No session token available`);
        await Jan({
          shareId: arg1.shareId,
          fileToken: arg1.fileToken,
          token,
          backendHostname: apiHostName,
        });
        callback2();
      },
      [callback2],
    ),
    callback6 = React.useCallback(async (arg1) => {
      let { token } = await IpcSingleton.getIPC().request(`get-session`);
      if (!token) throw Error(`No session token available`);
      return Wan({
        ...arg1,
        token,
        backendHostname: apiHostName,
      });
    }, []),
    callback7 = React.useCallback(() => {
      sceneManager &&
        (callback(),
        CL(analytics, SL.DialogOpened, {
          source: `editor`,
        }),
        setIsShareDialogOpen(true));
    }, [sceneManager, analytics, callback]);
  React.useEffect(() => {
    if (!sceneManager) return;
    let handleAction = (arg1) => {
      arg1 === VS.Share && callback7();
    };
    sceneManager.eventEmitter.on(`uiCommand`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`uiCommand`, handleAction);
    };
  }, [sceneManager, callback7]);
  let callback8 = React.useCallback(() => {
      CL(analytics, SL.DialogClosed, {
        source: `editor`,
      });
      setIsShareDialogOpen(false);
      callback();
    }, [analytics, callback]),
    memo = React.useMemo(
      () => ({
        uploadTask,
        currentWorkspace,
        onCreateShareUpload: callback3,
        onGetShareStatus: callback4,
        onDeleteShare: callback5,
        onUpdateShareAccess: callback6,
        onResetShareUploadTask: callback2,
      }),
      [uploadTask, currentWorkspace, callback3, callback4, callback5, callback6, callback2],
    ),
    memo2 = React.useMemo(
      () => ({
        shareUploadTask: uploadTask,
        openShareDialog: callback7,
        closeShareDialog: callback8,
        isShareDialogOpen,
        isCloudSharingEnabled,
        autoPublishShares,
        liveShareSyncState,
      }),
      [
        uploadTask,
        callback7,
        callback8,
        isShareDialogOpen,
        isCloudSharingEnabled,
        autoPublishShares,
        liveShareSyncState,
      ],
    );
  return (
    <ShareControllerContext.Provider value={memo2}>
      {children}
      {value && isShareDialogOpen && sceneManager ? (
        <DialogDescriptionSlot
          open={isShareDialogOpen}
          onOpenChange={(event) => {
            event || callback8();
          }}
        >
          <ShareModalContext.Provider
            value={{
              closeModal: callback8,
            }}
          >
            {cloudDocument ? (
              <ShareStatusPanel
                shareId={cloudDocument.shareId}
                link={cloudDocument.link}
                onGetShareStatus={callback4}
                onUpdateShareAccess={callback6}
              />
            ) : (
              <ShareStateProvider value={memo}>
                <SceneShareDialog sceneManager={sceneManager} />
              </ShareStateProvider>
            )}
          </ShareModalContext.Provider>
        </DialogDescriptionSlot>
      ) : null}
    </ShareControllerContext.Provider>
  );
}

function kL(arg1) {
  let callback = React.useCallback(
    (arg12) =>
      arg1 == null
        ? () => {}
        : (arg1.eventEmitter.on(`document-load-state-changed`, arg12),
          () => {
            arg1.eventEmitter.off(`document-load-state-changed`, arg12);
          }),
    [arg1],
  );
  return React.useSyncExternalStore(callback, () => arg1?.documentLoadState ?? lw.Opening);
}

function dmn(arg1) {
  switch (arg1) {
    case lw.Opening:
    case lw.Preparing:
      return false;
    case lw.Reopening:
    case lw.Ready:
      return true;
    default:
      throw Error(`Unhandled document load state: ${arg1}`);
  }
}

var AL = false;
var fmn = new Set([`pencil-welcome.pen`, `pencil-welcome-desktop.pen`]);
function pmn(arg1) {
  return arg1 ? fmn.has(arg1.toLowerCase()) : false;
}

function mmn(arg1) {
  return arg1 ? pmn(zi(arg1)) : false;
}

function hmn({ isWelcomeDocument, position }) {
  let optionalSceneManager = useOptionalSceneManager(),
    [value] = cM(`examplePromptsDismissed`),
    result = kL(optionalSceneManager),
    [state, setState] = React.useState(
      () =>
        AL || (optionalSceneManager !== void 0 && optionalSceneManager.scenegraph.getNodes().size > 2),
    ),
    value2 = platform.isVSCode || platform.isElectron;
  React.useEffect(() => {
    if (!value && optionalSceneManager) {
      let value3 = optionalSceneManager.scenegraph.getNodes().size > 2;
      AL = value3;
      setState(value3);
    }
  }, [value, optionalSceneManager]);
  React.useEffect(() => {
    if (!optionalSceneManager) return;
    let handleAction = () => {
      optionalSceneManager.scenegraph.getNodes().size <= 2 || ((AL = true), setState(true));
    };
    if ((handleAction(), !AL))
      return (
        optionalSceneManager.eventEmitter.on(`document-modified`, handleAction),
        () => {
          optionalSceneManager.eventEmitter.off(`document-modified`, handleAction);
        }
      );
  }, [optionalSceneManager]);
  React.useEffect(() => {
    if (!optionalSceneManager) return;
    let handleAction = () => {
        let value3 = optionalSceneManager.scenegraph.getNodes().size > 2;
        AL = value3;
        setState(value3);
      },
      handleAction2 = () => {
        optionalSceneManager.isOpeningDocument || handleAction();
      };
    optionalSceneManager.eventEmitter.on(`document-load-state-changed`, handleAction2);
    return () => {
      optionalSceneManager.eventEmitter.off(`document-load-state-changed`, handleAction2);
    };
  }, [optionalSceneManager]);
  return (
    !platform.isBrowser &&
    !value &&
    result === lw.Ready &&
    (isWelcomeDocument || ((position === `bottom-center` || value2) && !state))
  );
}

var gmn = `cubic-bezier(0.32, 0.72, 0, 1)`;
function jL(arg1, arg2) {
  let [state, setState] = React.useState(arg1);
  React.useEffect(() => {
    let result = setTimeout(() => setState(arg1), arg2);
    return () => clearTimeout(result);
  }, [arg1, arg2]);
  return state;
}

function _mn(arg1, arg2) {
  let result = jL(arg1, 180),
    result2 = jL(arg1, arg1 ? 0 : 600);
  return arg2
    ? {
        fullscreenLayout: result,
        lifted: arg1 || result2,
        fading: result !== arg1,
      }
    : {
        fullscreenLayout: arg1,
        lifted: arg1,
        fading: false,
      };
}

function vmn() {
  let iPC = IpcSingleton.getIPC(),
    [state, setState] = React.useState(false);
  React.useEffect(() => {
    platform.isElectron &&
      (iPC.request(`get-fullscreen`).then((result) => {
        setState(result);
      }),
      iPC.on(`fullscreen-change`, (arg1) => {
        setState(arg1);
      }));
  }, [iPC]);
  return state;
}

function ymn(arg1) {
  document.addEventListener(`fullscreenchange`, arg1);
  return () => document.removeEventListener(`fullscreenchange`, arg1);
}

function bmn() {
  return document.fullscreenElement != null;
}

function xmn() {
  return React.useSyncExternalStore(ymn, bmn);
}

var Smn = {
  locale: `en`,
  defaultLocale: `en`,
  messages: {},
};
function Cmn() {
  return Smn;
}

export { Cmn, ShareController, _mn, cmn, dmn, gmn, hmn, jL, kL, mmn, vmn, xmn };
