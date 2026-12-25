import {
  IpcSingleton,
  Logger,
  PromptButton,
  Qj,
  React,
  SCn,
  T5,
  Tooltip,
  XIcon,
  cM,
  classNames,
  hmn,
  platform,
  useAppShell,
  useIntl,
} from "../runtime.js";

var agentExamplePromptsBarLogger = new Logger(`editor:agent-example-prompts-bar`);
var RCn = 700;
function ExamplePrompts({ chatManager, isWelcomeDocument, position, onSubmit }) {
  let intl = useIntl(),
    handleAction = (arg1) =>
      intl.formatMessage(
        {
          id: `agent.examplePrompts.cleanCanvasFirst`,
          defaultMessage: `Clean the canvas first. {prompt}`,
        },
        {
          prompt: arg1,
        },
      ),
    iPC = IpcSingleton.getIPC(),
    { sendPromptWhenSignedIn } = useAppShell(),
    ref = React.useRef(null),
    ref2 = React.useRef(void 0),
    [, value] = cM(`examplePromptsDismissed`),
    [state, setState] = React.useState({
      left: false,
      right: false,
    }),
    [state2, setState2] = React.useState(false),
    result = hmn({
      isWelcomeDocument,
      position,
    }),
    value2 = platform.isElectron || platform.canSendToExternalIDEChat,
    callback = React.useCallback((arg1) => {
      let value3 = arg1.scrollLeft > 1,
        value4 =
          arg1.scrollWidth > arg1.clientWidth &&
          arg1.scrollLeft + arg1.clientWidth < arg1.scrollWidth - 1;
      setState((arg12) =>
        arg12.left === value3 && arg12.right === value4
          ? arg12
          : {
              left: value3,
              right: value4,
            },
      );
    }, []),
    callback2 = React.useCallback(
      (arg1) => {
        let currentTarget = arg1.currentTarget;
        if (currentTarget.scrollWidth <= currentTarget.clientWidth) {
          callback(currentTarget);
          return;
        }
        let value3 = Math.abs(arg1.deltaX) > Math.abs(arg1.deltaY) ? arg1.deltaX : arg1.deltaY;
        value3 !== 0 &&
          (arg1.preventDefault(), (currentTarget.scrollLeft += value3), callback(currentTarget));
      },
      [callback],
    );
  React.useEffect(() => {
    if (!result) return;
    let value3 = ref.current;
    if (!value3) return;
    let value4 = new ResizeObserver(() => callback(value3));
    value4.observe(value3);
    value3.firstElementChild && value4.observe(value3.firstElementChild);
    callback(value3);
    return () => value4.disconnect();
  }, [result, callback]);
  React.useEffect(
    () => () => {
      ref2.current && clearTimeout(ref2.current);
    },
    [],
  );
  let callback3 = React.useCallback(() => {
      ref2.current &&= (clearTimeout(ref2.current), void 0);
      setState2(true);
    }, []),
    callback4 = React.useCallback(() => {
      ref2.current && clearTimeout(ref2.current);
      ref2.current = setTimeout(() => {
        setState2(false);
        ref2.current = void 0;
      }, RCn);
    }, []),
    callback5 = React.useCallback(() => {
      value(true);
    }, [value]),
    callback6 = React.useCallback(
      (arg1) => {
        chatManager
          ? sendPromptWhenSignedIn(() => {
              let activeConversationId = chatManager.getSnapshot().activeConversationId;
              if (!activeConversationId) return;
              let { agentMultiplier, parallelMode, agentModels } = SCn(chatManager);
              chatManager.sendMessage({
                prompt: arg1,
                conversationId: activeConversationId,
                agentMultiplier,
                parallelMode,
                agentModels,
                designCount: 1,
                iterateMode: `style`,
              });
              onSubmit();
            }, chatManager.getActiveModelIdWithFallback())
          : iPC.notify(`submit-prompt`, {
              prompt: arg1,
              model: void 0,
            });
      },
      [chatManager, iPC, onSubmit, sendPromptWhenSignedIn],
    ),
    callback7 = React.useCallback(
      async (arg1) => {
        if (value2) callback6(arg1);
        else
          try {
            await navigator.clipboard.writeText(arg1);
            Qj.info(
              intl.formatMessage({
                id: `agent.examplePrompts.copied`,
                defaultMessage: `Prompt copied. Paste it in the agent input.`,
              }),
            );
          } catch (error) {
            agentExamplePromptsBarLogger.error(`Failed to copy prompt to clipboard:`, error);
            Qj.error(
              intl.formatMessage({
                id: `agent.examplePrompts.copyFailed`,
                defaultMessage: `Failed to copy prompt to clipboard`,
              }),
            );
          }
      },
      [value2, callback6, intl],
    );
  return result ? (
    <div
      className="relative mb-1 min-w-0 flex-1 pointer-events-auto select-text"
      data-pencil-allow-chat-clipboard
      onMouseDown={(event) => event.stopPropagation()}
    >
      <div
        className="group/example-prompts relative -m-2 rounded-xl p-1 transition-colors hover:bg-zinc-200/70 dark:hover:bg-zinc-800/80"
        onMouseEnter={callback3}
        onMouseLeave={callback4}
      >
        <div
          ref={ref}
          className={classNames(
            `scrollbar-hidden overflow-x-auto overflow-y-hidden`,
            state.left && state.right && `scroll-fade-x`,
            state.left && !state.right && `scroll-fade-left`,
            !state.left && state.right && `scroll-fade-right`,
          )}
          onWheel={callback2}
          onScroll={(event) => callback(event.currentTarget)}
        >
          <PromptButton
            className="flex w-max flex-nowrap content-end justify-start gap-1"
            buttonClassName="shrink-0 whitespace-nowrap"
            truncate={false}
            formatPrompt={handleAction}
            onSelectPrompt={callback7}
          />
        </div>
        <Tooltip
          content={intl.formatMessage({
            id: `agent.examplePrompts.dismissTooltip`,
            defaultMessage: `Dismiss Sample Prompts`,
          })}
        >
          <button
            type="button"
            onMouseDown={(event) => {
              event.preventDefault();
              event.stopPropagation();
            }}
            onClick={callback5}
            className={classNames(
              `absolute -right-2 -top-3 flex items-center gap-1 rounded-full border px-1.5 py-0.5 text-2xs`,
              `border-zinc-300 bg-zinc-200 text-foreground transition-opacity duration-150 transition-colors hover:bg-zinc-300`,
              `dark:border-zinc-600 dark:bg-zinc-700 dark:hover:bg-zinc-600`,
              state2 ? `opacity-100 pointer-events-auto` : `opacity-0 pointer-events-none`,
              `focus-visible:opacity-100 focus-visible:pointer-events-auto`,
            )}
            aria-label={intl.formatMessage({
              id: `agent.examplePrompts.dismissLabel`,
              defaultMessage: `Dismiss example prompts`,
            })}
          >
            <XIcon className="h-3 w-3 shrink-0" />
            <span>
              {intl.formatMessage({
                id: `agent.examplePrompts.dismiss`,
                defaultMessage: `Dismiss`,
              })}
            </span>
          </button>
        </Tooltip>
      </div>
    </div>
  ) : null;
}

