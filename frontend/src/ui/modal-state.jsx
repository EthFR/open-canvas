import {
  CL,
  Dfn,
  DialogDescriptionSlot,
  Efn,
  FormattedMessage,
  Gpn,
  LF,
  Lpn,
  Mfn,
  MissingFilesWarning,
  ModalTitle,
  NF,
  Npn,
  Pan,
  Qj,
  React,
  SL,
  San,
  ShareDialogBody,
  ShareDialogProvider,
  ShareModalContext,
  SharePanel,
  Tfn,
  WF,
  WebLoadingScreen,
  WorkspaceMismatchDialog,
  Xan,
  _fn,
  ban,
  cI,
  defineMessages,
  gfn,
  hL,
  hfn,
  j4,
  jsxRuntime,
  lL,
  mL,
  useAnalytics,
  useIntl,
  va,
  vfn,
  wL,
  xan,
  yfn,
  yon,
} from "../runtime.js";

function useModal() {
  let context = React.useContext(ShareModalContext);
  if (!context) throw Error(`useModal must be used within a ModalManager`);
  return context;
}

function ShareModal() {
  let [state, setState] = React.useState(null),
    ref = React.useRef(void 0),
    effectEvent = React.useEffectEvent((arg1, arg2) => {
      (state != null && state.open) ||
        ((ref.current = arg2?.onClose),
        setState({
          open: true,
          modal: arg1,
          escapeToClose: arg2?.escapeToClose ?? true,
        }));
    });
  React.useEffect(
    () => (
      wL.on(`openModal`, effectEvent),
      () => {
        wL.off(`openModal`, effectEvent);
      }
    ),
    [],
  );
  let callback = React.useCallback(() => {
    let value = ref.current;
    ref.current = void 0;
    value?.();
    setState(null);
  }, []);
  React.useEffect(() => {
    if (!state?.open) return;
    let handleAction = (arg1) => {
      arg1.key === `Escape` && state.escapeToClose && callback();
    };
    window.addEventListener(`keydown`, handleAction);
    return () => {
      window.removeEventListener(`keydown`, handleAction);
    };
  }, [state?.open, state?.escapeToClose, callback]);
  return state == null ? null : (
    <DialogDescriptionSlot open={state.open} onOpenChange={callback}>
      <ShareModalContext.Provider
        value={{
          closeModal: callback,
        }}
      >
        {state.modal}
      </ShareModalContext.Provider>
    </DialogDescriptionSlot>
  );
}

function Jpn(arg1, arg2, value = Lpn) {
  React.useEffect(() => {
    if (!arg1) return;
    let result = window.setTimeout(() => {
      arg2(false);
    }, value);
    return () => {
      window.clearTimeout(result);
    };
  }, [arg1, arg2, value]);
}

