import {
  LF,
  Logger,
  Qj,
  React,
  Ton,
  VF,
  WF,
  csn,
  defineMessages,
  j4,
  qF,
  von,
  won,
} from "../runtime.js";

var useShareAccessEditorLogger = new Logger(`editor:use-share-access-editor`);
function ofn(arg1) {
  return arg1?.editPolicyMode ?? `explicit`;
}

function sfn() {
  return {
    mode: `restricted`,
    viewRules: [],
    commentPolicyMode: `inherit`,
    commentRules: [],
    editPolicyMode: `explicit`,
    editRules: [],
    downloadPolicyMode: `inherit`,
    downloadRules: [],
  };
}

function cfn(arg1, arg2) {
  return !(
    !arg1 ||
    !arg2 ||
    !WF(arg1, arg2) ||
    (arg1.viewRules.length === 0 && qF(arg2, `view`).length > 0)
  );
}

function sL(arg1) {
  return cfn(arg1.initialDraft, arg1.access)
    ? arg1.initialDraft
    : arg1.access
      ? {
          mode: arg1.access.mode,
          viewRules: qF(arg1.access, `view`),
          commentPolicyMode: arg1.access.commentPolicyMode,
          commentRules: qF(arg1.access, `comment`),
          editPolicyMode: ofn(arg1.access),
          editRules: qF(arg1.access, `edit`),
          downloadPolicyMode: arg1.access.downloadPolicyMode,
          downloadRules: qF(arg1.access, `download`),
        }
      : (arg1.initialDraft ?? sfn());
}

