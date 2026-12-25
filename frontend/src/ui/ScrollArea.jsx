import { $g, B_, Ch, Dh, Gh, React, Wh, mg, mh, ph, ug, vh, z_ } from "../runtime.js";

var ScrollRootContext = React.createContext(void 0);
function uI() {
  let context = React.useContext(ScrollRootContext);
  if (context === void 0) throw Error(mh(53));
  return context;
}

function dI(arg1, arg2, arg3) {
  if (!arg1) return 0;
  let result = getComputedStyle(arg1),
    text = `${arg2}${arg3 === `x` ? `Inline` : `Block`}`,
    result2 = parseFloat(result[`${text}Start`]);
  return arg3 === `x` && arg2 === `margin` ? result2 * 2 : result2 + parseFloat(result[`${text}End`]);
}

var fI = `base-ui-disable-scrollbar`;
var ScrollStyles = {
  className: fI,
  getElement(arg1) {
    return (
      <style
        nonce={arg1}
        href={fI}
        precedence="base-ui:low"
      >{`.${fI}{scrollbar-width:none}.${fI}::-webkit-scrollbar{display:none}`}</style>
    );
  },
};
var Vsn = `data-has-overflow-x`;
var Hsn = `data-has-overflow-y`;
var Usn = `data-overflow-x-start`;
var Wsn = `data-overflow-x-end`;
var Gsn = `data-overflow-y-start`;
var Ksn = `data-overflow-y-end`;
var mI = (arg1) => (arg12) =>
  arg12
    ? {
        [arg1]: ``,
      }
    : null;
var hI = {
  hasOverflowX: mI(Vsn),
  hasOverflowY: mI(Hsn),
  overflowXStart: mI(Usn),
  overflowXEnd: mI(Wsn),
  overflowYStart: mI(Gsn),
  overflowYEnd: mI(Ksn),
  cornerHidden: () => null,
};
var qsn = React.createContext(void 0);
var Jsn = {
  disableStyleElements: false,
};
function Ysn() {
  return React.useContext(qsn) ?? Jsn;
}

var Xsn = `--scroll-area-corner-height`;
var Zsn = `--scroll-area-corner-width`;
var Qsn = `data-orientation`;
var $sn = {
  x: 0,
  y: 0,
};
var ecn = {
  width: 0,
  height: 0,
};
var tcn = {
  xStart: false,
  xEnd: false,
  yStart: false,
  yEnd: false,
};
var ncn = {
  x: true,
  y: true,
  corner: true,
};
var ScrollRoot = React.forwardRef(function (value, ref) {
  let { render, className, overflowEdgeThreshold, style, ...rest } = value,
    { xStart, xEnd, yStart, yEnd } = rcn(overflowEdgeThreshold),
    result = z_(),
    result2 = vh(),
    result3 = vh(),
    { nonce, disableStyleElements } = Ysn(),
    [hovering, setHovering] = React.useState(false),
    [scrollingX, setScrollingX] = React.useState(false),
    [scrollingY, setScrollingY] = React.useState(false),
    [touchModality, setTouchModality] = React.useState(false),
    [hasMeasuredScrollbar, setHasMeasuredScrollbar] = React.useState(false),
    [cornerSize, setCornerSize] = React.useState(ecn),
    [thumbSize, setThumbSize] = React.useState(ecn),
    [overflowEdges, setOverflowEdges] = React.useState(tcn),
    [hiddenState, setHiddenState] = React.useState(ncn),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    ref4 = React.useRef(null),
    ref5 = React.useRef(null),
    ref6 = React.useRef(null),
    ref7 = React.useRef(null),
    ref8 = React.useRef(null),
    ref9 = React.useRef(null),
    ref10 = React.useRef(0),
    ref11 = React.useRef(0),
    ref12 = React.useRef(0),
    ref13 = React.useRef(0),
    ref14 = React.useRef(`vertical`),
    ref15 = React.useRef($sn),
    ref16 = React.useRef(null);
  function handleAction(arg1) {
    let value2 = arg1 ? setScrollingY : setScrollingX,
      value3 = arg1 ? result2 : result3;
    value2(true);
    value3.start(500, () => {
      value2(false);
    });
  }
  let result4 = mg((arg1) => {
      let value2 = arg1.x - ref15.current.x,
        value3 = arg1.y - ref15.current.y;
      ref15.current = arg1;
      value3 !== 0 && handleAction(true);
      value2 !== 0 && handleAction(false);
    }),
    result5 = mg(() => {
      let value2 = ref3.current;
      value2 &&
        ref16.current === null &&
        ((ref16.current = value2.style.scrollSnapType), (value2.style.scrollSnapType = `none`));
    }),
    result6 = mg((arg1) => {
      if (
        arg1.button !== 0 ||
        (ref9.current !== null &&
          (ref14.current === `vertical` ? ref6.current : ref7.current)?.hasPointerCapture(ref9.current))
      )
        return;
      ref9.current = arg1.pointerId;
      ref10.current = arg1.clientY;
      ref11.current = arg1.clientX;
      ref14.current = arg1.currentTarget.getAttribute(Qsn);
      let value2 = ref3.current;
      value2 && ((ref12.current = value2.scrollTop), (ref13.current = value2.scrollLeft), result5());
      (ref14.current === `vertical` ? ref6.current : ref7.current)?.setPointerCapture(arg1.pointerId);
    }),
    result7 = mg((arg1) => {
      if (arg1.pointerId !== ref9.current) return;
      ref9.current = null;
      (ref14.current === `vertical` ? setScrollingY : setScrollingX)(false);
      ref16.current !== null &&
        (ref3.current && (ref3.current.style.scrollSnapType = ref16.current), (ref16.current = null));
      let value2 = ref14.current === `vertical` ? ref6.current : ref7.current;
      value2?.hasPointerCapture(arg1.pointerId) && value2.releasePointerCapture(arg1.pointerId);
    }),
    result8 = mg((arg1) => {
      if (arg1.pointerId !== ref9.current) return;
      if (arg1.buttons % 2 == 0) {
        result7(arg1);
        return;
      }
      let value2 = ref3.current;
      if (!value2) return;
      let value3 = ref14.current === `vertical`,
        value4 = value3 ? ref6.current : ref7.current,
        value5 = value3 ? ref4.current : ref5.current;
      if (!value4 || !value5) return;
      let value6 = value3 ? `y` : `x`,
        result10 = dI(value5, `padding`, value6),
        result11 = dI(value4, `margin`, value6),
        value7 = value3 ? value4.offsetHeight : value4.offsetWidth,
        value8 = (value3 ? value5.offsetHeight : value5.offsetWidth) - value7 - result10 - result11,
        value9 = value3 ? arg1.clientY - ref10.current : arg1.clientX - ref11.current,
        value10 = value8 <= 0 ? 0 : value9 / value8,
        value11 = value3 ? value2.scrollHeight : value2.scrollWidth,
        value12 = value3 ? value2.clientHeight : value2.clientWidth,
        value13 = (value3 ? ref12.current : ref13.current) + value10 * (value11 - value12);
      value3 ? (value2.scrollTop = value13) : (value2.scrollLeft = value13);
      arg1.preventDefault();
      handleAction(value3);
    });
  function handleAction2(arg1) {
    setTouchModality(arg1.pointerType === `touch`);
  }
  function handleAction3(arg1) {
    if ((handleAction2(arg1), arg1.pointerType !== `touch`)) {
      let result10 = Wh(ref2.current, arg1.target);
      setHovering(result10);
    }
  }
  let memo = React.useMemo(
      () => ({
        scrolling: scrollingX || scrollingY,
        hasOverflowX: !hiddenState.x,
        hasOverflowY: !hiddenState.y,
        overflowXStart: overflowEdges.xStart,
        overflowXEnd: overflowEdges.xEnd,
        overflowYStart: overflowEdges.yStart,
        overflowYEnd: overflowEdges.yEnd,
        cornerHidden: hiddenState.corner,
      }),
      [scrollingX, scrollingY, hiddenState.x, hiddenState.y, hiddenState.corner, overflowEdges],
    ),
    options = {
      role: `presentation`,
      onPointerEnter: handleAction3,
      onPointerMove: handleAction3,
      onPointerDown: handleAction2,
      onPointerLeave() {
        setHovering(false);
      },
      style: {
        position: `relative`,
        [Xsn]: `${cornerSize.height}px`,
        [Zsn]: `${cornerSize.width}px`,
      },
    },
    result9 = $g(`div`, value, {
      state: memo,
      ref: [ref, ref2],
      props: [options, rest],
      stateAttributesMapping: hI,
    }),
    memo2 = React.useMemo(
      () => ({
        handlePointerDown: result6,
        handlePointerMove: result8,
        handlePointerUp: result7,
        handleScroll: result4,
        disableViewportSnap: result5,
        cornerSize,
        setCornerSize,
        thumbSize,
        setThumbSize,
        hasMeasuredScrollbar,
        setHasMeasuredScrollbar,
        touchModality,
        cornerRef: ref8,
        scrollingX,
        scrollingY,
        hovering,
        setHovering,
        viewportRef: ref3,
        scrollbarYRef: ref4,
        scrollbarXRef: ref5,
        thumbYRef: ref6,
        thumbXRef: ref7,
        rootId: result,
        hiddenState,
        setHiddenState,
        overflowEdges,
        setOverflowEdges,
        viewportState: memo,
        overflowEdgeThreshold: {
          xStart,
          xEnd,
          yStart,
          yEnd,
        },
      }),
      [
        result6,
        result8,
        result7,
        result4,
        result5,
        cornerSize,
        thumbSize,
        hasMeasuredScrollbar,
        touchModality,
        scrollingX,
        scrollingY,
        hovering,
        result,
        hiddenState,
        overflowEdges,
        memo,
        xStart,
        xEnd,
        yStart,
        yEnd,
      ],
    );
  return (
    <ScrollRootContext.Provider value={memo2}>
      {!disableStyleElements && ScrollStyles.getElement(nonce)}
      {result9}
    </ScrollRootContext.Provider>
  );
});
function rcn(arg1) {
  let value =
    typeof arg1 == `number`
      ? {
          xStart: arg1,
          xEnd: arg1,
          yStart: arg1,
          yEnd: arg1,
        }
      : arg1;
  return {
    xStart: Math.max(0, value?.xStart || 0),
    xEnd: Math.max(0, value?.xEnd || 0),
    yStart: Math.max(0, value?.yStart || 0),
    yEnd: Math.max(0, value?.yEnd || 0),
  };
}

function _I(arg1, value = -(2 ** 53 - 1), value2 = 2 ** 53 - 1) {
  return Math.max(value, Math.min(arg1, value2));
}

var ScrollViewportContext = React.createContext(void 0);
function acn() {
  let context = React.useContext(ScrollViewportContext);
  if (context === void 0) throw Error(mh(55));
  return context;
}

function ocn(arg1, arg2) {
  return Math.max(0, arg1 - arg2);
}

function vI(arg1, arg2) {
  if (arg2 <= 0) return 0;
  let result = _I(arg1, 0, arg2),
    value = result,
    value2 = arg2 - result,
    value3 = value <= 1,
    value4 = value2 <= 1;
  return value3 && value4 ? (value <= value2 ? 0 : arg2) : value3 ? 0 : value4 ? arg2 : result;
}

var scn = `--scroll-area-overflow-x-start`;
var ccn = `--scroll-area-overflow-x-end`;
var lcn = `--scroll-area-overflow-y-start`;
var ucn = `--scroll-area-overflow-y-end`;
var dcn = `--scroll-area-thumb-height`;
var fcn = `--scroll-area-thumb-width`;
var pcn = [scn, ccn, lcn, ucn];
var mcn = false;
function hcn() {
  mcn ||
    Ch ||
    (typeof CSS < `u` &&
      `registerProperty` in CSS &&
      pcn.forEach((item) => {
        try {
          CSS.registerProperty({
            name: item,
            syntax: `<length>`,
            inherits: false,
            initialValue: `0px`,
          });
        } catch {}
      }),
    (mcn = true));
}

