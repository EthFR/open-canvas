import {
  ArrowLeftIcon,
  Bjt,
  Br,
  Button,
  CEt,
  Can,
  Cin,
  DEt,
  Fi,
  Ib,
  Ijt,
  IpcSingleton,
  Lb,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  React,
  SEt,
  San,
  Sin,
  TEt,
  WebHostContext,
  XGe,
  YGe,
  apiHostName,
  bEt,
  classNames,
  e7,
  han,
  iM,
  jw,
  man,
  nD,
  platform,
  tD,
  ta,
  useIntl,
  useOptionalSceneManager,
  va,
  xEt,
  xan,
} from "../runtime.js";

function WebHostProvider({
  webHostName,
  publicShareToken,
  shareVersion,
  verifiedViewerEmail,
  enableOwner,
  cloudDocument,
  pencilEditor,
  children,
}) {
  let optionalSceneManager = useOptionalSceneManager(),
    result = iM(),
    origin = cloudDocument?.origin,
    shareId = cloudDocument?.shareId,
    value = cloudDocument?.canManage ?? false,
    memo = React.useMemo(() => {
      if (optionalSceneManager != null) {
        if (publicShareToken)
          return new man(
            new Sin({
              webHostName,
              shareToken: publicShareToken,
              shareVersion,
              verifiedViewerEmail,
            }),
            optionalSceneManager,
          );
        if (origin && shareId)
          return new man(
            new Cin({
              webHostName: origin,
              shareId,
              sessionManager: result,
              canManage: value,
              credentials: platform.isBrowser ? `include` : `omit`,
              canAttachFromWorkspace: !platform.isBrowser,
            }),
            optionalSceneManager,
          );
        if (enableOwner) return new man(new Can(result), optionalSceneManager);
      }
    }, [
      optionalSceneManager,
      result,
      webHostName,
      publicShareToken,
      shareVersion,
      verifiedViewerEmail,
      enableOwner,
      origin,
      shareId,
      value,
    ]);
  React.useEffect(() => {
    if (memo != null)
      return (
        memo.start(),
        () => {
          memo.stop();
        }
      );
  }, [memo]);
  React.useEffect(() => {
    if (memo != null && pencilEditor != null)
      return (
        pencilEditor.setCommentsSource(new han(memo)),
        () => {
          pencilEditor.setCommentsSource(void 0);
        }
      );
  }, [memo, pencilEditor]);
  return <WebHostContext.Provider value={memo}>{children}</WebHostContext.Provider>;
}

function FF() {
  let context = React.useContext(WebHostContext);
  if (!context) throw Error(`useShareComments must be used within a ShareCommentsProvider`);
  return context;
}

function Ean() {
  return React.useContext(WebHostContext);
}

function Dan() {
  return () => {};
}

function Oan() {}

function IF(arg1) {
  return React.useSyncExternalStore(
    arg1 == null ? Dan : arg1.subscribe,
    arg1 == null ? Oan : arg1.getState,
  );
}

function kan(arg1) {
  let result = arg1.toLowerCase();
  return result.endsWith(`.pen`)
    ? `application/octet-stream`
    : result.endsWith(`.png`)
      ? `image/png`
      : result.endsWith(`.jpg`) || result.endsWith(`.jpeg`)
        ? `image/jpeg`
        : result.endsWith(`.webp`)
          ? `image/webp`
          : result.endsWith(`.gif`)
            ? `image/gif`
            : result.endsWith(`.svg`)
              ? `image/svg+xml`
              : result.endsWith(`.md`)
                ? `text/markdown`
                : result.endsWith(`.woff2`)
                  ? `font/woff2`
                  : result.endsWith(`.woff`)
                    ? `font/woff`
                    : result.endsWith(`.ttf`)
                      ? `font/ttf`
                      : result.endsWith(`.otf`)
                        ? `font/otf`
                        : `application/octet-stream`;
}

var Aan = Promise.resolve();
var jan = new e7(Bjt);
async function Man(arg1) {
  let value = new Uint8Array(arg1.byteLength);
  value.set(arg1);
  let value2 = await jan.call(Ijt.Compress, {
    bytes: value.buffer,
  });
  return new Uint8Array(value2.bytes);
}

function Nan(arg1) {
  let result = Aan.then(() => Man(arg1));
  Aan = result.then(
    () => void 0,
    () => void 0,
  );
  return result;
}

