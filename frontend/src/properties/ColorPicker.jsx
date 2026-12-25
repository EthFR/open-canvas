import {
  $3r,
  FI,
  GHe,
  Jgt,
  KH,
  KHe,
  Kgt,
  PipetteIcon,
  Popover,
  PopoverContent,
  PopoverTrigger,
  PropertyButton,
  PropertyInput,
  PropertySelect,
  Q3r,
  React,
  S$,
  Tooltip,
  VH,
  Z3r,
  ZO,
  a6r,
  classNames,
  d3,
  dQe,
  e6r,
  i6r,
  n6,
  n6r,
  o6r,
  r6r,
  rw,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function ColorPicker({ value, onChange, size = 200, showAlpha = true }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = KH(),
    ref = React.useRef(S$(value)),
    [state, setState] = React.useState(() => $3r(S$(value))),
    [state2, setState2] = React.useState(a6r());
  React.useEffect(() => {
    let result4 = S$(value),
      value3 = ref.current;
    (result4.r !== value3.r ||
      result4.g !== value3.g ||
      result4.b !== value3.b ||
      result4.a !== value3.a) &&
      ((ref.current = result4), setState($3r(result4)));
  }, [value]);
  let result2 = e6r(state),
    result3 = Z3r(result2, true),
    handleAction = (arg1, arg2) => {
      let result4 = Z3r(e6r(arg1), true);
      ref.current = S$(result4);
      setState(arg1);
      onChange(result4, arg2);
    },
    handleAction2 = (arg1, arg2) => {
      handleAction($3r(arg1), arg2);
    },
    handleAction3 = (arg1, arg2, arg3) => {
      let result4 = VH(arg2);
      result4 !== void 0 &&
        handleAction2(
          {
            ...result2,
            [arg1]: d3(0, Math.trunc(result4), 255),
          },
          arg3,
        );
    },
    handleAction4 = (arg1, arg2) => {
      let result4 = VH(arg1);
      result4 !== void 0 &&
        handleAction(
          {
            ...state,
            a: d3(0, result4, 1),
          },
          arg2,
        );
    },
    handleCommit = (arg1, arg2) => {
      let result4 = dQe(arg1, result3);
      result4 != null && handleAction2(S$(result4), arg2);
    },
    handleAction5 = (arg1, arg2, arg3) => {
      let result4 = VH(arg2);
      if (result4 === void 0) return;
      let [value3, value4, value5] = KHe(result2.r / 255, result2.g / 255, result2.b / 255),
        a = result2.a;
      switch (arg1) {
        case `h`:
          value3 = d3(0, result4, 360);
          break;
        case `s`:
          value4 = d3(0, result4, 100) / 100;
          break;
        case `l`:
          value5 = d3(0, result4, 100) / 100;
          break;
        case `a`:
          a = d3(0, result4, 1);
      }
      let [value6, value7, value8] = GHe(value3, value4, value5);
      handleAction2(
        {
          r: Math.round(value6 * 255),
          g: Math.round(value7 * 255),
          b: Math.round(value8 * 255),
          a,
        },
        arg3,
      );
    },
    handleAction6 = (arg1, arg2, arg3) => {
      let result4 = VH(arg2);
      if (result4 === void 0) return;
      let value3 = result4;
      arg1 === `h`
        ? (value3 = Math.max(0, Math.min(360, result4)))
        : arg1 === `s` || arg1 === `b`
          ? (value3 = Math.max(0, Math.min(100, result4)))
          : arg1 === `a` && (value3 = Math.max(0, Math.min(1, result4)));
      handleAction(
        {
          ...state,
          [arg1]: value3,
        },
        arg3,
      );
    },
    effectEvent = React.useEffectEvent((arg1) => {
      FI(sceneManager, (arg12) => handleAction2(S$(arg1), arg12));
    });
  React.useEffect(() => {
    let options = {
      setColor(arg1) {
        effectEvent(arg1);
      },
    };
    sceneManager.openColorPickers.push(options);
    return () => {
      let result4 = sceneManager.openColorPickers.indexOf(options);
      result4 !== -1 && sceneManager.openColorPickers.splice(result4, 1);
    };
  }, [sceneManager]);
  let handleClick = async () => {
      let value3 = await Jgt();
      value3 != null && effectEvent(value3);
    },
    handleEnd = () => {
      result.end();
    },
    value2 = showAlpha ? `grid grid-cols-4 gap-1.5` : `grid grid-cols-3 gap-1.5`;
  return (
    <div
      className="flex flex-col gap-3"
      style={{
        width: size,
      }}
    >
      <div
        className="flex flex-col gap-1.5"
        style={{
          height: size,
        }}
      >
        <DragControl
          className="relative w-full flex-1 rounded-md touch-none"
          onMove={(event, arg2) =>
            handleAction(
              {
                ...state,
                s: Math.round(event * 100),
                b: Math.round((1 - arg2) * 100),
              },
              result,
            )
          }
          onEnd={handleEnd}
        >
          <div
            className="absolute inset-0 rounded-md"
            style={{
              backgroundColor: `hsl(${state.h}, 100%, 50%)`,
              backgroundImage: i6r,
            }}
          />
          <div
            className="absolute size-3.5 -translate-x-1/2 -translate-y-1/2 rounded-full border-[3px] border-white shadow pointer-events-none"
            style={{
              left: `${state.s}%`,
              top: `${100 - state.b}%`,
              backgroundColor: result3,
            }}
          />
        </DragControl>
        <DragControl
          className="relative w-full h-4 rounded-[10px] touch-none"
          onMove={(event) =>
            handleAction(
              {
                ...state,
                h: Math.round(event * 360),
              },
              result,
            )
          }
          onEnd={handleEnd}
        >
          <div
            className="absolute inset-0 rounded-[10px]"
            style={{
              backgroundImage: r6r,
            }}
          />
          <div
            className="absolute top-1/2 size-3.5 -translate-x-1/2 -translate-y-1/2 rounded-full border-[3px] border-white shadow pointer-events-none"
            style={{
              left: `${(state.h / 360) * 100}%`,
              backgroundColor: `hsl(${state.h}, 100%, 50%)`,
            }}
          />
        </DragControl>
        {showAlpha && (
          <DragControl
            className="relative w-full h-4 rounded-[10px] touch-none"
            onMove={(event) =>
              handleAction(
                {
                  ...state,
                  a: event,
                },
                result,
              )
            }
            onEnd={handleEnd}
          >
            <div className="absolute inset-0 rounded-[10px]" style={ZO} />
            <div
              className="absolute inset-0 rounded-[10px]"
              style={{
                backgroundImage: `linear-gradient(to right, transparent, rgb(${result2.r}, ${result2.g}, ${result2.b}))`,
              }}
            />
            <div
              className="absolute top-1/2 size-3.5 -translate-x-1/2 -translate-y-1/2 rounded-full border-[3px] border-white shadow pointer-events-none"
              style={{
                left: `${state.a * 100}%`,
                backgroundColor: result3,
              }}
            />
          </DragControl>
        )}
      </div>
      <div className="flex items-center gap-1.5">
        {Kgt() && (
          <Tooltip
            content={intl.formatMessage({
              id: `properties.colorPicker.eyedropper`,
              defaultMessage: `Eyedropper`,
            })}
          >
            <PropertyButton onClick={handleClick} className="w-6 px-0">
              <PipetteIcon className="w-3 h-3" />
            </PropertyButton>
          </Tooltip>
        )}
        <PropertySelect
          className="w-15 gap-0"
          value={state2}
          options={n6r}
          onChange={(event) => {
            setState2(event);
            o6r(event);
          }}
        />
      </div>
      <div className="flex justify-left">
        {(() => {
          switch (state2) {
            case 1:
              return (
                <div className={value2}>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={result2.r}
                      onCommit={(event, arg2) => handleAction3(`r`, event, arg2)}
                    />
                  </div>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={result2.g}
                      onCommit={(event, arg2) => handleAction3(`g`, event, arg2)}
                    />
                  </div>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={result2.b}
                      onCommit={(event, arg2) => handleAction3(`b`, event, arg2)}
                    />
                  </div>
                  {showAlpha && (
                    <div className="flex flex-col gap-1">
                      <PropertyInput
                        allowArrowKeysChange
                        step={0.01}
                        value={result2.a}
                        onCommit={(event, arg2) => handleAction4(event, arg2)}
                      />
                    </div>
                  )}
                </div>
              );
            case 2:
              return (
                <div className="flex flex-col gap-1">
                  <PropertyInput value={n6(result3)} onCommit={handleCommit} className="w-20" />
                </div>
              );
            case 3:
              return (
                <div className="flex flex-col gap-1">
                  <PropertyInput
                    value={
                      showAlpha
                        ? Q3r(result2)
                        : `rgb(${Math.round(result2.r)}, ${Math.round(result2.g)}, ${Math.round(result2.b)})`
                    }
                    onCommit={handleCommit}
                    className="w-42"
                  />
                </div>
              );
            case 4: {
              let [value3, value4, value5] = KHe(result2.r / 255, result2.g / 255, result2.b / 255);
              return (
                <div className={value2}>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={Math.round(value3)}
                      onCommit={(event, arg2) => handleAction5(`h`, event, arg2)}
                    />
                  </div>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={Math.round(value4 * 100)}
                      onCommit={(event, arg2) => handleAction5(`s`, event, arg2)}
                    />
                  </div>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={Math.round(value5 * 100)}
                      onCommit={(event, arg2) => handleAction5(`l`, event, arg2)}
                    />
                  </div>
                  {showAlpha && (
                    <div className="flex flex-col gap-1">
                      <PropertyInput
                        allowArrowKeysChange
                        step={0.01}
                        value={result2.a}
                        onCommit={(event, arg2) => handleAction5(`a`, event, arg2)}
                      />
                    </div>
                  )}
                </div>
              );
            }
            case 5:
              return (
                <div className={value2}>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={state.h}
                      onCommit={(event, arg2) => handleAction6(`h`, event, arg2)}
                    />
                  </div>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={state.s}
                      onCommit={(event, arg2) => handleAction6(`s`, event, arg2)}
                    />
                  </div>
                  <div className="flex flex-col gap-1">
                    <PropertyInput
                      allowArrowKeysChange
                      value={state.b}
                      onCommit={(event, arg2) => handleAction6(`b`, event, arg2)}
                    />
                  </div>
                  {showAlpha && (
                    <div className="flex flex-col gap-1">
                      <PropertyInput
                        allowArrowKeysChange
                        step={0.01}
                        value={state.a}
                        onCommit={(event, arg2) => handleAction6(`a`, event, arg2)}
                      />
                    </div>
                  )}
                </div>
              );
            default:
              return null;
          }
        })()}
      </div>
    </div>
  );
}

function DragControl({ className, onMove, onEnd, children }) {
  let ref = React.useRef(null);
  return (
    <div
      ref={ref}
      className={className}
      onPointerDown={(event) => {
        let value = ref.current;
        if (value == null) return;
        event.preventDefault();
        document.activeElement instanceof HTMLElement && document.activeElement.blur();
        value.setPointerCapture(event.pointerId);
        let boundingClientRect = value.getBoundingClientRect();
        onMove(
          d3(0, (event.clientX - boundingClientRect.left) / boundingClientRect.width, 1),
          d3(0, (event.clientY - boundingClientRect.top) / boundingClientRect.height, 1),
        );
      }}
      onPointerMove={(event) => {
        let value = ref.current;
        if (value == null || !value.hasPointerCapture(event.pointerId)) return;
        let boundingClientRect = value.getBoundingClientRect();
        onMove(
          d3(0, (event.clientX - boundingClientRect.left) / boundingClientRect.width, 1),
          d3(0, (event.clientY - boundingClientRect.top) / boundingClientRect.height, 1),
        );
      }}
      onLostPointerCapture={() => {
        onEnd();
      }}
    >
      {children}
    </div>
  );
}

var VisualInput = React.forwardRef(({ value, onCommit, children, className, showAlpha }, ref) => {
  let [open, setOpen] = React.useState(false),
    value2 = value == null || value === rw ? `#000000ff` : value;
  return (
    <Popover open={open} onOpenChange={setOpen}>
      <PopoverTrigger asChild>
        <button
          ref={ref}
          type="button"
          tabIndex={-1}
          className={classNames(`pointer-events-auto`, className)}
          data-slot="visual-adornment"
          onClick={() => setOpen(true)}
        >
          {children}
        </button>
      </PopoverTrigger>
      <PopoverContent className="w-auto p-3 bg-island">
        <ColorPicker
          value={value2}
          onChange={(event, arg2) => onCommit?.(event, arg2)}
          showAlpha={showAlpha}
        />
      </PopoverContent>
    </Popover>
  );
});
VisualInput.displayName = `ColorPicker`;
function u6r(arg1) {
  let [state, setState] = React.useState(arg1.status);
  React.useEffect(() => {
    setState(arg1.status);
    let handleAction = (arg12) => setState(arg12);
    arg1.on(`status-change`, handleAction);
    return () => {
      arg1.off(`status-change`, handleAction);
    };
  }, [arg1]);
  return state;
}

export { ColorPicker, VisualInput, u6r };