function lfn(arg1) {
  let ref = React.useRef(arg1.onAccessDraftChange);
  ref.current = arg1.onAccessDraftChange;
  let [mode, setMode] = React.useState(() => sL(arg1).mode),
    [viewRules, setViewRules] = React.useState(() => sL(arg1).viewRules),
    [commentPolicyMode, setCommentPolicyMode] = React.useState(() => sL(arg1).commentPolicyMode),
    [commentRules, setCommentRules] = React.useState(() => sL(arg1).commentRules),
    [editPolicyMode, setEditPolicyMode] = React.useState(() => sL(arg1).editPolicyMode),
    [editRules, setEditRules] = React.useState(() => sL(arg1).editRules),
    [downloadPolicyMode, setDownloadPolicyMode] = React.useState(() => sL(arg1).downloadPolicyMode),
    [downloadRules, setDownloadRules] = React.useState(() => sL(arg1).downloadRules),
    [memberships, setMemberships] = React.useState([]);
  React.useEffect(() => {
    !arg1.allowDefaultSeed || arg1.access || arg1.initialDraft || ref.current?.(sfn());
  }, [arg1.allowDefaultSeed, arg1.access, arg1.initialDraft]);
  let ref2 = React.useRef(arg1.initialDraft);
  ref2.current = arg1.initialDraft;
  React.useEffect(() => {
    if (!arg1.access || cfn(ref2.current, arg1.access)) return;
    let mode2 = arg1.access.mode,
      result = qF(arg1.access, `view`),
      commentPolicyMode2 = arg1.access.commentPolicyMode,
      result2 = qF(arg1.access, `comment`),
      result3 = ofn(arg1.access),
      result4 = qF(arg1.access, `edit`),
      downloadPolicyMode2 = arg1.access.downloadPolicyMode,
      result5 = qF(arg1.access, `download`);
    setMode(mode2);
    setViewRules(result);
    setCommentPolicyMode(commentPolicyMode2);
    setCommentRules(result2);
    setEditPolicyMode(result3);
    setEditRules(result4);
    setDownloadPolicyMode(downloadPolicyMode2);
    setDownloadRules(result5);
    ref.current?.({
      mode: mode2,
      viewRules: result,
      commentPolicyMode: commentPolicyMode2,
      commentRules: result2,
      editPolicyMode: result3,
      editRules: result4,
      downloadPolicyMode: downloadPolicyMode2,
      downloadRules: result5,
    });
  }, [arg1.access]);
  React.useEffect(() => {
    let value = false;
    (async () => {
      try {
        let value2 = await won();
        value || setMemberships(value2);
      } catch (error) {
        useShareAccessEditorLogger.warn(`Failed to load share access memberships`, error);
      }
    })();
    return () => {
      value = true;
    };
  }, []);
  let callback = React.useCallback(
      () => ({
        mode,
        viewRules,
        commentPolicyMode,
        commentRules,
        editPolicyMode,
        editRules,
        downloadPolicyMode,
        downloadRules,
      }),
      [
        mode,
        viewRules,
        commentPolicyMode,
        commentRules,
        editPolicyMode,
        editRules,
        downloadPolicyMode,
        downloadRules,
      ],
    ),
    callback2 = React.useCallback(
      (arg12) => {
        arg1.onAccessDraftChange?.(arg12);
      },
      [arg1],
    ),
    callback3 = React.useCallback(
      (arg12) => {
        switch (arg12) {
          case `view`:
            return viewRules;
          case `comment`:
            return commentRules;
          case `edit`:
            return editRules;
          case `download`:
            return downloadRules;
        }
      },
      [viewRules, commentRules, editRules, downloadRules],
    ),
    callback4 = React.useCallback(
      (arg12, arg2) => {
        let result = callback3(arg12);
        if (result.some((item) => VF(item) === VF(arg2))) return false;
        let result2 = von(result, arg2, arg12);
        return arg12 === `view`
          ? (setViewRules(result2),
            setMode(`restricted`),
            callback2({
              ...callback(),
              mode: `restricted`,
              viewRules: result2,
            }),
            true)
          : arg12 === `comment`
            ? (setCommentRules(result2),
              setCommentPolicyMode(`explicit`),
              callback2({
                ...callback(),
                commentPolicyMode: `explicit`,
                commentRules: result2,
              }),
              true)
            : arg12 === `edit`
              ? (setEditRules(result2),
                setEditPolicyMode(`explicit`),
                callback2({
                  ...callback(),
                  editPolicyMode: `explicit`,
                  editRules: result2,
                }),
                true)
              : (setDownloadRules(result2),
                setDownloadPolicyMode(`explicit`),
                callback2({
                  ...callback(),
                  downloadPolicyMode: `explicit`,
                  downloadRules: result2,
                }),
                true);
      },
      [callback, callback2, callback3],
    ),
    callback5 = React.useCallback(
      (arg12, arg2) => {
        let result = csn(arg2);
        return result ? callback4(arg12, result) : false;
      },
      [callback4],
    ),
    callback6 = React.useCallback((arg12, arg2) => callback4(arg12, Ton(arg2)), [callback4]),
    callback7 = React.useCallback(
      (arg12, arg2) => {
        let result = callback3(arg12).filter((item, index) => index !== arg2);
        arg12 === `view`
          ? (setViewRules(result),
            callback2({
              ...callback(),
              mode: `restricted`,
              viewRules: result,
            }))
          : arg12 === `comment`
            ? (setCommentRules(result),
              callback2({
                ...callback(),
                commentPolicyMode: `explicit`,
                commentRules: result,
              }))
            : arg12 === `edit`
              ? (setEditRules(result),
                callback2({
                  ...callback(),
                  editPolicyMode: `explicit`,
                  editRules: result,
                }))
              : (setDownloadRules(result),
                callback2({
                  ...callback(),
                  downloadPolicyMode: `explicit`,
                  downloadRules: result,
                }));
      },
      [callback, callback2, callback3],
    ),
    callback8 = React.useCallback(
      (arg12, arg2) => {
        if (arg12 === `view`) {
          setViewRules(arg2);
          let value = arg2.length > 0 ? `restricted` : mode;
          arg2.length > 0 && setMode(`restricted`);
          callback2({
            ...callback(),
            mode: value,
            viewRules: arg2,
          });
        } else
          arg12 === `comment`
            ? (setCommentPolicyMode(`explicit`),
              setCommentRules(arg2),
              callback2({
                ...callback(),
                commentPolicyMode: `explicit`,
                commentRules: arg2,
              }))
            : arg12 === `edit`
              ? (setEditPolicyMode(`explicit`),
                setEditRules(arg2),
                callback2({
                  ...callback(),
                  editPolicyMode: `explicit`,
                  editRules: arg2,
                }))
              : (setDownloadPolicyMode(`explicit`),
                setDownloadRules(arg2),
                callback2({
                  ...callback(),
                  downloadPolicyMode: `explicit`,
                  downloadRules: arg2,
                }));
      },
      [callback, mode, callback2],
    ),
    callback9 = React.useCallback(
      (arg12, arg2) =>
        arg2 === `comment`
          ? commentPolicyMode === `inherit` || commentRules.some((item) => VF(item) === VF(arg12))
          : arg2 === `edit`
            ? editPolicyMode === `inherit` || editRules.some((item) => VF(item) === VF(arg12))
            : downloadPolicyMode === `inherit` || downloadRules.some((item) => VF(item) === VF(arg12)),
      [commentPolicyMode, commentRules, downloadPolicyMode, downloadRules, editPolicyMode, editRules],
    ),
    callback10 = React.useCallback(
      (arg12, arg2, arg3) => {
        if (callback9(arg12, arg2) === arg3) return;
        if (arg3) {
          callback4(arg2, arg12);
          return;
        }
        let value =
            arg2 === `comment`
              ? commentPolicyMode
              : arg2 === `edit`
                ? editPolicyMode
                : downloadPolicyMode,
          value2 = arg2 === `comment` ? commentRules : arg2 === `edit` ? editRules : downloadRules;
        if (value === `inherit`) {
          callback8(
            arg2,
            viewRules.filter((item) => VF(item) !== VF(arg12)),
          );
          return;
        }
        let result = value2.findIndex((item) => VF(item) === VF(arg12));
        result >= 0 && callback7(arg2, result);
      },
      [
        callback4,
        commentPolicyMode,
        commentRules,
        downloadPolicyMode,
        downloadRules,
        editPolicyMode,
        editRules,
        callback9,
        callback7,
        callback8,
        viewRules,
      ],
    ),
    callback11 = React.useCallback(
      (arg12) => {
        let result = VF(arg12),
          result2 = viewRules.filter((item) => VF(item) !== result),
          result3 = commentRules.filter((item) => VF(item) !== result),
          result4 = editRules.filter((item) => VF(item) !== result),
          result5 = downloadRules.filter((item) => VF(item) !== result);
        setViewRules(result2);
        setCommentRules(result3);
        setEditRules(result4);
        setDownloadRules(result5);
        callback2({
          ...callback(),
          mode: `restricted`,
          viewRules: result2,
          commentRules: result3,
          editRules: result4,
          downloadRules: result5,
        });
      },
      [commentRules, callback, downloadRules, editRules, callback2, viewRules],
    ),
    callback12 = React.useCallback(
      (arg12) => {
        setMode(arg12);
        callback2({
          ...callback(),
          mode: arg12,
          viewRules,
        });
      },
      [callback, callback2, viewRules],
    ),
    callback13 = React.useCallback(
      (arg12) => {
        setCommentPolicyMode(arg12);
        setCommentRules([]);
        callback2({
          ...callback(),
          commentPolicyMode: arg12,
          commentRules: [],
        });
      },
      [callback, callback2],
    ),
    callback14 = React.useCallback(
      (arg12) => {
        setEditPolicyMode(arg12);
        setEditRules([]);
        callback2({
          ...callback(),
          editPolicyMode: arg12,
          editRules: [],
        });
      },
      [callback, callback2],
    ),
    callback15 = React.useCallback(
      (arg12) => {
        setDownloadPolicyMode(arg12);
        setDownloadRules([]);
        callback2({
          ...callback(),
          downloadPolicyMode: arg12,
          downloadRules: [],
        });
      },
      [callback, callback2],
    ),
    memo = React.useMemo(
      () => ({
        mode,
        viewRules,
        commentPolicyMode,
        commentRules,
        editPolicyMode,
        editRules,
        downloadPolicyMode,
        downloadRules,
      }),
      [
        mode,
        viewRules,
        commentPolicyMode,
        commentRules,
        editPolicyMode,
        editRules,
        downloadPolicyMode,
        downloadRules,
      ],
    );
  return {
    mode,
    viewRules,
    commentPolicyMode,
    commentRules,
    editPolicyMode,
    editRules,
    downloadPolicyMode,
    downloadRules,
    memberships,
    controlsDisabled: arg1.disabled,
    editSharingEnabled: arg1.allowEditSharing === true,
    downloadSharingEnabled: arg1.allowDownloadSharing !== false,
    draft: memo,
    onSelectMode: callback12,
    onSelectCommentPolicy: callback13,
    onSelectEditPolicy: callback14,
    onSelectDownloadPolicy: callback15,
    addTextRule: callback5,
    addMembership: callback6,
    removeViewRecipient: callback11,
    recipientHasCapability: callback9,
    setRecipientCapability: callback10,
  };
}