var ScrollViewport = React.forwardRef(function (value, ref) {
  let { render, className, style, ...rest } = value,
    {
      viewportRef,
      scrollbarYRef,
      scrollbarXRef,
      thumbYRef,
      thumbXRef,
      cornerRef,
      cornerSize,
      setCornerSize,
      setThumbSize,
      rootId,
      setHiddenState,
      hiddenState,
      setHasMeasuredScrollbar,
      handleScroll,
      touchModality,
      setHovering,
      setOverflowEdges,
      overflowEdgeThreshold,
      viewportState,
    } = uI(),
    result = B_(),
    ref2 = React.useRef(true),
    ref3 = React.useRef([NaN, NaN, NaN, NaN]),
    result2 = vh(),
    result3 = vh(),
    result4 = mg(() => {
      let value2 = viewportRef.current,
        value3 = scrollbarYRef.current,
        value4 = scrollbarXRef.current,
        value5 = thumbYRef.current,
        value6 = thumbXRef.current,
        value7 = cornerRef.current;
      if (!value2) return;
      let scrollHeight = value2.scrollHeight,
        scrollWidth = value2.scrollWidth,
        clientHeight = value2.clientHeight,
        clientWidth = value2.clientWidth,
        scrollTop = value2.scrollTop,
        scrollLeft = value2.scrollLeft,
        value8 = ref3.current,
        result6 = Number.isNaN(value8[0]);
      if (
        ((value8[0] = clientHeight),
        (value8[1] = scrollHeight),
        (value8[2] = clientWidth),
        (value8[3] = scrollWidth),
        result6 && setHasMeasuredScrollbar(true),
        scrollHeight === 0 || scrollWidth === 0)
      )
        return;
      let result7 = gcn(value2),
        y = result7.y,
        x = result7.x,
        value9 = clientWidth / scrollWidth,
        value10 = clientHeight / scrollHeight,
        result8 = Math.max(0, scrollWidth - clientWidth),
        result9 = Math.max(0, scrollHeight - clientHeight),
        number = 0,
        number2 = 0;
      x ||
        ((number = vI(result === `rtl` ? -scrollLeft : scrollLeft, result8)),
        (number2 = result8 - number));
      let value11 = y ? 0 : vI(scrollTop, result9),
        value12 = y ? 0 : result9 - value11,
        value13 = x ? 0 : clientWidth,
        value14 = y ? 0 : clientHeight,
        number3 = 0,
        number4 = 0;
      !x && !y && ((number3 = value3?.offsetWidth || 0), (number4 = value4?.offsetHeight || 0));
      let value15 = cornerSize.width === 0 && cornerSize.height === 0,
        value16 = value15 ? number3 : 0,
        value17 = value15 ? number4 : 0,
        result10 = dI(value4, `padding`, `x`),
        result11 = dI(value3, `padding`, `y`),
        result12 = dI(value6, `margin`, `x`),
        result13 = dI(value5, `margin`, `y`),
        value18 = value13 - result10 - result12,
        value19 = value14 - result11 - result13,
        value20 = value4 ? Math.min(value4.offsetWidth - value16, value18) : value18,
        value21 = value3 ? Math.min(value3.offsetHeight - value17, value19) : value19,
        result14 = Math.max(16, value20 * value9),
        result15 = Math.max(16, value21 * value10);
      if (
        (setThumbSize((arg1) =>
          bI(arg1, {
            width: result14,
            height: result15,
          }),
        ),
        value3 && value5)
      ) {
        let result16 = _cn(
          value5,
          dcn,
          scrollTop,
          result9,
          scrollHeight,
          result15,
          value3.offsetHeight - result15 - result11 - result13,
        );
        value5.style.transform = `translate3d(0,${result16}px,0)`;
      }
      if (value4 && value6) {
        let value22 = value4.offsetWidth - result14 - result10 - result12,
          result16 = _cn(
            value6,
            fcn,
            result === `rtl` ? -scrollLeft : scrollLeft,
            result8,
            scrollWidth,
            result14,
            value22,
          );
        value6.style.transform = `translate3d(${result === `rtl` ? -result16 : result16}px,0,0)`;
      }
      let items = [number, number2, value11, value12];
      pcn.forEach((item, index) => {
        value2.style.setProperty(item, `${items[index]}px`);
      });
      value7 &&
        setCornerSize((arg1) =>
          bI(arg1, {
            width: number3,
            height: number4,
          }),
        );
      setHiddenState((arg1) => bI(arg1, result7));
      let options2 = {
        xStart: !x && number > overflowEdgeThreshold.xStart,
        xEnd: !x && number2 > overflowEdgeThreshold.xEnd,
        yStart: !y && value11 > overflowEdgeThreshold.yStart,
        yEnd: !y && value12 > overflowEdgeThreshold.yEnd,
      };
      setOverflowEdges((arg1) => bI(arg1, options2));
    });
  ph(() => {
    hcn();
  }, []);
  ph(() => {
    queueMicrotask(result4);
  }, [
    result4,
    hiddenState,
    result,
    overflowEdgeThreshold.xStart,
    overflowEdgeThreshold.xEnd,
    overflowEdgeThreshold.yStart,
    overflowEdgeThreshold.yEnd,
  ]);
  ph(() => {
    viewportRef.current?.matches(`:hover`) && setHovering(true);
  }, [viewportRef, setHovering]);
  ph(() => {
    let value2 = viewportRef.current;
    if (typeof ResizeObserver > `u` || !value2) return;
    let value3 = false,
      value4 = new ResizeObserver(() => {
        if (!value3) {
          value3 = true;
          let value5 = ref3.current;
          if (
            value5[0] === value2.clientHeight &&
            value5[1] === value2.scrollHeight &&
            value5[2] === value2.clientWidth &&
            value5[3] === value2.scrollWidth
          )
            return;
        }
        result4();
      });
    value4.observe(value2);
    result3.start(0, () => {
      let animations = value2.getAnimations({
        subtree: true,
      });
      animations.length !== 0 &&
        Promise.allSettled(animations.map((item) => item.finished))
          .then(result4)
          .catch(() => {});
    });
    return () => {
      value4.disconnect();
      result3.clear();
    };
  }, [result4, viewportRef, result3]);
  function handleAction() {
    ref2.current = false;
  }
  let options = {
      role: `presentation`,
      ...(rootId && {
        "data-id": `${rootId}-viewport`,
      }),
      tabIndex: hiddenState.x && hiddenState.y ? -1 : 0,
      className: ScrollStyles.className,
      style: {
        overflow: `scroll`,
      },
      onScroll() {
        viewportRef.current &&
          (result4(),
          (touchModality || !ref2.current) &&
            handleScroll({
              x: viewportRef.current.scrollLeft,
              y: viewportRef.current.scrollTop,
            }),
          result2.start(100, () => {
            ref2.current = true;
          }));
      },
      onWheel: handleAction,
      onPointerMove: handleAction,
      onPointerEnter: handleAction,
      onKeyDown: handleAction,
    },
    result5 = $g(`div`, value, {
      ref: [ref, viewportRef],
      state: viewportState,
      props: [options, rest],
      stateAttributesMapping: hI,
    }),
    memo = React.useMemo(
      () => ({
        computeThumbPosition: result4,
      }),
      [result4],
    );
  return <ScrollViewportContext.Provider value={memo}>{result5}</ScrollViewportContext.Provider>;
});
function gcn(arg1) {
  let value = arg1.clientHeight >= arg1.scrollHeight,
    value2 = arg1.clientWidth >= arg1.scrollWidth;
  return {
    y: value,
    x: value2,
    corner: value || value2,
  };
}

function bI(arg1, arg2) {
  for (let value in arg2) if (arg1[value] !== arg2[value]) return arg2;
  return arg1;
}

function _cn(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  let result = _I(arg3, 0, arg4),
    value = arg3 - result,
    result2 = Math.max(16, (arg6 * arg5) / (arg5 + Math.abs(value)));
  arg1.style.setProperty(arg2, value ? `${result2}px` : ``);
  return (arg4 ? (result / arg4) * arg7 : 0) + (value > 0 ? arg6 - result2 : 0);
}

var ScrollbarContext = React.createContext(void 0);
function ycn() {
  let context = React.useContext(ScrollbarContext);
  if (context === void 0) throw Error(mh(54));
  return context;
}

var Scrollbar = React.forwardRef(function (value, ref) {
  let { render, className, orientation = `vertical`, keepMounted = false, style, ...rest } = value,
    {
      hovering,
      scrollingX,
      scrollingY,
      hiddenState,
      scrollbarYRef,
      scrollbarXRef,
      viewportRef,
      thumbYRef,
      thumbXRef,
      handlePointerDown,
      handlePointerUp,
      handleScroll,
      disableViewportSnap,
      rootId,
      thumbSize,
      hasMeasuredScrollbar,
      viewportState,
    } = uI(),
    value2 = orientation === `vertical`,
    options = {
      ...viewportState,
      hovering,
      scrolling: value2 ? scrollingY : scrollingX,
      orientation,
    },
    result = B_(),
    value3 = !hasMeasuredScrollbar && !keepMounted,
    value4 = value2 ? hiddenState.y : hiddenState.x,
    value5 = keepMounted || !value4;
  React.useEffect(() => {
    if (!value5) return;
    let value6 = viewportRef.current,
      value7 = value2 ? scrollbarYRef.current : scrollbarXRef.current;
    if (!value7) return;
    function handleAction(arg1) {
      if (!value6 || arg1.ctrlKey) return;
      let value8 = !value2,
        value9 = value8 ? `scrollLeft` : `scrollTop`,
        value10 = value8 ? arg1.deltaX : arg1.deltaY;
      if (value10 === 0) return;
      let value11 = value8
          ? value6.scrollWidth - value6.clientWidth
          : value6.scrollHeight - value6.clientHeight,
        value12 = value8 && result === `rtl` ? -value11 : 0,
        value13 = value8 && result === `rtl` ? 0 : value11,
        value14 = value6[value9];
      (value14 <= value12 && value10 < 0) ||
        (value14 >= value13 && value10 > 0) ||
        (arg1.preventDefault(),
        (value6[value9] = Math.min(value13, Math.max(value12, value14 + value10))),
        handleScroll({
          x: value6.scrollLeft,
          y: value6.scrollTop,
        }));
    }
    return ug(value7, `wheel`, handleAction, {
      passive: false,
    });
  }, [result, handleScroll, value2, scrollbarXRef, scrollbarYRef, value5, viewportRef]);
  let options2 = {
      ...(rootId && {
        "data-id": `${rootId}-scrollbar`,
      }),
      "aria-hidden": true,
      onPointerDown(arg1) {
        if (arg1.button !== 0) return;
        let result3 = Gh(arg1.nativeEvent),
          value6 = value2 ? thumbYRef.current : thumbXRef.current;
        if (value6 && Wh(value6, result3)) return;
        let value7 = viewportRef.current;
        if (!value7) return;
        let value8 = value2 ? scrollbarYRef.current : scrollbarXRef.current;
        if (!value6 || !value8) return;
        let value9 = value2 ? `y` : `x`,
          result4 = dI(value6, `margin`, value9),
          result5 = dI(value8, `padding`, value9),
          value10 = value2 ? value6.offsetHeight : value6.offsetWidth,
          boundingClientRect = value8.getBoundingClientRect(),
          value11 = value2
            ? arg1.clientY - boundingClientRect.top - value10 / 2 - result5 + result4 / 2
            : arg1.clientX - boundingClientRect.left - value10 / 2 - result5 + result4 / 2,
          value12 = value2 ? value7.scrollHeight : value7.scrollWidth,
          value13 = value2 ? value7.clientHeight : value7.clientWidth,
          value14 = (value2 ? value8.offsetHeight : value8.offsetWidth) - value10 - result5 - result4;
        if (value14 <= 0) return;
        let value15 = value11 / value14,
          value16 = value12 - value13;
        disableViewportSnap();
        value2
          ? (value7.scrollTop = value15 * value16)
          : (value7.scrollLeft = result === `rtl` ? -(1 - value15) * value16 : value15 * value16);
        handleScroll({
          x: value7.scrollLeft,
          y: value7.scrollTop,
        });
        handlePointerDown(arg1);
      },
      onMouseDown(arg1) {
        arg1.preventDefault();
      },
      onPointerUp: handlePointerUp,
      onPointerCancel: handlePointerUp,
      style: {
        position: `absolute`,
        touchAction: `none`,
        WebkitUserSelect: `none`,
        userSelect: `none`,
        visibility: value3 ? `hidden` : void 0,
        ...(value2
          ? {
              top: 0,
              bottom: `var(${Xsn})`,
              insetInlineEnd: 0,
              [dcn]: `${thumbSize.height}px`,
            }
          : {
              insetInlineStart: 0,
              insetInlineEnd: `var(${Zsn})`,
              bottom: 0,
              [fcn]: `${thumbSize.width}px`,
            }),
      },
    },
    result2 = $g(`div`, value, {
      ref: [ref, value2 ? scrollbarYRef : scrollbarXRef],
      state: options,
      props: [options2, rest],
      stateAttributesMapping: hI,
    });
  return value5 ? (
    <ScrollbarContext.Provider value={orientation}>{result2}</ScrollbarContext.Provider>
  ) : null;
});
var ScrollContent = React.forwardRef(function (value, ref) {
  let { render, className, style, ...rest } = value,
    { computeThumbPosition } = acn(),
    { hasMeasuredScrollbar, viewportState } = uI(),
    ref2 = React.useRef(null),
    ref3 = React.useRef(hasMeasuredScrollbar);
  ph(() => {
    if (typeof ResizeObserver > `u`) return;
    let value2 = false,
      value3 = new ResizeObserver(() => {
        (!value2 && ((value2 = true), !ref3.current)) || computeThumbPosition();
      });
    ref2.current && value3.observe(ref2.current);
    return () => {
      value3.disconnect();
    };
  }, [computeThumbPosition]);
  return $g(`div`, value, {
    ref: [ref, ref2],
    state: viewportState,
    stateAttributesMapping: hI,
    props: [
      {
        role: `presentation`,
        style: {
          minWidth: `fit-content`,
        },
      },
      rest,
    ],
  });
});
var ScrollThumb = React.forwardRef(function (value, ref) {
  let { render, className, style, ...rest } = value,
    {
      thumbYRef,
      thumbXRef,
      handlePointerDown,
      handlePointerMove,
      handlePointerUp,
      scrollingX,
      scrollingY,
      hasMeasuredScrollbar,
    } = uI(),
    result = ycn(),
    value2 = result === `vertical`;
  return $g(`div`, value, {
    ref: [ref, value2 ? thumbYRef : thumbXRef],
    state: {
      scrolling: value2 ? scrollingY : scrollingX,
      orientation: result,
    },
    props: [
      {
        onPointerDown: handlePointerDown,
        onPointerMove: handlePointerMove,
        onPointerUp: handlePointerUp,
        onPointerCancel: handlePointerUp,
        style: {
          visibility: hasMeasuredScrollbar ? void 0 : `hidden`,
          ...(value2
            ? {
                height: `var(--scroll-area-thumb-height)`,
              }
            : {
                width: `var(--scroll-area-thumb-width)`,
              }),
        },
      },
      rest,
    ],
  });
});
var ScrollCorner = React.forwardRef(function (value, ref) {
  let { render, className, style, ...rest } = value,
    { cornerRef, cornerSize, hiddenState } = uI(),
    result = $g(`div`, value, {
      ref: [ref, cornerRef],
      props: [
        {
          "aria-hidden": true,
          style: {
            position: `absolute`,
            bottom: 0,
            insetInlineEnd: 0,
            width: cornerSize.width,
            height: cornerSize.height,
          },
        },
        rest,
      ],
    });
  return hiddenState.corner ? null : result;
});
var Scn = Object.defineProperty;
var Ccn = Object.defineProperties;
var wcn = Object.getOwnPropertyDescriptors;
var Tcn = Object.getOwnPropertySymbols;
var Ecn = Object.prototype.hasOwnProperty;
var Dcn = Object.prototype.propertyIsEnumerable;
var Ocn = (arg1, arg2, arg3) =>
  arg2 in arg1
    ? Scn(arg1, arg2, {
        enumerable: true,
        configurable: true,
        writable: true,
        value: arg3,
      })
    : (arg1[arg2] = arg3);
var CI = (arg1, arg2) => {
  for (var value in (arg2 ||= {})) Ecn.call(arg2, value) && Ocn(arg1, value, arg2[value]);
  if (Tcn) for (var value of Tcn(arg2)) Dcn.call(arg2, value) && Ocn(arg1, value, arg2[value]);
  return arg1;
};
var wI = (arg1, arg2) => Ccn(arg1, wcn(arg2));
var TI = (arg1, arg2, arg3) =>
  new Promise((arg12, arg22) => {
    var handleAction = (arg13) => {
        try {
          handleAction3(arg3.next(arg13));
        } catch (error) {
          arg22(error);
        }
      },
      handleAction2 = (arg13) => {
        try {
          handleAction3(arg3.throw(arg13));
        } catch (error) {
          arg22(error);
        }
      },
      handleAction3 = (arg13) =>
        arg13.done ? arg12(arg13.value) : Promise.resolve(arg13.value).then(handleAction, handleAction2);
    handleAction3((arg3 = arg3.apply(arg1, arg2)).next());
  });
function kcn(arg1, arg2) {
  return typeof arg1 == `function` ? arg1(arg2) : arg1;
}

function EI(arg1, arg2) {
  return (arg12) => {
    arg2.setState((arg13) =>
      wI(CI({}, arg13), {
        [arg1]: kcn(arg12, arg13[arg1]),
      }),
    );
  };
}

