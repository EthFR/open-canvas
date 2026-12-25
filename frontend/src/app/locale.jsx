import toastStyles from "../styles/toasts.css";
import { ARe, Gzt, React, TRe, Wzt, aze, dRe, jsxRuntime } from "../runtime.js";

var normalizeRichText = (arg1) =>
  React.Children.toArray(arg1).map((item, index) =>
    React.isValidElement(item) ? <React.Fragment key={index}>{item}</React.Fragment> : item,
  );
function qzt(arg1) {
  return function (arg12) {
    return arg1(normalizeRichText(arg12));
  };
}

function Jzt(arg1, arg2) {
  if (arg1 === arg2) return true;
  if (!arg1 || !arg2) return false;
  var result = Object.keys(arg1),
    result2 = Object.keys(arg2),
    value = result.length;
  if (result2.length !== value) return false;
  for (var number = 0; number < value; number++) {
    var value2 = result[number];
    if (arg1[value2] !== arg2[value2] || !Object.prototype.hasOwnProperty.call(arg2, value2))
      return false;
  }
  return true;
}

var IntlContext = React.createContext(null);
var RawIntlProvider = IntlContext.Provider;
function useIntl() {
  let context = React.useContext(IntlContext);
  Wzt(context);
  return context;
}

var Zzt = (function (arg1) {
  arg1.formatDate = `FormattedDate`;
  arg1.formatTime = `FormattedTime`;
  arg1.formatNumber = `FormattedNumber`;
  arg1.formatList = `FormattedList`;
  arg1.formatDuration = `FormattedDuration`;
  arg1.formatDisplayName = `FormattedDisplayName`;
  return arg1;
})(Zzt || {});
var Qzt = (function (arg1) {
  arg1.formatDate = `FormattedDateParts`;
  arg1.formatTime = `FormattedTimeParts`;
  arg1.formatNumber = `FormattedNumberParts`;
  arg1.formatList = `FormattedListParts`;
  return arg1;
})(Qzt || {});
function $zt(arg1) {
  let handleAction = (arg12) => {
    let intl = useIntl(),
      { value, children, ...rest } = arg12,
      value2 = typeof value == `string` ? new Date(value || 0) : value;
    return children(
      arg1 === `formatDate`
        ? intl.formatDateToParts(value2, rest)
        : intl.formatTimeToParts(value2, rest),
    );
  };
  handleAction.displayName = Qzt[arg1];
  return handleAction;
}

function createIntlComponent(arg1) {
  let handleAction = (arg12) => {
    let intl = useIntl(),
      { value, children, ...rest } = arg12,
      result = intl[arg1](value, rest);
    if (typeof children == `function`) return children(result);
    let value2 = intl.textComponent || React.Fragment;
    return jsxRuntime.jsx(value2, {
      children: result,
    });
  };
  handleAction.displayName = Zzt[arg1];
  return handleAction;
}

function eBt(arg1) {
  return (
    arg1 &&
    Object.keys(arg1).reduce((total, item) => {
      let value = arg1[item];
      total[item] = dRe(value) ? qzt(value) : value;
      return total;
    }, {})
  );
}

var tBt = (arg1, arg2, arg3, arg4, ...value) => {
  let result = ARe(arg1, arg2, arg3, eBt(arg4), ...value);
  return Array.isArray(result) ? normalizeRichText(result) : result;
};
var nBt = ({ defaultRichTextElements, ...rest }, arg2) => {
  let result = eBt(defaultRichTextElements),
    result2 = aze(
      {
        ...Gzt,
        ...rest,
        defaultRichTextElements: result,
      },
      arg2,
    ),
    options = {
      locale: result2.locale,
      timeZone: result2.timeZone,
      fallbackOnEmptyString: result2.fallbackOnEmptyString,
      formats: result2.formats,
      defaultLocale: result2.defaultLocale,
      defaultFormats: result2.defaultFormats,
      messages: result2.messages,
      onError: result2.onError,
      defaultRichTextElements: result,
    };
  return {
    ...result2,
    formatMessage: tBt.bind(null, options, result2.formatters),
    $t: tBt.bind(null, options, result2.formatters),
  };
};
function rBt(arg1, arg2) {
  let { values, ...rest } = arg1,
    { values: values2, ...rest2 } = arg2;
  return Jzt(values2, values) && Jzt(rest, rest2);
}

