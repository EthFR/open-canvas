import {
  IpcSingleton,
  Logger,
  Mi,
  Mu,
  Pi,
  Qj,
  React,
  Xj,
  createContextScope,
  defineMessages,
  ji,
  platform,
  useIntl,
} from "../runtime.js";

var cloudCopiesLogger = new Logger(`editor:cloud-copies`);
var grn = `cloud-copy-skip-question`;
var _rn = {
  revision: 0,
  jobs: [],
  settled: 0,
};
var CloudCopyContext = (0, React.createContext)({
  ..._rn,
  active: new Set(),
  start: () => {},
  answer: () => {},
});
var yrn = defineMessages({
  [Pi.Save]: {
    id: `desktop.cloudCopy.saveFailed`,
    defaultMessage: `The local document couldn't be saved.`,
  },
  [Pi.Read]: {
    id: `desktop.cloudCopy.readFailed`,
    defaultMessage: `The local file couldn't be read.`,
  },
  [Pi.Prepare]: {
    id: `desktop.cloudCopy.prepareFailed`,
    defaultMessage: `The document couldn't be prepared for upload.`,
  },
  [Pi.Upload]: {
    id: `desktop.cloudCopy.uploadFailed`,
    defaultMessage: `The upload couldn't be completed.`,
  },
});
var brn = Xj({
  id: `desktop.cloudCopy.tooManyFiles`,
  defaultMessage: `The document uses more than {limit} files.`,
});
function xrn() {
  return React.useContext(CloudCopyContext);
}

function Srn(arg1, arg2) {
  if (arg2.revision <= arg1.revision) return arg1;
  let { status } = arg2.job,
    result = arg1.jobs.filter((item) => item.id !== arg2.job.id);
  status !== ji.Dismissed && result.push(arg2.job);
  return {
    jobs: result,
    revision: arg2.revision,
    settled: Mi(status) ? arg1.settled : arg2.revision,
  };
}