var DL = defineMessages({
  accessNotApplied: {
    id: `share.toast.accessNotApplied`,
    defaultMessage: `Share created, but access settings could not be applied`,
  },
  createFailed: {
    id: `share.toast.createFailed`,
    defaultMessage: `Failed to create share link`,
  },
  linkUnavailable: {
    id: `share.toast.linkUnavailable`,
    defaultMessage: `Share link is not available`,
  },
  waitForUpload: {
    id: `share.toast.waitForUpload`,
    defaultMessage: `Wait for the upload to finish before stopping sharing`,
  },
  noLongerShared: {
    id: `share.toast.noLongerShared`,
    defaultMessage: `This file is no longer shared.`,
  },
  stopSharingFailed: {
    id: `share.toast.stopSharingFailed`,
    defaultMessage: `Failed to stop sharing`,
  },
  moveFailed: {
    id: `share.toast.moveFailed`,
    defaultMessage: `Failed to move share`,
  },
});
function Ypn({
  sceneManager,
  snapshot,
  uploadTask,
  currentWorkspace,
  onCreateShareUpload,
  onGetShareStatus,
  onDeleteShare,
  onResetShareUploadTask,
  shareMode,
  storedShareId,
  hasStoredShareId,
  remoteShareStatus,
  isLoadingShareStatus,
  applyShareStatus,
  applyPendingShareAccess,
  clearStoredLinkState,
  setShowPathMismatchBanner,
  missingURIs,
  uploadState,
  hadChangesSinceLastShare,
}) {
  let analytics = useAnalytics(),
    {
      makePrivatePendingConfirm,
      moveSharePendingConfirm,
      setPhase,
      setIsSuccess,
      setUploadIsNewVersion,
      setMismatchStatus,
      setMissingURIs,
      setIsCreatingShareLink,
      setIsDeletingShare,
      setPersistedShareUrl,
      setShareMode,
      setMakePrivatePendingConfirm,
      setMoveSharePendingConfirm,
      setIsSyncingAccessAfterUpload,
    } = uploadState,
    memo = React.useMemo(
      () => ({
        setMoveSharePendingConfirm,
        setMismatchStatus,
        setPhase,
        setIsSuccess,
      }),
      [setIsSuccess, setMismatchStatus, setMoveSharePendingConfirm, setPhase],
    ),
    callback = React.useCallback(
      async (arg1, arg2) => {
        if (!snapshot?.documentPath || !snapshot?.fileToken)
          throw Error(`Snapshot document path is not available`);
        setPhase(`dependencies`);
        setIsSuccess(true);
        let value2 = arg1.shareMode === `new_version` && !!arg1.shareId;
        setUploadIsNewVersion(value2);
        value2 && setShowPathMismatchBanner(false);
        CL(analytics, SL.UploadRequested, {
          source: `editor`,
          isNewVersion: value2,
          shareId: value2 ? arg1.shareId : void 0,
          mode: `snapshot`,
        });
        try {
          setIsSyncingAccessAfterUpload(true);
          let value3 = await onCreateShareUpload({
            draft: snapshot.draft,
            documentPath: snapshot.documentPath,
            fileToken: snapshot.fileToken,
            sourcePathAtShare: snapshot.documentPath,
            shareId: arg1.shareId,
            workspaceId: arg1.workspaceId,
            skipAssetSources: arg2,
            snapshotShareOutcome: value2 && hadChangesSinceLastShare ? `updated` : `created`,
          });
          setPersistedShareUrl(value3);
          let value4 = NF(snapshot.fileToken)?.shareId?.trim();
          if (value4) {
            setShareMode(`new_version`);
            try {
              await applyPendingShareAccess?.(value4, {
                isNewShare: !value2,
              });
            } catch (error) {
              Qj.error(mL(error, j4().formatMessage(DL.accessNotApplied)));
            }
            applyShareStatus(
              await onGetShareStatus({
                shareId: value4,
                targetWorkspaceId: currentWorkspace?.workspaceId,
                hintPath: snapshot.documentPath,
              }),
              snapshot.documentPath,
            );
          }
        } catch (error) {
          throw (setIsSuccess(false), setUploadIsNewVersion(false), error);
        } finally {
          setIsSyncingAccessAfterUpload(false);
        }
      },
      [
        applyPendingShareAccess,
        applyShareStatus,
        currentWorkspace?.workspaceId,
        onCreateShareUpload,
        onGetShareStatus,
        analytics,
        setIsSuccess,
        setIsSyncingAccessAfterUpload,
        setPhase,
        setPersistedShareUrl,
        setShareMode,
        setUploadIsNewVersion,
        setShowPathMismatchBanner,
        snapshot,
        hadChangesSinceLastShare,
      ],
    ),
    callback2 = React.useCallback(
      async (arg1) => {
        if (!snapshot?.documentPath) throw Error(`Snapshot document path is not available`);
        let options = {
          shareId: hasStoredShareId ? storedShareId : void 0,
          workspaceId: hasStoredShareId ? void 0 : currentWorkspace?.workspaceId,
          shareMode,
        };
        if (hasStoredShareId) {
          if (isLoadingShareStatus) throw Error(`Still checking share link…`);
          if (remoteShareStatus?.shareId === storedShareId && remoteShareStatus.workspaceMismatch) {
            setMismatchStatus(remoteShareStatus);
            setPhase(`workspace_mismatch`);
            return;
          }
        }
        await callback(options, arg1);
      },
      [
        currentWorkspace?.workspaceId,
        hasStoredShareId,
        isLoadingShareStatus,
        remoteShareStatus,
        shareMode,
        setMismatchStatus,
        setPhase,
        snapshot?.documentPath,
        callback,
        storedShareId,
      ],
    ),
    callback3 = React.useCallback(async () => {
      setMakePrivatePendingConfirm(false);
      setIsCreatingShareLink(true);
      try {
        if (!snapshot) throw Error(`Snapshot is not available`);
        if (shareMode === `new_version` && !hasStoredShareId)
          throw Error(`No stored share link found for this document. Create a new share link first.`);
        let value2 = await sceneManager.fileManager.checkForMissingFiles(Xan(snapshot.draft));
        if (value2.length > 0) {
          setMissingURIs(value2);
          setPhase(`missing`);
          return;
        }
        (async () => {
          try {
            await callback2();
          } catch (error) {
            hL(error, j4().formatMessage(DL.createFailed));
          }
        })();
      } catch (error) {
        Qj.error(mL(error, j4().formatMessage(DL.createFailed)));
      } finally {
        setIsCreatingShareLink(false);
      }
    }, [
      hasStoredShareId,
      callback2,
      sceneManager.fileManager,
      setIsCreatingShareLink,
      setMakePrivatePendingConfirm,
      setMissingURIs,
      setPhase,
      shareMode,
      snapshot,
    ]),
    callback4 = React.useCallback(() => {
      !snapshot?.documentPath || !snapshot?.fileToken || !hasStoredShareId
        ? Qj.error(j4().formatMessage(DL.linkUnavailable))
        : LF(uploadTask)
          ? Qj.error(j4().formatMessage(DL.waitForUpload))
          : Efn(makePrivatePendingConfirm, setMakePrivatePendingConfirm, () => {
              (async () => {
                setIsDeletingShare(true);
                try {
                  await onDeleteShare({
                    shareId: storedShareId,
                    fileToken: snapshot.fileToken,
                  });
                  CL(analytics, SL.Deleted, {
                    source: `editor-dialog`,
                    shareId: storedShareId,
                  });
                  clearStoredLinkState();
                  setIsSuccess(false);
                  setUploadIsNewVersion(false);
                  Qj.success(j4().formatMessage(DL.noLongerShared), {
                    classNames: {
                      toast: `share-success-toast`,
                    },
                  });
                } catch (error) {
                  Qj.error(mL(error, j4().formatMessage(DL.stopSharingFailed)));
                } finally {
                  setIsDeletingShare(false);
                }
              })();
            });
    }, [
      clearStoredLinkState,
      hasStoredShareId,
      makePrivatePendingConfirm,
      onDeleteShare,
      analytics,
      setIsDeletingShare,
      setIsSuccess,
      setMakePrivatePendingConfirm,
      setUploadIsNewVersion,
      snapshot?.documentPath,
      snapshot?.fileToken,
      storedShareId,
      uploadTask,
    ]),
    callback5 = React.useCallback(() => {
      snapshot &&
        (async () => {
          try {
            await callback2(new Set(missingURIs.map((item) => item.toString())));
          } catch (error) {
            hL(error, j4().formatMessage(DL.createFailed));
          }
        })();
    }, [missingURIs, callback2, snapshot]),
    value = missingURIs.length > 0 ? new Set(missingURIs.map((item) => item.toString())) : void 0;
  return {
    createShareLink: callback3,
    handleMakePrivateClick: callback4,
    handleContinueShare: callback5,
    handleUploadToOriginalWorkspace: React.useCallback(() => {
      hasStoredShareId &&
        (Dfn(memo),
        setUploadIsNewVersion(true),
        (async () => {
          try {
            await callback(
              {
                shareId: storedShareId,
                shareMode: `new_version`,
              },
              value,
            );
          } catch (error) {
            hL(error, j4().formatMessage(DL.createFailed), () => {
              setIsSuccess(false);
            });
          }
        })());
    }, [hasStoredShareId, memo, setIsSuccess, setUploadIsNewVersion, value, callback, storedShareId]),
    handleMoveShareToCurrentWorkspace: React.useCallback(() => {
      snapshot?.documentPath &&
        snapshot?.fileToken &&
        hasStoredShareId &&
        Efn(moveSharePendingConfirm, setMoveSharePendingConfirm, () => {
          let fileToken = snapshot.fileToken,
            value2 = storedShareId;
          Dfn(memo);
          setUploadIsNewVersion(false);
          clearStoredLinkState();
          onResetShareUploadTask();
          (async () => {
            try {
              await onDeleteShare({
                shareId: value2,
                fileToken,
              });
              await callback(
                {
                  workspaceId: currentWorkspace?.workspaceId,
                  shareMode: `new_link`,
                },
                value,
              );
            } catch (error) {
              hL(error, j4().formatMessage(DL.moveFailed), () => {
                setIsSuccess(false);
              });
            }
          })();
        });
    }, [
      clearStoredLinkState,
      currentWorkspace?.workspaceId,
      hasStoredShareId,
      memo,
      moveSharePendingConfirm,
      onDeleteShare,
      onResetShareUploadTask,
      setIsSuccess,
      setMoveSharePendingConfirm,
      setUploadIsNewVersion,
      value,
      snapshot?.documentPath,
      snapshot?.fileToken,
      callback,
      storedShareId,
    ]),
  };
}