function MessageImpl(value) {
  let { formatMessage, textComponent = React.Fragment } = useIntl(),
    {
      id: id2,
      description,
      defaultMessage,
      values,
      children,
      tagName = textComponent,
      ignoreTag,
    } = value,
    result = formatMessage(
      {
        id: id2,
        description,
        defaultMessage,
      },
      values,
      {
        ignoreTag,
      },
    );
  return typeof children == `function` ? (
    children(Array.isArray(result) ? result : [result])
  ) : tagName ? (
    jsxRuntime.jsx(tagName, {
      children: result,
    })
  ) : (
    <jsxRuntime.Fragment>{result}</jsxRuntime.Fragment>
  );
}

MessageImpl.displayName = `FormattedMessage`;
var FormattedMessage = React.memo(MessageImpl, rBt);
FormattedMessage.displayName = `MemoizedFormattedMessage`;
function aBt(arg1) {
  return {
    locale: arg1.locale,
    timeZone: arg1.timeZone,
    fallbackOnEmptyString: arg1.fallbackOnEmptyString,
    formats: arg1.formats,
    textComponent: arg1.textComponent,
    messages: arg1.messages,
    defaultLocale: arg1.defaultLocale,
    defaultFormats: arg1.defaultFormats,
    onError: arg1.onError,
    onWarn: arg1.onWarn,
    wrapRichTextChunksInFragment: arg1.wrapRichTextChunksInFragment,
    defaultRichTextElements: arg1.defaultRichTextElements,
  };
}

function IntlProviderImpl(value) {
  let ref = React.useRef(TRe()),
    ref2 = React.useRef(void 0),
    ref3 = React.useRef(void 0),
    options = {};
  for (let value2 in value) value[value2] !== void 0 && (options[value2] = value[value2]);
  let result = aBt({
    ...Gzt,
    ...options,
  });
  (ref2.current && Jzt(ref2.current, result)) ||
    ((ref2.current = result), (ref3.current = nBt(result, ref.current)));
  Wzt(ref3.current);
  return <RawIntlProvider value={ref3.current}>{value.children}</RawIntlProvider>;
}

IntlProviderImpl.displayName = `IntlProvider`;
var IntlProvider = IntlProviderImpl;
function Xj(arg1, arg2) {
  return arg1;
}

(createIntlComponent(`formatDate`), createIntlComponent(`formatTime`));
var FormattedNumber = createIntlComponent(`formatNumber`);
(createIntlComponent(`formatDuration`),
  createIntlComponent(`formatList`),
  createIntlComponent(`formatDisplayName`),
  $zt(`formatDate`),
  $zt(`formatTime`));
function lBt(arg1) {
  if (!arg1 || typeof document > `u`) return;
  let value = document.head || document.getElementsByTagName(`head`)[0],
    result = document.createElement(`style`);
  result.type = `text/css`;
  value.appendChild(result);
  result.styleSheet
    ? (result.styleSheet.cssText = arg1)
    : result.appendChild(document.createTextNode(arg1));
}

var uBt = (arg1) => {
  switch (arg1) {
    case `success`:
      return pBt;
    case `info`:
      return hBt;
    case `warning`:
      return mBt;
    case `error`:
      return gBt;
    default:
      return null;
  }
};
var dBt = Array(12).fill(0);
var fBt = ({ visible, className }) =>
  React.createElement(
    `div`,
    {
      className: [`sonner-loading-wrapper`, className].filter(Boolean).join(` `),
      "data-visible": visible,
    },
    React.createElement(
      `div`,
      {
        className: `sonner-spinner`,
      },
      dBt.map((item, index) =>
        React.createElement(`div`, {
          className: `sonner-loading-bar`,
          key: `spinner-bar-${index}`,
        }),
      ),
    ),
  );