var Pan = class extends Error {
  constructor() {
    super(`Share not found`);
    this.name = `ShareStatusNotFoundError`;
  }
};
async function Fan(arg1) {
  if ((arg1.shareId === void 0) == (arg1.fileToken === void 0))
    throw Error(`Exactly one of shareId or fileToken is required`);
  let value = await tD({
      api: CEt,
      queryParams: {
        targetWorkspaceId: arg1.targetWorkspaceId,
        ...(arg1.hintPath
          ? {
              hintPath: arg1.hintPath,
            }
          : {}),
        ...(arg1.shareId === void 0
          ? {
              fileToken: arg1.fileToken,
            }
          : {
              shareId: arg1.shareId,
            }),
      },
      body: void 0,
      config: {
        baseUrl: arg1.backendHostname,
        authToken: arg1.token,
        signal: arg1.signal,
      },
    }),
    value2 = await value.json();
  if (value.status === 404) throw new Pan();
  if (!value.ok) throw Error(value2?.message || `Failed to get share status`);
  let result = CEt.responseSchema.safeParse(value2);
  if (!result.success) throw Error(`Invalid share status response: ${nD(result)}`);
  return result.data;
}

function LF(arg1) {
  return arg1.status === `creating` || arg1.status === `uploading` || arg1.status === `finalizing`;
}

function Ian(arg1) {
  return arg1.status === `error`
    ? {
        status: `idle`,
        progress: 0,
        shareId: arg1.shareId,
        shareToken: arg1.shareToken,
        shareUrl: arg1.shareUrl,
      }
    : arg1;
}

var RF = class extends Error {
  constructor(arg1, arg2) {
    super(arg1);
    this.status = arg2;
    this.name = `ShareUploadHttpError`;
  }
};
var Lan = 6e4;
var Ran = 18e4;
var zan = 15e3;
var Ban = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `ShareUploadTimeoutError`;
  }
};
function Van(arg1) {
  if (typeof AbortSignal < `u` && `timeout` in AbortSignal) return AbortSignal.timeout(arg1);
  let value = new AbortController();
  setTimeout(() => value.abort(), arg1);
  return value.signal;
}

async function Han(arg1) {
  return ron(arg1.document.content);
}

async function Uan(arg1, arg2) {
  let value = await con(son(arg1, arg2));
  return {
    fingerprint: value
      .map((item) => `${item.path}:${item.sha256}`)
      .sort()
      .join(`|`),
    hashed: value,
  };
}

async function Wan(arg1) {
  let value = await tD({
      api: TEt,
      body: {
        shareId: arg1.shareId,
        ...arg1.body,
      },
      config: {
        baseUrl: arg1.backendHostname,
        authToken: arg1.token,
        signal: arg1.signal,
      },
    }),
    value2 = await value.json();
  if (!value.ok) throw Error(value2?.message || `Failed to update share access`);
  let result = TEt.responseSchema.safeParse(value2);
  if (!result.success) throw Error(`Invalid share access response: ${nD(result)}`);
  return result.data;
}

var Gan = [0, 0, 0, 0];
async function Kan(arg1, value = Gan) {
  try {
    let children = arg1.documentManager.document.coverPage.children;
    if (children.length === 0) return;
    let result = jw(arg1, children, {
        type: Ib.PNG,
        scale: 1,
        resolution: Br,
        resolutionMode: Lb.Max,
        backgroundColor: value,
      }),
      value2,
      value3 = await Promise.race([
        result.then((result2) => result2.data),
        new Promise((arg12) => {
          value2 = setTimeout(() => arg12(void 0), zan);
        }),
      ]);
    value2 !== void 0 && clearTimeout(value2);
    return value3;
  } catch {
    return;
  }
}

