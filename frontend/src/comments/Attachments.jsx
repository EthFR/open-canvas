import {
  $in,
  ATt,
  AlignmentButton,
  AttachmentPicker,
  BuildingComplexIcon,
  DialogDescriptionSlot,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuTrigger,
  FF,
  FormattedMessage,
  Hin,
  Iin,
  ImagePlusIcon,
  LoaderCircleIcon,
  Logger,
  Min,
  ModalContent,
  ModalTitle,
  Nin,
  PlusIcon,
  Qe,
  Qin,
  React,
  RotateCcwIcon,
  Tooltip,
  Win,
  XIcon,
  classNames,
  defineMessages,
  j4,
  jsxRuntime,
  useIntl,
} from "../runtime.js";

var attachmentDraftLogger = new Logger(`editor:attachment-draft`);
var kZ = (function (arg1) {
  arg1[(arg1.Uploading = 0)] = `Uploading`;
  arg1[(arg1.Ready = 1)] = `Ready`;
  arg1[(arg1.Failed = 2)] = `Failed`;
  return arg1;
})({});
function Xmr(arg1) {
  if (!arg1) return false;
  for (let value of arg1) if (value.kind === `file` && value.type.startsWith(`image/`)) return true;
  return false;
}

function Zmr(arg1) {
  let items = [];
  if (!arg1) return items;
  for (let value of arg1.files) value.type.startsWith(`image/`) && items.push(value);
  return items;
}