var Acn = (arg1, value = 100, value2 = 1e3) =>
  new Promise((arg12) => {
    let value3,
      result = setInterval(() => {
        arg1() && (arg12(), clearInterval(result), clearTimeout(value3));
      }, value);
    value3 = setTimeout(() => {
      clearInterval(result);
      arg12();
    }, value2);
  });
var jcn = `Headless Tree: `;
var Mcn = (arg1) => Error(jcn + arg1);
var Ncn = (arg1) => console.warn(jcn + arg1);
var Pcn = {
  key: `tree`,
  getInitialState: (arg1) =>
    CI(
      {
        expandedItems: [],
        focusedItem: null,
      },
      arg1,
    ),
  getDefaultConfig: (arg1, arg2) =>
    CI(
      {
        setExpandedItems: EI(`expandedItems`, arg2),
        setFocusedItem: EI(`focusedItem`, arg2),
      },
      arg1,
    ),
  stateHandlerNames: {
    expandedItems: `setExpandedItems`,
    focusedItem: `setFocusedItem`,
  },
  treeInstance: {
    getItemsMeta: ({ tree }) => {
      let { rootItemId } = tree.getConfig(),
        { expandedItems } = tree.getState(),
        items = [],
        value = new Set(expandedItems),
        handleAction = (arg1, arg2, arg3, arg4, arg5) => {
          if (arg2.includes(arg1)) Ncn(`Circular reference for ${arg2.join(`.`)}`);
          else if (
            (items.push({
              itemId: arg1,
              level: arg3,
              index: items.length,
              parentId: arg2.at(-1),
              setSize: arg4,
              posInSet: arg5,
            }),
            value.has(arg1))
          ) {
            let value2 = tree.retrieveChildrenIds(arg1) ?? [],
              number2 = 0;
            for (let value3 of value2)
              handleAction(value3, arg2.concat(arg1), arg3 + 1, value2.length, number2++);
          }
        },
        result = tree.retrieveChildrenIds(rootItemId),
        number = 0;
      for (let value2 of result) handleAction(value2, [rootItemId], 0, result.length, number++);
      return items;
    },
    getFocusedItem: ({ tree }) => {
      let focusedItem = tree.getState().focusedItem;
      return (focusedItem === null ? null : tree.getItemInstance(focusedItem)) ?? tree.getItems()[0];
    },
    getRootItem: ({ tree }) => {
      let { rootItemId } = tree.getConfig();
      return tree.getItemInstance(rootItemId);
    },
    focusNextItem: ({ tree }) => {
      var value;
      let itemMeta = tree.getFocusedItem().getItemMeta();
      if (!itemMeta) return;
      let result = Math.min(itemMeta.index + 1, tree.getItems().length - 1);
      (value = tree.getItems()[result]) == null || value.setFocused();
    },
    focusPreviousItem: ({ tree }) => {
      var value;
      let itemMeta = tree.getFocusedItem().getItemMeta();
      if (!itemMeta) return;
      let result = Math.max(itemMeta.index - 1, 0);
      (value = tree.getItems()[result]) == null || value.setFocused();
    },
    updateDomFocus: ({ tree }) => {
      setTimeout(() =>
        TI(null, null, function* () {
          var value, value2, value3, value4;
          let focusedItem = tree.getFocusedItem();
          (value2 = (value = tree.getConfig()).scrollToItem) == null || value2.call(value, focusedItem);
          yield Acn(() => focusedItem.getElement() !== null, 20, 500);
          let element = focusedItem.getElement();
          element
            ? element.focus()
            : ((value3 = tree.getItems()[0]) == null || value3.setFocused(),
              (value4 = tree.getItems()[0]?.getElement()) == null || value4.focus());
        }),
      );
    },
    getContainerProps: ({ prev, tree }, arg2) =>
      wI(CI({}, prev?.()), {
        role: `tree`,
        "aria-label": arg2 ?? ``,
        ref: tree.registerElement,
      }),
    isSearchOpen: () => false,
  },
  itemInstance: {
    scrollTo: (arg1, arg2) =>
      TI(null, [arg1, arg2], function* ({ tree, item }, arg22) {
        var value, value2, value3;
        (value2 = (value = tree.getConfig()).scrollToItem) == null || value2.call(value, item);
        yield Acn(() => item.getElement() !== null, 20);
        (value3 = item.getElement()) == null || value3.scrollIntoView(arg22);
      }),
    getId: ({ itemId }) => itemId,
    getKey: ({ itemId }) => itemId,
    getProps: ({ item, prev }) => {
      let itemMeta = item.getItemMeta();
      return wI(CI({}, prev?.()), {
        ref: item.registerElement,
        role: `treeitem`,
        "aria-setsize": itemMeta.setSize,
        "aria-posinset": itemMeta.posInSet + 1,
        "aria-selected": `false`,
        "aria-label": item.getItemName(),
        "aria-level": itemMeta.level + 1,
        "aria-expanded": item.isFolder() ? item.isExpanded() : void 0,
        tabIndex: item.isFocused() ? 0 : -1,
        onClick: (event) => {
          item.setFocused();
          item.primaryAction();
          event.ctrlKey ||
            event.shiftKey ||
            event.metaKey ||
            (item.isFolder() && (item.isExpanded() ? item.collapse() : item.expand()));
        },
      });
    },
    expand: ({ tree, item, itemId }) => {
      item.isFolder() &&
        (tree.getState().loadingItemChildrens?.includes(itemId) ||
          (tree.applySubStateUpdate(`expandedItems`, (arg1) => [...arg1, itemId]), tree.rebuildTree()));
    },
    collapse: ({ tree, item, itemId }) => {
      item.isFolder() &&
        (tree.applySubStateUpdate(`expandedItems`, (arg1) => arg1.filter((item2) => item2 !== itemId)),
        tree.rebuildTree());
    },
    getItemData: ({ tree, itemId }) => tree.retrieveItemData(itemId),
    equals: ({ item }, arg2) => item.getId() === arg2?.getId(),
    isExpanded: ({ tree, itemId }) => tree.getState().expandedItems.includes(itemId),
    isDescendentOf: ({ item }, arg2) => {
      let parent = item.getParent();
      return !!(parent?.getId() === arg2 || parent?.isDescendentOf(arg2));
    },
    isFocused: ({ tree, item, itemId }) =>
      tree.getState().focusedItem === itemId ||
      (tree.getState().focusedItem === null && item.getItemMeta().index === 0),
    isFolder: ({ tree, item, itemId }) =>
      itemId === tree.getConfig().rootItemId || tree.getConfig().isItemFolder(item),
    getItemName: ({ tree, item }) => tree.getConfig().getItemName(item),
    setFocused: ({ tree, itemId }) => {
      tree.applySubStateUpdate(`focusedItem`, itemId);
    },
    primaryAction: ({ tree, item }) => {
      var value;
      return (value = tree.getConfig()).onPrimaryAction?.call(value, item);
    },
    getParent: ({ tree, item }) =>
      item.getItemMeta().parentId ? tree.getItemInstance(item.getItemMeta().parentId) : void 0,
    getIndexInParent: ({ item }) => item.getItemMeta().posInSet,
    getChildren: ({ tree, itemId }) =>
      tree.retrieveChildrenIds(itemId).map((item) => tree.getItemInstance(item)),
    getTree: ({ tree }) => tree,
    getItemAbove: ({ tree, item }) => tree.getItems()[item.getItemMeta().index - 1],
    getItemBelow: ({ tree, item }) => tree.getItems()[item.getItemMeta().index + 1],
  },
  hotkeys: {
    focusNextItem: {
      hotkey: `ArrowDown`,
      canRepeat: true,
      preventDefault: true,
      isEnabled: (arg1) => !(arg1.isSearchOpen?.call(arg1) ?? false) && !arg1.getState().dnd,
      handler: (arg1, arg2) => {
        arg2.focusNextItem();
        arg2.updateDomFocus();
      },
    },
    focusPreviousItem: {
      hotkey: `ArrowUp`,
      canRepeat: true,
      preventDefault: true,
      isEnabled: (arg1) => !(arg1.isSearchOpen?.call(arg1) ?? false) && !arg1.getState().dnd,
      handler: (arg1, arg2) => {
        arg2.focusPreviousItem();
        arg2.updateDomFocus();
      },
    },
    expandOrDown: {
      hotkey: `ArrowRight`,
      canRepeat: true,
      handler: (arg1, arg2) => {
        let focusedItem = arg2.getFocusedItem();
        focusedItem.isExpanded() || !focusedItem.isFolder()
          ? (arg2.focusNextItem(), arg2.updateDomFocus())
          : focusedItem.expand();
      },
    },
    collapseOrUp: {
      hotkey: `ArrowLeft`,
      canRepeat: true,
      handler: (arg1, arg2) => {
        var value;
        let focusedItem = arg2.getFocusedItem();
        (!focusedItem.isExpanded() || !focusedItem.isFolder()) && focusedItem.getItemMeta().level !== 0
          ? ((value = focusedItem.getParent()) == null || value.setFocused(), arg2.updateDomFocus())
          : focusedItem.collapse();
      },
    },
    focusFirstItem: {
      hotkey: `Home`,
      handler: (arg1, arg2) => {
        var value;
        (value = arg2.getItems()[0]) == null || value.setFocused();
        arg2.updateDomFocus();
      },
    },
    focusLastItem: {
      hotkey: `End`,
      handler: (arg1, arg2) => {
        var value;
        (value = arg2.getItems()[arg2.getItems().length - 1]) == null || value.setFocused();
        arg2.updateDomFocus();
      },
    },
  },
};
var Fcn = (arg1, arg2, arg3) => {
  let options = {};
  return [
    options,
    () => {
      let descriptor = arg3(options);
      for (let number = 0; number < arg1.length; number++) {
        let value = arg1[number][arg2];
        if (value)
          for (let [value2, value3] of Object.entries(value)) {
            if (!value3) continue;
            let value4 = options[value2];
            options[value2] = (...value5) =>
              value3(
                wI(CI({}, descriptor), {
                  prev: value4,
                }),
                ...value5,
              );
          }
      }
    },
  ];
};
var Icn = (arg1) => {
  let value = arg1?.map((arg12) => arg12.key);
  for (let value2 of arg1 ?? []) {
    let value3 = value2.deps?.find((arg12) => !value?.includes(arg12));
    if (value3) throw Mcn(`${value2.key} needs ${value3}`);
  }
};
var Lcn = (arg1, arg2) => {
  let value = arg1.length;
  for (let number = 0; number < value; number++)
    for (let value2 = number + 1; value2 < value; value2++)
      arg2(arg1[value2], arg1[number]) < 0 &&
        ([arg1[number], arg1[value2]] = [arg1[value2], arg1[number]]);
  return arg1;
};
var Rcn = (arg1) => (arg12, arg2) =>
  arg2.key && arg12.overwrites?.includes(arg2.key)
    ? 1
    : arg12.key && arg2.overwrites?.includes(arg12.key)
      ? -1
      : arg1.indexOf(arg12) - arg1.indexOf(arg2);