async function qan({
  params,
  sceneManager,
  token,
  backendHostname,
  setShareUploadTask,
  onBackgroundError,
  awaitCompletion = false,
}) {
  let result = ton(zF(params.draft.document.uri)),
    result2 = son(params.draft, params.skipAssetSources);
  if (result2.length === 0) throw Error(`No files to share`);
  if (result2.length > 500)
    throw Error(
      `This share has ${result2.length} files, but shares are limited to 500. Remove some files or assets and try again.`,
    );
  if (!result2.some((item) => item.path === result))
    throw Error(`Document path does not match any snapshot file (expected entry "${result}")`);
  setShareUploadTask((arg1) => ({
    ...arg1,
    status: `creating`,
    progress: 5,
    errorMessage: void 0,
    mode: params.mode ?? `snapshot`,
  }));
  let value = params.precomputedHashed ?? (await con(result2)),
    value2 = params.includePreview === false ? void 0 : await lon(sceneManager);
  setShareUploadTask((arg1) => ({
    ...arg1,
    status: `creating`,
    progress: Math.max(arg1.progress, 10),
    errorMessage: void 0,
  }));
  let value3 = await tD({
      api: bEt,
      body: {
        rootFilePath: result,
        files: value.map((item) => ({
          path: item.path,
          sha256: item.sha256,
          size: item.size,
          contentType: item.contentType,
        })),
        ...(params.shareId
          ? {
              shareId: params.shareId,
            }
          : {}),
        ...(params.sourcePathAtShare
          ? {
              sourcePathAtShare: params.sourcePathAtShare,
            }
          : {}),
        ...(params.shareId
          ? {}
          : {
              fileToken: params.fileToken,
            }),
        ...(params.workspaceId
          ? {
              workspaceId: params.workspaceId,
            }
          : {}),
        ...(params.mode
          ? {
              mode: params.mode,
            }
          : {}),
        ...(value2
          ? {
              preview: {
                sha256: value2.sha256,
                size: value2.size,
                contentType: value2.contentType,
              },
            }
          : {}),
      },
      config: {
        baseUrl: backendHostname,
        authToken: token,
        signal: Van(Lan),
      },
    }),
    value4 = await value3.json();
  if (!value3.ok) throw new RF(value4?.message || `Failed to start share`, value3.status);
  let result3 = bEt.responseSchema.safeParse(value4);
  if (!result3.success) throw Error(`Invalid share start response: ${nD(result3)}`);
  let { shareId, shareToken, shareUrl, versionId, missing, uploads, complete } = result3.data,
    value5 = new Set(missing),
    items = [
      ...value.filter((item) => value5.has(item.sha256)),
      ...(value2 && value5.has(value2.sha256) ? [value2] : []),
    ],
    result4 = items.reduce((total, item) => total + item.size, 0),
    value6 = await Han(params.draft);
  sceneManager.fileManager.markFileTokenConsumed(params.fileToken);
  San(params.fileToken, {
    shareId,
    shareUrl,
    shareToken,
    lastSeenPath: va(params.documentPath),
    ...(value6
      ? {
          sharedRootContentSha256: value6,
        }
      : {}),
  });
  let options = {
    shareId,
    shareToken,
    shareUrl,
    ...(value6
      ? {
          sharedRootContentSha256: value6,
        }
      : {}),
  };
  if (complete)
    return (
      setShareUploadTask((arg1) => ({
        ...arg1,
        status: `complete`,
        shareId,
        shareToken,
        shareUrl,
        progress: 100,
      })),
      options
    );
  setShareUploadTask((arg1) => ({
    ...arg1,
    status: `uploading`,
    shareId,
    shareToken,
    shareUrl,
    progress: Math.max(arg1.progress, 15),
  }));
  let value7 = uploads ?? [];
  if (items.length > 0 && value7.length === 0) {
    let value8 = await tD({
        api: xEt,
        body: {
          shareId,
          versionId,
          uploads: items.map((item) => ({
            sha256: item.sha256,
            size: item.size,
            contentType: item.contentType,
          })),
        },
        config: {
          baseUrl: backendHostname,
          authToken: token,
          signal: Van(Lan),
        },
      }),
      value9 = await value8.json();
    if (!value8.ok) throw new RF(value9?.message || `Failed to sign share uploads`, value8.status);
    let result6 = xEt.responseSchema.safeParse(value9);
    if (!result6.success) throw Error(`Invalid share sign response: ${nD(result6)}`);
    value7 = result6.data.uploads;
  }
  let handleAction = (arg1) => {
      let value8 = result4 > 0 ? arg1 / result4 : 1;
      setShareUploadTask((arg12) => ({
        ...arg12,
        status: `uploading`,
        shareId,
        shareToken,
        shareUrl,
        progress: Math.min(95, Math.max(arg12.progress, 15 + Math.floor(value8 * 80))),
      }));
    },
    result5 = (async () => {
      try {
        let value8 = new Map(value7.map((item) => [item.sha256, item])),
          result6 = items
            .map((item) => {
              let result9 = value8.get(item.sha256);
              return result9
                ? {
                    file: item,
                    slot: result9,
                  }
                : void 0;
            })
            .filter((item) => item !== void 0),
          result7 = Array(result6.length).fill(0),
          handleAction2 = () => {
            handleAction(result7.reduce((total, item) => total + item, 0));
          };
        await eon($an, result6.length, async (arg1) => {
          let value11 = result6[arg1],
            value12 = await value11.file.getBytes();
          await ion(value11.slot.signedUploadUrl, value12, value11.slot.headers, (arg12) => {
            result7[arg1] = arg12;
            handleAction2();
          });
          result7[arg1] = value11.file.size;
          handleAction2();
        });
        setShareUploadTask((arg1) => ({
          ...arg1,
          status: `finalizing`,
          progress: Math.max(arg1.progress, 95),
          shareId,
          shareToken,
          shareUrl,
        }));
        let value9 = await tD({
            api: SEt,
            body: {
              shareId,
              versionId,
              rootFilePath: result,
              files: value.map((item) => ({
                path: item.path,
                sha256: item.sha256,
                size: item.size,
                contentType: item.contentType,
              })),
              ...(value2
                ? {
                    preview: {
                      sha256: value2.sha256,
                      size: value2.size,
                      contentType: value2.contentType,
                    },
                  }
                : {}),
              ...(params.mode
                ? {
                    mode: params.mode,
                  }
                : {}),
            },
            config: {
              baseUrl: backendHostname,
              authToken: token,
              signal: Van(Lan),
            },
          }),
          value10 = await value9.json();
        if (!value9.ok) throw new RF(value10?.message || `Failed to finish share`, value9.status);
        let result8 = SEt.responseSchema.safeParse(value10);
        if (!result8.success) throw Error(`Invalid share finish response: ${nD(result8)}`);
        let options2 = {
          shareId,
          shareToken: result8.data.shareToken,
          shareUrl: result8.data.shareUrl,
          ...(value6
            ? {
                sharedRootContentSha256: value6,
              }
            : {}),
        };
        setShareUploadTask((arg1) => ({
          ...arg1,
          status: `complete`,
          progress: 100,
          shareId,
          shareToken: options2.shareToken,
          shareUrl: options2.shareUrl,
        }));
        return options2;
      } catch (error) {
        let value8 = error instanceof Error ? error.message : `Failed to upload share assets`;
        throw (
          onBackgroundError?.(value8),
          setShareUploadTask((arg1) => ({
            ...arg1,
            status: `error`,
            progress: arg1.progress,
            shareId,
            shareToken,
            shareUrl,
            errorMessage: value8,
          })),
          error instanceof Error ? error : Error(value8)
        );
      }
    })();
  return awaitCompletion ? result5 : (result5.catch(() => {}), options);
}

