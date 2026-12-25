import { $g, Kh, React, classNames, h_, mg, mh, oD, ph, uh, v_, vh } from "../runtime.js";

var AvatarContext = React.createContext(void 0);
function Gon() {
  let context = React.useContext(AvatarContext);
  if (context === void 0) throw Error(mh(13));
  return context;
}

var Kon = {
  imageLoadingStatus: () => null,
};
var AvatarRoot = React.forwardRef(function (value, ref) {
  let { className, render, style, ...rest } = value,
    [imageLoadingStatus, setImageLoadingStatus] = React.useState(`idle`),
    options = {
      imageLoadingStatus,
    },
    memo = React.useMemo(
      () => ({
        imageLoadingStatus,
        setImageLoadingStatus,
      }),
      [imageLoadingStatus, setImageLoadingStatus],
    ),
    result = $g(`span`, value, {
      state: options,
      ref,
      props: rest,
      stateAttributesMapping: Kon,
    });
  return <AvatarContext.Provider value={memo}>{result}</AvatarContext.Provider>;
});
function Jon(arg1, { referrerPolicy, crossOrigin, sizes, srcSet }, arg3) {
  let state = React.useState(`idle`),
    value = state[1];
  ph(() => {
    if (!arg3) return uh;
    if (!arg1 && !srcSet) return (value(`error`), uh);
    let value2 = true,
      image = new window.Image(),
      handleAction = (arg12) => () => {
        value2 && value(arg12);
      };
    value(`loading`);
    image.onload = handleAction(`loaded`);
    image.onerror = handleAction(`error`);
    referrerPolicy && (image.referrerPolicy = referrerPolicy);
    image.crossOrigin = crossOrigin ?? null;
    sizes && (image.sizes = sizes);
    srcSet && (image.srcset = srcSet);
    arg1 && (image.src = arg1);
    image.complete && value(image.naturalWidth > 0 ? `loaded` : `error`);
    return () => {
      value2 = false;
    };
  }, [arg3, arg1, srcSet, sizes, crossOrigin, referrerPolicy, value]);
  return state;
}

var Yon = {
  ...Kon,
  ...Kh,
};
var AvatarImage = React.forwardRef(function (value, ref) {
  let {
      className,
      render,
      onLoadingStatusChange,
      keepMounted = false,
      style,
      sizes,
      srcSet,
      src,
      ...rest
    } = value,
    { setImageLoadingStatus } = Gon(),
    [value2, value3] = Jon(src, value, !keepMounted),
    value4 = value2 === `loaded`,
    { mounted, transitionStatus, setMounted } = h_(value4),
    ref2 = React.useRef(null),
    ref3 = React.useRef(true);
  ph(() => {
    if (!keepMounted) return;
    let value7 = ref3.current;
    ref3.current = false;
    let value8 = ref2.current;
    if (!value8) return;
    if (!value8.complete) {
      value3(`loading`);
      return;
    }
    let value9 = value8.naturalWidth > 0 ? `loaded` : `error`;
    value3(value9);
    value9 === `loaded` && value7 && setMounted(true);
  }, [
    keepMounted,
    src,
    srcSet,
    sizes,
    rest.crossOrigin,
    rest.referrerPolicy,
    render,
    value3,
    setMounted,
  ]);
  let value5 = keepMounted
      ? {
          "data-loading": value2 === `loading` ? `` : void 0,
          "data-error": value2 === `error` ? `` : void 0,
          "aria-hidden": value2 !== `loaded` || void 0,
          onLoad() {
            value3(`loaded`);
          },
          onError() {
            value3(`error`);
          },
        }
      : void 0,
    result = mg((arg1) => {
      onLoadingStatusChange?.(arg1);
      setImageLoadingStatus(arg1);
    });
  ph(() => {
    value2 !== `idle` && result(value2);
  }, [value2, result]);
  ph(() => () => setImageLoadingStatus(`idle`), [setImageLoadingStatus]);
  v_({
    enabled: !value4,
    open: value4,
    ref: ref2,
    onComplete() {
      value4 || setMounted(false);
    },
  });
  let options = {
      imageLoadingStatus: value2,
      transitionStatus: keepMounted && transitionStatus === `ending` ? void 0 : transitionStatus,
    },
    value6 = keepMounted || mounted,
    options2 = {};
  sizes !== void 0 && (options2.sizes = sizes);
  srcSet !== void 0 && (options2.srcSet = srcSet);
  src !== void 0 && (options2.src = src);
  let result2 = $g(`img`, value, {
    state: options,
    ref: [ref, ref2],
    props: [value5, rest, options2],
    stateAttributesMapping: Yon,
    enabled: value6,
  });
  return value6 ? result2 : null;
});
var AvatarFallback = React.forwardRef(function (value, ref) {
  let { className, render, delay = 0, style, ...rest } = value,
    { imageLoadingStatus } = Gon(),
    [state, setState] = React.useState(delay === 0),
    result = vh();
  React.useEffect(
    () => (delay > 0 ? result.start(delay, () => setState(true)) : setState(true), result.clear),
    [result, delay],
  );
  return $g(`span`, value, {
    state: {
      imageLoadingStatus,
    },
    ref,
    props: rest,
    stateAttributesMapping: Kon,
    enabled: imageLoadingStatus !== `loaded` && (delay === 0 || state),
  });
});
function Qon(arg1) {
  let result = arg1.trim();
  return result ? result[0].toUpperCase() : `?`;
}

