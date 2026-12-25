import {
  CheckIcon,
  CuboidIcon,
  DialogDescriptionSlot,
  FileIcon,
  FormattedMessage,
  IpcSingleton,
  LoaderCircleIcon,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  React,
  Rr,
  ShareContainer,
  SkillChip,
  Tooltip,
  TrashIcon,
  apiHostName,
  cDt,
  classNames,
  defineMessages,
  ho,
  jsxRuntime,
  kan,
  oDt,
  sDt,
  tD,
  useIntl,
  zr,
} from "../runtime.js";

function SkillsMenu({ skills, selectedIndex, onSelect, onHighlight, onAddSkill, onRemoveSkill }) {
  let ref = React.useRef([]);
  React.useEffect(() => {
    ref.current[selectedIndex]?.scrollIntoView({
      block: `nearest`,
    });
  }, [selectedIndex]);
  return (
    <div className="absolute bottom-full left-0 right-0 mb-1.5 z-50 rounded-md border border-border bg-popover text-popover-foreground shadow-md overflow-hidden">
      <div className="max-h-80 overflow-y-auto p-1">
        {skills.map((item, index) => (
          <button
            ref={(element) => {
              ref.current[index] = element;
            }}
            type="button"
            className={classNames(
              `w-full flex items-center gap-2 px-2 py-1.5 rounded text-left text-[12px]`,
              index === selectedIndex && `bg-accent text-accent-foreground`,
            )}
            onMouseEnter={() => onHighlight(index)}
            onMouseDown={(event) => {
              event.preventDefault();
              onSelect(item);
            }}
            key={item.name}
          >
            <CuboidIcon
              className={`w-3.5 h-3.5 flex-shrink-0 ${item.custom ? `text-blue-500 dark:text-blue-400` : `text-purple-500 dark:text-purple-400`}`}
            />
            <span className="flex-shrink-0">{item.label}</span>
            {(item.author || item.location) && (
              <span className="flex-shrink-0 text-[11px] text-muted-foreground/70">
                {item.author || item.location}
              </span>
            )}
            <SkillChip skill={item} className="truncate text-[11px] text-muted-foreground" />
            {item.custom && !item.location && index === selectedIndex && (
              <TrashIcon
                onMouseDown={(event) => {
                  event.preventDefault();
                  event.stopPropagation();
                  onRemoveSkill(item.path, item.name);
                }}
                className="w-3.5 h-3.5 flex-shrink-0 text-foreground/70 hover:text-foreground/90"
              />
            )}
          </button>
        ))}
      </div>
      <button
        type="button"
        className={classNames(
          `w-full flex items-center gap-2 px-2 py-1.5 rounded text-[11px] text-foreground/70 border-t hover:text-accent-foreground`,
        )}
        onMouseDown={(event) => {
          event.preventDefault();
          onAddSkill();
        }}
        key={`add-skill`}
      >
        <span className="flex-shrink-0">
          <FormattedMessage id="agent.input.skills.addSkillFile" defaultMessage="Add SKILL.md file…" />
        </span>
      </button>
    </div>
  );
}

async function USn() {
  let token = (await IpcSingleton.getIPC().request(`get-session`))?.token;
  if (!token) throw Error(`No session credentials available`);
  return token;
}

function WSn(arg1) {
  let result = arg1.lastIndexOf(`.`);
  return result >= 0 ? arg1.slice(result).toLowerCase() : ``;
}

function GSn(arg1, arg2) {
  return Rr(WSn(arg1)) ? true : !!arg2?.toLowerCase().startsWith(`image/`);
}

function KSn(arg1) {
  return arg1.type !== `file` || arg1.is_disabled || arg1.is_uploading ? false : zr(WSn(arg1.name));
}

function qSn(arg1, arg2, arg3) {
  if (arg1?.workspaceId) {
    for (let value of arg2) {
      let result = value.workspaces.find((item) => item.id === arg1.workspaceId);
      if (result) return [result];
    }
    return [
      {
        id: arg1.workspaceId,
        name: arg1.label,
        slug: arg1.slug,
        role: `viewer`,
      },
    ];
  }
  let organizationId = arg1?.organizationId;
  return (
    (
      (organizationId ? arg2.find((item) => item.id === organizationId) : void 0) ??
      (arg3 ? ho(arg2, arg3) : arg2.find((item) => item.isPersonal))
    )?.workspaces ?? []
  );
}