function Xpn({ fileToken, documentPath, targetWorkspaceId, onGetShareStatus }) {
  let [shareMode, setShareMode] = React.useState(`new_link`),
    [state, setState] = React.useState(``),
    [persistedShareUrl, setPersistedShareUrl] = React.useState(),
    [remoteShareStatus, setRemoteShareStatus] = React.useState(),
    [isLoadingShareStatus, setIsLoadingShareStatus] = React.useState(true),
    [showPathMismatchBanner, setShowPathMismatchBanner] = React.useState(false),
    value = fileToken ? NF(fileToken) : void 0,
    value2 = state.trim() || value?.shareId?.trim() || ``,
    value3 = value2 !== ``,
    callback = React.useCallback(() => {
      setRemoteShareStatus(void 0);
      setState(``);
      setPersistedShareUrl(void 0);
      setShareMode(`new_link`);
      setShowPathMismatchBanner(false);
    }, []),
    callback2 = React.useCallback(
      (arg1, arg2) => {
        if (arg1 instanceof Pan) {
          fileToken && xan(fileToken);
          callback();
          arg2.hadCachedShareId &&
            Qj.info(
              j4().formatMessage({
                id: `share.toast.previousLinkUnavailable`,
                defaultMessage: `Previous share link is no longer available`,
              }),
            );
          return;
        }
        arg2.hadCachedShareId || callback();
        let value4 =
          arg1 instanceof Error
            ? arg1.message
            : j4().formatMessage({
                id: `share.toast.statusFailed`,
                defaultMessage: `Failed to get share status`,
              });
        Qj.error(value4);
      },
      [callback, fileToken],
    ),
    callback3 = React.useCallback(
      (arg1, arg2) => {
        setRemoteShareStatus(arg1);
        setState(arg1.shareId);
        let value4 = arg1.hasReadyVersion ? arg1.shareUrl : void 0;
        setPersistedShareUrl(value4);
        setShareMode(arg1.hasReadyVersion ? `new_version` : `new_link`);
        setShowPathMismatchBanner(arg1.pathMismatch === true);
        fileToken &&
          San(fileToken, {
            shareId: arg1.shareId,
            shareUrl: value4,
            shareToken: arg1.shareToken,
            ...(arg2
              ? {
                  lastSeenPath: va(arg2),
                }
              : {}),
          });
      },
      [fileToken],
    );
  React.useEffect(() => {
    if (!fileToken) {
      setIsLoadingShareStatus(false);
      return;
    }
    let result = NF(fileToken),
      value4 = result?.shareId?.trim(),
      value5 = documentPath;
    if (value4) {
      setState(value4);
      setShareMode(result?.shareUrl ? `new_version` : `new_link`);
      let value8 = result?.shareUrl?.trim();
      value8 && setPersistedShareUrl(value8);
    } else callback();
    let value6 = new AbortController(),
      value7 = false;
    setIsLoadingShareStatus(true);
    async function handleAction() {
      try {
        let value8 = await onGetShareStatus(
          value4
            ? {
                shareId: value4,
                targetWorkspaceId,
                hintPath: value5,
                signal: value6.signal,
              }
            : {
                fileToken,
                targetWorkspaceId,
                hintPath: value5,
                signal: value6.signal,
              },
        );
        if (value7) return;
        callback3(value8, value5);
      } catch (error) {
        if (value7 || value6.signal.aborted) return;
        callback2(error, {
          hadCachedShareId: !!value4,
        });
      } finally {
        value7 || setIsLoadingShareStatus(false);
      }
    }
    handleAction();
    return () => {
      value7 = true;
      value6.abort();
    };
  }, [callback3, callback, documentPath, fileToken, callback2, onGetShareStatus, targetWorkspaceId]);
  return {
    shareMode,
    setShareMode,
    persistedShareUrl,
    setPersistedShareUrl,
    remoteShareStatus,
    isLoadingShareStatus,
    storedShareId: value2,
    hasStoredShareId: value3,
    storedShareLink: value,
    showPathMismatchBanner,
    setShowPathMismatchBanner,
    applyShareStatus: callback3,
    clearStoredLinkState: callback,
  };
}