var pBt = React.createElement(
  `svg`,
  {
    xmlns: `http://www.w3.org/2000/svg`,
    viewBox: `0 0 20 20`,
    fill: `currentColor`,
    height: `20`,
    width: `20`,
  },
  React.createElement(`path`, {
    fillRule: `evenodd`,
    d: `M10 18a8 8 0 100-16 8 8 0 000 16zm3.857-9.809a.75.75 0 00-1.214-.882l-3.483 4.79-1.88-1.88a.75.75 0 10-1.06 1.061l2.5 2.5a.75.75 0 001.137-.089l4-5.5z`,
    clipRule: `evenodd`,
  }),
);
var mBt = React.createElement(
  `svg`,
  {
    xmlns: `http://www.w3.org/2000/svg`,
    viewBox: `0 0 24 24`,
    fill: `currentColor`,
    height: `20`,
    width: `20`,
  },
  React.createElement(`path`, {
    fillRule: `evenodd`,
    d: `M9.401 3.003c1.155-2 4.043-2 5.197 0l7.355 12.748c1.154 2-.29 4.5-2.599 4.5H4.645c-2.309 0-3.752-2.5-2.598-4.5L9.4 3.003zM12 8.25a.75.75 0 01.75.75v3.75a.75.75 0 01-1.5 0V9a.75.75 0 01.75-.75zm0 8.25a.75.75 0 100-1.5.75.75 0 000 1.5z`,
    clipRule: `evenodd`,
  }),
);
var hBt = React.createElement(
  `svg`,
  {
    xmlns: `http://www.w3.org/2000/svg`,
    viewBox: `0 0 20 20`,
    fill: `currentColor`,
    height: `20`,
    width: `20`,
  },
  React.createElement(`path`, {
    fillRule: `evenodd`,
    d: `M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a.75.75 0 000 1.5h.253a.25.25 0 01.244.304l-.459 2.066A1.75 1.75 0 0010.747 15H11a.75.75 0 000-1.5h-.253a.25.25 0 01-.244-.304l.459-2.066A1.75 1.75 0 009.253 9H9z`,
    clipRule: `evenodd`,
  }),
);
var gBt = React.createElement(
  `svg`,
  {
    xmlns: `http://www.w3.org/2000/svg`,
    viewBox: `0 0 20 20`,
    fill: `currentColor`,
    height: `20`,
    width: `20`,
  },
  React.createElement(`path`, {
    fillRule: `evenodd`,
    d: `M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-8-5a.75.75 0 01.75.75v4.5a.75.75 0 01-1.5 0v-4.5A.75.75 0 0110 5zm0 10a1 1 0 100-2 1 1 0 000 2z`,
    clipRule: `evenodd`,
  }),
);
var _Bt = React.createElement(
  `svg`,
  {
    xmlns: `http://www.w3.org/2000/svg`,
    width: `12`,
    height: `12`,
    viewBox: `0 0 24 24`,
    fill: `none`,
    stroke: `currentColor`,
    strokeWidth: `1.5`,
    strokeLinecap: `round`,
    strokeLinejoin: `round`,
  },
  React.createElement(`line`, {
    x1: `18`,
    y1: `6`,
    x2: `6`,
    y2: `18`,
  }),
  React.createElement(`line`, {
    x1: `6`,
    y1: `6`,
    x2: `18`,
    y2: `18`,
  }),
);
var vBt = () => {
  let [state, setState] = React.useState(document.hidden);
  React.useEffect(() => {
    let handleAction = () => {
      setState(document.hidden);
    };
    document.addEventListener(`visibilitychange`, handleAction);
    return () => window.removeEventListener(`visibilitychange`, handleAction);
  }, []);
  return state;
};
var yBt = 1;
var Zj = new (class {
  constructor() {
    this.subscribe = (arg1) => (
      this.subscribers.push(arg1),
      () => {
        let result = this.subscribers.indexOf(arg1);
        this.subscribers.splice(result, 1);
      }
    );
    this.publish = (arg1) => {
      this.subscribers.forEach((item) => item(arg1));
    };
    this.addToast = (arg1) => {
      this.publish(arg1);
      this.toasts = [...this.toasts, arg1];
    };
    this.create = (arg1) => {
      let { message, ...rest } = arg1,
        value = typeof arg1?.id == `number` || arg1.id?.length > 0 ? arg1.id : yBt++,
        result = this.toasts.find((item) => item.id === value),
        value2 = arg1.dismissible === void 0 || arg1.dismissible;
      this.dismissedToasts.has(value) && this.dismissedToasts.delete(value);
      result
        ? (this.toasts = this.toasts.map((item) =>
            item.id === value
              ? (this.publish({
                  ...item,
                  ...arg1,
                  id: value,
                  title: message,
                }),
                {
                  ...item,
                  ...arg1,
                  id: value,
                  dismissible: value2,
                  title: message,
                })
              : item,
          ))
        : this.addToast({
            title: message,
            ...rest,
            dismissible: value2,
            id: value,
          });
      return value;
    };
    this.dismiss = (arg1) => (
      arg1
        ? (this.dismissedToasts.add(arg1),
          requestAnimationFrame(() =>
            this.subscribers.forEach((item) =>
              item({
                id: arg1,
                dismiss: true,
              }),
            ),
          ))
        : this.toasts.forEach((item) => {
            this.subscribers.forEach((item2) =>
              item2({
                id: item.id,
                dismiss: true,
              }),
            );
          }),
      arg1
    );
    this.message = (arg1, arg2) =>
      this.create({
        ...arg2,
        message: arg1,
      });
    this.error = (arg1, arg2) =>
      this.create({
        ...arg2,
        message: arg1,
        type: `error`,
      });
    this.success = (arg1, arg2) =>
      this.create({
        ...arg2,
        type: `success`,
        message: arg1,
      });
    this.info = (arg1, arg2) =>
      this.create({
        ...arg2,
        type: `info`,
        message: arg1,
      });
    this.warning = (arg1, arg2) =>
      this.create({
        ...arg2,
        type: `warning`,
        message: arg1,
      });
    this.loading = (arg1, arg2) =>
      this.create({
        ...arg2,
        type: `loading`,
        message: arg1,
      });
    this.promise = (arg1, arg2) => {
      if (!arg2) return;
      let value;
      arg2.loading !== void 0 &&
        (value = this.create({
          ...arg2,
          promise: arg1,
          type: `loading`,
          message: arg2.loading,
          description: typeof arg2.description == `function` ? void 0 : arg2.description,
        }));
      let result = Promise.resolve(arg1 instanceof Function ? arg1() : arg1),
        value2 = value !== void 0,
        value3,
        result2 = result
          .then(async (result3) => {
            if (((value3 = [`resolve`, result3]), React.isValidElement(result3)))
              ((value2 = false),
                this.create({
                  id: value,
                  type: `default`,
                  message: result3,
                }));
            else if (xBt(result3) && !result3.ok) {
              value2 = false;
              let value4 =
                  typeof arg2.error == `function`
                    ? await arg2.error(`HTTP error! status: ${result3.status}`)
                    : arg2.error,
                value5 =
                  typeof arg2.description == `function`
                    ? await arg2.description(`HTTP error! status: ${result3.status}`)
                    : arg2.description,
                value6 =
                  typeof value4 == `object` && !React.isValidElement(value4)
                    ? value4
                    : {
                        message: value4,
                      };
              this.create({
                id: value,
                type: `error`,
                description: value5,
                ...value6,
              });
            } else if (result3 instanceof Error) {
              value2 = false;
              let value4 = typeof arg2.error == `function` ? await arg2.error(result3) : arg2.error,
                value5 =
                  typeof arg2.description == `function`
                    ? await arg2.description(result3)
                    : arg2.description,
                value6 =
                  typeof value4 == `object` && !React.isValidElement(value4)
                    ? value4
                    : {
                        message: value4,
                      };
              this.create({
                id: value,
                type: `error`,
                description: value5,
                ...value6,
              });
            } else if (arg2.success !== void 0) {
              value2 = false;
              let value4 =
                  typeof arg2.success == `function` ? await arg2.success(result3) : arg2.success,
                value5 =
                  typeof arg2.description == `function`
                    ? await arg2.description(result3)
                    : arg2.description,
                value6 =
                  typeof value4 == `object` && !React.isValidElement(value4)
                    ? value4
                    : {
                        message: value4,
                      };
              this.create({
                id: value,
                type: `success`,
                description: value5,
                ...value6,
              });
            }
          })
          .catch(async (error) => {
            if (((value3 = [`reject`, error]), arg2.error !== void 0)) {
              value2 = false;
              let value4 = typeof arg2.error == `function` ? await arg2.error(error) : arg2.error,
                value5 =
                  typeof arg2.description == `function`
                    ? await arg2.description(error)
                    : arg2.description,
                value6 =
                  typeof value4 == `object` && !React.isValidElement(value4)
                    ? value4
                    : {
                        message: value4,
                      };
              this.create({
                id: value,
                type: `error`,
                description: value5,
                ...value6,
              });
            }
          })
          .finally(() => {
            value2 && (this.dismiss(value), (value = void 0));
            arg2.finally == null || arg2.finally.call(arg2);
          }),
        handleAction = () =>
          new Promise((arg12, arg22) =>
            result2
              .then(() => (value3[0] === `reject` ? arg22(value3[1]) : arg12(value3[1])))
              .catch(arg22),
          );
      return typeof value != `string` && typeof value != `number`
        ? {
            unwrap: handleAction,
          }
        : Object.assign(value, {
            unwrap: handleAction,
          });
    };
    this.custom = (arg1, arg2) => {
      let value = arg2?.id || yBt++;
      this.create({
        jsx: arg1(value),
        id: value,
        ...arg2,
      });
      return value;
    };
    this.getActiveToasts = () => this.toasts.filter((item) => !this.dismissedToasts.has(item.id));
    this.subscribers = [];
    this.toasts = [];
    this.dismissedToasts = new Set();
  }
})();
var bBt = (arg1, arg2) => {
  let value = arg2?.id || yBt++;
  Zj.addToast({
    title: arg1,
    ...arg2,
    id: value,
  });
  return value;
};
var xBt = (arg1) =>
  arg1 &&
  typeof arg1 == `object` &&
  `ok` in arg1 &&
  typeof arg1.ok == `boolean` &&
  `status` in arg1 &&
  typeof arg1.status == `number`;