var cL = defineMessages({
  createShareLink: {
    id: `share.action.createShareLink`,
    defaultMessage: `Create share link`,
  },
  updateSnapshot: {
    id: `share.action.updateSnapshot`,
    defaultMessage: `Update snapshot`,
  },
  updatePermissions: {
    id: `share.action.updatePermissions`,
    defaultMessage: `Update permissions`,
  },
  deleteSharedLink: {
    id: `share.action.deleteShareLink`,
    defaultMessage: `Delete share link`,
  },
  copyLink: {
    id: `share.action.copyLink`,
    defaultMessage: `Copy link`,
  },
  preparing: {
    id: `share.action.preparing`,
    defaultMessage: `Preparing…`,
  },
  updatingSnapshot: {
    id: `share.action.updatingSnapshot`,
    defaultMessage: `Updating snapshot: {progress, number, ::percent}`,
  },
  creatingSnapshot: {
    id: `share.action.creatingSnapshot`,
    defaultMessage: `Creating a snapshot: {progress, number, ::percent}`,
  },
});
var lL = defineMessages({
  permissionsUpdated: {
    id: `share.toast.permissionsUpdated`,
    defaultMessage: `Permissions updated`,
  },
  shareSnapshotTitle: {
    id: `share.dialog.shareSnapshotTitle`,
    defaultMessage: `Share a snapshot`,
  },
  snapshotSharedTitle: {
    id: `share.dialog.snapshotSharedTitle`,
    defaultMessage: `Snapshot shared`,
  },
  snapshotDescription: {
    id: `share.dialog.snapshotDescription`,
    defaultMessage: `Snapshot is a <frozen>frozen state</frozen> of your design file.`,
  },
  snapshotFrozenTooltip: {
    id: `share.dialog.snapshotFrozenTooltip`,
    defaultMessage: `The state of your design file at the moment you create a snapshot. You'll need to update the snapshot to reflect future changes.`,
  },
  accessNotice: {
    id: `share.dialog.accessNotice`,
    defaultMessage: `Anyone with the link can open this snapshot.`,
  },
  confirmDeleteShareLink: {
    id: `share.dialog.confirmDeleteShareLink`,
    defaultMessage: `Confirm deleting the share link`,
  },
  incompleteDescription: {
    id: `share.dialog.incompleteDescription`,
    defaultMessage: `Your share link was created, but the snapshot may be incomplete.`,
  },
  incompleteStatus: {
    id: `share.dialog.incompleteStatus`,
    defaultMessage: `Try sharing again so recipients can open the design.`,
  },
  changesSinceShare: {
    id: `share.dialog.changesSinceShare`,
    defaultMessage: `New changes since last shared`,
  },
  pathMismatch: {
    id: `share.dialog.pathMismatch`,
    defaultMessage: `This file was shared from a different location, you may be editing a copy.`,
  },
  uploadBackgroundHint: {
    id: `share.dialog.uploadBackgroundHint`,
    defaultMessage: `You can close this modal and upload will continue in the background. Don't close the OpenCanvas app.`,
  },
  makePrivateTooltip: {
    id: `share.dialog.makePrivateTooltip`,
    defaultMessage: `Deleting the share link revokes access. Anyone with it will no longer be able to open the file.`,
  },
});
var ufn = {
  copyLinkLabel: cL.copyLink,
  makePrivateButtonLabel: cL.deleteSharedLink,
  makePrivateConfirmButtonLabel: lL.confirmDeleteShareLink,
};
function dfn(arg1) {
  return {
    description: lL.snapshotDescription,
    accessNotice: lL.accessNotice,
    showPrimaryButton: true,
    showStatusSection: false,
    ...ufn,
    ...arg1,
  };
}

