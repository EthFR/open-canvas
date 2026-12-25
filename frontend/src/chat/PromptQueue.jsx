import {
  Dxn,
  FormattedMessage,
  Jbn,
  L5n,
  ListEndIcon,
  LoaderCircleIcon,
  MIn,
  MemoEditorContent,
  Oxn,
  PE,
  PaperclipIcon,
  PencilIcon,
  Popover,
  PopoverContent,
  PopoverTrigger,
  React,
  TextChip,
  TrashIcon,
  Xbn,
  Zbn,
  classNames,
  d3,
  h_,
  lg,
  mg,
  oxn,
  pM,
  q8n,
  tg,
  useIntl,
  zSn,
  z_,
} from "../runtime.js";

function PromptEditor({ prompt: prompt2, onSave, onCancel, onChange }) {
  let intl = useIntl(),
    [state, setState] = React.useState(!!prompt2.trim()),
    [content] = React.useState(() => Dxn(prompt2)),
    ref = React.useRef(null),
    handleClick = () => {
      let value = ref.current?.getText({
        blockSeparator: `
`,
      });
      value?.trim() && onSave(value);
    },
    result = oxn({
      extensions: [Jbn, Xbn, Zbn, q8n, zSn, L5n],
      content,
      editorProps: {
        attributes: {
          class: `font-chat [font-variant-ligatures:normal]! [font-feature-settings:normal]! min-h-12 max-h-32 overflow-y-auto whitespace-pre-wrap break-words rounded-md border border-foreground/15 px-2 py-1.5 text-xs leading-relaxed outline-none focus:border-foreground/30`,
          role: `textbox`,
          "aria-label": intl.formatMessage(MIn.edit),
          "aria-multiline": `true`,
        },
        clipboardTextSerializer: Oxn,
        handleKeyDown: (arg1, arg2) =>
          arg2.isComposing
            ? false
            : arg2.key === `Escape`
              ? (arg2.preventDefault(), onCancel(), true)
              : arg2.key === `Enter` && (arg2.metaKey || arg2.ctrlKey)
                ? (arg2.preventDefault(), handleClick(), true)
                : false,
      },
      onUpdate: ({ editor }) => {
        let text = editor.getText({
          blockSeparator: `
`,
        });
        setState(!!text.trim());
        onChange(text);
      },
    });
  ref.current = result;
  React.useLayoutEffect(() => {
    result?.commands.focus(`end`);
  }, [result]);
  return (
    <div className="min-w-0 flex-1 space-y-2">
      <MemoEditorContent editor={result} />
      <div className="flex items-center justify-end gap-2 text-[11px]">
        <button
          type="button"
          onClick={onCancel}
          className="rounded px-2 py-1 text-foreground/60 hover:bg-foreground/5"
        >
          <FormattedMessage id="agent.promptQueue.cancel" defaultMessage="Cancel" />
        </button>
        <button
          type="button"
          disabled={!state}
          onClick={handleClick}
          className="rounded bg-foreground/10 px-2 py-1 text-foreground/80 hover:bg-foreground/15 disabled:opacity-40"
        >
          <FormattedMessage id="agent.promptQueue.save" defaultMessage="Save" />
        </button>
      </div>
    </div>
  );
}

