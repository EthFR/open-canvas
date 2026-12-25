import {
  $mr,
  ArrowUpIcon,
  AttachmentMenu,
  Avatar,
  Button,
  CF,
  CheckIcon,
  CommentAttachments,
  DraftAttachments,
  FF,
  FG,
  FormattedMessage,
  IF,
  Input,
  LoaderCircleIcon,
  Qj,
  React,
  SparklesIcon,
  SquarePenIcon,
  TextArea,
  Tooltip,
  _D,
  cM,
  classNames,
  gze,
  j4,
  uIn,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function CommentIdentity({ onDone, editingClassName }) {
  let intl = useIntl(),
    result = FF(),
    { displayName } = IF(result),
    result2 = displayName.trim(),
    [state, setState] = React.useState(result2 === ``),
    [state2, setState2] = React.useState(displayName),
    ref = React.useRef(null);
  React.useLayoutEffect(() => {
    state &&
      ref.current?.focus({
        preventScroll: true,
      });
  }, [state]);
  let handleAction = () => {
    let result3 = state2.trim();
    return result3 !== `` && (result.backend.setDisplayName(result3), setState(false), true);
  };
  return state || result2 === `` ? (
    <div
      className={classNames(
        `flex items-center gap-2 border-b border-foreground/[0.06] pb-2.5`,
        editingClassName,
      )}
    >
      <Input
        ref={ref}
        value={state2}
        onChange={(event) => setState2(event.target.value)}
        onKeyDown={(event) => {
          event.nativeEvent.isComposing ||
            (event.key === `Enter` && (event.preventDefault(), handleAction() && onDone()),
            event.key === `Escape` &&
              (event.preventDefault(),
              event.stopPropagation(),
              setState2(displayName),
              setState(false),
              result2 !== `` && onDone()));
        }}
        onBlur={() => {
          handleAction();
        }}
        placeholder={intl.formatMessage({
          id: `comments.identity.namePlaceholder`,
          defaultMessage: `Your name`,
        })}
        aria-label={intl.formatMessage({
          id: `comments.identity.namePlaceholder`,
          defaultMessage: `Your name`,
        })}
        className="h-6 flex-1 border-0 bg-transparent px-0 text-[13px] shadow-none focus-visible:border-transparent focus-visible:ring-0 dark:bg-transparent"
        maxLength={64}
        autoComplete="off"
        autoCorrect="off"
        spellCheck={false}
        data-1p-ignore
        data-lpignore="true"
        data-bwignore
        data-form-type="other"
      />
      <button
        type="button"
        className={classNames(
          `flex size-5 shrink-0 items-center justify-center rounded-full transition-colors`,
          state2.trim() === ``
            ? `bg-foreground/10 text-muted-foreground`
            : `bg-foreground text-background hover:bg-foreground/90`,
        )}
        disabled={state2.trim() === ``}
        aria-label={intl.formatMessage({
          id: `comments.identity.saveName`,
          defaultMessage: `Save name`,
        })}
        onClick={() => {
          handleAction() && onDone();
        }}
      >
        <CheckIcon className="size-3.5" strokeWidth={2} />
      </button>
    </div>
  ) : (
    <div className="flex items-center gap-1.5 text-[13px] text-muted-foreground">
      <span className="min-w-0 truncate">
        <FormattedMessage
          id="comments.identity.commentingAs"
          defaultMessage={`Commenting as <b>{name}</b>`}
          values={{
            name: result2,
            b: (arg1) => <span className="font-semibold">{arg1}</span>,
          }}
        />
      </span>
      <button
        type="button"
        aria-label={intl.formatMessage({
          id: `comments.identity.changeName`,
          defaultMessage: `Change name`,
        })}
        className="shrink-0 hover:text-foreground"
        onClick={() => {
          setState2(displayName);
          setState(true);
        }}
      >
        <SquarePenIcon className="size-3" />
      </button>
    </div>
  );
}

function CommentItem({ comment, onRetry, onDiscard }) {
  let intl = useIntl();
  switch (comment.pending) {
    case void 0:
      return null;
    case CF.Queued:
    case CF.Sending:
      return (
        <div className="text-[11px] text-muted-foreground">
          <FormattedMessage id="comments.popover.sending" defaultMessage="Sending…" />
        </div>
      );
    case CF.Failed:
      return (
        <div className="flex flex-wrap items-center gap-x-2 text-[11px]">
          <span className="text-red-500">
            {comment.error ??
              intl.formatMessage({
                id: `comments.popover.sendFailed`,
                defaultMessage: `Failed to send`,
              })}
          </span>
          <button
            type="button"
            className="font-semibold text-popover-foreground hover:underline"
            onClick={onRetry}
          >
            <FormattedMessage id="comments.popover.retry" defaultMessage="Retry" />
          </button>
          <button type="button" className="text-muted-foreground hover:underline" onClick={onDiscard}>
            <FormattedMessage id="comments.popover.discard" defaultMessage="Discard" />
          </button>
        </div>
      );
    default:
      return comment.pending;
  }
}

function ReplyCount({ comments }) {
  let intl = useIntl(),
    result = FF(),
    result2 = Math.max(0, comments.length - 1);
  return (
    <div className="max-h-80 space-y-3 overflow-y-auto px-3.5 pt-3 pb-4">
      {comments.map((item, index) => (
        <div key={item.id}>
          {index === 1 && result2 > 0 ? (
            <div className="mb-3 flex items-center gap-2">
              <span className="shrink-0 text-[11px] font-semibold text-muted-foreground">
                <FormattedMessage
                  id="comments.thread.replyCount"
                  defaultMessage="{count, plural, one {# reply} other {# replies}}"
                  values={{
                    count: result2,
                  }}
                />
              </span>
              <div className="h-px min-w-0 flex-1 bg-foreground/[0.07]" />
            </div>
          ) : null}
          <div className="flex items-start gap-2.5">
            <div className="min-w-0 flex-1 space-y-1.5">
              <div className="flex min-w-0 flex-wrap items-center gap-x-1 text-[13px]">
                <span className="font-semibold text-popover-foreground">{item.author.displayName}</span>
                <span className="text-muted-foreground">{`·`}</span>
                <span className="text-muted-foreground first-letter:uppercase">
                  {gze(intl, item.createdAt)}
                </span>
              </div>
              <div className="whitespace-pre-wrap text-sm leading-snug text-popover-foreground">
                {item.body}
              </div>
              <CommentAttachments attachments={item.references} className="pt-1" />
              <CommentItem
                comment={item}
                onRetry={() => result.retry(item.id)}
                onDiscard={() => result.discard(item.id)}
              />
            </div>
            <Avatar name={item.author.displayName} className="size-5 text-[10px]" />
          </div>
        </div>
      ))}
    </div>
  );
}

function CommentThread({ thread, onClose }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = FF(),
    { displayName } = IF(result),
    backend = result.backend,
    result2 = _D(thread),
    value = thread.comments.length === 0,
    needsDisplayName = backend.needsDisplayName,
    value2 = backend.canApplyComments && !value && !!sceneManager.chatManager,
    value3 = backend.canManageThreads && !value && thread.status === `open`,
    result3 = $mr(value ? `compose` : `canvas-reply:${thread.key}`),
    [state, setState] = React.useState(``),
    [disabled, setDisabled] = React.useState(false),
    ref = React.useRef(null),
    value4 =
      state.trim() !== `` && !result3.uploading && !(needsDisplayName && displayName.trim() === ``);
  React.useLayoutEffect(() => {
    (!needsDisplayName || displayName.trim()) &&
      ref.current?.focus({
        preventScroll: true,
      });
  }, []);
  let handleSubmit = (arg1) => {
      if ((arg1.preventDefault(), !value4)) return;
      let options = {
        body: state.trim(),
        attachmentIds: result3.readyAttachmentIds,
        draftToken: result3.draftToken,
      };
      value
        ? result.createThread({
            ...options,
            target: thread.target,
          })
        : result.reply({
            ...options,
            threadKey: thread.key,
          });
      setState(``);
      result3.reset();
    },
    handleAction = async () => {
      if (value2 && !disabled) {
        setDisabled(true);
        try {
          await uIn(sceneManager, backend, {
            threads: [thread],
            mode: FG.Direct,
          });
        } catch (error) {
          Qj.error(
            error instanceof Error
              ? error.message
              : intl.formatMessage({
                  id: `comments.toast.sendToAgentFailed`,
                  defaultMessage: `Failed to send feedback to the agent`,
                }),
          );
        } finally {
          setDisabled(false);
        }
      }
    },
    handleClick = () => {
      Qj.success(
        intl.formatMessage(
          {
            id: `comments.toast.resolved`,
            defaultMessage: `{count, plural, one {Comment resolved} other {# comments resolved}}`,
          },
          {
            count: 1,
          },
        ),
      );
      result.setThreadStatus({
        threadKey: thread.key,
        status: `archived`,
      });
    },
    handleAction2 = () => {
      value ? sceneManager.setActiveTool(sceneManager.defaultTool) : onClose();
    };
  return (
    <div
      className="pointer-events-auto flex w-[340px] flex-col overflow-hidden rounded-lg border border-foreground/[0.07] bg-popover text-popover-foreground shadow-[0_10px_28px_rgba(0,0,0,0.09)]"
      onClick={(event) => event.stopPropagation()}
      onPointerDown={(event) => event.stopPropagation()}
      onKeyDown={(event) => {
        event.key === `Escape` && (event.preventDefault(), event.stopPropagation(), handleAction2());
      }}
    >
      {value ? null : (
        <div className="flex min-h-11 items-center gap-2 border-b border-foreground/[0.06] px-3.5 py-2">
          <div className="min-w-0 flex-1 truncate text-[13px]">
            <span className="text-muted-foreground">
              <FormattedMessage
                id="comments.popover.commentCount"
                defaultMessage="{count, plural, one {# comment} other {# comments}}"
                values={{
                  count: result2.length,
                }}
              />
            </span>
          </div>
          {value2 ? (
            <Tooltip
              content={intl.formatMessage({
                id: `comments.thread.applyTooltip`,
                defaultMessage: `The agent will apply this feedback to the design`,
              })}
            >
              <Button
                type="button"
                variant="outline"
                size="default"
                className="h-7 shrink-0 gap-1.5 bg-popover px-3 shadow-none"
                disabled={disabled}
                onClick={() => {
                  handleAction();
                }}
              >
                {disabled ? (
                  <LoaderCircleIcon className="size-3 animate-spin" strokeWidth={1.5} />
                ) : (
                  <SparklesIcon className="size-3" strokeWidth={1.5} />
                )}
                <span className="text-xs">
                  {disabled ? (
                    <FormattedMessage id="comments.panel.applying" defaultMessage="Applying…" />
                  ) : (
                    <FormattedMessage id="comments.thread.apply" defaultMessage="Apply" />
                  )}
                </span>
              </Button>
            </Tooltip>
          ) : null}
          {value3 ? (
            <Tooltip
              content={intl.formatMessage({
                id: `comments.thread.resolveTooltip`,
                defaultMessage: `Mark as resolved`,
              })}
            >
              <Button
                type="button"
                variant="outline"
                size="icon"
                aria-label={intl.formatMessage({
                  id: `comments.thread.resolve`,
                  defaultMessage: `Resolve`,
                })}
                className="h-7 w-7 shrink-0 rounded-md bg-popover p-0 shadow-none"
                onClick={handleClick}
              >
                <CheckIcon className="size-3" />
              </Button>
            </Tooltip>
          ) : null}
        </div>
      )}
      {value ? null : <ReplyCount comments={result2} />}
      <form
        className={classNames(`flex flex-col gap-3 px-3.5`, value ? `pt-3.5 pb-3.5` : `pt-0 pb-1.5`)}
        onSubmit={handleSubmit}
        onPaste={result3.onPaste}
        onDragOver={result3.onDragOver}
        onDragLeave={result3.onDragLeave}
        onDrop={result3.onDrop}
      >
        {needsDisplayName ? (
          <div className={classNames(!value && `-mb-2 border-t border-foreground/[0.06] pt-3`)}>
            <CommentIdentity
              editingClassName={classNames(!value && `-mt-1.5`)}
              onDone={() => {
                ref.current?.focus({
                  preventScroll: true,
                });
              }}
            />
          </div>
        ) : null}
        <div
          className={classNames(
            `flex items-center gap-2`,
            !value && !needsDisplayName && `border-t border-foreground/[0.06] pt-1.5`,
          )}
        >
          <div
            className={classNames(
              value
                ? `flex min-w-0 flex-1 flex-col gap-1`
                : `box-border flex min-h-[34px] min-w-0 flex-1 items-end gap-1 py-0`,
              result3.isDraggingOver && `rounded-md ring-2 ring-foreground/20 ring-inset`,
            )}
          >
            <DraftAttachments draft={result3} className="py-1" />
            <TextArea
              ref={ref}
              value={state}
              onChange={(event) => setState(event.target.value)}
              placeholder={
                value
                  ? intl.formatMessage({
                      id: `comments.popover.feedbackPlaceholder`,
                      defaultMessage: `Leave feedback…`,
                    })
                  : intl.formatMessage({
                      id: `comments.popover.replyPlaceholder`,
                      defaultMessage: `Reply…`,
                    })
              }
              className={classNames(
                `flex-1 resize-none overflow-y-auto border-0 bg-transparent px-0 text-[13px] leading-5 shadow-none focus-visible:border-transparent focus-visible:ring-0 dark:bg-transparent`,
                value ? `max-h-[8lh] min-h-[2lh] py-0` : `max-h-[calc(3lh+0.5rem)] min-h-[34px] py-1.5`,
              )}
              maxLength={5e3}
              rows={1}
              onKeyDown={(event) => {
                event.key !== `Enter` ||
                  event.shiftKey ||
                  event.nativeEvent.isComposing ||
                  (event.preventDefault(), event.currentTarget.form?.requestSubmit());
              }}
            />
            <div
              className={classNames(
                `flex shrink-0 items-center self-end`,
                value ? `gap-1.5` : `h-[34px] gap-0.5`,
              )}
            >
              <AttachmentMenu draft={result3} />
              <button
                type="submit"
                className={classNames(
                  `flex size-5 shrink-0 items-center justify-center rounded-full transition-colors`,
                  value4
                    ? `bg-foreground text-background hover:bg-foreground/90`
                    : `bg-foreground/10 text-muted-foreground`,
                )}
                disabled={!value4}
                aria-label={
                  value
                    ? intl.formatMessage({
                        id: `comments.popover.post`,
                        defaultMessage: `Post comment`,
                      })
                    : intl.formatMessage({
                        id: `comments.popover.sendReply`,
                        defaultMessage: `Send reply`,
                      })
                }
              >
                <ArrowUpIcon className="size-3.5" strokeWidth={2} />
              </button>
            </div>
          </div>
        </div>
      </form>
    </div>
  );
}

function CommentPopover({ layer, marker, onClose }) {
  React.useLayoutEffect(() => {
    layer.anchorPopover();
  }, [layer]);
  return <CommentThread thread={marker.thread} onClose={onClose} />;
}

function ThreadMarker({ marker, active, hovered }) {
  let result = FF(),
    { displayName } = IF(result),
    value = _D(marker.thread)[0],
    value2 = value == null ? displayName.trim() : value.author.displayName;
  return (
    <button
      type="button"
      data-thread-id={marker.key}
      ref={(element) => {
        marker.attach(element ?? void 0);
      }}
      title={value?.body ?? ``}
      onPointerEnter={() => {
        result.hover(marker.key);
      }}
      onPointerLeave={() => {
        result.unhover(marker.key);
      }}
      className={classNames(
        `pointer-events-auto absolute left-0 top-0 group outline-none cursor-default select-none`,
        (active || hovered) && `z-10`,
      )}
    >
      <span
        className={classNames(
          `flex h-6 w-6 items-center justify-center rounded-full border border-white bg-card shadow-md transition-[transform,box-shadow] duration-150 dark:border-zinc-900`,
          hovered && `scale-110 shadow-lg`,
          active && `ring-2 ring-zinc-900/40 dark:ring-white/40`,
        )}
      >
        {value2 === `` ? null : (
          <Avatar
            name={value2}
            className="size-full bg-zinc-900 text-[11px] text-white dark:bg-white dark:text-zinc-900"
          />
        )}
      </span>
    </button>
  );
}

function CommentsOverlay() {
  let result = FF(),
    markerLayer = result.markerLayer,
    { selectedThreadKey, hoveredThreadKey } = IF(result),
    [value] = cM(`showCommentMarkers`),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    { mountedMarkers, draggingThreadKey } = React.useSyncExternalStore(
      markerLayer.subscribe,
      markerLayer.getState,
    );
  React.useLayoutEffect(() => {
    let value2 = ref.current,
      value3 = ref2.current,
      value4 = ref3.current;
    if (value2 && value3 && value4)
      return (
        markerLayer.mount({
          overlayRoot: value2,
          worldLayer: value3,
          popover: value4,
        }),
        () => {
          markerLayer.unmount();
        }
      );
  }, [markerLayer]);
  React.useLayoutEffect(() => {
    markerLayer.setEnabled(value);
  }, [markerLayer, value]);
  let result2 = markerLayer.markerFor(selectedThreadKey);
  return (
    <div
      ref={ref}
      data-pencil-canvas-overlay
      className="pointer-events-none absolute inset-0 z-[5] cursor-auto overflow-clip antialiased select-text"
    >
      <div ref={ref2} className="absolute inset-0 will-change-transform">
        <div className="absolute inset-0">
          {mountedMarkers.map((item) => (
            <ThreadMarker
              marker={item}
              active={item.key === selectedThreadKey || item.key === draggingThreadKey}
              hovered={item.key === hoveredThreadKey}
              key={item.key}
            />
          ))}
        </div>
        <div ref={ref3} className="pointer-events-none absolute left-0 top-0 z-20">
          {result2?.mounted ? (
            <CommentPopover
              layer={markerLayer}
              marker={result2}
              onClose={() => result.select(void 0)}
              key={result2.key}
            />
          ) : null}
        </div>
      </div>
    </div>
  );
}

function yhr() {
  return j4().formatMessage({
    id: `snapshot.export.failed`,
    defaultMessage: `Failed to export snapshot`,
  });
}

export { CommentsOverlay, yhr };