async function Jan({ shareId, fileToken, token, backendHostname }) {
  let value = await tD({
      api: DEt,
      body: {
        shareId,
        action: `delete`,
      },
      config: {
        baseUrl: backendHostname,
        authToken: token,
      },
    }),
    value2 = await value.json();
  if (!value.ok) throw Error(value2?.message || `Failed to stop sharing`);
  let result = DEt.responseSchema.safeParse(value2);
  if (!result.success) throw Error(`Invalid share delete response: ${nD(result)}`);
  xan(fileToken);
}

async function Yan(arg1, arg2) {
  let value = await new Promise((arg12, arg22) => {
    let items = [],
      value2 = new XGe((arg13, arg23, arg3) => {
        if (arg13) return arg22(arg13);
        if ((arg23 && items.push(arg23), arg3)) {
          let result = items.reduce((total, item) => total + item.length, 0),
            value3 = new Uint8Array(result),
            number = 0;
          for (let value4 of items) (value3.set(value4, number), (number += value4.length));
          arg12(value3);
        }
      });
    uon(value2, zF(arg1.document.uri), arg1.document.content);
    for (let value3 of arg1.libraries.values()) uon(value2, zF(value3.uri), value3.content);
    (async () => {
      try {
        for (let { from, path, optional } of aon(arg1, arg2?.skipAssetSources)) {
          let value3;
          try {
            value3 = await oon(from);
          } catch (error) {
            if (optional) continue;
            throw error;
          }
          (optional && value3.byteLength === 0) || uon(value2, path, value3);
        }
        value2.end();
      } catch (error) {
        arg22(error);
      }
    })();
  });
  return {
    ...don(arg1),
    zipData: value,
  };
}

function Xan(arg1) {
  return [
    ...arg1.libraries.keys(),
    ...arg1.images.keys(),
    ...arg1.fonts.keys(),
    ...arg1.scripts.keys(),
    ...arg1.shaders.keys(),
  ];
}

function Zan(arg1) {
  return don(arg1);
}

var Qan = 8;
var $an = 6;
async function eon(arg1, arg2, arg3) {
  if (arg2 <= 0) return;
  let number = 0,
    handleAction = async () => {
      for (; number < arg2; ) await arg3(number++);
    };
  await Promise.all(
    Array.from(
      {
        length: Math.min(arg1, arg2),
      },
      () => handleAction(),
    ),
  );
}

