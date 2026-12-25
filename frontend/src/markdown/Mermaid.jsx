import { MarkdownContext, React, g$n, jsxRuntime, ser, xJ, yJ } from "../runtime.js";

var DiagramZoom = ({
  children,
  className,
  minZoom = 0.5,
  maxZoom = 3,
  zoomStep = 0.1,
  showControls = true,
  initialZoom = 1,
  fullscreen = false,
}) => {
  let { RotateCcwIcon: RotateCcwIcon2, ZoomInIcon: ZoomInIcon2, ZoomOutIcon: ZoomOutIcon2 } = xJ(),
    result = yJ(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    [state, setState] = React.useState(initialZoom),
    [state2, setState2] = React.useState({
      x: 0,
      y: 0,
    }),
    [state3, setState3] = React.useState(false),
    [state4, setState4] = React.useState({
      x: 0,
      y: 0,
    }),
    [state5, setState5] = React.useState({
      x: 0,
      y: 0,
    }),
    callback = React.useCallback(
      (arg1) => {
        setState((arg12) => Math.max(minZoom, Math.min(maxZoom, arg12 + arg1)));
      },
      [minZoom, maxZoom],
    ),
    callback2 = React.useCallback(() => {
      callback(zoomStep);
    }, [callback, zoomStep]),
    callback3 = React.useCallback(() => {
      callback(-zoomStep);
    }, [callback, zoomStep]),
    callback4 = React.useCallback(() => {
      setState(initialZoom);
      setState2({
        x: 0,
        y: 0,
      });
    }, [initialZoom]),
    callback5 = React.useCallback(
      (arg1) => {
        arg1.preventDefault();
        let value = arg1.deltaY > 0 ? -zoomStep : zoomStep;
        callback(value);
      },
      [callback, zoomStep],
    ),
    callback6 = React.useCallback(
      (arg1) => {
        if (arg1.button !== 0 || arg1.isPrimary === false) return;
        setState3(true);
        setState4({
          x: arg1.clientX,
          y: arg1.clientY,
        });
        setState5(state2);
        let currentTarget = arg1.currentTarget;
        currentTarget instanceof HTMLElement && currentTarget.setPointerCapture(arg1.pointerId);
      },
      [state2],
    ),
    callback7 = React.useCallback(
      (arg1) => {
        if (!state3) return;
        arg1.preventDefault();
        let value = arg1.clientX - state4.x,
          value2 = arg1.clientY - state4.y;
        setState2({
          x: state5.x + value,
          y: state5.y + value2,
        });
      },
      [state3, state4, state5],
    ),
    callback8 = React.useCallback((arg1) => {
      setState3(false);
      let currentTarget = arg1.currentTarget;
      currentTarget instanceof HTMLElement && currentTarget.releasePointerCapture(arg1.pointerId);
    }, []);
  React.useEffect(() => {
    let value = ref.current;
    if (value)
      return (
        value.addEventListener(`wheel`, callback5, {
          passive: false,
        }),
        () => {
          value.removeEventListener(`wheel`, callback5);
        }
      );
  }, [callback5]);
  React.useEffect(() => {
    let value = ref2.current;
    if (value && state3)
      return (
        (document.body.style.userSelect = `none`),
        value.addEventListener(`pointermove`, callback7, {
          passive: false,
        }),
        value.addEventListener(`pointerup`, callback8),
        value.addEventListener(`pointercancel`, callback8),
        () => {
          document.body.style.userSelect = ``;
          value.removeEventListener(`pointermove`, callback7);
          value.removeEventListener(`pointerup`, callback8);
          value.removeEventListener(`pointercancel`, callback8);
        }
      );
  }, [state3, callback7, callback8]);
  return (
    <div
      className={result(
        `relative flex flex-col`,
        fullscreen ? `h-full w-full` : `min-h-28 w-full`,
        className,
      )}
      ref={ref}
      style={{
        cursor: state3 ? `grabbing` : `grab`,
      }}
    >
      {showControls ? (
        <div
          className={result(
            `absolute z-10 flex flex-col gap-1 rounded-md border border-border bg-background/80 p-1 supports-[backdrop-filter]:bg-background/70 supports-[backdrop-filter]:backdrop-blur-sm`,
            fullscreen ? `bottom-4 left-4` : `bottom-2 left-2`,
          )}
        >
          <button
            className={result(
              `flex items-center justify-center rounded p-1.5 text-muted-foreground transition-colors hover:bg-muted hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
            )}
            disabled={state >= maxZoom}
            onClick={callback2}
            title="Zoom in"
            type="button"
          >
            <ZoomInIcon2 size={16} />
          </button>
          <button
            className={result(
              `flex items-center justify-center rounded p-1.5 text-muted-foreground transition-colors hover:bg-muted hover:text-foreground disabled:cursor-not-allowed disabled:opacity-50`,
            )}
            disabled={state <= minZoom}
            onClick={callback3}
            title="Zoom out"
            type="button"
          >
            <ZoomOutIcon2 size={16} />
          </button>
          <button
            className={result(
              `flex items-center justify-center rounded p-1.5 text-muted-foreground transition-colors hover:bg-muted hover:text-foreground`,
            )}
            onClick={callback4}
            title="Reset zoom and pan"
            type="button"
          >
            <RotateCcwIcon2 size={16} />
          </button>
        </div>
      ) : null}
      <div
        className={result(
          `flex-1 origin-center transition-transform duration-150 ease-out`,
          fullscreen
            ? `flex h-full w-full items-center justify-center`
            : `flex w-full items-center justify-center`,
        )}
        onPointerDown={callback6}
        ref={ref2}
        role="application"
        style={{
          transform: `translate(${state2.x}px, ${state2.y}px) scale(${state})`,
          transformOrigin: `center center`,
          touchAction: `none`,
          willChange: `transform`,
        }}
      >
        {children}
      </div>
    </div>
  );
};
var MermaidDiagram = ({ chart, className, config, fullscreen = false, showControls = true }) => {
  let result = yJ(),
    [error, setError] = React.useState(null),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(``),
    [state3, setState3] = React.useState(``),
    [state4, setState4] = React.useState(0),
    { mermaid } = React.useContext(MarkdownContext),
    result2 = ser(),
    errorComponent = mermaid?.errorComponent,
    { shouldRender, containerRef } = g$n({
      immediate: fullscreen,
    });
  if (
    (React.useEffect(() => {
      shouldRender &&
        (result2
          ? (async () => {
              try {
                setError(null);
                setState(true);
                let mermaid2 = result2.getMermaid(config),
                  result3 = chart
                    .split(``)
                    .reduce((total, item) => ((total << 5) - total + item.charCodeAt(0)) | 0, 0),
                  text = `mermaid-${Math.abs(result3)}-${Date.now()}-${Math.random().toString(36).substring(2, 9)}`,
                  { svg } = await mermaid2.render(text, chart);
                setState2(svg);
                setState3(svg);
              } catch (error2) {
                if (!(state3 || state2)) {
                  let value2 =
                    error2 instanceof Error ? error2.message : `Failed to render Mermaid chart`;
                  setError(value2);
                }
              } finally {
                setState(false);
              }
            })()
          : setError(
              `Mermaid plugin not available. Please add the mermaid plugin to enable diagram rendering.`,
            ));
    }, [chart, config, state4, shouldRender, result2]),
    !(shouldRender || state2 || state3))
  )
    return <div className={result(`my-4 min-h-[200px]`, className)} ref={containerRef} />;
  if (state && !state2 && !state3)
    return (
      <div className={result(`my-4 flex justify-center p-4`, className)} ref={containerRef}>
        <div className={result(`flex items-center space-x-2 text-muted-foreground`)}>
          <div className={result(`h-4 w-4 animate-spin rounded-full border-current border-b-2`)} />
          <span className={result(`text-sm`)}>{`Loading diagram...`}</span>
        </div>
      </div>
    );
  if (error && !state2 && !state3)
    return errorComponent ? (
      <div ref={containerRef}>
        {jsxRuntime.jsx(errorComponent, {
          chart,
          error,
          retry: () => setState4((arg1) => arg1 + 1),
        })}
      </div>
    ) : (
      <div className={result(`rounded-md bg-red-50 p-4`, className)} ref={containerRef}>
        <p className={result(`font-mono text-red-700 text-sm`)}>
          {`Mermaid Error: `}
          {error}
        </p>
        <details className={result(`mt-2`)}>
          <summary className={result(`cursor-pointer text-red-600 text-xs`)}>{`Show Code`}</summary>
          <pre className={result(`mt-2 overflow-x-auto rounded bg-red-100 p-2 text-red-800 text-xs`)}>
            {chart}
          </pre>
        </details>
      </div>
    );
  let value = state2 || state3;
  return (
    <div className={result(`size-full`, className)} data-streamdown="mermaid" ref={containerRef}>
      <DiagramZoom
        className={result(fullscreen ? `size-full overflow-hidden` : `overflow-hidden`, className)}
        fullscreen={fullscreen}
        maxZoom={3}
        minZoom={0.5}
        showControls={showControls}
        zoomStep={0.1}
      >
        <div
          aria-label="Mermaid chart"
          className={result(`flex justify-center`, fullscreen ? `size-full items-center` : null)}
          dangerouslySetInnerHTML={{
            __html: value,
          }}
          role="img"
        />
      </DiagramZoom>
    </div>
  );
};
var Ztr =
  /^(?:[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}|00000000-0000-0000-0000-000000000000|ffffffff-ffff-ffff-ffff-ffffffffffff)$/i;
function Qtr(arg1) {
  return typeof arg1 == `string` && Ztr.test(arg1);
}

var $tr = 16;
var enr = 5;
function tnr(arg1, arg2, value = false) {
  let ref = React.useRef(arg2);
  arg2 && (ref.current = true);
  let value2 = ref.current,
    memo = React.useMemo(() => {
      if (!value2) return [];
      let items = [],
        value4 = /\S+\s*/g,
        value5;
      for (; (value5 = value4.exec(arg1)) !== null; ) items.push(value5.index + value5[0].length);
      return items;
    }, [value2, arg1]),
    value3 = memo.length,
    ref2 = React.useRef(value2 ? 0 : value3),
    [state, setState] = React.useState(ref2.current);
  React.useEffect(() => {
    ref.current || (ref2.current = value3);
    ref2.current = Math.min(ref2.current, value3);
    let handleAction = () => {
      ref2.current = value3;
      setState(value3);
    };
    if (value || document.hidden || ref2.current >= value3) {
      handleAction();
      return;
    }
    let number = 0,
      number2 = 0,
      handleAction2 = (arg12) => {
        if (((number2 ||= arg12), arg12 - number2 >= $tr)) {
          number2 = arg12;
          let value4 = value3 - ref2.current;
          if (((ref2.current += Math.min(value4, enr)), setState(ref2.current), ref2.current >= value3))
            return;
        }
        number = requestAnimationFrame(handleAction2);
      };
    number = requestAnimationFrame(handleAction2);
    let handleAction3 = () => {
      document.hidden && (cancelAnimationFrame(number), handleAction());
    };
    document.addEventListener(`visibilitychange`, handleAction3);
    return () => {
      cancelAnimationFrame(number);
      document.removeEventListener(`visibilitychange`, handleAction3);
    };
  }, [value3, value]);
  return !value2 || ref2.current >= value3 ? arg1 : state > 0 ? arg1.slice(0, memo[state - 1]) : ``;
}

export { MermaidDiagram, Qtr, tnr };