function QueuedPrompt({ chatManager, conversationId, message, inline, canSteer }) {
  let intl = useIntl(),
    [open, setOpen] = React.useState(false),
    ref = React.useRef(message.prompt),
    ref2 = React.useRef(false),
    ref3 = React.useRef(null);
  React.useEffect(
    () => () => {
      ref2.current &&
        ((ref2.current = false), chatManager.finishQueuedMessageEdit(conversationId, message.id));
    },
    [chatManager, conversationId, message.id],
  );
  let handleSave = (arg1) => {
      chatManager.finishQueuedMessageEdit(conversationId, message.id, arg1) &&
        ((ref2.current = false), setOpen(false));
    },
    result = PE(message.prompt),
    items = [...new Set(message.files?.filter((arg1) => !arg1.hidden).map((arg1) => arg1.name))],
    handleAction = () => {
      chatManager.beginQueuedMessageEdit(conversationId, message.id) &&
        ((ref2.current = true), (ref.current = message.prompt), setOpen(true));
    },
    result2 = (
      <PromptEditor
        prompt={ref.current}
        onChange={(event) => {
          ref.current = event;
        }}
        onSave={handleSave}
        onCancel={() => handleSave()}
      />
    ),
    result3 = (
      <button
        type="button"
        aria-label={intl.formatMessage(MIn.edit)}
        disabled={(message.isEditing && !open) || message.isSteering}
        onClick={inline ? void 0 : handleAction}
        className={classNames(
          `shrink-0 rounded p-0.5 text-foreground/40 hover:bg-foreground/5 hover:text-foreground/70 disabled:opacity-40`,
          !inline && `mt-0.5`,
        )}
      >
        <PencilIcon className="size-3.5" />
      </button>
    );
  return (
    <li
      ref={ref3}
      className={classNames(
        inline
          ? `max-w-[260px] shrink-0 border-l border-foreground/10`
          : `flex items-start gap-2 border-t border-foreground/5 px-3 py-2`,
      )}
      data-queued-prompt={message.id}
    >
      <div className={inline ? `flex h-[29px] items-center gap-1.5 px-2` : `contents`}>
        <ListEndIcon
          className={classNames(`size-3.5 shrink-0 text-foreground/40`, !inline && `mt-0.5`)}
          aria-hidden="true"
        />
        <div className="min-w-0 flex-1">
          {open && !inline ? (
            result2
          ) : (
            <p
              className={classNames(
                `font-chat text-foreground/80`,
                inline
                  ? `truncate text-[10px]`
                  : `line-clamp-2 whitespace-pre-wrap break-words text-xs leading-relaxed`,
              )}
              title={result}
            >
              <TextChip text={message.prompt} />
            </p>
          )}
          {!inline && items.length > 0 && (
            <div className="mt-1 flex flex-wrap items-center gap-x-2 gap-y-1 text-[10px] text-foreground/50">
              <PaperclipIcon className="size-3 shrink-0" aria-hidden="true" />
              {items.map((item) => (
                <span className="max-w-32 truncate" title={item} key={item}>
                  {item}
                </span>
              ))}
            </div>
          )}
        </div>
        {inline && items.length > 0 && (
          <span className="shrink-0 text-foreground/40" title={items.join(`, `)}>
            <PaperclipIcon className="size-3" aria-hidden="true" />
            <span className="sr-only">{items.join(`, `)}</span>
          </span>
        )}
        {message.isSteering ? (
          <LoaderCircleIcon
            className={classNames(
              `size-3.5 shrink-0 animate-spin text-foreground/40`,
              !inline && `mt-0.5`,
            )}
            aria-label={intl.formatMessage({
              id: `agent.promptQueue.steering`,
              defaultMessage: `Steering`,
            })}
          />
        ) : null}
        {canSteer && !open && !message.isSteering && (
          <button
            type="button"
            title={intl.formatMessage({
              id: `agent.promptQueue.steerTitle`,
              defaultMessage: `Send to the running agent now`,
            })}
            disabled={message.isEditing}
            onClick={() => chatManager.steerQueuedMessage(conversationId, message.id)}
            className={classNames(
              `shrink-0 rounded px-1 py-0.5 text-[10px] font-medium text-foreground/50 hover:bg-foreground/5 hover:text-foreground/80 disabled:opacity-40`,
              !inline && `mt-0.5`,
            )}
          >
            <FormattedMessage id="agent.promptQueue.steer" defaultMessage="Steer" />
          </button>
        )}
        {inline ? (
          <Popover
            open={open}
            onOpenChange={(event) => {
              event ? handleAction() : handleSave();
            }}
          >
            <PopoverTrigger asChild>{result3}</PopoverTrigger>
            <PopoverContent
              side="top"
              sideOffset={8}
              aria-label={intl.formatMessage(MIn.edit)}
              className="w-[260px] max-w-[calc(100vw_-_24px)] p-3"
              onOpenAutoFocus={(event) => event.preventDefault()}
              onInteractOutside={(event) => {
                let target = event.detail.originalEvent.target;
                target instanceof Node && ref3.current?.contains(target) && event.preventDefault();
              }}
            >
              {result2}
            </PopoverContent>
          </Popover>
        ) : (
          !open && result3
        )}
        <button
          type="button"
          aria-label={intl.formatMessage({
            id: `agent.promptQueue.delete`,
            defaultMessage: `Delete queued prompt`,
          })}
          disabled={message.isSteering}
          onClick={() => chatManager.removeQueuedMessage(conversationId, message.id)}
          className={classNames(
            `shrink-0 rounded p-0.5 text-foreground/40 hover:bg-foreground/5 hover:text-foreground/70 disabled:opacity-40`,
            !inline && `mt-0.5`,
          )}
        >
          <TrashIcon className="size-3.5" />
        </button>
      </div>
    </li>
  );
}