function ton(arg1) {
  let result = arg1.trim();
  return (
    result
      .split(`/`)
      .filter((item) => item.length > 0)
      .join(`/`) || result
  );
}

var non = new WeakMap();
async function ron(arg1) {
  let result = non.get(arg1);
  if (result) return result;
  let value = new Uint8Array(arg1.byteLength);
  value.set(arg1);
  let value2 = await crypto.subtle.digest(`SHA-256`, value),
    result2 = Array.from(new Uint8Array(value2), (arg12) => arg12.toString(16).padStart(2, `0`)).join(
      ``,
    );
  non.set(arg1, result2);
  return result2;
}

function ion(arg1, arg2, arg3, arg4, value = Ran) {
  return new Promise((arg12, arg22) => {
    let value2 = new XMLHttpRequest();
    value2.open(`PUT`, arg1, true);
    value2.timeout = value;
    for (let [value3, value4] of Object.entries(arg3)) value2.setRequestHeader(value3, value4);
    value2.upload.onprogress = (arg13) => {
      arg13.lengthComputable ? arg4(arg13.loaded) : arg4(arg2.byteLength);
    };
    value2.onload = () => {
      value2.status >= 200 && value2.status < 300
        ? (arg4(arg2.byteLength), arg12())
        : arg22(Error(`Upload to storage failed`));
    };
    value2.onerror = () => {
      arg22(Error(`Upload to storage failed`));
    };
    value2.onabort = () => {
      arg22(Error(`Upload cancelled`));
    };
    value2.ontimeout = () => {
      arg22(new Ban(`Upload to storage timed out`));
    };
    value2.send(
      new Blob([new Uint8Array(arg2)], {
        type: arg3[`Content-Type`],
      }),
    );
  });
}

function zF(arg1) {
  return arg1.decodedPath
    .split(`/`)
    .filter((item) => item.length > 0)
    .join(`/`);
}

function* aon(arg1, arg2, value = false) {
  for (let value2 of [arg1.images, arg1.fonts, arg1.scripts, arg1.shaders])
    for (let [value3, value4] of value2)
      value3 &&
        !arg2?.has(value3) &&
        (yield {
          from: value3,
          to: value4,
          path: zF(value4),
          optional: false,
        });
  if (value)
    for (let [value2, value3] of arg1.browserPreviews)
      value2 &&
        !arg2?.has(value2) &&
        (yield {
          from: value2,
          to: value3,
          path: zF(value3),
          optional: true,
        });
}

async function oon(arg1) {
  let iPC = IpcSingleton.getIPC();
  return new Uint8Array(await iPC.request(`read-file`, arg1));
}

function son(arg1, arg2) {
  let items = [];
  items.push({
    path: zF(arg1.document.uri),
    getBytes: async () => arg1.document.content,
    compressAsSharePen: true,
  });
  for (let value of arg1.libraries.values())
    items.push({
      path: zF(value.uri),
      getBytes: async () => value.content,
      compressAsSharePen: true,
    });
  for (let { from, path, optional } of aon(arg1, arg2, true))
    items.push({
      path,
      getBytes: () => oon(from),
      optional,
    });
  return items;
}

async function con(arg1) {
  let result = Array(arg1.length);
  await eon(Qan, arg1.length, async (arg12) => {
    let value = arg1[arg12],
      value2;
    try {
      value2 = await value.getBytes();
    } catch (error) {
      if (value.optional) return;
      throw error;
    }
    let result2 = kan(value.path);
    value.compressAsSharePen && ((value2 = await Nan(value2)), (result2 = ta));
    value2.byteLength !== 0 &&
      (result[arg12] = {
        path: value.path,
        sha256: await ron(value2),
        size: value2.byteLength,
        contentType: result2,
        getBytes: async () => value2,
      });
  });
  return result.filter((item) => item !== void 0);
}

async function lon(arg1) {
  let value = await Kan(arg1, arg1.getBackgroundColor());
  if (value && value.byteLength !== 0)
    return {
      sha256: await ron(value),
      size: value.byteLength,
      contentType: `image/png`,
      getBytes: async () => value,
    };
}

function uon(arg1, arg2, arg3) {
  let value = new YGe(arg2);
  arg1.add(value);
  value.push(arg3, true);
}

function don(arg1) {
  return {
    document: arg1.document.uri,
    libraries: Array.from(arg1.libraries.keys().map(Fi.from)),
    images: Array.from(arg1.images.keys().map(Fi.from)),
    fonts: Array.from(arg1.fonts.keys().map(Fi.from)),
    scripts: Array.from(arg1.scripts.keys().map(Fi.from)),
    shaders: Array.from(arg1.shaders.keys().map(Fi.from)),
  };
}