function Avatar({ name, src, className }) {
  return (
    <AvatarRoot
      className={classNames(
        `relative flex size-5 shrink-0 items-center justify-center overflow-hidden rounded-full bg-foreground/65 font-semibold text-background select-none`,
        className,
      )}
      aria-hidden
    >
      {src == null ? null : <AvatarImage src={src} alt={name} className="size-full object-cover" />}
      <AvatarFallback className="flex size-full items-center justify-center">{Qon(name)}</AvatarFallback>
    </AvatarRoot>
  );
}

var $on = `pen.shareAccessRecentEmails.v1`;
var esn = 3;
function tsn(arg1) {
  return arg1.trim().toLowerCase();
}

function nsn() {
  try {
    let item = localStorage.getItem($on);
    if (!item) return [];
    let result = JSON.parse(item);
    if (!Array.isArray(result)) return [];
    let items = [];
    for (let value of result) {
      if (typeof value != `string`) continue;
      let result2 = tsn(value);
      if (result2 && !items.includes(result2) && (items.push(result2), items.length >= esn)) break;
    }
    return items;
  } catch {
    return [];
  }
}

function rsn(arg1) {
  let result = tsn(arg1);
  if (!result) return nsn();
  let result2 = [result, ...nsn().filter((item) => item !== result)].slice(0, esn);
  try {
    localStorage.setItem($on, JSON.stringify(result2));
  } catch {}
  return result2;
}

var isn = /^[a-z0-9.-]+\.[a-z]{2,}$/i;
function asn(arg1) {
  let result = arg1.trim().toLowerCase().replace(/^@/, ``);
  return result ? isn.test(result) : false;
}

function osn(arg1) {
  let result = arg1.trim().toLowerCase();
  return oD.shape.email.safeParse(result).success;
}

function ssn(arg1) {
  let result = arg1.trim().toLowerCase().replace(/^\*?@/, ``);
  if (asn(result))
    return {
      ruleType: `domain`,
      value: result,
    };
}

function csn(arg1) {
  let result = arg1.trim();
  if (result) {
    if (result.startsWith(`@`) || result.startsWith(`*@`)) return ssn(result);
    if (result.includes(`@`)) {
      let result2 = result.toLowerCase();
      return osn(result2)
        ? {
            ruleType: `email`,
            value: result2,
          }
        : void 0;
    }
    return ssn(result);
  }
}

export { Avatar, csn, nsn, rsn };