function PromptQueue({ chatManager, conversationId, messages, layout = `list`, canSteer = false }) {
  let intl = useIntl();
  return (
    <ol
      aria-label={intl.formatMessage({
        id: `agent.promptQueue.label`,
        defaultMessage: `Queued prompts`,
      })}
      className={
        layout === `inline`
          ? `flex shrink-0 items-start gap-1`
          : `max-h-56 overflow-y-auto overscroll-contain`
      }
      data-pencil-allow-chat-clipboard
    >
      {messages.map((item, index) => (
        <QueuedPrompt
          chatManager={chatManager}
          conversationId={conversationId}
          message={item}
          inline={layout === `inline`}
          canSteer={canSteer && index === 0}
          key={item.id}
        />
      ))}
    </ol>
  );
}

function IIn(arg1, { min: min2, max, default: value }, arg3) {
  let [isResizing, setIsResizing] = React.useState(false),
    ref = React.useRef(0),
    ref2 = React.useRef(0),
    callback = React.useCallback(
      (arg12) => {
        arg12.preventDefault();
        document.body.style.cursor = `ew-resize`;
        ref.current = arg12.clientX;
        ref2.current = arg1;
        setIsResizing(true);
      },
      [arg1],
    ),
    effectEvent = React.useEffectEvent((arg12) => {
      let value2 = arg12.clientX - ref.current,
        result = d3(min2, ref2.current + value2, max);
      arg3?.(result);
    }),
    callback2 = React.useCallback(() => {
      arg3?.(value);
    }, [value, arg3]);
  React.useEffect(() => {
    if (!isResizing) return;
    let handleAction = () => {
      setIsResizing(false);
    };
    document.addEventListener(`mousemove`, effectEvent);
    document.addEventListener(`mouseup`, handleAction);
    return () => {
      document.body.style.cursor = `default`;
      document.removeEventListener(`mousemove`, effectEvent);
      document.removeEventListener(`mouseup`, handleAction);
    };
  }, [isResizing]);
  return {
    getHandleProps: React.useCallback(
      () => ({
        onMouseDown: callback,
        onDoubleClick: callback2,
      }),
      [callback, callback2],
    ),
    isResizing,
  };
}

function LIn(arg1) {
  let { open, defaultOpen = false, onOpenChange, disabled } = arg1,
    [value, value2] = pM({
      controlled: open,
      default: defaultOpen,
      name: `Collapsible`,
      state: `open`,
    }),
    { mounted, setMounted, transitionStatus } = h_(value, true, true),
    result = z_(),
    [state, setState] = React.useState(),
    value3 = state === null ? void 0 : (state ?? result),
    result2 = mg((arg12) => {
      let value4 = !value,
        result3 = lg(tg, arg12.nativeEvent);
      onOpenChange(value4, result3);
      result3.isCanceled || value2(value4);
    });
  return React.useMemo(
    () => ({
      defaultPanelId: result,
      disabled,
      handleTrigger: result2,
      mounted,
      open: value,
      panelId: value3,
      setMounted,
      setOpen: value2,
      setPanelIdState: setState,
      transitionStatus,
    }),
    [result, disabled, result2, mounted, value, value3, setMounted, value2, setState, transitionStatus],
  );
}

export { IIn, LIn, PromptQueue };