var Qmr = class extends Qe.default {
  constructor(arg1, arg2) {
    super();
    this.files = new Map();
    this.subscribe = (arg12) => (
      this.on(`change`, arg12),
      () => {
        this.off(`change`, arg12);
      }
    );
    this.getState = () => this.state;
    this.addFiles = (arg12) => {
      let result = this.state.items.slice(),
        items = [];
      for (let value of arg12) {
        if (result.length >= 8) break;
        let result2 = crypto.randomUUID(),
          result3 = Iin(value);
        result.push({
          localId: result2,
          fileName: value.name || `image`,
          previewUrl: URL.createObjectURL(value),
          progress: 0,
          status: result3 ? 2 : 0,
          error: result3,
        });
        result3 ||
          (this.files.set(result2, value),
          items.push({
            localId: result2,
            file: value,
          }));
      }
      if (items.length !== 0 || result.length !== this.state.items.length) {
        this.setState({
          items: result,
        });
        for (let { localId, file } of items) this.startUpload(localId, file);
      }
    };
    this.retry = (arg12) => {
      let result = this.files.get(arg12);
      result &&
        (this.updateItem(arg12, {
          status: 0,
          progress: 0,
          error: void 0,
          attachmentId: void 0,
        }),
        this.startUpload(arg12, result));
    };
    this.remove = (arg12) => {
      let items = [],
        value;
      for (let value2 of this.state.items)
        value2.localId === arg12 ? (value = value2) : items.push(value2);
      value &&
        (URL.revokeObjectURL(value.previewUrl),
        this.files.delete(arg12),
        this.setState({
          items,
        }),
        value.attachmentId &&
          Win({
            backend: this.backend,
            attachmentId: value.attachmentId,
            draftToken: this.state.draftToken,
          }).catch((error) => {
            attachmentDraftLogger.warn(
              `[ShareComments] failed to remove draft attachment`,
              String(error),
            );
          }));
    };
    this.reset = () => {
      this.revokePreviews();
      this.files.clear();
      Nin(this.sessionKey);
      this.setState({
        items: [],
        draftToken: Min(this.sessionKey),
        isDraggingOver: false,
      });
    };
    this.onPaste = (arg12) => {
      if (!Xmr(arg12.clipboardData?.items)) return;
      let items = [];
      for (let value of arg12.clipboardData.items)
        if (value.kind === `file` && value.type.startsWith(`image/`)) {
          let asFile = value.getAsFile();
          asFile && items.push(asFile);
        }
      items.length !== 0 && (arg12.preventDefault(), this.addFiles(items));
    };
    this.onDragOver = (arg12) => {
      Xmr(arg12.dataTransfer?.items) &&
        (arg12.preventDefault(),
        this.state.isDraggingOver ||
          this.setState({
            isDraggingOver: true,
          }));
    };
    this.onDragLeave = (arg12) => {
      arg12.currentTarget === arg12.target &&
        this.state.isDraggingOver &&
        this.setState({
          isDraggingOver: false,
        });
    };
    this.onDrop = (arg12) => {
      let result = Zmr(arg12.dataTransfer);
      result.length === 0
        ? this.state.isDraggingOver &&
          this.setState({
            isDraggingOver: false,
          })
        : (arg12.preventDefault(),
          arg12.stopPropagation(),
          this.setState({
            isDraggingOver: false,
          }),
          this.addFiles(result));
    };
    this.backend = arg1;
    this.sessionKey = arg2;
    this.state = {
      items: [],
      draftToken: Min(arg2),
      isDraggingOver: false,
    };
  }
  get items() {
    return this.state.items;
  }
  get draftToken() {
    return this.state.draftToken;
  }
  get isDraggingOver() {
    return this.state.isDraggingOver;
  }
  get canAttachFromWorkspace() {
    return this.backend.canAttachFromWorkspace;
  }
  get canAddMore() {
    return this.state.items.length < 8;
  }
  get uploading() {
    for (let value of this.state.items) if (value.status === 0) return true;
    return false;
  }
  get hasFailed() {
    for (let value of this.state.items) if (value.status === 2) return true;
    return false;
  }
  get readyAttachmentIds() {
    let items = [];
    for (let value of this.state.items)
      value.status === 1 && value.attachmentId && items.push(value.attachmentId);
    return items;
  }
  setState(arg1) {
    this.state = {
      ...this.state,
      ...arg1,
    };
    this.emit(`change`);
  }
  updateItem(arg1, arg2) {
    let result = this.state.items.slice();
    for (let number = 0; number < result.length; number++)
      result[number].localId === arg1 &&
        (result[number] = {
          ...result[number],
          ...arg2,
        });
    this.setState({
      items: result,
    });
  }
  startUpload(arg1, arg2) {
    let draftToken = this.state.draftToken;
    Hin({
      backend: this.backend,
      file: arg2,
      draftToken,
      onProgress: (event) => {
        this.updateItem(arg1, {
          progress: Math.min(event, 0.99),
        });
      },
    }).then(
      (result) => {
        this.updateItem(arg1, {
          status: 1,
          progress: 1,
          attachmentId: result.id,
          error: void 0,
        });
      },
      (result) => {
        this.updateItem(arg1, {
          status: 2,
          error:
            result instanceof Error
              ? result.message
              : j4().formatMessage({
                  id: `comments.attachment.uploadFailed`,
                  defaultMessage: `Upload failed`,
                }),
        });
      },
    );
  }
  dispose() {
    this.revokePreviews();
    this.files.clear();
  }
  revokePreviews() {
    for (let value of this.state.items) URL.revokeObjectURL(value.previewUrl);
  }
};
function $mr(arg1) {
  let { backend } = FF(),
    memo = React.useMemo(() => new Qmr(backend, arg1), [backend, arg1]);
  React.useEffect(
    () => () => {
      memo.dispose();
    },
    [memo],
  );
  React.useSyncExternalStore(memo.subscribe, memo.getState);
  return memo;
}

var shareCommentAttachmentGalleryLogger = new Logger(`editor:share-comment-attachment-gallery`);
var thr = 256;
var nhr = defineMessages({
  attachment: {
    id: `comments.attachment.alt`,
    defaultMessage: `Attachment`,
  },
});
function rhr(arg1, arg2) {
  let { backend } = FF(),
    result = Qin(arg1, arg2),
    [url, setUrl] = React.useState(result),
    [loading, setLoading] = React.useState(!result);
  React.useEffect(() => {
    let value = false,
      result2 = Qin(arg1, arg2);
    if (result2) (setUrl(result2), setLoading(false));
    else
      return (
        setUrl(void 0),
        setLoading(true),
        $in({
          backend,
          attachmentId: arg1,
          size: arg2,
        }).then(
          (result3) => {
            value || (setUrl(result3), setLoading(false));
          },
          (result3) => {
            shareCommentAttachmentGalleryLogger.error(
              `[ShareComments] failed to load attachment image`,
              String(result3),
            );
            value || setLoading(false);
          },
        ),
        () => {
          value = true;
        }
      );
  }, [arg1, backend, arg2]);
  return {
    url,
    loading,
  };
}