var uL = dfn({
  title: lL.shareSnapshotTitle,
  primaryButtonLabel: cL.createShareLink,
});
var ffn = {
  create: uL,
  create_submitting: {
    ...uL,
  },
  success_preparing: {
    ...uL,
  },
  success_uploading: {
    ...uL,
  },
  success_complete: dfn({
    title: lL.snapshotSharedTitle,
    showPrimaryButton: false,
  }),
  success_error: dfn({
    title: lL.snapshotSharedTitle,
    description: lL.incompleteDescription,
    statusMessage: lL.incompleteStatus,
    primaryButtonLabel: cL.createShareLink,
    showStatusSection: true,
  }),
};
var dL = lL.snapshotSharedTitle;
var fL = lL.changesSinceShare;
var pfn = {
  create: {
    title: dL,
    primaryButtonLabel: cL.updateSnapshot,
    changesSinceShareMessage: fL,
  },
  create_submitting: {
    title: dL,
    changesSinceShareMessage: fL,
  },
  success_preparing: {
    title: dL,
    changesSinceShareMessage: fL,
  },
  success_uploading: {
    title: dL,
    changesSinceShareMessage: fL,
  },
  success_complete: {
    title: dL,
  },
  success_error: {
    title: dL,
    primaryButtonLabel: cL.updateSnapshot,
  },
};
function mfn(arg1) {
  return arg1 === `success_uploading`;
}

function hfn(arg1, arg2) {
  let value = ffn[arg1];
  return arg2 === `initial`
    ? value
    : {
        ...value,
        ...pfn[arg1],
      };
}