function CloudCopyProvider({ children }) {
  let intl = useIntl(),
    [state, setState] = React.useState(_rn),
    [asked, setAsked] = React.useState(),
    ref = React.useRef(new Map()),
    ref2 = React.useRef(void 0),
    callback = React.useCallback((arg1) => {
      localStorage.getItem(grn) === `true`
        ? IpcSingleton.getIPC().notify(`cloud-copy:start`, {
            uri: arg1.uri,
          })
        : setAsked(arg1);
    }, []),
    handleAction = (arg1, arg2) => {
      setAsked(void 0);
      arg1 &&
        asked &&
        (arg2 && localStorage.setItem(grn, `true`),
        IpcSingleton.getIPC().notify(`cloud-copy:start`, {
          uri: asked.uri,
        }));
    },
    memo = React.useMemo(
      () => new Set(state.jobs.filter((item) => Mi(item.status)).map((item) => item.sourceURI)),
      [state.jobs],
    );
  React.useEffect(() => {
    if (!platform.isElectron) return;
    let iPC = IpcSingleton.getIPC(),
      value = true,
      items = [],
      handleAction2 = (arg1) => {
        items ? items.push(arg1) : setState((arg12) => Srn(arg12, arg1));
      },
      handleAction3 = (arg1) => {
        if (value && items) {
          let result = items.reduce(Srn, {
            ...arg1,
            settled: 0,
          });
          items = void 0;
          setState(result);
        }
      };
    iPC.on(`cloud-copy:changed`, handleAction2);
    iPC.request(`cloud-copy:list`).then(handleAction3, (result) => {
      value &&
        (cloudCopiesLogger.warn(`Could not load cloud copy status`, result),
        Mu(result),
        handleAction3(_rn));
    });
    return () => {
      value = false;
      iPC.off(`cloud-copy:changed`, handleAction2);
      for (let value2 of ref.current.keys()) Qj.dismiss(value2);
      ref.current.clear();
    };
  }, []);
  React.useEffect(() => {
    if (!platform.isElectron) return;
    let iPC = IpcSingleton.getIPC(),
      handleAction2 = (arg1) =>
        arg1 === Pi.TooManyFiles
          ? intl.formatMessage(brn, {
              limit: 500,
            })
          : intl.formatMessage(yrn[arg1]),
      value = ref.current,
      value2 = new Map();
    for (let value3 of state.jobs) {
      if (value3.status === ji.Confirming) continue;
      let text = `cloud-copy-${value3.id}`;
      if ((value2.set(text, value3), value.get(text) === value3 && ref2.current === intl.locale))
        continue;
      let options = {
        id: text,
        duration: 1 / 0,
        closeButton: true,
        onDismiss: () => {
          ref.current.has(text) &&
            iPC.notify(`cloud-copy:dismiss`, {
              id: value3.id,
            });
        },
      };
      switch (value3.status) {
        case ji.Running:
          Qj.loading(
            intl.formatMessage(
              {
                id: `desktop.cloudCopy.saving`,
                defaultMessage: `Saving “{name}” to the cloud…`,
              },
              {
                name: value3.name,
              },
            ),
            {
              ...options,
              closeButton: false,
              dismissible: false,
              description: void 0,
              action: void 0,
            },
          );
          break;
        case ji.Done:
          Qj.success(
            intl.formatMessage(
              {
                id: `desktop.cloudCopy.saved`,
                defaultMessage: `“{name}” is saved to the cloud.`,
              },
              {
                name: value3.name,
              },
            ),
            {
              ...options,
              dismissible: true,
              description: value3.skippedFiles
                ? intl.formatMessage(
                    {
                      id: `desktop.cloudCopy.skippedFiles`,
                      defaultMessage: `{count, plural, one {# file couldn't be included.} other {# files couldn't be included.}}`,
                    },
                    {
                      count: value3.skippedFiles,
                    },
                  )
                : void 0,
              action: {
                label: intl.formatMessage({
                  id: `dashboard.menu.open`,
                  defaultMessage: `Open`,
                }),
                onClick: (event) => {
                  event.preventDefault();
                  iPC.notify(`cloud-copy:open`, {
                    id: value3.id,
                  });
                },
              },
            },
          );
          break;
        case ji.Failed:
          Qj.error(
            intl.formatMessage(
              {
                id: `desktop.cloudCopy.failed`,
                defaultMessage: `OpenCanvas couldn't save “{name}” to the cloud.`,
              },
              {
                name: value3.name,
              },
            ),
            {
              ...options,
              dismissible: true,
              description: value3.cause === void 0 ? void 0 : handleAction2(value3.cause),
              action: value3.canRetry
                ? {
                    label: intl.formatMessage({
                      id: `desktop.cloudCopy.retry`,
                      defaultMessage: `Try Again`,
                    }),
                    onClick: (event) => {
                      event.preventDefault();
                      iPC.notify(`cloud-copy:retry`, {
                        id: value3.id,
                      });
                    },
                  }
                : void 0,
            },
          );
          break;
        case ji.Dismissed:
          break;
        default: {
          let status = value3.status;
          cloudCopiesLogger.error(`Unknown cloud copy status`, status);
        }
      }
    }
    for (let value3 of value.keys()) value2.has(value3) || Qj.dismiss(value3);
    ref.current = value2;
    ref2.current = intl.locale;
  }, [intl, state]);
  return (
    <CloudCopyContext.Provider
      value={{
        ...state,
        active: memo,
        asked,
        start: callback,
        answer: handleAction,
      }}
    >
      {children}
    </CloudCopyContext.Provider>
  );
}

function wrn(arg1) {
  let ref = React.useRef({
    value: arg1,
    previous: arg1,
  });
  return React.useMemo(
    () => (
      ref.current.value !== arg1 &&
        ((ref.current.previous = ref.current.value), (ref.current.value = arg1)),
      ref.current.previous
    ),
    [arg1],
  );
}

var cF = `Checkbox`;
var [Trn, Ern] = createContextScope(cF);
var [Drn, Orn] = Trn(cF);

export { CloudCopyProvider, Drn, Orn, cF, wrn, xrn };