function BCn(arg1) {
  let [state, setState] = React.useState(() => arg1.documentManager.document.pages.slice());
  React.useEffect(() => {
    let handleAction = (arg12) => {
        arg12 === arg1.documentManager.document && setState(arg12.pages.slice());
      },
      handleAction2 = () => {
        setState(arg1.documentManager.document.pages.slice());
      };
    handleAction2();
    arg1.scenegraph.on(`pagesChange`, handleAction);
    arg1.eventEmitter.on(`activePageChange`, handleAction2);
    return () => {
      arg1.scenegraph.off(`pagesChange`, handleAction);
      arg1.eventEmitter.off(`activePageChange`, handleAction2);
    };
  }, [arg1]);
  return state;
}

function VCn(arg1, arg2, arg3) {
  let value = new Set(arg2),
    result = arg2.map((item) => arg1[item]),
    items = [];
  for (let number = 0; number < arg1.length; number++) value.has(number) || items.push(arg1[number]);
  let value2 = arg3 - arg2.filter((item) => item < arg3).length;
  return [...items.slice(0, value2), ...result, ...items.slice(value2)];
}

function HCn({ containerRef, items, onChange, onCopy, onPaste, reversed = false, activeIndex }) {
  let [state, setState] = React.useState(() => new Set()),
    [state2, setState2] = React.useState(void 0),
    [state3, setState3] = React.useState(false),
    [state4, setState4] = React.useState(void 0),
    ref = React.useRef(void 0),
    ref2 = React.useRef(void 0),
    ref3 = React.useRef(void 0);
  if (ref.current !== items) {
    ref.current = items;
    ref3.current = void 0;
    setState3(false);
    setState4(void 0);
    setState2(void 0);
    let value2 = ref2.current;
    ref2.current = void 0;
    value2 == null ? state.size > 0 && setState(new Set()) : setState(value2);
  }
  let callback = React.useCallback(
      (arg1) => {
        let value2 = containerRef.current;
        if (value2 == null) return 0;
        let number = 0;
        for (let number2 = 0; number2 < value2.children.length; number2++) {
          let value3 = value2.children[number2],
            reorderIndex = value3.dataset.reorderIndex;
          if (reorderIndex == null) continue;
          number++;
          let boundingClientRect = value3.getBoundingClientRect();
          if (arg1 < boundingClientRect.top + boundingClientRect.height / 2)
            return reversed ? Number(reorderIndex) + 1 : Number(reorderIndex);
        }
        return reversed ? 0 : number;
      },
      [containerRef, reversed],
    ),
    callback2 = React.useCallback(
      (arg1, arg2, arg3) => {
        let value2 = state,
          value3 = state2;
        if (
          (value2.size === 0 &&
            activeIndex != null &&
            ((value2 = new Set([activeIndex])), (value3 = activeIndex)),
          arg2)
        ) {
          let value4 = new Set(value2);
          value4.has(arg1) ? value4.delete(arg1) : value4.add(arg1);
          setState(value4);
          setState2(arg1);
        } else if (arg3 && value3 != null) {
          let result = Math.min(value3, arg1),
            result2 = Math.max(value3, arg1),
            value4 = new Set();
          for (let value5 = result; value5 <= result2; value5++) value4.add(value5);
          setState(value4);
        } else (setState(new Set([arg1])), setState2(arg1));
      },
      [state, state2, activeIndex],
    ),
    callback3 = React.useCallback(
      (arg1, arg2, arg3) => {
        activeIndex != null && !arg2 && !arg3
          ? (setState(new Set()), setState2(void 0))
          : callback2(arg1, arg2, arg3);
      },
      [activeIndex, callback2],
    ),
    callback4 = React.useCallback(
      (arg1) => {
        containerRef.current?.focus();
        callback2(arg1, false, false);
      },
      [containerRef, callback2],
    ),
    callback5 = React.useCallback(
      (arg1) => ({
        "data-reorder-index": arg1,
      }),
      [],
    ),
    callback6 = React.useCallback(
      (arg1) => ({
        onPointerDown: (event) => {
          if (event.button !== 0) return;
          (event.target instanceof Element &&
            event.target.closest(`button, input, textarea, select`) != null) ||
            containerRef.current?.focus();
          let value2 = event.metaKey || event.ctrlKey,
            shiftKey = event.shiftKey,
            value3 = value2 || shiftKey || !state.has(arg1);
          ref3.current = {
            press: {
              index: arg1,
              meta: value2,
              shift: shiftKey,
              handled: value3,
              x: event.clientX,
              y: event.clientY,
            },
            dragIndices: void 0,
          };
          value3 && callback3(arg1, value2, shiftKey);
        },
        onPointerMove: (event) => {
          let value2 = ref3.current;
          if (value2 != null) {
            if (!(event.buttons & 1))
              ((ref3.current = void 0),
                setState3(false),
                setState4(void 0),
                event.currentTarget.hasPointerCapture(event.pointerId) &&
                  event.currentTarget.releasePointerCapture(event.pointerId));
            else {
              if (value2.dragIndices == null) {
                let value3 = event.clientX - value2.press.x,
                  value4 = event.clientY - value2.press.y;
                if (value3 * value3 + value4 * value4 < 16) return;
                event.currentTarget.setPointerCapture(event.pointerId);
                let index = value2.press.index;
                value2.dragIndices = state.has(index)
                  ? [...state].sort((left, right) => left - right)
                  : [index];
                setState3(true);
              }
              event.preventDefault();
              setState4(callback(event.clientY));
            }
          }
        },
        onPointerUp: (event) => {
          let value2 = ref3.current;
          if (
            ((ref3.current = void 0),
            setState3(false),
            setState4(void 0),
            event.currentTarget.hasPointerCapture(event.pointerId) &&
              event.currentTarget.releasePointerCapture(event.pointerId),
            value2 == null || value2.dragIndices == null)
          ) {
            value2 != null &&
              !value2.press.handled &&
              callback3(value2.press.index, value2.press.meta, value2.press.shift);
            return;
          }
          if (items == null) return;
          let dragIndices = value2.dragIndices,
            result = callback(event.clientY),
            value3 = result - dragIndices.filter((item) => item < result).length,
            value4 = true;
          for (let number = 0; number < dragIndices.length; number++)
            if (dragIndices[number] !== value3 + number) {
              value4 = false;
              break;
            }
          if (value4) return;
          let value5 = new Set();
          if (state.has(dragIndices[0]))
            for (let number = 0; number < dragIndices.length; number++) value5.add(value3 + number);
          ref2.current = value5;
          onChange(VCn(items, dragIndices, result));
        },
        onPointerCancel: () => {
          ref3.current = void 0;
          setState3(false);
          setState4(void 0);
        },
        onLostPointerCapture: () => {
          ref3.current = void 0;
          setState3(false);
          setState4(void 0);
        },
      }),
      [containerRef, items, state, callback, onChange, callback3],
    ),
    callback7 = React.useCallback(
      (arg1) => {
        if (!state3 || state4 == null) return;
        let value2 = reversed ? arg1 + 1 : arg1,
          value3 = reversed ? arg1 : arg1 + 1;
        if (state4 === value2) return `above`;
        let value4 = reversed ? 0 : (items?.length ?? 0);
        if (state4 === value3 && state4 === value4) return `below`;
      },
      [state3, state4, reversed, items],
    ),
    callback8 = React.useCallback((arg1) => state.has(arg1), [state]),
    callback9 = React.useCallback((arg1) => state3 && state.has(arg1), [state3, state]);
  React.useEffect(() => {
    if (state.size === 0) return;
    let handleAction = (arg1) => {
      arg1.target instanceof Element &&
        (containerRef.current?.contains(arg1.target) ||
          arg1.target.closest(`[data-sortable-surface]`) != null ||
          (setState(new Set()), setState2(void 0)));
    };
    window.addEventListener(`mousedown`, handleAction, {
      capture: true,
    });
    return () => {
      window.removeEventListener(`mousedown`, handleAction, {
        capture: true,
      });
    };
  }, [state, containerRef]);
  let callback10 = React.useCallback(() => {
      let activeElement = document.activeElement;
      return !(activeElement instanceof Element) ||
        (!containerRef.current?.contains(activeElement) &&
          activeElement.closest(`[data-sortable-surface]`) == null)
        ? false
        : !T5();
    }, [containerRef]),
    effectEvent = React.useEffectEvent((arg1) => {
      onCopy != null &&
        items != null &&
        callback10() &&
        state.size !== 0 &&
        arg1.clipboardData != null &&
        onCopy(
          [...state].sort((left, right) => left - right).map((item) => items[item]),
          arg1.clipboardData,
        ) &&
        (arg1.preventDefault(), arg1.stopImmediatePropagation());
    }),
    effectEvent2 = React.useEffectEvent((arg1) => {
      onCopy != null &&
        items != null &&
        callback10() &&
        state.size !== 0 &&
        arg1.clipboardData != null &&
        onCopy(
          [...state].sort((left, right) => left - right).map((item) => items[item]),
          arg1.clipboardData,
        ) &&
        (arg1.preventDefault(),
        arg1.stopImmediatePropagation(),
        onChange(items.filter((item, index) => !state.has(index))));
    }),
    effectEvent3 = React.useEffectEvent((arg1) => {
      if (onPaste == null || items == null || !callback10() || arg1.clipboardData == null) return;
      let value2 = state.size > 0 ? Math.max(...state) + 1 : items.length,
        value3 = onPaste(arg1.clipboardData, value2);
      if (value3 != null && value3 > 0) {
        arg1.preventDefault();
        arg1.stopImmediatePropagation();
        let value4 = new Set();
        for (let number = 0; number < value3; number++) value4.add(value2 + number);
        ref2.current = value4;
      }
    }),
    value = onCopy != null || onPaste != null;
  React.useEffect(() => {
    if (value)
      return (
        window.addEventListener(`copy`, effectEvent, {
          capture: true,
        }),
        window.addEventListener(`cut`, effectEvent2, {
          capture: true,
        }),
        window.addEventListener(`paste`, effectEvent3, {
          capture: true,
        }),
        () => {
          window.removeEventListener(`copy`, effectEvent, {
            capture: true,
          });
          window.removeEventListener(`cut`, effectEvent2, {
            capture: true,
          });
          window.removeEventListener(`paste`, effectEvent3, {
            capture: true,
          });
        }
      );
  }, [value]);
  return {
    isSelected: callback8,
    isDragging: callback9,
    selectIndex: callback4,
    getItemProps: callback5,
    getHandleProps: callback6,
    getDropPosition: callback7,
  };
}

var UCn = (function (arg1) {
  arg1[(arg1.Panel = 0)] = `Panel`;
  arg1[(arg1.Section = 1)] = `Section`;
  return arg1;
})({});

export { BCn, ExamplePrompts, HCn, UCn };
