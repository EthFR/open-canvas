import {
  $gt,
  AF,
  AlignmentAction,
  AlignmentButton,
  Avatar,
  Button,
  CF,
  CheckIcon,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
  EllipsisIcon,
  EyeIcon,
  EyeOffIcon,
  FF,
  FG,
  FormattedMessage,
  IF,
  IG,
  ImageIcon,
  LG,
  LoaderCircleIcon,
  MessageCircleIcon,
  Qj,
  React,
  RefreshCwIcon,
  RotateCcwIcon,
  Separator,
  SparklesIcon,
  Spinner,
  Tooltip,
  TriangleAlertIcon,
  _D,
  bF,
  cM,
  classNames,
  fIn,
  gze,
  jsxRuntime,
  kL,
  lw,
  mIn,
  pIn,
  uIn,
  useIntl,
  useSceneManager,
  vD,
} from "../runtime.js";

function CommentThreadRow({
  thread,
  selected,
  hovered,
  unseen,
  canApply,
  canResolve,
  canReopen,
  applying,
  onSelect,
  onApply,
  onResolve,
  onReopen,
}) {
  let intl = useIntl(),
    result = FF(),
    ref = React.useRef(null),
    result2 = _D(thread),
    value = result2[0],
    value2 =
      value?.author.displayName ??
      intl.formatMessage({
        id: `comments.thread.authorFallback`,
        defaultMessage: `Comment`,
      }),
    value3 = value?.createdAt ?? thread.createdAt,
    result3 = Math.max(0, result2.length - 1),
    number = 0;
  for (let value7 of result2)
    for (let value8 of value7.references) value8.type === `image` && (number += 1);
  let result4 = result.markerLayer.markerFor(thread.key),
    value4 = result4 != null && result.markerLayer.worldPoint(result4) == null,
    value5 = selected || hovered,
    value6 = canApply || canResolve || canReopen;
  React.useEffect(() => {
    selected &&
      ref.current?.scrollIntoView({
        block: `nearest`,
      });
  }, [selected]);
  return (
    <div
      ref={ref}
      className={classNames(
        `group relative rounded-lg border px-3 py-2.5 transition-colors`,
        value5
          ? `border-foreground/20 bg-background dark:bg-input/30`
          : unseen
            ? `border-sky-500/25 bg-sky-500/[0.06] hover:bg-sky-500/[0.09]`
            : `border-foreground/[0.07] bg-transparent hover:bg-foreground/[0.03]`,
      )}
      onPointerEnter={() => {
        onSelect && result.hover(thread.key);
      }}
      onPointerLeave={() => {
        result.unhover(thread.key);
      }}
    >
      {onSelect ? (
        <button
          type="button"
          onClick={onSelect}
          aria-label={intl.formatMessage({
            id: `comments.thread.open`,
            defaultMessage: `Open thread`,
          })}
          className="absolute inset-0 cursor-default rounded-lg outline-none"
        />
      ) : null}
      <div className="pointer-events-none relative flex items-center gap-2">
        <div className="flex min-w-0 flex-1 flex-wrap items-baseline gap-x-1 text-xs">
          <span className="font-semibold text-foreground">{value2}</span>
          <span className="shrink-0 text-muted-foreground">{`·`}</span>
          <span className="shrink-0 text-muted-foreground first-letter:uppercase">
            {gze(intl, value3)}
          </span>
          {unseen ? (
            <span
              className="size-1.5 shrink-0 self-center rounded-full bg-sky-500"
              title={intl.formatMessage({
                id: `comments.thread.unread`,
                defaultMessage: `Unread`,
              })}
            />
          ) : null}
        </div>
        <Avatar name={value2} className="size-5 shrink-0 text-[10px]" />
      </div>
      <div
        className={classNames(
          `pointer-events-none relative mt-1.5 line-clamp-3 text-[13px] leading-snug`,
          value ? `text-foreground` : `italic text-muted-foreground`,
        )}
      >
        {value?.body ??
          intl.formatMessage({
            id: `comments.thread.deleted`,
            defaultMessage: `Deleted comment`,
          })}
      </div>
      {result3 > 0 || number > 0 || value4 || thread.pending != null || thread.error != null ? (
        <div className="pointer-events-none relative mt-2 flex flex-wrap items-center gap-x-2 gap-y-1 text-[11px] text-muted-foreground">
          {result3 > 0 ? (
            <span>
              <FormattedMessage
                id="comments.thread.replyCount"
                defaultMessage="{count, plural, one {# reply} other {# replies}}"
                values={{
                  count: result3,
                }}
              />
            </span>
          ) : null}
          {number > 0 ? (
            <span className="flex items-center gap-1">
              <ImageIcon className="size-3" strokeWidth={1.75} />
              {number}
            </span>
          ) : null}
          {value4 ? (
            <span className="flex items-center gap-1 text-amber-700 dark:text-amber-300">
              <TriangleAlertIcon className="size-3" strokeWidth={1.75} />
              <FormattedMessage
                id="comments.thread.targetMissing"
                defaultMessage="Target no longer exists"
              />
            </span>
          ) : null}
          {thread.pending === CF.Failed ? (
            <span className="text-red-500">
              {thread.error ??
                intl.formatMessage({
                  id: `comments.thread.postFailed`,
                  defaultMessage: `Failed to post`,
                })}
            </span>
          ) : thread.pending == null ? null : (
            <span className="flex items-center gap-1">
              <LoaderCircleIcon className="size-3 animate-spin" strokeWidth={1.75} />
              <FormattedMessage id="comments.thread.posting" defaultMessage="Posting…" />
            </span>
          )}
        </div>
      ) : null}
      {value6 ? (
        <div className="pointer-events-auto relative mt-2.5 flex items-center gap-1.5">
          {canApply ? (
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
                disabled={applying}
                className="h-7 gap-1.5 px-3 shadow-none"
                onClick={onApply}
              >
                {applying ? <Spinner className="size-3" /> : <SparklesIcon className="size-3" />}
                <span className="text-xs">
                  <FormattedMessage id="comments.thread.apply" defaultMessage="Apply" />
                </span>
              </Button>
            </Tooltip>
          ) : null}
          {canResolve ? (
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
                className="h-7 w-7 rounded-md p-0 shadow-none"
                onClick={onResolve}
              >
                <CheckIcon className="size-3" />
              </Button>
            </Tooltip>
          ) : null}
          {canReopen ? (
            <Tooltip
              content={intl.formatMessage({
                id: `comments.thread.reopen`,
                defaultMessage: `Reopen`,
              })}
            >
              <Button
                type="button"
                variant="outline"
                size="icon"
                aria-label={intl.formatMessage({
                  id: `comments.thread.reopen`,
                  defaultMessage: `Reopen`,
                })}
                className="h-7 w-7 rounded-md p-0 shadow-none"
                onClick={onReopen}
              >
                <RotateCcwIcon className="size-3" />
              </Button>
            </Tooltip>
          ) : null}
        </div>
      ) : null}
    </div>
  );
}