function WebLoadingScreen() {
  let intl = useIntl();
  return (
    <div
      className="pennant-shape relative h-10 w-[30px]"
      role="img"
      aria-label={intl.formatMessage({
        id: `web.loading.label`,
        defaultMessage: `Loading`,
      })}
    >
      <div className="pennant-band pennant-fill-anim absolute inset-x-0 top-0 bg-foreground" />
    </div>
  );
}

function VF(arg1) {
  switch (arg1.ruleType) {
    case `email`:
    case `domain`:
      return `${arg1.ruleType}:${arg1.value}`;
    case `organization`:
    case `workspace`:
      return `${arg1.ruleType}:${arg1.id}`;
  }
}

function fon(arg1) {
  if (arg1.ruleType === `email` && arg1.email)
    return {
      ruleType: `email`,
      value: arg1.email,
    };
  if (arg1.ruleType === `domain` && arg1.domain)
    return {
      ruleType: `domain`,
      value: arg1.domain,
    };
  if (arg1.ruleType === `organization` && arg1.organizationId)
    return {
      ruleType: `organization`,
      id: arg1.organizationId,
    };
  if (arg1.ruleType === `workspace` && arg1.workspaceId)
    return {
      ruleType: `workspace`,
      id: arg1.workspaceId,
    };
}

function HF(arg1) {
  let items = [];
  for (let value of arg1) {
    if (value.ruleType === `anyone`) continue;
    let result = fon(value);
    result && items.push(result);
  }
  return items;
}

function pon(arg1) {
  return arg1
    .map((item) => VF(item))
    .sort()
    .join(`\0`);
}

function UF(arg1, arg2) {
  return pon(arg1) === pon(arg2);
}

function mon(arg1) {
  let value = arg1.editPolicyMode ?? `explicit`;
  return {
    mode: arg1.mode,
    viewRules: HF(arg1.viewRules),
    commentPolicyMode: arg1.commentPolicyMode,
    commentRules: arg1.commentPolicyMode === `inherit` ? [] : HF(arg1.commentRules),
    editPolicyMode: value,
    editRules: value === `inherit` ? [] : HF(arg1.editRules ?? []),
    downloadPolicyMode: arg1.downloadPolicyMode,
    downloadRules: arg1.downloadPolicyMode === `inherit` ? [] : HF(arg1.downloadRules ?? []),
  };
}

function WF(arg1, arg2) {
  if (!arg1 || !arg2) return false;
  let result = mon(arg2);
  return (
    arg1.mode !== result.mode ||
    arg1.commentPolicyMode !== result.commentPolicyMode ||
    arg1.editPolicyMode !== result.editPolicyMode ||
    arg1.downloadPolicyMode !== result.downloadPolicyMode ||
    (arg1.mode === `restricted` && !UF(arg1.viewRules, result.viewRules)) ||
    (arg1.commentPolicyMode === `explicit` && !UF(arg1.commentRules, result.commentRules)) ||
    (arg1.editPolicyMode === `explicit` && !UF(arg1.editRules, result.editRules)) ||
    (arg1.downloadPolicyMode === `explicit` && !UF(arg1.downloadRules, result.downloadRules))
  );
}

function GF(arg1, arg2) {
  return arg2 ? `${arg1} (@${arg2})` : arg1;
}

function hon(arg1, arg2, arg3) {
  return `${GF(arg1, arg3)} / ${arg2}`;
}

function gon(arg1) {
  return new Set(arg1.map((item) => VF(item)));
}

function _on(arg1) {
  let value = new Map();
  for (let value2 of arg1) {
    if (value2.kind === `organization`) {
      let result2 = value.get(value2.id);
      result2
        ? ((result2.organization = value2),
          (result2.organizationName = value2.name),
          (result2.ownerSlug = value2.slug))
        : value.set(value2.id, {
            organization: value2,
            organizationId: value2.id,
            organizationName: value2.name,
            ownerSlug: value2.slug,
            workspaces: [],
          });
      continue;
    }
    let result = value.get(value2.organizationId);
    result
      ? (result.workspaces.push(value2), (result.ownerSlug ??= value2.ownerSlug))
      : value.set(value2.organizationId, {
          organizationId: value2.organizationId,
          organizationName: value2.organizationName,
          ownerSlug: value2.ownerSlug,
          workspaces: [value2],
        });
  }
  return [...value.values()];
}

