import { DBt, Dh, EBt, MBt, NBt, React, SBt, Zj, jBt } from "../runtime.js";

var Toaster = React.forwardRef(function (value, ref) {
  let {
      id: id2,
      invert,
      position = `bottom-right`,
      hotkey = [`altKey`, `KeyT`],
      expand,
      closeButton,
      className,
      offset,
      mobileOffset,
      theme = `light`,
      richColors,
      duration,
      style,
      visibleToasts = SBt,
      toastOptions,
      dir: dir2 = MBt(),
      gap = DBt,
      icons,
      containerAriaLabel = `Notifications`,
    } = value,
    [state, setState] = React.useState([]),
    memo = React.useMemo(
      () =>
        id2 ? state.filter((item) => item.toasterId === id2) : state.filter((item) => !item.toasterId),
      [state, id2],
    ),
    memo2 = React.useMemo(
      () =>
        Array.from(
          new Set([position].concat(memo.filter((item) => item.position).map((item) => item.position))),
        ),
      [memo, position],
    ),
    [state2, setState2] = React.useState([]),
    [expanded, setExpanded] = React.useState(false),
    [interacting, setInteracting] = React.useState(false),
    [state3, setState3] = React.useState(
      theme === `system`
        ? typeof window < `u` &&
          window.matchMedia &&
          window.matchMedia(`(prefers-color-scheme: dark)`).matches
          ? `dark`
          : `light`
        : theme,
    ),
    ref2 = React.useRef(null),
    result = hotkey.join(`+`).replace(/Key/g, ``).replace(/Digit/g, ``),
    ref3 = React.useRef(null),
    ref4 = React.useRef(false),
    callback = React.useCallback((arg1) => {
      setState(
        (arg12) => (
          arg12.find((item) => item.id === arg1.id)?.delete || Zj.dismiss(arg1.id),
          arg12.filter(({ id: id3 }) => id3 !== arg1.id)
        ),
      );
    }, []);
  React.useEffect(
    () =>
      Zj.subscribe((arg1) => {
        arg1.dismiss
          ? requestAnimationFrame(() => {
              setState((arg12) =>
                arg12.map((item) =>
                  item.id === arg1.id
                    ? {
                        ...item,
                        delete: true,
                      }
                    : item,
                ),
              );
            })
          : setTimeout(() => {
              Dh.flushSync(() => {
                setState((arg12) => {
                  let result2 = arg12.findIndex((item) => item.id === arg1.id);
                  return result2 === -1
                    ? [arg1, ...arg12]
                    : [
                        ...arg12.slice(0, result2),
                        {
                          ...arg12[result2],
                          ...arg1,
                        },
                        ...arg12.slice(result2 + 1),
                      ];
                });
              });
            });
      }),
    [state],
  );
  React.useEffect(() => {
    if (theme !== `system`) {
      setState3(theme);
      return;
    }
    if (
      (theme === `system` &&
        (window.matchMedia && window.matchMedia(`(prefers-color-scheme: dark)`).matches
          ? setState3(`dark`)
          : setState3(`light`)),
      typeof window > `u`)
    )
      return;
    let result2 = window.matchMedia(`(prefers-color-scheme: dark)`);
    try {
      result2.addEventListener(`change`, ({ matches }) => {
        setState3(matches ? `dark` : `light`);
      });
    } catch {
      result2.addListener(({ matches }) => {
        try {
          setState3(matches ? `dark` : `light`);
        } catch (error) {
          console.error(error);
        }
      });
    }
  }, [theme]);
  React.useEffect(() => {
    state.length <= 1 && setExpanded(false);
  }, [state]);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      if (hotkey.every((item) => arg1[item] || arg1.code === item)) {
        var value2;
        setExpanded(true);
        (value2 = ref2.current) == null || value2.focus();
      }
      arg1.code === `Escape` &&
        (document.activeElement === ref2.current || ref2.current?.contains(document.activeElement)) &&
        setExpanded(false);
    };
    document.addEventListener(`keydown`, handleAction);
    return () => document.removeEventListener(`keydown`, handleAction);
  }, [hotkey]);
  React.useEffect(() => {
    if (ref2.current)
      return () => {
        ref3.current &&
          (ref3.current.focus({
            preventScroll: true,
          }),
          (ref3.current = null),
          (ref4.current = false));
      };
  }, [ref2.current]);
  return React.createElement(
    `section`,
    {
      ref,
      "aria-label": `${containerAriaLabel} ${result}`,
      tabIndex: -1,
      "aria-live": `polite`,
      "aria-relevant": `additions text`,
      "aria-atomic": `false`,
      suppressHydrationWarning: true,
    },
    memo2.map((item, index) => {
      let [value2, value3] = item.split(`-`);
      return memo.length
        ? React.createElement(
            `ol`,
            {
              key: item,
              dir: dir2 === `auto` ? MBt() : dir2,
              tabIndex: -1,
              ref: ref2,
              className,
              "data-sonner-toaster": true,
              "data-sonner-theme": state3,
              "data-y-position": value2,
              "data-x-position": value3,
              style: {
                "--front-toast-height": `${state2[0]?.height || 0}px`,
                "--width": `${EBt}px`,
                "--gap": `${gap}px`,
                ...style,
                ...NBt(offset, mobileOffset),
              },
              onBlur: (event) => {
                ref4.current &&
                  !event.currentTarget.contains(event.relatedTarget) &&
                  ((ref4.current = false),
                  (ref3.current &&=
                    (ref3.current.focus({
                      preventScroll: true,
                    }),
                    null)));
              },
              onFocus: (event) => {
                (event.target instanceof HTMLElement && event.target.dataset.dismissible === `false`) ||
                  ref4.current ||
                  ((ref4.current = true), (ref3.current = event.relatedTarget));
              },
              onMouseEnter: () => setExpanded(true),
              onMouseMove: () => setExpanded(true),
              onMouseLeave: () => {
                interacting || setExpanded(false);
              },
              onDragEnd: () => setExpanded(false),
              onPointerDown: (event) => {
                (event.target instanceof HTMLElement && event.target.dataset.dismissible === `false`) ||
                  setInteracting(true);
              },
              onPointerUp: () => setInteracting(false),
            },
            memo
              .filter((item2) => (!item2.position && index === 0) || item2.position === item)
              .map((item2, index2) =>
                React.createElement(jBt, {
                  key: item2.id,
                  icons,
                  index: index2,
                  toast: item2,
                  defaultRichColors: richColors,
                  duration: toastOptions?.duration ?? duration,
                  className: toastOptions?.className,
                  descriptionClassName: toastOptions?.descriptionClassName,
                  invert,
                  visibleToasts,
                  closeButton: toastOptions?.closeButton ?? closeButton,
                  interacting,
                  position: item,
                  style: toastOptions?.style,
                  unstyled: toastOptions?.unstyled,
                  classNames: toastOptions?.classNames,
                  cancelButtonStyle: toastOptions?.cancelButtonStyle,
                  actionButtonStyle: toastOptions?.actionButtonStyle,
                  closeButtonAriaLabel: toastOptions?.closeButtonAriaLabel,
                  removeToast: callback,
                  toasts: memo.filter((item3) => item3.position == item2.position),
                  heights: state2.filter((item3) => item3.position == item2.position),
                  setHeights: setState2,
                  expandByDefault: expand,
                  gap,
                  expanded,
                  swipeDirections: value.swipeDirections,
                }),
              ),
          )
        : null;
    }),
  );
});

export { Toaster };