function CommentsSkeleton() {
  return (
    <div className="space-y-2 px-3 py-2">
      {[0, 1, 2].map((item) => (
        <div className="rounded-lg border border-foreground/[0.07] px-3 py-2.5" key={item}>
          <div className="flex items-center gap-2">
            <Separator className="size-5 rounded-full" />
            <Separator className="h-3 w-24" />
            <div className="flex-1" />
            <Separator className="h-3 w-5" />
          </div>
          <Separator className="mt-2.5 h-3 w-full" />
          <Separator className="mt-1.5 h-3 w-3/4" />
        </div>
      ))}
    </div>
  );
}

function CommentsEmpty({ title, hint, icon = MessageCircleIcon }) {
  return (
    <div className="flex h-full flex-col items-center justify-center gap-2 px-4 py-10 text-center">
      <span className="flex size-9 items-center justify-center rounded-full bg-foreground/[0.04] text-muted-foreground">
        {jsxRuntime.jsx(icon, {
          className: `size-4`,
          strokeWidth: 1.5,
        })}
      </span>
      <div className="text-xs font-medium text-foreground">
        <FormattedMessage {...title} />
      </div>
      {hint ? (
        <div className="text-[11px] leading-snug text-muted-foreground">
          <FormattedMessage {...hint} />
        </div>
      ) : null}
    </div>
  );
}

function vIn(arg1) {
  switch (arg1) {
    case bF.Checking:
      return {
        title: LG.checking,
      };
    case bF.SignedOut:
      return {
        title: LG.signInTitle,
        hint: LG.signInHint,
      };
    case bF.NotShared:
      return {
        title: LG.noCommentsTitle,
        hint: LG.leaveOneHint,
      };
    case bF.Shared:
      return {
        title: LG.noOpenTitle,
        hint: LG.leaveOneHint,
      };
  }
}