function Zpn(arg1) {
  let analytics = useAnalytics(),
    intl = useIntl(),
    {
      uploadTask,
      currentWorkspace,
      onCreateShareUpload,
      onGetShareStatus,
      onDeleteShare,
      onUpdateShareAccess,
      onResetShareUploadTask,
    } = Mfn(),
    ref = React.useRef(void 0),
    [pendingAccessDraft, setPendingAccessDraft] = React.useState(void 0),
    [isUpdatingAccess, setIsUpdatingAccess] = React.useState(false),
    [isSyncingAccessAfterUpload, setIsSyncingAccessAfterUpload] = React.useState(false),
    [state, setState] = React.useState(false),
    [hadChangesSinceLastShare, setHadChangesSinceLastShare] = React.useState(false),
    [isCreatingShareLink, setIsCreatingShareLink] = React.useState(false),
    [uploadIsNewVersion, setUploadIsNewVersion] = React.useState(false),
    [phase, setPhase] = React.useState(`dependencies`),
    [missingURIs, setMissingURIs] = React.useState([]),
    [isDeletingShare, setIsDeletingShare] = React.useState(false),
    [makePrivatePendingConfirm, setMakePrivatePendingConfirm] = React.useState(false),
    [moveSharePendingConfirm, setMoveSharePendingConfirm] = React.useState(false),
    [mismatchStatus, setMismatchStatus] = React.useState(),
    { closeModal } = useModal(),
    { loading, errorMessage, snapshot } = Npn(arg1),
    {
      shareMode,
      setShareMode,
      persistedShareUrl,
      setPersistedShareUrl,
      remoteShareStatus,
      isLoadingShareStatus,
      storedShareId,
      hasStoredShareId,
      showPathMismatchBanner,
      setShowPathMismatchBanner,
      applyShareStatus,
      clearStoredLinkState,
    } = Xpn({
      fileToken: snapshot?.fileToken,
      documentPath: snapshot?.documentPath,
      targetWorkspaceId: currentWorkspace?.workspaceId,
      onGetShareStatus,
    });
  React.useEffect(() => {
    isLoadingShareStatus && ((ref.current = void 0), setPendingAccessDraft(void 0));
  }, [isLoadingShareStatus]);
  let options = {
      makePrivatePendingConfirm,
      moveSharePendingConfirm,
      setPhase,
      setIsSuccess: setState,
      setUploadIsNewVersion,
      setMismatchStatus,
      setMissingURIs,
      setIsCreatingShareLink,
      setIsDeletingShare,
      setPersistedShareUrl,
      setShareMode,
      setMakePrivatePendingConfirm,
      setMoveSharePendingConfirm,
      setIsSyncingAccessAfterUpload,
    },
    result = LF(uploadTask),
    value = state || result,
    shareUrl = uploadTask.shareUrl,
    value2 = value && !shareUrl,
    value3 = shareUrl ?? persistedShareUrl,
    result2 = gfn({
      showSuccessState: value,
      isPreparingShareUrl: value2,
      uploadStatus: uploadTask.status,
      isCreatingShareLink,
    }),
    result3 = _fn({
      showSuccessState: value,
      uploadIsNewVersion,
      shareMode,
      hasStoredShareId,
    }),
    result4 = hfn(result2, result3),
    result5 = Gpn(uploadTask.progress),
    result6 = vfn(result2, result3, result4),
    value4 = result6
      ? intl.formatMessage(result6, {
          progress: Math.round(result5) / 100,
        })
      : void 0,
    result7 = yfn({
      uploadStatus: uploadTask.status,
      activeShareUrl: shareUrl,
      persistedShareUrl,
      viewState: result2,
      hasStoredShareId,
      uploadTask,
      shareIntent: result3,
    }),
    value5 = !!result7 || (hasStoredShareId && result2 === `create`),
    value6 = loading || !!errorMessage || (snapshot?.dependencyGroups.length ?? 0) > 0;
  React.useEffect(() => {
    hasStoredShareId || setMakePrivatePendingConfirm(false);
  }, [hasStoredShareId]);
  React.useEffect(() => {
    phase !== `workspace_mismatch` && setMoveSharePendingConfirm(false);
  }, [phase]);
  Jpn(makePrivatePendingConfirm, setMakePrivatePendingConfirm);
  Jpn(moveSharePendingConfirm, setMoveSharePendingConfirm);
  React.useEffect(() => {
    if (!hasStoredShareId || !snapshot?.fileToken || !snapshot.rootContentSha256) {
      setHadChangesSinceLastShare(false);
      return;
    }
    if (result) return;
    let result10 = NF(snapshot.fileToken);
    setHadChangesSinceLastShare(ban(result10, snapshot.rootContentSha256));
  }, [hasStoredShareId, snapshot?.fileToken, snapshot?.rootContentSha256, result]);
  React.useEffect(() => {
    uploadTask.status === `error` && (setState(false), setUploadIsNewVersion(false));
  }, [uploadTask.status]);
  let callback = React.useCallback(
      async (arg12, arg2) => {
        let value7 = arg12 ?? value3;
        if (!value7) {
          Qj.error(intl.formatMessage(DL.linkUnavailable));
          return;
        }
        if (
          !(await Tfn(value7, {
            snapshotOutcome: arg2?.snapshotOutcome,
          }))
        )
          return;
        let value8 = snapshot?.fileToken ? NF(snapshot.fileToken) : void 0;
        CL(analytics, SL.LinkCopied, {
          source: `editor-dialog`,
          shareId: uploadTask.shareId || storedShareId || value8?.shareId,
        });
      },
      [intl, value3, analytics, snapshot?.fileToken, storedShareId, uploadTask.shareId],
    ),
    callback2 = React.useCallback(
      async (arg12, arg2) => {
        let value7 = arg2?.shareId ?? storedShareId;
        if (((ref.current = arg12), !value7)) return;
        let value8 = await onUpdateShareAccess({
          shareId: value7,
          body: yon(arg12),
        });
        remoteShareStatus &&
          applyShareStatus({
            ...remoteShareStatus,
            access: value8.access,
          });
        return value8.access;
      },
      [applyShareStatus, onUpdateShareAccess, remoteShareStatus, storedShareId],
    ),
    callback3 = React.useCallback((arg12) => {
      ref.current = arg12;
      setPendingAccessDraft(arg12);
    }, []),
    result8 = WF(pendingAccessDraft, remoteShareStatus?.access),
    callback4 = React.useCallback(async () => {
      let value7 = ref.current,
        value8 = storedShareId;
      if (value7 && value8) {
        setIsUpdatingAccess(true);
        try {
          await callback2(value7, {
            shareId: value8,
          });
          Qj.success(intl.formatMessage(lL.permissionsUpdated), {
            classNames: {
              toast: `share-success-toast`,
            },
          });
        } catch (error) {
          Qj.error(
            mL(
              error,
              intl.formatMessage({
                id: `share.toast.updatePermissionsFailed`,
                defaultMessage: `Failed to update permissions`,
              }),
            ),
          );
        } finally {
          setIsUpdatingAccess(false);
        }
      }
    }, [intl, callback2, storedShareId]),
    result9 = Ypn({
      sceneManager: arg1,
      snapshot,
      uploadTask,
      currentWorkspace,
      onCreateShareUpload,
      onGetShareStatus,
      onDeleteShare,
      onResetShareUploadTask,
      shareMode,
      storedShareId,
      hasStoredShareId,
      remoteShareStatus,
      isLoadingShareStatus,
      applyShareStatus,
      applyPendingShareAccess: React.useCallback(
        async (arg12, arg2) => {
          let value7 = ref.current;
          value7 &&
            (arg2.isNewShare || WF(value7, remoteShareStatus?.access)) &&
            (await callback2(value7, {
              shareId: arg12,
            }));
        },
        [callback2, remoteShareStatus?.access],
      ),
      clearStoredLinkState,
      setShowPathMismatchBanner,
      missingURIs,
      uploadState: options,
      hadChangesSinceLastShare,
    });
  return {
    phase,
    viewState: result2,
    shareIntent: result3,
    copy: result4,
    primaryButtonLabel: value4,
    snapshot,
    loading,
    errorMessage,
    uploadTask,
    hasActiveUpload: result,
    shareUrlForField: result7,
    showMakePrivateButton: value5,
    hasStoredShareId,
    isLoadingShareStatus,
    isCreatingShareLink,
    isDeletingShare,
    isUpdatingAccess,
    isSyncingAccessAfterUpload,
    hasUnsavedAccessChanges: result8,
    makePrivatePendingConfirm,
    mismatchStatus,
    moveSharePendingConfirm,
    missingPaths: missingURIs.map((item) => item.decodedPath),
    showDependencyList: value6,
    isCompactLayout: true,
    showChangesSinceShareBanner: hadChangesSinceLastShare,
    showPathMismatchBanner,
    remoteShareStatus,
    pendingAccessDraft,
    onCopyShareLink: callback,
    onCreateShareLink: result9.createShareLink,
    onPersistShareAccess: callback4,
    onMakePrivateClick: result9.handleMakePrivateClick,
    onUploadToOriginal: result9.handleUploadToOriginalWorkspace,
    onMoveToCurrent: result9.handleMoveShareToCurrentWorkspace,
    onContinueShare: result9.handleContinueShare,
    onCancelMissing: closeModal,
    onAccessDraftChange: callback3,
  };
}