var Qj = Object.assign(
  bBt,
  {
    success: Zj.success,
    info: Zj.info,
    warning: Zj.warning,
    error: Zj.error,
    custom: Zj.custom,
    message: Zj.message,
    promise: Zj.promise,
    dismiss: Zj.dismiss,
    loading: Zj.loading,
  },
  {
    getHistory: () => Zj.toasts,
    getToasts: () => Zj.getActiveToasts(),
  },
);
lBt(
  toastStyles,
);
function $j(arg1) {
  return arg1.label !== void 0;
}

var SBt = 3;
var CBt = `24px`;
var wBt = `16px`;
var TBt = 4e3;
var EBt = 356;
var DBt = 14;
var OBt = 45;
var kBt = 200;
function eM(...value) {
  return value.filter(Boolean).join(` `);
}

function ABt(arg1) {
  let [value, value2] = arg1.split(`-`),
    items = [];
  value && items.push(value);
  value2 && items.push(value2);
  return items;
}

var jBt = (arg1) => {
  let {
      invert,
      toast,
      unstyled,
      interacting,
      setHeights,
      visibleToasts,
      heights,
      index,
      toasts,
      expanded,
      removeToast,
      defaultRichColors,
      closeButton,
      style,
      cancelButtonStyle,
      actionButtonStyle,
      className = ``,
      descriptionClassName = ``,
      duration,
      position,
      gap,
      expandByDefault,
      classNames: classNames2,
      icons,
      closeButtonAriaLabel = `Close toast`,
    } = arg1,
    [state, setState] = React.useState(null),
    [state2, setState2] = React.useState(null),
    [state3, setState3] = React.useState(false),
    [state4, setState4] = React.useState(false),
    [state5, setState5] = React.useState(false),
    [state6, setState6] = React.useState(false),
    [state7, setState7] = React.useState(false),
    [state8, setState8] = React.useState(0),
    [state9, setState9] = React.useState(0),
    ref = React.useRef(toast.duration || duration || TBt),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    value = index === 0,
    value2 = index + 1 <= visibleToasts,
    type = toast.type,
    value3 = toast.dismissible !== false,
    value4 = toast.className || ``,
    value5 = toast.descriptionClassName || ``,
    memo = React.useMemo(
      () => heights.findIndex((item) => item.toastId === toast.id) || 0,
      [heights, toast.id],
    ),
    memo2 = React.useMemo(() => toast.closeButton ?? closeButton, [toast.closeButton, closeButton]),
    memo3 = React.useMemo(() => toast.duration || duration || TBt, [toast.duration, duration]),
    ref4 = React.useRef(0),
    ref5 = React.useRef(0),
    ref6 = React.useRef(0),
    ref7 = React.useRef(null),
    [value6, value7] = position.split(`-`),
    memo4 = React.useMemo(
      () => heights.reduce((total, item, index2) => (index2 >= memo ? total : total + item.height), 0),
      [heights, memo],
    ),
    result = vBt(),
    value8 = toast.invert || invert,
    value9 = type === `loading`;
  ref5.current = React.useMemo(() => memo * gap + memo4, [memo, memo4]);
  React.useEffect(() => {
    ref.current = memo3;
  }, [memo3]);
  React.useEffect(() => {
    setState3(true);
  }, []);
  React.useEffect(() => {
    let value11 = ref3.current;
    if (value11) {
      let height = value11.getBoundingClientRect().height;
      setState9(height);
      setHeights((arg12) => [
        {
          toastId: toast.id,
          height,
          position: toast.position,
        },
        ...arg12,
      ]);
      return () => setHeights((arg12) => arg12.filter((item) => item.toastId !== toast.id));
    }
  }, [setHeights, toast.id]);
  React.useLayoutEffect(() => {
    if (!state3) return;
    let value11 = ref3.current,
      height = value11.style.height;
    value11.style.height = `auto`;
    let height2 = value11.getBoundingClientRect().height;
    value11.style.height = height;
    setState9(height2);
    setHeights((arg12) =>
      arg12.find((item) => item.toastId === toast.id)
        ? arg12.map((item) =>
            item.toastId === toast.id
              ? {
                  ...item,
                  height: height2,
                }
              : item,
          )
        : [
            {
              toastId: toast.id,
              height: height2,
              position: toast.position,
            },
            ...arg12,
          ],
    );
  }, [
    state3,
    toast.title,
    toast.description,
    setHeights,
    toast.id,
    toast.jsx,
    toast.action,
    toast.cancel,
  ]);
  let callback = React.useCallback(() => {
    setState4(true);
    setState8(ref5.current);
    setHeights((arg12) => arg12.filter((item) => item.toastId !== toast.id));
    setTimeout(() => {
      removeToast(toast);
    }, kBt);
  }, [toast, removeToast, setHeights, ref5]);
  React.useEffect(() => {
    if ((toast.promise && type === `loading`) || toast.duration === 1 / 0 || toast.type === `loading`)
      return;
    let value11;
    expanded || interacting || result
      ? (() => {
          if (ref6.current < ref4.current) {
            let value12 = new Date().getTime() - ref4.current;
            ref.current -= value12;
          }
          ref6.current = new Date().getTime();
        })()
      : ref.current !== 1 / 0 &&
        ((ref4.current = new Date().getTime()),
        (value11 = setTimeout(() => {
          toast.onAutoClose == null || toast.onAutoClose.call(toast, toast);
          callback();
        }, ref.current)));
    return () => clearTimeout(value11);
  }, [expanded, interacting, toast, type, result, callback]);
  React.useEffect(() => {
    toast.delete && (callback(), toast.onDismiss == null || toast.onDismiss.call(toast, toast));
  }, [callback, toast.delete]);
  function handleAction() {
    return icons?.loading
      ? React.createElement(
          `div`,
          {
            className: eM(classNames2?.loader, toast?.classNames?.loader, `sonner-loader`),
            "data-visible": type === `loading`,
          },
          icons.loading,
        )
      : React.createElement(fBt, {
          className: eM(classNames2?.loader, toast?.classNames?.loader),
          visible: type === `loading`,
        });
  }
  let value10 = toast.icon || icons?.[type] || uBt(type);
  return React.createElement(
    `li`,
    {
      tabIndex: 0,
      ref: ref3,
      className: eM(
        className,
        value4,
        classNames2?.toast,
        toast?.classNames?.toast,
        classNames2?.default,
        classNames2?.[type],
        toast?.classNames?.[type],
      ),
      "data-sonner-toast": ``,
      "data-rich-colors": toast.richColors ?? defaultRichColors,
      "data-styled": !(toast.jsx || toast.unstyled || unstyled),
      "data-mounted": state3,
      "data-promise": !!toast.promise,
      "data-swiped": state7,
      "data-removed": state4,
      "data-visible": value2,
      "data-y-position": value6,
      "data-x-position": value7,
      "data-index": index,
      "data-front": value,
      "data-swiping": state5,
      "data-dismissible": value3,
      "data-type": type,
      "data-invert": value8,
      "data-swipe-out": state6,
      "data-swipe-direction": state2,
      "data-expanded": !!(expanded || (expandByDefault && state3)),
      "data-testid": toast.testId,
      style: {
        "--index": index,
        "--toasts-before": index,
        "--z-index": toasts.length - index,
        "--offset": `${state4 ? state8 : ref5.current}px`,
        "--initial-height": expandByDefault ? `auto` : `${state9}px`,
        ...style,
        ...toast.style,
      },
      onDragEnd: () => {
        setState5(false);
        setState(null);
        ref7.current = null;
      },
      onPointerDown: (event) => {
        event.button !== 2 &&
          !value9 &&
          value3 &&
          ((ref2.current = new Date()),
          setState8(ref5.current),
          event.target.setPointerCapture(event.pointerId),
          event.target.tagName !== `BUTTON` &&
            (setState5(true),
            (ref7.current = {
              x: event.clientX,
              y: event.clientY,
            })));
      },
      onPointerUp: () => {
        if (state6 || !value3) return;
        ref7.current = null;
        let result2 = Number(
            ref3.current?.style.getPropertyValue(`--swipe-amount-x`).replace(`px`, ``) || 0,
          ),
          result3 = Number(
            ref3.current?.style.getPropertyValue(`--swipe-amount-y`).replace(`px`, ``) || 0,
          ),
          value11 = new Date().getTime() - ref2.current?.getTime(),
          value12 = state === `x` ? result2 : result3,
          value13 = Math.abs(value12) / value11;
        if (Math.abs(value12) >= OBt || value13 > 0.11)
          (setState8(ref5.current),
            toast.onDismiss == null || toast.onDismiss.call(toast, toast),
            setState2(state === `x` ? (result2 > 0 ? `right` : `left`) : result3 > 0 ? `down` : `up`),
            callback(),
            setState6(true));
        else {
          var value14, value15;
          (value14 = ref3.current) == null || value14.style.setProperty(`--swipe-amount-x`, `0px`);
          (value15 = ref3.current) == null || value15.style.setProperty(`--swipe-amount-y`, `0px`);
          setState7(false);
          setState5(false);
          setState(null);
        }
      },
      onPointerMove: (event) => {
        var value11, value12;
        if (!ref7.current || !value3 || window.getSelection()?.toString().length > 0) return;
        let value13 = event.clientY - ref7.current.y,
          value14 = event.clientX - ref7.current.x,
          value15 = arg1.swipeDirections ?? ABt(position);
        !state &&
          (Math.abs(value14) > 1 || Math.abs(value13) > 1) &&
          setState(Math.abs(value14) > Math.abs(value13) ? `x` : `y`);
        let options = {
            x: 0,
            y: 0,
          },
          handleAction2 = (arg12) => 1 / (1.5 + Math.abs(arg12) / 20);
        if (state === `y`) {
          if (value15.includes(`top`) || value15.includes(`bottom`)) {
            if ((value15.includes(`top`) && value13 < 0) || (value15.includes(`bottom`) && value13 > 0))
              options.y = value13;
            else {
              let value16 = value13 * handleAction2(value13);
              options.y = Math.abs(value16) < Math.abs(value13) ? value16 : value13;
            }
          }
        } else if (state === `x` && (value15.includes(`left`) || value15.includes(`right`))) {
          if ((value15.includes(`left`) && value14 < 0) || (value15.includes(`right`) && value14 > 0))
            options.x = value14;
          else {
            let value16 = value14 * handleAction2(value14);
            options.x = Math.abs(value16) < Math.abs(value14) ? value16 : value14;
          }
        }
        (Math.abs(options.x) > 0 || Math.abs(options.y) > 0) && setState7(true);
        (value11 = ref3.current) == null ||
          value11.style.setProperty(`--swipe-amount-x`, `${options.x}px`);
        (value12 = ref3.current) == null ||
          value12.style.setProperty(`--swipe-amount-y`, `${options.y}px`);
      },
    },
    memo2 && !toast.jsx && type !== `loading`
      ? React.createElement(
          `button`,
          {
            "aria-label": closeButtonAriaLabel,
            "data-disabled": value9,
            "data-close-button": true,
            onClick:
              value9 || !value3
                ? () => {}
                : () => {
                    callback();
                    toast.onDismiss == null || toast.onDismiss.call(toast, toast);
                  },
            className: eM(classNames2?.closeButton, toast?.classNames?.closeButton),
          },
          icons?.close ?? _Bt,
        )
      : null,
    (type || toast.icon || toast.promise) &&
      toast.icon !== null &&
      (icons?.[type] !== null || toast.icon)
      ? React.createElement(
          `div`,
          {
            "data-icon": ``,
            className: eM(classNames2?.icon, toast?.classNames?.icon),
          },
          toast.promise || (toast.type === `loading` && !toast.icon)
            ? toast.icon || handleAction()
            : null,
          toast.type === `loading` ? null : value10,
        )
      : null,
    React.createElement(
      `div`,
      {
        "data-content": ``,
        className: eM(classNames2?.content, toast?.classNames?.content),
      },
      React.createElement(
        `div`,
        {
          "data-title": ``,
          className: eM(classNames2?.title, toast?.classNames?.title),
        },
        toast.jsx ? toast.jsx : typeof toast.title == `function` ? toast.title() : toast.title,
      ),
      toast.description
        ? React.createElement(
            `div`,
            {
              "data-description": ``,
              className: eM(
                descriptionClassName,
                value5,
                classNames2?.description,
                toast?.classNames?.description,
              ),
            },
            typeof toast.description == `function` ? toast.description() : toast.description,
          )
        : null,
    ),
    React.isValidElement(toast.cancel)
      ? toast.cancel
      : toast.cancel && $j(toast.cancel)
        ? React.createElement(
            `button`,
            {
              "data-button": true,
              "data-cancel": true,
              style: toast.cancelButtonStyle || cancelButtonStyle,
              onClick: (event) => {
                $j(toast.cancel) &&
                  value3 &&
                  (toast.cancel.onClick == null || toast.cancel.onClick.call(toast.cancel, event),
                  callback());
              },
              className: eM(classNames2?.cancelButton, toast?.classNames?.cancelButton),
            },
            toast.cancel.label,
          )
        : null,
    React.isValidElement(toast.action)
      ? toast.action
      : toast.action && $j(toast.action)
        ? React.createElement(
            `button`,
            {
              "data-button": true,
              "data-action": true,
              style: toast.actionButtonStyle || actionButtonStyle,
              onClick: (event) => {
                $j(toast.action) &&
                  (toast.action.onClick == null || toast.action.onClick.call(toast.action, event),
                  event.defaultPrevented || callback());
              },
              className: eM(classNames2?.actionButton, toast?.classNames?.actionButton),
            },
            toast.action.label,
          )
        : null,
  );
};
function MBt() {
  if (typeof window > `u` || typeof document > `u`) return `ltr`;
  let attribute = document.documentElement.getAttribute(`dir`);
  return attribute === `auto` || !attribute
    ? window.getComputedStyle(document.documentElement).direction
    : attribute;
}

function NBt(arg1, arg2) {
  let options = {};
  [arg1, arg2].forEach((item, index) => {
    let value = index === 1,
      value2 = value ? `--mobile-offset` : `--offset`,
      value3 = value ? wBt : CBt;
    function handleAction(arg12) {
      [`top`, `right`, `bottom`, `left`].forEach((item2) => {
        options[`${value2}-${item2}`] = typeof arg12 == `number` ? `${arg12}px` : arg12;
      });
    }
    typeof item == `number` || typeof item == `string`
      ? handleAction(item)
      : typeof item == `object`
        ? [`top`, `right`, `bottom`, `left`].forEach((item2) => {
            item[item2] === void 0
              ? (options[`${value2}-${item2}`] = value3)
              : (options[`${value2}-${item2}`] =
                  typeof item[item2] == `number` ? `${item[item2]}px` : item[item2]);
          })
        : handleAction(value3);
  });
  return options;
}

export {
  DBt,
  EBt,
  FormattedMessage,
  FormattedNumber,
  IntlProvider,
  MBt,
  NBt,
  Qj,
  SBt,
  Xj,
  Zj,
  jBt,
  useIntl,
};