var zcn = (value = []) => Lcn(value, Rcn(value));
var Bcn = (arg1) => {
  let value = arg1.instanceBuilder ?? Fcn,
    items = [Pcn, ...zcn(arg1.features)];
  Icn(items);
  let items2 = [...items],
    [value2, value3] = value(items2, `treeInstance`, (arg12) => ({
      tree: arg12,
    })),
    result = items.reduce(
      (total, item) => item.getInitialState?.call(item, total, value2) ?? total,
      arg1.initialState ?? arg1.state ?? {},
    ),
    result2 = items.reduce(
      (total, item) => item.getDefaultConfig?.call(item, total, value2) ?? total,
      arg1,
    ),
    result3 = items.reduce((total, item) => CI(CI({}, total), item.stateHandlerNames), {}),
    value4,
    options = {
      current: {},
    },
    value5 = false,
    options2 = {},
    items3 = [],
    options3 = {},
    options4 = {},
    options5 = {},
    options6 = {},
    handleAction = () => {
      items3 = [];
      options5 = {};
      let [value6, value7] = value(items2, `itemInstance`, (arg12) => ({
        item: arg12,
        tree: value2,
        itemId: result2.rootItemId,
      }));
      value7();
      options2[result2.rootItemId] = value6;
      options5[result2.rootItemId] = {
        itemId: result2.rootItemId,
        index: -1,
        parentId: null,
        level: -1,
        posInSet: 0,
        setSize: 1,
      };
      for (let value8 of value2.getItemsMeta())
        if (((options5[value8.itemId] = value8), options2[value8.itemId]))
          items3.push(options2[value8.itemId]);
        else {
          let [value9, value10] = value(items2, `itemInstance`, (arg12) => ({
            item: arg12,
            tree: value2,
            itemId: value8.itemId,
          }));
          value10();
          options2[value8.itemId] = value9;
          items3.push(value9);
        }
      value5 = false;
    },
    handleAction2 = (arg12) => {
      for (let value6 of items) arg12(value6);
    };
  items2.unshift({
    key: `main`,
    treeInstance: {
      getState: () => result,
      setState: ({}, arg2) => {
        var value6;
        (value6 = result2.setState) == null || value6.call(result2, result);
      },
      setMounted: ({}, arg2) => {
        var value6;
        let value7 = options.current;
        value7.isMounted = arg2;
        arg2 &&
          ((value6 = value7.waitingForMount) == null || value6.forEach((item) => item()),
          (value7.waitingForMount = []));
      },
      applySubStateUpdate: ({}, arg2, arg3) => {
        let handleAction3 = () => {
            result[arg2] = typeof arg3 == `function` ? arg3(result[arg2]) : arg3;
            (0, result2[result3[arg2]])?.(result[arg2]);
          },
          value6 = options.current;
        value6.isMounted
          ? handleAction3()
          : ((value6.waitingForMount ??= []), value6.waitingForMount.push(handleAction3));
      },
      rebuildTree: () => {
        var value6;
        let value7 = options.current;
        value7.isMounted
          ? (handleAction(), (value6 = result2.setState) == null || value6.call(result2, result))
          : ((value7.waitingForMount ??= []),
            value7.waitingForMount.push(() => {
              var value8;
              handleAction();
              (value8 = result2.setState) == null || value8.call(result2, result);
            }));
      },
      scheduleRebuildTree: () => {
        value5 = true;
      },
      getConfig: () => result2,
      setConfig: (arg12, arg2) => {
        var value6;
        let value7 = typeof arg2 == `function` ? arg2(result2) : arg2,
          value8 = value7.state?.expandedItems && value7.state?.expandedItems !== result.expandedItems;
        result2 = value7;
        value7.state && (result = CI(CI({}, result), value7.state));
        value8 && (handleAction(), (value6 = result2.setState) == null || value6.call(result2, result));
      },
      getItemInstance: ({}, arg2) => {
        let value6 = options2[arg2];
        if (!value6) {
          let [value7, value8] = value(items2, `itemInstance`, (arg12) => ({
            item: arg12,
            tree: value2,
            itemId: arg2,
          }));
          value8();
          return value7;
        }
        return value6;
      },
      getItems: () => (value5 && handleAction(), items3),
      registerElement: ({}, arg2) => {
        value4 !== arg2 &&
          (value4 && !arg2
            ? handleAction2((arg12) => arg12.onTreeUnmount?.call(arg12, value2, value4))
            : !value4 && arg2 && handleAction2((arg12) => arg12.onTreeMount?.call(arg12, value2, arg2)),
          (value4 = arg2));
      },
      getElement: () => value4,
      getDataRef: () => options,
      getHotkeyPresets: () => options6,
    },
    itemInstance: {
      registerElement: ({ itemId, item }, arg2) => {
        if (options3[itemId] === arg2) return;
        let value6 = options3[itemId];
        value6 && !arg2
          ? handleAction2((arg12) => arg12.onItemUnmount?.call(arg12, item, value6, value2))
          : !value6 &&
            arg2 &&
            handleAction2((arg12) => arg12.onItemMount?.call(arg12, item, arg2, value2));
        options3[itemId] = arg2;
      },
      getElement: ({ itemId }) => options3[itemId],
      getDataRef: ({ itemId }) =>
        options4[itemId] ??
        (options4[itemId] = {
          current: {},
        }),
      getItemMeta: ({ itemId }) =>
        options5[itemId] ?? {
          itemId,
          parentId: null,
          level: -1,
          index: -1,
          posInSet: 0,
          setSize: 1,
        },
    },
  });
  for (let value6 of items2) Object.assign(options6, value6.hotkeys ?? {});
  value3();
  return value2;
};
var Vcn = {
  key: `selection`,
  getInitialState: (arg1) =>
    CI(
      {
        selectedItems: [],
      },
      arg1,
    ),
  getDefaultConfig: (arg1, arg2) =>
    CI(
      {
        setSelectedItems: EI(`selectedItems`, arg2),
      },
      arg1,
    ),
  stateHandlerNames: {
    selectedItems: `setSelectedItems`,
  },
  treeInstance: {
    setSelectedItems: ({ tree }, arg2) => {
      tree.applySubStateUpdate(`selectedItems`, arg2);
    },
    getSelectedItems: ({ tree }) => tree.getState().selectedItems.map(tree.getItemInstance),
  },
  itemInstance: {
    select: ({ tree, itemId }) => {
      let { selectedItems } = tree.getState();
      tree.setSelectedItems(selectedItems.includes(itemId) ? selectedItems : [...selectedItems, itemId]);
    },
    deselect: ({ tree, itemId }) => {
      let { selectedItems } = tree.getState();
      tree.setSelectedItems(selectedItems.filter((item) => item !== itemId));
    },
    isSelected: ({ tree, itemId }) => {
      let { selectedItems } = tree.getState();
      return selectedItems.includes(itemId);
    },
    selectUpTo: ({ tree, item, itemId }, arg2) => {
      let index = item.getItemMeta().index,
        dataRef = tree.getDataRef();
      if (!dataRef.current.selectUpToAnchorId) {
        dataRef.current.selectUpToAnchorId = itemId;
        tree.setSelectedItems([itemId]);
        return;
      }
      let index2 = tree.getItemInstance(dataRef.current.selectUpToAnchorId).getItemMeta().index,
        [value, value2] = index < index2 ? [index, index2] : [index2, index],
        result = tree
          .getItems()
          .slice(value, value2 + 1)
          .map((item2) => item2.getItemMeta().itemId);
      if (!arg2) {
        tree.setSelectedItems(result);
        return;
      }
      let { selectedItems } = tree.getState(),
        items = [...new Set([...selectedItems, ...result])];
      tree.setSelectedItems(items);
    },
    toggleSelect: ({ item }) => {
      item.isSelected() ? item.deselect() : item.select();
    },
    getProps: ({ tree, item, itemId, prev }) =>
      wI(CI({}, prev?.()), {
        "aria-selected": item.isSelected() ? `true` : `false`,
        onClick: (event) => {
          var value, value2;
          event.shiftKey
            ? item.selectUpTo(event.ctrlKey || event.metaKey)
            : event.ctrlKey || event.metaKey
              ? item.toggleSelect()
              : tree.setSelectedItems([itemId]);
          event.shiftKey || (tree.getDataRef().current.selectUpToAnchorId = itemId);
          (value2 = (value = prev?.())?.onClick) == null || value2.call(value, event);
        },
      }),
  },
  hotkeys: {
    toggleSelectedItem: {
      hotkey: `Control+Space`,
      preventDefault: true,
      handler: (arg1, arg2) => {
        arg2.getFocusedItem().toggleSelect();
      },
    },
    selectUpwards: {
      hotkey: `Shift+ArrowUp`,
      handler: (arg1, arg2) => {
        let focusedItem = arg2.getFocusedItem(),
          itemAbove = focusedItem.getItemAbove();
        itemAbove &&
          (focusedItem.isSelected() && itemAbove.isSelected()
            ? focusedItem.deselect()
            : itemAbove.select(),
          itemAbove.setFocused(),
          arg2.updateDomFocus());
      },
    },
    selectDownwards: {
      hotkey: `Shift+ArrowDown`,
      handler: (arg1, arg2) => {
        let focusedItem = arg2.getFocusedItem(),
          itemBelow = focusedItem.getItemBelow();
        itemBelow &&
          (focusedItem.isSelected() && itemBelow.isSelected()
            ? focusedItem.deselect()
            : itemBelow.select(),
          itemBelow.setFocused(),
          arg2.updateDomFocus());
      },
    },
    selectAll: {
      hotkey: `Control+KeyA`,
      preventDefault: true,
      handler: (arg1, arg2) => {
        arg2.setSelectedItems(arg2.getItems().map((item) => item.getId()));
      },
    },
  },
};
var Hcn = `sync dataLoader returned undefined`;
var Ucn = `sync dataLoader returned promise`;
var Wcn = (arg1) => {
  if (!arg1) throw Mcn(Hcn);
  if (typeof arg1 == `object` && `then` in arg1) throw Mcn(Ucn);
  return arg1;
};
var Gcn = {
  key: `sync-data-loader`,
  getInitialState: (arg1) =>
    CI(
      {
        loadingItemData: [],
        loadingItemChildrens: [],
      },
      arg1,
    ),
  getDefaultConfig: (arg1, arg2) =>
    CI(
      {
        setLoadingItemData: EI(`loadingItemData`, arg2),
        setLoadingItemChildrens: EI(`loadingItemChildrens`, arg2),
      },
      arg1,
    ),
  stateHandlerNames: {
    loadingItemData: `setLoadingItemData`,
    loadingItemChildrens: `setLoadingItemChildrens`,
  },
  treeInstance: {
    waitForItemDataLoaded: () => TI(null, null, function* () {}),
    waitForItemChildrenLoaded: () => TI(null, null, function* () {}),
    retrieveItemData: ({ tree }, arg2) => Wcn(tree.getConfig().dataLoader.getItem(arg2)),
    retrieveChildrenIds: ({ tree }, arg2) => {
      let { dataLoader } = tree.getConfig();
      return `getChildren` in dataLoader
        ? Wcn(dataLoader.getChildren(arg2))
        : Wcn(dataLoader.getChildrenWithData(arg2)).map((item) => item.data);
    },
    loadItemData: ({ tree }, arg2) => tree.retrieveItemData(arg2),
    loadChildrenIds: ({ tree }, arg2) => tree.retrieveChildrenIds(arg2),
  },
  itemInstance: {
    isLoading: () => false,
    hasLoadedData: () => true,
  },
};
var DI = (arg1) => `childIndex` in arg1;
var OI = (arg1, arg2, arg3) => {
  let draggedItems = arg3.getState().dnd?.draggedItems,
    config = arg3.getConfig();
  return !(
    (draggedItems && !(config.canDrop?.call(config, draggedItems, arg2) ?? true)) ||
    (draggedItems &&
      draggedItems.some(
        (item) => arg2.item.getId() === item.getId() || arg2.item.isDescendentOf(item.getId()),
      )) ||
    (!draggedItems &&
      arg1 &&
      config.canDropForeignDragObject &&
      !config.canDropForeignDragObject(arg1, arg2))
  );
};
var Kcn = (arg1) =>
  arg1.isExpanded()
    ? 1
    : arg1.getParent() && arg1.getIndexInParent() === arg1.getItemMeta().setSize - 1
      ? 2
      : 0;
var qcn = (arg1, arg2, arg3) =>
  arg2 -
  (arg1
    .slice(0, arg2)
    .reduce(
      (total, item) => (item && arg3?.some((arg12) => arg12.getId() === item.getId()) ? ++total : total),
      0,
    ) ?? 0);
