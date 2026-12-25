import {
  EditorLayout,
  IpcSingleton,
  Logger,
  React,
  Xi,
  apiHostName,
  getEditorInitParams,
} from "../runtime.js";

var editorPageLogger = new Logger(`editor:EditorPage`);
function useCloudEditLock(initParams) {
  let fileURI = initParams?.documentState?.fileURI,
    isCloudDocument = fileURI !== void 0 && Xi(fileURI, `https://pen.dev`) !== void 0,
    [params, setParams] = React.useState(isCloudDocument ? void 0 : initParams);
  React.useEffect(() => {
    if (!isCloudDocument || initParams == null) return;
    let cancelled = false;
    IpcSingleton.getIPC()
      .request(`cloud-document:edit-lock`)
      .then(
        (result) => !result.held,
        (result) => (editorPageLogger.warn(`Cloud document edit lock is unavailable`, result), true),
      )
      .then((result) => {
        cancelled ||
          setParams({
            ...initParams,
            readonly: result,
          });
      });
    return () => {
      cancelled = true;
    };
  }, [initParams, isCloudDocument]);
  return params;
}

function EditorPage() {
  const [initialParams] = React.useState(getEditorInitParams);
  const initParams = useCloudEditLock(initialParams);
  if (!initParams) return null;

  return (
    <EditorLayout
      initParams={initParams}
      skipActivation
      apiHostName={apiHostName}
    />
  );
}

export { EditorPage };