function gfn({ showSuccessState, isPreparingShareUrl, uploadStatus, isCreatingShareLink }) {
  return showSuccessState
    ? isPreparingShareUrl
      ? `success_preparing`
      : uploadStatus === `error`
        ? `success_error`
        : uploadStatus === `complete`
          ? `success_complete`
          : `success_uploading`
    : isCreatingShareLink
      ? `create_submitting`
      : `create`;
}

function _fn(arg1) {
  return arg1.showSuccessState
    ? arg1.uploadIsNewVersion
      ? `new_version`
      : `initial`
    : arg1.shareMode === `new_version` && arg1.hasStoredShareId
      ? `new_version`
      : `initial`;
}

function vfn(arg1, arg2, arg3) {
  if (arg3.showPrimaryButton)
    return arg1 === `success_uploading`
      ? arg2 === `new_version`
        ? cL.updatingSnapshot
        : cL.creatingSnapshot
      : arg1 === `create_submitting` || arg1 === `success_preparing`
        ? cL.preparing
        : arg3.primaryButtonLabel;
}

function yfn(arg1) {
  let value = arg1.activeShareUrl ?? arg1.persistedShareUrl;
  if (arg1.uploadStatus === `complete` || (arg1.shareIntent === `new_version` && value)) return value;
  if (arg1.viewState === `create` && arg1.hasStoredShareId && !LF(arg1.uploadTask))
    return arg1.persistedShareUrl;
}

function bfn(arg1, arg2, arg3, arg4) {
  return arg1
    ? arg3 === `create` || arg3 === `success_complete` || (arg4 === `new_version` && arg2)
      ? true
      : !arg2
    : false;
}

var xfn = bfn;
var pL = defineMessages({
  title: {
    id: `share.workspaceMismatch.title`,
    defaultMessage: `This share is in another workspace`,
  },
  shareLinkWorkspaceCaption: {
    id: `share.workspaceMismatch.shareLinkWorkspaceCaption`,
    defaultMessage: `Snapshot shared in workspace`,
  },
  currentWorkspaceCaption: {
    id: `share.workspaceMismatch.currentWorkspaceCaption`,
    defaultMessage: `Your current workspace`,
  },
  keepLinkHint: {
    id: `share.workspaceMismatch.keepLinkHint`,
    defaultMessage: `Keep the link and update the snapshot in the original workspace.`,
  },
  moveShareHint: {
    id: `share.workspaceMismatch.moveShareHint`,
    defaultMessage: `Create a new link and move the snapshot to your current workspace. The old link will stop working.`,
  },
  moveShareConfirm: {
    id: `share.workspaceMismatch.moveShareConfirm`,
    defaultMessage: `Create share link — confirm`,
  },
});
var Sfn = {
  classNames: {
    toast: `share-success-toast`,
  },
};
var Cfn = {
  classNames: {
    toast: `share-success-toast share-snapshot-created-toast`,
  },
};
function wfn(arg1) {
  return j4().formatMessage(
    {
      id: `share.toast.snapshotShared`,
      defaultMessage: `{outcome, select, updated {Snapshot updated.} other {Snapshot created.}} Link copied to your clipboard.`,
    },
    {
      outcome: arg1,
    },
  );
}

async function Tfn(arg1, arg2) {
  try {
    await navigator.clipboard.writeText(arg1);
    Qj.success(
      arg2?.snapshotOutcome
        ? wfn(arg2.snapshotOutcome)
        : j4().formatMessage({
            id: `share.toast.linkCopied`,
            defaultMessage: `Link copied to your clipboard`,
          }),
      arg2?.snapshotOutcome ? Cfn : Sfn,
    );
    return true;
  } catch {
    Qj.error(
      j4().formatMessage({
        id: `share.toast.copyFailed`,
        defaultMessage: `Failed to copy share link`,
      }),
    );
    return false;
  }
}

function mL(arg1, arg2) {
  return arg1 instanceof Error ? arg1.message : arg2;
}

function hL(arg1, arg2, arg3) {
  arg3?.();
  Qj.error(mL(arg1, arg2));
}

function Efn(arg1, arg2, arg3) {
  arg1 ? (arg2(false), arg3()) : arg2(true);
}

function Dfn(arg1) {
  arg1.setMoveSharePendingConfirm(false);
  arg1.setMismatchStatus(void 0);
  arg1.setPhase(`dependencies`);
  arg1.setIsSuccess(true);
}

export { Dfn, Efn, Tfn, _fn, cL, gfn, hL, hfn, lL, lfn, mL, mfn, pL, vfn, xfn, yfn };
