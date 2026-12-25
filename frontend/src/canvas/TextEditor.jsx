import { J4r, React, defineMessages, q4r, useSceneManager } from "../runtime.js";

var CanvasTextEditor = () => {
  let ref = React.useRef(null),
    ref2 = React.useRef(null),
    sceneManager = useSceneManager();
  React.useEffect(() => {
    function handleAction(arg1) {
      ref2.current &&= (ref2.current.destroy(), null);
      ref.current &&
        ((ref2.current = arg1.allowsMultiline()
          ? new q4r(sceneManager, ref.current, arg1)
          : new J4r(sceneManager, ref.current, arg1)),
        ref2.current.mount());
    }
    function handleAction2() {
      ref2.current &&= (ref2.current.destroy(), null);
    }
    sceneManager.eventEmitter.on(`finishTextEdit`, handleAction2);
    sceneManager.eventEmitter.on(`startTextEdit`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`finishTextEdit`, handleAction2);
      sceneManager.eventEmitter.off(`startTextEdit`, handleAction);
      handleAction2();
    };
  }, [sceneManager]);
  return (
    <div
      data-pencil-canvas-text-editor
      data-pencil-canvas-overlay
      className="absolute inset-0 pointer-events-none z-10 select-text"
    >
      <div className="fixed" ref={ref} />
    </div>
  );
};
var y$ = defineMessages({
  syncedLabel: {
    id: `cloudSync.synced.label`,
    defaultMessage: `Synced`,
  },
  syncedDetail: {
    id: `cloudSync.synced.detail`,
    defaultMessage: `Latest changes are saved to the cloud`,
  },
  publishingLabel: {
    id: `cloudSync.publishing.label`,
    defaultMessage: `Syncing…`,
  },
  publishingDetail: {
    id: `cloudSync.publishing.detail`,
    defaultMessage: `Uploading latest changes to the cloud`,
  },
  signInLabel: {
    id: `cloudSync.waitingForSignIn.label`,
    defaultMessage: `Not synced`,
  },
  signInDetail: {
    id: `cloudSync.waitingForSignIn.detail`,
    defaultMessage: `Sign in to save this document to the cloud`,
  },
  editAccessLostDetail: {
    id: `cloudSync.editAccessLost.detail`,
    defaultMessage: `You no longer have edit access. Your changes are kept on this device.`,
  },
  errorLabel: {
    id: `cloudSync.error.label`,
    defaultMessage: `Sync paused`,
  },
  errorDetail: {
    id: `cloudSync.error.detail`,
    defaultMessage: `Cloud sync stopped after an error. Sign in again to retry.`,
  },
});
var X4r = {
  synced: {
    label: y$.syncedLabel,
    detail: y$.syncedDetail,
  },
  publishing: {
    label: y$.publishingLabel,
    detail: y$.publishingDetail,
    pulse: true,
  },
  "waiting-for-sign-in": {
    label: y$.signInLabel,
    detail: y$.signInDetail,
  },
  "edit-access-lost": {
    label: y$.signInLabel,
    detail: y$.editAccessLostDetail,
  },
  error: {
    label: y$.errorLabel,
    detail: y$.errorDetail,
  },
};

export { CanvasTextEditor, X4r };