var Jcn = (arg1, arg2, arg3, arg4) => {
  let config = arg3.getConfig();
  if (!config.canReorder)
    return arg4
      ? {
          type: 2,
        }
      : {
          type: 1,
        };
  let value = arg2.getElement()?.getBoundingClientRect(),
    value2 = value ? (arg1.clientY - value.top) / value.height : 0.5,
    value3 = value ? arg1.clientX - value.left : 0,
    result = Kcn(arg2),
    value4 = arg4 ? (config.reorderAreaPercentage ?? 0.3) : 0.5,
    value5 = config.indent ?? 20,
    value6 = arg4 ? 2 : 1;
  if (result === 1)
    return value2 < value4
      ? {
          type: 0,
        }
      : {
          type: value6,
        };
  if (result === 2 && value3 < arg2.getItemMeta().level * value5) {
    if (value2 < 0.5)
      return {
        type: 0,
      };
    let value7 = arg2.getItemBelow()?.getItemMeta().level ?? 0;
    return {
      type: 3,
      reparentLevel: Math.max(value7, Math.floor(value3 / value5)),
    };
  }
  return value2 < value4
    ? {
        type: 0,
      }
    : value2 > 1 - value4
      ? {
          type: 1,
        }
      : {
          type: value6,
        };
};
var Ycn = (arg1, arg2) => [arg1.getId(), arg2.type, arg2.type === 3 ? arg2.reparentLevel : 0].join(`__`);
var Xcn = (arg1, arg2) => (arg2 === arg1.getItemMeta().level ? arg1 : Xcn(arg1.getParent(), arg2));
var Zcn = (arg1, arg2, arg3) => {
  let itemMeta = arg1.getItemMeta(),
    result = Xcn(arg1, arg2 - 1),
    value = Xcn(arg1, arg2).getIndexInParent() + 1;
  return {
    item: result,
    childIndex: value,
    insertionIndex: qcn(result.getChildren(), value, arg3),
    dragLineIndex: itemMeta.index + 1,
    dragLineLevel: arg2,
  };
};
var kI = (arg1, arg2, arg3, arg4, value = arg3.getConfig().canReorder) => {
  let value2 = arg4 ? arg1.dataTransfer : null,
    draggedItems = arg3.getState().dnd?.draggedItems,
    itemMeta = arg2.getItemMeta(),
    parent = arg2.getParent(),
    options = {
      item: arg2,
    },
    value3 = parent
      ? {
          item: parent,
        }
      : null,
    value4 = value3 && OI(value2, value3, arg3),
    result = Jcn(arg1, arg2, arg3, OI(value2, options, arg3));
  if (!value && parent && value4 && result.type !== 2)
    return draggedItems?.some((arg12) => arg12.isDescendentOf(parent.getId())) ? options : value3;
  if (result.type === 2) return options;
  if (!value && parent && !value4) return kI(arg1, parent, arg3, arg4, false);
  if (!parent) return options;
  if (!value4) return kI(arg1, parent, arg3, arg4, false);
  if (result.type === 3) return Zcn(arg2, result.reparentLevel, draggedItems);
  let value5 = result.type === 0 ? 0 : 1,
    value6 = arg2.getIndexInParent() + value5;
  return {
    item: parent,
    dragLineIndex: itemMeta.index + value5,
    dragLineLevel: itemMeta.level,
    childIndex: value6,
    insertionIndex: qcn(parent.getChildren(), value6, draggedItems),
  };
};
var Qcn = (arg1, arg2, arg3, arg4) => {
  let { openOnDropDelay } = arg2.getConfig(),
    lastDragCode = arg1.current.lastDragCode;
  openOnDropDelay &&
    arg3.isFolder() &&
    !arg3.isExpanded() &&
    arg4.type === 2 &&
    (clearTimeout(arg1.current.autoExpandTimeout),
    (arg1.current.autoExpandTimeout = setTimeout(() => {
      lastDragCode === arg1.current.lastDragCode && arg1.current.lastAllowDrop && arg3.expand();
    }, openOnDropDelay)));
};
var $cn = () => false;
var eln = {
  key: `drag-and-drop`,
  getDefaultConfig: (arg1, arg2) =>
    CI(
      {
        canDrop: (arg12, arg22) => arg22.item.isFolder(),
        canDropForeignDragObject: $cn,
        canDragForeignDragObjectOver:
          arg1.canDropForeignDragObject === $cn
            ? () => false
            : (arg12) => arg12.effectAllowed !== `none`,
        setDndState: EI(`dnd`, arg2),
        canReorder: true,
        openOnDropDelay: 800,
        draggedItemOverwritesSelection: true,
      },
      arg1,
    ),
  stateHandlerNames: {
    dnd: `setDndState`,
  },
  onTreeMount: (event) => {
    let handleAction = () => {
      event.applySubStateUpdate(`dnd`, null);
    };
    event.getDataRef().current.windowDragEndListener = handleAction;
    window.addEventListener(`dragend`, handleAction);
  },
  onTreeUnmount: (event) => {
    let { windowDragEndListener } = event.getDataRef().current;
    windowDragEndListener && window.removeEventListener(`dragend`, windowDragEndListener);
  },
  treeInstance: {
    getDragTarget: ({ tree }) => tree.getState().dnd?.dragTarget ?? null,
    getDragLineData: ({ tree }) => {
      let dragTarget = tree.getDragTarget(),
        value = (dragTarget?.item.getItemMeta().level ?? 0) + 1,
        value2 = tree.getElement()?.getBoundingClientRect();
      if (!dragTarget || !value2 || !DI(dragTarget)) return null;
      let value3 = dragTarget.dragLineLevel * (tree.getConfig().indent ?? 1),
        value4 = tree.getItems()[dragTarget.dragLineIndex];
      if (!value4) {
        let value6 = tree
          .getItems()
          [dragTarget.dragLineIndex - 1]?.getElement()
          ?.getBoundingClientRect();
        if (value6)
          return {
            indent: value,
            top: value6.bottom - value2.top,
            left: value6.left + value3 - value2.left,
            width: value6.width - value3,
          };
      }
      let value5 = value4?.getElement()?.getBoundingClientRect();
      return value5
        ? {
            indent: value,
            top: value5.top - value2.top,
            left: value5.left + value3 - value2.left,
            width: value5.width - value3,
          }
        : null;
    },
    getDragLineStyle: ({ tree }, value = -1, value2 = -8) => {
      let dragLineData = tree.getDragLineData();
      return dragLineData
        ? {
            position: `absolute`,
            top: `${dragLineData.top + value}px`,
            left: `${dragLineData.left + value2}px`,
            width: `${dragLineData.width - value2}px`,
            pointerEvents: `none`,
          }
        : {
            display: `none`,
          };
    },
    getContainerProps: ({ prev, tree }, arg2) => {
      let value = prev?.(arg2);
      return wI(CI({}, value), {
        onDragOver: (event) => {
          event.preventDefault();
        },
        onDrop: (event) =>
          TI(null, null, function* () {
            let dataRef = tree.getDataRef(),
              options = {
                item: tree.getRootItem(),
              };
            if (!OI(event.dataTransfer, options, tree)) return;
            event.preventDefault();
            let config = tree.getConfig(),
              draggedItems = tree.getState().dnd?.draggedItems;
            dataRef.current.lastDragCode = void 0;
            draggedItems
              ? yield config.onDrop?.call(config, draggedItems, options)
              : event.dataTransfer &&
                (yield config.onDropForeignDragObject?.call(config, event.dataTransfer, options));
          }),
        style: wI(CI({}, value?.style), {
          position: `relative`,
        }),
      });
    },
  },
  itemInstance: {
    getProps: ({ tree, item, prev }) =>
      wI(CI(CI({}, prev?.()), tree.getConfig().seperateDragHandle ? {} : item.getDragHandleProps()), {
        onDragEnter: (event) => event.preventDefault(),
        onDragOver: (event) => {
          var value;
          event.stopPropagation();
          let dataRef = tree.getDataRef(),
            result = Jcn(event, item, tree, true),
            result2 = Ycn(item, result);
          if (result2 === dataRef.current.lastDragCode) {
            dataRef.current.lastAllowDrop && event.preventDefault();
            return;
          }
          dataRef.current.lastDragCode = result2;
          dataRef.current.lastDragEnter = Date.now();
          Qcn(dataRef, tree, item, result);
          let result3 = kI(event, item, tree, false);
          !tree.getState().dnd?.draggedItems &&
          (!event.dataTransfer ||
            !(value = tree.getConfig()).canDragForeignDragObjectOver?.call(
              value,
              event.dataTransfer,
              result3,
            ))
            ? (dataRef.current.lastAllowDrop = false)
            : OI(null, result3, tree)
              ? (tree.applySubStateUpdate(`dnd`, (arg1) =>
                  wI(CI({}, arg1), {
                    dragTarget: result3,
                    draggingOverItem: item,
                  }),
                ),
                (dataRef.current.lastAllowDrop = true),
                event.preventDefault())
              : (dataRef.current.lastAllowDrop = false);
        },
        onDragLeave: () => {
          setTimeout(() => {
            let dataRef = tree.getDataRef();
            (dataRef.current.lastDragEnter ?? 0) + 100 >= Date.now() ||
              ((dataRef.current.lastDragCode = `no-drag`),
              tree.applySubStateUpdate(`dnd`, (arg1) =>
                wI(CI({}, arg1), {
                  draggingOverItem: void 0,
                  dragTarget: void 0,
                }),
              ));
          }, 100);
        },
        onDrop: (event) =>
          TI(null, null, function* () {
            event.stopPropagation();
            let dataRef = tree.getDataRef(),
              result = kI(event, item, tree, true),
              draggedItems = tree.getState().dnd?.draggedItems,
              result2 = OI(event.dataTransfer, result, tree);
            if (
              (tree.applySubStateUpdate(`dnd`, {
                draggedItems: void 0,
                draggingOverItem: void 0,
                dragTarget: void 0,
              }),
              !result2)
            )
              return;
            event.preventDefault();
            let config = tree.getConfig();
            dataRef.current.lastDragCode = void 0;
            draggedItems
              ? (yield config.onDrop?.call(config, draggedItems, result), draggedItems[0].setFocused())
              : event.dataTransfer &&
                (yield config.onDropForeignDragObject?.call(config, event.dataTransfer, result));
            tree.applySubStateUpdate(`dnd`, null);
            tree.updateDomFocus();
          }),
      }),
    getDragHandleProps: ({ tree, item, prev }) =>
      wI(CI({}, prev?.()), {
        draggable: true,
        onDragStart: (event) => {
          var value, value2;
          let { draggedItemOverwritesSelection } = tree.getConfig(),
            value3 = tree.getSelectedItems ? tree.getSelectedItems() : [tree.getFocusedItem()],
            value4 = !value3.includes(item) && draggedItemOverwritesSelection,
            value5 = value4 ? [item] : value3,
            config = tree.getConfig();
          if (
            (value4 &&
              ((value = tree.setSelectedItems) == null || value.call(tree, [item.getItemMeta().itemId])),
            !(config.canDrag?.call(config, value5) ?? true))
          )
            event.preventDefault();
          else {
            if (config.setDragImage) {
              let { imgElement, xOffset, yOffset } = config.setDragImage(value5);
              (value2 = event.dataTransfer) == null ||
                value2.setDragImage(imgElement, xOffset ?? 0, yOffset ?? 0);
            }
            if (config.createForeignDragObject && event.dataTransfer) {
              let { format, data, dropEffect, effectAllowed } = config.createForeignDragObject(value5);
              event.dataTransfer.setData(format, data);
              dropEffect && (event.dataTransfer.dropEffect = dropEffect);
              effectAllowed && (event.dataTransfer.effectAllowed = effectAllowed);
            }
            tree.applySubStateUpdate(`dnd`, {
              draggedItems: value5,
              draggingOverItem: tree.getFocusedItem(),
            });
          }
        },
        onDragEnd: (event) => {
          let { onCompleteForeignDrop, canDragForeignDragObjectOver } = tree.getConfig(),
            draggedItems = tree.getState().dnd?.draggedItems;
          if (event.dataTransfer?.dropEffect === `none` || !draggedItems) return;
          let result = kI(event, item, tree, false);
          (canDragForeignDragObjectOver &&
            event.dataTransfer &&
            !canDragForeignDragObjectOver(event.dataTransfer, result)) ||
            onCompleteForeignDrop?.(draggedItems);
        },
      }),
    isDragTarget: ({ tree, item }) => {
      let dragTarget = tree.getDragTarget();
      return dragTarget ? dragTarget.item.getId() === item.getId() : false;
    },
    isUnorderedDragTarget: ({ tree, item }) => {
      let dragTarget = tree.getDragTarget();
      return dragTarget ? !DI(dragTarget) && dragTarget.item.getId() === item.getId() : false;
    },
    isDragTargetAbove: ({ tree, item }) => {
      let dragTarget = tree.getDragTarget();
      return !dragTarget || !DI(dragTarget) || dragTarget.item !== item.getParent()
        ? false
        : dragTarget.childIndex === item.getItemMeta().posInSet;
    },
    isDragTargetBelow: ({ tree, item }) => {
      let dragTarget = tree.getDragTarget();
      return !dragTarget || !DI(dragTarget) || dragTarget.item !== item.getParent()
        ? false
        : dragTarget.childIndex - 1 === item.getItemMeta().posInSet;
    },
    isDraggingOver: ({ tree, item }) => tree.getState().dnd?.draggingOverItem?.getId() === item.getId(),
  },
};
var tln = {
  key: `renaming`,
  overwrites: [`drag-and-drop`],
  getDefaultConfig: (arg1, arg2) =>
    CI(
      {
        setRenamingItem: EI(`renamingItem`, arg2),
        setRenamingValue: EI(`renamingValue`, arg2),
        canRename: () => true,
      },
      arg1,
    ),
  stateHandlerNames: {
    renamingItem: `setRenamingItem`,
    renamingValue: `setRenamingValue`,
  },
  treeInstance: {
    getRenamingItem: ({ tree }) => {
      let renamingItem = tree.getState().renamingItem;
      return renamingItem ? tree.getItemInstance(renamingItem) : null;
    },
    getRenamingValue: ({ tree }) => tree.getState().renamingValue || ``,
    abortRenaming: ({ tree }) => {
      tree.applySubStateUpdate(`renamingItem`, null);
      tree.updateDomFocus();
    },
    completeRenaming: ({ tree }) => {
      var value;
      let config = tree.getConfig(),
        renamingItem = tree.getRenamingItem();
      renamingItem &&
        ((value = config.onRename) == null ||
          value.call(config, renamingItem, tree.getState().renamingValue || ``));
      tree.applySubStateUpdate(`renamingItem`, null);
      tree.updateDomFocus();
    },
    isRenamingItem: ({ tree }) => !!tree.getState().renamingItem,
  },
  itemInstance: {
    startRenaming: ({ tree, item, itemId }) => {
      item.canRename() &&
        (tree.applySubStateUpdate(`renamingItem`, itemId),
        tree.applySubStateUpdate(`renamingValue`, item.getItemName()));
    },
    getRenameInputProps: ({ tree }) => ({
      ref: (element) => element?.focus(),
      onBlur: () => tree.abortRenaming(),
      value: tree.getRenamingValue(),
      onChange: (event) => {
        tree.applySubStateUpdate(`renamingValue`, event.target?.value);
      },
    }),
    canRename: ({ tree, item }) => {
      var value;
      return (value = tree.getConfig()).canRename?.call(value, item) ?? true;
    },
    isRenaming: ({ tree, item }) => item.getId() === tree.getState().renamingItem,
    getProps: ({ prev, item }) => {
      let result = item.isRenaming(),
        value = prev?.() ?? {};
      return result
        ? wI(CI({}, value), {
            draggable: false,
            onDragStart: () => {},
          })
        : value;
    },
  },
  hotkeys: {
    renameItem: {
      hotkey: `F2`,
      handler: (arg1, arg2) => {
        arg2.getFocusedItem().startRenaming();
      },
    },
    abortRenaming: {
      hotkey: `Escape`,
      allowWhenInputFocused: true,
      isEnabled: (arg1) => arg1.isRenamingItem(),
      handler: (arg1, arg2) => {
        arg2.abortRenaming();
      },
    },
    completeRenaming: {
      hotkey: `Enter`,
      allowWhenInputFocused: true,
      isEnabled: (arg1) => arg1.isRenamingItem(),
      handler: (arg1, arg2) => {
        arg2.completeRenaming();
      },
    },
  },
};
var nln = Object.defineProperty;
var rln = Object.defineProperties;
var iln = Object.getOwnPropertyDescriptors;
var aln = Object.getOwnPropertySymbols;
var oln = Object.prototype.hasOwnProperty;
var sln = Object.prototype.propertyIsEnumerable;
var cln = (arg1, arg2, arg3) =>
  arg2 in arg1
    ? nln(arg1, arg2, {
        enumerable: true,
        configurable: true,
        writable: true,
        value: arg3,
      })
    : (arg1[arg2] = arg3);
var AI = (arg1, arg2) => {
  for (var value in (arg2 ||= {})) oln.call(arg2, value) && cln(arg1, value, arg2[value]);
  if (aln) for (var value of aln(arg2)) sln.call(arg2, value) && cln(arg1, value, arg2[value]);
  return arg1;
};
var lln = (arg1, arg2) => rln(arg1, iln(arg2));
var uln = (arg1) => {
  let [state] = React.useState(() => ({
      current: Bcn(arg1),
    })),
    [state2, setState] = React.useState(() => state.current.getState());
  React.useEffect(
    () => (
      state.current.setMounted(true),
      state.current.rebuildTree(),
      () => {
        state.current.setMounted(false);
      }
    ),
    [state],
  );
  state.current.setConfig((arg12) =>
    lln(AI(AI({}, arg12), arg1), {
      state: AI(AI({}, state2), arg1.state),
      setState: (arg13) => {
        var value;
        setState(arg13);
        (value = arg1.setState) == null || value.call(arg1, arg13);
      },
    }),
  );
  return state.current;
};
function dln(arg1) {
  return typeof arg1 == `object` ? arg1.key : arg1;
}

function fln(arg1, arg2) {
  let value = arg1.length;
  return new Proxy(arg1, {
    get(arg12, arg22, arg3) {
      if (typeof arg22 == `string`) {
        let result = arg22.charCodeAt(0);
        if (result >= 48 && result <= 57) {
          let value2 = +arg22;
          if (Number.isInteger(value2) && value2 >= 0 && value2 < value) {
            let value3 = arg12[value2];
            if (typeof value3 != `object`) {
              let value4 = arg2[value2 * 2];
              value3 = arg12[value2] = {
                index: value2,
                key: value3,
                start: value4,
                size: arg2[value2 * 2 + 1],
                end: value4 + arg2[value2 * 2 + 1],
                lane: 0,
              };
            }
            return value3;
          }
        }
        if (arg22 === `length`) return value;
      }
      return Reflect.get(arg12, arg22, arg3);
    },
  });
}

function jI(arg1, arg2, arg3) {
  let value = arg3.initialDeps ?? [],
    value2,
    value3 = true;
  function handleAction() {
    let result = arg1();
    (result.length !== value.length || result.some((item, index) => value[index] !== item)) &&
      ((value = result),
      (value2 = arg2(...result)),
      arg3?.onChange && !(value3 && arg3.skipInitialOnChange) && arg3.onChange(value2),
      (value3 = false));
    return value2;
  }
  handleAction.updateDeps = (arg12) => {
    value = arg12;
  };
  return handleAction;
}

function pln(arg1, arg2) {
  if (arg1 === void 0) throw Error(`Unexpected undefined${arg2 ? `: ${arg2}` : ``}`);
  return arg1;
}