async function JSn(arg1, arg2) {
  let value = await tD({
    api: oDt,
    pathParams: {
      workspaceId: arg1.id,
    },
    queryParams: {
      parentId: null,
      includeShares: false,
    },
    body: void 0,
    config: {
      baseUrl: apiHostName,
      authToken: arg2,
    },
  });
  if (!value.ok) {
    let value2 = await value.json().catch(() => null);
    throw Error(value2?.message || `Failed to list workspace files`);
  }
  return oDt.responseSchema
    .parse(await value.json())
    .filter(KSn)
    .map((item) => ({
      workspaceId: arg1.id,
      workspaceName: arg1.name,
      item,
    }));
}

var YSn = new Map();
function XSn(arg1) {
  return arg1?.workspaceId
    ? `ws:${arg1.workspaceId}`
    : arg1?.organizationId
      ? `org:${arg1.organizationId}`
      : `personal-default`;
}

function ZSn(arg1) {
  return YSn.get(arg1);
}

function QSn(arg1, arg2) {
  YSn.set(arg1, arg2);
}

function $Sn(arg1) {
  return arg1
    .map((item) => {
      let result = item.files
        .map(
          (item2) =>
            `${item2.item.id}:${item2.item.name}:${item2.item.size ?? ``}:${item2.item.mime_type ?? ``}`,
        )
        .join(`,`);
      return `${item.workspaceId}:${item.workspaceName}:{${result}}`;
    })
    .join(`|`);
}

function eCn(arg1, arg2) {
  return $Sn(arg1) === $Sn(arg2);
}

async function tCn() {
  let iPC = IpcSingleton.getIPC(),
    value = await USn(),
    [value2, value3] = await Promise.all([
      iPC.request(`get-current-workspace`),
      fetch(`${apiHostName}/user/workspaces`, {
        headers: {
          Authorization: `Bearer ${value}`,
        },
      }),
    ]);
  if (!value3.ok) throw Error(`Failed to load workspaces`);
  let value4 = await value3.json(),
    result = XSn(value2),
    result2 = qSn(value2, value4.organizations ?? [], value4.userId),
    value5 =
      result2.length === 0
        ? []
        : await Promise.all(
            result2.map(async (item) => {
              let value6 = await JSn(item, value);
              return {
                workspaceId: item.id,
                workspaceName: item.name,
                files: value6,
              };
            }),
          );
  QSn(result, value5);
  return {
    cacheKey: result,
    groups: value5,
  };
}

async function nCn() {
  return XSn(await IpcSingleton.getIPC().request(`get-current-workspace`));
}

function rCn(arg1) {
  return (
    (arg1 instanceof DOMException && arg1.name === `AbortError`) ||
    (arg1 instanceof Error && arg1.name === `AbortError`)
  );
}

async function iCn(arg1, arg2) {
  let value = await USn(),
    value2 = await tD({
      api: sDt,
      pathParams: {
        workspaceId: arg1.workspaceId,
        itemId: arg1.item.id,
      },
      body: void 0,
      config: {
        baseUrl: apiHostName,
        authToken: value,
        signal: arg2,
      },
    });
  if (!value2.ok) {
    let value4 = await value2.json().catch(() => null);
    throw Error(value4?.message || `Failed to download ${arg1.item.name}`);
  }
  let value3 = await oCn(value2, sDt.responseSchema, arg2);
  return {
    blob: value3,
    mime: arg1.item.mime_type || value3.type || kan(arg1.item.name),
  };
}

async function aCn(arg1, arg2) {
  let value = await USn(),
    value2 = await tD({
      api: cDt,
      pathParams: {
        workspaceId: arg1.workspaceId,
        itemId: arg1.item.id,
      },
      queryParams: {
        size: 256,
      },
      body: void 0,
      config: {
        baseUrl: apiHostName,
        authToken: value,
        signal: arg2,
      },
    });
  if (value2.status !== 404) {
    if (!value2.ok) {
      let value3 = await value2.json().catch(() => null);
      throw Error(value3?.message || `Failed to download thumbnail for ${arg1.item.name}`);
    }
    try {
      let value3 = await oCn(value2, cDt.responseSchema, arg2);
      return {
        blob: value3,
        mime: value3.type || `image/jpeg`,
      };
    } catch (error) {
      if (rCn(error) || arg2?.aborted) throw error;
      return;
    }
  }
}

async function oCn(arg1, value = sDt.responseSchema, arg3) {
  if (!(arg1.headers.get(`content-type`) ?? ``).includes(`application/json`)) return arg1.blob();
  let { url } = value.parse(await arg1.json()),
    value2 = await fetch(url, {
      signal: arg3,
    });
  if (!value2.ok) throw Error(`Failed to download file from signed URL`);
  return value2.blob();
}

