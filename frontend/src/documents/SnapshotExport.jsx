import {
  Button,
  DependencyList,
  FormattedMessage,
  MissingFilesWarning,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  Npn,
  Qe,
  Qj,
  React,
  Sr,
  Toaster,
  Xan,
  Yan,
  createCommonJS,
  defineExports,
  h7,
  j4,
  jsxRuntime,
  ok,
  toESModule,
  uet,
  useModal,
  wi,
  yhr,
  zi,
} from "../runtime.js";

function SnapshotExportDialog({ sceneManager }) {
  let { closeModal } = useModal(),
    { loading, errorMessage, snapshot } = Npn(sceneManager),
    [state, setState] = React.useState(`dependencies`),
    [state2, setState2] = React.useState([]),
    [state3, setState3] = React.useState(false),
    [isContinuing, setIsContinuing] = React.useState(false),
    handleAction = async () => {
      if (!snapshot) return;
      let value = await Yan(snapshot.draft, {
          skipAssetSources: new Set(state2.map((item) => item.toString())),
        }),
        result = URL.createObjectURL(
          new Blob([value.zipData], {
            type: `application/zip`,
          }),
        ),
        result2 = document.createElement(`a`);
      result2.href = result;
      let uri = sceneManager.documentManager.document.uri,
        value2 = Sr;
      switch (sceneManager.documentManager.document.kind) {
        case wi.File:
        case wi.Managed:
        case wi.Bundled:
          uri != null && (value2 = zi(uri));
          break;
        default: {
          let kind = sceneManager.documentManager.document.kind;
          throw Error(`Unhandled document kind: ${kind}`);
        }
      }
      result2.download = `${uet(value2, `.pen`, true)}-snapshot.zip`;
      result2.click();
      URL.revokeObjectURL(result);
      Qj.success(
        j4().formatMessage({
          id: `snapshot.export.created`,
          defaultMessage: `Snapshot created`,
        }),
      );
      closeModal();
    },
    handleAction2 = async () => {
      if (snapshot) {
        setState3(true);
        try {
          let value = await sceneManager.fileManager.checkForMissingFiles(Xan(snapshot.draft));
          if (value.length > 0) {
            setState2(value);
            setState(`missing`);
            return;
          }
          await handleAction();
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : yhr());
        } finally {
          setState3(false);
        }
      }
    },
    handleAction3 = async () => {
      setIsContinuing(true);
      try {
        await handleAction();
      } catch (error) {
        Qj.error(error instanceof Error ? error.message : yhr());
      } finally {
        setIsContinuing(false);
      }
    };
  return (
    <ModalContent
      className="!max-w-[min(520px,calc(100vw-16px))] max-h-[calc(100vh-16px)] p-4 !duration-0 data-[state=open]:!animate-none data-[state=closed]:!animate-none data-[state=open]:!zoom-in-100 data-[state=closed]:!zoom-out-100 data-[state=open]:!translate-x-[-50%] data-[state=closed]:!translate-x-[-50%] data-[state=open]:!translate-y-[-50%] data-[state=closed]:!translate-y-[-50%] flex flex-col"
      onOpenAutoFocus={(event) => event.preventDefault()}
    >
      {state === `missing` ? (
        <MissingFilesWarning
          missingPaths={state2.map((item) => item.decodedPath)}
          variant="export"
          isContinuing={isContinuing}
          onCancel={closeModal}
          onContinue={() => {
            handleAction3();
          }}
        />
      ) : (
        <jsxRuntime.Fragment>
          <ModalHeader className="text-left">
            <ModalTitle className="text-base">
              <FormattedMessage id="snapshot.export.title" defaultMessage="Export snapshot" />
            </ModalTitle>
            <ModalDescription className="text-xs">
              <FormattedMessage
                id="snapshot.export.description"
                defaultMessage="A snapshot is a self-contained ZIP of this design and all referenced dependencies so it can be reopened on another machine. It will include:"
              />
            </ModalDescription>
          </ModalHeader>
          <DependencyList
            loading={loading}
            errorMessage={errorMessage}
            snapshot={snapshot}
            expandSectionsByDefault={false}
          />
          <ModalFooter className="mt-3 flex-row justify-end gap-2">
            <Button variant="outline" className="h-8 text-xs" onClick={closeModal} tabIndex={-1}>
              <FormattedMessage id="snapshot.export.cancel" defaultMessage="Cancel" />
            </Button>
            <Button
              variant="ghost"
              className="h-8 bg-white text-xs font-medium text-black shadow-none hover:bg-white/90 hover:text-black dark:bg-white dark:text-black dark:hover:bg-white/90 dark:hover:text-black"
              onClick={() => {
                handleAction2();
              }}
              disabled={loading || !snapshot || state3}
              tabIndex={-1}
            >
              {state3 ? (
                <FormattedMessage id="snapshot.export.preparing" defaultMessage="Preparing…" />
              ) : (
                <FormattedMessage id="snapshot.export.submit" defaultMessage="Export Snapshot" />
              )}
            </Button>
          </ModalFooter>
        </jsxRuntime.Fragment>
      )}
    </ModalContent>
  );
}

var EditorToaster = ({ ...rest }) => (
  <Toaster
    theme="dark"
    position="top-right"
    offset={{
      top: ok,
      right: `calc(8px + var(--toast-right-inset, 0px))`,
    }}
    mobileOffset={{
      top: ok,
      right: `calc(8px + var(--toast-right-inset, 0px))`,
      left: `auto`,
    }}
    swipeDirections={[`top`, `bottom`]}
    className="toaster group pointer-events-auto visible"
    style={{
      "--normal-bg": `var(--popover)`,
      "--normal-text": `var(--popover-foreground)`,
      "--normal-border": `var(--border)`,
      width: `min(356px, calc(100% - 16px - var(--toast-right-inset, 0px)))`,
      position: `absolute`,
    }}
    toastOptions={{
      classNames: {
        toast: `!w-full`,
        description: `text-xxs !text-muted-foreground`,
      },
    }}
    {...rest}
  />
);
var Shr = typeof globalThis == `object` && globalThis && globalThis.Object === Object && globalThis;
var Chr = typeof self == `object` && self && self.Object === Object && self;
var AZ = Shr || Chr || Function(`return this`)();
var jZ = AZ.Symbol;
var whr = Object.prototype;
var Thr = whr.hasOwnProperty;
var Ehr = whr.toString;
var MZ = jZ ? jZ.toStringTag : void 0;
function Dhr(arg1) {
  var result = Thr.call(arg1, MZ),
    value = arg1[MZ];
  try {
    arg1[MZ] = void 0;
    var value2 = true;
  } catch {}
  var result2 = Ehr.call(arg1);
  value2 && (result ? (arg1[MZ] = value) : delete arg1[MZ]);
  return result2;
}

var Ohr = Object.prototype.toString;
function khr(arg1) {
  return Ohr.call(arg1);
}

var Ahr = `[object Null]`;
var jhr = `[object Undefined]`;
var Mhr = jZ ? jZ.toStringTag : void 0;
function NZ(arg1) {
  return arg1 == null
    ? arg1 === void 0
      ? jhr
      : Ahr
    : Mhr && Mhr in Object(arg1)
      ? Dhr(arg1)
      : khr(arg1);
}

function PZ(arg1) {
  return typeof arg1 == `object` && !!arg1;
}

var FZ = Array.isArray;
function IZ(arg1) {
  var value = typeof arg1;
  return arg1 != null && (value == `object` || value == `function`);
}

function Nhr(arg1) {
  return arg1;
}

var Phr = `[object AsyncFunction]`;
var Fhr = `[object Function]`;
var Ihr = `[object GeneratorFunction]`;
var Lhr = `[object Proxy]`;
function Rhr(arg1) {
  if (!IZ(arg1)) return false;
  var result = NZ(arg1);
  return result == Fhr || result == Ihr || result == Phr || result == Lhr;
}

var zhr = AZ[`__core-js_shared__`];
var Bhr = (function () {
  var result = /[^.]+$/.exec((zhr && zhr.keys && zhr.keys.IE_PROTO) || ``);
  return result ? `Symbol(src)_1.` + result : ``;
})();
function Vhr(arg1) {
  return !!Bhr && Bhr in arg1;
}

var Hhr = Function.prototype.toString;
function LZ(arg1) {
  if (arg1 != null) {
    try {
      return Hhr.call(arg1);
    } catch {}
    try {
      return arg1 + ``;
    } catch {}
  }
  return ``;
}

var Uhr = /[\\^$.*+?()[\]{}|]/g;
var Whr = /^\[object .+?Constructor\]$/;
var Ghr = Function.prototype;
var Khr = Object.prototype;
var qhr = Ghr.toString;
var Jhr = Khr.hasOwnProperty;
var Yhr = RegExp(
  `^` +
    qhr
      .call(Jhr)
      .replace(Uhr, `\\$&`)
      .replace(/hasOwnProperty|(function).*?(?=\\\()| for .+?(?=\\\])/g, `$1.*?`) +
    `$`,
);
function Xhr(arg1) {
  return !IZ(arg1) || Vhr(arg1) ? false : (Rhr(arg1) ? Yhr : Whr).test(LZ(arg1));
}

function Zhr(arg1, arg2) {
  return arg1?.[arg2];
}

function RZ(arg1, arg2) {
  var result = Zhr(arg1, arg2);
  return Xhr(result) ? result : void 0;
}

var Qhr = RZ(AZ, `WeakMap`);
var $hr = Object.create;
var egr = (function () {
  function handleAction() {}
  return function (arg1) {
    if (!IZ(arg1)) return {};
    if ($hr) return $hr(arg1);
    handleAction.prototype = arg1;
    var createObject2 = new handleAction();
    handleAction.prototype = void 0;
    return createObject2;
  };
})();
function tgr(arg1, arg2, arg3) {
  switch (arg3.length) {
    case 0:
      return arg1.call(arg2);
    case 1:
      return arg1.call(arg2, arg3[0]);
    case 2:
      return arg1.call(arg2, arg3[0], arg3[1]);
    case 3:
      return arg1.call(arg2, arg3[0], arg3[1], arg3[2]);
  }
  return arg1.apply(arg2, arg3);
}

function ngr(arg1, arg2) {
  var value = -1,
    value2 = arg1.length;
  for (arg2 ||= Array(value2); ++value < value2; ) arg2[value] = arg1[value];
  return arg2;
}

var rgr = 800;
var igr = 16;
var agr = Date.now;
function ogr(arg1) {
  var number = 0,
    number2 = 0;
  return function () {
    var result = agr(),
      value = igr - (result - number2);
    if (((number2 = result), value > 0)) {
      if (++number >= rgr) return arguments[0];
    } else number = 0;
    return arg1.apply(void 0, arguments);
  };
}

function sgr(arg1) {
  return function () {
    return arg1;
  };
}

var zZ = (function () {
  try {
    var result = RZ(Object, `defineProperty`);
    result({}, ``, {});
    return result;
  } catch {}
})();
var cgr = ogr(
  zZ
    ? function (arg1, arg2) {
        return zZ(arg1, `toString`, {
          configurable: true,
          enumerable: false,
          value: sgr(arg2),
          writable: true,
        });
      }
    : Nhr,
);
function lgr(arg1, arg2) {
  for (
    var value = -1, value2 = arg1 == null ? 0 : arg1.length;
    ++value < value2 && arg2(arg1[value], value, arg1) !== false;

  );
  return arg1;
}

var ugr = 0x1fffffffffffff;
var dgr = /^(?:0|[1-9]\d*)$/;
function fgr(arg1, arg2) {
  var value = typeof arg1;
  arg2 ??= ugr;
  return (
    !!arg2 &&
    (value == `number` || (value != `symbol` && dgr.test(arg1))) &&
    arg1 > -1 &&
    arg1 % 1 == 0 &&
    arg1 < arg2
  );
}

function pgr(arg1, arg2, arg3) {
  arg2 == `__proto__` && zZ
    ? zZ(arg1, arg2, {
        configurable: true,
        enumerable: true,
        value: arg3,
        writable: true,
      })
    : (arg1[arg2] = arg3);
}

function BZ(arg1, arg2) {
  return arg1 === arg2 || (arg1 !== arg1 && arg2 !== arg2);
}

var mgr = Object.prototype.hasOwnProperty;
function hgr(arg1, arg2, arg3) {
  var value = arg1[arg2];
  (!(mgr.call(arg1, arg2) && BZ(value, arg3)) || (arg3 === void 0 && !(arg2 in arg1))) &&
    pgr(arg1, arg2, arg3);
}

function VZ(arg1, arg2, arg3, arg4) {
  var value = !arg3;
  arg3 ||= {};
  for (var value2 = -1, value3 = arg2.length; ++value2 < value3; ) {
    var value4 = arg2[value2],
      value5 = arg4 ? arg4(arg3[value4], arg1[value4], value4, arg3, arg1) : void 0;
    value5 === void 0 && (value5 = arg1[value4]);
    value ? pgr(arg3, value4, value5) : hgr(arg3, value4, value5);
  }
  return arg3;
}

var ggr = Math.max;
function _gr(arg1, arg2, arg3) {
  arg2 = ggr(arg2 === void 0 ? arg1.length - 1 : arg2, 0);
  return function () {
    for (
      var value = arguments, value2 = -1, result = ggr(value.length - arg2, 0), result2 = Array(result);
      ++value2 < result;

    )
      result2[value2] = value[arg2 + value2];
    value2 = -1;
    for (var result3 = Array(arg2 + 1); ++value2 < arg2; ) result3[value2] = value[value2];
    result3[arg2] = arg3(result2);
    return tgr(arg1, this, result3);
  };
}

function vgr(arg1, arg2) {
  return cgr(_gr(arg1, arg2, Nhr), arg1 + ``);
}

var ygr = 0x1fffffffffffff;
function bgr(arg1) {
  return typeof arg1 == `number` && arg1 > -1 && arg1 % 1 == 0 && arg1 <= ygr;
}

function HZ(arg1) {
  return arg1 != null && bgr(arg1.length) && !Rhr(arg1);
}

function xgr(arg1, arg2, arg3) {
  if (!IZ(arg3)) return false;
  var value = typeof arg2;
  return (value == `number` ? HZ(arg3) && fgr(arg2, arg3.length) : value == `string` && arg2 in arg3)
    ? BZ(arg3[arg2], arg1)
    : false;
}

function Sgr(arg1) {
  return vgr(function (arg12, arg2) {
    var value = -1,
      value2 = arg2.length,
      value3 = value2 > 1 ? arg2[value2 - 1] : void 0,
      value4 = value2 > 2 ? arg2[2] : void 0;
    for (
      value3 = arg1.length > 3 && typeof value3 == `function` ? (value2--, value3) : void 0,
        value4 &&
          xgr(arg2[0], arg2[1], value4) &&
          ((value3 = value2 < 3 ? void 0 : value3), (value2 = 1)),
        arg12 = Object(arg12);
      ++value < value2;

    ) {
      var value5 = arg2[value];
      value5 && arg1(arg12, value5, value, value3);
    }
    return arg12;
  });
}

var Cgr = Object.prototype;
function wgr(arg1) {
  var value = arg1 && arg1.constructor;
  return arg1 === ((typeof value == `function` && value.prototype) || Cgr);
}

function Tgr(arg1, arg2) {
  for (var value = -1, result = Array(arg1); ++value < arg1; ) result[value] = arg2(value);
  return result;
}

var Egr = `[object Arguments]`;
function Dgr(arg1) {
  return PZ(arg1) && NZ(arg1) == Egr;
}

var Ogr = Object.prototype;
var kgr = Ogr.hasOwnProperty;
var Agr = Ogr.propertyIsEnumerable;
var jgr = Dgr(
  (function () {
    return arguments;
  })(),
)
  ? Dgr
  : function (arg1) {
      return PZ(arg1) && kgr.call(arg1, `callee`) && !Agr.call(arg1, `callee`);
    };
function Mgr() {
  return false;
}

var Ngr = typeof exports == `object` && exports && !exports.nodeType && exports;
var Pgr = Ngr && typeof module == `object` && module && !module.nodeType && module;
var Fgr = Pgr && Pgr.exports === Ngr ? AZ.Buffer : void 0;
var UZ = (Fgr ? Fgr.isBuffer : void 0) || Mgr;
var Igr = `[object Arguments]`;
var Lgr = `[object Array]`;
var Rgr = `[object Boolean]`;
var zgr = `[object Date]`;
var Bgr = `[object Error]`;
var Vgr = `[object Function]`;
var Hgr = `[object Map]`;
var Ugr = `[object Number]`;
var Wgr = `[object Object]`;
var Ggr = `[object RegExp]`;
var Kgr = `[object Set]`;
var qgr = `[object String]`;
var Jgr = `[object WeakMap]`;
var Ygr = `[object ArrayBuffer]`;
var Xgr = `[object DataView]`;
var Zgr = `[object Float32Array]`;
var Qgr = `[object Float64Array]`;
var $gr = `[object Int8Array]`;
var e_r = `[object Int16Array]`;
var t_r = `[object Int32Array]`;
var n_r = `[object Uint8Array]`;
var r_r = `[object Uint8ClampedArray]`;
var i_r = `[object Uint16Array]`;
var a_r = `[object Uint32Array]`;
var WZ = {};
((WZ[Zgr] = WZ[Qgr] = WZ[$gr] = WZ[e_r] = WZ[t_r] = WZ[n_r] = WZ[r_r] = WZ[i_r] = WZ[a_r] = true),
  (WZ[Igr] =
    WZ[Lgr] =
    WZ[Ygr] =
    WZ[Rgr] =
    WZ[Xgr] =
    WZ[zgr] =
    WZ[Bgr] =
    WZ[Vgr] =
    WZ[Hgr] =
    WZ[Ugr] =
    WZ[Wgr] =
    WZ[Ggr] =
    WZ[Kgr] =
    WZ[qgr] =
    WZ[Jgr] =
      false));
function o_r(arg1) {
  return PZ(arg1) && bgr(arg1.length) && !!WZ[NZ(arg1)];
}

function s_r(arg1) {
  return function (arg12) {
    return arg1(arg12);
  };
}

var c_r = typeof exports == `object` && exports && !exports.nodeType && exports;
var GZ = c_r && typeof module == `object` && module && !module.nodeType && module;
var l_r = GZ && GZ.exports === c_r && Shr.process;
var KZ = (function () {
  try {
    return (GZ && GZ.require && GZ.require(`util`).types) || (l_r && l_r.binding && l_r.binding(`util`));
  } catch {}
})();
var u_r = KZ && KZ.isTypedArray;
var d_r = u_r ? s_r(u_r) : o_r;
var f_r = Object.prototype.hasOwnProperty;
function p_r(arg1, arg2) {
  var result = FZ(arg1),
    value = !result && jgr(arg1),
    value2 = !result && !value && UZ(arg1),
    value3 = !result && !value && !value2 && d_r(arg1),
    value4 = result || value || value2 || value3,
    value5 = value4 ? Tgr(arg1.length, String) : [],
    value6 = value5.length;
  for (var value7 in arg1)
    (arg2 || f_r.call(arg1, value7)) &&
      !(
        value4 &&
        (value7 == `length` ||
          (value2 && (value7 == `offset` || value7 == `parent`)) ||
          (value3 && (value7 == `buffer` || value7 == `byteLength` || value7 == `byteOffset`)) ||
          fgr(value7, value6))
      ) &&
      value5.push(value7);
  return value5;
}

function m_r(arg1, arg2) {
  return function (arg12) {
    return arg1(arg2(arg12));
  };
}

var h_r = m_r(Object.keys, Object);
var g_r = Object.prototype.hasOwnProperty;
function __r(arg1) {
  if (!wgr(arg1)) return h_r(arg1);
  var items = [];
  for (var value in Object(arg1)) g_r.call(arg1, value) && value != `constructor` && items.push(value);
  return items;
}

function v_r(arg1) {
  return HZ(arg1) ? p_r(arg1) : __r(arg1);
}

function y_r(arg1) {
  var items = [];
  if (arg1 != null) for (var value in Object(arg1)) items.push(value);
  return items;
}

var b_r = Object.prototype.hasOwnProperty;
function x_r(arg1) {
  if (!IZ(arg1)) return y_r(arg1);
  var result = wgr(arg1),
    items = [];
  for (var value in arg1)
    (value != `constructor` || (!result && b_r.call(arg1, value))) && items.push(value);
  return items;
}

function qZ(arg1) {
  return HZ(arg1) ? p_r(arg1, true) : x_r(arg1);
}

var JZ = RZ(Object, `create`);
var S_r = `__lodash_hash_undefined__`;
var C_r = Object.prototype.hasOwnProperty;
var w_r = Object.prototype.hasOwnProperty;
var T_r = `__lodash_hash_undefined__`;
function YZ(arg1) {
  var value = -1,
    value2 = arg1 == null ? 0 : arg1.length;
  for (this.clear(); ++value < value2; ) {
    var value3 = arg1[value];
    this.set(value3[0], value3[1]);
  }
}

((YZ.prototype.clear = function () {
  this.__data__ = JZ ? JZ(null) : {};
  this.size = 0;
}),
  (YZ.prototype.delete = function (arg1) {
    var value = this.has(arg1) && delete this.__data__[arg1];
    this.size -= +!!value;
    return value;
  }),
  (YZ.prototype.get = function (arg1) {
    var __data__ = this.__data__;
    if (JZ) {
      var value = __data__[arg1];
      return value === S_r ? void 0 : value;
    }
    return C_r.call(__data__, arg1) ? __data__[arg1] : void 0;
  }),
  (YZ.prototype.has = function (arg1) {
    var __data__ = this.__data__;
    return JZ ? __data__[arg1] !== void 0 : w_r.call(__data__, arg1);
  }),
  (YZ.prototype.set = function (arg1, arg2) {
    var __data__ = this.__data__;
    this.size += +!this.has(arg1);
    __data__[arg1] = JZ && arg2 === void 0 ? T_r : arg2;
    return this;
  }));
function XZ(arg1, arg2) {
  for (var value = arg1.length; value--; ) if (BZ(arg1[value][0], arg2)) return value;
  return -1;
}

var E_r = Array.prototype.splice;
function ZZ(arg1) {
  var value = -1,
    value2 = arg1 == null ? 0 : arg1.length;
  for (this.clear(); ++value < value2; ) {
    var value3 = arg1[value];
    this.set(value3[0], value3[1]);
  }
}

((ZZ.prototype.clear = function () {
  this.__data__ = [];
  this.size = 0;
}),
  (ZZ.prototype.delete = function (arg1) {
    var __data__ = this.__data__,
      result = XZ(__data__, arg1);
    return result < 0
      ? false
      : (result == __data__.length - 1 ? __data__.pop() : E_r.call(__data__, result, 1),
        --this.size,
        true);
  }),
  (ZZ.prototype.get = function (arg1) {
    var __data__ = this.__data__,
      result = XZ(__data__, arg1);
    return result < 0 ? void 0 : __data__[result][1];
  }),
  (ZZ.prototype.has = function (arg1) {
    return XZ(this.__data__, arg1) > -1;
  }),
  (ZZ.prototype.set = function (arg1, arg2) {
    var __data__ = this.__data__,
      result = XZ(__data__, arg1);
    result < 0 ? (++this.size, __data__.push([arg1, arg2])) : (__data__[result][1] = arg2);
    return this;
  }));
var QZ = RZ(AZ, `Map`);
function D_r(arg1) {
  var value = typeof arg1;
  return value == `string` || value == `number` || value == `symbol` || value == `boolean`
    ? arg1 !== `__proto__`
    : arg1 === null;
}

function $Z(arg1, arg2) {
  var __data__ = arg1.__data__;
  return D_r(arg2) ? __data__[typeof arg2 == `string` ? `string` : `hash`] : __data__.map;
}

function eQ(arg1) {
  var value = -1,
    value2 = arg1 == null ? 0 : arg1.length;
  for (this.clear(); ++value < value2; ) {
    var value3 = arg1[value];
    this.set(value3[0], value3[1]);
  }
}

((eQ.prototype.clear = function () {
  this.size = 0;
  this.__data__ = {
    hash: new YZ(),
    map: new (QZ || ZZ)(),
    string: new YZ(),
  };
}),
  (eQ.prototype.delete = function (arg1) {
    var result = $Z(this, arg1).delete(arg1);
    this.size -= +!!result;
    return result;
  }),
  (eQ.prototype.get = function (arg1) {
    return $Z(this, arg1).get(arg1);
  }),
  (eQ.prototype.has = function (arg1) {
    return $Z(this, arg1).has(arg1);
  }),
  (eQ.prototype.set = function (arg1, arg2) {
    var result = $Z(this, arg1),
      size = result.size;
    result.set(arg1, arg2);
    this.size += result.size == size ? 0 : 1;
    return this;
  }));
function O_r(arg1, arg2) {
  for (var value = -1, value2 = arg2.length, value3 = arg1.length; ++value < value2; )
    arg1[value3 + value] = arg2[value];
  return arg1;
}

var k_r = m_r(Object.getPrototypeOf, Object);
var A_r = `[object Object]`;
var j_r = Function.prototype;
var M_r = Object.prototype;
var N_r = j_r.toString;
var P_r = M_r.hasOwnProperty;
var F_r = N_r.call(Object);
function I_r(arg1) {
  if (!PZ(arg1) || NZ(arg1) != A_r) return false;
  var result = k_r(arg1);
  if (result === null) return true;
  var value = P_r.call(result, `constructor`) && result.constructor;
  return typeof value == `function` && value instanceof value && N_r.call(value) == F_r;
}

var L_r = 200;
function tQ(arg1) {
  var value = (this.__data__ = new ZZ(arg1));
  this.size = value.size;
}

((tQ.prototype.clear = function () {
  this.__data__ = new ZZ();
  this.size = 0;
}),
  (tQ.prototype.delete = function (arg1) {
    var __data__ = this.__data__,
      result = __data__.delete(arg1);
    this.size = __data__.size;
    return result;
  }),
  (tQ.prototype.get = function (arg1) {
    return this.__data__.get(arg1);
  }),
  (tQ.prototype.has = function (arg1) {
    return this.__data__.has(arg1);
  }),
  (tQ.prototype.set = function (arg1, arg2) {
    var __data__ = this.__data__;
    if (__data__ instanceof ZZ) {
      var __data__2 = __data__.__data__;
      if (!QZ || __data__2.length < L_r - 1)
        return (__data__2.push([arg1, arg2]), (this.size = ++__data__.size), this);
      __data__ = this.__data__ = new eQ(__data__2);
    }
    __data__.set(arg1, arg2);
    this.size = __data__.size;
    return this;
  }));
function R_r(arg1, arg2) {
  return arg1 && VZ(arg2, v_r(arg2), arg1);
}

function z_r(arg1, arg2) {
  return arg1 && VZ(arg2, qZ(arg2), arg1);
}

var B_r = typeof exports == `object` && exports && !exports.nodeType && exports;
var V_r = B_r && typeof module == `object` && module && !module.nodeType && module;
var H_r = V_r && V_r.exports === B_r ? AZ.Buffer : void 0;
var U_r = H_r ? H_r.allocUnsafe : void 0;
function W_r(arg1, arg2) {
  if (arg2) return arg1.slice();
  var value = arg1.length,
    value2 = U_r ? U_r(value) : new arg1.constructor(value);
  arg1.copy(value2);
  return value2;
}

function G_r(arg1, arg2) {
  for (
    var value = -1, value2 = arg1 == null ? 0 : arg1.length, number = 0, items = [];
    ++value < value2;

  ) {
    var value3 = arg1[value];
    arg2(value3, value, arg1) && (items[number++] = value3);
  }
  return items;
}

function K_r() {
  return [];
}

var q_r = Object.prototype.propertyIsEnumerable;
var J_r = Object.getOwnPropertySymbols;
var Y_r = J_r
  ? function (arg1) {
      return arg1 == null
        ? []
        : ((arg1 = Object(arg1)),
          G_r(J_r(arg1), function (arg12) {
            return q_r.call(arg1, arg12);
          }));
    }
  : K_r;
function X_r(arg1, arg2) {
  return VZ(arg1, Y_r(arg1), arg2);
}

var Z_r = Object.getOwnPropertySymbols
  ? function (arg1) {
      for (var items = []; arg1; ) (O_r(items, Y_r(arg1)), (arg1 = k_r(arg1)));
      return items;
    }
  : K_r;
function Q_r(arg1, arg2) {
  return VZ(arg1, Z_r(arg1), arg2);
}

function $_r(arg1, arg2, arg3) {
  var result = arg2(arg1);
  return FZ(arg1) ? result : O_r(result, arg3(arg1));
}

function e1r(arg1) {
  return $_r(arg1, v_r, Y_r);
}

function t1r(arg1) {
  return $_r(arg1, qZ, Z_r);
}

var n1r = RZ(AZ, `DataView`);
var r1r = RZ(AZ, `Promise`);
var i1r = RZ(AZ, `Set`);
var a1r = `[object Map]`;
var o1r = `[object Object]`;
var s1r = `[object Promise]`;
var c1r = `[object Set]`;
var l1r = `[object WeakMap]`;
var u1r = `[object DataView]`;
var d1r = LZ(n1r);
var f1r = LZ(QZ);
var p1r = LZ(r1r);
var m1r = LZ(i1r);
var h1r = LZ(Qhr);
var nQ = NZ;
((n1r && nQ(new n1r(new ArrayBuffer(1))) != u1r) ||
  (QZ && nQ(new QZ()) != a1r) ||
  (r1r && nQ(r1r.resolve()) != s1r) ||
  (i1r && nQ(new i1r()) != c1r) ||
  (Qhr && nQ(new Qhr()) != l1r)) &&
  (nQ = function (arg1) {
    var result = NZ(arg1),
      value = result == o1r ? arg1.constructor : void 0,
      value2 = value ? LZ(value) : ``;
    if (value2)
      switch (value2) {
        case d1r:
          return u1r;
        case f1r:
          return a1r;
        case p1r:
          return s1r;
        case m1r:
          return c1r;
        case h1r:
          return l1r;
      }
    return result;
  });
var rQ = nQ;
var g1r = Object.prototype.hasOwnProperty;
function _1r(arg1) {
  var value = arg1.length,
    value2 = new arg1.constructor(value);
  value &&
    typeof arg1[0] == `string` &&
    g1r.call(arg1, `index`) &&
    ((value2.index = arg1.index), (value2.input = arg1.input));
  return value2;
}

var iQ = AZ.Uint8Array;
function v1r(arg1) {
  var value = new arg1.constructor(arg1.byteLength);
  new iQ(value).set(new iQ(arg1));
  return value;
}

function y1r(arg1, arg2) {
  var value = arg2 ? v1r(arg1.buffer) : arg1.buffer;
  return new arg1.constructor(value, arg1.byteOffset, arg1.byteLength);
}

var b1r = /\w*$/;
function x1r(arg1) {
  var value = new arg1.constructor(arg1.source, b1r.exec(arg1));
  value.lastIndex = arg1.lastIndex;
  return value;
}

var S1r = jZ ? jZ.prototype : void 0;
var C1r = S1r ? S1r.valueOf : void 0;
function w1r(arg1) {
  return C1r ? Object(C1r.call(arg1)) : {};
}

function T1r(arg1, arg2) {
  var value = arg2 ? v1r(arg1.buffer) : arg1.buffer;
  return new arg1.constructor(value, arg1.byteOffset, arg1.length);
}

var E1r = `[object Boolean]`;
var D1r = `[object Date]`;
var O1r = `[object Map]`;
var k1r = `[object Number]`;
var A1r = `[object RegExp]`;
var j1r = `[object Set]`;
var M1r = `[object String]`;
var N1r = `[object Symbol]`;
var P1r = `[object ArrayBuffer]`;
var F1r = `[object DataView]`;
var I1r = `[object Float32Array]`;
var L1r = `[object Float64Array]`;
var R1r = `[object Int8Array]`;
var z1r = `[object Int16Array]`;
var B1r = `[object Int32Array]`;
var V1r = `[object Uint8Array]`;
var H1r = `[object Uint8ClampedArray]`;
var U1r = `[object Uint16Array]`;
var W1r = `[object Uint32Array]`;
function G1r(arg1, arg2, arg3) {
  var value = arg1.constructor;
  switch (arg2) {
    case P1r:
      return v1r(arg1);
    case E1r:
    case D1r:
      return new value(+arg1);
    case F1r:
      return y1r(arg1, arg3);
    case I1r:
    case L1r:
    case R1r:
    case z1r:
    case B1r:
    case V1r:
    case H1r:
    case U1r:
    case W1r:
      return T1r(arg1, arg3);
    case O1r:
      return new value();
    case k1r:
    case M1r:
      return new value(arg1);
    case A1r:
      return x1r(arg1);
    case j1r:
      return new value();
    case N1r:
      return w1r(arg1);
  }
}

function K1r(arg1) {
  return typeof arg1.constructor == `function` && !wgr(arg1) ? egr(k_r(arg1)) : {};
}

var q1r = `[object Map]`;
function J1r(arg1) {
  return PZ(arg1) && rQ(arg1) == q1r;
}

var Y1r = KZ && KZ.isMap;
var X1r = Y1r ? s_r(Y1r) : J1r;
var Z1r = `[object Set]`;
function Q1r(arg1) {
  return PZ(arg1) && rQ(arg1) == Z1r;
}

var $1r = KZ && KZ.isSet;
var e0r = $1r ? s_r($1r) : Q1r;
var t0r = 1;
var n0r = 2;
var r0r = 4;
var i0r = `[object Arguments]`;
var a0r = `[object Array]`;
var o0r = `[object Boolean]`;
var s0r = `[object Date]`;
var c0r = `[object Error]`;
var l0r = `[object Function]`;
var u0r = `[object GeneratorFunction]`;
var d0r = `[object Map]`;
var f0r = `[object Number]`;
var p0r = `[object Object]`;
var m0r = `[object RegExp]`;
var h0r = `[object Set]`;
var g0r = `[object String]`;
var _0r = `[object Symbol]`;
var v0r = `[object WeakMap]`;
var y0r = `[object ArrayBuffer]`;
var b0r = `[object DataView]`;
var x0r = `[object Float32Array]`;
var S0r = `[object Float64Array]`;
var C0r = `[object Int8Array]`;
var w0r = `[object Int16Array]`;
var T0r = `[object Int32Array]`;
var E0r = `[object Uint8Array]`;
var D0r = `[object Uint8ClampedArray]`;
var O0r = `[object Uint16Array]`;
var k0r = `[object Uint32Array]`;
var aQ = {};
((aQ[i0r] =
  aQ[a0r] =
  aQ[y0r] =
  aQ[b0r] =
  aQ[o0r] =
  aQ[s0r] =
  aQ[x0r] =
  aQ[S0r] =
  aQ[C0r] =
  aQ[w0r] =
  aQ[T0r] =
  aQ[d0r] =
  aQ[f0r] =
  aQ[p0r] =
  aQ[m0r] =
  aQ[h0r] =
  aQ[g0r] =
  aQ[_0r] =
  aQ[E0r] =
  aQ[D0r] =
  aQ[O0r] =
  aQ[k0r] =
    true),
  (aQ[c0r] = aQ[l0r] = aQ[v0r] = false));
function oQ(arg1, arg2, arg3, arg4, arg5, arg6) {
  var value,
    value2 = arg2 & t0r,
    value3 = arg2 & n0r,
    value4 = arg2 & r0r;
  if ((arg3 && (value = arg5 ? arg3(arg1, arg4, arg5, arg6) : arg3(arg1)), value !== void 0))
    return value;
  if (!IZ(arg1)) return arg1;
  var result = FZ(arg1);
  if (result) {
    if (((value = _1r(arg1)), !value2)) return ngr(arg1, value);
  } else {
    var result2 = rQ(arg1),
      value5 = result2 == l0r || result2 == u0r;
    if (UZ(arg1)) return W_r(arg1, value2);
    if (result2 == p0r || result2 == i0r || (value5 && !arg5)) {
      if (((value = value3 || value5 ? {} : K1r(arg1)), !value2))
        return value3 ? Q_r(arg1, z_r(value, arg1)) : X_r(arg1, R_r(value, arg1));
    } else {
      if (!aQ[result2]) return arg5 ? arg1 : {};
      value = G1r(arg1, result2, value2);
    }
  }
  arg6 ||= new tQ();
  var result3 = arg6.get(arg1);
  if (result3) return result3;
  arg6.set(arg1, value);
  e0r(arg1)
    ? arg1.forEach(function (item) {
        value.add(oQ(item, arg2, arg3, item, arg1, arg6));
      })
    : X1r(arg1) &&
      arg1.forEach(function (item, index) {
        value.set(index, oQ(item, arg2, arg3, index, arg1, arg6));
      });
  var value6 = result ? void 0 : (value4 ? (value3 ? t1r : e1r) : value3 ? qZ : v_r)(arg1);
  lgr(value6 || arg1, function (arg12, arg22) {
    value6 && ((arg22 = arg12), (arg12 = arg1[arg22]));
    hgr(value, arg22, oQ(arg12, arg2, arg3, arg22, arg1, arg6));
  });
  return value;
}

var A0r = 1;
var j0r = 4;
function sQ(arg1) {
  return oQ(arg1, A0r | j0r);
}

var M0r = `__lodash_hash_undefined__`;
function cQ(arg1) {
  var value = -1,
    value2 = arg1 == null ? 0 : arg1.length;
  for (this.__data__ = new eQ(); ++value < value2; ) this.add(arg1[value]);
}

((cQ.prototype.add = cQ.prototype.push =
  function (arg1) {
    this.__data__.set(arg1, M0r);
    return this;
  }),
  (cQ.prototype.has = function (arg1) {
    return this.__data__.has(arg1);
  }));
function N0r(arg1, arg2) {
  for (var value = -1, value2 = arg1 == null ? 0 : arg1.length; ++value < value2; )
    if (arg2(arg1[value], value, arg1)) return true;
  return false;
}

function P0r(arg1, arg2) {
  return arg1.has(arg2);
}

var F0r = 1;
var I0r = 2;
function L0r(arg1, arg2, arg3, arg4, arg5, arg6) {
  var value = arg3 & F0r,
    value2 = arg1.length,
    value3 = arg2.length;
  if (value2 != value3 && !(value && value3 > value2)) return false;
  var result = arg6.get(arg1),
    result2 = arg6.get(arg2);
  if (result && result2) return result == arg2 && result2 == arg1;
  var value4 = -1,
    value5 = true,
    value6 = arg3 & I0r ? new cQ() : void 0;
  for (arg6.set(arg1, arg2), arg6.set(arg2, arg1); ++value4 < value2; ) {
    var value7 = arg1[value4],
      value8 = arg2[value4];
    if (arg4)
      var value9 = value
        ? arg4(value8, value7, value4, arg2, arg1, arg6)
        : arg4(value7, value8, value4, arg1, arg2, arg6);
    if (value9 !== void 0) {
      if (value9) continue;
      value5 = false;
      break;
    }
    if (value6) {
      if (
        !N0r(arg2, function (arg12, arg22) {
          if (!P0r(value6, arg22) && (value7 === arg12 || arg5(value7, arg12, arg3, arg4, arg6)))
            return value6.push(arg22);
        })
      ) {
        value5 = false;
        break;
      }
    } else if (!(value7 === value8 || arg5(value7, value8, arg3, arg4, arg6))) {
      value5 = false;
      break;
    }
  }
  arg6.delete(arg1);
  arg6.delete(arg2);
  return value5;
}

function R0r(arg1) {
  var value = -1,
    result = Array(arg1.size);
  arg1.forEach(function (item, index) {
    result[++value] = [index, item];
  });
  return result;
}

function z0r(arg1) {
  var value = -1,
    result = Array(arg1.size);
  arg1.forEach(function (item) {
    result[++value] = item;
  });
  return result;
}

var B0r = 1;
var V0r = 2;
var H0r = `[object Boolean]`;
var U0r = `[object Date]`;
var W0r = `[object Error]`;
var G0r = `[object Map]`;
var K0r = `[object Number]`;
var q0r = `[object RegExp]`;
var J0r = `[object Set]`;
var Y0r = `[object String]`;
var X0r = `[object Symbol]`;
var Z0r = `[object ArrayBuffer]`;
var Q0r = `[object DataView]`;
var $0r = jZ ? jZ.prototype : void 0;
var evr = $0r ? $0r.valueOf : void 0;
function tvr(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  switch (arg3) {
    case Q0r:
      if (arg1.byteLength != arg2.byteLength || arg1.byteOffset != arg2.byteOffset) return false;
      ((arg1 = arg1.buffer), (arg2 = arg2.buffer));
    case Z0r:
      return !(arg1.byteLength != arg2.byteLength || !arg6(new iQ(arg1), new iQ(arg2)));
    case H0r:
    case U0r:
    case K0r:
      return BZ(+arg1, +arg2);
    case W0r:
      return arg1.name == arg2.name && arg1.message == arg2.message;
    case q0r:
    case Y0r:
      return arg1 == arg2 + ``;
    case G0r:
      var value = R0r;
    case J0r:
      var value2 = arg4 & B0r;
      if (((value ||= z0r), arg1.size != arg2.size && !value2)) return false;
      var result = arg7.get(arg1);
      if (result) return result == arg2;
      ((arg4 |= V0r), arg7.set(arg1, arg2));
      var result2 = L0r(value(arg1), value(arg2), arg4, arg5, arg6, arg7);
      return (arg7.delete(arg1), result2);
    case X0r:
      if (evr) return evr.call(arg1) == evr.call(arg2);
  }
  return false;
}

var nvr = 1;
var rvr = Object.prototype.hasOwnProperty;
function ivr(arg1, arg2, arg3, arg4, arg5, arg6) {
  var value = arg3 & nvr,
    result = e1r(arg1),
    value2 = result.length;
  if (value2 != e1r(arg2).length && !value) return false;
  for (var value3 = value2; value3--; ) {
    var value4 = result[value3];
    if (!(value ? value4 in arg2 : rvr.call(arg2, value4))) return false;
  }
  var result2 = arg6.get(arg1),
    result3 = arg6.get(arg2);
  if (result2 && result3) return result2 == arg2 && result3 == arg1;
  var value5 = true;
  arg6.set(arg1, arg2);
  arg6.set(arg2, arg1);
  for (var value6 = value; ++value3 < value2; ) {
    value4 = result[value3];
    var value7 = arg1[value4],
      value8 = arg2[value4];
    if (arg4)
      var value9 = value
        ? arg4(value8, value7, value4, arg2, arg1, arg6)
        : arg4(value7, value8, value4, arg1, arg2, arg6);
    if (!(value9 === void 0 ? value7 === value8 || arg5(value7, value8, arg3, arg4, arg6) : value9)) {
      value5 = false;
      break;
    }
    value6 ||= value4 == `constructor`;
  }
  if (value5 && !value6) {
    var value10 = arg1.constructor,
      value11 = arg2.constructor;
    value10 != value11 &&
      `constructor` in arg1 &&
      `constructor` in arg2 &&
      !(
        typeof value10 == `function` &&
        value10 instanceof value10 &&
        typeof value11 == `function` &&
        value11 instanceof value11
      ) &&
      (value5 = false);
  }
  arg6.delete(arg1);
  arg6.delete(arg2);
  return value5;
}

var avr = 1;
var ovr = `[object Arguments]`;
var svr = `[object Array]`;
var lQ = `[object Object]`;
var cvr = Object.prototype.hasOwnProperty;
function lvr(arg1, arg2, arg3, arg4, arg5, arg6) {
  var result = FZ(arg1),
    result2 = FZ(arg2),
    value = result ? svr : rQ(arg1),
    value2 = result2 ? svr : rQ(arg2);
  value = value == ovr ? lQ : value;
  value2 = value2 == ovr ? lQ : value2;
  var value3 = value == lQ,
    value4 = value2 == lQ,
    value5 = value == value2;
  if (value5 && UZ(arg1)) {
    if (!UZ(arg2)) return false;
    result = true;
    value3 = false;
  }
  if (value5 && !value3)
    return (
      (arg6 ||= new tQ()),
      result || d_r(arg1)
        ? L0r(arg1, arg2, arg3, arg4, arg5, arg6)
        : tvr(arg1, arg2, value, arg3, arg4, arg5, arg6)
    );
  if (!(arg3 & avr)) {
    var value6 = value3 && cvr.call(arg1, `__wrapped__`),
      value7 = value4 && cvr.call(arg2, `__wrapped__`);
    if (value6 || value7) {
      var value8 = value6 ? arg1.value() : arg1,
        value9 = value7 ? arg2.value() : arg2;
      arg6 ||= new tQ();
      return arg5(value8, value9, arg3, arg4, arg6);
    }
  }
  return value5 ? ((arg6 ||= new tQ()), ivr(arg1, arg2, arg3, arg4, arg5, arg6)) : false;
}

function uvr(arg1, arg2, arg3, arg4, arg5) {
  return arg1 === arg2
    ? true
    : arg1 == null || arg2 == null || (!PZ(arg1) && !PZ(arg2))
      ? arg1 !== arg1 && arg2 !== arg2
      : lvr(arg1, arg2, arg3, arg4, uvr, arg5);
}

function dvr(arg1) {
  return function (arg12, arg2, arg3) {
    for (
      var value = -1, result = Object(arg12), ownNames = arg3(arg12), value2 = ownNames.length;
      value2--;

    ) {
      var value3 = ownNames[arg1 ? value2 : ++value];
      if (arg2(result[value3], value3, result) === false) break;
    }
    return arg12;
  };
}

var fvr = dvr();
function pvr(arg1, arg2, arg3) {
  ((arg3 !== void 0 && !BZ(arg1[arg2], arg3)) || (arg3 === void 0 && !(arg2 in arg1))) &&
    pgr(arg1, arg2, arg3);
}

function mvr(arg1) {
  return PZ(arg1) && HZ(arg1);
}

function hvr(arg1, arg2) {
  if ((arg2 !== `constructor` || typeof arg1[arg2] != `function`) && arg2 != `__proto__`)
    return arg1[arg2];
}

function gvr(arg1) {
  return VZ(arg1, qZ(arg1));
}

function _vr(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  var result = hvr(arg1, arg3),
    result2 = hvr(arg2, arg3),
    result3 = arg7.get(result2);
  if (result3) pvr(arg1, arg3, result3);
  else {
    var value = arg6 ? arg6(result, result2, arg3 + ``, arg1, arg2, arg7) : void 0,
      value2 = value === void 0;
    if (value2) {
      var result4 = FZ(result2),
        value3 = !result4 && UZ(result2),
        value4 = !result4 && !value3 && d_r(result2);
      value = result2;
      result4 || value3 || value4
        ? FZ(result)
          ? (value = result)
          : mvr(result)
            ? (value = ngr(result))
            : value3
              ? ((value2 = false), (value = W_r(result2, true)))
              : value4
                ? ((value2 = false), (value = T1r(result2, true)))
                : (value = [])
        : I_r(result2) || jgr(result2)
          ? ((value = result),
            jgr(result) ? (value = gvr(result)) : (!IZ(result) || Rhr(result)) && (value = K1r(result2)))
          : (value2 = false);
    }
    value2 && (arg7.set(result2, value), arg5(value, result2, arg4, arg6, arg7), arg7.delete(result2));
    pvr(arg1, arg3, value);
  }
}

function vvr(arg1, arg2, arg3, arg4, arg5) {
  arg1 !== arg2 &&
    fvr(
      arg2,
      function (arg12, arg22) {
        if (((arg5 ||= new tQ()), IZ(arg12))) _vr(arg1, arg2, arg22, arg3, vvr, arg4, arg5);
        else {
          var value = arg4 ? arg4(hvr(arg1, arg22), arg12, arg22 + ``, arg1, arg2, arg5) : void 0;
          value === void 0 && (value = arg12);
          pvr(arg1, arg22, value);
        }
      },
      qZ,
    );
}

function yvr(arg1, arg2) {
  return uvr(arg1, arg2);
}

var uQ = Sgr(function (arg1, arg2, arg3) {
  vvr(arg1, arg2, arg3);
});
var bvr = defineExports({
  Attributor: () => fQ,
  AttributorStore: () => _Q,
  BlockBlot: () => SQ,
  ClassAttributor: () => hQ,
  ContainerBlot: () => CQ,
  EmbedBlot: () => wQ,
  InlineBlot: () => jvr,
  LeafBlot: () => vQ,
  ParentBlot: () => yQ,
  Registry: () => mQ,
  Scope: () => dQ,
  ScrollBlot: () => Fvr,
  StyleAttributor: () => gQ,
  TextBlot: () => EQ,
});
var dQ = ((arg1) => (
  (arg1[(arg1.TYPE = 3)] = `TYPE`),
  (arg1[(arg1.LEVEL = 12)] = `LEVEL`),
  (arg1[(arg1.ATTRIBUTE = 13)] = `ATTRIBUTE`),
  (arg1[(arg1.BLOT = 14)] = `BLOT`),
  (arg1[(arg1.INLINE = 7)] = `INLINE`),
  (arg1[(arg1.BLOCK = 11)] = `BLOCK`),
  (arg1[(arg1.BLOCK_BLOT = 10)] = `BLOCK_BLOT`),
  (arg1[(arg1.INLINE_BLOT = 6)] = `INLINE_BLOT`),
  (arg1[(arg1.BLOCK_ATTRIBUTE = 9)] = `BLOCK_ATTRIBUTE`),
  (arg1[(arg1.INLINE_ATTRIBUTE = 5)] = `INLINE_ATTRIBUTE`),
  (arg1[(arg1.ANY = 15)] = `ANY`),
  arg1
))(dQ || {});
var fQ = class {
  constructor(arg1, arg2, value = {}) {
    this.attrName = arg1;
    this.keyName = arg2;
    let value2 = dQ.TYPE & dQ.ATTRIBUTE;
    this.scope = value.scope == null ? dQ.ATTRIBUTE : (value.scope & dQ.LEVEL) | value2;
    value.whitelist != null && (this.whitelist = value.whitelist);
  }
  static keys(arg1) {
    return Array.from(arg1.attributes).map((item) => item.name);
  }
  add(arg1, arg2) {
    return this.canAdd(arg1, arg2) ? (arg1.setAttribute(this.keyName, arg2), true) : false;
  }
  canAdd(arg1, arg2) {
    return this.whitelist == null
      ? true
      : typeof arg2 == `string`
        ? this.whitelist.indexOf(arg2.replace(/["']/g, ``)) > -1
        : this.whitelist.indexOf(arg2) > -1;
  }
  remove(arg1) {
    arg1.removeAttribute(this.keyName);
  }
  value(arg1) {
    let attribute = arg1.getAttribute(this.keyName);
    return this.canAdd(arg1, attribute) && attribute ? attribute : ``;
  }
};
var pQ = class extends Error {
  constructor(arg1) {
    arg1 = `[Parchment] ` + arg1;
    super(arg1);
    this.message = arg1;
    this.name = this.constructor.name;
  }
};
var xvr = class value {
  constructor() {
    this.attributes = {};
    this.classes = {};
    this.tags = {};
    this.types = {};
  }
  static find(arg1, value2 = false) {
    if (arg1 == null) return null;
    if (this.blots.has(arg1)) return this.blots.get(arg1) || null;
    if (value2) {
      let value3 = null;
      try {
        value3 = arg1.parentNode;
      } catch {
        return null;
      }
      return this.find(value3, value2);
    }
    return null;
  }
  create(arg1, arg2, arg3) {
    let result = this.query(arg2);
    if (result == null) throw new pQ(`Unable to create ${arg2} blot`);
    let value2 = result,
      hasOwn2 = new value2(
        arg1,
        arg2 instanceof Node || arg2.nodeType === Node.TEXT_NODE ? arg2 : value2.create(arg3),
        arg3,
      );
    value.blots.set(hasOwn2.domNode, hasOwn2);
    return hasOwn2;
  }
  find(arg1, value2 = false) {
    return value.find(arg1, value2);
  }
  query(arg1, value2 = dQ.ANY) {
    let value3;
    typeof arg1 == `string`
      ? (value3 = this.types[arg1] || this.attributes[arg1])
      : arg1 instanceof Text || arg1.nodeType === Node.TEXT_NODE
        ? (value3 = this.types.text)
        : typeof arg1 == `number`
          ? arg1 & dQ.LEVEL & dQ.BLOCK
            ? (value3 = this.types.block)
            : arg1 & dQ.LEVEL & dQ.INLINE && (value3 = this.types.inline)
          : arg1 instanceof Element &&
            ((arg1.getAttribute(`class`) || ``)
              .split(/\s+/)
              .some((item) => ((value3 = this.classes[item]), !!value3)),
            (value3 ||= this.tags[arg1.tagName]));
    return value3 == null
      ? null
      : `scope` in value3 && value2 & dQ.LEVEL & value3.scope && value2 & dQ.TYPE & value3.scope
        ? value3
        : null;
  }
  register(...value2) {
    return value2.map((item) => {
      let value3 = `blotName` in item,
        value4 = `attrName` in item;
      if (!value3 && !value4) throw new pQ(`Invalid definition`);
      if (value3 && item.blotName === `abstract`) throw new pQ(`Cannot register abstract class`);
      let value5 = value3 ? item.blotName : value4 ? item.attrName : void 0;
      this.types[value5] = item;
      value4
        ? typeof item.keyName == `string` && (this.attributes[item.keyName] = item)
        : value3 &&
          (item.className && (this.classes[item.className] = item),
          item.tagName &&
            ((item.tagName = Array.isArray(item.tagName)
              ? item.tagName.map((item2) => item2.toUpperCase())
              : item.tagName.toUpperCase()),
            (Array.isArray(item.tagName) ? item.tagName : [item.tagName]).forEach((item2) => {
              (this.tags[item2] == null || item.className == null) && (this.tags[item2] = item);
            })));
      return item;
    });
  }
};
xvr.blots = new WeakMap();
var mQ = xvr;
function Svr(arg1, arg2) {
  return (arg1.getAttribute(`class`) || ``)
    .split(/\s+/)
    .filter((item) => item.indexOf(`${arg2}-`) === 0);
}

var hQ = class extends fQ {
  static keys(arg1) {
    return (arg1.getAttribute(`class`) || ``)
      .split(/\s+/)
      .map((item) => item.split(`-`).slice(0, -1).join(`-`));
  }
  add(arg1, arg2) {
    return this.canAdd(arg1, arg2)
      ? (this.remove(arg1), arg1.classList.add(`${this.keyName}-${arg2}`), true)
      : false;
  }
  remove(arg1) {
    Svr(arg1, this.keyName).forEach((item) => {
      arg1.classList.remove(item);
    });
    arg1.classList.length === 0 && arg1.removeAttribute(`class`);
  }
  value(arg1) {
    let result = (Svr(arg1, this.keyName)[0] || ``).slice(this.keyName.length + 1);
    return this.canAdd(arg1, result) ? result : ``;
  }
};
function Cvr(arg1) {
  let result = arg1.split(`-`),
    result2 = result
      .slice(1)
      .map((item) => item[0].toUpperCase() + item.slice(1))
      .join(``);
  return result[0] + result2;
}

var gQ = class extends fQ {
  static keys(arg1) {
    return (arg1.getAttribute(`style`) || ``).split(`;`).map((item) => item.split(`:`)[0].trim());
  }
  add(arg1, arg2) {
    return this.canAdd(arg1, arg2) ? ((arg1.style[Cvr(this.keyName)] = arg2), true) : false;
  }
  remove(arg1) {
    arg1.style[Cvr(this.keyName)] = ``;
    arg1.getAttribute(`style`) || arg1.removeAttribute(`style`);
  }
  value(arg1) {
    let value = arg1.style[Cvr(this.keyName)];
    return this.canAdd(arg1, value) ? value : ``;
  }
};
var _Q = class {
  constructor(arg1) {
    this.attributes = {};
    this.domNode = arg1;
    this.build();
  }
  attribute(arg1, arg2) {
    arg2
      ? arg1.add(this.domNode, arg2) &&
        (arg1.value(this.domNode) == null
          ? delete this.attributes[arg1.attrName]
          : (this.attributes[arg1.attrName] = arg1))
      : (arg1.remove(this.domNode), delete this.attributes[arg1.attrName]);
  }
  build() {
    this.attributes = {};
    let result = mQ.find(this.domNode);
    if (result == null) return;
    let result2 = fQ.keys(this.domNode),
      result3 = hQ.keys(this.domNode),
      result4 = gQ.keys(this.domNode);
    result2
      .concat(result3)
      .concat(result4)
      .forEach((item) => {
        let result5 = result.scroll.query(item, dQ.ATTRIBUTE);
        result5 instanceof fQ && (this.attributes[result5.attrName] = result5);
      });
  }
  copy(arg1) {
    Object.keys(this.attributes).forEach((item) => {
      let result = this.attributes[item].value(this.domNode);
      arg1.format(item, result);
    });
  }
  move(arg1) {
    this.copy(arg1);
    Object.keys(this.attributes).forEach((item) => {
      this.attributes[item].remove(this.domNode);
    });
    this.attributes = {};
  }
  values() {
    return Object.keys(this.attributes).reduce(
      (total, item) => ((total[item] = this.attributes[item].value(this.domNode)), total),
      {},
    );
  }
};
var wvr = class {
  constructor(arg1, arg2) {
    this.scroll = arg1;
    this.domNode = arg2;
    mQ.blots.set(arg2, this);
    this.prev = null;
    this.next = null;
  }
  static create(arg1) {
    if (this.tagName == null) throw new pQ(`Blot definition missing tagName`);
    let value, value2;
    Array.isArray(this.tagName)
      ? (typeof arg1 == `string`
          ? ((value2 = arg1.toUpperCase()),
            parseInt(value2, 10).toString() === value2 && (value2 = parseInt(value2, 10)))
          : typeof arg1 == `number` && (value2 = arg1),
        (value =
          typeof value2 == `number`
            ? document.createElement(this.tagName[value2 - 1])
            : value2 && this.tagName.indexOf(value2) > -1
              ? document.createElement(value2)
              : document.createElement(this.tagName[0])))
      : (value = document.createElement(this.tagName));
    this.className && value.classList.add(this.className);
    return value;
  }
  get statics() {
    return this.constructor;
  }
  attach() {}
  clone() {
    let result = this.domNode.cloneNode(false);
    return this.scroll.create(result);
  }
  detach() {
    this.parent != null && this.parent.removeChild(this);
    mQ.blots.delete(this.domNode);
  }
  deleteAt(arg1, arg2) {
    this.isolate(arg1, arg2).remove();
  }
  formatAt(arg1, arg2, arg3, arg4) {
    let result = this.isolate(arg1, arg2);
    if (this.scroll.query(arg3, dQ.BLOT) != null && arg4) result.wrap(arg3, arg4);
    else if (this.scroll.query(arg3, dQ.ATTRIBUTE) != null) {
      let result2 = this.scroll.create(this.statics.scope);
      result.wrap(result2);
      result2.format(arg3, arg4);
    }
  }
  insertAt(arg1, arg2, arg3) {
    let value = arg3 == null ? this.scroll.create(`text`, arg2) : this.scroll.create(arg2, arg3),
      result = this.split(arg1);
    this.parent.insertBefore(value, result || void 0);
  }
  isolate(arg1, arg2) {
    let result = this.split(arg1);
    if (result == null) throw Error(`Attempt to isolate at end`);
    result.split(arg2);
    return result;
  }
  length() {
    return 1;
  }
  offset(value = this.parent) {
    return this.parent == null || this === value
      ? 0
      : this.parent.children.offset(this) + this.parent.offset(value);
  }
  optimize(arg1) {
    this.statics.requiredContainer &&
      !(this.parent instanceof this.statics.requiredContainer) &&
      this.wrap(this.statics.requiredContainer.blotName);
  }
  remove() {
    this.domNode.parentNode != null && this.domNode.parentNode.removeChild(this.domNode);
    this.detach();
  }
  replaceWith(arg1, arg2) {
    let value = typeof arg1 == `string` ? this.scroll.create(arg1, arg2) : arg1;
    this.parent != null && (this.parent.insertBefore(value, this.next || void 0), this.remove());
    return value;
  }
  split(arg1, arg2) {
    return arg1 === 0 ? this : this.next;
  }
  update(arg1, arg2) {}
  wrap(arg1, arg2) {
    let value = typeof arg1 == `string` ? this.scroll.create(arg1, arg2) : arg1;
    if (
      (this.parent != null && this.parent.insertBefore(value, this.next || void 0),
      typeof value.appendChild != `function`)
    )
      throw new pQ(`Cannot wrap ${arg1}`);
    value.appendChild(this);
    return value;
  }
};
wvr.blotName = `abstract`;
var Tvr = wvr;
var Evr = class extends Tvr {
  static value(arg1) {
    return true;
  }
  index(arg1, arg2) {
    return this.domNode === arg1 ||
      this.domNode.compareDocumentPosition(arg1) & Node.DOCUMENT_POSITION_CONTAINED_BY
      ? Math.min(arg2, 1)
      : -1;
  }
  position(arg1, arg2) {
    let result = Array.from(this.parent.domNode.childNodes).indexOf(this.domNode);
    arg1 > 0 && (result += 1);
    return [this.parent.domNode, result];
  }
  value() {
    return {
      [this.statics.blotName]: this.statics.value(this.domNode) || true,
    };
  }
};
Evr.scope = dQ.INLINE_BLOT;
var vQ = Evr;
var Dvr = class {
  constructor() {
    this.head = null;
    this.tail = null;
    this.length = 0;
  }
  append(...value) {
    if ((this.insertBefore(value[0], null), value.length > 1)) {
      let result = value.slice(1);
      this.append(...result);
    }
  }
  at(arg1) {
    let result = this.iterator(),
      result2 = result();
    for (; result2 && arg1 > 0; ) (--arg1, (result2 = result()));
    return result2;
  }
  contains(arg1) {
    let result = this.iterator(),
      result2 = result();
    for (; result2; ) {
      if (result2 === arg1) return true;
      result2 = result();
    }
    return false;
  }
  indexOf(arg1) {
    let result = this.iterator(),
      result2 = result(),
      number = 0;
    for (; result2; ) {
      if (result2 === arg1) return number;
      number += 1;
      result2 = result();
    }
    return -1;
  }
  insertBefore(arg1, arg2) {
    arg1 != null &&
      (this.remove(arg1),
      (arg1.next = arg2),
      arg2 == null
        ? this.tail == null
          ? ((arg1.prev = null), (this.head = this.tail = arg1))
          : ((this.tail.next = arg1), (arg1.prev = this.tail), (this.tail = arg1))
        : ((arg1.prev = arg2.prev),
          arg2.prev != null && (arg2.prev.next = arg1),
          (arg2.prev = arg1),
          arg2 === this.head && (this.head = arg1)),
      (this.length += 1));
  }
  offset(arg1) {
    let number = 0,
      head = this.head;
    for (; head != null; ) {
      if (head === arg1) return number;
      number += head.length();
      head = head.next;
    }
    return -1;
  }
  remove(arg1) {
    this.contains(arg1) &&
      (arg1.prev != null && (arg1.prev.next = arg1.next),
      arg1.next != null && (arg1.next.prev = arg1.prev),
      arg1 === this.head && (this.head = arg1.next),
      arg1 === this.tail && (this.tail = arg1.prev),
      --this.length);
  }
  iterator(value = this.head) {
    return () => {
      let value2 = value;
      value != null && (value = value.next);
      return value2;
    };
  }
  find(arg1, value = false) {
    let result = this.iterator(),
      descriptor = result();
    for (; descriptor; ) {
      let result2 = descriptor.length();
      if (
        arg1 < result2 ||
        (value && arg1 === result2 && (descriptor.next == null || descriptor.next.length() !== 0))
      )
        return [descriptor, arg1];
      arg1 -= result2;
      descriptor = result();
    }
    return [null, 0];
  }
  forEach(arg1) {
    let result = this.iterator(),
      result2 = result();
    for (; result2; ) (arg1(result2), (result2 = result()));
  }
  forEachAt(arg1, arg2, arg3) {
    if (arg2 <= 0) return;
    let [value, value2] = this.find(arg1),
      value3 = arg1 - value2,
      result = this.iterator(value),
      result2 = result();
    for (; result2 && value3 < arg1 + arg2; ) {
      let result3 = result2.length();
      arg1 > value3
        ? arg3(result2, arg1 - value3, Math.min(arg2, value3 + result3 - arg1))
        : arg3(result2, 0, Math.min(result3, arg1 + arg2 - value3));
      value3 += result3;
      result2 = result();
    }
  }
  map(arg1) {
    return this.reduce((total, item) => (total.push(arg1(item)), total), []);
  }
  reduce(arg1, arg2) {
    let result = this.iterator(),
      descriptor = result();
    for (; descriptor; ) ((arg2 = arg1(arg2, descriptor)), (descriptor = result()));
    return arg2;
  }
};
function Ovr(arg1, arg2) {
  let result = arg2.find(arg1);
  if (result) return result;
  try {
    return arg2.create(arg1);
  } catch {
    let result2 = arg2.create(dQ.INLINE);
    Array.from(arg1.childNodes).forEach((item) => {
      result2.domNode.appendChild(item);
    });
    arg1.parentNode && arg1.parentNode.replaceChild(result2.domNode, arg1);
    result2.attach();
    return result2;
  }
}

var kvr = class value extends Tvr {
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.uiNode = null;
    this.build();
  }
  appendChild(arg1) {
    this.insertBefore(arg1);
  }
  attach() {
    super.attach();
    this.children.forEach((item) => {
      item.attach();
    });
  }
  attachUI(arg1) {
    this.uiNode != null && this.uiNode.remove();
    this.uiNode = arg1;
    value.uiClass && this.uiNode.classList.add(value.uiClass);
    this.uiNode.setAttribute(`contenteditable`, `false`);
    this.domNode.insertBefore(this.uiNode, this.domNode.firstChild);
  }
  build() {
    this.children = new Dvr();
    Array.from(this.domNode.childNodes)
      .filter((item) => item !== this.uiNode)
      .reverse()
      .forEach((item) => {
        try {
          let result = Ovr(item, this.scroll);
          this.insertBefore(result, this.children.head || void 0);
        } catch (error) {
          if (error instanceof pQ) return;
          throw error;
        }
      });
  }
  deleteAt(arg1, arg2) {
    if (arg1 === 0 && arg2 === this.length()) return this.remove();
    this.children.forEachAt(arg1, arg2, (arg12, arg22, arg3) => {
      arg12.deleteAt(arg22, arg3);
    });
  }
  descendant(arg1, value2 = 0) {
    let [value3, value4] = this.children.find(value2);
    return (arg1.blotName == null && arg1(value3)) || (arg1.blotName != null && value3 instanceof arg1)
      ? [value3, value4]
      : value3 instanceof value
        ? value3.descendant(arg1, value4)
        : [null, -1];
  }
  descendants(arg1, value2 = 0, value3 = Number.MAX_VALUE) {
    let items = [],
      value4 = value3;
    this.children.forEachAt(value2, value3, (arg12, arg2, arg3) => {
      ((arg1.blotName == null && arg1(arg12)) || (arg1.blotName != null && arg12 instanceof arg1)) &&
        items.push(arg12);
      arg12 instanceof value && (items = items.concat(arg12.descendants(arg1, arg2, value4)));
      value4 -= arg3;
    });
    return items;
  }
  detach() {
    this.children.forEach((item) => {
      item.detach();
    });
    super.detach();
  }
  enforceAllowedChildren() {
    let value2 = false;
    this.children.forEach((item) => {
      value2 ||
        this.statics.allowedChildren.some((item2) => item instanceof item2) ||
        (item.statics.scope === dQ.BLOCK_BLOT
          ? (item.next != null && this.splitAfter(item),
            item.prev != null && this.splitAfter(item.prev),
            item.parent.unwrap(),
            (value2 = true))
          : item instanceof value
            ? item.unwrap()
            : item.remove());
    });
  }
  formatAt(arg1, arg2, arg3, arg4) {
    this.children.forEachAt(arg1, arg2, (arg12, arg22, arg32) => {
      arg12.formatAt(arg22, arg32, arg3, arg4);
    });
  }
  insertAt(arg1, arg2, arg3) {
    let [value2, value3] = this.children.find(arg1);
    if (value2) value2.insertAt(value3, arg2, arg3);
    else {
      let value4 = arg3 == null ? this.scroll.create(`text`, arg2) : this.scroll.create(arg2, arg3);
      this.appendChild(value4);
    }
  }
  insertBefore(arg1, arg2) {
    arg1.parent != null && arg1.parent.children.remove(arg1);
    let value2 = null;
    this.children.insertBefore(arg1, arg2 || null);
    arg1.parent = this;
    arg2 != null && (value2 = arg2.domNode);
    (this.domNode.parentNode !== arg1.domNode || this.domNode.nextSibling !== value2) &&
      this.domNode.insertBefore(arg1.domNode, value2);
    arg1.attach();
  }
  length() {
    return this.children.reduce((total, item) => total + item.length(), 0);
  }
  moveChildren(arg1, arg2) {
    this.children.forEach((item) => {
      arg1.insertBefore(item, arg2);
    });
  }
  optimize(arg1) {
    if (
      (super.optimize(arg1),
      this.enforceAllowedChildren(),
      this.uiNode != null &&
        this.uiNode !== this.domNode.firstChild &&
        this.domNode.insertBefore(this.uiNode, this.domNode.firstChild),
      this.children.length === 0)
    ) {
      if (this.statics.defaultChild != null) {
        let result = this.scroll.create(this.statics.defaultChild.blotName);
        this.appendChild(result);
      } else this.remove();
    }
  }
  path(arg1, value2 = false) {
    let [value3, value4] = this.children.find(arg1, value2),
      items = [[this, arg1]];
    return value3 instanceof value
      ? items.concat(value3.path(value4, value2))
      : (value3 != null && items.push([value3, value4]), items);
  }
  removeChild(arg1) {
    this.children.remove(arg1);
  }
  replaceWith(arg1, arg2) {
    let value2 = typeof arg1 == `string` ? this.scroll.create(arg1, arg2) : arg1;
    value2 instanceof value && this.moveChildren(value2);
    return super.replaceWith(value2);
  }
  split(arg1, value2 = false) {
    if (!value2) {
      if (arg1 === 0) return this;
      if (arg1 === this.length()) return this.next;
    }
    let result = this.clone();
    this.parent && this.parent.insertBefore(result, this.next || void 0);
    this.children.forEachAt(arg1, this.length(), (arg12, arg2, arg3) => {
      let result2 = arg12.split(arg2, value2);
      result2 != null && result.appendChild(result2);
    });
    return result;
  }
  splitAfter(arg1) {
    let result = this.clone();
    for (; arg1.next != null; ) result.appendChild(arg1.next);
    this.parent && this.parent.insertBefore(result, this.next || void 0);
    return result;
  }
  unwrap() {
    this.parent && this.moveChildren(this.parent, this.next || void 0);
    this.remove();
  }
  update(arg1, arg2) {
    let items = [],
      items2 = [];
    arg1.forEach((item) => {
      item.target === this.domNode &&
        item.type === `childList` &&
        (items.push(...item.addedNodes), items2.push(...item.removedNodes));
    });
    items2.forEach((item) => {
      if (
        item.parentNode != null &&
        item.tagName !== `IFRAME` &&
        document.body.compareDocumentPosition(item) & Node.DOCUMENT_POSITION_CONTAINED_BY
      )
        return;
      let result = this.scroll.find(item);
      result != null &&
        (result.domNode.parentNode == null || result.domNode.parentNode === this.domNode) &&
        result.detach();
    });
    items
      .filter((item) => item.parentNode === this.domNode && item !== this.uiNode)
      .sort((left, right) =>
        left === right
          ? 0
          : left.compareDocumentPosition(right) & Node.DOCUMENT_POSITION_FOLLOWING
            ? 1
            : -1,
      )
      .forEach((item) => {
        let value2 = null;
        item.nextSibling != null && (value2 = this.scroll.find(item.nextSibling));
        let result = Ovr(item, this.scroll);
        (result.next !== value2 || result.next == null) &&
          (result.parent != null && result.parent.removeChild(this),
          this.insertBefore(result, value2 || void 0));
      });
    this.enforceAllowedChildren();
  }
};
kvr.uiClass = ``;
var yQ = kvr;
function Avr(arg1, arg2) {
  if (Object.keys(arg1).length !== Object.keys(arg2).length) return false;
  for (let value in arg1) if (arg1[value] !== arg2[value]) return false;
  return true;
}

var bQ = class value extends yQ {
  static create(arg1) {
    return super.create(arg1);
  }
  static formats(arg1, arg2) {
    let result = arg2.query(value.blotName);
    if (result == null || arg1.tagName !== result.tagName) {
      if (typeof this.tagName == `string`) return true;
      if (Array.isArray(this.tagName)) return arg1.tagName.toLowerCase();
    }
  }
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.attributes = new _Q(this.domNode);
  }
  format(arg1, arg2) {
    if (arg1 === this.statics.blotName && !arg2)
      (this.children.forEach((item) => {
        item instanceof value || (item = item.wrap(value.blotName, true));
        this.attributes.copy(item);
      }),
        this.unwrap());
    else {
      let result = this.scroll.query(arg1, dQ.INLINE);
      if (result == null) return;
      result instanceof fQ
        ? this.attributes.attribute(result, arg2)
        : arg2 &&
          (arg1 !== this.statics.blotName || this.formats()[arg1] !== arg2) &&
          this.replaceWith(arg1, arg2);
    }
  }
  formats() {
    let result = this.attributes.values(),
      result2 = this.statics.formats(this.domNode, this.scroll);
    result2 != null && (result[this.statics.blotName] = result2);
    return result;
  }
  formatAt(arg1, arg2, arg3, arg4) {
    this.formats()[arg3] != null || this.scroll.query(arg3, dQ.ATTRIBUTE)
      ? this.isolate(arg1, arg2).format(arg3, arg4)
      : super.formatAt(arg1, arg2, arg3, arg4);
  }
  optimize(arg1) {
    super.optimize(arg1);
    let result = this.formats();
    if (Object.keys(result).length === 0) return this.unwrap();
    let next = this.next;
    next instanceof value &&
      next.prev === this &&
      Avr(result, next.formats()) &&
      (next.moveChildren(this), next.remove());
  }
  replaceWith(arg1, arg2) {
    let result = super.replaceWith(arg1, arg2);
    this.attributes.copy(result);
    return result;
  }
  update(arg1, arg2) {
    super.update(arg1, arg2);
    arg1.some((item) => item.target === this.domNode && item.type === `attributes`) &&
      this.attributes.build();
  }
  wrap(arg1, arg2) {
    let result = super.wrap(arg1, arg2);
    result instanceof value && this.attributes.move(result);
    return result;
  }
};
((bQ.allowedChildren = [bQ, vQ]),
  (bQ.blotName = `inline`),
  (bQ.scope = dQ.INLINE_BLOT),
  (bQ.tagName = `SPAN`));
var jvr = bQ;
var xQ = class value extends yQ {
  static create(arg1) {
    return super.create(arg1);
  }
  static formats(arg1, arg2) {
    let result = arg2.query(value.blotName);
    if (result == null || arg1.tagName !== result.tagName) {
      if (typeof this.tagName == `string`) return true;
      if (Array.isArray(this.tagName)) return arg1.tagName.toLowerCase();
    }
  }
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.attributes = new _Q(this.domNode);
  }
  format(arg1, arg2) {
    let result = this.scroll.query(arg1, dQ.BLOCK);
    result != null &&
      (result instanceof fQ
        ? this.attributes.attribute(result, arg2)
        : arg1 === this.statics.blotName && !arg2
          ? this.replaceWith(value.blotName)
          : arg2 &&
            (arg1 !== this.statics.blotName || this.formats()[arg1] !== arg2) &&
            this.replaceWith(arg1, arg2));
  }
  formats() {
    let result = this.attributes.values(),
      result2 = this.statics.formats(this.domNode, this.scroll);
    result2 != null && (result[this.statics.blotName] = result2);
    return result;
  }
  formatAt(arg1, arg2, arg3, arg4) {
    this.scroll.query(arg3, dQ.BLOCK) == null
      ? super.formatAt(arg1, arg2, arg3, arg4)
      : this.format(arg3, arg4);
  }
  insertAt(arg1, arg2, arg3) {
    if (arg3 == null || this.scroll.query(arg2, dQ.INLINE) != null) super.insertAt(arg1, arg2, arg3);
    else {
      let result = this.split(arg1);
      if (result != null) {
        let result2 = this.scroll.create(arg2, arg3);
        result.parent.insertBefore(result2, result);
      } else throw Error(`Attempt to insertAt after block boundaries`);
    }
  }
  replaceWith(arg1, arg2) {
    let result = super.replaceWith(arg1, arg2);
    this.attributes.copy(result);
    return result;
  }
  update(arg1, arg2) {
    super.update(arg1, arg2);
    arg1.some((item) => item.target === this.domNode && item.type === `attributes`) &&
      this.attributes.build();
  }
};
((xQ.blotName = `block`),
  (xQ.scope = dQ.BLOCK_BLOT),
  (xQ.tagName = `P`),
  (xQ.allowedChildren = [jvr, xQ, vQ]));
var SQ = xQ;
var Mvr = class extends yQ {
  checkMerge() {
    return this.next !== null && this.next.statics.blotName === this.statics.blotName;
  }
  deleteAt(arg1, arg2) {
    super.deleteAt(arg1, arg2);
    this.enforceAllowedChildren();
  }
  formatAt(arg1, arg2, arg3, arg4) {
    super.formatAt(arg1, arg2, arg3, arg4);
    this.enforceAllowedChildren();
  }
  insertAt(arg1, arg2, arg3) {
    super.insertAt(arg1, arg2, arg3);
    this.enforceAllowedChildren();
  }
  optimize(arg1) {
    super.optimize(arg1);
    this.children.length > 0 &&
      this.next != null &&
      this.checkMerge() &&
      (this.next.moveChildren(this), this.next.remove());
  }
};
((Mvr.blotName = `container`), (Mvr.scope = dQ.BLOCK_BLOT));
var CQ = Mvr;
var wQ = class extends vQ {
  static formats(arg1, arg2) {}
  format(arg1, arg2) {
    super.formatAt(0, this.length(), arg1, arg2);
  }
  formatAt(arg1, arg2, arg3, arg4) {
    arg1 === 0 && arg2 === this.length()
      ? this.format(arg3, arg4)
      : super.formatAt(arg1, arg2, arg3, arg4);
  }
  formats() {
    return this.statics.formats(this.domNode, this.scroll);
  }
};
var Nvr = {
  attributes: true,
  characterData: true,
  characterDataOldValue: true,
  childList: true,
  subtree: true,
};
var Pvr = 100;
var TQ = class extends yQ {
  constructor(arg1, arg2) {
    super(null, arg2);
    this.registry = arg1;
    this.scroll = this;
    this.build();
    this.observer = new MutationObserver((arg12) => {
      this.update(arg12);
    });
    this.observer.observe(this.domNode, Nvr);
    this.attach();
  }
  create(arg1, arg2) {
    return this.registry.create(this, arg1, arg2);
  }
  find(arg1, value = false) {
    let result = this.registry.find(arg1, value);
    return result
      ? result.scroll === this
        ? result
        : value
          ? this.find(result.scroll.domNode.parentNode, true)
          : null
      : null;
  }
  query(arg1, value = dQ.ANY) {
    return this.registry.query(arg1, value);
  }
  register(...value) {
    return this.registry.register(...value);
  }
  build() {
    this.scroll != null && super.build();
  }
  detach() {
    super.detach();
    this.observer.disconnect();
  }
  deleteAt(arg1, arg2) {
    this.update();
    arg1 === 0 && arg2 === this.length()
      ? this.children.forEach((item) => {
          item.remove();
        })
      : super.deleteAt(arg1, arg2);
  }
  formatAt(arg1, arg2, arg3, arg4) {
    this.update();
    super.formatAt(arg1, arg2, arg3, arg4);
  }
  insertAt(arg1, arg2, arg3) {
    this.update();
    super.insertAt(arg1, arg2, arg3);
  }
  optimize(value = [], value2 = {}) {
    super.optimize(value2);
    let value3 = value2.mutationsMap || new WeakMap(),
      result = Array.from(this.observer.takeRecords());
    for (; result.length > 0; ) value.push(result.pop());
    let handleAction = (arg1, value5 = true) => {
        arg1 == null ||
          arg1 === this ||
          (arg1.domNode.parentNode != null &&
            (value3.has(arg1.domNode) || value3.set(arg1.domNode, []),
            value5 && handleAction(arg1.parent)));
      },
      handleAction2 = (arg1) => {
        value3.has(arg1.domNode) &&
          (arg1 instanceof yQ && arg1.children.forEach(handleAction2),
          value3.delete(arg1.domNode),
          arg1.optimize(value2));
      },
      value4 = value;
    for (let number = 0; value4.length > 0; number += 1) {
      if (number >= Pvr) throw Error(`[Parchment] Maximum optimize iterations reached`);
      for (
        value4.forEach((item) => {
          let result2 = this.find(item.target, true);
          result2 != null &&
            (result2.domNode === item.target &&
              (item.type === `childList`
                ? (handleAction(this.find(item.previousSibling, false)),
                  Array.from(item.addedNodes).forEach((item2) => {
                    let result3 = this.find(item2, false);
                    handleAction(result3, false);
                    result3 instanceof yQ &&
                      result3.children.forEach((item3) => {
                        handleAction(item3, false);
                      });
                  }))
                : item.type === `attributes` && handleAction(result2.prev)),
            handleAction(result2));
        }),
          this.children.forEach(handleAction2),
          value4 = Array.from(this.observer.takeRecords()),
          result = value4.slice();
        result.length > 0;

      )
        value.push(result.pop());
    }
  }
  update(arg1, value = {}) {
    arg1 ||= this.observer.takeRecords();
    let value2 = new WeakMap();
    arg1
      .map((item) => {
        let result = this.find(item.target, true);
        return result == null
          ? null
          : value2.has(result.domNode)
            ? (value2.get(result.domNode).push(item), null)
            : (value2.set(result.domNode, [item]), result);
      })
      .forEach((item) => {
        item != null &&
          item !== this &&
          value2.has(item.domNode) &&
          item.update(value2.get(item.domNode) || [], value);
      });
    value.mutationsMap = value2;
    value2.has(this.domNode) && super.update(value2.get(this.domNode), value);
    this.optimize(arg1, value);
  }
};
((TQ.blotName = `scroll`),
  (TQ.defaultChild = SQ),
  (TQ.allowedChildren = [SQ, CQ]),
  (TQ.scope = dQ.BLOCK_BLOT),
  (TQ.tagName = `DIV`));
var Fvr = TQ;
var Ivr = class value extends vQ {
  static create(arg1) {
    return document.createTextNode(arg1);
  }
  static value(arg1) {
    return arg1.data;
  }
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.text = this.statics.value(this.domNode);
  }
  deleteAt(arg1, arg2) {
    this.domNode.data = this.text = this.text.slice(0, arg1) + this.text.slice(arg1 + arg2);
  }
  index(arg1, arg2) {
    return this.domNode === arg1 ? arg2 : -1;
  }
  insertAt(arg1, arg2, arg3) {
    arg3 == null
      ? ((this.text = this.text.slice(0, arg1) + arg2 + this.text.slice(arg1)),
        (this.domNode.data = this.text))
      : super.insertAt(arg1, arg2, arg3);
  }
  length() {
    return this.text.length;
  }
  optimize(arg1) {
    super.optimize(arg1);
    this.text = this.statics.value(this.domNode);
    this.text.length === 0
      ? this.remove()
      : this.next instanceof value &&
        this.next.prev === this &&
        (this.insertAt(this.length(), this.next.value()), this.next.remove());
  }
  position(arg1, value2 = false) {
    return [this.domNode, arg1];
  }
  split(arg1, value2 = false) {
    if (!value2) {
      if (arg1 === 0) return this;
      if (arg1 === this.length()) return this.next;
    }
    let result = this.scroll.create(this.domNode.splitText(arg1));
    this.parent.insertBefore(result, this.next || void 0);
    this.text = this.statics.value(this.domNode);
    return result;
  }
  update(arg1, arg2) {
    arg1.some((item) => item.type === `characterData` && item.target === this.domNode) &&
      (this.text = this.statics.value(this.domNode));
  }
  value() {
    return this.text;
  }
};
((Ivr.blotName = `text`), (Ivr.scope = dQ.INLINE_BLOT));
var EQ = Ivr;
var Lvr = createCommonJS((arg1, arg2) => {
  var value = -1,
    number = 1,
    number2 = 0;
  function handleAction(arg12, arg22, arg3, arg4, arg5) {
    if (arg12 === arg22) return arg12 ? [[number2, arg12]] : [];
    if (arg3 != null) {
      var result = handleAction18(arg12, arg22, arg3);
      if (result) return result;
    }
    var result2 = handleAction5(arg12, arg22),
      result3 = arg12.substring(0, result2);
    arg12 = arg12.substring(result2);
    arg22 = arg22.substring(result2);
    result2 = handleAction7(arg12, arg22);
    var result4 = arg12.substring(arg12.length - result2);
    arg12 = arg12.substring(0, arg12.length - result2);
    arg22 = arg22.substring(0, arg22.length - result2);
    var result5 = handleAction2(arg12, arg22);
    result3 && result5.unshift([number2, result3]);
    result4 && result5.push([number2, result4]);
    handleAction11(result5, arg5);
    arg4 && handleAction9(result5);
    return result5;
  }
  function handleAction2(arg12, arg22) {
    var value7;
    if (!arg12) return [[number, arg22]];
    if (!arg22) return [[value, arg12]];
    var value8 = arg12.length > arg22.length ? arg12 : arg22,
      value9 = arg12.length > arg22.length ? arg22 : arg12,
      result = value8.indexOf(value9);
    if (result !== -1)
      return (
        (value7 = [
          [number, value8.substring(0, result)],
          [number2, value9],
          [number, value8.substring(result + value9.length)],
        ]),
        arg12.length > arg22.length && (value7[0][0] = value7[2][0] = value),
        value7
      );
    if (value9.length === 1)
      return [
        [value, arg12],
        [number, arg22],
      ];
    var result2 = handleAction8(arg12, arg22);
    if (result2) {
      var value10 = result2[0],
        value11 = result2[1],
        value12 = result2[2],
        value13 = result2[3],
        value14 = result2[4],
        result3 = handleAction(value10, value12),
        result4 = handleAction(value11, value13);
      return result3.concat([[number2, value14]], result4);
    }
    return handleAction3(arg12, arg22);
  }
  function handleAction3(arg12, arg22) {
    for (
      var value7 = arg12.length,
        value8 = arg22.length,
        result = Math.ceil((value7 + value8) / 2),
        value9 = result,
        value10 = 2 * result,
        result2 = Array(value10),
        result3 = Array(value10),
        number3 = 0;
      number3 < value10;
      number3++
    )
      ((result2[number3] = -1), (result3[number3] = -1));
    result2[value9 + 1] = 0;
    result3[value9 + 1] = 0;
    for (
      var value11 = value7 - value8,
        value12 = value11 % 2 != 0,
        number4 = 0,
        number5 = 0,
        number6 = 0,
        number7 = 0,
        number8 = 0;
      number8 < result;
      number8++
    ) {
      for (var value13 = -number8 + number4; value13 <= number8 - number5; value13 += 2) {
        for (
          var value14 = value9 + value13,
            value15 =
              value13 === -number8 ||
              (value13 !== number8 && result2[value14 - 1] < result2[value14 + 1])
                ? result2[value14 + 1]
                : result2[value14 - 1] + 1,
            value16 = value15 - value13;
          value15 < value7 && value16 < value8 && arg12.charAt(value15) === arg22.charAt(value16);

        )
          (value15++, value16++);
        if (((result2[value14] = value15), value15 > value7)) number5 += 2;
        else if (value16 > value8) number4 += 2;
        else if (value12) {
          var value17 = value9 + value11 - value13;
          if (value17 >= 0 && value17 < value10 && result3[value17] !== -1) {
            var value18 = value7 - result3[value17];
            if (value15 >= value18) return handleAction4(arg12, arg22, value15, value16);
          }
        }
      }
      for (var value19 = -number8 + number6; value19 <= number8 - number7; value19 += 2) {
        for (
          var value17 = value9 + value19,
            value18 =
              value19 === -number8 ||
              (value19 !== number8 && result3[value17 - 1] < result3[value17 + 1])
                ? result3[value17 + 1]
                : result3[value17 - 1] + 1,
            value20 = value18 - value19;
          value18 < value7 &&
          value20 < value8 &&
          arg12.charAt(value7 - value18 - 1) === arg22.charAt(value8 - value20 - 1);

        )
          (value18++, value20++);
        if (((result3[value17] = value18), value18 > value7)) number7 += 2;
        else if (value20 > value8) number6 += 2;
        else if (!value12) {
          var value14 = value9 + value11 - value19;
          if (value14 >= 0 && value14 < value10 && result2[value14] !== -1) {
            var value15 = result2[value14],
              value16 = value9 + value15 - value14;
            if (((value18 = value7 - value18), value15 >= value18))
              return handleAction4(arg12, arg22, value15, value16);
          }
        }
      }
    }
    return [
      [value, arg12],
      [number, arg22],
    ];
  }
  function handleAction4(arg12, arg22, arg3, arg4) {
    var result = arg12.substring(0, arg3),
      result2 = arg22.substring(0, arg4),
      result3 = arg12.substring(arg3),
      result4 = arg22.substring(arg4),
      result5 = handleAction(result, result2),
      result6 = handleAction(result3, result4);
    return result5.concat(result6);
  }
  function handleAction5(arg12, arg22) {
    if (!arg12 || !arg22 || arg12.charAt(0) !== arg22.charAt(0)) return 0;
    for (
      var number3 = 0, result = Math.min(arg12.length, arg22.length), value7 = result, number4 = 0;
      number3 < value7;

    )
      (arg12.substring(number4, value7) == arg22.substring(number4, value7)
        ? ((number3 = value7), (number4 = number3))
        : (result = value7),
        (value7 = Math.floor((result - number3) / 2 + number3)));
    handleAction12(arg12.charCodeAt(value7 - 1)) && value7--;
    return value7;
  }
  function handleAction6(arg12, arg22) {
    var value7 = arg12.length,
      value8 = arg22.length;
    if (value7 == 0 || value8 == 0) return 0;
    value7 > value8
      ? (arg12 = arg12.substring(value7 - value8))
      : value7 < value8 && (arg22 = arg22.substring(0, value7));
    var result = Math.min(value7, value8);
    if (arg12 == arg22) return result;
    for (var number3 = 0, number4 = 1; ; ) {
      var result2 = arg12.substring(result - number4),
        result3 = arg22.indexOf(result2);
      if (result3 == -1) return number3;
      number4 += result3;
      (result3 == 0 || arg12.substring(result - number4) == arg22.substring(0, number4)) &&
        ((number3 = number4), number4++);
    }
  }
  function handleAction7(arg12, arg22) {
    if (!arg12 || !arg22 || arg12.slice(-1) !== arg22.slice(-1)) return 0;
    for (
      var number3 = 0, result = Math.min(arg12.length, arg22.length), value7 = result, number4 = 0;
      number3 < value7;

    )
      (arg12.substring(arg12.length - value7, arg12.length - number4) ==
      arg22.substring(arg22.length - value7, arg22.length - number4)
        ? ((number3 = value7), (number4 = number3))
        : (result = value7),
        (value7 = Math.floor((result - number3) / 2 + number3)));
    handleAction13(arg12.charCodeAt(arg12.length - value7)) && value7--;
    return value7;
  }
  function handleAction8(arg12, arg22) {
    var value7 = arg12.length > arg22.length ? arg12 : arg22,
      value8 = arg12.length > arg22.length ? arg22 : arg12;
    if (value7.length < 4 || value8.length * 2 < value7.length) return null;
    function handleAction20(arg13, arg23, arg3) {
      for (
        var result = arg13.substring(arg3, arg3 + Math.floor(arg13.length / 4)),
          value17 = -1,
          text = ``,
          value18,
          value19,
          value20,
          value21;
        (value17 = arg23.indexOf(result, value17 + 1)) !== -1;

      ) {
        var result2 = handleAction5(arg13.substring(arg3), arg23.substring(value17)),
          result3 = handleAction7(arg13.substring(0, arg3), arg23.substring(0, value17));
        text.length < result3 + result2 &&
          ((text =
            arg23.substring(value17 - result3, value17) + arg23.substring(value17, value17 + result2)),
          (value18 = arg13.substring(0, arg3 - result3)),
          (value19 = arg13.substring(arg3 + result2)),
          (value20 = arg23.substring(0, value17 - result3)),
          (value21 = arg23.substring(value17 + result2)));
      }
      return text.length * 2 >= arg13.length ? [value18, value19, value20, value21, text] : null;
    }
    var value9 = handleAction20(value7, value8, Math.ceil(value7.length / 4)),
      value10 = handleAction20(value7, value8, Math.ceil(value7.length / 2)),
      value11;
    if (!value9 && !value10) return null;
    value11 = value10 ? (value9 && value9[4].length > value10[4].length ? value9 : value10) : value9;
    var value12, value13, value14, value15;
    arg12.length > arg22.length
      ? ((value12 = value11[0]), (value13 = value11[1]), (value14 = value11[2]), (value15 = value11[3]))
      : ((value14 = value11[0]), (value15 = value11[1]), (value12 = value11[2]), (value13 = value11[3]));
    var value16 = value11[4];
    return [value12, value13, value14, value15, value16];
  }
  function handleAction9(arg12) {
    for (
      var value7 = false,
        items = [],
        number3 = 0,
        value8 = null,
        number4 = 0,
        number5 = 0,
        number6 = 0,
        number7 = 0,
        number8 = 0;
      number4 < arg12.length;

    )
      (arg12[number4][0] == number2
        ? ((items[number3++] = number4),
          (number5 = number7),
          (number6 = number8),
          (number7 = 0),
          (number8 = 0),
          (value8 = arg12[number4][1]))
        : (arg12[number4][0] == number
            ? (number7 += arg12[number4][1].length)
            : (number8 += arg12[number4][1].length),
          value8 &&
            value8.length <= Math.max(number5, number6) &&
            value8.length <= Math.max(number7, number8) &&
            (arg12.splice(items[number3 - 1], 0, [value, value8]),
            (arg12[items[number3 - 1] + 1][0] = number),
            number3--,
            number3--,
            (number4 = number3 > 0 ? items[number3 - 1] : -1),
            (number5 = 0),
            (number6 = 0),
            (number7 = 0),
            (number8 = 0),
            (value8 = null),
            (value7 = true))),
        number4++);
    for (value7 && handleAction11(arg12), handleAction10(arg12), number4 = 1; number4 < arg12.length; ) {
      if (arg12[number4 - 1][0] == value && arg12[number4][0] == number) {
        var value9 = arg12[number4 - 1][1],
          value10 = arg12[number4][1],
          result = handleAction6(value9, value10),
          result2 = handleAction6(value10, value9);
        result >= result2
          ? (result >= value9.length / 2 || result >= value10.length / 2) &&
            (arg12.splice(number4, 0, [number2, value10.substring(0, result)]),
            (arg12[number4 - 1][1] = value9.substring(0, value9.length - result)),
            (arg12[number4 + 1][1] = value10.substring(result)),
            number4++)
          : (result2 >= value9.length / 2 || result2 >= value10.length / 2) &&
            (arg12.splice(number4, 0, [number2, value9.substring(0, result2)]),
            (arg12[number4 - 1][0] = number),
            (arg12[number4 - 1][1] = value10.substring(0, value10.length - result2)),
            (arg12[number4 + 1][0] = value),
            (arg12[number4 + 1][1] = value9.substring(result2)),
            number4++);
        number4++;
      }
      number4++;
    }
  }
  var value2 = /[^a-zA-Z0-9]/,
    value3 = /\s/,
    value4 = /[\r\n]/,
    value5 = /\n\r?\n$/,
    value6 = /^\r?\n\r?\n/;
  function handleAction10(arg12) {
    function handleAction20(arg13, arg22) {
      if (!arg13 || !arg22) return 6;
      var result3 = arg13.charAt(arg13.length - 1),
        result4 = arg22.charAt(0),
        result5 = result3.match(value2),
        result6 = result4.match(value2),
        value15 = result5 && result3.match(value3),
        value16 = result6 && result4.match(value3),
        value17 = value15 && result3.match(value4),
        value18 = value16 && result4.match(value4),
        value19 = value17 && arg13.match(value5),
        value20 = value18 && arg22.match(value6);
      return value19 || value20
        ? 5
        : value17 || value18
          ? 4
          : result5 && !value15 && value16
            ? 3
            : value15 || value16
              ? 2
              : result5 || result6
                ? 1
                : 0;
    }
    for (var number3 = 1; number3 < arg12.length - 1; ) {
      if (arg12[number3 - 1][0] == number2 && arg12[number3 + 1][0] == number2) {
        var value7 = arg12[number3 - 1][1],
          value8 = arg12[number3][1],
          value9 = arg12[number3 + 1][1],
          result = handleAction7(value7, value8);
        if (result) {
          var result2 = value8.substring(value8.length - result);
          value7 = value7.substring(0, value7.length - result);
          value8 = result2 + value8.substring(0, value8.length - result);
          value9 = result2 + value9;
        }
        for (
          var value10 = value7,
            value11 = value8,
            value12 = value9,
            value13 = handleAction20(value7, value8) + handleAction20(value8, value9);
          value8.charAt(0) === value9.charAt(0);

        ) {
          value7 += value8.charAt(0);
          value8 = value8.substring(1) + value9.charAt(0);
          value9 = value9.substring(1);
          var value14 = handleAction20(value7, value8) + handleAction20(value8, value9);
          value14 >= value13 &&
            ((value13 = value14), (value10 = value7), (value11 = value8), (value12 = value9));
        }
        arg12[number3 - 1][1] != value10 &&
          (value10 ? (arg12[number3 - 1][1] = value10) : (arg12.splice(number3 - 1, 1), number3--),
          (arg12[number3][1] = value11),
          value12 ? (arg12[number3 + 1][1] = value12) : (arg12.splice(number3 + 1, 1), number3--));
      }
      number3++;
    }
  }
  function handleAction11(arg12, arg22) {
    arg12.push([number2, ``]);
    for (
      var number3 = 0, number4 = 0, number5 = 0, text = ``, text2 = ``, value7;
      number3 < arg12.length;

    )
      if (number3 < arg12.length - 1 && !arg12[number3][1]) arg12.splice(number3, 1);
      else
        switch (arg12[number3][0]) {
          case number:
            (number5++, (text2 += arg12[number3][1]), number3++);
            break;
          case value:
            (number4++, (text += arg12[number3][1]), number3++);
            break;
          case number2:
            var value8 = number3 - number5 - number4 - 1;
            if (arg22) {
              if (value8 >= 0 && handleAction15(arg12[value8][1])) {
                var result = arg12[value8][1].slice(-1);
                if (
                  ((arg12[value8][1] = arg12[value8][1].slice(0, -1)),
                  (text = result + text),
                  (text2 = result + text2),
                  !arg12[value8][1])
                ) {
                  arg12.splice(value8, 1);
                  number3--;
                  var value9 = value8 - 1;
                  arg12[value9] &&
                    arg12[value9][0] === number &&
                    (number5++, (text2 = arg12[value9][1] + text2), value9--);
                  arg12[value9] &&
                    arg12[value9][0] === value &&
                    (number4++, (text = arg12[value9][1] + text), value9--);
                  value8 = value9;
                }
              }
              if (handleAction14(arg12[number3][1])) {
                var result = arg12[number3][1].charAt(0);
                arg12[number3][1] = arg12[number3][1].slice(1);
                text += result;
                text2 += result;
              }
            }
            if (number3 < arg12.length - 1 && !arg12[number3][1]) {
              arg12.splice(number3, 1);
              break;
            }
            if (text.length > 0 || text2.length > 0) {
              text.length > 0 &&
                text2.length > 0 &&
                ((value7 = handleAction5(text2, text)),
                value7 !== 0 &&
                  (value8 >= 0
                    ? (arg12[value8][1] += text2.substring(0, value7))
                    : (arg12.splice(0, 0, [number2, text2.substring(0, value7)]), number3++),
                  (text2 = text2.substring(value7)),
                  (text = text.substring(value7))),
                (value7 = handleAction7(text2, text)),
                value7 !== 0 &&
                  ((arg12[number3][1] = text2.substring(text2.length - value7) + arg12[number3][1]),
                  (text2 = text2.substring(0, text2.length - value7)),
                  (text = text.substring(0, text.length - value7))));
              var value10 = number5 + number4;
              text.length === 0 && text2.length === 0
                ? (arg12.splice(number3 - value10, value10), (number3 -= value10))
                : text.length === 0
                  ? (arg12.splice(number3 - value10, value10, [number, text2]),
                    (number3 = number3 - value10 + 1))
                  : text2.length === 0
                    ? (arg12.splice(number3 - value10, value10, [value, text]),
                      (number3 = number3 - value10 + 1))
                    : (arg12.splice(number3 - value10, value10, [value, text], [number, text2]),
                      (number3 = number3 - value10 + 2));
            }
            (number3 !== 0 && arg12[number3 - 1][0] === number2
              ? ((arg12[number3 - 1][1] += arg12[number3][1]), arg12.splice(number3, 1))
              : number3++,
              (number5 = 0),
              (number4 = 0),
              (text = ``),
              (text2 = ``));
        }
    arg12[arg12.length - 1][1] === `` && arg12.pop();
    var value11 = false;
    for (number3 = 1; number3 < arg12.length - 1; )
      (arg12[number3 - 1][0] === number2 &&
        arg12[number3 + 1][0] === number2 &&
        (arg12[number3][1].substring(arg12[number3][1].length - arg12[number3 - 1][1].length) ===
        arg12[number3 - 1][1]
          ? ((arg12[number3][1] =
              arg12[number3 - 1][1] +
              arg12[number3][1].substring(0, arg12[number3][1].length - arg12[number3 - 1][1].length)),
            (arg12[number3 + 1][1] = arg12[number3 - 1][1] + arg12[number3 + 1][1]),
            arg12.splice(number3 - 1, 1),
            (value11 = true))
          : arg12[number3][1].substring(0, arg12[number3 + 1][1].length) == arg12[number3 + 1][1] &&
            ((arg12[number3 - 1][1] += arg12[number3 + 1][1]),
            (arg12[number3][1] =
              arg12[number3][1].substring(arg12[number3 + 1][1].length) + arg12[number3 + 1][1]),
            arg12.splice(number3 + 1, 1),
            (value11 = true))),
        number3++);
    value11 && handleAction11(arg12, arg22);
  }
  function handleAction12(arg12) {
    return arg12 >= 55296 && arg12 <= 56319;
  }
  function handleAction13(arg12) {
    return arg12 >= 56320 && arg12 <= 57343;
  }
  function handleAction14(arg12) {
    return handleAction13(arg12.charCodeAt(0));
  }
  function handleAction15(arg12) {
    return handleAction12(arg12.charCodeAt(arg12.length - 1));
  }
  function handleAction16(arg12) {
    for (var items = [], number3 = 0; number3 < arg12.length; number3++)
      arg12[number3][1].length > 0 && items.push(arg12[number3]);
    return items;
  }
  function handleAction17(arg12, arg22, arg3, arg4) {
    return handleAction15(arg12) || handleAction14(arg4)
      ? null
      : handleAction16([
          [number2, arg12],
          [value, arg22],
          [number, arg3],
          [number2, arg4],
        ]);
  }
  function handleAction18(arg12, arg22, arg3) {
    var value7 =
        typeof arg3 == `number`
          ? {
              index: arg3,
              length: 0,
            }
          : arg3.oldRange,
      value8 = typeof arg3 == `number` ? null : arg3.newRange,
      value9 = arg12.length,
      value10 = arg22.length;
    if (value7.length === 0 && (value8 === null || value8.length === 0)) {
      var index = value7.index,
        result = arg12.slice(0, index),
        result2 = arg12.slice(index),
        value11 = value8 ? value8.index : null;
      e: {
        var value12 = index + value10 - value9;
        if ((value11 !== null && value11 !== value12) || value12 < 0 || value12 > value10) break e;
        var result3 = arg22.slice(0, value12),
          result4 = arg22.slice(value12);
        if (result4 !== result2) break e;
        var result5 = Math.min(index, value12),
          result6 = result.slice(0, result5),
          result7 = result3.slice(0, result5);
        if (result6 !== result7) break e;
        var result8 = result.slice(result5),
          result9 = result3.slice(result5);
        return handleAction17(result6, result8, result9, result2);
      }
      e: {
        if (value11 !== null && value11 !== index) break e;
        var value13 = index,
          result3 = arg22.slice(0, value13),
          result4 = arg22.slice(value13);
        if (result3 !== result) break e;
        var result10 = Math.min(value9 - value13, value10 - value13),
          result11 = result2.slice(result2.length - result10),
          result12 = result4.slice(result4.length - result10);
        if (result11 !== result12) break e;
        var result8 = result2.slice(0, result2.length - result10),
          result9 = result4.slice(0, result4.length - result10);
        return handleAction17(result, result8, result9, result11);
      }
    }
    if (value7.length > 0 && value8 && value8.length === 0)
      e: {
        var result6 = arg12.slice(0, value7.index),
          result11 = arg12.slice(value7.index + value7.length),
          result5 = result6.length,
          result10 = result11.length;
        if (value10 < result5 + result10) break e;
        var result7 = arg22.slice(0, result5),
          result12 = arg22.slice(value10 - result10);
        if (result6 !== result7 || result11 !== result12) break e;
        var result8 = arg12.slice(result5, value9 - result10),
          result9 = arg22.slice(result5, value10 - result10);
        return handleAction17(result6, result8, result9, result11);
      }
    return null;
  }
  function handleAction19(arg12, arg22, arg3, arg4) {
    return handleAction(arg12, arg22, arg3, arg4, true);
  }
  handleAction19.INSERT = number;
  handleAction19.DELETE = value;
  handleAction19.EQUAL = number2;
  arg2.exports = handleAction19;
});
var Rvr = createCommonJS((arg1, arg2) => {
  var text = `__lodash_hash_undefined__`,
    number = 0x1fffffffffffff,
    text2 = `[object Arguments]`,
    text3 = `[object Array]`,
    text4 = `[object Boolean]`,
    text5 = `[object Date]`,
    text6 = `[object Error]`,
    text7 = `[object Function]`,
    text8 = `[object GeneratorFunction]`,
    text9 = `[object Map]`,
    text10 = `[object Number]`,
    text11 = `[object Object]`,
    text12 = `[object Promise]`,
    text13 = `[object RegExp]`,
    text14 = `[object Set]`,
    text15 = `[object String]`,
    text16 = `[object Symbol]`,
    text17 = `[object WeakMap]`,
    text18 = `[object ArrayBuffer]`,
    text19 = `[object DataView]`,
    text20 = `[object Float32Array]`,
    text21 = `[object Float64Array]`,
    text22 = `[object Int8Array]`,
    text23 = `[object Int16Array]`,
    text24 = `[object Int32Array]`,
    text25 = `[object Uint8Array]`,
    text26 = `[object Uint8ClampedArray]`,
    text27 = `[object Uint16Array]`,
    text28 = `[object Uint32Array]`,
    value = /[\\^$.*+?()[\]{}|]/g,
    value2 = /\w*$/,
    value3 = /^\[object .+?Constructor\]$/,
    value4 = /^(?:0|[1-9]\d*)$/,
    options = {};
  options[text2] =
    options[text3] =
    options[text18] =
    options[text19] =
    options[text4] =
    options[text5] =
    options[text20] =
    options[text21] =
    options[text22] =
    options[text23] =
    options[text24] =
    options[text9] =
    options[text10] =
    options[text11] =
    options[text13] =
    options[text14] =
    options[text15] =
    options[text16] =
    options[text25] =
    options[text26] =
    options[text27] =
    options[text28] =
      true;
  options[text6] = options[text7] = options[text17] = false;
  var value5 = typeof globalThis == `object` && globalThis && globalThis.Object === Object && globalThis,
    value6 = typeof self == `object` && self && self.Object === Object && self,
    value7 = value5 || value6 || Function(`return this`)(),
    value8 = typeof arg1 == `object` && arg1 && !arg1.nodeType && arg1,
    value9 = value8 && typeof arg2 == `object` && arg2 && !arg2.nodeType && arg2,
    value10 = value9 && value9.exports === value8;
  function handleAction(arg12, arg22) {
    arg12.set(arg22[0], arg22[1]);
    return arg12;
  }
  function handleAction2(arg12, arg22) {
    arg12.add(arg22);
    return arg12;
  }
  function handleAction3(arg12, arg22) {
    for (
      var value24 = -1, value25 = arg12 ? arg12.length : 0;
      ++value24 < value25 && arg22(arg12[value24], value24, arg12) !== false;

    );
    return arg12;
  }
  function handleAction4(arg12, arg22) {
    for (var value24 = -1, value25 = arg22.length, value26 = arg12.length; ++value24 < value25; )
      arg12[value26 + value24] = arg22[value24];
    return arg12;
  }
  function handleAction5(arg12, arg22, arg3, arg4) {
    var value24 = -1,
      value25 = arg12 ? arg12.length : 0;
    for (arg4 && value25 && (arg3 = arg12[++value24]); ++value24 < value25; )
      arg3 = arg22(arg3, arg12[value24], value24, arg12);
    return arg3;
  }
  function handleAction6(arg12, arg22) {
    for (var value24 = -1, result16 = Array(arg12); ++value24 < arg12; )
      result16[value24] = arg22(value24);
    return result16;
  }
  function handleAction7(arg12, arg22) {
    return arg12?.[arg22];
  }
  function handleAction8(arg12) {
    var value24 = false;
    if (arg12 != null && typeof arg12.toString != `function`)
      try {
        value24 = !!(arg12 + ``);
      } catch {}
    return value24;
  }
  function handleAction9(arg12) {
    var value24 = -1,
      result16 = Array(arg12.size);
    arg12.forEach(function (item, index) {
      result16[++value24] = [index, item];
    });
    return result16;
  }
  function handleAction10(arg12, arg22) {
    return function (arg13) {
      return arg12(arg22(arg13));
    };
  }
  function handleAction11(arg12) {
    var value24 = -1,
      result16 = Array(arg12.size);
    arg12.forEach(function (item) {
      result16[++value24] = item;
    });
    return result16;
  }
  var value11 = Array.prototype,
    value12 = Function.prototype,
    value13 = Object.prototype,
    value14 = value7[`__core-js_shared__`],
    result = (function () {
      var result16 = /[^.]+$/.exec((value14 && value14.keys && value14.keys.IE_PROTO) || ``);
      return result16 ? `Symbol(src)_1.` + result16 : ``;
    })(),
    value15 = value12.toString,
    hasOwnProperty2 = value13.hasOwnProperty,
    value16 = value13.toString,
    result2 = RegExp(
      `^` +
        value15
          .call(hasOwnProperty2)
          .replace(value, `\\$&`)
          .replace(/hasOwnProperty|(function).*?(?=\\\()| for .+?(?=\\\])/g, `$1.*?`) +
        `$`,
    ),
    value17 = value10 ? value7.Buffer : void 0,
    Symbol2 = value7.Symbol,
    Uint8Array2 = value7.Uint8Array,
    result3 = handleAction10(Object.getPrototypeOf, Object),
    create = Object.create,
    propertyIsEnumerable = value13.propertyIsEnumerable,
    splice = value11.splice,
    getOwnPropertySymbols = Object.getOwnPropertySymbols,
    value18 = value17 ? value17.isBuffer : void 0,
    result4 = handleAction10(Object.keys, Object),
    result5 = handleAction39(value7, `DataView`),
    result6 = handleAction39(value7, `Map`),
    result7 = handleAction39(value7, `Promise`),
    result8 = handleAction39(value7, `Set`),
    result9 = handleAction39(value7, `WeakMap`),
    result10 = handleAction39(Object, `create`),
    result11 = handleAction47(result5),
    result12 = handleAction47(result6),
    result13 = handleAction47(result7),
    result14 = handleAction47(result8),
    result15 = handleAction47(result9),
    value19 = Symbol2 ? Symbol2.prototype : void 0,
    value20 = value19 ? value19.valueOf : void 0;
  function handleAction12(arg12) {
    var value24 = -1,
      value25 = arg12 ? arg12.length : 0;
    for (this.clear(); ++value24 < value25; ) {
      var value26 = arg12[value24];
      this.set(value26[0], value26[1]);
    }
  }
  handleAction12.prototype.clear = function () {
    this.__data__ = result10 ? result10(null) : {};
  };
  handleAction12.prototype.delete = function (arg12) {
    return this.has(arg12) && delete this.__data__[arg12];
  };
  handleAction12.prototype.get = function (arg12) {
    var __data__ = this.__data__;
    if (result10) {
      var value24 = __data__[arg12];
      return value24 === text ? void 0 : value24;
    }
    return hasOwnProperty2.call(__data__, arg12) ? __data__[arg12] : void 0;
  };
  handleAction12.prototype.has = function (arg12) {
    var __data__ = this.__data__;
    return result10 ? __data__[arg12] !== void 0 : hasOwnProperty2.call(__data__, arg12);
  };
  handleAction12.prototype.set = function (arg12, arg22) {
    var __data__ = this.__data__;
    __data__[arg12] = result10 && arg22 === void 0 ? text : arg22;
    return this;
  };
  function handleAction13(arg12) {
    var value24 = -1,
      value25 = arg12 ? arg12.length : 0;
    for (this.clear(); ++value24 < value25; ) {
      var value26 = arg12[value24];
      this.set(value26[0], value26[1]);
    }
  }
  handleAction13.prototype.clear = function () {
    this.__data__ = [];
  };
  handleAction13.prototype.delete = function (arg12) {
    var __data__ = this.__data__,
      result16 = handleAction18(__data__, arg12);
    return result16 < 0
      ? false
      : (result16 == __data__.length - 1 ? __data__.pop() : splice.call(__data__, result16, 1), true);
  };
  handleAction13.prototype.get = function (arg12) {
    var __data__ = this.__data__,
      result16 = handleAction18(__data__, arg12);
    return result16 < 0 ? void 0 : __data__[result16][1];
  };
  handleAction13.prototype.has = function (arg12) {
    return handleAction18(this.__data__, arg12) > -1;
  };
  handleAction13.prototype.set = function (arg12, arg22) {
    var __data__ = this.__data__,
      result16 = handleAction18(__data__, arg12);
    result16 < 0 ? __data__.push([arg12, arg22]) : (__data__[result16][1] = arg22);
    return this;
  };
  function handleAction14(arg12) {
    var value24 = -1,
      value25 = arg12 ? arg12.length : 0;
    for (this.clear(); ++value24 < value25; ) {
      var value26 = arg12[value24];
      this.set(value26[0], value26[1]);
    }
  }
  handleAction14.prototype.clear = function () {
    this.__data__ = {
      hash: new handleAction12(),
      map: new (result6 || handleAction13)(),
      string: new handleAction12(),
    };
  };
  handleAction14.prototype.delete = function (arg12) {
    return handleAction38(this, arg12).delete(arg12);
  };
  handleAction14.prototype.get = function (arg12) {
    return handleAction38(this, arg12).get(arg12);
  };
  handleAction14.prototype.has = function (arg12) {
    return handleAction38(this, arg12).has(arg12);
  };
  handleAction14.prototype.set = function (arg12, arg22) {
    handleAction38(this, arg12).set(arg12, arg22);
    return this;
  };
  function handleAction15(arg12) {
    this.__data__ = new handleAction13(arg12);
  }
  handleAction15.prototype.clear = function () {
    this.__data__ = new handleAction13();
  };
  handleAction15.prototype.delete = function (arg12) {
    return this.__data__.delete(arg12);
  };
  handleAction15.prototype.get = function (arg12) {
    return this.__data__.get(arg12);
  };
  handleAction15.prototype.has = function (arg12) {
    return this.__data__.has(arg12);
  };
  handleAction15.prototype.set = function (arg12, arg22) {
    var __data__ = this.__data__;
    if (__data__ instanceof handleAction13) {
      var __data__2 = __data__.__data__;
      if (!result6 || __data__2.length < 199) return (__data__2.push([arg12, arg22]), this);
      __data__ = this.__data__ = new handleAction14(__data__2);
    }
    __data__.set(arg12, arg22);
    return this;
  };
  function handleAction16(arg12, arg22) {
    var value24 = isArray(arg12) || handleAction49(arg12) ? handleAction6(arg12.length, String) : [],
      value25 = value24.length,
      value26 = !!value25;
    for (var value27 in arg12)
      (arg22 || hasOwnProperty2.call(arg12, value27)) &&
        (!value26 || (value27 != `length` && !handleAction43(value27, value25))) &&
        value24.push(value27);
    return value24;
  }
  function handleAction17(arg12, arg22, arg3) {
    var value24 = arg12[arg22];
    (!(hasOwnProperty2.call(arg12, arg22) && handleAction48(value24, arg3)) ||
      (arg3 === void 0 && !(arg22 in arg12))) &&
      (arg12[arg22] = arg3);
  }
  function handleAction18(arg12, arg22) {
    for (var value24 = arg12.length; value24--; )
      if (handleAction48(arg12[value24][0], arg22)) return value24;
    return -1;
  }
  function handleAction19(arg12, arg22) {
    return arg12 && handleAction35(arg22, handleAction56(arg22), arg12);
  }
  function handleAction20(arg12, arg22, arg3, arg4, arg5, arg6, arg7) {
    var value24;
    if ((arg4 && (value24 = arg6 ? arg4(arg12, arg5, arg6, arg7) : arg4(arg12)), value24 !== void 0))
      return value24;
    if (!handleAction54(arg12)) return arg12;
    var result16 = isArray(arg12);
    if (result16) {
      if (((value24 = handleAction40(arg12)), !arg22)) return handleAction34(arg12, value24);
    } else {
      var result17 = value22(arg12),
        value25 = result17 == text7 || result17 == text8;
      if (value23(arg12)) return handleAction26(arg12, arg22);
      if (result17 == text11 || result17 == text2 || (value25 && !arg6)) {
        if (handleAction8(arg12)) return arg6 ? arg12 : {};
        if (((value24 = handleAction41(value25 ? {} : arg12)), !arg22))
          return handleAction36(arg12, handleAction19(value24, arg12));
      } else {
        if (!options[result17]) return arg6 ? arg12 : {};
        value24 = handleAction42(arg12, result17, handleAction20, arg22);
      }
    }
    arg7 ||= new handleAction15();
    var result18 = arg7.get(arg12);
    if (result18) return result18;
    if ((arg7.set(arg12, value24), !result16))
      var value26 = arg3 ? handleAction37(arg12) : handleAction56(arg12);
    handleAction3(value26 || arg12, function (arg13, arg23) {
      value26 && ((arg23 = arg13), (arg13 = arg12[arg23]));
      handleAction17(value24, arg23, handleAction20(arg13, arg22, arg3, arg4, arg23, arg12, arg7));
    });
    return value24;
  }
  function handleAction21(arg12) {
    return handleAction54(arg12) ? create(arg12) : {};
  }
  function handleAction22(arg12, arg22, arg3) {
    var result16 = arg22(arg12);
    return isArray(arg12) ? result16 : handleAction4(result16, arg3(arg12));
  }
  function handleAction23(arg12) {
    return value16.call(arg12);
  }
  function handleAction24(arg12) {
    return !handleAction54(arg12) || handleAction45(arg12)
      ? false
      : (handleAction52(arg12) || handleAction8(arg12) ? result2 : value3).test(handleAction47(arg12));
  }
  function handleAction25(arg12) {
    if (!handleAction46(arg12)) return result4(arg12);
    var items = [];
    for (var value24 in Object(arg12))
      hasOwnProperty2.call(arg12, value24) && value24 != `constructor` && items.push(value24);
    return items;
  }
  function handleAction26(arg12, arg22) {
    if (arg22) return arg12.slice();
    var value24 = new arg12.constructor(arg12.length);
    arg12.copy(value24);
    return value24;
  }
  function handleAction27(arg12) {
    var value24 = new arg12.constructor(arg12.byteLength);
    new Uint8Array2(value24).set(new Uint8Array2(arg12));
    return value24;
  }
  function handleAction28(arg12, arg22) {
    var value24 = arg22 ? handleAction27(arg12.buffer) : arg12.buffer;
    return new arg12.constructor(value24, arg12.byteOffset, arg12.byteLength);
  }
  function handleAction29(arg12, arg22, arg3) {
    return handleAction5(
      arg22 ? arg3(handleAction9(arg12), true) : handleAction9(arg12),
      handleAction,
      new arg12.constructor(),
    );
  }
  function handleAction30(arg12) {
    var value24 = new arg12.constructor(arg12.source, value2.exec(arg12));
    value24.lastIndex = arg12.lastIndex;
    return value24;
  }
  function handleAction31(arg12, arg22, arg3) {
    return handleAction5(
      arg22 ? arg3(handleAction11(arg12), true) : handleAction11(arg12),
      handleAction2,
      new arg12.constructor(),
    );
  }
  function handleAction32(arg12) {
    return value20 ? Object(value20.call(arg12)) : {};
  }
  function handleAction33(arg12, arg22) {
    var value24 = arg22 ? handleAction27(arg12.buffer) : arg12.buffer;
    return new arg12.constructor(value24, arg12.byteOffset, arg12.length);
  }
  function handleAction34(arg12, arg22) {
    var value24 = -1,
      value25 = arg12.length;
    for (arg22 ||= Array(value25); ++value24 < value25; ) arg22[value24] = arg12[value24];
    return arg22;
  }
  function handleAction35(arg12, arg22, arg3, arg4) {
    arg3 ||= {};
    for (var value24 = -1, value25 = arg22.length; ++value24 < value25; ) {
      var value26 = arg22[value24],
        value27 = arg4 ? arg4(arg3[value26], arg12[value26], value26, arg3, arg12) : void 0;
      handleAction17(arg3, value26, value27 === void 0 ? arg12[value26] : value27);
    }
    return arg3;
  }
  function handleAction36(arg12, arg22) {
    return handleAction35(arg12, value21(arg12), arg22);
  }
  function handleAction37(arg12) {
    return handleAction22(arg12, handleAction56, value21);
  }
  function handleAction38(arg12, arg22) {
    var __data__ = arg12.__data__;
    return handleAction44(arg22) ? __data__[typeof arg22 == `string` ? `string` : `hash`] : __data__.map;
  }
  function handleAction39(arg12, arg22) {
    var result16 = handleAction7(arg12, arg22);
    return handleAction24(result16) ? result16 : void 0;
  }
  var value21 = getOwnPropertySymbols ? handleAction10(getOwnPropertySymbols, Object) : handleAction57,
    value22 = handleAction23;
  ((result5 && value22(new result5(new ArrayBuffer(1))) != text19) ||
    (result6 && value22(new result6()) != text9) ||
    (result7 && value22(result7.resolve()) != text12) ||
    (result8 && value22(new result8()) != text14) ||
    (result9 && value22(new result9()) != text17)) &&
    (value22 = function (arg12) {
      var result16 = value16.call(arg12),
        value24 = result16 == text11 ? arg12.constructor : void 0,
        value25 = value24 ? handleAction47(value24) : void 0;
      if (value25)
        switch (value25) {
          case result11:
            return text19;
          case result12:
            return text9;
          case result13:
            return text12;
          case result14:
            return text14;
          case result15:
            return text17;
        }
      return result16;
    });
  function handleAction40(arg12) {
    var value24 = arg12.length,
      result16 = arg12.constructor(value24);
    value24 &&
      typeof arg12[0] == `string` &&
      hasOwnProperty2.call(arg12, `index`) &&
      ((result16.index = arg12.index), (result16.input = arg12.input));
    return result16;
  }
  function handleAction41(arg12) {
    return typeof arg12.constructor == `function` && !handleAction46(arg12)
      ? handleAction21(result3(arg12))
      : {};
  }
  function handleAction42(arg12, arg22, arg3, arg4) {
    var value24 = arg12.constructor;
    switch (arg22) {
      case text18:
        return handleAction27(arg12);
      case text4:
      case text5:
        return new value24(+arg12);
      case text19:
        return handleAction28(arg12, arg4);
      case text20:
      case text21:
      case text22:
      case text23:
      case text24:
      case text25:
      case text26:
      case text27:
      case text28:
        return handleAction33(arg12, arg4);
      case text9:
        return handleAction29(arg12, arg4, arg3);
      case text10:
      case text15:
        return new value24(arg12);
      case text13:
        return handleAction30(arg12);
      case text14:
        return handleAction31(arg12, arg4, arg3);
      case text16:
        return handleAction32(arg12);
    }
  }
  function handleAction43(arg12, arg22) {
    arg22 ??= number;
    return (
      !!arg22 &&
      (typeof arg12 == `number` || value4.test(arg12)) &&
      arg12 > -1 &&
      arg12 % 1 == 0 &&
      arg12 < arg22
    );
  }
  function handleAction44(arg12) {
    var value24 = typeof arg12;
    return value24 == `string` || value24 == `number` || value24 == `symbol` || value24 == `boolean`
      ? arg12 !== `__proto__`
      : arg12 === null;
  }
  function handleAction45(arg12) {
    return !!result && result in arg12;
  }
  function handleAction46(arg12) {
    var value24 = arg12 && arg12.constructor;
    return arg12 === ((typeof value24 == `function` && value24.prototype) || value13);
  }
  function handleAction47(arg12) {
    if (arg12 != null) {
      try {
        return value15.call(arg12);
      } catch {}
      try {
        return arg12 + ``;
      } catch {}
    }
    return ``;
  }
  function handleAction48(arg12, arg22) {
    return arg12 === arg22 || (arg12 !== arg12 && arg22 !== arg22);
  }
  function handleAction49(arg12) {
    return (
      handleAction51(arg12) &&
      hasOwnProperty2.call(arg12, `callee`) &&
      (!propertyIsEnumerable.call(arg12, `callee`) || value16.call(arg12) == text2)
    );
  }
  var isArray = Array.isArray;
  function handleAction50(arg12) {
    return arg12 != null && handleAction53(arg12.length) && !handleAction52(arg12);
  }
  function handleAction51(arg12) {
    return handleAction55(arg12) && handleAction50(arg12);
  }
  var value23 = value18 || handleAction58;
  function handleAction52(arg12) {
    var value24 = handleAction54(arg12) ? value16.call(arg12) : ``;
    return value24 == text7 || value24 == text8;
  }
  function handleAction53(arg12) {
    return typeof arg12 == `number` && arg12 > -1 && arg12 % 1 == 0 && arg12 <= number;
  }
  function handleAction54(arg12) {
    var value24 = typeof arg12;
    return !!arg12 && (value24 == `object` || value24 == `function`);
  }
  function handleAction55(arg12) {
    return !!arg12 && typeof arg12 == `object`;
  }
  function handleAction56(arg12) {
    return handleAction50(arg12) ? handleAction16(arg12) : handleAction25(arg12);
  }
  function handleAction57() {
    return [];
  }
  function handleAction58() {
    return false;
  }
  arg2.exports = function (arg12) {
    return handleAction20(arg12, true, true);
  };
});
var zvr = createCommonJS((arg1, arg2) => {
  var text = `__lodash_hash_undefined__`,
    number = 0x1fffffffffffff,
    text2 = `[object Arguments]`,
    text3 = `[object Array]`,
    text4 = `[object Boolean]`,
    text5 = `[object Date]`,
    text6 = `[object Error]`,
    text7 = `[object Function]`,
    text8 = `[object Map]`,
    text9 = `[object Number]`,
    text10 = `[object Object]`,
    text11 = `[object Promise]`,
    text12 = `[object RegExp]`,
    text13 = `[object Set]`,
    text14 = `[object String]`,
    text15 = `[object WeakMap]`,
    text16 = `[object ArrayBuffer]`,
    text17 = `[object DataView]`,
    text18 = `[object Float32Array]`,
    text19 = `[object Float64Array]`,
    text20 = `[object Int8Array]`,
    text21 = `[object Int16Array]`,
    text22 = `[object Int32Array]`,
    text23 = `[object Uint8Array]`,
    text24 = `[object Uint8ClampedArray]`,
    text25 = `[object Uint16Array]`,
    text26 = `[object Uint32Array]`,
    value = /[\\^$.*+?()[\]{}|]/g,
    value2 = /^\[object .+?Constructor\]$/,
    value3 = /^(?:0|[1-9]\d*)$/,
    options = {};
  options[text18] =
    options[text19] =
    options[text20] =
    options[text21] =
    options[text22] =
    options[text23] =
    options[text24] =
    options[text25] =
    options[text26] =
      true;
  options[text2] =
    options[text3] =
    options[text16] =
    options[text4] =
    options[text17] =
    options[text5] =
    options[text6] =
    options[text7] =
    options[text8] =
    options[text9] =
    options[text10] =
    options[text12] =
    options[text13] =
    options[text14] =
    options[text15] =
      false;
  var value4 = typeof globalThis == `object` && globalThis && globalThis.Object === Object && globalThis,
    value5 = typeof self == `object` && self && self.Object === Object && self,
    value6 = value4 || value5 || Function(`return this`)(),
    value7 = typeof arg1 == `object` && arg1 && !arg1.nodeType && arg1,
    value8 = value7 && typeof arg2 == `object` && arg2 && !arg2.nodeType && arg2,
    value9 = value8 && value8.exports === value7,
    value10 = value9 && value4.process,
    result = (function () {
      try {
        return value10 && value10.binding && value10.binding(`util`);
      } catch {}
    })(),
    value11 = result && result.isTypedArray;
  function handleAction(arg12, arg22) {
    for (
      var value28 = -1, value29 = arg12 == null ? 0 : arg12.length, number2 = 0, items = [];
      ++value28 < value29;

    ) {
      var value30 = arg12[value28];
      arg22(value30, value28, arg12) && (items[number2++] = value30);
    }
    return items;
  }
  function handleAction2(arg12, arg22) {
    for (var value28 = -1, value29 = arg22.length, value30 = arg12.length; ++value28 < value29; )
      arg12[value30 + value28] = arg22[value28];
    return arg12;
  }
  function handleAction3(arg12, arg22) {
    for (var value28 = -1, value29 = arg12 == null ? 0 : arg12.length; ++value28 < value29; )
      if (arg22(arg12[value28], value28, arg12)) return true;
    return false;
  }
  function handleAction4(arg12, arg22) {
    for (var value28 = -1, result16 = Array(arg12); ++value28 < arg12; )
      result16[value28] = arg22(value28);
    return result16;
  }
  function handleAction5(arg12) {
    return function (arg13) {
      return arg12(arg13);
    };
  }
  function handleAction6(arg12, arg22) {
    return arg12.has(arg22);
  }
  function handleAction7(arg12, arg22) {
    return arg12?.[arg22];
  }
  function handleAction8(arg12) {
    var value28 = -1,
      result16 = Array(arg12.size);
    arg12.forEach(function (item, index) {
      result16[++value28] = [index, item];
    });
    return result16;
  }
  function handleAction9(arg12, arg22) {
    return function (arg13) {
      return arg12(arg22(arg13));
    };
  }
  function handleAction10(arg12) {
    var value28 = -1,
      result16 = Array(arg12.size);
    arg12.forEach(function (item) {
      result16[++value28] = item;
    });
    return result16;
  }
  var value12 = Array.prototype,
    value13 = Function.prototype,
    value14 = Object.prototype,
    value15 = value6[`__core-js_shared__`],
    value16 = value13.toString,
    hasOwnProperty2 = value14.hasOwnProperty,
    result2 = (function () {
      var result16 = /[^.]+$/.exec((value15 && value15.keys && value15.keys.IE_PROTO) || ``);
      return result16 ? `Symbol(src)_1.` + result16 : ``;
    })(),
    value17 = value14.toString,
    result3 = RegExp(
      `^` +
        value16
          .call(hasOwnProperty2)
          .replace(value, `\\$&`)
          .replace(/hasOwnProperty|(function).*?(?=\\\()| for .+?(?=\\\])/g, `$1.*?`) +
        `$`,
    ),
    value18 = value9 ? value6.Buffer : void 0,
    Symbol2 = value6.Symbol,
    Uint8Array2 = value6.Uint8Array,
    propertyIsEnumerable = value14.propertyIsEnumerable,
    splice = value12.splice,
    value19 = Symbol2 ? Symbol2.toStringTag : void 0,
    getOwnPropertySymbols = Object.getOwnPropertySymbols,
    value20 = value18 ? value18.isBuffer : void 0,
    result4 = handleAction9(Object.keys, Object),
    result5 = handleAction31(value6, `DataView`),
    result6 = handleAction31(value6, `Map`),
    result7 = handleAction31(value6, `Promise`),
    result8 = handleAction31(value6, `Set`),
    result9 = handleAction31(value6, `WeakMap`),
    result10 = handleAction31(Object, `create`),
    result11 = handleAction38(result5),
    result12 = handleAction38(result6),
    result13 = handleAction38(result7),
    result14 = handleAction38(result8),
    result15 = handleAction38(result9),
    value21 = Symbol2 ? Symbol2.prototype : void 0,
    value22 = value21 ? value21.valueOf : void 0;
  function handleAction11(arg12) {
    var value28 = -1,
      value29 = arg12 == null ? 0 : arg12.length;
    for (this.clear(); ++value28 < value29; ) {
      var value30 = arg12[value28];
      this.set(value30[0], value30[1]);
    }
  }
  handleAction11.prototype.clear = function () {
    this.__data__ = result10 ? result10(null) : {};
    this.size = 0;
  };
  handleAction11.prototype.delete = function (arg12) {
    var value28 = this.has(arg12) && delete this.__data__[arg12];
    this.size -= +!!value28;
    return value28;
  };
  handleAction11.prototype.get = function (arg12) {
    var __data__ = this.__data__;
    if (result10) {
      var value28 = __data__[arg12];
      return value28 === text ? void 0 : value28;
    }
    return hasOwnProperty2.call(__data__, arg12) ? __data__[arg12] : void 0;
  };
  handleAction11.prototype.has = function (arg12) {
    var __data__ = this.__data__;
    return result10 ? __data__[arg12] !== void 0 : hasOwnProperty2.call(__data__, arg12);
  };
  handleAction11.prototype.set = function (arg12, arg22) {
    var __data__ = this.__data__;
    this.size += +!this.has(arg12);
    __data__[arg12] = result10 && arg22 === void 0 ? text : arg22;
    return this;
  };
  function handleAction12(arg12) {
    var value28 = -1,
      value29 = arg12 == null ? 0 : arg12.length;
    for (this.clear(); ++value28 < value29; ) {
      var value30 = arg12[value28];
      this.set(value30[0], value30[1]);
    }
  }
  handleAction12.prototype.clear = function () {
    this.__data__ = [];
    this.size = 0;
  };
  handleAction12.prototype.delete = function (arg12) {
    var __data__ = this.__data__,
      result16 = handleAction17(__data__, arg12);
    return result16 < 0
      ? false
      : (result16 == __data__.length - 1 ? __data__.pop() : splice.call(__data__, result16, 1),
        --this.size,
        true);
  };
  handleAction12.prototype.get = function (arg12) {
    var __data__ = this.__data__,
      result16 = handleAction17(__data__, arg12);
    return result16 < 0 ? void 0 : __data__[result16][1];
  };
  handleAction12.prototype.has = function (arg12) {
    return handleAction17(this.__data__, arg12) > -1;
  };
  handleAction12.prototype.set = function (arg12, arg22) {
    var __data__ = this.__data__,
      result16 = handleAction17(__data__, arg12);
    result16 < 0 ? (++this.size, __data__.push([arg12, arg22])) : (__data__[result16][1] = arg22);
    return this;
  };
  function handleAction13(arg12) {
    var value28 = -1,
      value29 = arg12 == null ? 0 : arg12.length;
    for (this.clear(); ++value28 < value29; ) {
      var value30 = arg12[value28];
      this.set(value30[0], value30[1]);
    }
  }
  handleAction13.prototype.clear = function () {
    this.size = 0;
    this.__data__ = {
      hash: new handleAction11(),
      map: new (result6 || handleAction12)(),
      string: new handleAction11(),
    };
  };
  handleAction13.prototype.delete = function (arg12) {
    var result16 = handleAction30(this, arg12).delete(arg12);
    this.size -= +!!result16;
    return result16;
  };
  handleAction13.prototype.get = function (arg12) {
    return handleAction30(this, arg12).get(arg12);
  };
  handleAction13.prototype.has = function (arg12) {
    return handleAction30(this, arg12).has(arg12);
  };
  handleAction13.prototype.set = function (arg12, arg22) {
    var result16 = handleAction30(this, arg12),
      size = result16.size;
    result16.set(arg12, arg22);
    this.size += result16.size == size ? 0 : 1;
    return this;
  };
  function handleAction14(arg12) {
    var value28 = -1,
      value29 = arg12 == null ? 0 : arg12.length;
    for (this.__data__ = new handleAction13(); ++value28 < value29; ) this.add(arg12[value28]);
  }
  handleAction14.prototype.add = handleAction14.prototype.push = function (arg12) {
    this.__data__.set(arg12, text);
    return this;
  };
  handleAction14.prototype.has = function (arg12) {
    return this.__data__.has(arg12);
  };
  function handleAction15(arg12) {
    var value28 = (this.__data__ = new handleAction12(arg12));
    this.size = value28.size;
  }
  handleAction15.prototype.clear = function () {
    this.__data__ = new handleAction12();
    this.size = 0;
  };
  handleAction15.prototype.delete = function (arg12) {
    var __data__ = this.__data__,
      result16 = __data__.delete(arg12);
    this.size = __data__.size;
    return result16;
  };
  handleAction15.prototype.get = function (arg12) {
    return this.__data__.get(arg12);
  };
  handleAction15.prototype.has = function (arg12) {
    return this.__data__.has(arg12);
  };
  handleAction15.prototype.set = function (arg12, arg22) {
    var __data__ = this.__data__;
    if (__data__ instanceof handleAction12) {
      var __data__2 = __data__.__data__;
      if (!result6 || __data__2.length < 199)
        return (__data__2.push([arg12, arg22]), (this.size = ++__data__.size), this);
      __data__ = this.__data__ = new handleAction13(__data__2);
    }
    __data__.set(arg12, arg22);
    this.size = __data__.size;
    return this;
  };
  function handleAction16(arg12, arg22) {
    var result16 = isArray(arg12),
      value28 = !result16 && value25(arg12),
      value29 = !result16 && !value28 && value26(arg12),
      value30 = !result16 && !value28 && !value29 && value27(arg12),
      value31 = result16 || value28 || value29 || value30,
      value32 = value31 ? handleAction4(arg12.length, String) : [],
      value33 = value32.length;
    for (var value34 in arg12)
      (arg22 || hasOwnProperty2.call(arg12, value34)) &&
        !(
          value31 &&
          (value34 == `length` ||
            (value29 && (value34 == `offset` || value34 == `parent`)) ||
            (value30 && (value34 == `buffer` || value34 == `byteLength` || value34 == `byteOffset`)) ||
            handleAction33(value34, value33))
        ) &&
        value32.push(value34);
    return value32;
  }
  function handleAction17(arg12, arg22) {
    for (var value28 = arg12.length; value28--; )
      if (handleAction39(arg12[value28][0], arg22)) return value28;
    return -1;
  }
  function handleAction18(arg12, arg22, arg3) {
    var result16 = arg22(arg12);
    return isArray(arg12) ? result16 : handleAction2(result16, arg3(arg12));
  }
  function handleAction19(arg12) {
    return arg12 == null
      ? arg12 === void 0
        ? `[object Undefined]`
        : `[object Null]`
      : value19 && value19 in Object(arg12)
        ? handleAction32(arg12)
        : handleAction37(arg12);
  }
  function handleAction20(arg12) {
    return handleAction44(arg12) && handleAction19(arg12) == text2;
  }
  function handleAction21(arg12, arg22, arg3, arg4, arg5) {
    return arg12 === arg22
      ? true
      : arg12 == null || arg22 == null || (!handleAction44(arg12) && !handleAction44(arg22))
        ? arg12 !== arg12 && arg22 !== arg22
        : handleAction22(arg12, arg22, arg3, arg4, handleAction21, arg5);
  }
  function handleAction22(arg12, arg22, arg3, arg4, arg5, arg6) {
    var result16 = isArray(arg12),
      result17 = isArray(arg22),
      value28 = result16 ? text3 : value24(arg12),
      value29 = result17 ? text3 : value24(arg22);
    value28 = value28 == text2 ? text10 : value28;
    value29 = value29 == text2 ? text10 : value29;
    var value30 = value28 == text10,
      value31 = value29 == text10,
      value32 = value28 == value29;
    if (value32 && value26(arg12)) {
      if (!value26(arg22)) return false;
      result16 = true;
      value30 = false;
    }
    if (value32 && !value30)
      return (
        (arg6 ||= new handleAction15()),
        result16 || value27(arg12)
          ? handleAction26(arg12, arg22, arg3, arg4, arg5, arg6)
          : handleAction27(arg12, arg22, value28, arg3, arg4, arg5, arg6)
      );
    if (!(arg3 & 1)) {
      var value33 = value30 && hasOwnProperty2.call(arg12, `__wrapped__`),
        value34 = value31 && hasOwnProperty2.call(arg22, `__wrapped__`);
      if (value33 || value34) {
        var value35 = value33 ? arg12.value() : arg12,
          value36 = value34 ? arg22.value() : arg22;
        arg6 ||= new handleAction15();
        return arg5(value35, value36, arg3, arg4, arg6);
      }
    }
    return value32
      ? ((arg6 ||= new handleAction15()), handleAction28(arg12, arg22, arg3, arg4, arg5, arg6))
      : false;
  }
  function handleAction23(arg12) {
    return !handleAction43(arg12) || handleAction35(arg12)
      ? false
      : (handleAction41(arg12) ? result3 : value2).test(handleAction38(arg12));
  }
  function handleAction24(arg12) {
    return handleAction44(arg12) && handleAction42(arg12.length) && !!options[handleAction19(arg12)];
  }
  function handleAction25(arg12) {
    if (!handleAction36(arg12)) return result4(arg12);
    var items = [];
    for (var value28 in Object(arg12))
      hasOwnProperty2.call(arg12, value28) && value28 != `constructor` && items.push(value28);
    return items;
  }
  function handleAction26(arg12, arg22, arg3, arg4, arg5, arg6) {
    var value28 = arg3 & 1,
      value29 = arg12.length,
      value30 = arg22.length;
    if (value29 != value30 && !(value28 && value30 > value29)) return false;
    var result16 = arg6.get(arg12);
    if (result16 && arg6.get(arg22)) return result16 == arg22;
    var value31 = -1,
      value32 = true,
      value33 = arg3 & 2 ? new handleAction14() : void 0;
    for (arg6.set(arg12, arg22), arg6.set(arg22, arg12); ++value31 < value29; ) {
      var value34 = arg12[value31],
        value35 = arg22[value31];
      if (arg4)
        var value36 = value28
          ? arg4(value35, value34, value31, arg22, arg12, arg6)
          : arg4(value34, value35, value31, arg12, arg22, arg6);
      if (value36 !== void 0) {
        if (value36) continue;
        value32 = false;
        break;
      }
      if (value33) {
        if (
          !handleAction3(arg22, function (arg13, arg23) {
            if (
              !handleAction6(value33, arg23) &&
              (value34 === arg13 || arg5(value34, arg13, arg3, arg4, arg6))
            )
              return value33.push(arg23);
          })
        ) {
          value32 = false;
          break;
        }
      } else if (!(value34 === value35 || arg5(value34, value35, arg3, arg4, arg6))) {
        value32 = false;
        break;
      }
    }
    arg6.delete(arg12);
    arg6.delete(arg22);
    return value32;
  }
  function handleAction27(arg12, arg22, arg3, arg4, arg5, arg6, arg7) {
    switch (arg3) {
      case text17:
        if (arg12.byteLength != arg22.byteLength || arg12.byteOffset != arg22.byteOffset) return false;
        ((arg12 = arg12.buffer), (arg22 = arg22.buffer));
      case text16:
        return !(
          arg12.byteLength != arg22.byteLength || !arg6(new Uint8Array2(arg12), new Uint8Array2(arg22))
        );
      case text4:
      case text5:
      case text9:
        return handleAction39(+arg12, +arg22);
      case text6:
        return arg12.name == arg22.name && arg12.message == arg22.message;
      case text12:
      case text14:
        return arg12 == arg22 + ``;
      case text8:
        var value28 = handleAction8;
      case text13:
        var value29 = arg4 & 1;
        if (((value28 ||= handleAction10), arg12.size != arg22.size && !value29)) return false;
        var result16 = arg7.get(arg12);
        if (result16) return result16 == arg22;
        ((arg4 |= 2), arg7.set(arg12, arg22));
        var result17 = handleAction26(value28(arg12), value28(arg22), arg4, arg5, arg6, arg7);
        return (arg7.delete(arg12), result17);
      case `[object Symbol]`:
        if (value22) return value22.call(arg12) == value22.call(arg22);
    }
    return false;
  }
  function handleAction28(arg12, arg22, arg3, arg4, arg5, arg6) {
    var value28 = arg3 & 1,
      result16 = handleAction29(arg12),
      value29 = result16.length;
    if (value29 != handleAction29(arg22).length && !value28) return false;
    for (var value30 = value29; value30--; ) {
      var value31 = result16[value30];
      if (!(value28 ? value31 in arg22 : hasOwnProperty2.call(arg22, value31))) return false;
    }
    var result17 = arg6.get(arg12);
    if (result17 && arg6.get(arg22)) return result17 == arg22;
    var value32 = true;
    arg6.set(arg12, arg22);
    arg6.set(arg22, arg12);
    for (var value33 = value28; ++value30 < value29; ) {
      value31 = result16[value30];
      var value34 = arg12[value31],
        value35 = arg22[value31];
      if (arg4)
        var value36 = value28
          ? arg4(value35, value34, value31, arg22, arg12, arg6)
          : arg4(value34, value35, value31, arg12, arg22, arg6);
      if (
        !(value36 === void 0 ? value34 === value35 || arg5(value34, value35, arg3, arg4, arg6) : value36)
      ) {
        value32 = false;
        break;
      }
      value33 ||= value31 == `constructor`;
    }
    if (value32 && !value33) {
      var value37 = arg12.constructor,
        value38 = arg22.constructor;
      value37 != value38 &&
        `constructor` in arg12 &&
        `constructor` in arg22 &&
        !(
          typeof value37 == `function` &&
          value37 instanceof value37 &&
          typeof value38 == `function` &&
          value38 instanceof value38
        ) &&
        (value32 = false);
    }
    arg6.delete(arg12);
    arg6.delete(arg22);
    return value32;
  }
  function handleAction29(arg12) {
    return handleAction18(arg12, handleAction45, value23);
  }
  function handleAction30(arg12, arg22) {
    var __data__ = arg12.__data__;
    return handleAction34(arg22) ? __data__[typeof arg22 == `string` ? `string` : `hash`] : __data__.map;
  }
  function handleAction31(arg12, arg22) {
    var result16 = handleAction7(arg12, arg22);
    return handleAction23(result16) ? result16 : void 0;
  }
  function handleAction32(arg12) {
    var result16 = hasOwnProperty2.call(arg12, value19),
      value28 = arg12[value19];
    try {
      arg12[value19] = void 0;
      var value29 = true;
    } catch {}
    var result17 = value17.call(arg12);
    value29 && (result16 ? (arg12[value19] = value28) : delete arg12[value19]);
    return result17;
  }
  var value23 = getOwnPropertySymbols
      ? function (arg12) {
          return arg12 == null
            ? []
            : ((arg12 = Object(arg12)),
              handleAction(getOwnPropertySymbols(arg12), function (arg13) {
                return propertyIsEnumerable.call(arg12, arg13);
              }));
        }
      : handleAction46,
    value24 = handleAction19;
  ((result5 && value24(new result5(new ArrayBuffer(1))) != text17) ||
    (result6 && value24(new result6()) != text8) ||
    (result7 && value24(result7.resolve()) != text11) ||
    (result8 && value24(new result8()) != text13) ||
    (result9 && value24(new result9()) != text15)) &&
    (value24 = function (arg12) {
      var result16 = handleAction19(arg12),
        value28 = result16 == text10 ? arg12.constructor : void 0,
        value29 = value28 ? handleAction38(value28) : ``;
      if (value29)
        switch (value29) {
          case result11:
            return text17;
          case result12:
            return text8;
          case result13:
            return text11;
          case result14:
            return text13;
          case result15:
            return text15;
        }
      return result16;
    });
  function handleAction33(arg12, arg22) {
    arg22 ??= number;
    return (
      !!arg22 &&
      (typeof arg12 == `number` || value3.test(arg12)) &&
      arg12 > -1 &&
      arg12 % 1 == 0 &&
      arg12 < arg22
    );
  }
  function handleAction34(arg12) {
    var value28 = typeof arg12;
    return value28 == `string` || value28 == `number` || value28 == `symbol` || value28 == `boolean`
      ? arg12 !== `__proto__`
      : arg12 === null;
  }
  function handleAction35(arg12) {
    return !!result2 && result2 in arg12;
  }
  function handleAction36(arg12) {
    var value28 = arg12 && arg12.constructor;
    return arg12 === ((typeof value28 == `function` && value28.prototype) || value14);
  }
  function handleAction37(arg12) {
    return value17.call(arg12);
  }
  function handleAction38(arg12) {
    if (arg12 != null) {
      try {
        return value16.call(arg12);
      } catch {}
      try {
        return arg12 + ``;
      } catch {}
    }
    return ``;
  }
  function handleAction39(arg12, arg22) {
    return arg12 === arg22 || (arg12 !== arg12 && arg22 !== arg22);
  }
  var value25 = handleAction20(
      (function () {
        return arguments;
      })(),
    )
      ? handleAction20
      : function (arg12) {
          return (
            handleAction44(arg12) &&
            hasOwnProperty2.call(arg12, `callee`) &&
            !propertyIsEnumerable.call(arg12, `callee`)
          );
        },
    isArray = Array.isArray;
  function handleAction40(arg12) {
    return arg12 != null && handleAction42(arg12.length) && !handleAction41(arg12);
  }
  var value26 = value20 || handleAction47;
  function handleAction41(arg12) {
    if (!handleAction43(arg12)) return false;
    var result16 = handleAction19(arg12);
    return (
      result16 == text7 ||
      result16 == `[object GeneratorFunction]` ||
      result16 == `[object AsyncFunction]` ||
      result16 == `[object Proxy]`
    );
  }
  function handleAction42(arg12) {
    return typeof arg12 == `number` && arg12 > -1 && arg12 % 1 == 0 && arg12 <= number;
  }
  function handleAction43(arg12) {
    var value28 = typeof arg12;
    return arg12 != null && (value28 == `object` || value28 == `function`);
  }
  function handleAction44(arg12) {
    return typeof arg12 == `object` && !!arg12;
  }
  var value27 = value11 ? handleAction5(value11) : handleAction24;
  function handleAction45(arg12) {
    return handleAction40(arg12) ? handleAction16(arg12) : handleAction25(arg12);
  }
  function handleAction46() {
    return [];
  }
  function handleAction47() {
    return false;
  }
  arg2.exports = function (arg12, arg22) {
    return handleAction21(arg12, arg22);
  };
});
var Bvr = createCommonJS((arg1) => {
  Object.defineProperty(arg1, "__esModule", {
    value: true,
  });
  var result = Rvr(),
    result2 = zvr(),
    value;
  (function (arg12) {
    arg12.compose = function (value2 = {}, value3 = {}, value4 = false) {
      typeof value2 != `object` && (value2 = {});
      typeof value3 != `object` && (value3 = {});
      let result3 = result(value3);
      value4 ||
        (result3 = Object.keys(result3).reduce(
          (total, item) => (result3[item] != null && (total[item] = result3[item]), total),
          {},
        ));
      for (let value5 in value2)
        value2[value5] !== void 0 && value3[value5] === void 0 && (result3[value5] = value2[value5]);
      return Object.keys(result3).length > 0 ? result3 : void 0;
    };
    arg12.diff = function (value2 = {}, value3 = {}) {
      typeof value2 != `object` && (value2 = {});
      typeof value3 != `object` && (value3 = {});
      let result3 = Object.keys(value2)
        .concat(Object.keys(value3))
        .reduce(
          (total, item) => (
            result2(value2[item], value3[item]) ||
              (total[item] = value3[item] === void 0 ? null : value3[item]),
            total
          ),
          {},
        );
      return Object.keys(result3).length > 0 ? result3 : void 0;
    };
    arg12.invert = function (value2 = {}, value3 = {}) {
      value2 ||= {};
      let result3 = Object.keys(value3).reduce(
        (total, item) => (
          value3[item] !== value2[item] && value2[item] !== void 0 && (total[item] = value3[item]),
          total
        ),
        {},
      );
      return Object.keys(value2).reduce(
        (total, item) => (
          value2[item] !== value3[item] && value3[item] === void 0 && (total[item] = null),
          total
        ),
        result3,
      );
    };
    arg12.transform = function (arg13, arg2, value2 = false) {
      if (typeof arg13 != `object`) return arg2;
      if (typeof arg2 != `object`) return;
      if (!value2) return arg2;
      let result3 = Object.keys(arg2).reduce(
        (total, item) => (arg13[item] === void 0 && (total[item] = arg2[item]), total),
        {},
      );
      return Object.keys(result3).length > 0 ? result3 : void 0;
    };
  })((value ||= {}));
  arg1.default = value;
});
var Vvr = createCommonJS((arg1) => {
  Object.defineProperty(arg1, "__esModule", {
    value: true,
  });
  var value;
  (function (arg12) {
    arg12.length = function (arg13) {
      return typeof arg13.delete == `number`
        ? arg13.delete
        : typeof arg13.retain == `number`
          ? arg13.retain
          : typeof arg13.retain == `object` && arg13.retain !== null
            ? 1
            : typeof arg13.insert == `string`
              ? arg13.insert.length
              : 1;
    };
  })((value ||= {}));
  arg1.default = value;
});
var Hvr = createCommonJS((arg1) => {
  Object.defineProperty(arg1, "__esModule", {
    value: true,
  });
  var result = Vvr();
  arg1.default = class {
    constructor(arg12) {
      this.ops = arg12;
      this.index = 0;
      this.offset = 0;
    }
    hasNext() {
      return this.peekLength() < 1 / 0;
    }
    next(arg12) {
      arg12 ||= 1 / 0;
      let value = this.ops[this.index];
      if (value) {
        let offset = this.offset,
          result2 = result.default.length(value);
        if (
          (arg12 >= result2 - offset
            ? ((arg12 = result2 - offset), (this.index += 1), (this.offset = 0))
            : (this.offset += arg12),
          typeof value.delete == `number`)
        )
          return {
            delete: arg12,
          };
        {
          let options = {};
          value.attributes && (options.attributes = value.attributes);
          typeof value.retain == `number`
            ? (options.retain = arg12)
            : typeof value.retain == `object` && value.retain !== null
              ? (options.retain = value.retain)
              : (options.insert =
                  typeof value.insert == `string` ? value.insert.substr(offset, arg12) : value.insert);
          return options;
        }
      }
      return {
        retain: 1 / 0,
      };
    }
    peek() {
      return this.ops[this.index];
    }
    peekLength() {
      return this.ops[this.index] ? result.default.length(this.ops[this.index]) - this.offset : 1 / 0;
    }
    peekType() {
      let value = this.ops[this.index];
      return value
        ? typeof value.delete == `number`
          ? `delete`
          : typeof value.retain == `number` || (typeof value.retain == `object` && value.retain !== null)
            ? `retain`
            : `insert`
        : `retain`;
    }
    rest() {
      if (!this.hasNext()) return [];
      if (this.offset === 0) return this.ops.slice(this.index);
      {
        let offset = this.offset,
          index = this.index,
          result2 = this.next(),
          result3 = this.ops.slice(this.index);
        this.offset = offset;
        this.index = index;
        return [result2].concat(result3);
      }
    }
  };
});
var DQ = toESModule(
  createCommonJS((arg1, arg2) => {
    Object.defineProperty(arg1, "__esModule", {
      value: true,
    });
    arg1.AttributeMap = arg1.OpIterator = arg1.Op = void 0;
    var result = Lvr(),
      result2 = Rvr(),
      result3 = zvr(),
      result4 = Bvr();
    arg1.AttributeMap = result4.default;
    var result5 = Vvr();
    arg1.Op = result5.default;
    var result6 = Hvr();
    arg1.OpIterator = result6.default;
    var text = `\0`,
      handleAction = (arg12, arg22) => {
        if (typeof arg12 != `object` || !arg12) throw Error(`cannot retain a ${typeof arg12}`);
        if (typeof arg22 != `object` || !arg22) throw Error(`cannot retain a ${typeof arg22}`);
        let value2 = Object.keys(arg12)[0];
        if (!value2 || value2 !== Object.keys(arg22)[0])
          throw Error(`embed types not matched: ${value2} != ${Object.keys(arg22)[0]}`);
        return [value2, arg12[value2], arg22[value2]];
      },
      value = class value2 {
        constructor(arg12) {
          this.ops = Array.isArray(arg12)
            ? arg12
            : arg12 != null && Array.isArray(arg12.ops)
              ? arg12.ops
              : [];
        }
        static registerEmbed(arg12, arg22) {
          this.handlers[arg12] = arg22;
        }
        static unregisterEmbed(arg12) {
          delete this.handlers[arg12];
        }
        static getHandler(arg12) {
          let value3 = this.handlers[arg12];
          if (!value3) throw Error(`no handlers for embed type "${arg12}"`);
          return value3;
        }
        insert(arg12, arg22) {
          let options = {};
          return typeof arg12 == `string` && arg12.length === 0
            ? this
            : ((options.insert = arg12),
              typeof arg22 == `object` &&
                arg22 &&
                Object.keys(arg22).length > 0 &&
                (options.attributes = arg22),
              this.push(options));
        }
        delete(arg12) {
          return arg12 <= 0
            ? this
            : this.push({
                delete: arg12,
              });
        }
        retain(arg12, arg22) {
          if (typeof arg12 == `number` && arg12 <= 0) return this;
          let options = {
            retain: arg12,
          };
          typeof arg22 == `object` &&
            arg22 &&
            Object.keys(arg22).length > 0 &&
            (options.attributes = arg22);
          return this.push(options);
        }
        push(arg12) {
          let value3 = this.ops.length,
            value4 = this.ops[value3 - 1];
          if (((arg12 = result2(arg12)), typeof value4 == `object`)) {
            if (typeof arg12.delete == `number` && typeof value4.delete == `number`)
              return (
                (this.ops[value3 - 1] = {
                  delete: value4.delete + arg12.delete,
                }),
                this
              );
            if (
              typeof value4.delete == `number` &&
              arg12.insert != null &&
              (--value3, (value4 = this.ops[value3 - 1]), typeof value4 != `object`)
            )
              return (this.ops.unshift(arg12), this);
            if (result3(arg12.attributes, value4.attributes)) {
              if (typeof arg12.insert == `string` && typeof value4.insert == `string`)
                return (
                  (this.ops[value3 - 1] = {
                    insert: value4.insert + arg12.insert,
                  }),
                  typeof arg12.attributes == `object` &&
                    (this.ops[value3 - 1].attributes = arg12.attributes),
                  this
                );
              if (typeof arg12.retain == `number` && typeof value4.retain == `number`)
                return (
                  (this.ops[value3 - 1] = {
                    retain: value4.retain + arg12.retain,
                  }),
                  typeof arg12.attributes == `object` &&
                    (this.ops[value3 - 1].attributes = arg12.attributes),
                  this
                );
            }
          }
          value3 === this.ops.length ? this.ops.push(arg12) : this.ops.splice(value3, 0, arg12);
          return this;
        }
        chop() {
          let value3 = this.ops[this.ops.length - 1];
          value3 && typeof value3.retain == `number` && !value3.attributes && this.ops.pop();
          return this;
        }
        filter(arg12) {
          return this.ops.filter(arg12);
        }
        forEach(arg12) {
          this.ops.forEach(arg12);
        }
        map(arg12) {
          return this.ops.map(arg12);
        }
        partition(arg12) {
          let items = [],
            items2 = [];
          this.forEach((item) => {
            (arg12(item) ? items : items2).push(item);
          });
          return [items, items2];
        }
        reduce(arg12, arg22) {
          return this.ops.reduce(arg12, arg22);
        }
        changeLength() {
          return this.reduce(
            (total, item) =>
              item.insert
                ? total + result5.default.length(item)
                : item.delete
                  ? total - item.delete
                  : total,
            0,
          );
        }
        length() {
          return this.reduce((total, item) => total + result5.default.length(item), 0);
        }
        slice(value3 = 0, value4 = 1 / 0) {
          let items = [],
            value5 = new result6.default(this.ops),
            number = 0;
          for (; number < value4 && value5.hasNext(); ) {
            let value6;
            number < value3
              ? (value6 = value5.next(value3 - number))
              : ((value6 = value5.next(value4 - number)), items.push(value6));
            number += result5.default.length(value6);
          }
          return new value2(items);
        }
        compose(arg12) {
          let value3 = new result6.default(this.ops),
            value4 = new result6.default(arg12.ops),
            items = [],
            result7 = value4.peek();
          if (result7 != null && typeof result7.retain == `number` && result7.attributes == null) {
            let retain = result7.retain;
            for (; value3.peekType() === `insert` && value3.peekLength() <= retain; )
              ((retain -= value3.peekLength()), items.push(value3.next()));
            result7.retain - retain > 0 && value4.next(result7.retain - retain);
          }
          let createObject2 = new value2(items);
          for (; value3.hasNext() || value4.hasNext(); )
            if (value4.peekType() === `insert`) createObject2.push(value4.next());
            else if (value3.peekType() === `delete`) createObject2.push(value3.next());
            else {
              let result8 = Math.min(value3.peekLength(), value4.peekLength()),
                result9 = value3.next(result8),
                result10 = value4.next(result8);
              if (result10.retain) {
                let options = {};
                if (typeof result9.retain == `number`)
                  options.retain = typeof result10.retain == `number` ? result8 : result10.retain;
                else if (typeof result10.retain == `number`)
                  result9.retain == null
                    ? (options.insert = result9.insert)
                    : (options.retain = result9.retain);
                else {
                  let value5 = result9.retain == null ? `insert` : `retain`,
                    [value6, value7, value8] = handleAction(result9[value5], result10.retain),
                    handler = value2.getHandler(value6);
                  options[value5] = {
                    [value6]: handler.compose(value7, value8, value5 === `retain`),
                  };
                }
                let result11 = result4.default.compose(
                  result9.attributes,
                  result10.attributes,
                  typeof result9.retain == `number`,
                );
                if (
                  (result11 && (options.attributes = result11),
                  createObject2.push(options),
                  !value4.hasNext() && result3(createObject2.ops[createObject2.ops.length - 1], options))
                ) {
                  let createObject3 = new value2(value3.rest());
                  return createObject2.concat(createObject3).chop();
                }
              } else
                typeof result10.delete == `number` &&
                  (typeof result9.retain == `number` ||
                    (typeof result9.retain == `object` && result9.retain !== null)) &&
                  createObject2.push(result10);
            }
          return createObject2.chop();
        }
        concat(arg12) {
          let createObject2 = new value2(this.ops.slice());
          arg12.ops.length > 0 &&
            (createObject2.push(arg12.ops[0]),
            (createObject2.ops = createObject2.ops.concat(arg12.ops.slice(1))));
          return createObject2;
        }
        diff(arg12, arg22) {
          if (this.ops === arg12.ops) return new value2();
          let result7 = [this, arg12].map((item) =>
              item
                .map((item2) => {
                  if (item2.insert != null) return typeof item2.insert == `string` ? item2.insert : text;
                  throw Error(`diff() called ` + (item === arg12 ? `on` : `with`) + ` non-document`);
                })
                .join(``),
            ),
            createObject2 = new value2(),
            descriptor = result(result7[0], result7[1], arg22, true),
            value3 = new result6.default(this.ops),
            value4 = new result6.default(arg12.ops);
          descriptor.forEach((item) => {
            let value5 = item[1].length;
            for (; value5 > 0; ) {
              let number = 0;
              switch (item[0]) {
                case result.INSERT:
                  ((number = Math.min(value4.peekLength(), value5)),
                    createObject2.push(value4.next(number)));
                  break;
                case result.DELETE:
                  ((number = Math.min(value5, value3.peekLength())),
                    value3.next(number),
                    createObject2.delete(number));
                  break;
                case result.EQUAL:
                  number = Math.min(value3.peekLength(), value4.peekLength(), value5);
                  let result8 = value3.next(number),
                    result9 = value4.next(number);
                  result3(result8.insert, result9.insert)
                    ? createObject2.retain(
                        number,
                        result4.default.diff(result8.attributes, result9.attributes),
                      )
                    : createObject2.push(result9).delete(number);
              }
              value5 -= number;
            }
          });
          return createObject2.chop();
        }
        eachLine(
          arg12,
          value3 = `
`,
        ) {
          let value4 = new result6.default(this.ops),
            createObject2 = new value2(),
            number = 0;
          for (; value4.hasNext(); ) {
            if (value4.peekType() !== `insert`) return;
            let result7 = value4.peek(),
              value5 = result5.default.length(result7) - value4.peekLength(),
              value6 =
                typeof result7.insert == `string` ? result7.insert.indexOf(value3, value5) - value5 : -1;
            if (value6 < 0) createObject2.push(value4.next());
            else if (value6 > 0) createObject2.push(value4.next(value6));
            else {
              if (arg12(createObject2, value4.next(1).attributes || {}, number) === false) return;
              number += 1;
              createObject2 = new value2();
            }
          }
          createObject2.length() > 0 && arg12(createObject2, {}, number);
        }
        invert(arg12) {
          let createObject2 = new value2();
          this.reduce((total, item) => {
            if (item.insert) createObject2.delete(result5.default.length(item));
            else if (typeof item.retain == `number` && item.attributes == null)
              return (createObject2.retain(item.retain), total + item.retain);
            else if (item.delete || typeof item.retain == `number`) {
              let value3 = item.delete || item.retain;
              arg12.slice(total, total + value3).forEach((item2) => {
                item.delete
                  ? createObject2.push(item2)
                  : item.retain &&
                    item.attributes &&
                    createObject2.retain(
                      result5.default.length(item2),
                      result4.default.invert(item.attributes, item2.attributes),
                    );
              });
              return total + value3;
            } else if (typeof item.retain == `object` && item.retain !== null) {
              let result7 = arg12.slice(total, total + 1),
                result8 = new result6.default(result7.ops).next(),
                [value3, value4, value5] = handleAction(item.retain, result8.insert),
                handler = value2.getHandler(value3);
              createObject2.retain(
                {
                  [value3]: handler.invert(value4, value5),
                },
                result4.default.invert(item.attributes, result8.attributes),
              );
              return total + 1;
            }
            return total;
          }, 0);
          return createObject2.chop();
        }
        transform(arg12, value3 = false) {
          if (((value3 = !!value3), typeof arg12 == `number`))
            return this.transformPosition(arg12, value3);
          let value4 = arg12,
            value5 = new result6.default(this.ops),
            value6 = new result6.default(value4.ops),
            createObject2 = new value2();
          for (; value5.hasNext() || value6.hasNext(); )
            if (value5.peekType() === `insert` && (value3 || value6.peekType() !== `insert`))
              createObject2.retain(result5.default.length(value5.next()));
            else if (value6.peekType() === `insert`) createObject2.push(value6.next());
            else {
              let result7 = Math.min(value5.peekLength(), value6.peekLength()),
                result8 = value5.next(result7),
                result9 = value6.next(result7);
              if (result8.delete) continue;
              if (result9.delete) createObject2.push(result9);
              else {
                let retain = result8.retain,
                  retain2 = result9.retain,
                  value7 = typeof retain2 == `object` && retain2 ? retain2 : result7;
                if (typeof retain == `object` && retain && typeof retain2 == `object` && retain2) {
                  let value8 = Object.keys(retain)[0];
                  if (value8 === Object.keys(retain2)[0]) {
                    let handler = value2.getHandler(value8);
                    handler &&
                      (value7 = {
                        [value8]: handler.transform(retain[value8], retain2[value8], value3),
                      });
                  }
                }
                createObject2.retain(
                  value7,
                  result4.default.transform(result8.attributes, result9.attributes, value3),
                );
              }
            }
          return createObject2.chop();
        }
        transformPosition(arg12, value3 = false) {
          value3 = !!value3;
          let value4 = new result6.default(this.ops),
            number = 0;
          for (; value4.hasNext() && number <= arg12; ) {
            let result7 = value4.peekLength(),
              result8 = value4.peekType();
            value4.next();
            result8 === `delete`
              ? (arg12 -= Math.min(result7, arg12 - number))
              : (result8 === `insert` && (number < arg12 || !value3) && (arg12 += result7),
                (number += result7));
          }
          return arg12;
        }
      };
    value.Op = result5.default;
    value.OpIterator = result6.default;
    value.AttributeMap = result4.default;
    value.handlers = {};
    arg1.default = value;
    typeof arg2 == `object` && ((arg2.exports = value), (arg2.exports.default = value));
  })(),
  1,
);
var OQ = class extends wQ {
  static value() {}
  optimize() {
    (this.prev || this.next) && this.remove();
  }
  length() {
    return 0;
  }
  value() {
    return ``;
  }
};
((OQ.blotName = `break`), (OQ.tagName = `BR`));
var kQ = class extends EQ {};
var Uvr = {
  "&": `&amp;`,
  "<": `&lt;`,
  ">": `&gt;`,
  '"': `&quot;`,
  "'": `&#39;`,
};
function AQ(arg1) {
  return arg1.replace(/[&<>"']/g, (arg12) => Uvr[arg12]);
}

var jQ = class value extends jvr {
  static allowedChildren = [value, OQ, wQ, kQ];
  static order = [`cursor`, `inline`, `link`, `underline`, `strike`, `italic`, `bold`, `script`, `code`];
  static compare(arg1, arg2) {
    let result = value.order.indexOf(arg1),
      result2 = value.order.indexOf(arg2);
    return result >= 0 || result2 >= 0 ? result - result2 : arg1 === arg2 ? 0 : arg1 < arg2 ? -1 : 1;
  }
  formatAt(arg1, arg2, arg3, arg4) {
    if (value.compare(this.statics.blotName, arg3) < 0 && this.scroll.query(arg3, dQ.BLOT)) {
      let result = this.isolate(arg1, arg2);
      arg4 && result.wrap(arg3, arg4);
    } else super.formatAt(arg1, arg2, arg3, arg4);
  }
  optimize(arg1) {
    if (
      (super.optimize(arg1),
      this.parent instanceof value &&
        value.compare(this.statics.blotName, this.parent.statics.blotName) > 0)
    ) {
      let result = this.parent.isolate(this.offset(), this.length());
      this.moveChildren(result);
      result.wrap(this);
    }
  }
};
var Wvr = 1;
var MQ = class extends SQ {
  cache = {};
  delta() {
    this.cache.delta ?? (this.cache.delta = Gvr(this));
    return this.cache.delta;
  }
  deleteAt(arg1, arg2) {
    super.deleteAt(arg1, arg2);
    this.cache = {};
  }
  formatAt(arg1, arg2, arg3, arg4) {
    arg2 <= 0 ||
      (this.scroll.query(arg3, dQ.BLOCK)
        ? arg1 + arg2 === this.length() && this.format(arg3, arg4)
        : super.formatAt(arg1, Math.min(arg2, this.length() - arg1 - 1), arg3, arg4),
      (this.cache = {}));
  }
  insertAt(arg1, arg2, arg3) {
    if (arg3 != null) {
      super.insertAt(arg1, arg2, arg3);
      this.cache = {};
      return;
    }
    if (arg2.length === 0) return;
    let result = arg2.split(`
`),
      result2 = result.shift();
    result2.length > 0 &&
      (arg1 < this.length() - 1 || this.children.tail == null
        ? super.insertAt(Math.min(arg1, this.length() - 1), result2)
        : this.children.tail.insertAt(this.children.tail.length(), result2),
      (this.cache = {}));
    let value = this;
    result.reduce(
      (total, item) => ((value = value.split(total, true)), value.insertAt(0, item), item.length),
      arg1 + result2.length,
    );
  }
  insertBefore(arg1, arg2) {
    let { head } = this.children;
    super.insertBefore(arg1, arg2);
    head instanceof OQ && head.remove();
    this.cache = {};
  }
  length() {
    this.cache.length ?? (this.cache.length = super.length() + Wvr);
    return this.cache.length;
  }
  moveChildren(arg1, arg2) {
    super.moveChildren(arg1, arg2);
    this.cache = {};
  }
  optimize(arg1) {
    super.optimize(arg1);
    this.cache = {};
  }
  path(arg1) {
    return super.path(arg1, true);
  }
  removeChild(arg1) {
    super.removeChild(arg1);
    this.cache = {};
  }
  split(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 && arguments[1];
    if (value && (arg1 === 0 || arg1 >= this.length() - Wvr)) {
      let result2 = this.clone();
      return arg1 === 0
        ? (this.parent.insertBefore(result2, this), this)
        : (this.parent.insertBefore(result2, this.next), result2);
    }
    let result = super.split(arg1, value);
    this.cache = {};
    return result;
  }
};
((MQ.blotName = `block`),
  (MQ.tagName = `P`),
  (MQ.defaultChild = OQ),
  (MQ.allowedChildren = [OQ, jQ, wQ, kQ]));
var NQ = class extends wQ {
  attach() {
    super.attach();
    this.attributes = new _Q(this.domNode);
  }
  delta() {
    return new DQ.default().insert(this.value(), {
      ...this.formats(),
      ...this.attributes.values(),
    });
  }
  format(arg1, arg2) {
    let result = this.scroll.query(arg1, dQ.BLOCK_ATTRIBUTE);
    result != null && this.attributes.attribute(result, arg2);
  }
  formatAt(arg1, arg2, arg3, arg4) {
    this.format(arg3, arg4);
  }
  insertAt(arg1, arg2, arg3) {
    if (arg3 != null) {
      super.insertAt(arg1, arg2, arg3);
      return;
    }
    let result = arg2.split(`
`),
      result2 = result.pop(),
      result3 = result.map((item) => {
        let result5 = this.scroll.create(MQ.blotName);
        result5.insertAt(0, item);
        return result5;
      }),
      result4 = this.split(arg1);
    result3.forEach((item) => {
      this.parent.insertBefore(item, result4);
    });
    result2 && this.parent.insertBefore(this.scroll.create(`text`, result2), result4);
  }
};
NQ.scope = dQ.BLOCK_BLOT;
function Gvr(arg1) {
  let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : true;
  return arg1
    .descendants(vQ)
    .reduce(
      (total, item) => (item.length() === 0 ? total : total.insert(item.value(), PQ(item, {}, value))),
      new DQ.default(),
    )
    .insert(
      `
`,
      PQ(arg1),
    );
}

function PQ(arg1) {
  let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {},
    value2 = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : true;
  return arg1 == null ||
    (`formats` in arg1 &&
      typeof arg1.formats == `function` &&
      ((value = {
        ...value,
        ...arg1.formats(),
      }),
      value2 && delete value[`code-token`]),
    arg1.parent == null ||
      arg1.parent.statics.blotName === `scroll` ||
      arg1.parent.statics.scope !== arg1.statics.scope)
    ? value
    : PQ(arg1.parent, value, value2);
}

var FQ = class value extends wQ {
  static blotName = `cursor`;
  static className = `ql-cursor`;
  static tagName = `span`;
  static CONTENTS = `﻿`;
  static value() {}
  constructor(arg1, arg2, arg3) {
    super(arg1, arg2);
    this.selection = arg3;
    this.textNode = document.createTextNode(value.CONTENTS);
    this.domNode.appendChild(this.textNode);
    this.savedLength = 0;
  }
  detach() {
    this.parent != null && this.parent.removeChild(this);
  }
  format(arg1, arg2) {
    if (this.savedLength !== 0) {
      super.format(arg1, arg2);
      return;
    }
    let value2 = this,
      number = 0;
    for (; value2 != null && value2.statics.scope !== dQ.BLOCK_BLOT; )
      ((number += value2.offset(value2.parent)), (value2 = value2.parent));
    value2 != null &&
      ((this.savedLength = value.CONTENTS.length),
      value2.optimize(),
      value2.formatAt(number, value.CONTENTS.length, arg1, arg2),
      (this.savedLength = 0));
  }
  index(arg1, arg2) {
    return arg1 === this.textNode ? 0 : super.index(arg1, arg2);
  }
  length() {
    return this.savedLength;
  }
  position() {
    return [this.textNode, this.textNode.data.length];
  }
  remove() {
    super.remove();
    this.parent = null;
  }
  restore() {
    if (this.selection.composing || this.parent == null) return null;
    let nativeRange = this.selection.getNativeRange();
    for (; this.domNode.lastChild != null && this.domNode.lastChild !== this.textNode; )
      this.domNode.parentNode.insertBefore(this.domNode.lastChild, this.domNode);
    let value2 = this.prev instanceof kQ ? this.prev : null,
      value3 = value2 ? value2.length() : 0,
      value4 = this.next instanceof kQ ? this.next : null,
      value5 = value4 ? value4.text : ``,
      { textNode } = this,
      result = textNode.data.split(value.CONTENTS).join(``);
    textNode.data = value.CONTENTS;
    let value6;
    if (value2)
      ((value6 = value2),
        (result || value4) &&
          (value2.insertAt(value2.length(), result + value5), value4 && value4.remove()));
    else if (value4) ((value6 = value4), value4.insertAt(0, result));
    else {
      let result2 = document.createTextNode(result);
      value6 = this.scroll.create(result2);
      this.parent.insertBefore(value6, this);
    }
    if ((this.remove(), nativeRange)) {
      let handleAction = (arg1, arg2) =>
          value2 && arg1 === value2.domNode
            ? arg2
            : arg1 === textNode
              ? value3 + arg2 - 1
              : value4 && arg1 === value4.domNode
                ? value3 + result.length + arg2
                : null,
        result2 = handleAction(nativeRange.start.node, nativeRange.start.offset),
        result3 = handleAction(nativeRange.end.node, nativeRange.end.offset);
      if (result2 !== null && result3 !== null)
        return {
          startNode: value6.domNode,
          startOffset: result2,
          endNode: value6.domNode,
          endOffset: result3,
        };
    }
    return null;
  }
  update(arg1, arg2) {
    if (arg1.some((item) => item.type === `characterData` && item.target === this.textNode)) {
      let result = this.restore();
      result && (arg2.range = result);
    }
  }
  optimize(arg1) {
    super.optimize(arg1);
    let { parent } = this;
    for (; parent; ) {
      if (parent.domNode.tagName === `A`) {
        this.savedLength = value.CONTENTS.length;
        parent.isolate(this.offset(parent), this.length()).unwrap();
        this.savedLength = 0;
        break;
      }
      parent = parent.parent;
    }
  }
  value() {
    return ``;
  }
};
var Kvr = new WeakMap();
var qvr = [`error`, `warn`, `log`, `info`];
var Jvr = `warn`;
function Yvr(arg1) {
  if (Jvr && qvr.indexOf(arg1) <= qvr.indexOf(Jvr)) {
    var result = [...arguments].slice(1);
    console[arg1](...result);
  }
}

function IQ(arg1) {
  return qvr.reduce((total, item) => ((total[item] = Yvr.bind(console, item, arg1)), total), {});
}

((IQ.level = (arg1) => {
  Jvr = arg1;
}),
  (Yvr.level = IQ.level));
var Xvr = IQ(`quill:events`);
[`selectionchange`, `mousedown`, `mouseup`, `click`].forEach((item) => {
  document.addEventListener(item, function () {
    var items = [...arguments];
    Array.from(document.querySelectorAll(`.ql-container`)).forEach((item2) => {
      let result = Kvr.get(item2);
      result && result.emitter && result.emitter.handleDOM(...items);
    });
  });
});
var LQ = class extends Qe.default {
  static events = {
    EDITOR_CHANGE: `editor-change`,
    SCROLL_BEFORE_UPDATE: `scroll-before-update`,
    SCROLL_BLOT_MOUNT: `scroll-blot-mount`,
    SCROLL_BLOT_UNMOUNT: `scroll-blot-unmount`,
    SCROLL_OPTIMIZE: `scroll-optimize`,
    SCROLL_UPDATE: `scroll-update`,
    SCROLL_EMBED_UPDATE: `scroll-embed-update`,
    SELECTION_CHANGE: `selection-change`,
    TEXT_CHANGE: `text-change`,
    COMPOSITION_BEFORE_START: `composition-before-start`,
    COMPOSITION_START: `composition-start`,
    COMPOSITION_BEFORE_END: `composition-before-end`,
    COMPOSITION_END: `composition-end`,
  };
  static sources = {
    API: `api`,
    SILENT: `silent`,
    USER: `user`,
  };
  constructor() {
    super();
    this.domListeners = {};
    this.on(`error`, Xvr.error);
  }
  emit() {
    var items = [...arguments];
    Xvr.log.call(Xvr, ...items);
    return super.emit(...items);
  }
  handleDOM(arg1) {
    var result = [...arguments].slice(1);
    (this.domListeners[arg1.type] || []).forEach((item) => {
      let { node, handler } = item;
      (arg1.target === node || node.contains(arg1.target)) && handler(arg1, ...result);
    });
  }
  listenDOM(arg1, arg2, arg3) {
    this.domListeners[arg1] || (this.domListeners[arg1] = []);
    this.domListeners[arg1].push({
      node: arg2,
      handler: arg3,
    });
  }
};
var Zvr = IQ(`quill:selection`);
var RQ = class {
  constructor(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : 0;
    this.index = arg1;
    this.length = value;
  }
};
var Qvr = class {
  constructor(arg1, arg2) {
    this.emitter = arg2;
    this.scroll = arg1;
    this.composing = false;
    this.mouseDown = false;
    this.root = this.scroll.domNode;
    this.cursor = this.scroll.create(`cursor`, this);
    this.savedRange = new RQ(0, 0);
    this.lastRange = this.savedRange;
    this.lastNative = null;
    this.handleComposition();
    this.handleDragging();
    this.emitter.listenDOM(`selectionchange`, document, () => {
      !this.mouseDown && !this.composing && setTimeout(this.update.bind(this, LQ.sources.USER), 1);
    });
    this.emitter.on(LQ.events.SCROLL_BEFORE_UPDATE, () => {
      if (!this.hasFocus()) return;
      let nativeRange = this.getNativeRange();
      nativeRange != null &&
        nativeRange.start.node !== this.cursor.textNode &&
        this.emitter.once(LQ.events.SCROLL_UPDATE, (arg12, arg22) => {
          try {
            this.root.contains(nativeRange.start.node) &&
              this.root.contains(nativeRange.end.node) &&
              this.setNativeRange(
                nativeRange.start.node,
                nativeRange.start.offset,
                nativeRange.end.node,
                nativeRange.end.offset,
              );
            let result = arg22.some(
              (item) =>
                item.type === `characterData` ||
                item.type === `childList` ||
                (item.type === `attributes` && item.target === this.root),
            );
            this.update(result ? LQ.sources.SILENT : arg12);
          } catch {}
        });
    });
    this.emitter.on(LQ.events.SCROLL_OPTIMIZE, (arg12, arg22) => {
      if (arg22.range) {
        let { startNode, startOffset, endNode, endOffset } = arg22.range;
        this.setNativeRange(startNode, startOffset, endNode, endOffset);
        this.update(LQ.sources.SILENT);
      }
    });
    this.update(LQ.sources.SILENT);
  }
  handleComposition() {
    this.emitter.on(LQ.events.COMPOSITION_BEFORE_START, () => {
      this.composing = true;
    });
    this.emitter.on(LQ.events.COMPOSITION_END, () => {
      if (((this.composing = false), this.cursor.parent)) {
        let result = this.cursor.restore();
        if (!result) return;
        setTimeout(() => {
          this.setNativeRange(result.startNode, result.startOffset, result.endNode, result.endOffset);
        }, 1);
      }
    });
  }
  handleDragging() {
    this.emitter.listenDOM(`mousedown`, document.body, () => {
      this.mouseDown = true;
    });
    this.emitter.listenDOM(`mouseup`, document.body, () => {
      this.mouseDown = false;
      this.update(LQ.sources.USER);
    });
  }
  focus() {
    this.hasFocus() ||
      (this.root.focus({
        preventScroll: true,
      }),
      this.setRange(this.savedRange));
  }
  format(arg1, arg2) {
    this.scroll.update();
    let nativeRange = this.getNativeRange();
    if (nativeRange != null && nativeRange.native.collapsed && !this.scroll.query(arg1, dQ.BLOCK)) {
      if (nativeRange.start.node !== this.cursor.textNode) {
        let result = this.scroll.find(nativeRange.start.node, false);
        if (result == null) return;
        if (result instanceof vQ) {
          let result2 = result.split(nativeRange.start.offset);
          result.parent.insertBefore(this.cursor, result2);
        } else result.insertBefore(this.cursor, nativeRange.start.node);
        this.cursor.attach();
      }
      this.cursor.format(arg1, arg2);
      this.scroll.optimize();
      this.setNativeRange(this.cursor.textNode, this.cursor.textNode.data.length);
      this.update();
    }
  }
  getBounds(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : 0,
      result = this.scroll.length();
    arg1 = Math.min(arg1, result - 1);
    value = Math.min(arg1 + value, result - 1) - arg1;
    let value2,
      [value3, value4] = this.scroll.leaf(arg1);
    if (value3 == null) return null;
    if (value > 0 && value4 === value3.length()) {
      let [value6] = this.scroll.leaf(arg1 + 1);
      if (value6) {
        let [value7] = this.scroll.line(arg1),
          [value8] = this.scroll.line(arg1 + 1);
        value7 === value8 && ((value3 = value6), (value4 = 0));
      }
    }
    [value2, value4] = value3.position(value4, true);
    let result2 = document.createRange();
    if (value > 0)
      return (
        result2.setStart(value2, value4),
        ([value3, value4] = this.scroll.leaf(arg1 + value)),
        value3 == null
          ? null
          : (([value2, value4] = value3.position(value4, true)),
            result2.setEnd(value2, value4),
            result2.getBoundingClientRect())
      );
    let text = `left`,
      value5;
    if (value2 instanceof Text) {
      if (!value2.data.length) return null;
      value4 < value2.data.length
        ? (result2.setStart(value2, value4), result2.setEnd(value2, value4 + 1))
        : (result2.setStart(value2, value4 - 1), result2.setEnd(value2, value4), (text = `right`));
      value5 = result2.getBoundingClientRect();
    } else {
      if (!(value3.domNode instanceof Element)) return null;
      value5 = value3.domNode.getBoundingClientRect();
      value4 > 0 && (text = `right`);
    }
    return {
      bottom: value5.top + value5.height,
      height: value5.height,
      left: value5[text],
      right: value5[text],
      top: value5.top,
      width: 0,
    };
  }
  getNativeRange() {
    let selection = document.getSelection();
    if (selection == null || selection.rangeCount <= 0) return null;
    let rangeAt = selection.getRangeAt(0);
    if (rangeAt == null) return null;
    let result = this.normalizeNative(rangeAt);
    Zvr.info(`getNativeRange`, result);
    return result;
  }
  getRange() {
    let domNode = this.scroll.domNode;
    if (`isConnected` in domNode && !domNode.isConnected) return [null, null];
    let nativeRange = this.getNativeRange();
    return nativeRange == null ? [null, null] : [this.normalizedToRange(nativeRange), nativeRange];
  }
  hasFocus() {
    return (
      document.activeElement === this.root ||
      (document.activeElement != null && $vr(this.root, document.activeElement))
    );
  }
  normalizedToRange(arg1) {
    let items = [[arg1.start.node, arg1.start.offset]];
    arg1.native.collapsed || items.push([arg1.end.node, arg1.end.offset]);
    let result = items.map((item) => {
        let [value, value2] = item,
          result4 = this.scroll.find(value, true),
          result5 = result4.offset(this.scroll);
        return value2 === 0
          ? result5
          : result4 instanceof vQ
            ? result5 + result4.index(value, value2)
            : result5 + result4.length();
      }),
      result2 = Math.min(Math.max(...result), this.scroll.length() - 1),
      result3 = Math.min(result2, ...result);
    return new RQ(result3, result2 - result3);
  }
  normalizeNative(arg1) {
    if (!$vr(this.root, arg1.startContainer) || (!arg1.collapsed && !$vr(this.root, arg1.endContainer)))
      return null;
    let options = {
      start: {
        node: arg1.startContainer,
        offset: arg1.startOffset,
      },
      end: {
        node: arg1.endContainer,
        offset: arg1.endOffset,
      },
      native: arg1,
    };
    [options.start, options.end].forEach((item) => {
      let { node, offset } = item;
      for (; !(node instanceof Text) && node.childNodes.length > 0; )
        if (node.childNodes.length > offset) ((node = node.childNodes[offset]), (offset = 0));
        else if (node.childNodes.length === offset)
          ((node = node.lastChild),
            (offset =
              node instanceof Text
                ? node.data.length
                : node.childNodes.length > 0
                  ? node.childNodes.length
                  : node.childNodes.length + 1));
        else break;
      item.node = node;
      item.offset = offset;
    });
    return options;
  }
  rangeToNative(arg1) {
    let result = this.scroll.length(),
      handleAction = (arg12, arg2) => {
        arg12 = Math.min(result - 1, arg12);
        let [value, value2] = this.scroll.leaf(arg12);
        return value ? value.position(value2, arg2) : [null, -1];
      };
    return [...handleAction(arg1.index, false), ...handleAction(arg1.index + arg1.length, true)];
  }
  setNativeRange(arg1, arg2) {
    let value = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : arg1,
      value2 = arguments.length > 3 && arguments[3] !== void 0 ? arguments[3] : arg2,
      value3 = arguments.length > 4 && arguments[4] !== void 0 && arguments[4];
    if (
      (Zvr.info(`setNativeRange`, arg1, arg2, value, value2),
      arg1 != null &&
        (this.root.parentNode == null || arg1.parentNode == null || value.parentNode == null))
    )
      return;
    let selection = document.getSelection();
    if (selection != null) {
      if (arg1 != null) {
        this.hasFocus() ||
          this.root.focus({
            preventScroll: true,
          });
        let { native } = this.getNativeRange() || {};
        if (
          native == null ||
          value3 ||
          arg1 !== native.startContainer ||
          arg2 !== native.startOffset ||
          value !== native.endContainer ||
          value2 !== native.endOffset
        ) {
          arg1 instanceof Element &&
            arg1.tagName === `BR` &&
            ((arg2 = Array.from(arg1.parentNode.childNodes).indexOf(arg1)), (arg1 = arg1.parentNode));
          value instanceof Element &&
            value.tagName === `BR` &&
            ((value2 = Array.from(value.parentNode.childNodes).indexOf(value)),
            (value = value.parentNode));
          let result = document.createRange();
          result.setStart(arg1, arg2);
          result.setEnd(value, value2);
          selection.removeAllRanges();
          selection.addRange(result);
        }
      } else (selection.removeAllRanges(), this.root.blur());
    }
  }
  setRange(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 && arguments[1],
      value2 = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : LQ.sources.API;
    if (
      (typeof value == `string` && ((value2 = value), (value = false)),
      Zvr.info(`setRange`, arg1),
      arg1 != null)
    ) {
      let result = this.rangeToNative(arg1);
      this.setNativeRange(...result, value);
    } else this.setNativeRange(null);
    this.update(value2);
  }
  update() {
    let value = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : LQ.sources.USER,
      lastRange = this.lastRange,
      [value2, value3] = this.getRange();
    if (
      ((this.lastRange = value2),
      (this.lastNative = value3),
      this.lastRange != null && (this.savedRange = this.lastRange),
      !yvr(lastRange, this.lastRange))
    ) {
      if (
        !this.composing &&
        value3 != null &&
        value3.native.collapsed &&
        value3.start.node !== this.cursor.textNode
      ) {
        let result = this.cursor.restore();
        result &&
          this.setNativeRange(result.startNode, result.startOffset, result.endNode, result.endOffset);
      }
      let items = [LQ.events.SELECTION_CHANGE, sQ(this.lastRange), sQ(lastRange), value];
      this.emitter.emit(LQ.events.EDITOR_CHANGE, ...items);
      value !== LQ.sources.SILENT && this.emitter.emit(...items);
    }
  }
};
function $vr(arg1, arg2) {
  try {
    arg2.parentNode;
  } catch {
    return false;
  }
  return arg1.contains(arg2);
}

var eyr = /^[ -~]*$/;
var tyr = class {
  constructor(arg1) {
    this.scroll = arg1;
    this.delta = this.getDelta();
  }
  applyDelta(arg1) {
    this.scroll.update();
    let result = this.scroll.length();
    this.scroll.batchStart();
    let result2 = iyr(arg1),
      value = new DQ.default();
    oyr(result2.ops.slice()).reduce((total, item) => {
      let result3 = DQ.Op.length(item),
        value2 = item.attributes || {},
        value3 = false,
        value4 = false;
      if (item.insert != null) {
        if ((value.retain(result3), typeof item.insert == `string`)) {
          let insert = item.insert;
          value4 =
            !insert.endsWith(`
`) &&
            (result <= total || !!this.scroll.descendant(NQ, total)[0]);
          this.scroll.insertAt(total, insert);
          let [value7, value8] = this.scroll.line(total),
            result4 = uQ({}, PQ(value7));
          if (value7 instanceof MQ) {
            let [value9] = value7.descendant(vQ, value8);
            value9 && (result4 = uQ(result4, PQ(value9)));
          }
          value2 = DQ.AttributeMap.diff(result4, value2) || {};
        } else if (typeof item.insert == `object`) {
          let value7 = Object.keys(item.insert)[0];
          if (value7 == null) return total;
          let value8 = this.scroll.query(value7, dQ.INLINE) != null;
          if (value8) (result <= total || this.scroll.descendant(NQ, total)[0]) && (value4 = true);
          else if (total > 0) {
            let [value9, value10] = this.scroll.descendant(vQ, total - 1);
            value9 instanceof kQ
              ? value9.value()[value10] !==
                  `
` && (value3 = true)
              : value9 instanceof wQ && value9.statics.scope === dQ.INLINE_BLOT && (value3 = true);
          }
          if ((this.scroll.insertAt(total, value7, item.insert[value7]), value8)) {
            let [value9] = this.scroll.descendant(vQ, total);
            if (value9) {
              let result4 = uQ({}, PQ(value9));
              value2 = DQ.AttributeMap.diff(result4, value2) || {};
            }
          }
        }
        result += result3;
      } else if ((value.push(item), item.retain !== null && typeof item.retain == `object`)) {
        let value7 = Object.keys(item.retain)[0];
        if (value7 == null) return total;
        this.scroll.updateEmbedAt(total, value7, item.retain[value7]);
      }
      Object.keys(value2).forEach((item2) => {
        this.scroll.formatAt(total, result3, item2, value2[item2]);
      });
      let value5 = +!!value3,
        value6 = +!!value4;
      result += value5 + value6;
      value.retain(value5);
      value.delete(value6);
      return total + result3 + value5 + value6;
    }, 0);
    value.reduce(
      (total, item) =>
        typeof item.delete == `number`
          ? (this.scroll.deleteAt(total, item.delete), total)
          : total + DQ.Op.length(item),
      0,
    );
    this.scroll.batchEnd();
    this.scroll.optimize();
    return this.update(result2);
  }
  deleteText(arg1, arg2) {
    this.scroll.deleteAt(arg1, arg2);
    return this.update(new DQ.default().retain(arg1).delete(arg2));
  }
  formatLine(arg1, arg2) {
    let value = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : {};
    this.scroll.update();
    Object.keys(value).forEach((item) => {
      this.scroll.lines(arg1, Math.max(arg2, 1)).forEach((item2) => {
        item2.format(item, value[item]);
      });
    });
    this.scroll.optimize();
    let result = new DQ.default().retain(arg1).retain(arg2, sQ(value));
    return this.update(result);
  }
  formatText(arg1, arg2) {
    let value = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : {};
    Object.keys(value).forEach((item) => {
      this.scroll.formatAt(arg1, arg2, item, value[item]);
    });
    let result = new DQ.default().retain(arg1).retain(arg2, sQ(value));
    return this.update(result);
  }
  getContents(arg1, arg2) {
    return this.delta.slice(arg1, arg1 + arg2);
  }
  getDelta() {
    return this.scroll.lines().reduce((total, item) => total.concat(item.delta()), new DQ.default());
  }
  getFormat(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : 0,
      items = [],
      items2 = [];
    value === 0
      ? this.scroll.path(arg1).forEach((item) => {
          let [value4] = item;
          value4 instanceof MQ ? items.push(value4) : value4 instanceof vQ && items2.push(value4);
        })
      : ((items = this.scroll.lines(arg1, value)), (items2 = this.scroll.descendants(vQ, arg1, value)));
    let [value2, value3] = [items, items2].map((item) => {
      let result = item.shift();
      if (result == null) return {};
      let result2 = PQ(result);
      for (; Object.keys(result2).length > 0; ) {
        let result3 = item.shift();
        if (result3 == null) return result2;
        result2 = nyr(PQ(result3), result2);
      }
      return result2;
    });
    return {
      ...value2,
      ...value3,
    };
  }
  getHTML(arg1, arg2) {
    let [value, value2] = this.scroll.line(arg1);
    if (value) {
      let result = value.length();
      return value.length() >= value2 + arg2 && (value2 !== 0 || arg2 !== result)
        ? BQ(value, value2, arg2, true)
        : BQ(this.scroll, arg1, arg2, true);
    }
    return ``;
  }
  getText(arg1, arg2) {
    return this.getContents(arg1, arg2)
      .filter((item) => typeof item.insert == `string`)
      .map((item) => item.insert)
      .join(``);
  }
  insertContents(arg1, arg2) {
    let result = iyr(arg2),
      result2 = new DQ.default().retain(arg1).concat(result);
    this.scroll.insertContents(arg1, result);
    return this.update(result2);
  }
  insertEmbed(arg1, arg2, arg3) {
    this.scroll.insertAt(arg1, arg2, arg3);
    return this.update(
      new DQ.default().retain(arg1).insert({
        [arg2]: arg3,
      }),
    );
  }
  insertText(arg1, arg2) {
    let value = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : {};
    arg2 = arg2
      .replace(
        /\r\n/g,
        `
`,
      )
      .replace(
        /\r/g,
        `
`,
      );
    this.scroll.insertAt(arg1, arg2);
    Object.keys(value).forEach((item) => {
      this.scroll.formatAt(arg1, arg2.length, item, value[item]);
    });
    return this.update(new DQ.default().retain(arg1).insert(arg2, sQ(value)));
  }
  isBlank() {
    if (this.scroll.children.length === 0) return true;
    if (this.scroll.children.length > 1) return false;
    let head = this.scroll.children.head;
    if (head?.statics.blotName !== MQ.blotName) return false;
    let value = head;
    return value.children.length > 1 ? false : value.children.head instanceof OQ;
  }
  removeFormat(arg1, arg2) {
    let text = this.getText(arg1, arg2),
      [value, value2] = this.scroll.line(arg1 + arg2),
      number = 0,
      value3 = new DQ.default();
    value != null &&
      ((number = value.length() - value2),
      (value3 = value.delta().slice(value2, value2 + number - 1).insert(`
`)));
    let result = this.getContents(arg1, arg2 + number).diff(
        new DQ.default().insert(text).concat(value3),
      ),
      result2 = new DQ.default().retain(arg1).concat(result);
    return this.applyDelta(result2);
  }
  update(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : [],
      value2 = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : void 0,
      delta = this.delta;
    if (
      value.length === 1 &&
      value[0].type === `characterData` &&
      value[0].target.data.match(eyr) &&
      this.scroll.find(value[0].target)
    ) {
      let result = this.scroll.find(value[0].target),
        result2 = PQ(result),
        result3 = result.offset(this.scroll),
        result4 = value[0].oldValue.replace(FQ.CONTENTS, ``),
        result5 = new DQ.default().insert(result4),
        result6 = new DQ.default().insert(result.value()),
        value3 = value2 && {
          oldRange: ayr(value2.oldRange, -result3),
          newRange: ayr(value2.newRange, -result3),
        };
      arg1 = new DQ.default()
        .retain(result3)
        .concat(result5.diff(result6, value3))
        .reduce(
          (total, item) => (item.insert ? total.insert(item.insert, result2) : total.push(item)),
          new DQ.default(),
        );
      this.delta = delta.compose(arg1);
    } else
      ((this.delta = this.getDelta()),
        (arg1 && yvr(delta.compose(arg1), this.delta)) || (arg1 = delta.diff(this.delta, value2)));
    return arg1;
  }
};
function zQ(arg1, arg2, arg3) {
  if (arg1.length === 0) {
    let [value11] = ryr(arg3.pop());
    return arg2 <= 0 ? `</li></${value11}>` : `</li></${value11}>${zQ([], arg2 - 1, arg3)}`;
  }
  let [{ child: value2, offset: value3, length: value4, indent: value5, type: value6 }, ...value] = arg1,
    [value7, value8] = ryr(value6);
  if (value5 > arg2)
    return (
      arg3.push(value6),
      value5 === arg2 + 1
        ? `<${value7}><li${value8}>${BQ(value2, value3, value4)}${zQ(value, value5, arg3)}`
        : `<${value7}><li>${zQ(arg1, arg2 + 1, arg3)}`
    );
  let value9 = arg3[arg3.length - 1];
  if (value5 === arg2 && value6 === value9)
    return `</li><li${value8}>${BQ(value2, value3, value4)}${zQ(value, value5, arg3)}`;
  let [value10] = ryr(arg3.pop());
  return `</li></${value10}>${zQ(arg1, arg2 - 1, arg3)}`;
}

function BQ(arg1, arg2, arg3) {
  let value = arguments.length > 3 && arguments[3] !== void 0 && arguments[3];
  if (`html` in arg1 && typeof arg1.html == `function`) return arg1.html(arg2, arg3);
  if (arg1 instanceof kQ) return AQ(arg1.value().slice(arg2, arg2 + arg3)).replaceAll(` `, `&nbsp;`);
  if (arg1 instanceof yQ) {
    if (arg1.statics.blotName === `list-container`) {
      let items2 = [];
      arg1.children.forEachAt(arg2, arg3, (arg12, arg22, arg32) => {
        let value4 = `formats` in arg12 && typeof arg12.formats == `function` ? arg12.formats() : {};
        items2.push({
          child: arg12,
          offset: arg22,
          length: arg32,
          indent: value4.indent || 0,
          type: value4.list,
        });
      });
      return zQ(items2, -1, []);
    }
    let items = [];
    if (
      (arg1.children.forEachAt(arg2, arg3, (arg12, arg22, arg32) => {
        items.push(BQ(arg12, arg22, arg32));
      }),
      value || arg1.statics.blotName === `list`)
    )
      return items.join(``);
    let { outerHTML, innerHTML } = arg1.domNode,
      [value2, value3] = outerHTML.split(`>${innerHTML}<`);
    return value2 === `<table`
      ? `<table style="border: 1px solid #000;">${items.join(``)}<${value3}`
      : `${value2}>${items.join(``)}<${value3}`;
  }
  return arg1.domNode instanceof Element ? arg1.domNode.outerHTML : ``;
}

function nyr(arg1, arg2) {
  return Object.keys(arg2).reduce((total, item) => {
    if (arg1[item] == null) return total;
    let value = arg2[item];
    total[item] =
      value === arg1[item]
        ? value
        : Array.isArray(value)
          ? value.indexOf(arg1[item]) < 0
            ? value.concat([arg1[item]])
            : value
          : [value, arg1[item]];
    return total;
  }, {});
}

function ryr(arg1) {
  let value = arg1 === `ordered` ? `ol` : `ul`;
  switch (arg1) {
    case `checked`:
      return [value, ` data-list="checked"`];
    case `unchecked`:
      return [value, ` data-list="unchecked"`];
    default:
      return [value, ``];
  }
}

function iyr(arg1) {
  return arg1.reduce((total, item) => {
    if (typeof item.insert == `string`) {
      let result = item.insert
        .replace(
          /\r\n/g,
          `
`,
        )
        .replace(
          /\r/g,
          `
`,
        );
      return total.insert(result, item.attributes);
    }
    return total.push(item);
  }, new DQ.default());
}

function ayr(arg1, arg2) {
  let { index, length: value } = arg1;
  return new RQ(index + arg2, value);
}

function oyr(arg1) {
  let items = [];
  arg1.forEach((item) => {
    typeof item.insert == `string`
      ? item.insert
          .split(
            `
`,
          )
          .forEach((item2, index) => {
            index &&
              items.push({
                insert: `
`,
                attributes: item.attributes,
              });
            item2 &&
              items.push({
                insert: item2,
                attributes: item.attributes,
              });
          })
      : items.push(item);
  });
  return items;
}

var VQ = class {
  static DEFAULTS = {};
  constructor(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {};
    this.quill = arg1;
    this.options = value;
  }
};
var HQ = `﻿`;
var syr = class extends wQ {
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.contentNode = document.createElement(`span`);
    this.contentNode.setAttribute(`contenteditable`, `false`);
    Array.from(this.domNode.childNodes).forEach((item) => {
      this.contentNode.appendChild(item);
    });
    this.leftGuard = document.createTextNode(HQ);
    this.rightGuard = document.createTextNode(HQ);
    this.domNode.appendChild(this.leftGuard);
    this.domNode.appendChild(this.contentNode);
    this.domNode.appendChild(this.rightGuard);
  }
  index(arg1, arg2) {
    return arg1 === this.leftGuard ? 0 : arg1 === this.rightGuard ? 1 : super.index(arg1, arg2);
  }
  restore(arg1) {
    let value = null,
      value2,
      result = arg1.data.split(HQ).join(``);
    if (arg1 === this.leftGuard) {
      if (this.prev instanceof kQ) {
        let result2 = this.prev.length();
        this.prev.insertAt(result2, result);
        value = {
          startNode: this.prev.domNode,
          startOffset: result2 + result.length,
        };
      } else
        ((value2 = document.createTextNode(result)),
          this.parent.insertBefore(this.scroll.create(value2), this),
          (value = {
            startNode: value2,
            startOffset: result.length,
          }));
    } else
      arg1 === this.rightGuard &&
        (this.next instanceof kQ
          ? (this.next.insertAt(0, result),
            (value = {
              startNode: this.next.domNode,
              startOffset: result.length,
            }))
          : ((value2 = document.createTextNode(result)),
            this.parent.insertBefore(this.scroll.create(value2), this.next),
            (value = {
              startNode: value2,
              startOffset: result.length,
            })));
    arg1.data = HQ;
    return value;
  }
  update(arg1, arg2) {
    arg1.forEach((item) => {
      if (
        item.type === `characterData` &&
        (item.target === this.leftGuard || item.target === this.rightGuard)
      ) {
        let result = this.restore(item.target);
        result && (arg2.range = result);
      }
    });
  }
};
var cyr = class {
  isComposing = false;
  constructor(arg1, arg2) {
    this.scroll = arg1;
    this.emitter = arg2;
    this.setupListeners();
  }
  setupListeners() {
    this.scroll.domNode.addEventListener(`compositionstart`, (arg1) => {
      this.isComposing || this.handleCompositionStart(arg1);
    });
    this.scroll.domNode.addEventListener(`compositionend`, (arg1) => {
      this.isComposing &&
        queueMicrotask(() => {
          this.handleCompositionEnd(arg1);
        });
    });
  }
  handleCompositionStart(arg1) {
    let value = arg1.target instanceof Node ? this.scroll.find(arg1.target, true) : null;
    value &&
      !(value instanceof syr) &&
      (this.emitter.emit(LQ.events.COMPOSITION_BEFORE_START, arg1),
      this.scroll.batchStart(),
      this.emitter.emit(LQ.events.COMPOSITION_START, arg1),
      (this.isComposing = true));
  }
  handleCompositionEnd(arg1) {
    this.emitter.emit(LQ.events.COMPOSITION_BEFORE_END, arg1);
    this.scroll.batchEnd();
    this.emitter.emit(LQ.events.COMPOSITION_END, arg1);
    this.isComposing = false;
  }
};
var UQ = class value {
  static DEFAULTS = {
    modules: {},
  };
  static themes = {
    default: value,
  };
  modules = {};
  constructor(arg1, arg2) {
    this.quill = arg1;
    this.options = arg2;
  }
  init() {
    Object.keys(this.options.modules).forEach((item) => {
      this.modules[item] ?? this.addModule(item);
    });
  }
  addModule(arg1) {
    let result = this.quill.constructor.import(`modules/${arg1}`);
    this.modules[arg1] = new result(this.quill, this.options.modules[arg1] || {});
    return this.modules[arg1];
  }
};
var lyr = (arg1) => arg1.parentElement || arg1.getRootNode().host || null;
var uyr = (arg1) => {
  let boundingClientRect = arg1.getBoundingClientRect(),
    value = (`offsetWidth` in arg1 && Math.abs(boundingClientRect.width) / arg1.offsetWidth) || 1,
    value2 = (`offsetHeight` in arg1 && Math.abs(boundingClientRect.height) / arg1.offsetHeight) || 1;
  return {
    top: boundingClientRect.top,
    right: boundingClientRect.left + arg1.clientWidth * value,
    bottom: boundingClientRect.top + arg1.clientHeight * value2,
    left: boundingClientRect.left,
  };
};
var WQ = (arg1) => {
  let result = parseInt(arg1, 10);
  return Number.isNaN(result) ? 0 : result;
};
var dyr = (arg1, arg2, arg3, arg4, arg5, arg6) =>
  arg1 < arg3 && arg2 > arg4
    ? 0
    : arg1 < arg3
      ? -(arg3 - arg1 + arg5)
      : arg2 > arg4
        ? arg2 - arg1 > arg4 - arg3
          ? arg1 + arg5 - arg3
          : arg2 - arg4 + arg6
        : 0;
var fyr = (arg1, arg2) => {
  let ownerDocument = arg1.ownerDocument,
    value = arg2,
    value2 = arg1;
  for (; value2; ) {
    let value3 = value2 === ownerDocument.body,
      value4 = value3
        ? {
            top: 0,
            right: window.visualViewport?.width ?? ownerDocument.documentElement.clientWidth,
            bottom: window.visualViewport?.height ?? ownerDocument.documentElement.clientHeight,
            left: 0,
          }
        : uyr(value2),
      result = getComputedStyle(value2),
      result2 = dyr(
        value.left,
        value.right,
        value4.left,
        value4.right,
        WQ(result.scrollPaddingLeft),
        WQ(result.scrollPaddingRight),
      ),
      result3 = dyr(
        value.top,
        value.bottom,
        value4.top,
        value4.bottom,
        WQ(result.scrollPaddingTop),
        WQ(result.scrollPaddingBottom),
      );
    if (result2 || result3) {
      if (value3) ownerDocument.defaultView?.scrollBy(result2, result3);
      else {
        let { scrollLeft, scrollTop } = value2;
        result3 && (value2.scrollTop += result3);
        result2 && (value2.scrollLeft += result2);
        let value5 = value2.scrollLeft - scrollLeft,
          value6 = value2.scrollTop - scrollTop;
        value = {
          left: value.left - value5,
          top: value.top - value6,
          right: value.right - value5,
          bottom: value.bottom - value6,
        };
      }
    }
    value2 = value3 || result.position === `fixed` ? null : lyr(value2);
  }
};
var pyr = 100;
var myr = [`block`, `break`, `cursor`, `inline`, `scroll`, `text`];
var hyr = (arg1, arg2, arg3) => {
  let value = new mQ();
  myr.forEach((item) => {
    let result = arg2.query(item);
    result && value.register(result);
  });
  arg1.forEach((item) => {
    let result = arg2.query(item);
    result ||
      arg3.error(
        `Cannot register "${item}" specified in "formats" config. Are you sure it was registered?`,
      );
    let number = 0;
    for (; result; )
      if (
        (value.register(result),
        (result = `blotName` in result ? (result.requiredContainer ?? null) : null),
        (number += 1),
        number > pyr)
      ) {
        arg3.error(`Cycle detected in registering blot requiredContainer: "${item}"`);
        break;
      }
  });
  return value;
};
var GQ = IQ(`quill`);
var KQ = new mQ();
yQ.uiClass = `ql-ui`;
var qQ = class value {
  static DEFAULTS = {
    bounds: null,
    modules: {
      clipboard: true,
      keyboard: true,
      history: true,
      uploader: true,
    },
    placeholder: ``,
    readOnly: false,
    registry: KQ,
    theme: `default`,
  };
  static events = LQ.events;
  static sources = LQ.sources;
  static version = `2.0.3`;
  static imports = {
    delta: DQ.default,
    parchment: bvr,
    "core/module": VQ,
    "core/theme": UQ,
  };
  static debug(arg1) {
    arg1 === true && (arg1 = `log`);
    IQ.level(arg1);
  }
  static find(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 && arguments[1];
    return Kvr.get(arg1) || KQ.find(arg1, value2);
  }
  static import(arg1) {
    this.imports[arg1] ?? GQ.error(`Cannot import ${arg1}. Are you sure it was registered?`);
    return this.imports[arg1];
  }
  static register() {
    if (typeof (arguments.length <= 0 ? void 0 : arguments[0]) != `string`) {
      let value2 = arguments.length <= 0 ? void 0 : arguments[0],
        value3 = !(arguments.length <= 1 || !arguments[1]),
        value4 = `attrName` in value2 ? value2.attrName : value2.blotName;
      typeof value4 == `string`
        ? this.register(`formats/${value4}`, value2, value3)
        : Object.keys(value2).forEach((item) => {
            this.register(item, value2[item], value3);
          });
    } else {
      let value2 = arguments.length <= 0 ? void 0 : arguments[0],
        value3 = arguments.length <= 1 ? void 0 : arguments[1],
        value4 = !(arguments.length <= 2 || !arguments[2]);
      this.imports[value2] != null && !value4 && GQ.warn(`Overwriting ${value2} with`, value3);
      this.imports[value2] = value3;
      (value2.startsWith(`blots/`) || value2.startsWith(`formats/`)) &&
        value3 &&
        typeof value3 != `boolean` &&
        value3.blotName !== `abstract` &&
        KQ.register(value3);
      typeof value3.register == `function` && value3.register(KQ);
    }
  }
  constructor(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {};
    if (
      ((this.options = yyr(arg1, value2)),
      (this.container = this.options.container),
      this.container == null)
    ) {
      GQ.error(`Invalid Quill container`, arg1);
      return;
    }
    this.options.debug && value.debug(this.options.debug);
    let result = this.container.innerHTML.trim();
    this.container.classList.add(`ql-container`);
    this.container.innerHTML = ``;
    Kvr.set(this.container, this);
    this.root = this.addContainer(`ql-editor`);
    this.root.classList.add(`ql-blank`);
    this.emitter = new LQ();
    let blotName = Fvr.blotName,
      result2 = this.options.registry.query(blotName);
    if (!result2 || !(`blotName` in result2))
      throw Error(`Cannot initialize Quill without "${blotName}" blot`);
    if (
      ((this.scroll = new result2(this.options.registry, this.root, {
        emitter: this.emitter,
      })),
      (this.editor = new tyr(this.scroll)),
      (this.selection = new Qvr(this.scroll, this.emitter)),
      (this.composition = new cyr(this.scroll, this.emitter)),
      (this.theme = new this.options.theme(this, this.options)),
      (this.keyboard = this.theme.addModule(`keyboard`)),
      (this.clipboard = this.theme.addModule(`clipboard`)),
      (this.history = this.theme.addModule(`history`)),
      (this.uploader = this.theme.addModule(`uploader`)),
      this.theme.addModule(`input`),
      this.theme.addModule(`uiNode`),
      this.theme.init(),
      this.emitter.on(LQ.events.EDITOR_CHANGE, (arg12) => {
        arg12 === LQ.events.TEXT_CHANGE && this.root.classList.toggle(`ql-blank`, this.editor.isBlank());
      }),
      this.emitter.on(LQ.events.SCROLL_UPDATE, (arg12, arg2) => {
        let lastRange = this.selection.lastRange,
          [value3] = this.selection.getRange(),
          value4 =
            lastRange && value3
              ? {
                  oldRange: lastRange,
                  newRange: value3,
                }
              : void 0;
        JQ.call(this, () => this.editor.update(null, arg2, value4), arg12);
      }),
      this.emitter.on(LQ.events.SCROLL_EMBED_UPDATE, (arg12, arg2) => {
        let lastRange = this.selection.lastRange,
          [value3] = this.selection.getRange(),
          value4 =
            lastRange && value3
              ? {
                  oldRange: lastRange,
                  newRange: value3,
                }
              : void 0;
        JQ.call(
          this,
          () => {
            let result3 = new DQ.default().retain(arg12.offset(this)).retain({
              [arg12.statics.blotName]: arg2,
            });
            return this.editor.update(result3, [], value4);
          },
          value.sources.USER,
        );
      }),
      result)
    ) {
      let result3 = this.clipboard.convert({
        html: `${result}<p><br></p>`,
        text: `
`,
      });
      this.setContents(result3);
    }
    this.history.clear();
    this.options.placeholder && this.root.setAttribute(`data-placeholder`, this.options.placeholder);
    this.options.readOnly && this.disable();
    this.allowReadOnlyEdits = false;
  }
  addContainer(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : null;
    if (typeof arg1 == `string`) {
      let value3 = arg1;
      arg1 = document.createElement(`div`);
      arg1.classList.add(value3);
    }
    this.container.insertBefore(arg1, value2);
    return arg1;
  }
  blur() {
    this.selection.setRange(null);
  }
  deleteText(arg1, arg2, arg3) {
    [arg1, arg2, , arg3] = YQ(arg1, arg2, arg3);
    return JQ.call(this, () => this.editor.deleteText(arg1, arg2), arg3, arg1, -1 * arg2);
  }
  disable() {
    this.enable(false);
  }
  editReadOnly(arg1) {
    this.allowReadOnlyEdits = true;
    let result = arg1();
    this.allowReadOnlyEdits = false;
    return result;
  }
  enable() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : true;
    this.scroll.enable(value2);
    this.container.classList.toggle(`ql-disabled`, !value2);
  }
  focus() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : {};
    this.selection.focus();
    value2.preventScroll || this.scrollSelectionIntoView();
  }
  format(arg1, arg2) {
    let value2 = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : LQ.sources.API;
    return JQ.call(
      this,
      () => {
        let selection = this.getSelection(true),
          value3 = new DQ.default();
        if (selection == null) return value3;
        if (this.scroll.query(arg1, dQ.BLOCK))
          value3 = this.editor.formatLine(selection.index, selection.length, {
            [arg1]: arg2,
          });
        else if (selection.length === 0) return (this.selection.format(arg1, arg2), value3);
        else
          value3 = this.editor.formatText(selection.index, selection.length, {
            [arg1]: arg2,
          });
        this.setSelection(selection, LQ.sources.SILENT);
        return value3;
      },
      value2,
    );
  }
  formatLine(arg1, arg2, arg3, arg4, arg5) {
    let value2;
    [arg1, arg2, value2, arg5] = YQ(arg1, arg2, arg3, arg4, arg5);
    return JQ.call(this, () => this.editor.formatLine(arg1, arg2, value2), arg5, arg1, 0);
  }
  formatText(arg1, arg2, arg3, arg4, arg5) {
    let value2;
    [arg1, arg2, value2, arg5] = YQ(arg1, arg2, arg3, arg4, arg5);
    return JQ.call(this, () => this.editor.formatText(arg1, arg2, value2), arg5, arg1, 0);
  }
  getBounds(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : 0,
      value3 = null;
    if (
      ((value3 =
        typeof arg1 == `number`
          ? this.selection.getBounds(arg1, value2)
          : this.selection.getBounds(arg1.index, arg1.length)),
      !value3)
    )
      return null;
    let boundingClientRect = this.container.getBoundingClientRect();
    return {
      bottom: value3.bottom - boundingClientRect.top,
      height: value3.height,
      left: value3.left - boundingClientRect.left,
      right: value3.right - boundingClientRect.left,
      top: value3.top - boundingClientRect.top,
      width: value3.width,
    };
  }
  getContents() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : 0,
      value3 =
        arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : this.getLength() - value2;
    [value2, value3] = YQ(value2, value3);
    return this.editor.getContents(value2, value3);
  }
  getFormat() {
    let value2 =
        arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : this.getSelection(true),
      value3 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : 0;
    return typeof value2 == `number`
      ? this.editor.getFormat(value2, value3)
      : this.editor.getFormat(value2.index, value2.length);
  }
  getIndex(arg1) {
    return arg1.offset(this.scroll);
  }
  getLength() {
    return this.scroll.length();
  }
  getLeaf(arg1) {
    return this.scroll.leaf(arg1);
  }
  getLine(arg1) {
    return this.scroll.line(arg1);
  }
  getLines() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : 0,
      value3 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : Number.MAX_VALUE;
    return typeof value2 == `number`
      ? this.scroll.lines(value2, value3)
      : this.scroll.lines(value2.index, value2.length);
  }
  getModule(arg1) {
    return this.theme.modules[arg1];
  }
  getSelection() {
    arguments.length > 0 && arguments[0] !== void 0 && arguments[0] && this.focus();
    this.update();
    return this.selection.getRange()[0];
  }
  getSemanticHTML() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : 0,
      value3 = arguments.length > 1 ? arguments[1] : void 0;
    typeof value2 == `number` && (value3 ??= this.getLength() - value2);
    [value2, value3] = YQ(value2, value3);
    return this.editor.getHTML(value2, value3);
  }
  getText() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : 0,
      value3 = arguments.length > 1 ? arguments[1] : void 0;
    typeof value2 == `number` && (value3 ??= this.getLength() - value2);
    [value2, value3] = YQ(value2, value3);
    return this.editor.getText(value2, value3);
  }
  hasFocus() {
    return this.selection.hasFocus();
  }
  insertEmbed(arg1, arg2, arg3) {
    let value2 = arguments.length > 3 && arguments[3] !== void 0 ? arguments[3] : value.sources.API;
    return JQ.call(this, () => this.editor.insertEmbed(arg1, arg2, arg3), value2, arg1);
  }
  insertText(arg1, arg2, arg3, arg4, arg5) {
    let value2;
    [arg1, , value2, arg5] = YQ(arg1, 0, arg3, arg4, arg5);
    return JQ.call(this, () => this.editor.insertText(arg1, arg2, value2), arg5, arg1, arg2.length);
  }
  isEnabled() {
    return this.scroll.isEnabled();
  }
  off() {
    return this.emitter.off(...arguments);
  }
  on() {
    return this.emitter.on(...arguments);
  }
  once() {
    return this.emitter.once(...arguments);
  }
  removeFormat(arg1, arg2, arg3) {
    [arg1, arg2, , arg3] = YQ(arg1, arg2, arg3);
    return JQ.call(this, () => this.editor.removeFormat(arg1, arg2), arg3, arg1);
  }
  scrollRectIntoView(arg1) {
    fyr(this.root, arg1);
  }
  scrollIntoView() {
    console.warn(
      `Quill#scrollIntoView() has been deprecated and will be removed in the near future. Please use Quill#scrollSelectionIntoView() instead.`,
    );
    this.scrollSelectionIntoView();
  }
  scrollSelectionIntoView() {
    let lastRange = this.selection.lastRange,
      value2 = lastRange && this.selection.getBounds(lastRange.index, lastRange.length);
    value2 && this.scrollRectIntoView(value2);
  }
  setContents(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : LQ.sources.API;
    return JQ.call(
      this,
      () => {
        arg1 = new DQ.default(arg1);
        let value3 = this.getLength(),
          result = this.editor.deleteText(0, value3),
          result2 = this.editor.insertContents(0, arg1),
          result3 = this.editor.deleteText(this.getLength() - 1, 1);
        return result.compose(result2).compose(result3);
      },
      value2,
    );
  }
  setSelection(arg1, arg2, arg3) {
    arg1 == null
      ? this.selection.setRange(null, arg2 || value.sources.API)
      : (([arg1, arg2, , arg3] = YQ(arg1, arg2, arg3)),
        this.selection.setRange(new RQ(Math.max(0, arg1), arg2), arg3),
        arg3 !== LQ.sources.SILENT && this.scrollSelectionIntoView());
  }
  setText(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : LQ.sources.API,
      result = new DQ.default().insert(arg1);
    return this.setContents(result, value2);
  }
  update() {
    let value2 = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : LQ.sources.USER,
      result = this.scroll.update(value2);
    this.selection.update(value2);
    return result;
  }
  updateContents(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : LQ.sources.API;
    return JQ.call(
      this,
      () => ((arg1 = new DQ.default(arg1)), this.editor.applyDelta(arg1)),
      value2,
      true,
    );
  }
};
function gyr(arg1) {
  return typeof arg1 == `string` ? document.querySelector(arg1) : arg1;
}

function _yr(arg1) {
  return Object.entries(arg1 ?? {}).reduce((total, item) => {
    let [value, value2] = item;
    return {
      ...total,
      [value]: value2 === true ? {} : value2,
    };
  }, {});
}

function vyr(arg1) {
  return Object.fromEntries(Object.entries(arg1).filter((item) => item[1] !== void 0));
}

function yyr(arg1, arg2) {
  let result = gyr(arg1);
  if (!result) throw Error(`Invalid Quill container`);
  let value = !arg2.theme || arg2.theme === qQ.DEFAULTS.theme ? UQ : qQ.import(`themes/${arg2.theme}`);
  if (!value) throw Error(`Invalid theme ${arg2.theme}. Did you register it?`);
  let { modules, ...rest } = qQ.DEFAULTS,
    { modules: modules2, ...rest2 } = value.DEFAULTS,
    result2 = _yr(arg2.modules);
  result2 != null &&
    result2.toolbar &&
    result2.toolbar.constructor !== Object &&
    (result2 = {
      ...result2,
      toolbar: {
        container: result2.toolbar,
      },
    });
  let result3 = uQ({}, _yr(modules), _yr(modules2), result2),
    options = {
      ...rest,
      ...vyr(rest2),
      ...vyr(arg2),
    },
    registry = arg2.registry;
  registry
    ? arg2.formats && GQ.warn(`Ignoring "formats" option because "registry" is specified`)
    : (registry = arg2.formats ? hyr(arg2.formats, options.registry, GQ) : options.registry);
  return {
    ...options,
    registry,
    container: result,
    theme: value,
    modules: Object.entries(result3).reduce((total, item) => {
      let [value2, value3] = item;
      if (!value3) return total;
      let result4 = qQ.import(`modules/${value2}`);
      return result4 == null
        ? (GQ.error(`Cannot load ${value2} module. Are you sure you registered it?`), total)
        : {
            ...total,
            [value2]: uQ({}, result4.DEFAULTS || {}, value3),
          };
    }, {}),
    bounds: gyr(options.bounds),
  };
}

function JQ(arg1, arg2, arg3, arg4) {
  if (!this.isEnabled() && arg2 === LQ.sources.USER && !this.allowReadOnlyEdits) return new DQ.default();
  let value = arg3 == null ? null : this.getSelection(),
    delta = this.editor.delta,
    result = arg1();
  if (
    (value != null &&
      (arg3 === true && (arg3 = value.index),
      arg4 == null
        ? (value = byr(value, result, arg2))
        : arg4 !== 0 && (value = byr(value, arg3, arg4, arg2)),
      this.setSelection(value, LQ.sources.SILENT)),
    result.length() > 0)
  ) {
    let items = [LQ.events.TEXT_CHANGE, result, delta, arg2];
    this.emitter.emit(LQ.events.EDITOR_CHANGE, ...items);
    arg2 !== LQ.sources.SILENT && this.emitter.emit(...items);
  }
  return result;
}

function YQ(arg1, arg2, arg3, arg4, arg5) {
  let options = {};
  typeof arg1.index == `number` && typeof arg1.length == `number`
    ? typeof arg2 == `number`
      ? ((arg2 = arg1.length), (arg1 = arg1.index))
      : ((arg5 = arg4), (arg4 = arg3), (arg3 = arg2), (arg2 = arg1.length), (arg1 = arg1.index))
    : typeof arg2 != `number` && ((arg5 = arg4), (arg4 = arg3), (arg3 = arg2), (arg2 = 0));
  typeof arg3 == `object`
    ? ((options = arg3), (arg5 = arg4))
    : typeof arg3 == `string` && (arg4 == null ? (arg5 = arg3) : (options[arg3] = arg4));
  arg5 ||= LQ.sources.API;
  return [arg1, arg2, options, arg5];
}

function byr(arg1, arg2, arg3, arg4) {
  let value = typeof arg3 == `number` ? arg3 : 0;
  if (arg1 == null) return null;
  let value2, value3;
  arg2 && typeof arg2.transformPosition == `function`
    ? ([value2, value3] = [arg1.index, arg1.index + arg1.length].map((item) =>
        arg2.transformPosition(item, arg4 !== LQ.sources.USER),
      ))
    : ([value2, value3] = [arg1.index, arg1.index + arg1.length].map((item) =>
        item < arg2 || (item === arg2 && arg4 === LQ.sources.USER)
          ? item
          : value >= 0
            ? item + value
            : Math.max(arg2, item + value),
      ));
  return new RQ(value2, value3 - value2);
}

var XQ = class extends CQ {};
function xyr(arg1) {
  return arg1 instanceof MQ || arg1 instanceof NQ;
}

function Syr(arg1) {
  return typeof arg1.updateContent == `function`;
}

var Cyr = class extends Fvr {
  static blotName = `scroll`;
  static className = `ql-editor`;
  static tagName = `DIV`;
  static defaultChild = MQ;
  static allowedChildren = [MQ, NQ, XQ];
  constructor(arg1, arg2, arg3) {
    let { emitter } = arg3;
    super(arg1, arg2);
    this.emitter = emitter;
    this.batch = false;
    this.optimize();
    this.enable();
    this.domNode.addEventListener(`dragstart`, (arg12) => this.handleDragStart(arg12));
  }
  batchStart() {
    Array.isArray(this.batch) || (this.batch = []);
  }
  batchEnd() {
    if (!this.batch) return;
    let batch = this.batch;
    this.batch = false;
    this.update(batch);
  }
  emitMount(arg1) {
    this.emitter.emit(LQ.events.SCROLL_BLOT_MOUNT, arg1);
  }
  emitUnmount(arg1) {
    this.emitter.emit(LQ.events.SCROLL_BLOT_UNMOUNT, arg1);
  }
  emitEmbedUpdate(arg1, arg2) {
    this.emitter.emit(LQ.events.SCROLL_EMBED_UPDATE, arg1, arg2);
  }
  deleteAt(arg1, arg2) {
    let [value, value2] = this.line(arg1),
      [value3] = this.line(arg1 + arg2);
    if ((super.deleteAt(arg1, arg2), value3 != null && value !== value3 && value2 > 0)) {
      if (value instanceof NQ || value3 instanceof NQ) {
        this.optimize();
        return;
      }
      let value4 = value3.children.head instanceof OQ ? null : value3.children.head;
      value.moveChildren(value3, value4);
      value.remove();
    }
    this.optimize();
  }
  enable() {
    let value = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : true;
    this.domNode.setAttribute(`contenteditable`, value ? `true` : `false`);
  }
  formatAt(arg1, arg2, arg3, arg4) {
    super.formatAt(arg1, arg2, arg3, arg4);
    this.optimize();
  }
  insertAt(arg1, arg2, arg3) {
    if (arg1 >= this.length()) {
      if (arg3 == null || this.scroll.query(arg2, dQ.BLOCK) == null) {
        let result = this.scroll.create(this.statics.defaultChild.blotName);
        this.appendChild(result);
        arg3 == null &&
        arg2.endsWith(`
`)
          ? result.insertAt(0, arg2.slice(0, -1), arg3)
          : result.insertAt(0, arg2, arg3);
      } else {
        let result = this.scroll.create(arg2, arg3);
        this.appendChild(result);
      }
    } else super.insertAt(arg1, arg2, arg3);
    this.optimize();
  }
  insertBefore(arg1, arg2) {
    if (arg1.statics.scope === dQ.INLINE_BLOT) {
      let result = this.scroll.create(this.statics.defaultChild.blotName);
      result.appendChild(arg1);
      super.insertBefore(result, arg2);
    } else super.insertBefore(arg1, arg2);
  }
  insertContents(arg1, arg2) {
    let result = this.deltaToRenderBlocks(
        arg2.concat(
          new DQ.default().insert(`
`),
        ),
      ),
      result2 = result.pop();
    if (result2 == null) return;
    this.batchStart();
    let result3 = result.shift();
    if (result3) {
      let value3 =
          result3.type === `block` &&
          (result3.delta.length() === 0 || (!this.descendant(NQ, arg1)[0] && arg1 < this.length())),
        value4 =
          result3.type === `block`
            ? result3.delta
            : new DQ.default().insert({
                [result3.key]: result3.value,
              });
      wyr(this, arg1, value4);
      let value5 = +(result3.type === `block`),
        value6 = arg1 + value4.length() + value5;
      value3 &&
        this.insertAt(
          value6 - 1,
          `
`,
        );
      let result4 = PQ(this.line(arg1)[0]),
        value7 = DQ.AttributeMap.diff(result4, result3.attributes) || {};
      Object.keys(value7).forEach((item) => {
        this.formatAt(value6 - 1, 1, item, value7[item]);
      });
      arg1 = value6;
    }
    let [value, value2] = this.children.find(arg1);
    if (
      (result.length &&
        (value && ((value = value.split(value2)), (value2 = 0)),
        result.forEach((item) => {
          if (item.type === `block`)
            wyr(this.createBlock(item.attributes, value || void 0), 0, item.delta);
          else {
            let result4 = this.create(item.key, item.value);
            this.insertBefore(result4, value || void 0);
            Object.keys(item.attributes).forEach((item2) => {
              result4.format(item2, item.attributes[item2]);
            });
          }
        })),
      result2.type === `block` && result2.delta.length())
    ) {
      let value3 = value ? value.offset(value.scroll) + value2 : this.length();
      wyr(this, value3, result2.delta);
    }
    this.batchEnd();
    this.optimize();
  }
  isEnabled() {
    return this.domNode.getAttribute(`contenteditable`) === `true`;
  }
  leaf(arg1) {
    let result = this.path(arg1).pop();
    if (!result) return [null, -1];
    let [value, value2] = result;
    return value instanceof vQ ? [value, value2] : [null, -1];
  }
  line(arg1) {
    return arg1 === this.length() ? this.line(arg1 - 1) : this.descendant(xyr, arg1);
  }
  lines() {
    let value = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : 0,
      value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : Number.MAX_VALUE,
      handleAction = (arg1, arg2, arg3) => {
        let items = [],
          value3 = arg3;
        arg1.children.forEachAt(arg2, arg3, (arg12, arg22, arg32) => {
          xyr(arg12)
            ? items.push(arg12)
            : arg12 instanceof CQ && (items = items.concat(handleAction(arg12, arg22, value3)));
          value3 -= arg32;
        });
        return items;
      };
    return handleAction(this, value, value2);
  }
  optimize() {
    let value = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : [],
      value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {};
    this.batch ||
      (super.optimize(value, value2),
      value.length > 0 && this.emitter.emit(LQ.events.SCROLL_OPTIMIZE, value, value2));
  }
  path(arg1) {
    return super.path(arg1).slice(1);
  }
  remove() {}
  update(arg1) {
    if (this.batch) {
      Array.isArray(arg1) && (this.batch = this.batch.concat(arg1));
      return;
    }
    let USER = LQ.sources.USER;
    typeof arg1 == `string` && (USER = arg1);
    Array.isArray(arg1) || (arg1 = this.observer.takeRecords());
    arg1 = arg1.filter((item) => {
      let { target } = item,
        result = this.find(target, true);
      return result && !Syr(result);
    });
    arg1.length > 0 && this.emitter.emit(LQ.events.SCROLL_BEFORE_UPDATE, USER, arg1);
    super.update(arg1.concat([]));
    arg1.length > 0 && this.emitter.emit(LQ.events.SCROLL_UPDATE, USER, arg1);
  }
  updateEmbedAt(arg1, arg2, arg3) {
    let [value] = this.descendant((arg12) => arg12 instanceof NQ, arg1);
    value && value.statics.blotName === arg2 && Syr(value) && value.updateContent(arg3);
  }
  handleDragStart(arg1) {
    arg1.preventDefault();
  }
  deltaToRenderBlocks(arg1) {
    let items = [],
      value = new DQ.default();
    arg1.forEach((item) => {
      let insert = item?.insert;
      if (insert) {
        if (typeof insert == `string`) {
          let result = insert.split(`
`);
          result.slice(0, -1).forEach((item2) => {
            value.insert(item2, item.attributes);
            items.push({
              type: `block`,
              delta: value,
              attributes: item.attributes ?? {},
            });
            value = new DQ.default();
          });
          let value2 = result[result.length - 1];
          value2 && value.insert(value2, item.attributes);
        } else {
          let value2 = Object.keys(insert)[0];
          if (!value2) return;
          this.query(value2, dQ.INLINE)
            ? value.push(item)
            : (value.length() &&
                items.push({
                  type: `block`,
                  delta: value,
                  attributes: {},
                }),
              (value = new DQ.default()),
              items.push({
                type: `blockEmbed`,
                key: value2,
                value: insert[value2],
                attributes: item.attributes ?? {},
              }));
        }
      }
    });
    value.length() &&
      items.push({
        type: `block`,
        delta: value,
        attributes: {},
      });
    return items;
  }
  createBlock(arg1, arg2) {
    let value,
      options = {};
    Object.entries(arg1).forEach((item) => {
      let [value2, value3] = item;
      this.query(value2, dQ.BLOCK & dQ.BLOT) == null ? (options[value2] = value3) : (value = value2);
    });
    let result = this.create(value || this.statics.defaultChild.blotName, value ? arg1[value] : void 0);
    this.insertBefore(result, arg2 || void 0);
    let result2 = result.length();
    Object.entries(options).forEach((item) => {
      let [value2, value3] = item;
      result.formatAt(0, result2, value2, value3);
    });
    return result;
  }
};
function wyr(arg1, arg2, arg3) {
  arg3.reduce((total, item) => {
    let result = DQ.Op.length(item),
      value = item.attributes || {};
    if (item.insert != null) {
      if (typeof item.insert == `string`) {
        let insert = item.insert;
        arg1.insertAt(total, insert);
        let [value2] = arg1.descendant(vQ, total),
          result2 = PQ(value2);
        value = DQ.AttributeMap.diff(result2, value) || {};
      } else if (typeof item.insert == `object`) {
        let value2 = Object.keys(item.insert)[0];
        if (value2 == null) return total;
        if (
          (arg1.insertAt(total, value2, item.insert[value2]),
          arg1.scroll.query(value2, dQ.INLINE) != null)
        ) {
          let [value3] = arg1.descendant(vQ, total),
            result2 = PQ(value3);
          value = DQ.AttributeMap.diff(result2, value) || {};
        }
      }
    }
    Object.keys(value).forEach((item2) => {
      arg1.formatAt(total, result, item2, value[item2]);
    });
    return total + result;
  }, arg2);
}

var Tyr = {
  scope: dQ.BLOCK,
  whitelist: [`right`, `center`, `justify`],
};
var Eyr = new fQ(`align`, `align`, Tyr);
var Dyr = new hQ(`align`, `ql-align`, Tyr);
var Oyr = new gQ(`align`, `text-align`, Tyr);
var kyr = class extends gQ {
  value(arg1) {
    let result = super.value(arg1);
    return result.startsWith(`rgb(`)
      ? ((result = result.replace(/^[^\d]+/, ``).replace(/[^\d]+$/, ``)),
        `#${result
          .split(`,`)
          .map((item) => `00${parseInt(item, 10).toString(16)}`.slice(-2))
          .join(``)}`)
      : result;
  }
};
var Ayr = new hQ(`color`, `ql-color`, {
  scope: dQ.INLINE,
});
var jyr = new kyr(`color`, `color`, {
  scope: dQ.INLINE,
});
var Myr = new hQ(`background`, `ql-bg`, {
  scope: dQ.INLINE,
});
var Nyr = new kyr(`background`, `background-color`, {
  scope: dQ.INLINE,
});
var ZQ = class extends XQ {
  static create(arg1) {
    let result = super.create(arg1);
    result.setAttribute(`spellcheck`, `false`);
    return result;
  }
  code(arg1, arg2) {
    return this.children
      .map((item) => (item.length() <= 1 ? `` : item.domNode.innerText))
      .join(
        `
`,
      )
      .slice(arg1, arg1 + arg2);
  }
  html(arg1, arg2) {
    return `<pre>\n${AQ(this.code(arg1, arg2))}\n</pre>`;
  }
};
var QQ = class extends MQ {
  static TAB = `  `;
  static register() {
    qQ.register(ZQ);
  }
};
var Pyr = class extends jQ {};
((Pyr.blotName = `code`),
  (Pyr.tagName = `CODE`),
  (QQ.blotName = `code-block`),
  (QQ.className = `ql-code-block`),
  (QQ.tagName = `DIV`),
  (ZQ.blotName = `code-block-container`),
  (ZQ.className = `ql-code-block-container`),
  (ZQ.tagName = `DIV`),
  (ZQ.allowedChildren = [QQ]),
  (QQ.allowedChildren = [kQ, OQ, FQ]),
  (QQ.requiredContainer = ZQ));
var Fyr = {
  scope: dQ.BLOCK,
  whitelist: [`rtl`],
};
var Iyr = new fQ(`direction`, `dir`, Fyr);
var Lyr = new hQ(`direction`, `ql-direction`, Fyr);
var Ryr = new gQ(`direction`, `direction`, Fyr);
var zyr = {
  scope: dQ.INLINE,
  whitelist: [`serif`, `monospace`],
};
var Byr = new hQ(`font`, `ql-font`, zyr);
var Vyr = new (class extends gQ {
  value(arg1) {
    return super.value(arg1).replace(/["']/g, ``);
  }
})(`font`, `font-family`, zyr);
var Hyr = new hQ(`size`, `ql-size`, {
  scope: dQ.INLINE,
  whitelist: [`small`, `large`, `huge`],
});
var Uyr = new gQ(`size`, `font-size`, {
  scope: dQ.INLINE,
  whitelist: [`10px`, `18px`, `32px`],
});
var Wyr = IQ(`quill:keyboard`);
var Gyr = /Mac/i.test(navigator.platform) ? `metaKey` : `ctrlKey`;
var Kyr = class value extends VQ {
  static match(arg1, arg2) {
    return [`altKey`, `ctrlKey`, `metaKey`, `shiftKey`].some(
      (item) => !!arg2[item] !== arg1[item] && arg2[item] !== null,
    )
      ? false
      : arg2.key === arg1.key || arg2.key === arg1.which;
  }
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.bindings = {};
    Object.keys(this.options.bindings).forEach((item) => {
      this.options.bindings[item] && this.addBinding(this.options.bindings[item]);
    });
    this.addBinding(
      {
        key: `Enter`,
        shiftKey: null,
      },
      this.handleEnter,
    );
    this.addBinding(
      {
        key: `Enter`,
        metaKey: null,
        ctrlKey: null,
        altKey: null,
      },
      () => {},
    );
    /Firefox/i.test(navigator.userAgent)
      ? (this.addBinding(
          {
            key: `Backspace`,
          },
          {
            collapsed: true,
          },
          this.handleBackspace,
        ),
        this.addBinding(
          {
            key: `Delete`,
          },
          {
            collapsed: true,
          },
          this.handleDelete,
        ))
      : (this.addBinding(
          {
            key: `Backspace`,
          },
          {
            collapsed: true,
            prefix: /^.?$/,
          },
          this.handleBackspace,
        ),
        this.addBinding(
          {
            key: `Delete`,
          },
          {
            collapsed: true,
            suffix: /^.?$/,
          },
          this.handleDelete,
        ));
    this.addBinding(
      {
        key: `Backspace`,
      },
      {
        collapsed: false,
      },
      this.handleDeleteRange,
    );
    this.addBinding(
      {
        key: `Delete`,
      },
      {
        collapsed: false,
      },
      this.handleDeleteRange,
    );
    this.addBinding(
      {
        key: `Backspace`,
        altKey: null,
        ctrlKey: null,
        metaKey: null,
        shiftKey: null,
      },
      {
        collapsed: true,
        offset: 0,
      },
      this.handleBackspace,
    );
    this.listen();
  }
  addBinding(arg1) {
    let value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {},
      value3 = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : {},
      result = Xyr(arg1);
    result == null
      ? Wyr.warn(`Attempted to add invalid keyboard binding`, result)
      : (typeof value2 == `function` &&
          (value2 = {
            handler: value2,
          }),
        typeof value3 == `function` &&
          (value3 = {
            handler: value3,
          }),
        (Array.isArray(result.key) ? result.key : [result.key]).forEach((item) => {
          let options = {
            ...result,
            key: item,
            ...value2,
            ...value3,
          };
          this.bindings[options.key] = this.bindings[options.key] || [];
          this.bindings[options.key].push(options);
        }));
  }
  listen() {
    this.quill.root.addEventListener(`keydown`, (arg1) => {
      if (
        arg1.defaultPrevented ||
        arg1.isComposing ||
        (arg1.keyCode === 229 && (arg1.key === `Enter` || arg1.key === `Backspace`))
      )
        return;
      let result = (this.bindings[arg1.key] || [])
        .concat(this.bindings[arg1.which] || [])
        .filter((item) => value.match(arg1, item));
      if (result.length === 0) return;
      let result2 = qQ.find(arg1.target, true);
      if (result2 && result2.scroll !== this.quill.scroll) return;
      let selection = this.quill.getSelection();
      if (selection == null || !this.quill.hasFocus()) return;
      let [value2, value3] = this.quill.getLine(selection.index),
        [value4, value5] = this.quill.getLeaf(selection.index),
        [value6, value7] =
          selection.length === 0
            ? [value4, value5]
            : this.quill.getLeaf(selection.index + selection.length),
        value8 = value4 instanceof EQ ? value4.value().slice(0, value5) : ``,
        value9 = value6 instanceof EQ ? value6.value().slice(value7) : ``,
        options = {
          collapsed: selection.length === 0,
          empty: selection.length === 0 && value2.length() <= 1,
          format: this.quill.getFormat(selection),
          line: value2,
          offset: value3,
          prefix: value8,
          suffix: value9,
          event: arg1,
        };
      result.some((item) => {
        if (
          (item.collapsed != null && item.collapsed !== options.collapsed) ||
          (item.empty != null && item.empty !== options.empty) ||
          (item.offset != null && item.offset !== options.offset)
        )
          return false;
        if (Array.isArray(item.format)) {
          if (item.format.every((item2) => options.format[item2] == null)) return false;
        } else if (
          typeof item.format == `object` &&
          !Object.keys(item.format).every((item2) =>
            item.format[item2] === true
              ? options.format[item2] != null
              : item.format[item2] === false
                ? options.format[item2] == null
                : yvr(item.format[item2], options.format[item2]),
          )
        )
          return false;
        return (item.prefix != null && !item.prefix.test(options.prefix)) ||
          (item.suffix != null && !item.suffix.test(options.suffix))
          ? false
          : item.handler.call(this, selection, options, item) !== true;
      }) && arg1.preventDefault();
    });
  }
  handleBackspace(arg1, arg2) {
    let value2 = /[\uD800-\uDBFF][\uDC00-\uDFFF]$/.test(arg2.prefix) ? 2 : 1;
    if (arg1.index === 0 || this.quill.getLength() <= 1) return;
    let options = {},
      [value3] = this.quill.getLine(arg1.index),
      result = new DQ.default().retain(arg1.index - value2).delete(value2);
    if (arg2.offset === 0) {
      let [value4] = this.quill.getLine(arg1.index - 1);
      if (value4 && !(value4.statics.blotName === `block` && value4.length() <= 1)) {
        let result2 = value3.formats(),
          format = this.quill.getFormat(arg1.index - 1, 1);
        if (((options = DQ.AttributeMap.diff(result2, format) || {}), Object.keys(options).length > 0)) {
          let result3 = new DQ.default().retain(arg1.index + value3.length() - 2).retain(1, options);
          result = result.compose(result3);
        }
      }
    }
    this.quill.updateContents(result, qQ.sources.USER);
    this.quill.focus();
  }
  handleDelete(arg1, arg2) {
    let value2 = /^[\uD800-\uDBFF][\uDC00-\uDFFF]/.test(arg2.suffix) ? 2 : 1;
    if (arg1.index >= this.quill.getLength() - value2) return;
    let options = {},
      [value3] = this.quill.getLine(arg1.index),
      result = new DQ.default().retain(arg1.index).delete(value2);
    if (arg2.offset >= value3.length() - 1) {
      let [value4] = this.quill.getLine(arg1.index + 1);
      if (value4) {
        let result2 = value3.formats(),
          format = this.quill.getFormat(arg1.index, 1);
        options = DQ.AttributeMap.diff(result2, format) || {};
        Object.keys(options).length > 0 &&
          (result = result.retain(value4.length() - 1).retain(1, options));
      }
    }
    this.quill.updateContents(result, qQ.sources.USER);
    this.quill.focus();
  }
  handleDeleteRange(arg1) {
    Zyr({
      range: arg1,
      quill: this.quill,
    });
    this.quill.focus();
  }
  handleEnter(arg1, arg2) {
    let result = Object.keys(arg2.format).reduce(
        (total, item) => (
          this.quill.scroll.query(item, dQ.BLOCK) &&
            !Array.isArray(arg2.format[item]) &&
            (total[item] = arg2.format[item]),
          total
        ),
        {},
      ),
      result2 = new DQ.default()
        .retain(arg1.index)
        .delete(arg1.length)
        .insert(
          `
`,
          result,
        );
    this.quill.updateContents(result2, qQ.sources.USER);
    this.quill.setSelection(arg1.index + 1, qQ.sources.SILENT);
    this.quill.focus();
  }
};
Kyr.DEFAULTS = {
  bindings: {
    bold: Jyr(`bold`),
    italic: Jyr(`italic`),
    underline: Jyr(`underline`),
    indent: {
      key: `Tab`,
      format: [`blockquote`, `indent`, `list`],
      handler(arg1, arg2) {
        return arg2.collapsed && arg2.offset !== 0
          ? true
          : (this.quill.format(`indent`, `+1`, qQ.sources.USER), false);
      },
    },
    outdent: {
      key: `Tab`,
      shiftKey: true,
      format: [`blockquote`, `indent`, `list`],
      handler(arg1, arg2) {
        return arg2.collapsed && arg2.offset !== 0
          ? true
          : (this.quill.format(`indent`, `-1`, qQ.sources.USER), false);
      },
    },
    "outdent backspace": {
      key: `Backspace`,
      collapsed: true,
      shiftKey: null,
      metaKey: null,
      ctrlKey: null,
      altKey: null,
      format: [`indent`, `list`],
      offset: 0,
      handler(arg1, arg2) {
        arg2.format.indent == null
          ? arg2.format.list != null && this.quill.format(`list`, false, qQ.sources.USER)
          : this.quill.format(`indent`, `-1`, qQ.sources.USER);
      },
    },
    "indent code-block": qyr(true),
    "outdent code-block": qyr(false),
    "remove tab": {
      key: `Tab`,
      shiftKey: true,
      collapsed: true,
      prefix: /\t$/,
      handler(arg1) {
        this.quill.deleteText(arg1.index - 1, 1, qQ.sources.USER);
      },
    },
    tab: {
      key: `Tab`,
      handler(arg1, arg2) {
        if (arg2.format.table) return true;
        this.quill.history.cutoff();
        let result = new DQ.default().retain(arg1.index).delete(arg1.length).insert(`	`);
        this.quill.updateContents(result, qQ.sources.USER);
        this.quill.history.cutoff();
        this.quill.setSelection(arg1.index + 1, qQ.sources.SILENT);
        return false;
      },
    },
    "blockquote empty enter": {
      key: `Enter`,
      collapsed: true,
      format: [`blockquote`],
      empty: true,
      handler() {
        this.quill.format(`blockquote`, false, qQ.sources.USER);
      },
    },
    "list empty enter": {
      key: `Enter`,
      collapsed: true,
      format: [`list`],
      empty: true,
      handler(arg1, arg2) {
        let options = {
          list: false,
        };
        arg2.format.indent && (options.indent = false);
        this.quill.formatLine(arg1.index, arg1.length, options, qQ.sources.USER);
      },
    },
    "checklist enter": {
      key: `Enter`,
      collapsed: true,
      format: {
        list: `checked`,
      },
      handler(arg1) {
        let [value, value2] = this.quill.getLine(arg1.index),
          options = {
            ...value.formats(),
            list: `checked`,
          },
          result = new DQ.default()
            .retain(arg1.index)
            .insert(
              `
`,
              options,
            )
            .retain(value.length() - value2 - 1)
            .retain(1, {
              list: `unchecked`,
            });
        this.quill.updateContents(result, qQ.sources.USER);
        this.quill.setSelection(arg1.index + 1, qQ.sources.SILENT);
        this.quill.scrollSelectionIntoView();
      },
    },
    "header enter": {
      key: `Enter`,
      collapsed: true,
      format: [`header`],
      suffix: /^$/,
      handler(arg1, arg2) {
        let [value, value2] = this.quill.getLine(arg1.index),
          result = new DQ.default()
            .retain(arg1.index)
            .insert(
              `
`,
              arg2.format,
            )
            .retain(value.length() - value2 - 1)
            .retain(1, {
              header: null,
            });
        this.quill.updateContents(result, qQ.sources.USER);
        this.quill.setSelection(arg1.index + 1, qQ.sources.SILENT);
        this.quill.scrollSelectionIntoView();
      },
    },
    "table backspace": {
      key: `Backspace`,
      format: [`table`],
      collapsed: true,
      offset: 0,
      handler() {},
    },
    "table delete": {
      key: `Delete`,
      format: [`table`],
      collapsed: true,
      suffix: /^$/,
      handler() {},
    },
    "table enter": {
      key: `Enter`,
      shiftKey: null,
      format: [`table`],
      handler(arg1) {
        let module2 = this.quill.getModule(`table`);
        if (module2) {
          let [value, value2, value3, value4] = module2.getTable(arg1),
            result = Qyr(value, value2, value3, value4);
          if (result == null) return;
          let result2 = value.offset();
          if (result < 0) {
            let result3 = new DQ.default().retain(result2).insert(`
`);
            this.quill.updateContents(result3, qQ.sources.USER);
            this.quill.setSelection(arg1.index + 1, arg1.length, qQ.sources.SILENT);
          } else if (result > 0) {
            result2 += value.length();
            let result3 = new DQ.default().retain(result2).insert(`
`);
            this.quill.updateContents(result3, qQ.sources.USER);
            this.quill.setSelection(result2, qQ.sources.USER);
          }
        }
      },
    },
    "table tab": {
      key: `Tab`,
      shiftKey: null,
      format: [`table`],
      handler(arg1, arg2) {
        let { event, line } = arg2,
          result = line.offset(this.quill.scroll);
        event.shiftKey
          ? this.quill.setSelection(result - 1, qQ.sources.USER)
          : this.quill.setSelection(result + line.length(), qQ.sources.USER);
      },
    },
    "list autofill": {
      key: ` `,
      shiftKey: null,
      collapsed: true,
      format: {
        "code-block": false,
        blockquote: false,
        table: false,
      },
      prefix: /^\s*?(\d+\.|-|\*|\[ ?\]|\[x\])$/,
      handler(arg1, arg2) {
        if (this.quill.scroll.query(`list`) == null) return true;
        let { length: value } = arg2.prefix,
          [value2, value3] = this.quill.getLine(arg1.index);
        if (value3 > value) return true;
        let value4;
        switch (arg2.prefix.trim()) {
          case `[]`:
          case `[ ]`:
            value4 = `unchecked`;
            break;
          case `[x]`:
            value4 = `checked`;
            break;
          case `-`:
          case `*`:
            value4 = `bullet`;
            break;
          default:
            value4 = `ordered`;
        }
        this.quill.insertText(arg1.index, ` `, qQ.sources.USER);
        this.quill.history.cutoff();
        let result = new DQ.default()
          .retain(arg1.index - value3)
          .delete(value + 1)
          .retain(value2.length() - 2 - value3)
          .retain(1, {
            list: value4,
          });
        this.quill.updateContents(result, qQ.sources.USER);
        this.quill.history.cutoff();
        this.quill.setSelection(arg1.index - value, qQ.sources.SILENT);
        return false;
      },
    },
    "code exit": {
      key: `Enter`,
      collapsed: true,
      format: [`code-block`],
      prefix: /^$/,
      suffix: /^\s*$/,
      handler(arg1) {
        let [value, value2] = this.quill.getLine(arg1.index),
          number = 2,
          value3 = value;
        for (; value3 != null && value3.length() <= 1 && value3.formats()[`code-block`]; )
          if (((value3 = value3.prev), --number, number <= 0)) {
            let result = new DQ.default()
              .retain(arg1.index + value.length() - value2 - 2)
              .retain(1, {
                "code-block": null,
              })
              .delete(1);
            this.quill.updateContents(result, qQ.sources.USER);
            this.quill.setSelection(arg1.index - 1, qQ.sources.SILENT);
            return false;
          }
        return true;
      },
    },
    "embed left": $Q(`ArrowLeft`, false),
    "embed left shift": $Q(`ArrowLeft`, true),
    "embed right": $Q(`ArrowRight`, false),
    "embed right shift": $Q(`ArrowRight`, true),
    "table down": Yyr(false),
    "table up": Yyr(true),
  },
};
function qyr(arg1) {
  return {
    key: `Tab`,
    shiftKey: !arg1,
    format: {
      "code-block": true,
    },
    handler(arg12, arg2) {
      let { event } = arg2,
        { TAB } = this.quill.scroll.query(`code-block`);
      if (arg12.length === 0 && !event.shiftKey) {
        this.quill.insertText(arg12.index, TAB, qQ.sources.USER);
        this.quill.setSelection(arg12.index + TAB.length, qQ.sources.SILENT);
        return;
      }
      let value = arg12.length === 0 ? this.quill.getLines(arg12.index, 1) : this.quill.getLines(arg12),
        { index, length: value2 } = arg12;
      value.forEach((item, index2) => {
        arg1
          ? (item.insertAt(0, TAB), index2 === 0 ? (index += TAB.length) : (value2 += TAB.length))
          : item.domNode.textContent.startsWith(TAB) &&
            (item.deleteAt(0, TAB.length),
            index2 === 0 ? (index -= TAB.length) : (value2 -= TAB.length));
      });
      this.quill.update(qQ.sources.USER);
      this.quill.setSelection(index, value2, qQ.sources.SILENT);
    },
  };
}

function $Q(arg1, arg2) {
  return {
    key: arg1,
    shiftKey: arg2,
    altKey: null,
    [arg1 === `ArrowLeft` ? `prefix` : `suffix`]: /^$/,
    handler(arg12) {
      let { index } = arg12;
      arg1 === `ArrowRight` && (index += arg12.length + 1);
      let [value] = this.quill.getLeaf(index);
      return value instanceof wQ
        ? (arg1 === `ArrowLeft`
            ? arg2
              ? this.quill.setSelection(arg12.index - 1, arg12.length + 1, qQ.sources.USER)
              : this.quill.setSelection(arg12.index - 1, qQ.sources.USER)
            : arg2
              ? this.quill.setSelection(arg12.index, arg12.length + 1, qQ.sources.USER)
              : this.quill.setSelection(arg12.index + arg12.length + 1, qQ.sources.USER),
          false)
        : true;
    },
  };
}

function Jyr(arg1) {
  return {
    key: arg1[0],
    shortKey: true,
    handler(arg12, arg2) {
      this.quill.format(arg1, !arg2.format[arg1], qQ.sources.USER);
    },
  };
}

function Yyr(arg1) {
  return {
    key: arg1 ? `ArrowUp` : `ArrowDown`,
    collapsed: true,
    format: [`table`],
    handler(arg12, arg2) {
      let value = arg1 ? `prev` : `next`,
        line = arg2.line,
        value2 = line.parent[value];
      if (value2 != null) {
        if (value2.statics.blotName === `table-row`) {
          let head = value2.children.head,
            value3 = line;
          for (; value3.prev != null; ) ((value3 = value3.prev), (head = head.next));
          let value4 = head.offset(this.quill.scroll) + Math.min(arg2.offset, head.length() - 1);
          this.quill.setSelection(value4, 0, qQ.sources.USER);
        }
      } else {
        let value3 = line.table()[value];
        value3 != null &&
          (arg1
            ? this.quill.setSelection(
                value3.offset(this.quill.scroll) + value3.length() - 1,
                0,
                qQ.sources.USER,
              )
            : this.quill.setSelection(value3.offset(this.quill.scroll), 0, qQ.sources.USER));
      }
      return false;
    },
  };
}

function Xyr(arg1) {
  if (typeof arg1 == `string` || typeof arg1 == `number`)
    arg1 = {
      key: arg1,
    };
  else if (typeof arg1 == `object`) arg1 = sQ(arg1);
  else return null;
  arg1.shortKey && ((arg1[Gyr] = arg1.shortKey), delete arg1.shortKey);
  return arg1;
}

function Zyr(arg1) {
  let { quill, range } = arg1,
    lines = quill.getLines(range),
    options = {};
  if (lines.length > 1) {
    let result = lines[0].formats(),
      result2 = lines[lines.length - 1].formats();
    options = DQ.AttributeMap.diff(result2, result) || {};
  }
  quill.deleteText(range, qQ.sources.USER);
  Object.keys(options).length > 0 && quill.formatLine(range.index, 1, options, qQ.sources.USER);
  quill.setSelection(range.index, qQ.sources.SILENT);
}

function Qyr(arg1, arg2, arg3, arg4) {
  return arg2.prev == null && arg2.next == null
    ? arg3.prev == null && arg3.next == null
      ? arg4 === 0
        ? -1
        : 1
      : arg3.prev == null
        ? -1
        : 1
    : arg2.prev == null
      ? -1
      : arg2.next == null
        ? 1
        : null;
}

var $yr = /font-weight:\s*normal/;
var e2r = [`P`, `OL`, `UL`];
var t2r = (arg1) => arg1 && e2r.includes(arg1.tagName);
var n2r = (arg1) => {
  Array.from(arg1.querySelectorAll(`br`))
    .filter((item) => t2r(item.previousElementSibling) && t2r(item.nextElementSibling))
    .forEach((item) => {
      item.parentNode?.removeChild(item);
    });
};
var r2r = (arg1) => {
  Array.from(arg1.querySelectorAll(`b[style*="font-weight"]`))
    .filter((item) => item.getAttribute(`style`)?.match($yr))
    .forEach((item) => {
      let result = arg1.createDocumentFragment();
      result.append(...item.childNodes);
      item.parentNode?.replaceChild(result, item);
    });
};
function i2r(arg1) {
  arg1.querySelector(`[id^="docs-internal-guid-"]`) && (r2r(arg1), n2r(arg1));
}

var a2r = /\bmso-list:[^;]*ignore/i;
var o2r = /\bmso-list:[^;]*\bl(\d+)/i;
var s2r = /\bmso-list:[^;]*\blevel(\d+)/i;
var c2r = (arg1, arg2) => {
  let attribute = arg1.getAttribute(`style`),
    value = attribute?.match(o2r);
  if (!value) return null;
  let result = Number(value[1]),
    value2 = attribute?.match(s2r),
    value3 = value2 ? Number(value2[1]) : 1,
    result2 = RegExp(
      `@list l${result}:level${value3}\\s*\\{[^\\}]*mso-level-number-format:\\s*([\\w-]+)`,
      `i`,
    ),
    result3 = arg2.match(result2);
  return {
    id: result,
    indent: value3,
    type: result3 && result3[1] === `bullet` ? `bullet` : `ordered`,
    element: arg1,
  };
};
var l2r = (arg1) => {
  let result = Array.from(arg1.querySelectorAll(`[style*=mso-list]`)),
    items = [],
    items2 = [];
  result.forEach((item) => {
    (item.getAttribute(`style`) || ``).match(a2r) ? items.push(item) : items2.push(item);
  });
  items.forEach((item) => item.parentNode?.removeChild(item));
  let innerHTML = arg1.documentElement.innerHTML,
    result2 = items2.map((item) => c2r(item, innerHTML)).filter((item) => item);
  for (; result2.length; ) {
    let items3 = [],
      result3 = result2.shift();
    for (; result3; )
      (items3.push(result3),
        (result3 =
          result2.length &&
          result2[0]?.element === result3.element.nextElementSibling &&
          result2[0].id === result3.id
            ? result2.shift()
            : null));
    let result4 = document.createElement(`ul`);
    items3.forEach((item) => {
      let result5 = document.createElement(`li`);
      result5.setAttribute(`data-list`, item.type);
      item.indent > 1 && result5.setAttribute(`class`, `ql-indent-${item.indent - 1}`);
      result5.innerHTML = item.element.innerHTML;
      result4.appendChild(result5);
    });
    let element = items3[0]?.element,
      { parentNode } = element ?? {};
    element && parentNode?.replaceChild(result4, element);
    items3.slice(1).forEach((item) => {
      let { element: element2 } = item;
      parentNode?.removeChild(element2);
    });
  }
};
function u2r(arg1) {
  arg1.documentElement.getAttribute(`xmlns:w`) === `urn:schemas-microsoft-com:office:word` && l2r(arg1);
}

var d2r = [u2r, i2r];
var f2r = (arg1) => {
  arg1.documentElement &&
    d2r.forEach((item) => {
      item(arg1);
    });
};
var p2r = IQ(`quill:clipboard`);
var m2r = [
  [Node.TEXT_NODE, M2r],
  [Node.TEXT_NODE, k2r],
  [`br`, w2r],
  [Node.ELEMENT_NODE, k2r],
  [Node.ELEMENT_NODE, C2r],
  [Node.ELEMENT_NODE, S2r],
  [Node.ELEMENT_NODE, A2r],
  [`li`, D2r],
  [`ol, ul`, O2r],
  [`pre`, T2r],
  [`tr`, j2r],
  [`b`, x2r(`bold`)],
  [`i`, x2r(`italic`)],
  [`strike`, x2r(`strike`)],
  [`style`, E2r],
];
var h2r = [Eyr, Iyr].reduce((total, item) => ((total[item.keyName] = item), total), {});
var g2r = [Oyr, Nyr, jyr, Ryr, Vyr, Uyr].reduce(
  (total, item) => ((total[item.keyName] = item), total),
  {},
);
var _2r = class extends VQ {
  static DEFAULTS = {
    matchers: [],
  };
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.quill.root.addEventListener(`copy`, (arg12) => this.onCaptureCopy(arg12, false));
    this.quill.root.addEventListener(`cut`, (arg12) => this.onCaptureCopy(arg12, true));
    this.quill.root.addEventListener(`paste`, this.onCapturePaste.bind(this));
    this.matchers = [];
    m2r.concat(this.options.matchers ?? []).forEach((item) => {
      let [value, value2] = item;
      this.addMatcher(value, value2);
    });
  }
  addMatcher(arg1, arg2) {
    this.matchers.push([arg1, arg2]);
  }
  convert(arg1) {
    let { html, text } = arg1,
      value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : {};
    if (value[QQ.blotName])
      return new DQ.default().insert(text || ``, {
        [QQ.blotName]: value[QQ.blotName],
      });
    if (!html) return new DQ.default().insert(text || ``, value);
    let result = this.convertHTML(html);
    return t$(
      result,
      `
`,
    ) &&
      (result.ops[result.ops.length - 1].attributes == null || value.table)
      ? result.compose(new DQ.default().retain(result.length() - 1).delete(1))
      : result;
  }
  normalizeHTML(arg1) {
    f2r(arg1);
  }
  convertHTML(arg1) {
    let result = new DOMParser().parseFromString(arg1, `text/html`);
    this.normalizeHTML(result);
    let body = result.body,
      value = new WeakMap(),
      [value2, value3] = this.prepareMatching(body, value);
    return b2r(this.quill.scroll, body, value2, value3, value);
  }
  dangerouslyPasteHTML(arg1, arg2) {
    let value = arguments.length > 2 && arguments[2] !== void 0 ? arguments[2] : qQ.sources.API;
    if (typeof arg1 == `string`) {
      let result = this.convert({
        html: arg1,
        text: ``,
      });
      this.quill.setContents(result, arg2);
      this.quill.setSelection(0, qQ.sources.SILENT);
    } else {
      let result = this.convert({
        html: arg2,
        text: ``,
      });
      this.quill.updateContents(new DQ.default().retain(arg1).concat(result), value);
      this.quill.setSelection(arg1 + result.length(), qQ.sources.SILENT);
    }
  }
  onCaptureCopy(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 && arguments[1];
    if (arg1.defaultPrevented) return;
    arg1.preventDefault();
    let [value2] = this.quill.selection.getRange();
    if (value2 == null) return;
    let { html, text } = this.onCopy(value2, value);
    arg1.clipboardData?.setData(`text/plain`, text);
    arg1.clipboardData?.setData(`text/html`, html);
    value &&
      Zyr({
        range: value2,
        quill: this.quill,
      });
  }
  normalizeURIList(arg1) {
    return arg1.split(/\r?\n/).filter((item) => item[0] !== `#`).join(`
`);
  }
  onCapturePaste(arg1) {
    if (arg1.defaultPrevented || !this.quill.isEnabled()) return;
    arg1.preventDefault();
    let selection = this.quill.getSelection(true);
    if (selection == null) return;
    let value = arg1.clipboardData?.getData(`text/html`),
      value2 = arg1.clipboardData?.getData(`text/plain`);
    if (!value && !value2) {
      let value3 = arg1.clipboardData?.getData(`text/uri-list`);
      value3 && (value2 = this.normalizeURIList(value3));
    }
    let result = Array.from(arg1.clipboardData?.files || []);
    if (!value && result.length > 0) this.quill.uploader.upload(selection, result);
    else {
      if (value && result.length > 0) {
        let result2 = new DOMParser().parseFromString(value, `text/html`);
        if (result2.body.childElementCount === 1 && result2.body.firstElementChild?.tagName === `IMG`) {
          this.quill.uploader.upload(selection, result);
          return;
        }
      }
      this.onPaste(selection, {
        html: value,
        text: value2,
      });
    }
  }
  onCopy(arg1) {
    let text = this.quill.getText(arg1);
    return {
      html: this.quill.getSemanticHTML(arg1),
      text,
    };
  }
  onPaste(arg1, arg2) {
    let { text, html } = arg2,
      format = this.quill.getFormat(arg1.index),
      result = this.convert(
        {
          text,
          html,
        },
        format,
      );
    p2r.log(`onPaste`, result, {
      text,
      html,
    });
    let result2 = new DQ.default().retain(arg1.index).delete(arg1.length).concat(result);
    this.quill.updateContents(result2, qQ.sources.USER);
    this.quill.setSelection(result2.length() - arg1.length, qQ.sources.SILENT);
    this.quill.scrollSelectionIntoView();
  }
  prepareMatching(arg1, arg2) {
    let items = [],
      items2 = [];
    this.matchers.forEach((item) => {
      let [value, value2] = item;
      switch (value) {
        case Node.TEXT_NODE:
          items2.push(value2);
          break;
        case Node.ELEMENT_NODE:
          items.push(value2);
          break;
        default:
          Array.from(arg1.querySelectorAll(value)).forEach((item2) => {
            arg2.has(item2) ? arg2.get(item2)?.push(value2) : arg2.set(item2, [value2]);
          });
      }
    });
    return [items, items2];
  }
};
function e$(arg1, arg2, arg3, arg4) {
  return arg4.query(arg2)
    ? arg1.reduce((total, item) => {
        if (!item.insert) return total;
        if (item.attributes && item.attributes[arg2]) return total.push(item);
        let value = arg3
          ? {
              [arg2]: arg3,
            }
          : {};
        return total.insert(item.insert, {
          ...value,
          ...item.attributes,
        });
      }, new DQ.default())
    : arg1;
}

function t$(arg1, arg2) {
  let text = ``;
  for (let value = arg1.ops.length - 1; value >= 0 && text.length < arg2.length; --value) {
    let value2 = arg1.ops[value];
    if (typeof value2.insert != `string`) break;
    text = value2.insert + text;
  }
  return text.slice(-1 * arg2.length) === arg2;
}

function n$(arg1, arg2) {
  if (!(arg1 instanceof Element)) return false;
  let result = arg2.query(arg1);
  return result && result.prototype instanceof wQ
    ? false
    : `address.article.blockquote.canvas.dd.div.dl.dt.fieldset.figcaption.figure.footer.form.h1.h2.h3.h4.h5.h6.header.iframe.li.main.nav.ol.output.p.pre.section.table.td.tr.ul.video`
        .split(`.`)
        .includes(arg1.tagName.toLowerCase());
}

function v2r(arg1, arg2) {
  return (
    arg1.previousElementSibling &&
    arg1.nextElementSibling &&
    !n$(arg1.previousElementSibling, arg2) &&
    !n$(arg1.nextElementSibling, arg2)
  );
}

var r$ = new WeakMap();
function y2r(arg1) {
  return (
    arg1 != null &&
    (r$.has(arg1) || (arg1.tagName === `PRE` ? r$.set(arg1, true) : r$.set(arg1, y2r(arg1.parentNode))),
    r$.get(arg1))
  );
}

function b2r(arg1, arg2, arg3, arg4, arg5) {
  return arg2.nodeType === arg2.TEXT_NODE
    ? arg4.reduce((total, item) => item(arg2, total, arg1), new DQ.default())
    : arg2.nodeType === arg2.ELEMENT_NODE
      ? Array.from(arg2.childNodes || []).reduce((total, item) => {
          let result = b2r(arg1, item, arg3, arg4, arg5);
          item.nodeType === arg2.ELEMENT_NODE &&
            ((result = arg3.reduce((total2, item2) => item2(item, total2, arg1), result)),
            (result = (arg5.get(item) || []).reduce(
              (total2, item2) => item2(item, total2, arg1),
              result,
            )));
          return total.concat(result);
        }, new DQ.default())
      : new DQ.default();
}

function x2r(arg1) {
  return (arg12, arg2, arg3) => e$(arg2, arg1, true, arg3);
}

function S2r(arg1, arg2, arg3) {
  let result = fQ.keys(arg1),
    result2 = hQ.keys(arg1),
    result3 = gQ.keys(arg1),
    options = {};
  result
    .concat(result2)
    .concat(result3)
    .forEach((item) => {
      let result4 = arg3.query(item, dQ.ATTRIBUTE);
      (result4 != null &&
        ((options[result4.attrName] = result4.value(arg1)), options[result4.attrName])) ||
        ((result4 = h2r[item]),
        result4 != null &&
          (result4.attrName === item || result4.keyName === item) &&
          (options[result4.attrName] = result4.value(arg1) || void 0),
        (result4 = g2r[item]),
        result4 != null &&
          (result4.attrName === item || result4.keyName === item) &&
          ((result4 = g2r[item]), (options[result4.attrName] = result4.value(arg1) || void 0)));
    });
  return Object.entries(options).reduce((total, item) => {
    let [value, value2] = item;
    return e$(total, value, value2, arg3);
  }, arg2);
}

function C2r(arg1, arg2, arg3) {
  let result = arg3.query(arg1);
  if (result == null) return arg2;
  if (result.prototype instanceof wQ) {
    let options = {},
      result2 = result.value(arg1);
    if (result2 != null)
      return (
        (options[result.blotName] = result2),
        new DQ.default().insert(options, result.formats(arg1, arg3))
      );
  } else if (
    (result.prototype instanceof SQ &&
      !t$(
        arg2,
        `
`,
      ) &&
      arg2.insert(`
`),
    `blotName` in result && `formats` in result && typeof result.formats == `function`)
  )
    return e$(arg2, result.blotName, result.formats(arg1, arg3), arg3);
  return arg2;
}

function w2r(arg1, arg2) {
  t$(
    arg2,
    `
`,
  ) ||
    arg2.insert(`
`);
  return arg2;
}

function T2r(arg1, arg2, arg3) {
  let result = arg3.query(`code-block`);
  return e$(
    arg2,
    `code-block`,
    result && `formats` in result && typeof result.formats == `function`
      ? result.formats(arg1, arg3)
      : true,
    arg3,
  );
}

function E2r() {
  return new DQ.default();
}

function D2r(arg1, arg2, arg3) {
  let result = arg3.query(arg1);
  if (
    result == null ||
    result.blotName !== `list` ||
    !t$(
      arg2,
      `
`,
    )
  )
    return arg2;
  let value = -1,
    parentNode = arg1.parentNode;
  for (; parentNode != null; )
    ([`OL`, `UL`].includes(parentNode.tagName) && (value += 1), (parentNode = parentNode.parentNode));
  return value <= 0
    ? arg2
    : arg2.reduce(
        (total, item) =>
          item.insert
            ? item.attributes && typeof item.attributes.indent == `number`
              ? total.push(item)
              : total.insert(item.insert, {
                  indent: value,
                  ...(item.attributes || {}),
                })
            : total,
        new DQ.default(),
      );
}

function O2r(arg1, arg2, arg3) {
  let value = arg1,
    value2 = value.tagName === `OL` ? `ordered` : `bullet`,
    attribute = value.getAttribute(`data-checked`);
  attribute && (value2 = attribute === `true` ? `checked` : `unchecked`);
  return e$(arg2, `list`, value2, arg3);
}

function k2r(arg1, arg2, arg3) {
  if (
    !t$(
      arg2,
      `
`,
    )
  ) {
    if (n$(arg1, arg3) && (arg1.childNodes.length > 0 || arg1 instanceof HTMLParagraphElement))
      return arg2.insert(`
`);
    if (arg2.length() > 0 && arg1.nextSibling) {
      let nextSibling = arg1.nextSibling;
      for (; nextSibling != null; ) {
        if (n$(nextSibling, arg3))
          return arg2.insert(`
`);
        let result = arg3.query(nextSibling);
        if (result && result.prototype instanceof NQ)
          return arg2.insert(`
`);
        nextSibling = nextSibling.firstChild;
      }
    }
  }
  return arg2;
}

function A2r(arg1, arg2, arg3) {
  let options = {},
    value = arg1.style || {};
  value.fontStyle === `italic` && (options.italic = true);
  value.textDecoration === `underline` && (options.underline = true);
  value.textDecoration === `line-through` && (options.strike = true);
  (value.fontWeight?.startsWith(`bold`) || parseInt(value.fontWeight, 10) >= 700) &&
    (options.bold = true);
  arg2 = Object.entries(options).reduce((total, item) => {
    let [value2, value3] = item;
    return e$(total, value2, value3, arg3);
  }, arg2);
  return parseFloat(value.textIndent || 0) > 0 ? new DQ.default().insert(`	`).concat(arg2) : arg2;
}

function j2r(arg1, arg2, arg3) {
  let value =
    arg1.parentElement?.tagName === `TABLE` ? arg1.parentElement : arg1.parentElement?.parentElement;
  return value == null
    ? arg2
    : e$(arg2, `table`, Array.from(value.querySelectorAll(`tr`)).indexOf(arg1) + 1, arg3);
}

function M2r(arg1, arg2, arg3) {
  let data = arg1.data;
  if (arg1.parentElement?.tagName === `O:P`) return arg2.insert(data.trim());
  if (!y2r(arg1)) {
    if (
      data.trim().length === 0 &&
      data.includes(`
`) &&
      !v2r(arg1, arg3)
    )
      return arg2;
    data = data.replace(/[^\S\u00a0]/g, ` `);
    data = data.replace(/ {2,}/g, ` `);
    ((arg1.previousSibling == null && arg1.parentElement != null && n$(arg1.parentElement, arg3)) ||
      (arg1.previousSibling instanceof Element && n$(arg1.previousSibling, arg3))) &&
      (data = data.replace(/^ /, ``));
    ((arg1.nextSibling == null && arg1.parentElement != null && n$(arg1.parentElement, arg3)) ||
      (arg1.nextSibling instanceof Element && n$(arg1.nextSibling, arg3))) &&
      (data = data.replace(/ $/, ``));
    data = data.replaceAll(`\xA0`, ` `);
  }
  return arg2.insert(data);
}

var N2r = class extends VQ {
  static DEFAULTS = {
    delay: 1e3,
    maxStack: 100,
    userOnly: false,
  };
  lastRecorded = 0;
  ignoreChange = false;
  stack = {
    undo: [],
    redo: [],
  };
  currentRange = null;
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.quill.on(qQ.events.EDITOR_CHANGE, (arg12, arg22, arg3, arg4) => {
      arg12 === qQ.events.SELECTION_CHANGE
        ? arg22 && arg4 !== qQ.sources.SILENT && (this.currentRange = arg22)
        : arg12 === qQ.events.TEXT_CHANGE &&
          (this.ignoreChange ||
            (!this.options.userOnly || arg4 === qQ.sources.USER
              ? this.record(arg22, arg3)
              : this.transform(arg22)),
          (this.currentRange = L2r(this.currentRange, arg22)));
    });
    this.quill.keyboard.addBinding(
      {
        key: `z`,
        shortKey: true,
      },
      this.undo.bind(this),
    );
    this.quill.keyboard.addBinding(
      {
        key: [`z`, `Z`],
        shortKey: true,
        shiftKey: true,
      },
      this.redo.bind(this),
    );
    /Win/i.test(navigator.platform) &&
      this.quill.keyboard.addBinding(
        {
          key: `y`,
          shortKey: true,
        },
        this.redo.bind(this),
      );
    this.quill.root.addEventListener(`beforeinput`, (arg12) => {
      arg12.inputType === `historyUndo`
        ? (this.undo(), arg12.preventDefault())
        : arg12.inputType === `historyRedo` && (this.redo(), arg12.preventDefault());
    });
  }
  change(arg1, arg2) {
    if (this.stack[arg1].length === 0) return;
    let result = this.stack[arg1].pop();
    if (!result) return;
    let contents = this.quill.getContents(),
      result2 = result.delta.invert(contents);
    this.stack[arg2].push({
      delta: result2,
      range: L2r(result.range, result2),
    });
    this.lastRecorded = 0;
    this.ignoreChange = true;
    this.quill.updateContents(result.delta, qQ.sources.USER);
    this.ignoreChange = false;
    this.restoreSelection(result);
  }
  clear() {
    this.stack = {
      undo: [],
      redo: [],
    };
  }
  cutoff() {
    this.lastRecorded = 0;
  }
  record(arg1, arg2) {
    if (arg1.ops.length === 0) return;
    this.stack.redo = [];
    let result = arg1.invert(arg2),
      currentRange = this.currentRange,
      result2 = Date.now();
    if (this.lastRecorded + this.options.delay > result2 && this.stack.undo.length > 0) {
      let result3 = this.stack.undo.pop();
      result3 && ((result = result.compose(result3.delta)), (currentRange = result3.range));
    } else this.lastRecorded = result2;
    result.length() !== 0 &&
      (this.stack.undo.push({
        delta: result,
        range: currentRange,
      }),
      this.stack.undo.length > this.options.maxStack && this.stack.undo.shift());
  }
  redo() {
    this.change(`redo`, `undo`);
  }
  transform(arg1) {
    P2r(this.stack.undo, arg1);
    P2r(this.stack.redo, arg1);
  }
  undo() {
    this.change(`undo`, `redo`);
  }
  restoreSelection(arg1) {
    if (arg1.range) this.quill.setSelection(arg1.range, qQ.sources.USER);
    else {
      let result = I2r(this.quill.scroll, arg1.delta);
      this.quill.setSelection(result, qQ.sources.USER);
    }
  }
};
function P2r(arg1, arg2) {
  let value = arg2;
  for (let value2 = arg1.length - 1; value2 >= 0; --value2) {
    let value3 = arg1[value2];
    arg1[value2] = {
      delta: value.transform(value3.delta, true),
      range: value3.range && L2r(value3.range, value),
    };
    value = value3.delta.transform(value);
    arg1[value2].delta.length() === 0 && arg1.splice(value2, 1);
  }
}

function F2r(arg1, arg2) {
  let value = arg2.ops[arg2.ops.length - 1];
  return value == null
    ? false
    : value.insert == null
      ? value.attributes != null &&
        Object.keys(value.attributes).some((item) => arg1.query(item, dQ.BLOCK) != null)
      : typeof value.insert == `string` &&
        value.insert.endsWith(`
`);
}

function I2r(arg1, arg2) {
  let result = arg2.reduce((total, item) => total + (item.delete || 0), 0),
    value = arg2.length() - result;
  F2r(arg1, arg2) && --value;
  return value;
}

function L2r(arg1, arg2) {
  if (!arg1) return arg1;
  let result = arg2.transformPosition(arg1.index);
  return {
    index: result,
    length: arg2.transformPosition(arg1.index + arg1.length) - result,
  };
}

var R2r = class extends VQ {
  constructor(arg1, arg2) {
    super(arg1, arg2);
    arg1.root.addEventListener(`drop`, (arg12) => {
      arg12.preventDefault();
      let value = null;
      if (document.caretRangeFromPoint)
        value = document.caretRangeFromPoint(arg12.clientX, arg12.clientY);
      else if (document.caretPositionFromPoint) {
        let result = document.caretPositionFromPoint(arg12.clientX, arg12.clientY);
        value = document.createRange();
        value.setStart(result.offsetNode, result.offset);
        value.setEnd(result.offsetNode, result.offset);
      }
      let value2 = value && arg1.selection.normalizeNative(value);
      if (value2) {
        let result = arg1.selection.normalizedToRange(value2);
        arg12.dataTransfer?.files && this.upload(result, arg12.dataTransfer.files);
      }
    });
  }
  upload(arg1, arg2) {
    let items = [];
    Array.from(arg2).forEach((item) => {
      item && this.options.mimetypes?.includes(item.type) && items.push(item);
    });
    items.length > 0 && this.options.handler.call(this, arg1, items);
  }
};
R2r.DEFAULTS = {
  mimetypes: [`image/png`, `image/jpeg`],
  handler(arg1, arg2) {
    if (!this.quill.scroll.query(`image`)) return;
    let result = arg2.map(
      (item) =>
        new Promise((arg12) => {
          let value = new FileReader();
          value.onload = () => {
            arg12(value.result);
          };
          value.readAsDataURL(item);
        }),
    );
    Promise.all(result).then((result2) => {
      let result3 = result2.reduce(
        (total, item) =>
          total.insert({
            image: item,
          }),
        new DQ.default().retain(arg1.index).delete(arg1.length),
      );
      this.quill.updateContents(result3, LQ.sources.USER);
      this.quill.setSelection(arg1.index + result2.length, LQ.sources.SILENT);
    });
  },
};
var z2r = [`insertText`, `insertReplacementText`];
var B2r = class extends VQ {
  constructor(arg1, arg2) {
    super(arg1, arg2);
    arg1.root.addEventListener(`beforeinput`, (arg12) => {
      this.handleBeforeInput(arg12);
    });
    /Android/i.test(navigator.userAgent) ||
      arg1.on(qQ.events.COMPOSITION_BEFORE_START, () => {
        this.handleCompositionStart();
      });
  }
  deleteRange(arg1) {
    Zyr({
      range: arg1,
      quill: this.quill,
    });
  }
  replaceText(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : ``;
    if (arg1.length === 0) return false;
    if (value) {
      let format = this.quill.getFormat(arg1.index, 1);
      this.deleteRange(arg1);
      this.quill.updateContents(
        new DQ.default().retain(arg1.index).insert(value, format),
        qQ.sources.USER,
      );
    } else this.deleteRange(arg1);
    this.quill.setSelection(arg1.index + value.length, 0, qQ.sources.SILENT);
    return true;
  }
  handleBeforeInput(arg1) {
    if (this.quill.composition.isComposing || arg1.defaultPrevented || !z2r.includes(arg1.inputType))
      return;
    let value = arg1.getTargetRanges ? arg1.getTargetRanges()[0] : null;
    if (!value || value.collapsed === true) return;
    let result = V2r(arg1);
    if (result == null) return;
    let result2 = this.quill.selection.normalizeNative(value),
      value2 = result2 ? this.quill.selection.normalizedToRange(result2) : null;
    value2 && this.replaceText(value2, result) && arg1.preventDefault();
  }
  handleCompositionStart() {
    let selection = this.quill.getSelection();
    selection && this.replaceText(selection);
  }
};
function V2r(arg1) {
  return typeof arg1.data == `string`
    ? arg1.data
    : arg1.dataTransfer?.types.includes(`text/plain`)
      ? arg1.dataTransfer.getData(`text/plain`)
      : null;
}

var H2r = /Mac/i.test(navigator.platform);
var U2r = (arg1) =>
  !!(
    arg1.key === `ArrowLeft` ||
    arg1.key === `ArrowRight` ||
    arg1.key === `ArrowUp` ||
    arg1.key === `ArrowDown` ||
    arg1.key === `Home` ||
    (H2r && arg1.key === `a` && arg1.ctrlKey === true)
  );
var W2r = class extends VQ {
  isListening = false;
  selectionChangeDeadline = 0;
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.handleArrowKeys();
    this.handleNavigationShortcuts();
  }
  handleArrowKeys() {
    this.quill.keyboard.addBinding({
      key: [`ArrowLeft`, `ArrowRight`],
      offset: 0,
      shiftKey: null,
      handler(arg1, arg2) {
        let { line, event } = arg2;
        if (!(line instanceof yQ) || !line.uiNode) return true;
        let value = getComputedStyle(line.domNode).direction === `rtl`;
        return (value && event.key !== `ArrowRight`) || (!value && event.key !== `ArrowLeft`)
          ? true
          : (this.quill.setSelection(arg1.index - 1, arg1.length + +!!event.shiftKey, qQ.sources.USER),
            false);
      },
    });
  }
  handleNavigationShortcuts() {
    this.quill.root.addEventListener(`keydown`, (arg1) => {
      !arg1.defaultPrevented && U2r(arg1) && this.ensureListeningToSelectionChange();
    });
  }
  ensureListeningToSelectionChange() {
    this.selectionChangeDeadline = Date.now() + 100;
    this.isListening ||
      ((this.isListening = true),
      document.addEventListener(
        `selectionchange`,
        () => {
          this.isListening = false;
          Date.now() <= this.selectionChangeDeadline && this.handleSelectionChange();
        },
        {
          once: true,
        },
      ));
  }
  handleSelectionChange() {
    let selection = document.getSelection();
    if (!selection) return;
    let rangeAt = selection.getRangeAt(0);
    if (rangeAt.collapsed !== true || rangeAt.startOffset !== 0) return;
    let result = this.quill.scroll.find(rangeAt.startContainer);
    if (!(result instanceof yQ) || !result.uiNode) return;
    let result2 = document.createRange();
    result2.setStartAfter(result.uiNode);
    result2.setEndAfter(result.uiNode);
    selection.removeAllRanges();
    selection.addRange(result2);
  }
};
qQ.register({
  "blots/block": MQ,
  "blots/block/embed": NQ,
  "blots/break": OQ,
  "blots/container": XQ,
  "blots/cursor": FQ,
  "blots/embed": syr,
  "blots/inline": jQ,
  "blots/scroll": Cyr,
  "blots/text": kQ,
  "modules/clipboard": _2r,
  "modules/history": N2r,
  "modules/keyboard": Kyr,
  "modules/uploader": R2r,
  "modules/input": B2r,
  "modules/uiNode": W2r,
});
var G2r = qQ;
var K2r = new (class extends hQ {
  add(arg1, arg2) {
    let number = 0;
    if (arg2 === `+1` || arg2 === `-1`) {
      let value = this.value(arg1) || 0;
      number = arg2 === `+1` ? value + 1 : value - 1;
    } else typeof arg2 == `number` && (number = arg2);
    return number === 0 ? (this.remove(arg1), true) : super.add(arg1, number.toString());
  }
  canAdd(arg1, arg2) {
    return super.canAdd(arg1, arg2) || super.canAdd(arg1, parseInt(arg2, 10));
  }
  value(arg1) {
    return parseInt(super.value(arg1), 10) || void 0;
  }
})(`indent`, `ql-indent`, {
  scope: dQ.BLOCK,
  whitelist: [1, 2, 3, 4, 5, 6, 7, 8],
});
var q2r = class extends MQ {
  static blotName = `blockquote`;
  static tagName = `blockquote`;
};
var J2r = class extends MQ {
  static blotName = `header`;
  static tagName = [`H1`, `H2`, `H3`, `H4`, `H5`, `H6`];
  static formats(arg1) {
    return this.tagName.indexOf(arg1.tagName) + 1;
  }
};
var i$ = class extends XQ {};
((i$.blotName = `list-container`), (i$.tagName = `OL`));
var a$ = class extends MQ {
  static create(arg1) {
    let result = super.create();
    result.setAttribute(`data-list`, arg1);
    return result;
  }
  static formats(arg1) {
    return arg1.getAttribute(`data-list`) || void 0;
  }
  static register() {
    qQ.register(i$);
  }
  constructor(arg1, arg2) {
    super(arg1, arg2);
    let result = arg2.ownerDocument.createElement(`span`),
      handleAction = (arg12) => {
        if (!arg1.isEnabled()) return;
        let result2 = this.statics.formats(arg2, arg1);
        result2 === `checked`
          ? (this.format(`list`, `unchecked`), arg12.preventDefault())
          : result2 === `unchecked` && (this.format(`list`, `checked`), arg12.preventDefault());
      };
    result.addEventListener(`mousedown`, handleAction);
    result.addEventListener(`touchstart`, handleAction);
    this.attachUI(result);
  }
  format(arg1, arg2) {
    arg1 === this.statics.blotName && arg2
      ? this.domNode.setAttribute(`data-list`, arg2)
      : super.format(arg1, arg2);
  }
};
((a$.blotName = `list`), (a$.tagName = `LI`), (i$.allowedChildren = [a$]), (a$.requiredContainer = i$));
var Y2r = class extends jQ {
  static blotName = `bold`;
  static tagName = [`STRONG`, `B`];
  static create() {
    return super.create();
  }
  static formats() {
    return true;
  }
  optimize(arg1) {
    super.optimize(arg1);
    this.domNode.tagName !== this.statics.tagName[0] && this.replaceWith(this.statics.blotName);
  }
};
var X2r = class extends Y2r {
  static blotName = `italic`;
  static tagName = [`EM`, `I`];
};
var o$ = class extends jQ {
  static blotName = `link`;
  static tagName = `A`;
  static SANITIZED_URL = `about:blank`;
  static PROTOCOL_WHITELIST = [`http`, `https`, `mailto`, `tel`, `sms`];
  static create(arg1) {
    let result = super.create(arg1);
    result.setAttribute(`href`, this.sanitize(arg1));
    result.setAttribute(`rel`, `noopener noreferrer`);
    result.setAttribute(`target`, `_blank`);
    return result;
  }
  static formats(arg1) {
    return arg1.getAttribute(`href`);
  }
  static sanitize(arg1) {
    return Z2r(arg1, this.PROTOCOL_WHITELIST) ? arg1 : this.SANITIZED_URL;
  }
  format(arg1, arg2) {
    arg1 !== this.statics.blotName || !arg2
      ? super.format(arg1, arg2)
      : this.domNode.setAttribute(`href`, this.constructor.sanitize(arg2));
  }
};
function Z2r(arg1, arg2) {
  let result = document.createElement(`a`);
  result.href = arg1;
  let result2 = result.href.slice(0, result.href.indexOf(`:`));
  return arg2.indexOf(result2) > -1;
}

var Q2r = class extends jQ {
  static blotName = `script`;
  static tagName = [`SUB`, `SUP`];
  static create(arg1) {
    return arg1 === `super`
      ? document.createElement(`sup`)
      : arg1 === `sub`
        ? document.createElement(`sub`)
        : super.create(arg1);
  }
  static formats(arg1) {
    if (arg1.tagName === `SUB`) return `sub`;
    if (arg1.tagName === `SUP`) return `super`;
  }
};
var $2r = class extends Y2r {
  static blotName = `strike`;
  static tagName = [`S`, `STRIKE`];
};
var e4r = class extends jQ {
  static blotName = `underline`;
  static tagName = `U`;
};
var t4r = class extends syr {
  static blotName = `formula`;
  static className = `ql-formula`;
  static tagName = `SPAN`;
  static create(arg1) {
    if (window.katex == null) throw Error(`Formula module requires KaTeX.`);
    let result = super.create(arg1);
    typeof arg1 == `string` &&
      (window.katex.render(arg1, result, {
        throwOnError: false,
        errorColor: `#f00`,
      }),
      result.setAttribute(`data-value`, arg1));
    return result;
  }
  static value(arg1) {
    return arg1.getAttribute(`data-value`);
  }
  html() {
    let { formula } = this.value();
    return `<span>${formula}</span>`;
  }
};
var n4r = [`alt`, `height`, `width`];
var r4r = class extends wQ {
  static blotName = `image`;
  static tagName = `IMG`;
  static create(arg1) {
    let result = super.create(arg1);
    typeof arg1 == `string` && result.setAttribute(`src`, this.sanitize(arg1));
    return result;
  }
  static formats(arg1) {
    return n4r.reduce(
      (total, item) => (arg1.hasAttribute(item) && (total[item] = arg1.getAttribute(item)), total),
      {},
    );
  }
  static match(arg1) {
    return /\.(jpe?g|gif|png)$/.test(arg1) || /^data:image\/.+;base64/.test(arg1);
  }
  static sanitize(arg1) {
    return Z2r(arg1, [`http`, `https`, `data`]) ? arg1 : `//:0`;
  }
  static value(arg1) {
    return arg1.getAttribute(`src`);
  }
  format(arg1, arg2) {
    n4r.indexOf(arg1) > -1
      ? arg2
        ? this.domNode.setAttribute(arg1, arg2)
        : this.domNode.removeAttribute(arg1)
      : super.format(arg1, arg2);
  }
};
var i4r = [`height`, `width`];
var a4r = class extends NQ {
  static blotName = `video`;
  static className = `ql-video`;
  static tagName = `IFRAME`;
  static create(arg1) {
    let result = super.create(arg1);
    result.setAttribute(`frameborder`, `0`);
    result.setAttribute(`allowfullscreen`, `true`);
    result.setAttribute(`src`, this.sanitize(arg1));
    return result;
  }
  static formats(arg1) {
    return i4r.reduce(
      (total, item) => (arg1.hasAttribute(item) && (total[item] = arg1.getAttribute(item)), total),
      {},
    );
  }
  static sanitize(arg1) {
    return o$.sanitize(arg1);
  }
  static value(arg1) {
    return arg1.getAttribute(`src`);
  }
  format(arg1, arg2) {
    i4r.indexOf(arg1) > -1
      ? arg2
        ? this.domNode.setAttribute(arg1, arg2)
        : this.domNode.removeAttribute(arg1)
      : super.format(arg1, arg2);
  }
  html() {
    let { video } = this.value();
    return `<a href="${video}">${video}</a>`;
  }
};
var s$ = new hQ(`code-token`, `hljs`, {
  scope: dQ.INLINE,
});
var c$ = class value extends jQ {
  static formats(arg1, arg2) {
    for (; arg1 != null && arg1 !== arg2.domNode; ) {
      if (arg1.classList && arg1.classList.contains(QQ.className)) return super.formats(arg1, arg2);
      arg1 = arg1.parentNode;
    }
  }
  constructor(arg1, arg2, arg3) {
    super(arg1, arg2, arg3);
    s$.add(this.domNode, arg3);
  }
  format(arg1, arg2) {
    arg1 === value.blotName
      ? arg2
        ? s$.add(this.domNode, arg2)
        : (s$.remove(this.domNode), this.domNode.classList.remove(this.statics.className))
      : super.format(arg1, arg2);
  }
  optimize() {
    super.optimize(...arguments);
    s$.value(this.domNode) || this.unwrap();
  }
};
((c$.blotName = `code-token`), (c$.className = `ql-token`));
var l$ = class extends QQ {
  static create(arg1) {
    let result = super.create(arg1);
    typeof arg1 == `string` && result.setAttribute(`data-language`, arg1);
    return result;
  }
  static formats(arg1) {
    return arg1.getAttribute(`data-language`) || `plain`;
  }
  static register() {}
  format(arg1, arg2) {
    arg1 === this.statics.blotName && arg2
      ? this.domNode.setAttribute(`data-language`, arg2)
      : super.format(arg1, arg2);
  }
  replaceWith(arg1, arg2) {
    this.formatAt(0, this.length(), c$.blotName, false);
    return super.replaceWith(arg1, arg2);
  }
};
var u$ = class extends ZQ {
  attach() {
    super.attach();
    this.forceNext = false;
    this.scroll.emitMount(this);
  }
  format(arg1, arg2) {
    arg1 === l$.blotName &&
      ((this.forceNext = true),
      this.children.forEach((item) => {
        item.format(arg1, arg2);
      }));
  }
  formatAt(arg1, arg2, arg3, arg4) {
    arg3 === l$.blotName && (this.forceNext = true);
    super.formatAt(arg1, arg2, arg3, arg4);
  }
  highlight(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 && arguments[1];
    if (this.children.head == null) return;
    let text = `${Array.from(this.domNode.childNodes)
        .filter((item) => item !== this.uiNode)
        .map((item) => item.textContent).join(`
`)}\n`,
      result = l$.formats(this.children.head.domNode);
    if (value || this.forceNext || this.cachedText !== text) {
      if (text.trim().length > 0 || this.cachedText == null) {
        let result2 = this.children.reduce(
            (total, item) => total.concat(Gvr(item, false)),
            new DQ.default(),
          ),
          result3 = arg1(text, result);
        result2.diff(result3).reduce((total, item) => {
          let { retain, attributes } = item;
          return retain
            ? (attributes &&
                Object.keys(attributes).forEach((item2) => {
                  [l$.blotName, c$.blotName].includes(item2) &&
                    this.formatAt(total, retain, item2, attributes[item2]);
                }),
              total + retain)
            : total;
        }, 0);
      }
      this.cachedText = text;
      this.forceNext = false;
    }
  }
  html(arg1, arg2) {
    let [value] = this.children.find(arg1);
    return `<pre data-language="${value ? l$.formats(value.domNode) : `plain`}">\n${AQ(this.code(arg1, arg2))}\n</pre>`;
  }
  optimize(arg1) {
    if (
      (super.optimize(arg1), this.parent != null && this.children.head != null && this.uiNode != null)
    ) {
      let result = l$.formats(this.children.head.domNode);
      result !== this.uiNode.value && (this.uiNode.value = result);
    }
  }
};
((u$.allowedChildren = [l$]), (l$.requiredContainer = u$), (l$.allowedChildren = [c$, FQ, kQ, OQ]));
var o4r = (arg1, arg2, arg3) => {
  if (typeof arg1.versionString == `string`) {
    let value = arg1.versionString.split(`.`)[0];
    if (parseInt(value, 10) >= 11)
      return arg1.highlight(arg3, {
        language: arg2,
      }).value;
  }
  return arg1.highlight(arg2, arg3).value;
};
var s4r = class extends VQ {
  static register() {
    qQ.register(c$, true);
    qQ.register(l$, true);
    qQ.register(u$, true);
  }
  constructor(arg1, arg2) {
    if ((super(arg1, arg2), this.options.hljs == null))
      throw Error(
        `Syntax module requires highlight.js. Please include the library on the page before Quill.`,
      );
    this.languages = this.options.languages.reduce((total, item) => {
      let { key } = item;
      total[key] = true;
      return total;
    }, {});
    this.highlightBlot = this.highlightBlot.bind(this);
    this.initListener();
    this.initTimer();
  }
  initListener() {
    this.quill.on(qQ.events.SCROLL_BLOT_MOUNT, (arg1) => {
      if (!(arg1 instanceof u$)) return;
      let result = this.quill.root.ownerDocument.createElement(`select`);
      this.options.languages.forEach((item) => {
        let { key, label } = item,
          result2 = result.ownerDocument.createElement(`option`);
        result2.textContent = label;
        result2.setAttribute(`value`, key);
        result.appendChild(result2);
      });
      result.addEventListener(`change`, () => {
        arg1.format(l$.blotName, result.value);
        this.quill.root.focus();
        this.highlight(arg1, true);
      });
      arg1.uiNode ??
        (arg1.attachUI(result),
        arg1.children.head && (result.value = l$.formats(arg1.children.head.domNode)));
    });
  }
  initTimer() {
    let value = null;
    this.quill.on(qQ.events.SCROLL_OPTIMIZE, () => {
      value && clearTimeout(value);
      value = setTimeout(() => {
        this.highlight();
        value = null;
      }, this.options.interval);
    });
  }
  highlight() {
    let value = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : null,
      value2 = arguments.length > 1 && arguments[1] !== void 0 && arguments[1];
    if (this.quill.selection.composing) return;
    this.quill.update(qQ.sources.USER);
    let selection = this.quill.getSelection();
    (value == null ? this.quill.scroll.descendants(u$) : [value]).forEach((item) => {
      item.highlight(this.highlightBlot, value2);
    });
    this.quill.update(qQ.sources.SILENT);
    selection != null && this.quill.setSelection(selection, qQ.sources.SILENT);
  }
  highlightBlot(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : `plain`;
    if (((value = this.languages[value] ? value : `plain`), value === `plain`))
      return AQ(arg1)
        .split(
          `
`,
        )
        .reduce(
          (total, item, index) => (
            index !== 0 &&
              total.insert(
                `
`,
                {
                  [QQ.blotName]: value,
                },
              ),
            total.insert(item)
          ),
          new DQ.default(),
        );
    let result = this.quill.root.ownerDocument.createElement(`div`);
    result.classList.add(QQ.className);
    result.innerHTML = o4r(this.options.hljs, value, arg1);
    return b2r(
      this.quill.scroll,
      result,
      [
        (arg12, arg2) => {
          let result2 = s$.value(arg12);
          return result2
            ? arg2.compose(
                new DQ.default().retain(arg2.length(), {
                  [c$.blotName]: result2,
                }),
              )
            : arg2;
        },
      ],
      [
        (arg12, arg2) =>
          arg12.data
            .split(
              `
`,
            )
            .reduce(
              (total, item, index) => (
                index !== 0 &&
                  total.insert(
                    `
`,
                    {
                      [QQ.blotName]: value,
                    },
                  ),
                total.insert(item)
              ),
              arg2,
            ),
      ],
      new WeakMap(),
    );
  }
};
s4r.DEFAULTS = {
  hljs: window.hljs,
  interval: 1e3,
  languages: [
    {
      key: `plain`,
      label: `Plain`,
    },
    {
      key: `bash`,
      label: `Bash`,
    },
    {
      key: `cpp`,
      label: `C++`,
    },
    {
      key: `cs`,
      label: `C#`,
    },
    {
      key: `css`,
      label: `CSS`,
    },
    {
      key: `diff`,
      label: `Diff`,
    },
    {
      key: `xml`,
      label: `HTML/XML`,
    },
    {
      key: `java`,
      label: `Java`,
    },
    {
      key: `javascript`,
      label: `JavaScript`,
    },
    {
      key: `markdown`,
      label: `Markdown`,
    },
    {
      key: `php`,
      label: `PHP`,
    },
    {
      key: `python`,
      label: `Python`,
    },
    {
      key: `ruby`,
      label: `Ruby`,
    },
    {
      key: `sql`,
      label: `SQL`,
    },
  ],
};
var d$ = class value extends MQ {
  static blotName = `table`;
  static tagName = `TD`;
  static create(arg1) {
    let result = super.create();
    arg1 ? result.setAttribute(`data-row`, arg1) : result.setAttribute(`data-row`, c4r());
    return result;
  }
  static formats(arg1) {
    if (arg1.hasAttribute(`data-row`)) return arg1.getAttribute(`data-row`);
  }
  cellOffset() {
    return this.parent ? this.parent.children.indexOf(this) : -1;
  }
  format(arg1, arg2) {
    arg1 === value.blotName && arg2
      ? this.domNode.setAttribute(`data-row`, arg2)
      : super.format(arg1, arg2);
  }
  row() {
    return this.parent;
  }
  rowOffset() {
    return this.row() ? this.row().rowOffset() : -1;
  }
  table() {
    return this.row() && this.row().table();
  }
};
var f$ = class extends XQ {
  static blotName = `table-row`;
  static tagName = `TR`;
  checkMerge() {
    if (super.checkMerge() && this.next.children.head != null) {
      let result = this.children.head.formats(),
        result2 = this.children.tail.formats(),
        result3 = this.next.children.head.formats(),
        result4 = this.next.children.tail.formats();
      return (
        result.table === result2.table &&
        result.table === result3.table &&
        result.table === result4.table
      );
    }
    return false;
  }
  optimize(arg1) {
    super.optimize(arg1);
    this.children.forEach((item) => {
      if (item.next == null) return;
      let result = item.formats(),
        result2 = item.next.formats();
      if (result.table !== result2.table) {
        let result3 = this.splitAfter(item);
        result3 && result3.optimize();
        this.prev && this.prev.optimize();
      }
    });
  }
  rowOffset() {
    return this.parent ? this.parent.children.indexOf(this) : -1;
  }
  table() {
    return this.parent && this.parent.parent;
  }
};
var p$ = class extends XQ {
  static blotName = `table-body`;
  static tagName = `TBODY`;
};
var m$ = class extends XQ {
  static blotName = `table-container`;
  static tagName = `TABLE`;
  balanceCells() {
    let result = this.descendants(f$),
      result2 = result.reduce((total, item) => Math.max(item.children.length, total), 0);
    result.forEach((item) => {
      Array(result2 - item.children.length)
        .fill(0)
        .forEach(() => {
          let value;
          item.children.head != null && (value = d$.formats(item.children.head.domNode));
          let result3 = this.scroll.create(d$.blotName, value);
          item.appendChild(result3);
          result3.optimize();
        });
    });
  }
  cells(arg1) {
    return this.rows().map((item) => item.children.at(arg1));
  }
  deleteColumn(arg1) {
    let [value] = this.descendant(p$);
    value != null &&
      value.children.head != null &&
      value.children.forEach((item) => {
        item.children.at(arg1)?.remove();
      });
  }
  insertColumn(arg1) {
    let [value] = this.descendant(p$);
    value != null &&
      value.children.head != null &&
      value.children.forEach((item) => {
        let result = item.children.at(arg1),
          result2 = d$.formats(item.children.head.domNode),
          result3 = this.scroll.create(d$.blotName, result2);
        item.insertBefore(result3, result);
      });
  }
  insertRow(arg1) {
    let [value] = this.descendant(p$);
    if (value == null || value.children.head == null) return;
    let result = c4r(),
      result2 = this.scroll.create(f$.blotName);
    value.children.head.children.forEach(() => {
      let result4 = this.scroll.create(d$.blotName, result);
      result2.appendChild(result4);
    });
    let result3 = value.children.at(arg1);
    value.insertBefore(result2, result3);
  }
  rows() {
    let head = this.children.head;
    return head == null ? [] : head.children.map((item) => item);
  }
};
((m$.allowedChildren = [p$]),
  (p$.requiredContainer = m$),
  (p$.allowedChildren = [f$]),
  (f$.requiredContainer = p$),
  (f$.allowedChildren = [d$]),
  (d$.requiredContainer = f$));
function c4r() {
  return `row-${Math.random().toString(36).slice(2, 6)}`;
}

var l4r = class extends VQ {
  static register() {
    qQ.register(d$);
    qQ.register(f$);
    qQ.register(p$);
    qQ.register(m$);
  }
  constructor() {
    super(...arguments);
    this.listenBalanceCells();
  }
  balanceTables() {
    this.quill.scroll.descendants(m$).forEach((item) => {
      item.balanceCells();
    });
  }
  deleteColumn() {
    let [value, , value2] = this.getTable();
    value2 != null && (value.deleteColumn(value2.cellOffset()), this.quill.update(qQ.sources.USER));
  }
  deleteRow() {
    let [, value] = this.getTable();
    value != null && (value.remove(), this.quill.update(qQ.sources.USER));
  }
  deleteTable() {
    let [value] = this.getTable();
    if (value == null) return;
    let result = value.offset();
    value.remove();
    this.quill.update(qQ.sources.USER);
    this.quill.setSelection(result, qQ.sources.SILENT);
  }
  getTable() {
    let value =
      arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : this.quill.getSelection();
    if (value == null) return [null, null, null, -1];
    let [value2, value3] = this.quill.getLine(value.index);
    if (value2 == null || value2.statics.blotName !== d$.blotName) return [null, null, null, -1];
    let parent = value2.parent;
    return [parent.parent.parent, parent, value2, value3];
  }
  insertColumn(arg1) {
    let selection = this.quill.getSelection();
    if (!selection) return;
    let [value, value2, value3] = this.getTable(selection);
    if (value3 == null) return;
    let result = value3.cellOffset();
    value.insertColumn(result + arg1);
    this.quill.update(qQ.sources.USER);
    let result2 = value2.rowOffset();
    arg1 === 0 && (result2 += 1);
    this.quill.setSelection(selection.index + result2, selection.length, qQ.sources.SILENT);
  }
  insertColumnLeft() {
    this.insertColumn(0);
  }
  insertColumnRight() {
    this.insertColumn(1);
  }
  insertRow(arg1) {
    let selection = this.quill.getSelection();
    if (!selection) return;
    let [value, value2, value3] = this.getTable(selection);
    if (value3 == null) return;
    let result = value2.rowOffset();
    value.insertRow(result + arg1);
    this.quill.update(qQ.sources.USER);
    arg1 > 0
      ? this.quill.setSelection(selection, qQ.sources.SILENT)
      : this.quill.setSelection(
          selection.index + value2.children.length,
          selection.length,
          qQ.sources.SILENT,
        );
  }
  insertRowAbove() {
    this.insertRow(0);
  }
  insertRowBelow() {
    this.insertRow(1);
  }
  insertTable(arg1, arg2) {
    let selection = this.quill.getSelection();
    if (selection == null) return;
    let result = Array(arg1)
      .fill(0)
      .reduce((total) => {
        let result2 = Array(arg2)
          .fill(
            `
`,
          )
          .join(``);
        return total.insert(result2, {
          table: c4r(),
        });
      }, new DQ.default().retain(selection.index));
    this.quill.updateContents(result, qQ.sources.USER);
    this.quill.setSelection(selection.index, qQ.sources.SILENT);
    this.balanceTables();
  }
  listenBalanceCells() {
    this.quill.on(qQ.events.SCROLL_OPTIMIZE, (arg1) => {
      arg1.some((item) =>
        [`TD`, `TR`, `TBODY`, `TABLE`].includes(item.target.tagName)
          ? (this.quill.once(qQ.events.TEXT_CHANGE, (arg12, arg2, arg3) => {
              arg3 === qQ.sources.USER && this.balanceTables();
            }),
            true)
          : false,
      );
    });
  }
};
var u4r = IQ(`quill:toolbar`);
var d4r = class extends VQ {
  constructor(arg1, arg2) {
    if ((super(arg1, arg2), Array.isArray(this.options.container))) {
      let result = document.createElement(`div`);
      result.setAttribute(`role`, `toolbar`);
      p4r(result, this.options.container);
      arg1.container?.parentNode?.insertBefore(result, arg1.container);
      this.container = result;
    } else
      this.container =
        typeof this.options.container == `string`
          ? document.querySelector(this.options.container)
          : this.options.container;
    this.container instanceof HTMLElement
      ? (this.container.classList.add(`ql-toolbar`),
        (this.controls = []),
        (this.handlers = {}),
        this.options.handlers &&
          Object.keys(this.options.handlers).forEach((item) => {
            let value = this.options.handlers?.[item];
            value && this.addHandler(item, value);
          }),
        Array.from(this.container.querySelectorAll(`button, select`)).forEach((item) => {
          this.attach(item);
        }),
        this.quill.on(qQ.events.EDITOR_CHANGE, () => {
          let [value] = this.quill.selection.getRange();
          this.update(value);
        }))
      : u4r.error(`Container required for toolbar`, this.options);
  }
  addHandler(arg1, arg2) {
    this.handlers[arg1] = arg2;
  }
  attach(arg1) {
    let result = Array.from(arg1.classList).find((item) => item.indexOf(`ql-`) === 0);
    if (!result) return;
    if (
      ((result = result.slice(3)),
      arg1.tagName === `BUTTON` && arg1.setAttribute(`type`, `button`),
      this.handlers[result] == null && this.quill.scroll.query(result) == null)
    ) {
      u4r.warn(`ignoring attaching to nonexistent format`, result, arg1);
      return;
    }
    let value = arg1.tagName === `SELECT` ? `change` : `click`;
    arg1.addEventListener(value, (arg12) => {
      let value2;
      if (arg1.tagName === `SELECT`) {
        if (arg1.selectedIndex < 0) return;
        let value4 = arg1.options[arg1.selectedIndex];
        value2 = value4.hasAttribute(`selected`) ? false : value4.value || false;
      } else
        ((value2 = arg1.classList.contains(`ql-active`)
          ? false
          : arg1.value || !arg1.hasAttribute(`value`)),
          arg12.preventDefault());
      this.quill.focus();
      let [value3] = this.quill.selection.getRange();
      if (this.handlers[result] != null) this.handlers[result].call(this, value2);
      else if (this.quill.scroll.query(result).prototype instanceof wQ) {
        if (((value2 = prompt(`Enter ${result}`)), !value2)) return;
        this.quill.updateContents(
          new DQ.default()
            .retain(value3.index)
            .delete(value3.length)
            .insert({
              [result]: value2,
            }),
          qQ.sources.USER,
        );
      } else this.quill.format(result, value2, qQ.sources.USER);
      this.update(value3);
    });
    this.controls.push([result, arg1]);
  }
  update(arg1) {
    let value = arg1 == null ? {} : this.quill.getFormat(arg1);
    this.controls.forEach((item) => {
      let [value2, value3] = item;
      if (value3.tagName === `SELECT`) {
        let value4 = null;
        if (arg1 == null) value4 = null;
        else if (value[value2] == null) value4 = value3.querySelector(`option[selected]`);
        else if (!Array.isArray(value[value2])) {
          let value5 = value[value2];
          typeof value5 == `string` && (value5 = value5.replace(/"/g, `\\"`));
          value4 = value3.querySelector(`option[value="${value5}"]`);
        }
        value4 == null ? ((value3.value = ``), (value3.selectedIndex = -1)) : (value4.selected = true);
      } else if (arg1 == null)
        (value3.classList.remove(`ql-active`), value3.setAttribute(`aria-pressed`, `false`));
      else if (value3.hasAttribute(`value`)) {
        let value4 = value[value2],
          value5 =
            value4 === value3.getAttribute(`value`) ||
            (value4 != null && value4.toString() === value3.getAttribute(`value`)) ||
            (value4 == null && !value3.getAttribute(`value`));
        value3.classList.toggle(`ql-active`, value5);
        value3.setAttribute(`aria-pressed`, value5.toString());
      } else {
        let value4 = value[value2] != null;
        value3.classList.toggle(`ql-active`, value4);
        value3.setAttribute(`aria-pressed`, value4.toString());
      }
    });
  }
};
d4r.DEFAULTS = {};
function f4r(arg1, arg2, arg3) {
  let result = document.createElement(`button`);
  result.setAttribute(`type`, `button`);
  result.classList.add(`ql-${arg2}`);
  result.setAttribute(`aria-pressed`, `false`);
  arg3 == null
    ? result.setAttribute(`aria-label`, arg2)
    : ((result.value = arg3), result.setAttribute(`aria-label`, `${arg2}: ${arg3}`));
  arg1.appendChild(result);
}

function p4r(arg1, arg2) {
  Array.isArray(arg2[0]) || (arg2 = [arg2]);
  arg2.forEach((item) => {
    let result = document.createElement(`span`);
    result.classList.add(`ql-formats`);
    item.forEach((item2) => {
      if (typeof item2 == `string`) f4r(result, item2);
      else {
        let value = Object.keys(item2)[0],
          value2 = item2[value];
        Array.isArray(value2) ? m4r(result, value, value2) : f4r(result, value, value2);
      }
    });
    arg1.appendChild(result);
  });
}

function m4r(arg1, arg2, arg3) {
  let result = document.createElement(`select`);
  result.classList.add(`ql-${arg2}`);
  arg3.forEach((item) => {
    let result2 = document.createElement(`option`);
    item === false
      ? result2.setAttribute(`selected`, `selected`)
      : result2.setAttribute(`value`, String(item));
    result.appendChild(result2);
  });
  arg1.appendChild(result);
}

d4r.DEFAULTS = {
  container: null,
  handlers: {
    clean() {
      let selection = this.quill.getSelection();
      if (selection != null) {
        if (selection.length === 0) {
          let format = this.quill.getFormat();
          Object.keys(format).forEach((item) => {
            this.quill.scroll.query(item, dQ.INLINE) != null &&
              this.quill.format(item, false, qQ.sources.USER);
          });
        } else this.quill.removeFormat(selection.index, selection.length, qQ.sources.USER);
      }
    },
    direction(arg1) {
      let { align } = this.quill.getFormat();
      arg1 === `rtl` && align == null
        ? this.quill.format(`align`, `right`, qQ.sources.USER)
        : !arg1 && align === `right` && this.quill.format(`align`, false, qQ.sources.USER);
      this.quill.format(`direction`, arg1, qQ.sources.USER);
    },
    indent(arg1) {
      let selection = this.quill.getSelection(),
        format = this.quill.getFormat(selection),
        result = parseInt(format.indent || 0, 10);
      if (arg1 === `+1` || arg1 === `-1`) {
        let value = arg1 === `+1` ? 1 : -1;
        format.direction === `rtl` && (value *= -1);
        this.quill.format(`indent`, result + value, qQ.sources.USER);
      }
    },
    link(arg1) {
      arg1 === true && (arg1 = prompt(`Enter link URL:`));
      this.quill.format(`link`, arg1, qQ.sources.USER);
    },
    list(arg1) {
      let selection = this.quill.getSelection(),
        format = this.quill.getFormat(selection);
      arg1 === `check`
        ? format.list === `checked` || format.list === `unchecked`
          ? this.quill.format(`list`, false, qQ.sources.USER)
          : this.quill.format(`list`, `unchecked`, qQ.sources.USER)
        : this.quill.format(`list`, arg1, qQ.sources.USER);
    },
  },
};
var h4r = `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="3" x2="15" y1="9" y2="9"/><line class="ql-stroke" x1="3" x2="13" y1="14" y2="14"/><line class="ql-stroke" x1="3" x2="9" y1="4" y2="4"/></svg>`;
var g4r = `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="15" x2="3" y1="9" y2="9"/><line class="ql-stroke" x1="14" x2="4" y1="14" y2="14"/><line class="ql-stroke" x1="12" x2="6" y1="4" y2="4"/></svg>`;
var _4r = `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="15" x2="3" y1="9" y2="9"/><line class="ql-stroke" x1="15" x2="5" y1="14" y2="14"/><line class="ql-stroke" x1="15" x2="9" y1="4" y2="4"/></svg>`;
var v4r = `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="15" x2="3" y1="9" y2="9"/><line class="ql-stroke" x1="15" x2="3" y1="14" y2="14"/><line class="ql-stroke" x1="15" x2="3" y1="4" y2="4"/></svg>`;
var y4r = `<svg viewbox="0 0 18 18"><g class="ql-fill ql-color-label"><polygon points="6 6.868 6 6 5 6 5 7 5.942 7 6 6.868"/><rect height="1" width="1" x="4" y="4"/><polygon points="6.817 5 6 5 6 6 6.38 6 6.817 5"/><rect height="1" width="1" x="2" y="6"/><rect height="1" width="1" x="3" y="5"/><rect height="1" width="1" x="4" y="7"/><polygon points="4 11.439 4 11 3 11 3 12 3.755 12 4 11.439"/><rect height="1" width="1" x="2" y="12"/><rect height="1" width="1" x="2" y="9"/><rect height="1" width="1" x="2" y="15"/><polygon points="4.63 10 4 10 4 11 4.192 11 4.63 10"/><rect height="1" width="1" x="3" y="8"/><path d="M10.832,4.2L11,4.582V4H10.708A1.948,1.948,0,0,1,10.832,4.2Z"/><path d="M7,4.582L7.168,4.2A1.929,1.929,0,0,1,7.292,4H7V4.582Z"/><path d="M8,13H7.683l-0.351.8a1.933,1.933,0,0,1-.124.2H8V13Z"/><rect height="1" width="1" x="12" y="2"/><rect height="1" width="1" x="11" y="3"/><path d="M9,3H8V3.282A1.985,1.985,0,0,1,9,3Z"/><rect height="1" width="1" x="2" y="3"/><rect height="1" width="1" x="6" y="2"/><rect height="1" width="1" x="3" y="2"/><rect height="1" width="1" x="5" y="3"/><rect height="1" width="1" x="9" y="2"/><rect height="1" width="1" x="15" y="14"/><polygon points="13.447 10.174 13.469 10.225 13.472 10.232 13.808 11 14 11 14 10 13.37 10 13.447 10.174"/><rect height="1" width="1" x="13" y="7"/><rect height="1" width="1" x="15" y="5"/><rect height="1" width="1" x="14" y="6"/><rect height="1" width="1" x="15" y="8"/><rect height="1" width="1" x="14" y="9"/><path d="M3.775,14H3v1H4V14.314A1.97,1.97,0,0,1,3.775,14Z"/><rect height="1" width="1" x="14" y="3"/><polygon points="12 6.868 12 6 11.62 6 12 6.868"/><rect height="1" width="1" x="15" y="2"/><rect height="1" width="1" x="12" y="5"/><rect height="1" width="1" x="13" y="4"/><polygon points="12.933 9 13 9 13 8 12.495 8 12.933 9"/><rect height="1" width="1" x="9" y="14"/><rect height="1" width="1" x="8" y="15"/><path d="M6,14.926V15H7V14.316A1.993,1.993,0,0,1,6,14.926Z"/><rect height="1" width="1" x="5" y="15"/><path d="M10.668,13.8L10.317,13H10v1h0.792A1.947,1.947,0,0,1,10.668,13.8Z"/><rect height="1" width="1" x="11" y="15"/><path d="M14.332,12.2a1.99,1.99,0,0,1,.166.8H15V12H14.245Z"/><rect height="1" width="1" x="14" y="15"/><rect height="1" width="1" x="15" y="11"/></g><polyline class="ql-stroke" points="5.5 13 9 5 12.5 13"/><line class="ql-stroke" x1="11.63" x2="6.38" y1="11" y2="11"/></svg>`;
var b4r = `<svg viewbox="0 0 18 18"><rect class="ql-fill ql-stroke" height="3" width="3" x="4" y="5"/><rect class="ql-fill ql-stroke" height="3" width="3" x="11" y="5"/><path class="ql-even ql-fill ql-stroke" d="M7,8c0,4.031-3,5-3,5"/><path class="ql-even ql-fill ql-stroke" d="M14,8c0,4.031-3,5-3,5"/></svg>`;
var x4r = `<svg viewbox="0 0 18 18"><path class="ql-stroke" d="M5,4H9.5A2.5,2.5,0,0,1,12,6.5v0A2.5,2.5,0,0,1,9.5,9H5A0,0,0,0,1,5,9V4A0,0,0,0,1,5,4Z"/><path class="ql-stroke" d="M5,9h5.5A2.5,2.5,0,0,1,13,11.5v0A2.5,2.5,0,0,1,10.5,14H5a0,0,0,0,1,0,0V9A0,0,0,0,1,5,9Z"/></svg>`;
var S4r = `<svg class="" viewbox="0 0 18 18"><line class="ql-stroke" x1="5" x2="13" y1="3" y2="3"/><line class="ql-stroke" x1="6" x2="9.35" y1="12" y2="3"/><line class="ql-stroke" x1="11" x2="15" y1="11" y2="15"/><line class="ql-stroke" x1="15" x2="11" y1="11" y2="15"/><rect class="ql-fill" height="1" rx="0.5" ry="0.5" width="7" x="2" y="14"/></svg>`;
var C4r = `<svg viewbox="0 0 18 18"><polyline class="ql-even ql-stroke" points="5 7 3 9 5 11"/><polyline class="ql-even ql-stroke" points="13 7 15 9 13 11"/><line class="ql-stroke" x1="10" x2="8" y1="5" y2="13"/></svg>`;
var h$ = {
  align: {
    "": h4r,
    center: g4r,
    right: _4r,
    justify: v4r,
  },
  background: y4r,
  blockquote: b4r,
  bold: x4r,
  clean: S4r,
  code: C4r,
  "code-block": C4r,
  color: `<svg viewbox="0 0 18 18"><line class="ql-color-label ql-stroke ql-transparent" x1="3" x2="15" y1="15" y2="15"/><polyline class="ql-stroke" points="5.5 11 9 3 12.5 11"/><line class="ql-stroke" x1="11.63" x2="6.38" y1="9" y2="9"/></svg>`,
  direction: {
    "": `<svg viewbox="0 0 18 18"><polygon class="ql-stroke ql-fill" points="3 11 5 9 3 7 3 11"/><line class="ql-stroke ql-fill" x1="15" x2="11" y1="4" y2="4"/><path class="ql-fill" d="M11,3a3,3,0,0,0,0,6h1V3H11Z"/><rect class="ql-fill" height="11" width="1" x="11" y="4"/><rect class="ql-fill" height="11" width="1" x="13" y="4"/></svg>`,
    rtl: `<svg viewbox="0 0 18 18"><polygon class="ql-stroke ql-fill" points="15 12 13 10 15 8 15 12"/><line class="ql-stroke ql-fill" x1="9" x2="5" y1="4" y2="4"/><path class="ql-fill" d="M5,3A3,3,0,0,0,5,9H6V3H5Z"/><rect class="ql-fill" height="11" width="1" x="5" y="4"/><rect class="ql-fill" height="11" width="1" x="7" y="4"/></svg>`,
  },
  formula: `<svg viewbox="0 0 18 18"><path class="ql-fill" d="M11.759,2.482a2.561,2.561,0,0,0-3.53.607A7.656,7.656,0,0,0,6.8,6.2C6.109,9.188,5.275,14.677,4.15,14.927a1.545,1.545,0,0,0-1.3-.933A0.922,0.922,0,0,0,2,15.036S1.954,16,4.119,16s3.091-2.691,3.7-5.553c0.177-.826.36-1.726,0.554-2.6L8.775,6.2c0.381-1.421.807-2.521,1.306-2.676a1.014,1.014,0,0,0,1.02.56A0.966,0.966,0,0,0,11.759,2.482Z"/><rect class="ql-fill" height="1.6" rx="0.8" ry="0.8" width="5" x="5.15" y="6.2"/><path class="ql-fill" d="M13.663,12.027a1.662,1.662,0,0,1,.266-0.276q0.193,0.069.456,0.138a2.1,2.1,0,0,0,.535.069,1.075,1.075,0,0,0,.767-0.3,1.044,1.044,0,0,0,.314-0.8,0.84,0.84,0,0,0-.238-0.619,0.8,0.8,0,0,0-.594-0.239,1.154,1.154,0,0,0-.781.3,4.607,4.607,0,0,0-.781,1q-0.091.15-.218,0.346l-0.246.38c-0.068-.288-0.137-0.582-0.212-0.885-0.459-1.847-2.494-.984-2.941-0.8-0.482.2-.353,0.647-0.094,0.529a0.869,0.869,0,0,1,1.281.585c0.217,0.751.377,1.436,0.527,2.038a5.688,5.688,0,0,1-.362.467,2.69,2.69,0,0,1-.264.271q-0.221-.08-0.471-0.147a2.029,2.029,0,0,0-.522-0.066,1.079,1.079,0,0,0-.768.3A1.058,1.058,0,0,0,9,15.131a0.82,0.82,0,0,0,.832.852,1.134,1.134,0,0,0,.787-0.3,5.11,5.11,0,0,0,.776-0.993q0.141-.219.215-0.34c0.046-.076.122-0.194,0.223-0.346a2.786,2.786,0,0,0,.918,1.726,2.582,2.582,0,0,0,2.376-.185c0.317-.181.212-0.565,0-0.494A0.807,0.807,0,0,1,14.176,15a5.159,5.159,0,0,1-.913-2.446l0,0Q13.487,12.24,13.663,12.027Z"/></svg>`,
  header: {
    1: `<svg viewBox="0 0 18 18"><path class="ql-fill" d="M10,4V14a1,1,0,0,1-2,0V10H3v4a1,1,0,0,1-2,0V4A1,1,0,0,1,3,4V8H8V4a1,1,0,0,1,2,0Zm6.06787,9.209H14.98975V7.59863a.54085.54085,0,0,0-.605-.60547h-.62744a1.01119,1.01119,0,0,0-.748.29688L11.645,8.56641a.5435.5435,0,0,0-.022.8584l.28613.30762a.53861.53861,0,0,0,.84717.0332l.09912-.08789a1.2137,1.2137,0,0,0,.2417-.35254h.02246s-.01123.30859-.01123.60547V13.209H12.041a.54085.54085,0,0,0-.605.60547v.43945a.54085.54085,0,0,0,.605.60547h4.02686a.54085.54085,0,0,0,.605-.60547v-.43945A.54085.54085,0,0,0,16.06787,13.209Z"/></svg>`,
    2: `<svg viewBox="0 0 18 18"><path class="ql-fill" d="M16.73975,13.81445v.43945a.54085.54085,0,0,1-.605.60547H11.855a.58392.58392,0,0,1-.64893-.60547V14.0127c0-2.90527,3.39941-3.42187,3.39941-4.55469a.77675.77675,0,0,0-.84717-.78125,1.17684,1.17684,0,0,0-.83594.38477c-.2749.26367-.561.374-.85791.13184l-.4292-.34082c-.30811-.24219-.38525-.51758-.1543-.81445a2.97155,2.97155,0,0,1,2.45361-1.17676,2.45393,2.45393,0,0,1,2.68408,2.40918c0,2.45312-3.1792,2.92676-3.27832,3.93848h2.79443A.54085.54085,0,0,1,16.73975,13.81445ZM9,3A.99974.99974,0,0,0,8,4V8H3V4A1,1,0,0,0,1,4V14a1,1,0,0,0,2,0V10H8v4a1,1,0,0,0,2,0V4A.99974.99974,0,0,0,9,3Z"/></svg>`,
    3: `<svg viewBox="0 0 18 18"><path class="ql-fill" d="M16.65186,12.30664a2.6742,2.6742,0,0,1-2.915,2.68457,3.96592,3.96592,0,0,1-2.25537-.6709.56007.56007,0,0,1-.13232-.83594L11.64648,13c.209-.34082.48389-.36328.82471-.1543a2.32654,2.32654,0,0,0,1.12256.33008c.71484,0,1.12207-.35156,1.12207-.78125,0-.61523-.61621-.86816-1.46338-.86816H13.2085a.65159.65159,0,0,1-.68213-.41895l-.05518-.10937a.67114.67114,0,0,1,.14307-.78125l.71533-.86914a8.55289,8.55289,0,0,1,.68213-.7373V8.58887a3.93913,3.93913,0,0,1-.748.05469H11.9873a.54085.54085,0,0,1-.605-.60547V7.59863a.54085.54085,0,0,1,.605-.60547h3.75146a.53773.53773,0,0,1,.60547.59375v.17676a1.03723,1.03723,0,0,1-.27539.748L14.74854,10.0293A2.31132,2.31132,0,0,1,16.65186,12.30664ZM9,3A.99974.99974,0,0,0,8,4V8H3V4A1,1,0,0,0,1,4V14a1,1,0,0,0,2,0V10H8v4a1,1,0,0,0,2,0V4A.99974.99974,0,0,0,9,3Z"/></svg>`,
    4: `<svg viewBox="0 0 18 18"><path class="ql-fill" d="M10,4V14a1,1,0,0,1-2,0V10H3v4a1,1,0,0,1-2,0V4A1,1,0,0,1,3,4V8H8V4a1,1,0,0,1,2,0Zm7.05371,7.96582v.38477c0,.39648-.165.60547-.46191.60547h-.47314v1.29785a.54085.54085,0,0,1-.605.60547h-.69336a.54085.54085,0,0,1-.605-.60547V12.95605H11.333a.5412.5412,0,0,1-.60547-.60547v-.15332a1.199,1.199,0,0,1,.22021-.748l2.56348-4.05957a.7819.7819,0,0,1,.72607-.39648h1.27637a.54085.54085,0,0,1,.605.60547v3.7627h.33008A.54055.54055,0,0,1,17.05371,11.96582ZM14.28125,8.7207h-.022a4.18969,4.18969,0,0,1-.38525.81348l-1.188,1.80469v.02246h1.5293V9.60059A7.04058,7.04058,0,0,1,14.28125,8.7207Z"/></svg>`,
    5: `<svg viewBox="0 0 18 18"><path class="ql-fill" d="M16.74023,12.18555a2.75131,2.75131,0,0,1-2.91553,2.80566,3.908,3.908,0,0,1-2.25537-.68164.54809.54809,0,0,1-.13184-.8252L11.73438,13c.209-.34082.48389-.36328.8252-.1543a2.23757,2.23757,0,0,0,1.1001.33008,1.01827,1.01827,0,0,0,1.1001-.96777c0-.61621-.53906-.97949-1.25439-.97949a2.15554,2.15554,0,0,0-.64893.09961,1.15209,1.15209,0,0,1-.814.01074l-.12109-.04395a.64116.64116,0,0,1-.45117-.71484l.231-3.00391a.56666.56666,0,0,1,.62744-.583H15.541a.54085.54085,0,0,1,.605.60547v.43945a.54085.54085,0,0,1-.605.60547H13.41748l-.04395.72559a1.29306,1.29306,0,0,1-.04395.30859h.022a2.39776,2.39776,0,0,1,.57227-.07715A2.53266,2.53266,0,0,1,16.74023,12.18555ZM9,3A.99974.99974,0,0,0,8,4V8H3V4A1,1,0,0,0,1,4V14a1,1,0,0,0,2,0V10H8v4a1,1,0,0,0,2,0V4A.99974.99974,0,0,0,9,3Z"/></svg>`,
    6: `<svg viewBox="0 0 18 18"><path class="ql-fill" d="M14.51758,9.64453a1.85627,1.85627,0,0,0-1.24316.38477H13.252a1.73532,1.73532,0,0,1,1.72754-1.4082,2.66491,2.66491,0,0,1,.5498.06641c.35254.05469.57227.01074.70508-.40723l.16406-.5166a.53393.53393,0,0,0-.373-.75977,4.83723,4.83723,0,0,0-1.17773-.14258c-2.43164,0-3.7627,2.17773-3.7627,4.43359,0,2.47559,1.60645,3.69629,3.19043,3.69629A2.70585,2.70585,0,0,0,16.96,12.19727,2.43861,2.43861,0,0,0,14.51758,9.64453Zm-.23047,3.58691c-.67187,0-1.22168-.81445-1.22168-1.45215,0-.47363.30762-.583.72559-.583.96875,0,1.27734.59375,1.27734,1.12207A.82182.82182,0,0,1,14.28711,13.23145ZM10,4V14a1,1,0,0,1-2,0V10H3v4a1,1,0,0,1-2,0V4A1,1,0,0,1,3,4V8H8V4a1,1,0,0,1,2,0Z"/></svg>`,
  },
  italic: `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="7" x2="13" y1="4" y2="4"/><line class="ql-stroke" x1="5" x2="11" y1="14" y2="14"/><line class="ql-stroke" x1="8" x2="10" y1="14" y2="4"/></svg>`,
  image: `<svg viewbox="0 0 18 18"><rect class="ql-stroke" height="10" width="12" x="3" y="4"/><circle class="ql-fill" cx="6" cy="7" r="1"/><polyline class="ql-even ql-fill" points="5 12 5 11 7 9 8 10 11 7 13 9 13 12 5 12"/></svg>`,
  indent: {
    "+1": `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="3" x2="15" y1="14" y2="14"/><line class="ql-stroke" x1="3" x2="15" y1="4" y2="4"/><line class="ql-stroke" x1="9" x2="15" y1="9" y2="9"/><polyline class="ql-fill ql-stroke" points="3 7 3 11 5 9 3 7"/></svg>`,
    "-1": `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="3" x2="15" y1="14" y2="14"/><line class="ql-stroke" x1="3" x2="15" y1="4" y2="4"/><line class="ql-stroke" x1="9" x2="15" y1="9" y2="9"/><polyline class="ql-stroke" points="5 7 5 11 3 9 5 7"/></svg>`,
  },
  link: `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="7" x2="11" y1="7" y2="11"/><path class="ql-even ql-stroke" d="M8.9,4.577a3.476,3.476,0,0,1,.36,4.679A3.476,3.476,0,0,1,4.577,8.9C3.185,7.5,2.035,6.4,4.217,4.217S7.5,3.185,8.9,4.577Z"/><path class="ql-even ql-stroke" d="M13.423,9.1a3.476,3.476,0,0,0-4.679-.36,3.476,3.476,0,0,0,.36,4.679c1.392,1.392,2.5,2.542,4.679.36S14.815,10.5,13.423,9.1Z"/></svg>`,
  list: {
    bullet: `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="6" x2="15" y1="4" y2="4"/><line class="ql-stroke" x1="6" x2="15" y1="9" y2="9"/><line class="ql-stroke" x1="6" x2="15" y1="14" y2="14"/><line class="ql-stroke" x1="3" x2="3" y1="4" y2="4"/><line class="ql-stroke" x1="3" x2="3" y1="9" y2="9"/><line class="ql-stroke" x1="3" x2="3" y1="14" y2="14"/></svg>`,
    check: `<svg class="" viewbox="0 0 18 18"><line class="ql-stroke" x1="9" x2="15" y1="4" y2="4"/><polyline class="ql-stroke" points="3 4 4 5 6 3"/><line class="ql-stroke" x1="9" x2="15" y1="14" y2="14"/><polyline class="ql-stroke" points="3 14 4 15 6 13"/><line class="ql-stroke" x1="9" x2="15" y1="9" y2="9"/><polyline class="ql-stroke" points="3 9 4 10 6 8"/></svg>`,
    ordered: `<svg viewbox="0 0 18 18"><line class="ql-stroke" x1="7" x2="15" y1="4" y2="4"/><line class="ql-stroke" x1="7" x2="15" y1="9" y2="9"/><line class="ql-stroke" x1="7" x2="15" y1="14" y2="14"/><line class="ql-stroke ql-thin" x1="2.5" x2="4.5" y1="5.5" y2="5.5"/><path class="ql-fill" d="M3.5,6A0.5,0.5,0,0,1,3,5.5V3.085l-0.276.138A0.5,0.5,0,0,1,2.053,3c-0.124-.247-0.023-0.324.224-0.447l1-.5A0.5,0.5,0,0,1,4,2.5v3A0.5,0.5,0,0,1,3.5,6Z"/><path class="ql-stroke ql-thin" d="M4.5,10.5h-2c0-.234,1.85-1.076,1.85-2.234A0.959,0.959,0,0,0,2.5,8.156"/><path class="ql-stroke ql-thin" d="M2.5,14.846a0.959,0.959,0,0,0,1.85-.109A0.7,0.7,0,0,0,3.75,14a0.688,0.688,0,0,0,.6-0.736,0.959,0.959,0,0,0-1.85-.109"/></svg>`,
  },
  script: {
    sub: `<svg viewbox="0 0 18 18"><path class="ql-fill" d="M15.5,15H13.861a3.858,3.858,0,0,0,1.914-2.975,1.8,1.8,0,0,0-1.6-1.751A1.921,1.921,0,0,0,12.021,11.7a0.50013,0.50013,0,1,0,.957.291h0a0.914,0.914,0,0,1,1.053-.725,0.81,0.81,0,0,1,.744.762c0,1.076-1.16971,1.86982-1.93971,2.43082A1.45639,1.45639,0,0,0,12,15.5a0.5,0.5,0,0,0,.5.5h3A0.5,0.5,0,0,0,15.5,15Z"/><path class="ql-fill" d="M9.65,5.241a1,1,0,0,0-1.409.108L6,7.964,3.759,5.349A1,1,0,0,0,2.192,6.59178Q2.21541,6.6213,2.241,6.649L4.684,9.5,2.241,12.35A1,1,0,0,0,3.71,13.70722q0.02557-.02768.049-0.05722L6,11.036,8.241,13.65a1,1,0,1,0,1.567-1.24277Q9.78459,12.3777,9.759,12.35L7.316,9.5,9.759,6.651A1,1,0,0,0,9.65,5.241Z"/></svg>`,
    super: `<svg viewbox="0 0 18 18"><path class="ql-fill" d="M15.5,7H13.861a4.015,4.015,0,0,0,1.914-2.975,1.8,1.8,0,0,0-1.6-1.751A1.922,1.922,0,0,0,12.021,3.7a0.5,0.5,0,1,0,.957.291,0.917,0.917,0,0,1,1.053-.725,0.81,0.81,0,0,1,.744.762c0,1.077-1.164,1.925-1.934,2.486A1.423,1.423,0,0,0,12,7.5a0.5,0.5,0,0,0,.5.5h3A0.5,0.5,0,0,0,15.5,7Z"/><path class="ql-fill" d="M9.651,5.241a1,1,0,0,0-1.41.108L6,7.964,3.759,5.349a1,1,0,1,0-1.519,1.3L4.683,9.5,2.241,12.35a1,1,0,1,0,1.519,1.3L6,11.036,8.241,13.65a1,1,0,0,0,1.519-1.3L7.317,9.5,9.759,6.651A1,1,0,0,0,9.651,5.241Z"/></svg>`,
  },
  strike: `<svg viewbox="0 0 18 18"><line class="ql-stroke ql-thin" x1="15.5" x2="2.5" y1="8.5" y2="9.5"/><path class="ql-fill" d="M9.007,8C6.542,7.791,6,7.519,6,6.5,6,5.792,7.283,5,9,5c1.571,0,2.765.679,2.969,1.309a1,1,0,0,0,1.9-.617C13.356,4.106,11.354,3,9,3,6.2,3,4,4.538,4,6.5a3.2,3.2,0,0,0,.5,1.843Z"/><path class="ql-fill" d="M8.984,10C11.457,10.208,12,10.479,12,11.5c0,0.708-1.283,1.5-3,1.5-1.571,0-2.765-.679-2.969-1.309a1,1,0,1,0-1.9.617C4.644,13.894,6.646,15,9,15c2.8,0,5-1.538,5-3.5a3.2,3.2,0,0,0-.5-1.843Z"/></svg>`,
  table: `<svg viewbox="0 0 18 18"><rect class="ql-stroke" height="12" width="12" x="3" y="3"/><rect class="ql-fill" height="2" width="3" x="5" y="5"/><rect class="ql-fill" height="2" width="4" x="9" y="5"/><g class="ql-fill ql-transparent"><rect height="2" width="3" x="5" y="8"/><rect height="2" width="4" x="9" y="8"/><rect height="2" width="3" x="5" y="11"/><rect height="2" width="4" x="9" y="11"/></g></svg>`,
  underline: `<svg viewbox="0 0 18 18"><path class="ql-stroke" d="M5,3V9a4.012,4.012,0,0,0,4,4H9a4.012,4.012,0,0,0,4-4V3"/><rect class="ql-fill" height="1" rx="0.5" ry="0.5" width="12" x="3" y="15"/></svg>`,
  video: `<svg viewbox="0 0 18 18"><rect class="ql-stroke" height="12" width="12" x="3" y="3"/><rect class="ql-fill" height="12" width="1" x="5" y="3"/><rect class="ql-fill" height="12" width="1" x="12" y="3"/><rect class="ql-fill" height="2" width="8" x="5" y="8"/><rect class="ql-fill" height="1" width="3" x="3" y="5"/><rect class="ql-fill" height="1" width="3" x="3" y="7"/><rect class="ql-fill" height="1" width="3" x="3" y="10"/><rect class="ql-fill" height="1" width="3" x="3" y="12"/><rect class="ql-fill" height="1" width="3" x="12" y="5"/><rect class="ql-fill" height="1" width="3" x="12" y="7"/><rect class="ql-fill" height="1" width="3" x="12" y="10"/><rect class="ql-fill" height="1" width="3" x="12" y="12"/></svg>`,
};
var w4r = `<svg viewbox="0 0 18 18"><polygon class="ql-stroke" points="7 11 9 13 11 11 7 11"/><polygon class="ql-stroke" points="7 7 9 5 11 7 7 7"/></svg>`;
var T4r = 0;
function E4r(arg1, arg2) {
  arg1.setAttribute(arg2, `${arg1.getAttribute(arg2) !== `true`}`);
}

var g$ = class {
  constructor(arg1) {
    this.select = arg1;
    this.container = document.createElement(`span`);
    this.buildPicker();
    this.select.style.display = `none`;
    this.select.parentNode.insertBefore(this.container, this.select);
    this.label.addEventListener(`mousedown`, () => {
      this.togglePicker();
    });
    this.label.addEventListener(`keydown`, (arg12) => {
      switch (arg12.key) {
        case `Enter`:
          this.togglePicker();
          break;
        case `Escape`:
          (this.escape(), arg12.preventDefault());
      }
    });
    this.select.addEventListener(`change`, this.update.bind(this));
  }
  togglePicker() {
    this.container.classList.toggle(`ql-expanded`);
    E4r(this.label, `aria-expanded`);
    E4r(this.options, `aria-hidden`);
  }
  buildItem(arg1) {
    let result = document.createElement(`span`);
    result.tabIndex = `0`;
    result.setAttribute(`role`, `button`);
    result.classList.add(`ql-picker-item`);
    let attribute = arg1.getAttribute(`value`);
    attribute && result.setAttribute(`data-value`, attribute);
    arg1.textContent && result.setAttribute(`data-label`, arg1.textContent);
    result.addEventListener(`click`, () => {
      this.selectItem(result, true);
    });
    result.addEventListener(`keydown`, (arg12) => {
      switch (arg12.key) {
        case `Enter`:
          (this.selectItem(result, true), arg12.preventDefault());
          break;
        case `Escape`:
          (this.escape(), arg12.preventDefault());
      }
    });
    return result;
  }
  buildLabel() {
    let result = document.createElement(`span`);
    result.classList.add(`ql-picker-label`);
    result.innerHTML = w4r;
    result.tabIndex = `0`;
    result.setAttribute(`role`, `button`);
    result.setAttribute(`aria-expanded`, `false`);
    this.container.appendChild(result);
    return result;
  }
  buildOptions() {
    let result = document.createElement(`span`);
    result.classList.add(`ql-picker-options`);
    result.setAttribute(`aria-hidden`, `true`);
    result.tabIndex = `-1`;
    result.id = `ql-picker-options-${T4r}`;
    T4r += 1;
    this.label.setAttribute(`aria-controls`, result.id);
    this.options = result;
    Array.from(this.select.options).forEach((item) => {
      let result2 = this.buildItem(item);
      result.appendChild(result2);
      item.selected === true && this.selectItem(result2);
    });
    this.container.appendChild(result);
  }
  buildPicker() {
    Array.from(this.select.attributes).forEach((item) => {
      this.container.setAttribute(item.name, item.value);
    });
    this.container.classList.add(`ql-picker`);
    this.label = this.buildLabel();
    this.buildOptions();
  }
  escape() {
    this.close();
    setTimeout(() => this.label.focus(), 1);
  }
  close() {
    this.container.classList.remove(`ql-expanded`);
    this.label.setAttribute(`aria-expanded`, `false`);
    this.options.setAttribute(`aria-hidden`, `true`);
  }
  selectItem(arg1) {
    let value = arguments.length > 1 && arguments[1] !== void 0 && arguments[1],
      result = this.container.querySelector(`.ql-selected`);
    arg1 !== result &&
      (result?.classList.remove(`ql-selected`),
      arg1 != null &&
        (arg1.classList.add(`ql-selected`),
        (this.select.selectedIndex = Array.from(arg1.parentNode.children).indexOf(arg1)),
        arg1.hasAttribute(`data-value`)
          ? this.label.setAttribute(`data-value`, arg1.getAttribute(`data-value`))
          : this.label.removeAttribute(`data-value`),
        arg1.hasAttribute(`data-label`)
          ? this.label.setAttribute(`data-label`, arg1.getAttribute(`data-label`))
          : this.label.removeAttribute(`data-label`),
        value && (this.select.dispatchEvent(new Event(`change`)), this.close())));
  }
  update() {
    let value;
    if (this.select.selectedIndex > -1) {
      let value3 =
        this.container.querySelector(`.ql-picker-options`).children[this.select.selectedIndex];
      value = this.select.options[this.select.selectedIndex];
      this.selectItem(value3);
    } else this.selectItem(null);
    let value2 = value != null && value !== this.select.querySelector(`option[selected]`);
    this.label.classList.toggle(`ql-active`, value2);
  }
};
var D4r = class extends g$ {
  constructor(arg1, arg2) {
    super(arg1);
    this.label.innerHTML = arg2;
    this.container.classList.add(`ql-color-picker`);
    Array.from(this.container.querySelectorAll(`.ql-picker-item`))
      .slice(0, 7)
      .forEach((item) => {
        item.classList.add(`ql-primary`);
      });
  }
  buildItem(arg1) {
    let result = super.buildItem(arg1);
    result.style.backgroundColor = arg1.getAttribute(`value`) || ``;
    return result;
  }
  selectItem(arg1, arg2) {
    super.selectItem(arg1, arg2);
    let result = this.label.querySelector(`.ql-color-label`),
      value = (arg1 && arg1.getAttribute(`data-value`)) || ``;
    result && (result.tagName === `line` ? (result.style.stroke = value) : (result.style.fill = value));
  }
};
var O4r = class extends g$ {
  constructor(arg1, arg2) {
    super(arg1);
    this.container.classList.add(`ql-icon-picker`);
    Array.from(this.container.querySelectorAll(`.ql-picker-item`)).forEach((item) => {
      item.innerHTML = arg2[item.getAttribute(`data-value`) || ``];
    });
    this.defaultItem = this.container.querySelector(`.ql-selected`);
    this.selectItem(this.defaultItem);
  }
  selectItem(arg1, arg2) {
    super.selectItem(arg1, arg2);
    let value = arg1 || this.defaultItem;
    if (value != null) {
      if (this.label.innerHTML === value.innerHTML) return;
      this.label.innerHTML = value.innerHTML;
    }
  }
};
var k4r = (arg1) => {
  let { overflowY } = getComputedStyle(arg1, null);
  return overflowY !== `visible` && overflowY !== `clip`;
};
var A4r = class {
  constructor(arg1, arg2) {
    this.quill = arg1;
    this.boundsContainer = arg2 || document.body;
    this.root = arg1.addContainer(`ql-tooltip`);
    this.root.innerHTML = this.constructor.TEMPLATE;
    k4r(this.quill.root) &&
      this.quill.root.addEventListener(`scroll`, () => {
        this.root.style.marginTop = `${-1 * this.quill.root.scrollTop}px`;
      });
    this.hide();
  }
  hide() {
    this.root.classList.add(`ql-hidden`);
  }
  position(arg1) {
    let value = arg1.left + arg1.width / 2 - this.root.offsetWidth / 2,
      value2 = arg1.bottom + this.quill.root.scrollTop;
    this.root.style.left = `${value}px`;
    this.root.style.top = `${value2}px`;
    this.root.classList.remove(`ql-flip`);
    let boundingClientRect = this.boundsContainer.getBoundingClientRect(),
      boundingClientRect2 = this.root.getBoundingClientRect(),
      number = 0;
    if (
      (boundingClientRect2.right > boundingClientRect.right &&
        ((number = boundingClientRect.right - boundingClientRect2.right),
        (this.root.style.left = `${value + number}px`)),
      boundingClientRect2.left < boundingClientRect.left &&
        ((number = boundingClientRect.left - boundingClientRect2.left),
        (this.root.style.left = `${value + number}px`)),
      boundingClientRect2.bottom > boundingClientRect.bottom)
    ) {
      let value3 = boundingClientRect2.bottom - boundingClientRect2.top,
        value4 = arg1.bottom - arg1.top + value3;
      this.root.style.top = `${value2 - value4}px`;
      this.root.classList.add(`ql-flip`);
    }
    return number;
  }
  show() {
    this.root.classList.remove(`ql-editing`);
    this.root.classList.remove(`ql-hidden`);
  }
};
var j4r = [false, `center`, `right`, `justify`];
var M4r =
  `#000000.#e60000.#ff9900.#ffff00.#008a00.#0066cc.#9933ff.#ffffff.#facccc.#ffebcc.#ffffcc.#cce8cc.#cce0f5.#ebd6ff.#bbbbbb.#f06666.#ffc266.#ffff66.#66b966.#66a3e0.#c285ff.#888888.#a10000.#b26b00.#b2b200.#006100.#0047b2.#6b24b2.#444444.#5c0000.#663d00.#666600.#003700.#002966.#3d1466`.split(
    `.`,
  );
var N4r = [false, `serif`, `monospace`];
var P4r = [`1`, `2`, `3`, false];
var F4r = [`small`, false, `large`, `huge`];
var _$ = class extends UQ {
  constructor(arg1, arg2) {
    super(arg1, arg2);
    let handleAction = (arg12) => {
      document.body.contains(arg1.root)
        ? (this.tooltip != null &&
            !this.tooltip.root.contains(arg12.target) &&
            document.activeElement !== this.tooltip.textbox &&
            !this.quill.hasFocus() &&
            this.tooltip.hide(),
          this.pickers != null &&
            this.pickers.forEach((item) => {
              item.container.contains(arg12.target) || item.close();
            }))
        : document.body.removeEventListener(`click`, handleAction);
    };
    arg1.emitter.listenDOM(`click`, document.body, handleAction);
  }
  addModule(arg1) {
    let result = super.addModule(arg1);
    arg1 === `toolbar` && this.extendToolbar(result);
    return result;
  }
  buildButtons(arg1, arg2) {
    Array.from(arg1).forEach((item) => {
      (item.getAttribute(`class`) || ``).split(/\s+/).forEach((item2) => {
        if (item2.startsWith(`ql-`) && ((item2 = item2.slice(3)), arg2[item2] != null)) {
          if (item2 === `direction`) item.innerHTML = arg2[item2][``] + arg2[item2].rtl;
          else if (typeof arg2[item2] == `string`) item.innerHTML = arg2[item2];
          else {
            let value = item.value || ``;
            value != null && arg2[item2][value] && (item.innerHTML = arg2[item2][value]);
          }
        }
      });
    });
  }
  buildPickers(arg1, arg2) {
    this.pickers = Array.from(arg1).map((item) => {
      if (
        item.classList.contains(`ql-align`) &&
        (item.querySelector(`option`) ?? v$(item, j4r), typeof arg2.align == `object`)
      )
        return new O4r(item, arg2.align);
      if (item.classList.contains(`ql-background`) || item.classList.contains(`ql-color`)) {
        let value = item.classList.contains(`ql-background`) ? `background` : `color`;
        item.querySelector(`option`) ?? v$(item, M4r, value === `background` ? `#ffffff` : `#000000`);
        return new D4r(item, arg2[value]);
      }
      item.querySelector(`option`) ??
        (item.classList.contains(`ql-font`)
          ? v$(item, N4r)
          : item.classList.contains(`ql-header`)
            ? v$(item, P4r)
            : item.classList.contains(`ql-size`) && v$(item, F4r));
      return new g$(item);
    });
    this.quill.on(LQ.events.EDITOR_CHANGE, () => {
      this.pickers.forEach((item) => {
        item.update();
      });
    });
  }
};
_$.DEFAULTS = uQ({}, UQ.DEFAULTS, {
  modules: {
    toolbar: {
      handlers: {
        formula() {
          this.quill.theme.tooltip.edit(`formula`);
        },
        image() {
          let result = this.container.querySelector(`input.ql-image[type=file]`);
          result ??
            ((result = document.createElement(`input`)),
            result.setAttribute(`type`, `file`),
            result.setAttribute(`accept`, this.quill.uploader.options.mimetypes.join(`, `)),
            result.classList.add(`ql-image`),
            result.addEventListener(`change`, () => {
              let selection = this.quill.getSelection(true);
              this.quill.uploader.upload(selection, result.files);
              result.value = ``;
            }),
            this.container.appendChild(result));
          result.click();
        },
        video() {
          this.quill.theme.tooltip.edit(`video`);
        },
      },
    },
  },
});
var I4r = class extends A4r {
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.textbox = this.root.querySelector(`input[type="text"]`);
    this.listen();
  }
  listen() {
    this.textbox.addEventListener(`keydown`, (arg1) => {
      arg1.key === `Enter`
        ? (this.save(), arg1.preventDefault())
        : arg1.key === `Escape` && (this.cancel(), arg1.preventDefault());
    });
  }
  cancel() {
    this.hide();
    this.restoreFocus();
  }
  edit() {
    let value = arguments.length > 0 && arguments[0] !== void 0 ? arguments[0] : `link`,
      value2 = arguments.length > 1 && arguments[1] !== void 0 ? arguments[1] : null;
    if (
      (this.root.classList.remove(`ql-hidden`),
      this.root.classList.add(`ql-editing`),
      this.textbox == null)
    )
      return;
    value2 == null
      ? value !== this.root.getAttribute(`data-mode`) && (this.textbox.value = ``)
      : (this.textbox.value = value2);
    let bounds = this.quill.getBounds(this.quill.selection.savedRange);
    bounds != null && this.position(bounds);
    this.textbox.select();
    this.textbox.setAttribute(`placeholder`, this.textbox.getAttribute(`data-${value}`) || ``);
    this.root.setAttribute(`data-mode`, value);
  }
  restoreFocus() {
    this.quill.focus({
      preventScroll: true,
    });
  }
  save() {
    let { value } = this.textbox;
    switch (this.root.getAttribute(`data-mode`)) {
      case `link`: {
        let { scrollTop } = this.quill.root;
        this.linkRange
          ? (this.quill.formatText(this.linkRange, `link`, value, LQ.sources.USER),
            delete this.linkRange)
          : (this.restoreFocus(), this.quill.format(`link`, value, LQ.sources.USER));
        this.quill.root.scrollTop = scrollTop;
        break;
      }
      case `video`:
        value = L4r(value);
      case `formula`: {
        if (!value) break;
        let selection = this.quill.getSelection(true);
        if (selection != null) {
          let value2 = selection.index + selection.length;
          this.quill.insertEmbed(value2, this.root.getAttribute(`data-mode`), value, LQ.sources.USER);
          this.root.getAttribute(`data-mode`) === `formula` &&
            this.quill.insertText(value2 + 1, ` `, LQ.sources.USER);
          this.quill.setSelection(value2 + 2, LQ.sources.USER);
        }
        break;
      }
    }
    this.textbox.value = ``;
    this.hide();
  }
};
function L4r(arg1) {
  let value =
    arg1.match(/^(?:(https?):\/\/)?(?:(?:www|m)\.)?youtube\.com\/watch.*v=([a-zA-Z0-9_-]+)/) ||
    arg1.match(/^(?:(https?):\/\/)?(?:(?:www|m)\.)?youtu\.be\/([a-zA-Z0-9_-]+)/);
  return value
    ? `${value[1] || `https`}://www.youtube.com/embed/${value[2]}?showinfo=0`
    : (value = arg1.match(/^(?:(https?):\/\/)?(?:www\.)?vimeo\.com\/(\d+)/))
      ? `${value[1] || `https`}://player.vimeo.com/video/${value[2]}/`
      : arg1;
}

function v$(arg1, arg2) {
  let value = arguments.length > 2 && arguments[2] !== void 0 && arguments[2];
  arg2.forEach((item) => {
    let result = document.createElement(`option`);
    item === value
      ? result.setAttribute(`selected`, `selected`)
      : result.setAttribute(`value`, String(item));
    arg1.appendChild(result);
  });
}

var R4r = [
  [`bold`, `italic`, `link`],
  [
    {
      header: 1,
    },
    {
      header: 2,
    },
    `blockquote`,
  ],
];
var z4r = class extends I4r {
  static TEMPLATE = `<span class="ql-tooltip-arrow"></span><div class="ql-tooltip-editor"><input type="text" data-formula="e=mc^2" data-link="https://quilljs.com" data-video="Embed URL"><a class="ql-close"></a></div>`;
  constructor(arg1, arg2) {
    super(arg1, arg2);
    this.quill.on(LQ.events.EDITOR_CHANGE, (arg12, arg22, arg3, arg4) => {
      if (arg12 === LQ.events.SELECTION_CHANGE) {
        if (arg22 != null && arg22.length > 0 && arg4 === LQ.sources.USER) {
          this.show();
          this.root.style.left = `0px`;
          this.root.style.width = ``;
          this.root.style.width = `${this.root.offsetWidth}px`;
          let lines = this.quill.getLines(arg22.index, arg22.length);
          if (lines.length === 1) {
            let bounds = this.quill.getBounds(arg22);
            bounds != null && this.position(bounds);
          } else {
            let value = lines[lines.length - 1],
              index = this.quill.getIndex(value),
              result = Math.min(value.length() - 1, arg22.index + arg22.length - index),
              bounds = this.quill.getBounds(new RQ(index, result));
            bounds != null && this.position(bounds);
          }
        } else document.activeElement !== this.textbox && this.quill.hasFocus() && this.hide();
      }
    });
  }
  listen() {
    super.listen();
    this.root.querySelector(`.ql-close`).addEventListener(`click`, () => {
      this.root.classList.remove(`ql-editing`);
    });
    this.quill.on(LQ.events.SCROLL_OPTIMIZE, () => {
      setTimeout(() => {
        if (this.root.classList.contains(`ql-hidden`)) return;
        let selection = this.quill.getSelection();
        if (selection != null) {
          let bounds = this.quill.getBounds(selection);
          bounds != null && this.position(bounds);
        }
      }, 1);
    });
  }
  cancel() {
    this.show();
  }
  position(arg1) {
    let result = super.position(arg1),
      result2 = this.root.querySelector(`.ql-tooltip-arrow`);
    result2.style.marginLeft = ``;
    result !== 0 && (result2.style.marginLeft = `${-1 * result - result2.offsetWidth / 2}px`);
    return result;
  }
};
var B4r = class extends _$ {
  constructor(arg1, arg2) {
    arg2.modules.toolbar != null &&
      arg2.modules.toolbar.container == null &&
      (arg2.modules.toolbar.container = R4r);
    super(arg1, arg2);
    this.quill.container.classList.add(`ql-bubble`);
  }
  extendToolbar(arg1) {
    this.tooltip = new z4r(this.quill, this.options.bounds);
    arg1.container != null &&
      (this.tooltip.root.appendChild(arg1.container),
      this.buildButtons(arg1.container.querySelectorAll(`button`), h$),
      this.buildPickers(arg1.container.querySelectorAll(`select`), h$));
  }
};
B4r.DEFAULTS = uQ({}, _$.DEFAULTS, {
  modules: {
    toolbar: {
      handlers: {
        link(arg1) {
          arg1 ? this.quill.theme.tooltip.edit() : this.quill.format(`link`, false, qQ.sources.USER);
        },
      },
    },
  },
});
var V4r = [
  [
    {
      header: [`1`, `2`, `3`, false],
    },
  ],
  [`bold`, `italic`, `underline`, `link`],
  [
    {
      list: `ordered`,
    },
    {
      list: `bullet`,
    },
  ],
  [`clean`],
];
var H4r = class extends I4r {
  static TEMPLATE = `<a class="ql-preview" rel="noopener noreferrer" target="_blank" href="about:blank"></a><input type="text" data-formula="e=mc^2" data-link="https://quilljs.com" data-video="Embed URL"><a class="ql-action"></a><a class="ql-remove"></a>`;
  preview = this.root.querySelector(`a.ql-preview`);
  listen() {
    super.listen();
    this.root.querySelector(`a.ql-action`).addEventListener(`click`, (arg1) => {
      this.root.classList.contains(`ql-editing`)
        ? this.save()
        : this.edit(`link`, this.preview.textContent);
      arg1.preventDefault();
    });
    this.root.querySelector(`a.ql-remove`).addEventListener(`click`, (arg1) => {
      if (this.linkRange != null) {
        let linkRange = this.linkRange;
        this.restoreFocus();
        this.quill.formatText(linkRange, `link`, false, LQ.sources.USER);
        delete this.linkRange;
      }
      arg1.preventDefault();
      this.hide();
    });
    this.quill.on(LQ.events.SELECTION_CHANGE, (arg1, arg2, arg3) => {
      if (arg1 != null) {
        if (arg1.length === 0 && arg3 === LQ.sources.USER) {
          let [value, value2] = this.quill.scroll.descendant(o$, arg1.index);
          if (value != null) {
            this.linkRange = new RQ(arg1.index - value2, value.length());
            let result = o$.formats(value.domNode);
            this.preview.textContent = result;
            this.preview.setAttribute(`href`, result);
            this.show();
            let bounds = this.quill.getBounds(this.linkRange);
            bounds != null && this.position(bounds);
            return;
          }
        } else delete this.linkRange;
        this.hide();
      }
    });
  }
  show() {
    super.show();
    this.root.removeAttribute(`data-mode`);
  }
};
var U4r = class extends _$ {
  constructor(arg1, arg2) {
    arg2.modules.toolbar != null &&
      arg2.modules.toolbar.container == null &&
      (arg2.modules.toolbar.container = V4r);
    super(arg1, arg2);
    this.quill.container.classList.add(`ql-snow`);
  }
  extendToolbar(arg1) {
    arg1.container != null &&
      (arg1.container.classList.add(`ql-snow`),
      this.buildButtons(arg1.container.querySelectorAll(`button`), h$),
      this.buildPickers(arg1.container.querySelectorAll(`select`), h$),
      (this.tooltip = new H4r(this.quill, this.options.bounds)),
      arg1.container.querySelector(`.ql-link`) &&
        this.quill.keyboard.addBinding(
          {
            key: `k`,
            shortKey: true,
          },
          (arg12, arg2) => {
            arg1.handlers.link.call(arg1, !arg2.format.link);
          },
        ));
  }
};
((U4r.DEFAULTS = uQ({}, _$.DEFAULTS, {
  modules: {
    toolbar: {
      handlers: {
        link(arg1) {
          if (arg1) {
            let selection = this.quill.getSelection();
            if (selection == null || selection.length === 0) return;
            let text = this.quill.getText(selection);
            /^\S+@\S+\.\S+$/.test(text) && text.indexOf(`mailto:`) !== 0 && (text = `mailto:${text}`);
            let { tooltip } = this.quill.theme;
            tooltip.edit(`link`, text);
          } else this.quill.format(`link`, false, qQ.sources.USER);
        },
      },
    },
  },
})),
  G2r.register(
    {
      "attributors/attribute/direction": Iyr,
      "attributors/class/align": Dyr,
      "attributors/class/background": Myr,
      "attributors/class/color": Ayr,
      "attributors/class/direction": Lyr,
      "attributors/class/font": Byr,
      "attributors/class/size": Hyr,
      "attributors/style/align": Oyr,
      "attributors/style/background": Nyr,
      "attributors/style/color": jyr,
      "attributors/style/direction": Ryr,
      "attributors/style/font": Vyr,
      "attributors/style/size": Uyr,
    },
    true,
  ),
  G2r.register(
    {
      "formats/align": Dyr,
      "formats/direction": Lyr,
      "formats/indent": K2r,
      "formats/background": Nyr,
      "formats/color": jyr,
      "formats/font": Byr,
      "formats/size": Hyr,
      "formats/blockquote": q2r,
      "formats/code-block": QQ,
      "formats/header": J2r,
      "formats/list": a$,
      "formats/bold": Y2r,
      "formats/code": Pyr,
      "formats/italic": X2r,
      "formats/link": o$,
      "formats/script": Q2r,
      "formats/strike": $2r,
      "formats/underline": e4r,
      "formats/formula": t4r,
      "formats/image": r4r,
      "formats/video": a4r,
      "modules/syntax": s4r,
      "modules/table": l4r,
      "modules/toolbar": d4r,
      "themes/bubble": B4r,
      "themes/snow": U4r,
      "ui/icons": h$,
      "ui/picker": g$,
      "ui/icon-picker": O4r,
      "ui/color-picker": D4r,
      "ui/tooltip": A4r,
    },
    true,
  ));
var W4r = G2r;
var G4r = class {
  constructor(arg1) {
    this.stale = true;
    this.fontFamily = void 0;
    this.fontSize = void 0;
    this.fontWeight = void 0;
    this.fontStyle = void 0;
    this.lineHeight = void 0;
    this.baseline = 0;
    this.line = document.createElement(`div`);
    this.line.style.position = `absolute`;
    this.line.style.visibility = `hidden`;
    this.line.style.pointerEvents = `none`;
    this.marker = document.createElement(`span`);
    this.marker.style.display = `inline-block`;
    this.marker.style.width = `0`;
    this.marker.style.height = `0`;
    this.marker.style.verticalAlign = `baseline`;
    this.line.appendChild(this.marker);
    arg1.appendChild(this.line);
  }
  invalidate() {
    this.stale = true;
  }
  destroy() {
    this.line.parentElement?.removeChild(this.line);
  }
  measure(arg1) {
    if (
      this.stale ||
      arg1.fontFamily !== this.fontFamily ||
      arg1.fontSize !== this.fontSize ||
      arg1.fontWeight !== this.fontWeight ||
      arg1.fontStyle !== this.fontStyle ||
      arg1.lineHeight !== this.lineHeight
    ) {
      this.stale = false;
      this.fontFamily = arg1.fontFamily;
      this.fontSize = arg1.fontSize;
      this.fontWeight = arg1.fontWeight;
      this.fontStyle = arg1.fontStyle;
      this.lineHeight = arg1.lineHeight;
      let style = this.line.style;
      style.fontFamily = arg1.fontFamily ?? ``;
      style.fontSize = arg1.fontSize ?? ``;
      style.fontWeight = arg1.fontWeight ?? ``;
      style.fontStyle = arg1.fontStyle ?? ``;
      style.lineHeight = arg1.lineHeight ?? ``;
      this.baseline = this.marker.getBoundingClientRect().top - this.line.getBoundingClientRect().top;
    }
    return this.baseline;
  }
};
var K4r = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.active = true;
    this.handleClickOutside = (arg12) => {
      this.element.contains(arg12.target) || this.destroy();
    };
    this.handleViewportChange = () => {
      this.updateSize();
    };
    this.handleFontsLoaded = () => {
      this.baselineProbe.invalidate();
      this.updateSize();
    };
    this.sceneManager = arg1;
    this.target = arg3;
    this.element = arg4;
    arg4.style.position = `absolute`;
    arg4.style.transformOrigin = `top left`;
    arg4.style.setProperty(`-webkit-font-smoothing`, `antialiased`);
    arg4.style.border = `none`;
    arg4.style.outline = `none`;
    arg4.style.boxShadow = `none`;
    arg4.style.background = `none`;
    arg4.style.fontOpticalSizing = `none`;
    arg4.style.fontKerning = `normal`;
    arg4.style.pointerEvents = `auto`;
    arg4.style.cursor = `text`;
    arg2.appendChild(arg4);
    this.baselineProbe = new G4r(arg2);
    this.originalUndoSnapshot = arg1.scenegraph.beginUpdate();
    arg3.onEnter(this.originalUndoSnapshot);
    arg4.classList.add(`notranslate`);
    arg4.setAttribute(`translate`, `no`);
    arg4.addEventListener(`wheel`, (arg12) => {
      arg12.preventDefault();
    });
    arg4.addEventListener(`pointerdown`, (arg12) => {
      arg12.button === 0 && this.textSurface().setPointerCapture(arg12.pointerId);
    });
    arg4.addEventListener(`keydown`, (arg12) => {
      arg12.isComposing ||
        arg12.keyCode === h7.Process ||
        (arg12.key === `Enter` && this.isEnterCommit(arg12)
          ? (arg12.stopPropagation(), arg12.preventDefault(), this.target.onSubmit?.(), this.destroy())
          : arg12.key === `Escape` && (arg12.stopPropagation(), this.destroy()));
    });
    arg1.eventEmitter.on(`afterUpdate`, this.handleViewportChange);
    document.fonts.addEventListener(`loadingdone`, this.handleFontsLoaded);
  }
  mount() {
    this.updateSize();
    requestAnimationFrame(() => {
      this.element.parentElement &&
        (document.addEventListener(`mousedown`, this.handleClickOutside), this.focus());
    });
  }
  commitText(arg1) {
    let result = this.sceneManager.scenegraph.beginUpdate();
    this.target.setText(result, arg1);
    this.sceneManager.scenegraph.commitBlock(result, {
      undo: false,
    });
    this.updateSize();
  }
  destroy() {
    this.active &&
      ((this.active = false),
      this.sceneManager.textEditorManager.finishTextEditing(),
      this.element.parentElement?.removeChild(this.element),
      this.baselineProbe.destroy(),
      document.removeEventListener(`mousedown`, this.handleClickOutside),
      this.sceneManager.eventEmitter.off(`afterUpdate`, this.handleViewportChange),
      document.fonts.removeEventListener(`loadingdone`, this.handleFontsLoaded),
      this.target.onExit(this.originalUndoSnapshot),
      this.sceneManager.scenegraph.commitBlock(this.originalUndoSnapshot, {
        undo: true,
      }));
  }
  updateSize() {
    let overlayInfo = this.target.getOverlayInfo();
    if (!overlayInfo) {
      this.destroy();
      return;
    }
    this.applyTextSurfaceStyle(overlayInfo);
    let value = overlayInfo.lineBaseline - this.baselineProbe.measure(overlayInfo.style),
      transform = overlayInfo.transform;
    this.element.style.transform = `matrix(${transform.a}, ${transform.b}, ${transform.c}, ${transform.d}, ${transform.tx}, ${transform.ty}) translate(${overlayInfo.bounds.minX}px, ${overlayInfo.bounds.minY + value}px)`;
  }
};
var q4r = class extends K4r {
  constructor(arg1, arg2, arg3) {
    let result = document.createElement(`div`);
    result.style.height = `auto`;
    result.style.overflowWrap = `break-word`;
    result.style.whiteSpace = `pre-wrap`;
    result.style.display = `inline-block`;
    result.style.textAlign = `left`;
    result.style.fontWeight = `normal`;
    result.style.wordBreak = `keep-all`;
    let value = new W4r(result, {
      modules: {
        toolbar: false,
      },
      formats: [`text`],
    });
    value.root.style.outline = `none`;
    value.root.style.display = `flex`;
    value.root.style.flexDirection = `column`;
    super(arg1, arg2, arg3, result);
    this.commitQuillText = () => {
      let text2 = this.quill.getText();
      text2[text2.length - 1] ===
        `
` && (text2 = text2.slice(0, -1));
      this.commitText(text2);
    };
    this.quill = value;
    let text = arg3.getText();
    value.setText(text, `api`);
    value.setSelection(0, text.length);
    value.history.clear();
    value.on(`text-change`, this.commitQuillText);
    value.on(`composition-end`, this.commitQuillText);
    value.root.addEventListener(`input`, () => {
      if (value.composition.isComposing) {
        let text2 = ``,
          children = value.root.children;
        for (let number = 0; number < children.length; number++)
          (number !== 0 &&
            (text2 += `
`),
            (text2 += children[number].textContent ?? ``));
        this.commitText(text2);
      }
    });
  }
  focus() {
    this.quill.focus();
  }
  isEnterCommit(arg1) {
    return arg1.metaKey || arg1.ctrlKey;
  }
  textSurface() {
    return this.quill.root;
  }
  applyTextSurfaceStyle(arg1) {
    let root = this.quill.root;
    root.style.width = `${Math.ceil(arg1.bounds.width)}px`;
    root.style.height = `${Math.ceil(arg1.bounds.height)}px`;
    root.style.minWidth = this.target.getText() === `` ? `1px` : `auto`;
    Object.assign(root.style, arg1.style);
  }
};
var J4r = class extends K4r {
  constructor(arg1, arg2, arg3) {
    let result = document.createElement(`input`);
    result.type = `text`;
    result.style.padding = `0`;
    result.style.margin = `0`;
    super(arg1, arg2, arg3, result);
    this.canvas = null;
    this.handleCanvasPointerDown = (arg12) => {
      arg12.target === this.canvas && this.destroy();
    };
    this.input = result;
    this.measureElement = document.createElement(`span`);
    this.measureElement.style.position = `absolute`;
    this.measureElement.style.visibility = `hidden`;
    this.measureElement.style.pointerEvents = `none`;
    arg2.appendChild(this.measureElement);
    result.value = arg3.getText();
    let value = arg3.placeholder?.();
    value && (result.placeholder = value);
    arg3.finishOnBlur &&
      (result.addEventListener(`blur`, () => this.destroy()),
      (this.canvas = arg2.closest(`[data-pencil-canvas-container]`)),
      this.canvas?.addEventListener(`pointerdown`, this.handleCanvasPointerDown, true));
    result.addEventListener(`input`, () => {
      this.commitText(result.value);
    });
  }
  destroy() {
    this.canvas?.removeEventListener(`pointerdown`, this.handleCanvasPointerDown, true);
    super.destroy();
    this.measureElement.parentElement?.removeChild(this.measureElement);
  }
  focus() {
    this.input.focus();
    this.input.select();
  }
  isEnterCommit() {
    return true;
  }
  textSurface() {
    return this.input;
  }
  applyTextSurfaceStyle(arg1) {
    Object.assign(this.input.style, arg1.style);
    let style = this.measureElement.style;
    style.fontFamily = arg1.style.fontFamily ?? ``;
    style.fontSize = arg1.style.fontSize ?? ``;
    style.fontWeight = arg1.style.fontWeight ?? ``;
    style.fontStyle = arg1.style.fontStyle ?? ``;
    style.letterSpacing = arg1.style.letterSpacing ?? ``;
    style.paddingLeft = arg1.style.paddingLeft ?? ``;
    style.paddingRight = arg1.style.paddingRight ?? ``;
    style.boxSizing = arg1.style.boxSizing ?? ``;
    style.whiteSpace = `pre`;
    this.measureElement.textContent = this.input.value || this.input.placeholder;
    this.input.style.width = `${this.measureElement.offsetWidth}px`;
    this.input.style.height = `${Math.ceil(arg1.bounds.height)}px`;
  }
};

export { EditorToaster, J4r, SnapshotExportDialog, q4r };