function von(arg1, arg2, arg3) {
  return arg3 === `view` && arg2.ruleType === `email` ? [arg2, ...arg1] : [...arg1, arg2];
}

function KF(arg1) {
  return arg1.map((item) => {
    switch (item.ruleType) {
      case `email`:
        return {
          ruleType: `email`,
          email: item.value,
        };
      case `domain`:
        return {
          ruleType: `domain`,
          domain: item.value,
        };
      case `organization`:
        return {
          ruleType: `organization`,
          organizationId: item.id,
        };
      case `workspace`:
        return {
          ruleType: `workspace`,
          workspaceId: item.id,
        };
      default:
        throw Error(`Unsupported access rule: ${JSON.stringify(item)}`);
    }
  });
}

function yon(arg1) {
  return {
    viewRules:
      arg1.mode === `anyone`
        ? [
            {
              ruleType: `anyone`,
            },
          ]
        : KF(arg1.viewRules),
    commentPolicyMode: arg1.commentPolicyMode,
    commentRules: arg1.commentPolicyMode === `explicit` ? KF(arg1.commentRules) : void 0,
    editPolicyMode: arg1.editPolicyMode,
    editRules: arg1.editPolicyMode === `explicit` ? KF(arg1.editRules) : void 0,
    downloadPolicyMode: arg1.downloadPolicyMode,
    downloadRules: arg1.downloadPolicyMode === `explicit` ? KF(arg1.downloadRules) : void 0,
  };
}

function qF(arg1, arg2) {
  if (!arg1) return [];
  let value =
      arg2 === `view`
        ? arg1.viewRules
        : arg2 === `comment`
          ? arg1.commentPolicyMode === `inherit`
            ? []
            : arg1.commentRules
          : arg2 === `edit`
            ? (arg1.editPolicyMode ?? `explicit`) === `inherit`
              ? []
              : (arg1.editRules ?? [])
            : arg1.downloadPolicyMode === `inherit`
              ? []
              : (arg1.downloadRules ?? []),
    items = [];
  for (let value2 of value)
    value2.ruleType !== `anyone` &&
      (value2.ruleType === `email` && value2.email
        ? items.push({
            ruleType: `email`,
            value: value2.email,
          })
        : value2.ruleType === `domain` && value2.domain
          ? items.push({
              ruleType: `domain`,
              value: value2.domain,
            })
          : value2.ruleType === `organization` && value2.organizationId
            ? items.push({
                ruleType: `organization`,
                id: value2.organizationId,
                name: value2.organizationName ?? value2.organizationId,
              })
            : value2.ruleType === `workspace` &&
              value2.workspaceId &&
              items.push({
                ruleType: `workspace`,
                id: value2.workspaceId,
                name: value2.workspaceName ?? value2.workspaceId,
              }));
  return items;
}

function bon(arg1, arg2) {
  if (arg1.ruleType === `organization`) {
    let result = arg2.find((item) => item.kind === `organization` && item.id === arg1.id);
    if (result)
      return {
        ...arg1,
        name: GF(result.name, result.slug),
      };
  }
  if (arg1.ruleType === `workspace`) {
    let result = arg2.find((item) => item.kind === `workspace` && item.id === arg1.id);
    if (result)
      return {
        ...arg1,
        name: hon(result.organizationName, result.workspaceName, result.ownerSlug),
      };
  }
  return arg1;
}

function xon(arg1, arg2) {
  let value = arg2 ? bon(arg1, arg2) : arg1;
  switch (value.ruleType) {
    case `email`:
      return value.value;
    case `domain`:
      return `*@${value.value}`;
    case `organization`:
    case `workspace`:
      return value.name;
  }
}

function Son(arg1, arg2) {
  let result = arg2.find((item) => item.kind === `organization` && item.id === arg1.id);
  if (result)
    return {
      primary: result.name,
      secondary: result.slug ? `(@${result.slug})` : void 0,
    };
  let result2 = /^(.*) \((@[^)]+)\)$/.exec(arg1.name);
  return result2?.[1] && result2[2]
    ? {
        primary: result2[1],
        secondary: `(${result2[2]})`,
      }
    : {
        primary: arg1.name,
      };
}

function Con(arg1, arg2) {
  let result = arg2.find((item) => item.kind === `workspace` && item.id === arg1.id);
  if (result)
    return {
      primary: result.workspaceName,
      secondary: GF(result.organizationName, result.ownerSlug),
    };
  let result2 = arg1.name.lastIndexOf(` / `);
  return result2 > 0
    ? {
        primary: arg1.name.slice(result2 + 3),
        secondary: arg1.name.slice(0, result2),
      }
    : {
        primary: arg1.name,
      };
}