async function sCn(arg1, arg2) {
  return (await aCn(arg1, arg2)) || iCn(arg1, arg2);
}

var cCn = defineMessages({
  loadFailed: {
    id: `agent.attachPicker.loadFailed`,
    defaultMessage: `Failed to load files`,
  },
  downloadFailed: {
    id: `agent.attachPicker.downloadFailed`,
    defaultMessage: `Failed to download files`,
  },
});
function _H(arg1) {
  return `${arg1.workspaceId}:${arg1.item.id}`;
}

function lCn(arg1) {
  let value = new Set();
  for (let value2 of arg1) for (let value3 of value2.files) value.add(_H(value3));
  return value;
}

function AttachmentFile({ file, checked, previewUrl, previewLoading, scrollRoot, onVisible, onToggle }) {
  let result = GSn(file.item.name, file.item.mime_type),
    intl = useIntl(),
    ref = React.useRef(null),
    ref2 = React.useRef(false);
  React.useEffect(() => {
    if (!result || previewUrl || !ref.current) return;
    let value = ref.current,
      value2 = new IntersectionObserver(
        (arg1) => {
          for (let value3 of arg1)
            value3.isIntersecting &&
              !ref2.current &&
              ((ref2.current = true), onVisible(file), value2.unobserve(value));
        },
        {
          root: scrollRoot,
          rootMargin: `80px 0px`,
          threshold: 0.01,
        },
      );
    value2.observe(value);
    return () => {
      value2.disconnect();
    };
  }, [result, previewUrl, scrollRoot, file, onVisible]);
  return (
    <Tooltip content={file.item.name} className="max-w-xs break-all">
      <button
        ref={ref}
        type="button"
        onClick={onToggle}
        className={classNames(
          `group relative flex flex-col overflow-hidden rounded-lg border text-left transition-colors`,
          checked
            ? `border-foreground ring-1 ring-foreground`
            : `border-border hover:border-foreground/30`,
        )}
      >
        <div className="relative flex aspect-square w-full items-center justify-center overflow-hidden bg-muted/70">
          {result && previewUrl ? (
            <img
              src={previewUrl}
              alt=""
              className="size-full object-cover object-center pointer-events-none select-none"
            />
          ) : result && previewLoading ? (
            <LoaderCircleIcon className="h-4 w-4 animate-spin text-foreground/40" />
          ) : (
            <div className="flex flex-col items-center gap-1.5 text-foreground/40">
              <FileIcon className="h-7 w-7" />
              <span className="max-w-[90%] truncate px-1 text-[10px] uppercase tracking-wide">
                {file.item.name.includes(`.`)
                  ? file.item.name.slice(file.item.name.lastIndexOf(`.`) + 1)
                  : intl.formatMessage({
                      id: `agent.attachPicker.fileType`,
                      defaultMessage: `file`,
                      description: `Shown on a file tile when the file name has no extension`,
                    })}
              </span>
            </div>
          )}
          {checked && (
            <span
              className="absolute right-1.5 top-1.5 flex h-4 w-4 items-center justify-center rounded-sm border border-foreground bg-foreground text-background shadow-sm"
              aria-hidden
            >
              <CheckIcon className="h-2.5 w-2.5" />
            </span>
          )}
        </div>
        <div className="border-t border-border bg-card px-2 py-1.5">
          <div className="truncate text-[11px] font-medium leading-snug">{file.item.name}</div>
        </div>
      </button>
    </Tooltip>
  );
}