function CommentsPanel() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = FF(),
    {
      shareStatus,
      threads,
      openThreads,
      loadState,
      loadError,
      selectedThreadKey,
      unreadThreadKeys,
      hoveredThreadKey,
    } = IF(result),
    markerLayer = result.markerLayer,
    [value, value2] = cM(`showCommentMarkers`),
    [state, setState] = React.useState(0),
    [state2, setState2] = React.useState(FG.Direct),
    [state3, setState3] = React.useState(),
    [state4, setState4] = React.useState(false),
    result2 = kL(sceneManager),
    value3 = result.backend.canApplyComments && !!sceneManager.chatManager,
    canManageThreads = result.backend.canManageThreads,
    [state5, setState5] = React.useState(() => new Set());
  React.useEffect(() => {
    unreadThreadKeys.length !== 0 &&
      (setState5((arg1) => {
        let value9 = new Set(arg1);
        for (let value10 of unreadThreadKeys) value9.add(value10);
        return value9;
      }),
      result.backend.markCommentsSeen());
  }, [result, unreadThreadKeys]);
  let result3 = openThreads.some((item) => bIn(sceneManager, item)),
    value4 = state2 === FG.Copies && !result3 ? FG.Direct : state2,
    handleAction = async (arg1) => {
      arg1.length !== 0 &&
        (value4 === FG.Copies && !arg1.some((item) => bIn(sceneManager, item))
          ? Qj.error(intl.formatMessage(IG.noNodesToCopy))
          : await uIn(sceneManager, result.backend, {
              threads: arg1,
              mode: value4,
            }));
    },
    handleAction2 = (arg1, arg2) => {
      switch (arg2) {
        case `archived`:
          Qj.success(
            intl.formatMessage(
              {
                id: `comments.toast.resolved`,
                defaultMessage: `{count, plural, one {Comment resolved} other {# comments resolved}}`,
              },
              {
                count: arg1.length,
              },
            ),
          );
          break;
        case `open`:
          Qj.success(
            intl.formatMessage(
              {
                id: `comments.toast.reopened`,
                defaultMessage: `{count, plural, one {Comment reopened} other {# comments reopened}}`,
              },
              {
                count: arg1.length,
              },
            ),
          );
      }
      for (let value9 of arg1)
        result.setThreadStatus({
          threadKey: value9,
          status: arg2,
        });
    },
    handleAction3 = async (arg1) => {
      if (!(state3 || state4)) {
        setState3(arg1.key);
        try {
          await handleAction([arg1]);
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : intl.formatMessage(mIn.sendToAgentFailed));
        } finally {
          setState3(void 0);
        }
      }
    },
    handleAction4 = async () => {
      if (state4 || state3) return;
      let value9 = openThreads;
      if (value9.length !== 0) {
        setState4(true);
        try {
          await handleAction(value9);
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : intl.formatMessage(mIn.sendToAgentFailed));
        } finally {
          setState4(false);
        }
      }
    },
    items = [];
  for (let value9 of threads) value9.status !== `open` && items.push(value9);
  items.sort((left, right) => right.updatedAt.localeCompare(left.updatedAt));
  let result4 = openThreads.slice().reverse(),
    value5 = result2 !== lw.Ready || (loadState === AF.Loading && threads.length === 0),
    value6 = loadState === AF.Failed && threads.length === 0,
    value7 = value3 && state === 0 && openThreads.length > 0,
    value8;
  if (value5) value8 = <CommentsSkeleton />;
  else if (value6)
    value8 = (
      <div className="flex h-full flex-col items-center justify-center gap-2 px-4 py-10 text-center">
        <span className="flex size-9 items-center justify-center rounded-full bg-red-500/10 text-red-500">
          <TriangleAlertIcon className="size-4" strokeWidth={1.5} />
        </span>
        <div className="text-xs font-medium text-foreground">
          <FormattedMessage id="comments.panel.loadFailed" defaultMessage="Couldn't load comments" />
        </div>
        <div className="text-[11px] leading-snug text-muted-foreground">{loadError}</div>
        <Button
          type="button"
          variant="outline"
          size="sm"
          className="mt-1 text-xs"
          onClick={() => {
            result.refresh();
          }}
        >
          <FormattedMessage id="comments.panel.tryAgain" defaultMessage="Try again" />
        </Button>
      </div>
    );
  else
    switch (state) {
      case 0:
        if (result4.length === 0) {
          let result5 = vIn(shareStatus);
          value8 = <CommentsEmpty title={result5.title} hint={result5.hint} />;
        } else
          value8 = (
            <div className="space-y-2 px-3 pt-4 pb-2">
              {result4.map((item) => (
                <CommentThreadRow
                  thread={item}
                  selected={item.key === selectedThreadKey}
                  hovered={item.key === hoveredThreadKey}
                  unseen={state5.has(item.key)}
                  canApply={value3}
                  canResolve={canManageThreads}
                  canReopen={false}
                  applying={state3 === item.key}
                  onSelect={() => {
                    value2(true);
                    markerLayer.revealThread(item.key);
                  }}
                  onApply={() => {
                    handleAction3(item);
                  }}
                  onResolve={() => {
                    handleAction2([item.key], `archived`);
                  }}
                  onReopen={() => {}}
                  key={item.key}
                />
              ))}
            </div>
          );
        break;
      case 1:
        value8 =
          items.length === 0 ? (
            <CommentsEmpty
              title={LG.nothingResolvedTitle}
              hint={LG.nothingResolvedHint}
              icon={CheckIcon}
            />
          ) : (
            <div className="space-y-2 px-3 pt-4 pb-2">
              {items.map((item) => (
                <CommentThreadRow
                  thread={item}
                  selected={false}
                  hovered={false}
                  unseen={false}
                  canApply={false}
                  canResolve={false}
                  canReopen={canManageThreads}
                  applying={false}
                  onApply={() => {}}
                  onResolve={() => {}}
                  onReopen={() => {
                    handleAction2([item.key], `open`);
                  }}
                  key={item.key}
                />
              ))}
            </div>
          );
    }
  return (
    <div className="flex h-full min-h-0 flex-col">
      <div className="flex items-center gap-1 px-3 py-2">
        <span className="text-xs font-semibold text-foreground">
          <FormattedMessage id="comments.panel.title" defaultMessage="Comments" />
        </span>
        <div className="flex-1" />
        <AlignmentAction
          action={$gt}
          icon={value ? EyeIcon : EyeOffIcon}
          tooltip={
            value
              ? intl.formatMessage({
                  id: `comments.panel.hideMarkers`,
                  defaultMessage: `Hide markers on canvas`,
                })
              : intl.formatMessage({
                  id: `comments.panel.showMarkers`,
                  defaultMessage: `Show markers on canvas`,
                })
          }
          aria-pressed={value}
          aria-label={intl.formatMessage({
            id: `comments.panel.showMarkers`,
            defaultMessage: `Show markers on canvas`,
          })}
          className={classNames(fIn, `[&_svg]:size-[17px]`)}
        />
        <AlignmentButton
          icon={loadState === AF.Loading ? Spinner : RefreshCwIcon}
          tooltip={intl.formatMessage({
            id: `comments.panel.refresh`,
            defaultMessage: `Refresh comments`,
          })}
          disabled={loadState === AF.Loading}
          aria-label={intl.formatMessage({
            id: `comments.panel.refresh`,
            defaultMessage: `Refresh comments`,
          })}
          className={fIn}
          onClick={() => {
            result.refresh();
          }}
        />
        {(canManageThreads || value3) && (
          <DropdownMenu>
            <DropdownMenuTrigger asChild>
              <AlignmentButton
                icon={EllipsisIcon}
                aria-label={intl.formatMessage({
                  id: `comments.panel.moreActions`,
                  defaultMessage: `More actions`,
                })}
                className={fIn}
              />
            </DropdownMenuTrigger>
            <DropdownMenuContent align="end" className="min-w-52">
              {value3 ? (
                <jsxRuntime.Fragment>
                  <DropdownMenuLabel className="text-xxs text-muted-foreground">
                    <FormattedMessage id="comments.panel.applyMode.title" defaultMessage="Apply mode" />
                  </DropdownMenuLabel>
                  {pIn.map((item) => {
                    let value9 = item.mode === FG.Copies && !result3;
                    return (
                      <DropdownMenuItem
                        disabled={value9}
                        className="flex items-start gap-2"
                        onSelect={() => {
                          value9 || setState2(item.mode);
                        }}
                        key={item.mode}
                      >
                        <CheckIcon
                          className={classNames(
                            `mt-0.5 size-3.5 shrink-0`,
                            value4 === item.mode ? `opacity-100` : `opacity-0`,
                          )}
                          strokeWidth={1.5}
                        />
                        <span className="min-w-0 flex-1">
                          <span className="block text-xs">
                            <FormattedMessage {...item.label} />
                          </span>
                          <span className="mt-0.5 block text-[10px] text-muted-foreground whitespace-normal">
                            {value9 ? (
                              <FormattedMessage {...IG.noNodesToCopy} />
                            ) : (
                              <FormattedMessage {...item.description} />
                            )}
                          </span>
                        </span>
                      </DropdownMenuItem>
                    );
                  })}
                  {canManageThreads ? <DropdownMenuSeparator /> : null}
                </jsxRuntime.Fragment>
              ) : null}
              {canManageThreads ? (
                <DropdownMenuItem
                  disabled={openThreads.length === 0}
                  onSelect={() => {
                    handleAction2(
                      openThreads.map((item) => item.key),
                      `archived`,
                    );
                  }}
                >
                  <CheckIcon className="size-3.5" strokeWidth={1.5} />
                  <FormattedMessage id="comments.panel.resolveAll" defaultMessage="Resolve all" />
                </DropdownMenuItem>
              ) : null}
            </DropdownMenuContent>
          </DropdownMenu>
        )}
      </div>
      <div className="mx-3 grid grid-cols-2 gap-0.5 rounded-md bg-foreground/[0.04] p-0.5 text-[11px] font-medium dark:bg-popover">
        <button
          type="button"
          className={classNames(
            `rounded-[5px] px-2 py-1 transition-colors`,
            state === 0
              ? `bg-popover text-foreground shadow-sm dark:bg-accent`
              : `text-muted-foreground hover:text-foreground`,
          )}
          aria-pressed={state === 0}
          onClick={() => setState(0)}
        >
          <FormattedMessage
            id="comments.panel.filter.open"
            defaultMessage="Open"
            description="Filter tab for unresolved comment threads"
          />
          {openThreads.length > 0 ? (
            <span className="ml-1 text-muted-foreground">{openThreads.length}</span>
          ) : null}
        </button>
        <button
          type="button"
          className={classNames(
            `rounded-[5px] px-2 py-1 transition-colors`,
            state === 1
              ? `bg-popover text-foreground shadow-sm dark:bg-accent`
              : `text-muted-foreground hover:text-foreground`,
          )}
          aria-pressed={state === 1}
          onClick={() => setState(1)}
        >
          <FormattedMessage
            id="comments.panel.filter.resolved"
            defaultMessage="Resolved"
            description="Filter tab for resolved comment threads"
          />
          {items.length > 0 ? <span className="ml-1 text-muted-foreground">{items.length}</span> : null}
        </button>
      </div>
      <div className="min-h-0 flex-1 overflow-y-auto">{value8}</div>
      {value7 ? (
        <div className="border-t border-foreground/[0.06] p-3">
          <Button
            type="button"
            className="h-8 w-full gap-1.5 rounded-md text-xs font-semibold"
            disabled={state4 || state3 !== void 0}
            onClick={() => {
              handleAction4();
            }}
          >
            {state4 ? (
              <LoaderCircleIcon className="size-3.5 shrink-0 animate-spin" strokeWidth={1.5} />
            ) : (
              <SparklesIcon className="size-3.5 shrink-0" strokeWidth={1.5} />
            )}
            {state4 ? (
              <FormattedMessage id="comments.panel.applying" defaultMessage="Applying…" />
            ) : value4 === FG.Copies ? (
              <FormattedMessage
                id="comments.panel.applyAllOnCopies"
                defaultMessage="Apply all on copies ({count, number})"
                values={{
                  count: openThreads.length,
                }}
              />
            ) : (
              <FormattedMessage
                id="comments.panel.applyAll"
                defaultMessage="Apply all ({count, number})"
                values={{
                  count: openThreads.length,
                }}
              />
            )}
          </Button>
        </div>
      ) : null}
    </div>
  );
}

function bIn(arg1, arg2) {
  let result = vD(arg1, arg2.target);
  return result != null && !result.isPage;
}

var xIn = 280;

export { CommentsPanel, xIn };