var mln = (arg1, arg2) => Math.abs(arg1 - arg2) < 1.01;
var hln = (arg1, arg2, arg3) => {
  let value;
  return Object.assign(
    function (...value2) {
      arg1.clearTimeout(value);
      value = arg1.setTimeout(() => arg2.apply(this, value2), arg3);
    },
    {
      cancel: () => {
        arg1.clearTimeout(value);
      },
    },
  );
};
var MI;
var gln = () => {
  if (MI !== void 0) return MI;
  if (typeof navigator > `u`) return (MI = false);
  if (/iP(hone|od|ad)/.test(navigator.userAgent)) return (MI = true);
  let maxTouchPoints = navigator.maxTouchPoints;
  return (MI = navigator.platform === `MacIntel` && maxTouchPoints !== void 0 && maxTouchPoints > 0);
};
var _ln = (arg1) => {
  let { offsetWidth, offsetHeight } = arg1;
  return {
    width: offsetWidth,
    height: offsetHeight,
  };
};
var vln = (arg1) => arg1;
var yln = (arg1) => {
  let result = Math.max(arg1.startIndex - arg1.overscan, 0),
    value = Math.min(arg1.endIndex + arg1.overscan, arg1.count - 1) - result + 1,
    result2 = Array(value);
  for (let number = 0; number < value; number++) result2[number] = result + number;
  return result2;
};
var bln = (arg1, arg2) => {
  let scrollElement = arg1.scrollElement;
  if (!scrollElement) return;
  let targetWindow = arg1.targetWindow;
  if (!targetWindow) return;
  let handleAction = (arg12) => {
    let { width, height } = arg12;
    arg2({
      width: Math.round(width),
      height: Math.round(height),
    });
  };
  if ((handleAction(_ln(scrollElement)), !targetWindow.ResizeObserver)) return () => {};
  let resizeObserver = new targetWindow.ResizeObserver((arg12) => {
    let handleAction2 = () => {
      let value = arg12[0];
      if (value?.borderBoxSize) {
        let value2 = value.borderBoxSize[0];
        if (value2) {
          handleAction({
            width: value2.inlineSize,
            height: value2.blockSize,
          });
          return;
        }
      }
      handleAction(_ln(scrollElement));
    };
    arg1.options.useAnimationFrameWithResizeObserver
      ? requestAnimationFrame(handleAction2)
      : handleAction2();
  });
  resizeObserver.observe(scrollElement, {
    box: `border-box`,
  });
  return () => {
    resizeObserver.unobserve(scrollElement);
  };
};
var NI = {
  passive: true,
};
var xln = typeof window > `u` || `onscrollend` in window;
var Sln = (arg1, arg2, arg3) => {
  let scrollElement = arg1.scrollElement;
  if (!scrollElement) return;
  let targetWindow = arg1.targetWindow;
  if (!targetWindow) return;
  let value = arg1.options.useScrollendEvent && xln,
    number = 0,
    value2 = value
      ? null
      : hln(targetWindow, () => arg2(arg3(scrollElement), false), arg1.options.isScrollingResetDelay),
    handleAction = (arg12) => () => {
      number = arg3(scrollElement);
      value2?.();
      arg2(number, arg12);
    },
    result = handleAction(true),
    result2 = handleAction(false);
  scrollElement.addEventListener(`scroll`, result, NI);
  value && scrollElement.addEventListener(`scrollend`, result2, NI);
  return () => {
    scrollElement.removeEventListener(`scroll`, result);
    value && scrollElement.removeEventListener(`scrollend`, result2);
    value2?.cancel();
  };
};
var Cln = (arg1, arg2) =>
  Sln(arg1, arg2, (arg12) => {
    let { horizontal, isRtl } = arg1.options;
    return horizontal ? arg12.scrollLeft * ((isRtl && -1) || 1) : arg12.scrollTop;
  });
var wln = (arg1, arg2, arg3) => {
  if (arg3.options.useCachedMeasurements) {
    let result = arg3.indexFromElement(arg1),
      itemKey = arg3.options.getItemKey(result);
    return arg3.itemSizeCache.get(itemKey) ?? arg3.options.estimateSize(result);
  }
  if (arg2?.borderBoxSize) {
    let value = arg2.borderBoxSize[0];
    if (value) return Math.round(value[arg3.options.horizontal ? `inlineSize` : `blockSize`]);
  }
  if (!arg2) {
    let result = arg3.indexFromElement(arg1),
      itemKey = arg3.options.getItemKey(result),
      result2 = arg3.itemSizeCache.get(itemKey);
    if (result2 !== void 0) return result2;
  }
  return arg1[arg3.options.horizontal ? `offsetWidth` : `offsetHeight`];
};
var Tln = (arg1, { adjustments = 0, behavior }, arg3) => {
  var value, value2;
  (value2 = (value = arg3.scrollElement)?.scrollTo) == null ||
    value2.call(value, {
      [arg3.options.horizontal ? `left` : `top`]: arg1 + adjustments,
      behavior,
    });
};
function Eln(arg1, arg2, arg3, arg4) {
  if (arg2 === 0) return false;
  let ownNames = arg4(0),
    value = new Set(),
    number = 0;
  for (; number < arg1; ) {
    let descriptor = arg3(number);
    if (descriptor === ownNames) break;
    value.add(descriptor);
    number++;
  }
  let value2 = arg1 - number;
  if (value2 === 0 || value2 >= arg2) return false;
  for (let number2 = 0; number2 < value2; number2++)
    if (arg4(number2) !== arg3(number + number2)) return false;
  for (let value3 = value2; value3 < arg2; value3++) if (value.has(arg4(value3))) return false;
  return true;
}