function AttachmentPicker({ open, onOpenChange, onAttach }) {
  let [state, setState] = React.useState([]),
    [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState(false),
    intl = useIntl(),
    [state4, setState4] = React.useState(),
    [state5, setState5] = React.useState(new Set()),
    [state6, setState6] = React.useState({}),
    [state7, setState7] = React.useState({}),
    [scrollRoot, setScrollRoot] = React.useState(null),
    ref = React.useRef({}),
    ref2 = React.useRef(new Map()),
    ref3 = React.useRef(new Map()),
    ref4 = React.useRef(new Set()),
    ref5 = React.useRef(new AbortController()),
    ref6 = React.useRef(void 0),
    ref7 = React.useRef([]),
    ref8 = React.useRef(0),
    ref9 = React.useRef(open);
  ref9.current = open;
  ref7.current = state;
  let callback = React.useCallback(() => {
      for (let value3 of Object.values(ref.current)) URL.revokeObjectURL(value3);
      ref.current = {};
      ref2.current.clear();
      ref4.current.clear();
      setState6({});
      setState7({});
    }, []),
    callback2 = React.useCallback(() => {
      ref5.current.abort();
      ref5.current = new AbortController();
      callback();
    }, [callback]),
    callback3 = React.useCallback((arg1) => {
      let result2 = lCn(arg1),
        options = {};
      for (let [value3, value4] of Object.entries(ref.current))
        result2.has(value3)
          ? (options[value3] = value4)
          : (URL.revokeObjectURL(value4),
            ref2.current.delete(value3),
            ref3.current.delete(value3),
            ref4.current.delete(value3));
      ref.current = options;
      setState6(options);
      setState7((arg12) => {
        let options2 = {};
        for (let [value3, value4] of Object.entries(arg12))
          result2.has(value3) && (options2[value3] = value4);
        return options2;
      });
    }, []),
    callback4 = React.useCallback(async (arg1) => {
      if (!GSn(arg1.item.name, arg1.item.mime_type) || !ref9.current) return;
      let result2 = _H(arg1);
      if (ref.current[result2] || ref4.current.has(result2)) return;
      let result3 = ref2.current.get(result2);
      if (result3) {
        let result4 = URL.createObjectURL(result3.blob);
        ref.current[result2] = result4;
        setState6((arg12) => ({
          ...arg12,
          [result2]: result4,
        }));
        return;
      }
      let signal = ref5.current.signal;
      ref4.current.add(result2);
      setState7((arg12) => ({
        ...arg12,
        [result2]: true,
      }));
      try {
        let { blob, mime } = await sCn(arg1, signal);
        if (signal.aborted || !ref9.current) return;
        ref2.current.set(result2, {
          blob,
          mime,
        });
        let result4 = URL.createObjectURL(blob);
        ref.current[result2] = result4;
        setState6((arg12) => ({
          ...arg12,
          [result2]: result4,
        }));
      } catch (error) {
        if (rCn(error) || signal.aborted) return;
      } finally {
        ref4.current.delete(result2);
        signal.aborted ||
          setState7((arg12) => {
            let options = {
              ...arg12,
            };
            delete options[result2];
            return options;
          });
      }
    }, []),
    callback5 = React.useCallback(
      (arg1) => {
        eCn(ref7.current, arg1) || (setState(arg1), callback3(arg1));
      },
      [callback3],
    ),
    callback6 = React.useCallback(async () => {
      let value3 = ++ref8.current;
      setState4(void 0);
      setState5(new Set());
      let value4 = await nCn();
      if (value3 !== ref8.current) return;
      let result2 = ZSn(value4);
      result2 ? (setState(result2), setState2(false)) : (setState([]), setState2(true));
      try {
        let { groups } = await tCn();
        if (value3 !== ref8.current) return;
        callback5(groups);
      } catch (error) {
        if (value3 !== ref8.current) return;
        result2 || setState([]);
        setState4(error instanceof Error ? error.message : cCn.loadFailed);
      } finally {
        value3 === ref8.current && setState2(false);
      }
    }, [callback5]);
  React.useEffect(() => {
    open ? callback6() : (callback2(), setState5(new Set()), setState4(void 0));
  }, [open, callback6, callback2]);
  React.useEffect(
    () => () => {
      ref5.current.abort();
      ref6.current?.abort();
      for (let value3 of Object.values(ref.current)) URL.revokeObjectURL(value3);
      ref.current = {};
      ref2.current.clear();
      ref3.current.clear();
      ref4.current.clear();
    },
    [],
  );
  let memo = React.useMemo(() => {
      let items = [];
      for (let value3 of state)
        for (let value4 of value3.files) state5.has(_H(value4)) && items.push(value4);
      return items;
    }, [state, state5]),
    callback7 = React.useCallback((arg1) => {
      let result2 = _H(arg1);
      setState5((arg12) => {
        let value3 = new Set(arg12);
        value3.has(result2) ? value3.delete(result2) : value3.add(result2);
        return value3;
      });
    }, []),
    callback8 = React.useCallback(async () => {
      if (memo.length === 0) return;
      callback2();
      let value3 = new AbortController();
      ref6.current = value3;
      setState3(true);
      setState4(void 0);
      try {
        let items = [];
        for (let value4 of memo) {
          let result2 = _H(value4),
            result3 = ref3.current.get(result2);
          if (result3)
            items.push(
              new File([result3.blob], value4.item.name, {
                type: result3.mime,
              }),
            );
          else {
            let { blob, mime } = await iCn(value4, value3.signal);
            ref3.current.set(result2, {
              blob,
              mime,
            });
            items.push(
              new File([blob], value4.item.name, {
                type: mime,
              }),
            );
          }
        }
        await onAttach(items);
        onOpenChange(false);
      } catch (error) {
        if (rCn(error) || value3.signal.aborted) return;
        setState4(error instanceof Error ? error.message : cCn.downloadFailed);
      } finally {
        ref6.current === value3 && (ref6.current = void 0);
        setState3(false);
      }
    }, [memo, onAttach, onOpenChange, callback2]),
    value = typeof state4 == `string` || state4 === void 0 ? state4 : intl.formatMessage(state4),
    result = state.reduce((total, item) => total + item.files.length, 0),
    value2 = state.length > 1;
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange}>
      <ModalContent
        className="max-w-lg gap-3 p-4 outline-none !slide-in-from-top-0 !slide-in-from-left-0 !slide-out-to-top-0 !slide-out-to-left-0"
        onOpenAutoFocus={(event) => event.preventDefault()}
        onCloseAutoFocus={(event) => event.preventDefault()}
      >
        <ModalHeader className="space-y-1">
          <ModalTitle className="text-sm">
            <FormattedMessage id="agent.attachPicker.title" defaultMessage="Attach from workspace" />
          </ModalTitle>
          <ModalDescription className="text-xs text-foreground/60">
            <FormattedMessage
              id="agent.attachPicker.description"
              defaultMessage="Choose images or text files from your cloud workspace."
            />
          </ModalDescription>
        </ModalHeader>
        <div
          ref={setScrollRoot}
          className="max-h-96 min-h-40 overflow-y-auto rounded-md border border-border p-2"
        >
          {state2 ? (
            <div className="flex h-40 items-center justify-center gap-2 text-xs text-foreground/50">
              <LoaderCircleIcon className="h-3.5 w-3.5 animate-spin" />
              <FormattedMessage id="agent.attachPicker.loading" defaultMessage="Loading files…" />
            </div>
          ) : state4 && result === 0 ? (
            <div className="flex h-40 items-center justify-center px-4 text-center text-xs text-destructive">
              {value}
            </div>
          ) : result === 0 ? (
            <div className="flex h-40 items-center justify-center px-4 text-center text-xs text-foreground/50">
              <FormattedMessage
                id="agent.attachPicker.empty"
                defaultMessage="No attachable files in this workspace."
              />
            </div>
          ) : (
            <div className="space-y-3">
              {state.map((item) => (
                <div className="space-y-2" key={item.workspaceId}>
                  {value2 && (
                    <div className="px-0.5 text-[11px] font-medium uppercase tracking-wide text-foreground/40">
                      {item.workspaceName}
                    </div>
                  )}
                  {item.files.length === 0 ? (
                    <div className="px-0.5 py-2 text-xs text-foreground/40">
                      <FormattedMessage id="agent.attachPicker.noFiles" defaultMessage="No files" />
                    </div>
                  ) : (
                    <div className="grid grid-cols-3 gap-2">
                      {item.files.map((item2) => {
                        let result2 = _H(item2);
                        return (
                          <AttachmentFile
                            file={item2}
                            checked={state5.has(result2)}
                            previewUrl={state6[result2]}
                            previewLoading={!!state7[result2]}
                            scrollRoot={scrollRoot}
                            onVisible={callback4}
                            onToggle={() => callback7(item2)}
                            key={result2}
                          />
                        );
                      })}
                    </div>
                  )}
                </div>
              ))}
            </div>
          )}
        </div>
        {state4 && result > 0 && <p className="text-xs text-destructive">{value}</p>}
        <ModalFooter className="w-full flex-col gap-0 sm:flex-col sm:space-x-0">
          <ShareContainer
            type="button"
            onClick={() => void callback8()}
            disabled={state3 || memo.length === 0}
          >
            {state3 ? (
              <jsxRuntime.Fragment>
                <LoaderCircleIcon className="mr-1.5 h-4 w-4 animate-spin" />
                <FormattedMessage id="agent.attachPicker.attaching" defaultMessage="Attaching…" />
              </jsxRuntime.Fragment>
            ) : (
              <FormattedMessage
                id="agent.attachPicker.attach"
                defaultMessage="{count, plural, =0 {Attach} other {Attach (#)}}"
                values={{
                  count: memo.length,
                }}
              />
            )}
          </ShareContainer>
        </ModalFooter>
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

export { AttachmentPicker, SkillsMenu };