async function won() {
  let iPC = IpcSingleton.getIPC(),
    [{ token: value2 }, value] = await Promise.all([
      iPC.request(`get-session`),
      iPC.request(`get-device-id`).catch(() => ({
        deviceId: void 0,
      })),
    ]);
  if (!value2) return [];
  let options = {
    Authorization: `Bearer ${value2}`,
  };
  value.deviceId && (options[`X-Device-Id`] = value.deviceId);
  let value3 = await fetch(`${apiHostName}/user/workspaces`, {
    headers: options,
  });
  if (!value3.ok) return [];
  let value4 = await value3.json(),
    items = [];
  for (let value5 of value4.organizations ?? []) {
    let value6 = value5.workspaces ?? [],
      result = value6.filter((item) => item.role !== `viewer`);
    if (value6.length > 0 && result.length === 0) continue;
    let ownerSlug = value5.ownerSlug;
    items.push({
      kind: `organization`,
      id: value5.id,
      name: value5.name,
      slug: ownerSlug,
    });
    for (let value7 of result)
      items.push({
        kind: `workspace`,
        id: value7.id,
        name: hon(value5.name, value7.name, ownerSlug),
        workspaceName: value7.name,
        organizationId: value5.id,
        organizationName: value5.name,
        ownerSlug,
      });
  }
  return items;
}

function Ton(arg1) {
  return arg1.kind === `organization`
    ? {
        ruleType: `organization`,
        id: arg1.id,
        name: GF(arg1.name, arg1.slug),
      }
    : {
        ruleType: `workspace`,
        id: arg1.id,
        name: arg1.name,
      };
}

var JF = `h-10`;
var Eon = `${JF} w-full bg-black text-sm font-medium text-white shadow-none hover:bg-black/90 hover:text-white dark:bg-white dark:text-black dark:hover:bg-white/90 dark:hover:text-black disabled:opacity-100 disabled:bg-zinc-200 disabled:text-muted-foreground dark:disabled:bg-muted dark:disabled:text-muted-foreground`;
function ShareContainer({ className, ...rest }) {
  return (
    <Button variant="ghost" className={classNames(Eon, `h-11`, className)} tabIndex={-1} {...rest} />
  );
}

function ShareSection({ className, children }) {
  return (
    <ModalFooter
      className={classNames(
        `!flex-col !items-stretch sm:!flex-col sm:!space-x-0`,
        `relative z-10 mt-auto w-full shrink-0 gap-3 bg-background pt-6`,
        className,
      )}
    >
      {children}
    </ModalFooter>
  );
}

function ShareHeader({ title, description, onBack }) {
  let intl = useIntl();
  return (
    <ModalHeader className="shrink-0 text-left">
      <div className="flex items-start gap-2">
        {onBack ? (
          <button
            type="button"
            className="-ml-1 mt-1 shrink-0 rounded-sm p-1 opacity-70 transition-opacity hover:opacity-100 focus:outline-none focus-visible:ring-2 focus-visible:ring-ring"
            onClick={onBack}
            aria-label={intl.formatMessage({
              id: `share.dialog.back`,
              defaultMessage: `Back`,
            })}
          >
            <ArrowLeftIcon className="size-4" />
          </button>
        ) : null}
        <div className="min-w-0 flex-1">
          <ModalTitle className="text-[20px] font-medium leading-normal tracking-normal">
            {title}
          </ModalTitle>
          {description ? (
            <ModalDescription className="mt-1.5 text-sm text-muted-foreground">
              {description}
            </ModalDescription>
          ) : null}
        </div>
      </div>
    </ModalHeader>
  );
}

function ShareBody({ children, centered = false, className }) {
  return (
    <p
      className={classNames(
        `text-[13px] leading-snug text-muted-foreground`,
        centered && `text-center`,
        className,
      )}
    >
      {children}
    </p>
  );
}

export {
  Con,
  Ean,
  FF,
  Fan,
  Han,
  IF,
  Ian,
  JF,
  Jan,
  Kan,
  LF,
  Pan,
  RF,
  ShareBody,
  ShareContainer,
  ShareHeader,
  ShareSection,
  Son,
  Ton,
  Uan,
  VF,
  WF,
  Wan,
  WebHostProvider,
  WebLoadingScreen,
  Xan,
  Yan,
  Zan,
  _on,
  gon,
  kan,
  qF,
  qan,
  von,
  won,
  xon,
  yon,
};