function ShareMissingFiles() {
  let { missingPaths, onContinueShare, onCancelMissing } = cI();
  return (
    <MissingFilesWarning
      missingPaths={missingPaths}
      variant="share"
      fillAvailableHeight
      onCancel={onCancelMissing}
      onContinue={() => {
        onContinueShare();
      }}
    />
  );
}

function ShareLoadingDialog() {
  return (
    <jsxRuntime.Fragment>
      <ModalTitle className="sr-only">
        <FormattedMessage id="share.dialog.loadingTitle" defaultMessage="Share" />
      </ModalTitle>
      <div className="flex min-h-[200px] items-center justify-center">
        <WebLoadingScreen />
      </div>
    </jsxRuntime.Fragment>
  );
}

function SceneShareProvider({ sceneManager }) {
  let result = Zpn(sceneManager);
  return (
    <ShareDialogProvider value={result}>
      <SharePanel>
        {result.isLoadingShareStatus && result.viewState === `create` ? (
          <ShareLoadingDialog />
        ) : result.phase === `workspace_mismatch` && result.mismatchStatus ? (
          <WorkspaceMismatchDialog />
        ) : result.phase === `missing` ? (
          <ShareMissingFiles />
        ) : (
          <ShareDialogBody />
        )}
      </SharePanel>
    </ShareDialogProvider>
  );
}

function SceneShareDialog({ sceneManager }) {
  return <SceneShareProvider sceneManager={sceneManager} />;
}

export { SceneShareDialog, ShareModal, useModal };