var Dln = class {
  constructor(arg1) {
    this.unsubs = [];
    this.scrollElement = null;
    this.targetWindow = null;
    this.isScrolling = false;
    this.scrollState = null;
    this.measurementsCache = [];
    this._singleLaneMeasurements = null;
    this.itemSizeCache = new Map();
    this.itemSizeCacheVersion = 0;
    this.laneAssignments = new Map();
    this.pendingMin = null;
    this.prevLanes = void 0;
    this.lanesChangedFlag = false;
    this.lanesSettling = false;
    this.pendingScrollAnchor = null;
    this.scrollRect = null;
    this.scrollOffset = null;
    this.scrollDirection = null;
    this.scrollAdjustments = 0;
    this._iosDeferredAdjustment = 0;
    this._iosTouching = false;
    this._iosJustTouchEnded = false;
    this._iosTouchEndTimerId = null;
    this._intendedScrollOffset = null;
    this._clampedAdjustment = null;
    this.elementsCache = new Map();
    this.now = () => {
      var value;
      return (value = this.targetWindow?.performance)?.now?.call(value) ?? Date.now();
    };
    this.observer = (() => {
      let value = null,
        handleAction = () =>
          value ||
          (!this.targetWindow || !this.targetWindow.ResizeObserver
            ? null
            : (value = new this.targetWindow.ResizeObserver((arg12) => {
                arg12.forEach((item) => {
                  let handleAction2 = () => {
                    let target = item.target,
                      result = this.indexFromElement(target);
                    if (target.isConnected)
                      this.isIndexInRange(result) &&
                        this.shouldMeasureDuringScroll(result) &&
                        this.resizeItem(result, this.options.measureElement(target, item, this));
                    else {
                      this.observer.unobserve(target);
                      for (let [value2, value3] of this.elementsCache)
                        if (value3 === target) {
                          this.elementsCache.delete(value2);
                          break;
                        }
                    }
                  };
                  this.options.useAnimationFrameWithResizeObserver
                    ? requestAnimationFrame(handleAction2)
                    : handleAction2();
                });
              })));
      return {
        disconnect: () => {
          var value2;
          (value2 = handleAction()) == null || value2.disconnect();
          value = null;
        },
        observe: (arg12) =>
          handleAction()?.observe(arg12, {
            box: `border-box`,
          }),
        unobserve: (arg12) => handleAction()?.unobserve(arg12),
      };
    })();
    this.range = null;
    this.setOptions = (arg12) => {
      let options = {
        debug: false,
        initialOffset: 0,
        overscan: 1,
        paddingStart: 0,
        paddingEnd: 0,
        scrollPaddingStart: 0,
        scrollPaddingEnd: 0,
        horizontal: false,
        getItemKey: vln,
        rangeExtractor: yln,
        onChange: () => {},
        measureElement: wln,
        initialRect: {
          width: 0,
          height: 0,
        },
        scrollMargin: 0,
        gap: 0,
        indexAttribute: `data-index`,
        initialMeasurementsCache: [],
        lanes: 1,
        anchorTo: `start`,
        followOnAppend: false,
        scrollEndThreshold: 1,
        isScrollingResetDelay: 150,
        enabled: true,
        isRtl: false,
        useScrollendEvent: false,
        useAnimationFrameWithResizeObserver: false,
        laneAssignmentMode: `estimate`,
        useCachedMeasurements: false,
      };
      for (let value5 in arg12) {
        let value6 = arg12[value5];
        value6 !== void 0 && (options[value5] = value6);
      }
      let options2 = this.options,
        value = null,
        value2 = null,
        value3 = false;
      if (
        options2 !== void 0 &&
        options2.enabled &&
        options.enabled &&
        options.anchorTo === `end` &&
        this.scrollElement !== null
      ) {
        let count = options2.count,
          count2 = options.count,
          measurements = this.getMeasurements(),
          value5 = this._singleLaneMeasurements?.items ?? measurements,
          handleAction = (arg13) => dln(value5[arg13]),
          value6 = count > 0 ? handleAction(0) : null,
          value7 = count > 0 ? handleAction(count - 1) : null;
        if (
          count2 !== count ||
          (count > 0 &&
            count2 > 0 &&
            (options.getItemKey(0) !== value6 || options.getItemKey(count2 - 1) !== value7))
        ) {
          value3 = true;
          let value8 =
            count > 0 ? (this.getVirtualItemForOffset(this.getScrollOffset()) ?? measurements[0]) : null;
          value8 && (value = [value8.key, this.getScrollOffset() - value8.start]);
          let value9 = options.followOnAppend === true ? `auto` : options.followOnAppend || null;
          value9 &&
            count2 > 0 &&
            this.isAtEnd(options2.scrollEndThreshold) &&
            (count === 0 || options.getItemKey(count2 - 1) !== value7) &&
            (count2 > count || Eln(count, count2, handleAction, options.getItemKey)) &&
            (value2 = value9);
        }
      }
      this.options = options;
      value3 && ((this.pendingMin = 0), this.itemSizeCacheVersion++);
      let value4 = false,
        number = 0;
      if (value && this.scrollOffset !== null) {
        let [value5, value6] = value,
          measurements = this.getMeasurements(),
          { count, getItemKey } = this.options,
          number2 = 0;
        for (; number2 < count && getItemKey(number2) !== value5; ) number2++;
        if (number2 < count) {
          let value7 = measurements[number2];
          if (value7) {
            let result = Math.max(0, value7.start + value6);
            !value2 &&
              result !== this.scrollOffset &&
              ((number = result - this.scrollOffset), (this.scrollOffset = result), (value4 = true));
          }
        }
      }
      (value4 || value2) &&
        (this.pendingScrollAnchor = [value4 ? value[0] : null, value4 ? value[1] : 0, value2, number]);
    };
    this.notify = (arg12) => {
      var value, value2;
      (value2 = (value = this.options).onChange) == null || value2.call(value, this, arg12);
    };
    this.maybeNotify = jI(
      () => (
        this.calculateRange(),
        [
          this.isScrolling,
          this.range ? this.range.startIndex : null,
          this.range ? this.range.endIndex : null,
        ]
      ),
      (arg12) => {
        this.notify(arg12);
      },
      {
        key: false,
        debug: () => this.options.debug,
        initialDeps: [
          this.isScrolling,
          this.range ? this.range.startIndex : null,
          this.range ? this.range.endIndex : null,
        ],
      },
    );
    this.cleanup = () => {
      this.unsubs.filter(Boolean).forEach((item) => item());
      this.unsubs = [];
      this.observer.disconnect();
      this.rafId != null &&
        this.targetWindow &&
        (this.targetWindow.cancelAnimationFrame(this.rafId), (this.rafId = null));
      this.scrollState = null;
      this.isScrolling = false;
      this.scrollDirection = null;
      this._iosDeferredAdjustment = 0;
      this._iosTouching = false;
      this._iosJustTouchEnded = false;
      this._clampedAdjustment = null;
      this.scrollElement = null;
      this.targetWindow = null;
    };
    this._didMount = () => () => {
      this.cleanup();
    };
    this._willUpdate = () => {
      let value = this.options.enabled ? this.options.getScrollElement() : null;
      if (this.scrollElement !== value) {
        if ((this.cleanup(), !value)) {
          this.maybeNotify();
          return;
        }
        if (
          ((this.scrollElement = value),
          (this.targetWindow =
            this.scrollElement && `ownerDocument` in this.scrollElement
              ? this.scrollElement.ownerDocument.defaultView
              : (this.scrollElement?.window ?? null)),
          this.elementsCache.forEach((item) => {
            this.observer.observe(item);
          }),
          this.unsubs.push(
            this.options.observeElementRect(this, (arg12) => {
              this.scrollRect = arg12;
              this.maybeNotify();
            }),
          ),
          this.unsubs.push(
            this.options.observeElementOffset(this, (arg12, arg2) => {
              if (arg2 && this._intendedScrollOffset === null && arg12 === this.scrollOffset) return;
              this._intendedScrollOffset !== null &&
                Math.abs(arg12 - this._intendedScrollOffset) < 1.5 &&
                (arg12 = this._intendedScrollOffset);
              this._intendedScrollOffset = null;
              this._clampedAdjustment !== null &&
                Math.abs(arg12 - this._clampedAdjustment.maxAtWrite) >= 1.5 &&
                (this._clampedAdjustment = null);
              this.scrollAdjustments = 0;
              let scrollOffset = this.getScrollOffset();
              this.scrollDirection = arg2
                ? scrollOffset === arg12
                  ? this.scrollDirection
                  : scrollOffset < arg12
                    ? `forward`
                    : `backward`
                : null;
              this.scrollOffset = arg12;
              this.isScrolling = arg2;
              this._flushIosDeferredIfReady();
              this.scrollState && this.scheduleScrollReconcile();
              this.maybeNotify();
            }),
          ),
          `addEventListener` in this.scrollElement)
        ) {
          let scrollElement = this.scrollElement,
            handleAction = () => {
              this._iosTouching = true;
              this._iosJustTouchEnded = false;
              this._iosTouchEndTimerId !== null &&
                this.targetWindow != null &&
                (this.targetWindow.clearTimeout(this._iosTouchEndTimerId),
                (this._iosTouchEndTimerId = null));
            },
            handleAction2 = () => {
              this._iosTouching = false;
              gln() &&
                this.targetWindow != null &&
                ((this._iosJustTouchEnded = true),
                (this._iosTouchEndTimerId = this.targetWindow.setTimeout(() => {
                  this._iosJustTouchEnded = false;
                  this._iosTouchEndTimerId = null;
                  this._flushIosDeferredIfReady();
                }, 150)));
            };
          scrollElement.addEventListener(`touchstart`, handleAction, NI);
          scrollElement.addEventListener(`touchend`, handleAction2, NI);
          this.unsubs.push(() => {
            scrollElement.removeEventListener(`touchstart`, handleAction);
            scrollElement.removeEventListener(`touchend`, handleAction2);
            this._iosTouchEndTimerId !== null &&
              this.targetWindow != null &&
              (this.targetWindow.clearTimeout(this._iosTouchEndTimerId),
              (this._iosTouchEndTimerId = null));
          });
        }
        this._scrollToOffset(this.getScrollOffset(), {
          adjustments: void 0,
          behavior: void 0,
        });
      }
      let pendingScrollAnchor = this.pendingScrollAnchor;
      if (
        ((this.pendingScrollAnchor = null),
        pendingScrollAnchor && this.scrollElement && this.options.enabled)
      ) {
        let [value2, value3, value4, value5] = pendingScrollAnchor;
        value2 !== null &&
          !value4 &&
          (gln() && (this.isScrolling || this._iosTouching || this._iosJustTouchEnded)
            ? value5 !== 0 && (this._iosDeferredAdjustment += value5)
            : (this.scrollState?.behavior === `smooth` &&
                !mln(this.getScrollOffset() - value5, this.scrollState.lastTargetOffset)) ||
              this._scrollToOffset(this.getScrollOffset(), {
                adjustments: void 0,
                behavior: void 0,
              }));
        value4 &&
          this.scrollToEnd({
            behavior: value4,
          });
      }
      this._retryClampedAdjustment();
    };
    this._retryClampedAdjustment = () => {
      if (this._clampedAdjustment === null || !this.scrollElement || !this.options.enabled) return;
      let { target, maxAtWrite } = this._clampedAdjustment,
        maxScrollOffset = this.getMaxScrollOffset();
      maxScrollOffset > maxAtWrite + 0.5 &&
        ((this._clampedAdjustment =
          target > maxScrollOffset + 0.5
            ? {
                target,
                maxAtWrite: maxScrollOffset,
              }
            : null),
        this._scrollToOffset(target, {
          adjustments: void 0,
          behavior: void 0,
        }));
    };
    this._flushIosDeferredIfReady = () => {
      if (
        this._iosDeferredAdjustment === 0 ||
        this.isScrolling ||
        this._iosTouching ||
        this._iosJustTouchEnded
      )
        return;
      let scrollOffset = this.getScrollOffset(),
        maxScrollOffset = this.getMaxScrollOffset();
      if (scrollOffset < 0 || scrollOffset > maxScrollOffset) return;
      if (this._iosDeferredAdjustment < 0 && scrollOffset >= maxScrollOffset - 1) {
        this._iosDeferredAdjustment = 0;
        return;
      }
      let _iosDeferredAdjustment = this._iosDeferredAdjustment;
      this._iosDeferredAdjustment = 0;
      this._scrollToOffset(scrollOffset, {
        adjustments: (this.scrollAdjustments += _iosDeferredAdjustment),
        behavior: void 0,
      });
    };
    this.rafId = null;
    this.getSize = () =>
      this.options.enabled
        ? ((this.scrollRect = this.scrollRect ?? this.options.initialRect),
          this.scrollRect[this.options.horizontal ? `width` : `height`])
        : ((this.scrollRect = null), 0);
    this.getScrollOffset = () =>
      this.options.enabled
        ? ((this.scrollOffset =
            this.scrollOffset ??
            (typeof this.options.initialOffset == `function`
              ? this.options.initialOffset()
              : this.options.initialOffset)),
          this.scrollOffset)
        : ((this.scrollOffset = null), 0);
    this.getMeasurementOptions = jI(
      () => [
        this.options.count,
        this.options.paddingStart,
        this.options.scrollMargin,
        this.options.getItemKey,
        this.options.enabled,
        this.options.lanes,
        this.options.laneAssignmentMode,
        this.options.gap,
      ],
      (arg12, arg2, arg3, arg4, arg5, arg6, arg7, arg8) => (
        this.prevLanes !== void 0 && this.prevLanes !== arg6 && (this.lanesChangedFlag = true),
        (this.prevLanes = arg6),
        (this.pendingMin = null),
        {
          count: arg12,
          paddingStart: arg2,
          scrollMargin: arg3,
          getItemKey: arg4,
          enabled: arg5,
          lanes: arg6,
          laneAssignmentMode: arg7,
          gap: arg8,
        }
      ),
      {
        key: false,
      },
    );
    this.isIndexInRange = (arg12) => arg12 >= 0 && arg12 < this.options.count;
    this.getMeasurements = jI(
      () => [this.getMeasurementOptions(), this.itemSizeCacheVersion],
      (
        { count, paddingStart, scrollMargin, getItemKey, enabled, lanes, laneAssignmentMode, gap },
        arg2,
      ) => {
        let itemSizeCache = this.itemSizeCache;
        if (!enabled)
          return (
            (this.measurementsCache = []),
            (this._singleLaneMeasurements = null),
            this.itemSizeCache.clear(),
            this.laneAssignments.clear(),
            []
          );
        if (this.laneAssignments.size > count)
          for (let value3 of this.laneAssignments.keys())
            value3 >= count && this.laneAssignments.delete(value3);
        this.lanesChangedFlag &&
          ((this.lanesChangedFlag = false),
          (this.lanesSettling = true),
          (this.measurementsCache = []),
          (this._singleLaneMeasurements = null),
          this.itemSizeCache.clear(),
          this.laneAssignments.clear(),
          (this.pendingMin = null));
        this.measurementsCache.length === 0 &&
          !this.lanesSettling &&
          ((this.measurementsCache = this.options.initialMeasurementsCache),
          this.measurementsCache.forEach((item) => {
            this.itemSizeCache.set(item.key, item.size);
          }));
        let value = this.lanesSettling ? 0 : (this.pendingMin ?? 0);
        if (
          ((this.pendingMin = null),
          this.lanesSettling && this.measurementsCache.length === count && (this.lanesSettling = false),
          lanes === 1)
        ) {
          let value3 = count * 2,
            flat = this._singleLaneMeasurements?.flat;
          if (!flat || flat.length < value3) {
            let value6 = new Float64Array(value3);
            flat && value > 0 && value6.set(flat.subarray(0, value * 2));
            flat = value6;
          }
          let value4 = value === 0 ? Array(count) : this._singleLaneMeasurements.items.slice(),
            value5;
          if (value === 0) value5 = paddingStart + scrollMargin;
          else {
            let value6 = value - 1;
            value5 = flat[value6 * 2] + flat[value6 * 2 + 1] + gap;
          }
          for (let value6 = value; value6 < count; value6++) {
            let ownNames = getItemKey(value6);
            value4[value6] = ownNames;
            let result4 = itemSizeCache.get(ownNames),
              value7 = typeof result4 == `number` ? result4 : this.options.estimateSize(value6);
            flat[value6 * 2] = value5;
            flat[value6 * 2 + 1] = value7;
            value5 += value7 + gap;
          }
          this._singleLaneMeasurements = {
            flat,
            items: value4,
          };
          let result3 = fln(value4, flat);
          this.measurementsCache = result3;
          return result3;
        }
        let result = this.measurementsCache.slice(0, value),
          result2 = Array(lanes).fill(void 0),
          value2 = new Float64Array(lanes),
          number = 0;
        for (let number2 = 0; number2 < value; number2++) {
          let value3 = result[number2];
          value3 &&
            (result2[value3.lane] === void 0 && number++,
            (result2[value3.lane] = number2),
            (value2[value3.lane] = value3.end));
        }
        for (let value3 = value; value3 < count; value3++) {
          let ownNames = getItemKey(value3),
            result3 = this.laneAssignments.get(value3),
            value4,
            value5,
            value6 = laneAssignmentMode === `estimate` || itemSizeCache.has(ownNames);
          if (result3 !== void 0 && this.options.lanes > 1) {
            value4 = result3;
            let value9 = result2[value4],
              value10 = value9 === void 0 ? void 0 : result[value9];
            value5 = value10 ? value10.end + gap : paddingStart + scrollMargin;
          } else if (number === lanes) {
            let number2 = 0,
              value9 = value2[0],
              value10 = result2[0];
            for (let number3 = 1; number3 < lanes; number3++) {
              let value11 = value2[number3];
              (value11 < value9 || (value11 === value9 && result2[number3] < value10)) &&
                ((number2 = number3), (value9 = value11), (value10 = result2[number3]));
            }
            value4 = number2;
            value5 = value9 + gap;
            value6 && this.laneAssignments.set(value3, value4);
          } else
            ((value4 = value3 % this.options.lanes),
              (value5 = paddingStart + scrollMargin),
              value6 && this.laneAssignments.set(value3, value4));
          let result4 = itemSizeCache.get(ownNames),
            value7 = typeof result4 == `number` ? result4 : this.options.estimateSize(value3),
            value8 = value5 + value7;
          result[value3] = {
            index: value3,
            start: value5,
            size: value7,
            end: value8,
            key: ownNames,
            lane: value4,
          };
          result2[value4] === void 0 && number++;
          result2[value4] = value3;
          value2[value4] = value8;
        }
        this.measurementsCache = result;
        return result;
      },
      {
        key: false,
        debug: () => this.options.debug,
      },
    );
    this.calculateRange = jI(
      () => [this.getMeasurements(), this.getSize(), this.getScrollOffset(), this.options.lanes],
      (arg12, arg2, arg3, arg4) =>
        arg12.length === 0 || arg2 === 0
          ? ((this.range = null), null)
          : ((this.range = Aln(
              arg12,
              arg2,
              arg3,
              arg4,
              arg4 === 1 && this._singleLaneMeasurements !== null
                ? this._singleLaneMeasurements.flat
                : null,
            )),
            this.range),
      {
        key: false,
        debug: () => this.options.debug,
      },
    );
    this.getVirtualIndexes = jI(
      () => {
        let value = null,
          value2 = null,
          result = this.calculateRange();
        result && ((value = result.startIndex), (value2 = result.endIndex));
        this.maybeNotify.updateDeps([this.isScrolling, value, value2]);
        return [this.options.rangeExtractor, this.options.overscan, this.options.count, value, value2];
      },
      (arg12, arg2, arg3, arg4, arg5) =>
        arg4 === null || arg5 === null
          ? []
          : arg12({
              startIndex: arg4,
              endIndex: arg5,
              overscan: arg2,
              count: arg3,
            }),
      {
        key: false,
        debug: () => this.options.debug,
      },
    );
    this.indexFromElement = (arg12) => {
      let indexAttribute = this.options.indexAttribute,
        attribute = arg12.getAttribute(indexAttribute);
      return attribute
        ? parseInt(attribute, 10)
        : (console.warn(`Missing attribute name '${indexAttribute}={index}' on measured element.`), -1);
    };
    this.shouldMeasureDuringScroll = (arg12) => {
      if (!this.scrollState || this.scrollState.behavior !== `smooth`) return true;
      let value =
        this.scrollState.index ?? this.getVirtualItemForOffset(this.scrollState.lastTargetOffset)?.index;
      if (value !== void 0 && this.range) {
        let result = Math.max(
            this.options.overscan,
            Math.ceil((this.range.endIndex - this.range.startIndex) / 2),
          ),
          result2 = Math.max(0, value - result),
          result3 = Math.min(this.options.count - 1, value + result);
        return arg12 >= result2 && arg12 <= result3;
      }
      return true;
    };
    this.measureElement = (arg12) => {
      if (!arg12) {
        this.elementsCache.forEach((item, index) => {
          item.isConnected || (this.observer.unobserve(item), this.elementsCache.delete(index));
        });
        return;
      }
      let result = this.indexFromElement(arg12);
      if (!this.isIndexInRange(result)) return;
      let itemKey = this.options.getItemKey(result),
        result2 = this.elementsCache.get(itemKey);
      result2 !== arg12 &&
        (result2 && this.observer.unobserve(result2),
        this.observer.observe(arg12),
        this.elementsCache.set(itemKey, arg12));
      (!this.isScrolling || this.scrollState) &&
        this.shouldMeasureDuringScroll(result) &&
        this.resizeItem(result, this.options.measureElement(arg12, void 0, this));
    };
    this.resizeItem = (arg12, arg2) => {
      if (!this.isIndexInRange(arg12)) return;
      let value,
        value2,
        value3,
        flat = this._singleLaneMeasurements?.flat;
      if (this.options.lanes === 1 && flat != null)
        ((value3 = this.options.getItemKey(arg12)),
          (value2 = flat[arg12 * 2]),
          (value = flat[arg12 * 2 + 1]));
      else {
        let value6 = this.measurementsCache[arg12];
        if (!value6) return;
        value3 = value6.key;
        value2 = value6.start;
        value = value6.size;
      }
      let value4 = this.itemSizeCache.get(value3) ?? value,
        value5 = arg2 - value4;
      if (value5 !== 0) {
        let value6 =
            this.options.anchorTo === `end` &&
            this.scrollState?.behavior !== `smooth` &&
            this.getVirtualDistanceFromEnd() <= this.options.scrollEndThreshold,
          value7 = value6 ? this.getTotalSize() : 0,
          value8 = this.getScrollOffset() + this.scrollAdjustments,
          value9 = this.itemSizeCache.has(value3)
            ? value2 + value4 <= value8 && this.scrollDirection !== `backward`
            : value2 < value8,
          value10 =
            this.scrollState?.behavior !== `smooth` &&
            (this.shouldAdjustScrollPositionOnItemSizeChange === void 0
              ? value9
              : this.shouldAdjustScrollPositionOnItemSizeChange(
                  this.measurementsCache[arg12] ?? {
                    index: arg12,
                    key: value3,
                    start: value2,
                    size: value,
                    end: value2 + value,
                    lane: 0,
                  },
                  value5,
                  this,
                ));
        (this.pendingMin === null || arg12 < this.pendingMin) && (this.pendingMin = arg12);
        this.itemSizeCache.set(value3, arg2);
        this.itemSizeCacheVersion++;
        let value11 = false;
        value6
          ? (value11 = this.applyScrollAdjustment(this.getTotalSize() - value7))
          : value10 && (value11 = this.applyScrollAdjustment(value5));
        this.notify(value11);
        this._retryClampedAdjustment();
      }
    };
    this.getVirtualItems = jI(
      () => [this.getVirtualIndexes(), this.getMeasurements()],
      (arg12, arg2) => {
        let items = [];
        for (let number = 0, value = arg12.length; number < value; number++) {
          let value2 = arg2[arg12[number]];
          items.push(value2);
        }
        return items;
      },
      {
        key: false,
        debug: () => this.options.debug,
      },
    );
    this.getVirtualItemForOffset = (arg12) => {
      let measurements = this.getMeasurements();
      if (measurements.length === 0) return;
      let flat = this._singleLaneMeasurements?.flat,
        value = this.options.lanes === 1 && flat != null;
      return pln(
        measurements[
          Oln(
            0,
            measurements.length - 1,
            value ? (arg13) => flat[arg13 * 2] : (arg13) => pln(measurements[arg13]).start,
            arg12,
          )
        ],
      );
    };
    this.getMaxScrollOffset = () => {
      if (!this.scrollElement) return 0;
      if (`scrollHeight` in this.scrollElement)
        return this.options.horizontal
          ? this.scrollElement.scrollWidth - this.scrollElement.clientWidth
          : this.scrollElement.scrollHeight - this.scrollElement.clientHeight;
      {
        let documentElement = this.scrollElement.document.documentElement;
        return this.options.horizontal
          ? documentElement.scrollWidth - this.scrollElement.innerWidth
          : documentElement.scrollHeight - this.scrollElement.innerHeight;
      }
    };
    this.getVirtualDistanceFromEnd = () =>
      Math.max(this.getTotalSize() - this.getSize() - this.getScrollOffset(), 0);
    this.getDistanceFromEnd = () => Math.max(this.getMaxScrollOffset() - this.getScrollOffset(), 0);
    this.isAtEnd = (value = this.options.scrollEndThreshold) => this.getDistanceFromEnd() <= value;
    this.getOffsetForAlignment = (arg12, arg2, value = 0) => {
      if (!this.scrollElement) return 0;
      let size = this.getSize(),
        scrollOffset = this.getScrollOffset();
      arg2 === `auto` && (arg2 = arg12 >= scrollOffset + size ? `end` : `start`);
      arg2 === `center` ? (arg12 += (value - size) / 2) : arg2 === `end` && (arg12 -= size);
      let maxScrollOffset = this.getMaxScrollOffset();
      return Math.max(Math.min(maxScrollOffset, arg12), 0);
    };
    this.getOffsetForIndex = (arg12, value = `auto`) => {
      arg12 = Math.max(0, Math.min(arg12, this.options.count - 1));
      let size = this.getSize(),
        scrollOffset = this.getScrollOffset(),
        value2 = this.measurementsCache[arg12];
      if (!value2) return;
      if (value === `auto`) {
        if (value2.end >= scrollOffset + size - this.options.scrollPaddingEnd) value = `end`;
        else if (value2.start <= scrollOffset + this.options.scrollPaddingStart) value = `start`;
        else return [scrollOffset, value];
      }
      if (value === `end` && arg12 === this.options.count - 1) return [this.getMaxScrollOffset(), value];
      let value3 =
        value === `end`
          ? value2.end + this.options.scrollPaddingEnd
          : value2.start - this.options.scrollPaddingStart;
      return [this.getOffsetForAlignment(value3, value, value2.size), value];
    };
    this.scrollToOffset = (arg12, { align: value = `start`, behavior: value2 = `auto` } = {}) => {
      this._iosDeferredAdjustment = 0;
      let offsetForAlignment = this.getOffsetForAlignment(arg12, value),
        result = this.now();
      this.scrollState = {
        index: null,
        align: value,
        behavior: value2,
        startedAt: result,
        lastTargetOffset: offsetForAlignment,
        stableFrames: 0,
      };
      this._scrollToOffset(offsetForAlignment, {
        adjustments: void 0,
        behavior: value2,
      });
      this.scheduleScrollReconcile();
    };
    this.scrollToIndex = (arg12, { align: value = `auto`, behavior: value2 = `auto` } = {}) => {
      this._iosDeferredAdjustment = 0;
      arg12 = Math.max(0, Math.min(arg12, this.options.count - 1));
      let offsetForIndex = this.getOffsetForIndex(arg12, value);
      if (!offsetForIndex) return;
      let [value3, value4] = offsetForIndex,
        result = this.now();
      this.scrollState = {
        index: arg12,
        align: value4,
        behavior: value2,
        startedAt: result,
        lastTargetOffset: value3,
        stableFrames: 0,
      };
      this._scrollToOffset(value3, {
        adjustments: void 0,
        behavior: value2,
      });
      this.scheduleScrollReconcile();
    };
    this.scrollBy = (arg12, { behavior: value = `auto` } = {}) => {
      let value2 = this.getScrollOffset() + arg12,
        result = this.now();
      this.scrollState = {
        index: null,
        align: `start`,
        behavior: value,
        startedAt: result,
        lastTargetOffset: value2,
        stableFrames: 0,
      };
      this._scrollToOffset(value2, {
        adjustments: void 0,
        behavior: value,
      });
      this.scheduleScrollReconcile();
    };
    this.scrollToEnd = ({ behavior: value = `auto` } = {}) => {
      this.options.count > 0
        ? this.scrollToIndex(this.options.count - 1, {
            align: `end`,
            behavior: value,
          })
        : this.scrollToOffset(Math.max(this.getTotalSize() - this.getSize(), 0), {
            behavior: value,
          });
    };
    this.getTotalSize = () => {
      let measurements = this.getMeasurements(),
        value;
      if (measurements.length === 0) value = this.options.paddingStart;
      else if (this.options.lanes === 1) {
        let value2 = measurements.length - 1,
          flat = this._singleLaneMeasurements?.flat;
        value =
          flat == null ? (measurements[value2]?.end ?? 0) : flat[value2 * 2] + flat[value2 * 2 + 1];
      } else {
        let result = Array(this.options.lanes).fill(null),
          value2 = measurements.length - 1;
        for (; value2 >= 0 && result.some((item) => item === null); ) {
          let value3 = measurements[value2];
          result[value3.lane] === null && (result[value3.lane] = value3.end);
          value2--;
        }
        value = Math.max(...result.filter((item) => item !== null));
      }
      return Math.max(value - this.options.scrollMargin + this.options.paddingEnd, 0);
    };
    this.takeSnapshot = () => {
      let items = [];
      if (this.itemSizeCache.size === 0) return items;
      let measurements = this.getMeasurements();
      for (let value of measurements)
        value &&
          this.itemSizeCache.has(value.key) &&
          items.push({
            index: value.index,
            key: value.key,
            start: value.start,
            size: value.size,
            end: value.end,
            lane: value.lane,
          });
      return items;
    };
    this._scrollToOffset = (arg12, { adjustments, behavior }) => {
      this._intendedScrollOffset = arg12 + (adjustments ?? 0);
      this.options.scrollToFn(
        arg12,
        {
          behavior,
          adjustments,
        },
        this,
      );
    };
    this.measure = () => {
      this.pendingMin = null;
      this.itemSizeCache.clear();
      this.laneAssignments.clear();
      this.itemSizeCacheVersion++;
      this.notify(false);
    };
    this.setOptions(arg1);
  }
  applyScrollAdjustment(arg1, arg2) {
    if (arg1 === 0) return false;
    if (gln() && (this.isScrolling || this._iosTouching || this._iosJustTouchEnded))
      return ((this._iosDeferredAdjustment += arg1), false);
    {
      let value = this.getScrollOffset() + this.scrollAdjustments + arg1,
        scrollElement = this.scrollElement,
        value2 =
          scrollElement !== null && (`scrollHeight` in scrollElement || `document` in scrollElement)
            ? this.getMaxScrollOffset()
            : null;
      this._clampedAdjustment =
        value2 !== null && value > value2 + 0.5
          ? {
              target: value,
              maxAtWrite: value2,
            }
          : null;
      this._scrollToOffset(this.getScrollOffset(), {
        adjustments: (this.scrollAdjustments += arg1),
        behavior: arg2,
      });
      this.scrollOffset !== null &&
        ((this.scrollOffset += this.scrollAdjustments),
        this.scrollOffset < 0 && (this.scrollOffset = 0),
        (this.scrollAdjustments = 0));
      return true;
    }
  }
  scheduleScrollReconcile() {
    this.targetWindow
      ? (this.rafId ??= this.targetWindow.requestAnimationFrame(() => {
          this.rafId = null;
          this.reconcileScroll();
        }))
      : (this.scrollState = null);
  }
  reconcileScroll() {
    if (!this.scrollState || !this.scrollElement) return;
    if (this.now() - this.scrollState.startedAt > 5e3) {
      this.scrollState = null;
      return;
    }
    let value =
        this.scrollState.index == null
          ? void 0
          : this.getOffsetForIndex(this.scrollState.index, this.scrollState.align),
      value2 = value ? value[0] : this.scrollState.lastTargetOffset,
      value3 = value2 !== this.scrollState.lastTargetOffset;
    if (!value3 && mln(value2, this.getScrollOffset())) {
      if ((this.scrollState.stableFrames++, this.scrollState.stableFrames >= 1)) {
        this.getScrollOffset() !== value2 &&
          this._scrollToOffset(value2, {
            adjustments: void 0,
            behavior: `auto`,
          });
        this.scrollState = null;
        return;
      }
    } else if (((this.scrollState.stableFrames = 0), value3)) {
      let value4 = this.getSize() || 600,
        result = Math.abs(value2 - this.getScrollOffset()),
        value5 = this.scrollState.behavior === `smooth` && result > value4;
      this.scrollState.lastTargetOffset = value2;
      value5 || (this.scrollState.behavior = `auto`);
      this._scrollToOffset(value2, {
        adjustments: void 0,
        behavior: value5 ? `smooth` : `auto`,
      });
    }
    this.scheduleScrollReconcile();
  }
};
var Oln = (arg1, arg2, arg3, arg4) => {
  for (; arg1 <= arg2; ) {
    let value = ((arg1 + arg2) / 2) | 0,
      descriptor = arg3(value);
    if (descriptor < arg4) arg1 = value + 1;
    else if (descriptor > arg4) arg2 = value - 1;
    else return value;
  }
  return arg1 > 0 ? arg1 - 1 : 0;
};
function kln(arg1, arg2, arg3) {
  let number = 0;
  for (; number <= arg2; ) {
    let value = ((number + arg2) / 2) | 0,
      value2 = arg1[value * 2];
    if (value2 < arg3) number = value + 1;
    else if (value2 > arg3) arg2 = value - 1;
    else return value;
  }
  return number > 0 ? number - 1 : 0;
}