function CommentAttachment({ attachment, onOpen }) {
  let intl = useIntl(),
    [state, setState] = React.useState(false),
    { url, loading } = rhr(attachment.id, state ? void 0 : thr);
  return (
    <button
      type="button"
      onClick={onOpen}
      disabled={loading && !url}
      className="relative h-14 w-14 overflow-hidden rounded-md border border-foreground/10 bg-foreground/[0.03] transition-opacity hover:opacity-90 disabled:pointer-events-none"
      aria-label={intl.formatMessage({
        id: `comments.attachment.open`,
        defaultMessage: `Open attachment`,
      })}
      aria-busy={loading}
    >
      {url ? (
        <img
          src={url}
          alt={intl.formatMessage(nhr.attachment)}
          className="h-full w-full object-cover"
          onError={() => {
            state || setState(true);
          }}
        />
      ) : null}
      {loading && !url ? (
        <div className="absolute inset-0 flex items-center justify-center">
          <LoaderCircleIcon className="h-4 w-4 animate-spin text-muted-foreground" strokeWidth={1.5} />
        </div>
      ) : null}
    </button>
  );
}

function AttachmentPreview({ attachment, onClose }) {
  let intl = useIntl(),
    { url, loading } = rhr(attachment.id);
  return (
    <DialogDescriptionSlot open onOpenChange={(event) => !event && onClose()}>
      <ModalContent
        className="max-w-3xl p-3"
        closeButtonClassName="focus:ring-0 focus:ring-offset-0"
        onOpenAutoFocus={(event) => event.preventDefault()}
      >
        <ModalTitle className="sr-only">
          <FormattedMessage {...nhr.attachment} />
        </ModalTitle>
        {url ? (
          <img
            src={url}
            alt={intl.formatMessage(nhr.attachment)}
            className="max-h-[70vh] w-full object-contain"
          />
        ) : (
          <div className="flex flex-col items-center justify-center gap-2 py-16 text-xs text-muted-foreground">
            {loading ? <LoaderCircleIcon className="h-5 w-5 animate-spin" strokeWidth={1.5} /> : null}
            {loading ? (
              <FormattedMessage id="comments.attachment.loading" defaultMessage="Loading image…" />
            ) : (
              <FormattedMessage
                id="comments.attachment.unavailable"
                defaultMessage="Image unavailable"
              />
            )}
          </div>
        )}
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

function CommentAttachments({ attachments, className }) {
  let [attachment, setAttachment] = React.useState();
  return attachments.length === 0 ? null : (
    <div className={classNames(`flex flex-wrap gap-1.5`, className)}>
      {attachments.map((item) => (
        <CommentAttachment attachment={item} onOpen={() => setAttachment(item)} key={item.id} />
      ))}
      {attachment && <AttachmentPreview attachment={attachment} onClose={() => setAttachment(void 0)} />}
    </div>
  );
}

var shr = ATt.join(`,`);
var chr = defineMessages({
  addAttachment: {
    id: `comments.attachment.add`,
    defaultMessage: `Add attachment`,
  },
});
function DraftAttachment({ item, onRetry, onRemove }) {
  let intl = useIntl();
  return (
    <div
      className={classNames(
        `group relative h-12 w-12 overflow-hidden rounded-md border`,
        item.status === kZ.Failed ? `border-red-400/70` : `border-foreground/10`,
      )}
      title={item.error ?? item.fileName}
    >
      <img src={item.previewUrl} alt={item.fileName} className="h-full w-full object-cover" />
      {item.status === kZ.Uploading && (
        <div className="absolute inset-x-0 bottom-0 h-1 bg-black/30">
          <div
            className="h-full bg-white transition-[width] duration-150"
            style={{
              width: `${Math.round(item.progress * 100)}%`,
            }}
          />
        </div>
      )}
      {item.status === kZ.Failed && (
        <button
          type="button"
          onClick={onRetry}
          className="absolute inset-0 flex items-center justify-center bg-black/55 text-white"
          aria-label={intl.formatMessage(
            {
              id: `comments.attachment.retryUpload`,
              defaultMessage: `Retry uploading {fileName}`,
            },
            {
              fileName: item.fileName,
            },
          )}
        >
          <RotateCcwIcon className="size-4" />
        </button>
      )}
      <button
        type="button"
        onClick={onRemove}
        className="absolute right-0.5 top-0.5 rounded-full bg-black/60 p-0.5 text-white opacity-0 transition-opacity group-hover:opacity-100 focus-visible:opacity-100"
        aria-label={intl.formatMessage(
          {
            id: `comments.attachment.remove`,
            defaultMessage: `Remove {fileName}`,
          },
          {
            fileName: item.fileName,
          },
        )}
      >
        <XIcon className="size-3" />
      </button>
    </div>
  );
}

function DraftAttachments({ draft, className }) {
  if (draft.items.length === 0) return null;
  let result = draft.items.find((item) => item.status === kZ.Failed);
  return (
    <div className={classNames(`space-y-1`, className)}>
      <div className="flex flex-wrap items-center gap-1.5">
        {draft.items.map((item) => (
          <DraftAttachment
            item={item}
            onRetry={() => draft.retry(item.localId)}
            onRemove={() => draft.remove(item.localId)}
            key={item.localId}
          />
        ))}
        <span className="text-xxs text-muted-foreground">
          {draft.items.length}
          {`/`}
          {8}
        </span>
      </div>
      {result?.error ? <div className="text-xxs text-red-500">{result.error}</div> : null}
    </div>
  );
}

function AttachmentMenu({ draft }) {
  let intl = useIntl(),
    ref = React.useRef(null),
    [open, setOpen] = React.useState(false),
    [open2, setOpen2] = React.useState(false);
  return (
    <jsxRuntime.Fragment>
      <DropdownMenu open={open} onOpenChange={setOpen}>
        <Tooltip
          side="top"
          content={intl.formatMessage(chr.addAttachment)}
          delay={750}
          disabled={open}
          className="text-xs"
        >
          <DropdownMenuTrigger asChild>
            <AlignmentButton
              icon={PlusIcon}
              disabled={!draft.canAddMore}
              aria-label={intl.formatMessage(chr.addAttachment)}
            />
          </DropdownMenuTrigger>
        </Tooltip>
        <DropdownMenuContent
          align="start"
          side="top"
          className="w-[200px] rounded-md p-1"
          sideOffset={4}
          onCloseAutoFocus={(event) => event.preventDefault()}
        >
          <DropdownMenuLabel className="px-2 py-1.5 text-[10px] font-medium uppercase tracking-wide text-foreground/50">
            <FormattedMessage id="comments.attachment.menuTitle" defaultMessage="Attach" />
          </DropdownMenuLabel>
          <DropdownMenuItem
            className="cursor-pointer gap-2 text-xs"
            onClick={() => ref.current?.click()}
          >
            <ImagePlusIcon className="h-3.5 w-3.5" strokeWidth={2} />
            <FormattedMessage id="comments.attachment.addImage" defaultMessage="Add image…" />
          </DropdownMenuItem>
          {draft.canAttachFromWorkspace ? (
            <DropdownMenuItem
              className="cursor-pointer gap-2 text-xs"
              onClick={() => {
                setOpen(false);
                setOpen2(true);
              }}
            >
              <BuildingComplexIcon className="h-3.5 w-3.5" strokeWidth={2} />
              <FormattedMessage
                id="comments.attachment.addFromWorkspace"
                defaultMessage="Add from workspace…"
              />
            </DropdownMenuItem>
          ) : null}
        </DropdownMenuContent>
      </DropdownMenu>
      <input
        ref={ref}
        type="file"
        accept={shr}
        multiple
        className="hidden"
        onChange={(event) => {
          event.target.files && draft.addFiles(event.target.files);
          event.target.value = ``;
        }}
      />
      {draft.canAttachFromWorkspace && open2 ? (
        <AttachmentPicker
          open={open2}
          onOpenChange={setOpen2}
          onAttach={(event) => {
            draft.addFiles(event);
          }}
        />
      ) : null}
    </jsxRuntime.Fragment>
  );
}

export { $mr, AttachmentMenu, CommentAttachments, DraftAttachments };