function Aln(arg1, arg2, arg3, arg4, arg5) {
  let value = arg1.length - 1;
  if (arg1.length <= arg4)
    return {
      startIndex: 0,
      endIndex: value,
    };
  if (arg4 === 1 && arg5 !== null) {
    let result2 = kln(arg5, value, arg3),
      value3 = result2,
      value4 = arg3 + arg2;
    for (; value3 < value && arg5[value3 * 2] + arg5[value3 * 2 + 1] < value4; ) value3++;
    return {
      startIndex: result2,
      endIndex: value3,
    };
  }
  let result = Oln(0, value, (arg12) => arg1[arg12].start, arg3),
    value2 = result;
  if (arg4 === 1) for (; value2 < value && arg1[value2].end < arg3 + arg2; ) value2++;
  else if (arg4 > 1) {
    let result2 = Array(arg4).fill(0);
    for (; value2 < value && result2.some((item) => item < arg3 + arg2); ) {
      let value3 = arg1[value2];
      result2[value3.lane] = value3.end;
      value2++;
    }
    let result3 = Array(arg4).fill(arg3 + arg2);
    for (; result >= 0 && result3.some((item) => item >= arg3); ) {
      let value3 = arg1[result];
      result3[value3.lane] = value3.start;
      result--;
    }
    result = Math.max(0, result - (result % arg4));
    value2 = Math.min(value, value2 + (arg4 - 1 - (value2 % arg4)));
  }
  return {
    startIndex: result,
    endIndex: value2,
  };
}

var jln = typeof document < `u` ? React.useLayoutEffect : React.useEffect;
function Mln({
  useFlushSync = true,
  directDomUpdates = false,
  directDomUpdatesMode = `transform`,
  ...rest
}) {
  let value = React.useReducer((arg1) => arg1 + 1, 0)[1],
    ref = React.useRef({
      enabled: directDomUpdates,
      mode: directDomUpdatesMode,
      container: null,
      lastSize: null,
      lastPositions: new WeakMap(),
      prevRange: null,
    });
  ref.current.enabled = directDomUpdates;
  ref.current.mode = directDomUpdatesMode;
  let ref2 = React.useRef(false),
    handleAction = (arg1) => {
      let value2 = ref.current;
      if (!value2.enabled || !value2.container) return;
      let totalSize = arg1.getTotalSize();
      if (totalSize !== value2.lastSize) {
        value2.lastSize = totalSize;
        let value3 = arg1.options.horizontal ? `width` : `height`;
        value2.container.style[value3] = `${totalSize}px`;
      }
    },
    handleAction2 = (arg1) => {
      let value2 = ref.current;
      if (!value2.enabled || !value2.container) return;
      handleAction(arg1);
      let value3 = !!arg1.options.horizontal,
        value4 = value2.mode === `transform`,
        value5 = value3 ? `left` : `top`,
        scrollMargin = arg1.options.scrollMargin,
        virtualItems = arg1.getVirtualItems();
      for (let value6 of virtualItems) {
        let value7 = value6.start - scrollMargin,
          result = arg1.elementsCache.get(value6.key);
        result &&
          value2.lastPositions.get(result) !== value7 &&
          (value2.lastPositions.set(result, value7),
          value4
            ? (result.style.transform = value3
                ? `translate3d(${value7}px, 0, 0)`
                : `translate3d(0, ${value7}px, 0)`)
            : (result.style[value5] = `${value7}px`));
      }
    },
    options = {
      ...rest,
      onChange: (event, arg2) => {
        var value2;
        let value3 = ref.current,
          value4 = true;
        if (value3.enabled) {
          handleAction2(event);
          let range = event.range,
            prevRange = value3.prevRange;
          value4 =
            !prevRange ||
            prevRange.isScrolling !== event.isScrolling ||
            prevRange.startIndex !== range?.startIndex ||
            prevRange.endIndex !== range?.endIndex;
          value4 &&
            (value3.prevRange = range
              ? {
                  startIndex: range.startIndex,
                  endIndex: range.endIndex,
                  isScrolling: event.isScrolling,
                }
              : null);
        }
        value4 && (useFlushSync && arg2 && !ref2.current ? (0, Dh.flushSync)(value) : value());
        (value2 = rest.onChange) == null || value2.call(rest, event, arg2);
      },
    },
    [state] = React.useState(() => {
      let value2 = new Dln(options),
        measureElement = value2.measureElement;
      value2.measureElement = (arg1) => {
        ref2.current = true;
        try {
          measureElement(arg1);
        } finally {
          ref2.current = false;
        }
      };
      return Object.assign(value2, {
        containerRef: (arg1) => {
          let value3 = ref.current;
          if (((value3.container = arg1), (value3.lastSize = null), arg1 && value3.enabled)) {
            let totalSize = value2.getTotalSize();
            value3.lastSize = totalSize;
            let value4 = value2.options.horizontal ? `width` : `height`;
            arg1.style[value4] = `${totalSize}px`;
          }
        },
      });
    });
  state.setOptions(options);
  jln(() => state._didMount(), []);
  jln(() => (handleAction(state), state._willUpdate()));
  jln(() => {
    handleAction2(state);
  });
  return state;
}

function PI(arg1) {
  return Mln({
    observeElementRect: bln,
    observeElementOffset: Cln,
    scrollToFn: Tln,
    ...arg1,
  });
}

function Nln(arg1, arg2) {
  for (let value of arg2)
    arg1.telemetry(`property-changed`, {
      property: value,
    });
}

function FI(arg1, arg2) {
  let result = arg1.scenegraph.beginUpdate();
  if (result == null) return false;
  try {
    arg2(result);
  } catch (error) {
    throw (arg1.scenegraph.rollbackBlock(result), error);
  }
  arg1.scenegraph.commitBlock(result, {
    undo: true,
  });
  Nln(arg1, result.changedProperties);
  return true;
}

export {
  DI,
  FI,
  Gcn,
  Nln,
  PI,
  ScrollContent,
  ScrollCorner,
  ScrollRoot,
  ScrollStyles,
  ScrollThumb,
  ScrollViewport,
  Scrollbar,
  Vcn,
  Ysn,
  _I,
  eln,
  ocn,
  tln,
  uln,
  vI,
  yln,
};
