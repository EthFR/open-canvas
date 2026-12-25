import { Logger, d4 } from "../runtime.js";

var billingManagerLogger = new Logger(`pencil-editor:billing-manager`);
async function $Ie(arg1) {
  try {
    return (await arg1.request(`get-current-workspace`))?.organizationId;
  } catch {
    return;
  }
}

var eLe = class {
  constructor(arg1) {
    this.options = arg1;
  }
  consume(arg1) {
    return d4(this.request(`usage-consume`, arg1), this.options.signal);
  }
  status(arg1) {
    return d4(this.request(`usage-status`, arg1), this.options.signal);
  }
  async request(arg1, arg2) {
    let value;
    try {
      value = await $Ie(this.options.ipc);
      let value2 = await this.options.sendAPIRequest(`POST`, arg1, {
        organizationId: value,
        featureKey: arg2,
        timeZone: Intl.DateTimeFormat().resolvedOptions().timeZone,
      });
      return {
        allowed: value2.allowed !== false,
        limit: typeof value2.limit == `number` ? value2.limit : void 0,
        remaining: typeof value2.remaining == `number` ? value2.remaining : void 0,
        upgradeUrl: value2.upgradeUrl ?? value2.manageUrl,
        organizationId: value,
      };
    } catch (error) {
      billingManagerLogger.warn(
        `[billing] ${arg2} usage check failed for org ${value ?? `<none>`}; allowing (fail-open)`,
        error,
      );
      return {
        allowed: true,
      };
    }
  }
};
function f4(arg1, arg2) {
  let value = arg2 && arg2.cache ? arg2.cache : uLe,
    value2 = arg2 && arg2.serializer ? arg2.serializer : cLe;
  return (arg2 && arg2.strategy ? arg2.strategy : aLe)(arg1, {
    cache: value,
    serializer: value2,
  });
}

function tLe(arg1) {
  return arg1 == null || typeof arg1 == `number` || typeof arg1 == `boolean`;
}

function nLe(arg1, arg2, arg3, arg4) {
  let value = tLe(arg4) ? arg4 : arg3(arg4),
    result = arg2.get(value);
  result === void 0 && ((result = arg1.call(this, arg4)), arg2.set(value, result));
  return result;
}

function rLe(arg1, arg2, arg3) {
  let result = Array.prototype.slice.call(arguments, 3),
    descriptor = arg3(result),
    result2 = arg2.get(descriptor);
  result2 === void 0 && ((result2 = arg1.apply(this, result)), arg2.set(descriptor, result2));
  return result2;
}

function iLe(arg1, arg2, arg3, arg4, arg5) {
  return arg3.bind(arg2, arg1, arg4, arg5);
}

function aLe(arg1, arg2) {
  let value = arg1.length === 1 ? nLe : rLe;
  return iLe(arg1, this, value, arg2.cache.create(), arg2.serializer);
}

function oLe(arg1, arg2) {
  return iLe(arg1, this, rLe, arg2.cache.create(), arg2.serializer);
}

function sLe(arg1, arg2) {
  return iLe(arg1, this, nLe, arg2.cache.create(), arg2.serializer);
}

var cLe = function () {
  return JSON.stringify(arguments);
};
var lLe = class {
  constructor() {
    this.cache = Object.create(null);
  }
  get(arg1) {
    return this.cache[arg1];
  }
  set(arg1, arg2) {
    this.cache[arg1] = arg2;
  }
};
var uLe = {
  create: function () {
    return new lLe();
  },
};
var p4 = {
  variadic: oLe,
  monadic: sLe,
};
var dLe =
  /(?:[Eec]{1,6}|G{1,5}|[Qq]{1,5}|(?:[yYur]+|U{1,5})|[ML]{1,5}|d{1,2}|D{1,3}|F{1}|[abB]{1,5}|[hkHK]{1,2}|w{1,2}|W{1}|m{1,2}|s{1,2}|[zZOvVxX]{1,4})(?=([^']*'[^']*')*[^']*$)/g;
function fLe(arg1) {
  let options = {};
  arg1.replace(dLe, (arg12) => {
    let value = arg12.length;
    switch (arg12[0]) {
      case `G`:
        options.era = value === 4 ? `long` : value === 5 ? `narrow` : `short`;
        break;
      case `y`:
        options.year = value === 2 ? `2-digit` : `numeric`;
        break;
      case `Y`:
      case `u`:
      case `U`:
      case `r`:
        throw RangeError("`Y/u/U/r` (year) patterns are not supported, use `y` instead");
      case `q`:
      case `Q`:
        throw RangeError("`q/Q` (quarter) patterns are not supported");
      case `M`:
      case `L`:
        options.month = [`numeric`, `2-digit`, `short`, `long`, `narrow`][value - 1];
        break;
      case `w`:
      case `W`:
        throw RangeError("`w/W` (week) patterns are not supported");
      case `d`:
        options.day = [`numeric`, `2-digit`][value - 1];
        break;
      case `D`:
      case `F`:
      case `g`:
        throw RangeError("`D/F/g` (day) patterns are not supported, use `d` instead");
      case `E`:
        options.weekday = value === 4 ? `long` : value === 5 ? `narrow` : `short`;
        break;
      case `e`:
        if (value < 4) throw RangeError("`e..eee` (weekday) patterns are not supported");
        options.weekday = [`short`, `long`, `narrow`, `short`][value - 3];
        break;
      case `c`:
        if (value < 4) throw RangeError("`c..ccc` (weekday) patterns are not supported");
        options.weekday = [`short`, `long`, `narrow`, `short`][value - 3];
        break;
      case `a`:
        options.hour12 = true;
        break;
      case `b`:
      case `B`:
        throw RangeError("`b/B` (period) patterns are not supported, use `a` instead");
      case `h`:
        ((options.hourCycle = `h12`), (options.hour = [`numeric`, `2-digit`][value - 1]));
        break;
      case `H`:
        ((options.hourCycle = `h23`), (options.hour = [`numeric`, `2-digit`][value - 1]));
        break;
      case `K`:
        ((options.hourCycle = `h11`), (options.hour = [`numeric`, `2-digit`][value - 1]));
        break;
      case `k`:
        ((options.hourCycle = `h24`), (options.hour = [`numeric`, `2-digit`][value - 1]));
        break;
      case `j`:
      case `J`:
      case `C`:
        throw RangeError("`j/J/C` (hour) patterns are not supported, use `h/H/K/k` instead");
      case `m`:
        options.minute = [`numeric`, `2-digit`][value - 1];
        break;
      case `s`:
        options.second = [`numeric`, `2-digit`][value - 1];
        break;
      case `S`:
      case `A`:
        throw RangeError("`S/A` (second) patterns are not supported, use `s` instead");
      case `z`:
        options.timeZoneName = value < 4 ? `short` : `long`;
        break;
      case `Z`:
      case `O`:
      case `v`:
      case `V`:
      case `X`:
      case `x`:
        throw RangeError("`Z/O/v/V/X/x` (timeZone) patterns are not supported, use `z` instead");
    }
    return ``;
  });
  return options;
}

var pLe = /[\t-\r \x85\u200E\u200F\u2028\u2029]/i;
function mLe(arg1) {
  if (arg1.length === 0) throw Error(`Number skeleton cannot be empty`);
  let result = arg1.split(pLe).filter((item) => item.length > 0),
    items = [];
  for (let value of result) {
    let result2 = value.split(`/`);
    if (result2.length === 0) throw Error(`Invalid number skeleton`);
    let [value2, ...value3] = result2;
    for (let value4 of value3) if (value4.length === 0) throw Error(`Invalid number skeleton`);
    items.push({
      stem: value2,
      options: value3,
    });
  }
  return items;
}

function hLe(arg1) {
  return arg1.replace(/^(.*?)-/, ``);
}

var gLe = /^\.(?:(0+)(\*)?|(#+)|(0+)(#+))$/g;
var _Le = /^(@+)?(\+|#+)?[rs]?$/g;
var vLe = /(\*)(0+)|(#+)(0+)|(0+)/g;
var yLe = /^(0+)$/;
function bLe(arg1) {
  let options = {};
  arg1[arg1.length - 1] === `r`
    ? (options.roundingPriority = `morePrecision`)
    : arg1[arg1.length - 1] === `s` && (options.roundingPriority = `lessPrecision`);
  arg1.replace(_Le, function (arg12, arg2, arg3) {
    typeof arg3 == `string`
      ? arg3 === `+`
        ? (options.minimumSignificantDigits = arg2.length)
        : arg2[0] === `#`
          ? (options.maximumSignificantDigits = arg2.length)
          : ((options.minimumSignificantDigits = arg2.length),
            (options.maximumSignificantDigits =
              arg2.length + (typeof arg3 == `string` ? arg3.length : 0)))
      : ((options.minimumSignificantDigits = arg2.length),
        (options.maximumSignificantDigits = arg2.length));
    return ``;
  });
  return options;
}

function xLe(arg1) {
  switch (arg1) {
    case `sign-auto`:
      return {
        signDisplay: `auto`,
      };
    case `sign-accounting`:
    case `()`:
      return {
        currencySign: `accounting`,
      };
    case `sign-always`:
    case `+!`:
      return {
        signDisplay: `always`,
      };
    case `sign-accounting-always`:
    case `()!`:
      return {
        signDisplay: `always`,
        currencySign: `accounting`,
      };
    case `sign-except-zero`:
    case `+?`:
      return {
        signDisplay: `exceptZero`,
      };
    case `sign-accounting-except-zero`:
    case `()?`:
      return {
        signDisplay: `exceptZero`,
        currencySign: `accounting`,
      };
    case `sign-never`:
    case `+_`:
      return {
        signDisplay: `never`,
      };
  }
}

function SLe(arg1) {
  let value;
  if (
    (arg1[0] === `E` && arg1[1] === `E`
      ? ((value = {
          notation: `engineering`,
        }),
        (arg1 = arg1.slice(2)))
      : arg1[0] === `E` &&
        ((value = {
          notation: `scientific`,
        }),
        (arg1 = arg1.slice(1))),
    value)
  ) {
    let result = arg1.slice(0, 2);
    if (
      (result === `+!`
        ? ((value.signDisplay = `always`), (arg1 = arg1.slice(2)))
        : result === `+?` && ((value.signDisplay = `exceptZero`), (arg1 = arg1.slice(2))),
      !yLe.test(arg1))
    )
      throw Error(`Malformed concise eng/scientific notation`);
    value.minimumIntegerDigits = arg1.length;
  }
  return value;
}

function CLe(arg1) {
  return xLe(arg1) || {};
}

function wLe(arg1) {
  let options = {};
  for (let value of arg1) {
    switch (value.stem) {
      case `percent`:
      case `%`:
        options.style = `percent`;
        continue;
      case `%x100`:
        ((options.style = `percent`), (options.scale = 100));
        continue;
      case `currency`:
        ((options.style = `currency`), (options.currency = value.options[0]));
        continue;
      case `group-off`:
      case `,_`:
        options.useGrouping = false;
        continue;
      case `precision-integer`:
      case `.`:
        options.maximumFractionDigits = 0;
        continue;
      case `measure-unit`:
      case `unit`:
        ((options.style = `unit`), (options.unit = hLe(value.options[0])));
        continue;
      case `compact-short`:
      case `K`:
        ((options.notation = `compact`), (options.compactDisplay = `short`));
        continue;
      case `compact-long`:
      case `KK`:
        ((options.notation = `compact`), (options.compactDisplay = `long`));
        continue;
      case `scientific`:
        options = {
          ...options,
          notation: `scientific`,
          ...value.options.reduce(
            (total, item) => ({
              ...total,
              ...CLe(item),
            }),
            {},
          ),
        };
        continue;
      case `engineering`:
        options = {
          ...options,
          notation: `engineering`,
          ...value.options.reduce(
            (total, item) => ({
              ...total,
              ...CLe(item),
            }),
            {},
          ),
        };
        continue;
      case `notation-simple`:
        options.notation = `standard`;
        continue;
      case `unit-width-narrow`:
        ((options.currencyDisplay = `narrowSymbol`), (options.unitDisplay = `narrow`));
        continue;
      case `unit-width-short`:
        ((options.currencyDisplay = `code`), (options.unitDisplay = `short`));
        continue;
      case `unit-width-full-name`:
        ((options.currencyDisplay = `name`), (options.unitDisplay = `long`));
        continue;
      case `unit-width-iso-code`:
        options.currencyDisplay = `symbol`;
        continue;
      case `scale`:
        options.scale = parseFloat(value.options[0]);
        continue;
      case `rounding-mode-floor`:
        options.roundingMode = `floor`;
        continue;
      case `rounding-mode-ceiling`:
        options.roundingMode = `ceil`;
        continue;
      case `rounding-mode-down`:
        options.roundingMode = `trunc`;
        continue;
      case `rounding-mode-up`:
        options.roundingMode = `expand`;
        continue;
      case `rounding-mode-half-even`:
        options.roundingMode = `halfEven`;
        continue;
      case `rounding-mode-half-down`:
        options.roundingMode = `halfTrunc`;
        continue;
      case `rounding-mode-half-up`:
        options.roundingMode = `halfExpand`;
        continue;
      case `integer-width`:
        if (value.options.length > 1)
          throw RangeError(`integer-width stems only accept a single optional option`);
        value.options[0].replace(vLe, function (arg12, arg2, arg3, arg4, arg5, arg6) {
          if (arg2) options.minimumIntegerDigits = arg3.length;
          else if (arg4 && arg5) throw Error(`We currently do not support maximum integer digits`);
          else if (arg6) throw Error(`We currently do not support exact integer digits`);
          return ``;
        });
        continue;
    }
    if (yLe.test(value.stem)) {
      options.minimumIntegerDigits = value.stem.length;
      continue;
    }
    if (gLe.test(value.stem)) {
      if (value.options.length > 1)
        throw RangeError(`Fraction-precision stems only accept a single optional option`);
      value.stem.replace(gLe, function (arg12, arg2, arg3, arg4, arg5, arg6) {
        arg3 === `*`
          ? (options.minimumFractionDigits = arg2.length)
          : arg4 && arg4[0] === `#`
            ? (options.maximumFractionDigits = arg4.length)
            : arg5 && arg6
              ? ((options.minimumFractionDigits = arg5.length),
                (options.maximumFractionDigits = arg5.length + arg6.length))
              : ((options.minimumFractionDigits = arg2.length),
                (options.maximumFractionDigits = arg2.length));
        return ``;
      });
      let value2 = value.options[0];
      value2 === `w`
        ? (options = {
            ...options,
            trailingZeroDisplay: `stripIfInteger`,
          })
        : value2 &&
          (options = {
            ...options,
            ...bLe(value2),
          });
      continue;
    }
    if (_Le.test(value.stem)) {
      options = {
        ...options,
        ...bLe(value.stem),
      };
      continue;
    }
    let result = xLe(value.stem);
    result &&
      (options = {
        ...options,
        ...result,
      });
    let result2 = SLe(value.stem);
    result2 &&
      (options = {
        ...options,
        ...result2,
      });
  }
  return options;
}

var TLe = (function (arg1) {
  arg1[(arg1.EXPECT_ARGUMENT_CLOSING_BRACE = 1)] = `EXPECT_ARGUMENT_CLOSING_BRACE`;
  arg1[(arg1.EMPTY_ARGUMENT = 2)] = `EMPTY_ARGUMENT`;
  arg1[(arg1.MALFORMED_ARGUMENT = 3)] = `MALFORMED_ARGUMENT`;
  arg1[(arg1.EXPECT_ARGUMENT_TYPE = 4)] = `EXPECT_ARGUMENT_TYPE`;
  arg1[(arg1.INVALID_ARGUMENT_TYPE = 5)] = `INVALID_ARGUMENT_TYPE`;
  arg1[(arg1.EXPECT_ARGUMENT_STYLE = 6)] = `EXPECT_ARGUMENT_STYLE`;
  arg1[(arg1.INVALID_NUMBER_SKELETON = 7)] = `INVALID_NUMBER_SKELETON`;
  arg1[(arg1.INVALID_DATE_TIME_SKELETON = 8)] = `INVALID_DATE_TIME_SKELETON`;
  arg1[(arg1.EXPECT_NUMBER_SKELETON = 9)] = `EXPECT_NUMBER_SKELETON`;
  arg1[(arg1.EXPECT_DATE_TIME_SKELETON = 10)] = `EXPECT_DATE_TIME_SKELETON`;
  arg1[(arg1.UNCLOSED_QUOTE_IN_ARGUMENT_STYLE = 11)] = `UNCLOSED_QUOTE_IN_ARGUMENT_STYLE`;
  arg1[(arg1.EXPECT_SELECT_ARGUMENT_OPTIONS = 12)] = `EXPECT_SELECT_ARGUMENT_OPTIONS`;
  arg1[(arg1.EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE = 13)] = `EXPECT_PLURAL_ARGUMENT_OFFSET_VALUE`;
  arg1[(arg1.INVALID_PLURAL_ARGUMENT_OFFSET_VALUE = 14)] = `INVALID_PLURAL_ARGUMENT_OFFSET_VALUE`;
  arg1[(arg1.EXPECT_SELECT_ARGUMENT_SELECTOR = 15)] = `EXPECT_SELECT_ARGUMENT_SELECTOR`;
  arg1[(arg1.EXPECT_PLURAL_ARGUMENT_SELECTOR = 16)] = `EXPECT_PLURAL_ARGUMENT_SELECTOR`;
  arg1[(arg1.EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT = 17)] =
    `EXPECT_SELECT_ARGUMENT_SELECTOR_FRAGMENT`;
  arg1[(arg1.EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT = 18)] =
    `EXPECT_PLURAL_ARGUMENT_SELECTOR_FRAGMENT`;
  arg1[(arg1.INVALID_PLURAL_ARGUMENT_SELECTOR = 19)] = `INVALID_PLURAL_ARGUMENT_SELECTOR`;
  arg1[(arg1.DUPLICATE_PLURAL_ARGUMENT_SELECTOR = 20)] = `DUPLICATE_PLURAL_ARGUMENT_SELECTOR`;
  arg1[(arg1.DUPLICATE_SELECT_ARGUMENT_SELECTOR = 21)] = `DUPLICATE_SELECT_ARGUMENT_SELECTOR`;
  arg1[(arg1.MISSING_OTHER_CLAUSE = 22)] = `MISSING_OTHER_CLAUSE`;
  arg1[(arg1.INVALID_TAG = 23)] = `INVALID_TAG`;
  arg1[(arg1.INVALID_TAG_NAME = 25)] = `INVALID_TAG_NAME`;
  arg1[(arg1.UNMATCHED_CLOSING_TAG = 26)] = `UNMATCHED_CLOSING_TAG`;
  arg1[(arg1.UNCLOSED_TAG = 27)] = `UNCLOSED_TAG`;
  return arg1;
})({});
var ELe = (function (arg1) {
  arg1[(arg1.literal = 0)] = `literal`;
  arg1[(arg1.argument = 1)] = `argument`;
  arg1[(arg1.number = 2)] = `number`;
  arg1[(arg1.date = 3)] = `date`;
  arg1[(arg1.time = 4)] = `time`;
  arg1[(arg1.select = 5)] = `select`;
  arg1[(arg1.plural = 6)] = `plural`;
  arg1[(arg1.pound = 7)] = `pound`;
  arg1[(arg1.tag = 8)] = `tag`;
  return arg1;
})({});
function DLe(arg1) {
  return arg1.type === 0;
}

function OLe(arg1) {
  return arg1.type === 1;
}

function kLe(arg1) {
  return arg1.type === 2;
}

function ALe(arg1) {
  return arg1.type === 3;
}

function jLe(arg1) {
  return arg1.type === 4;
}

function MLe(arg1) {
  return arg1.type === 5;
}

function NLe(arg1) {
  return arg1.type === 6;
}

function PLe(arg1) {
  return arg1.type === 7;
}

function FLe(arg1) {
  return arg1.type === 8;
}

function ILe(arg1) {
  return !!(arg1 && typeof arg1 == `object` && arg1.type === 0);
}

function LLe(arg1) {
  return !!(arg1 && typeof arg1 == `object` && arg1.type === 1);
}

var RLe = /[ \xA0\u1680\u2000-\u200A\u202F\u205F\u3000]/;
var zLe =
  /([^\t-\r -\/:-@\[-\^`\{-~\x85\xA0-\xA7\xA9\xAB\xAC\xAE\xB0\xB1\xB6\xBB\xBF\xD7\xF7\u1680\u2000-\u200A\u2010-\u2029\u202F-\u203E\u2041-\u2053\u2055-\u205F\u2190-\u245F\u2500-\u2775\u2794-\u2BFF\u2E00-\u2E7F\u3000-\u3003\u3008-\u3020\u3030\uFD3E\uFD3F\uFE45\uFE46]*)/g;
var m4 = {
  "001": [`H`, `h`],
  419: [`h`, `H`, `hB`, `hb`],
  AC: [`H`, `h`, `hb`, `hB`],
  AD: [`H`, `hB`],
  AE: [`h`, `hB`, `hb`, `H`],
  AF: [`H`, `hb`, `hB`, `h`],
  AG: [`h`, `hb`, `H`, `hB`],
  AI: [`H`, `h`, `hb`, `hB`],
  AL: [`h`, `H`, `hB`],
  AM: [`H`, `hB`],
  AO: [`H`, `hB`],
  AR: [`h`, `H`, `hB`, `hb`],
  AS: [`h`, `H`],
  AT: [`H`, `hB`],
  AU: [`h`, `hb`, `H`, `hB`],
  AW: [`H`, `hB`],
  AX: [`H`],
  AZ: [`H`, `hB`, `h`],
  BA: [`H`, `hB`, `h`],
  BB: [`h`, `hb`, `H`, `hB`],
  BD: [`h`, `hB`, `H`],
  BE: [`H`, `hB`],
  BF: [`H`, `hB`],
  BG: [`H`, `hB`, `h`],
  BH: [`h`, `hB`, `hb`, `H`],
  BI: [`H`, `h`],
  BJ: [`H`, `hB`],
  BL: [`H`, `hB`],
  BM: [`h`, `hb`, `H`, `hB`],
  BN: [`hb`, `hB`, `h`, `H`],
  BO: [`h`, `H`, `hB`, `hb`],
  BQ: [`H`],
  BR: [`H`, `hB`],
  BS: [`h`, `hb`, `H`, `hB`],
  BT: [`h`, `H`],
  BW: [`H`, `h`, `hb`, `hB`],
  BY: [`H`, `h`],
  BZ: [`H`, `h`, `hb`, `hB`],
  CA: [`h`, `hb`, `H`, `hB`],
  CC: [`H`, `h`, `hb`, `hB`],
  CD: [`hB`, `H`],
  CF: [`H`, `h`, `hB`],
  CG: [`H`, `hB`],
  CH: [`H`, `hB`, `h`],
  CI: [`H`, `hB`],
  CK: [`H`, `h`, `hb`, `hB`],
  CL: [`h`, `H`, `hB`, `hb`],
  CM: [`H`, `h`, `hB`],
  CN: [`H`, `hB`, `hb`, `h`],
  CO: [`h`, `H`, `hB`, `hb`],
  CP: [`H`],
  CR: [`h`, `H`, `hB`, `hb`],
  CU: [`h`, `H`, `hB`, `hb`],
  CV: [`H`, `hB`],
  CW: [`H`, `hB`],
  CX: [`H`, `h`, `hb`, `hB`],
  CY: [`h`, `H`, `hb`, `hB`],
  CZ: [`H`],
  DE: [`H`, `hB`],
  DG: [`H`, `h`, `hb`, `hB`],
  DJ: [`h`, `H`],
  DK: [`H`],
  DM: [`h`, `hb`, `H`, `hB`],
  DO: [`h`, `H`, `hB`, `hb`],
  DZ: [`h`, `hB`, `hb`, `H`],
  EA: [`H`, `h`, `hB`, `hb`],
  EC: [`h`, `H`, `hB`, `hb`],
  EE: [`H`, `hB`],
  EG: [`h`, `hB`, `hb`, `H`],
  EH: [`h`, `hB`, `hb`, `H`],
  ER: [`h`, `H`],
  ES: [`H`, `hB`, `h`, `hb`],
  ET: [`hB`, `hb`, `h`, `H`],
  FI: [`H`],
  FJ: [`h`, `hb`, `H`, `hB`],
  FK: [`H`, `h`, `hb`, `hB`],
  FM: [`h`, `hb`, `H`, `hB`],
  FO: [`H`, `h`],
  FR: [`H`, `hB`],
  GA: [`H`, `hB`],
  GB: [`H`, `h`, `hb`, `hB`],
  GD: [`h`, `hb`, `H`, `hB`],
  GE: [`H`, `hB`, `h`],
  GF: [`H`, `hB`],
  GG: [`H`, `h`, `hb`, `hB`],
  GH: [`h`, `H`],
  GI: [`H`, `h`, `hb`, `hB`],
  GL: [`H`, `h`],
  GM: [`h`, `hb`, `H`, `hB`],
  GN: [`H`, `hB`],
  GP: [`H`, `hB`],
  GQ: [`H`, `hB`, `h`, `hb`],
  GR: [`h`, `H`, `hb`, `hB`],
  GS: [`H`, `h`, `hb`, `hB`],
  GT: [`h`, `H`, `hB`, `hb`],
  GU: [`h`, `hb`, `H`, `hB`],
  GW: [`H`, `hB`],
  GY: [`h`, `hb`, `H`, `hB`],
  HK: [`h`, `hB`, `hb`, `H`],
  HN: [`h`, `H`, `hB`, `hb`],
  HR: [`H`, `hB`],
  HU: [`H`, `h`],
  IC: [`H`, `h`, `hB`, `hb`],
  ID: [`H`],
  IE: [`H`, `h`, `hb`, `hB`],
  IL: [`H`, `hB`],
  IM: [`H`, `h`, `hb`, `hB`],
  IN: [`h`, `H`],
  IO: [`H`, `h`, `hb`, `hB`],
  IQ: [`h`, `hB`, `hb`, `H`],
  IR: [`hB`, `H`],
  IS: [`H`],
  IT: [`H`, `hB`],
  JE: [`H`, `h`, `hb`, `hB`],
  JM: [`h`, `hb`, `H`, `hB`],
  JO: [`h`, `hB`, `hb`, `H`],
  JP: [`H`, `K`, `h`],
  KE: [`hB`, `hb`, `H`, `h`],
  KG: [`H`, `h`, `hB`, `hb`],
  KH: [`hB`, `h`, `H`, `hb`],
  KI: [`h`, `hb`, `H`, `hB`],
  KM: [`H`, `h`, `hB`, `hb`],
  KN: [`h`, `hb`, `H`, `hB`],
  KP: [`h`, `H`, `hB`, `hb`],
  KR: [`h`, `H`, `hB`, `hb`],
  KW: [`h`, `hB`, `hb`, `H`],
  KY: [`h`, `hb`, `H`, `hB`],
  KZ: [`H`, `hB`],
  LA: [`H`, `hb`, `hB`, `h`],
  LB: [`h`, `hB`, `hb`, `H`],
  LC: [`h`, `hb`, `H`, `hB`],
  LI: [`H`, `hB`, `h`],
  LK: [`H`, `h`, `hB`, `hb`],
  LR: [`h`, `hb`, `H`, `hB`],
  LS: [`h`, `H`],
  LT: [`H`, `h`, `hb`, `hB`],
  LU: [`H`, `h`, `hB`],
  LV: [`H`, `hB`, `hb`, `h`],
  LY: [`h`, `hB`, `hb`, `H`],
  MA: [`H`, `h`, `hB`, `hb`],
  MC: [`H`, `hB`],
  MD: [`H`, `hB`],
  ME: [`H`, `hB`, `h`],
  MF: [`H`, `hB`],
  MG: [`H`, `h`],
  MH: [`h`, `hb`, `H`, `hB`],
  MK: [`H`, `h`, `hb`, `hB`],
  ML: [`H`],
  MM: [`hB`, `hb`, `H`, `h`],
  MN: [`H`, `h`, `hb`, `hB`],
  MO: [`h`, `hB`, `hb`, `H`],
  MP: [`h`, `hb`, `H`, `hB`],
  MQ: [`H`, `hB`],
  MR: [`h`, `hB`, `hb`, `H`],
  MS: [`H`, `h`, `hb`, `hB`],
  MT: [`H`, `h`],
  MU: [`H`, `h`],
  MV: [`H`, `h`],
  MW: [`h`, `hb`, `H`, `hB`],
  MX: [`h`, `H`, `hB`, `hb`],
  MY: [`hb`, `hB`, `h`, `H`],
  MZ: [`H`, `hB`],
  NA: [`h`, `H`, `hB`, `hb`],
  NC: [`H`, `hB`],
  NE: [`H`],
  NF: [`H`, `h`, `hb`, `hB`],
  NG: [`H`, `h`, `hb`, `hB`],
  NI: [`h`, `H`, `hB`, `hb`],
  NL: [`H`, `hB`],
  NO: [`H`, `h`],
  NP: [`H`, `h`, `hB`],
  NR: [`H`, `h`, `hb`, `hB`],
  NU: [`H`, `h`, `hb`, `hB`],
  NZ: [`h`, `hb`, `H`, `hB`],
  OM: [`h`, `hB`, `hb`, `H`],
  PA: [`h`, `H`, `hB`, `hb`],
  PE: [`h`, `H`, `hB`, `hb`],
  PF: [`H`, `h`, `hB`],
  PG: [`h`, `H`],
  PH: [`h`, `hB`, `hb`, `H`],
  PK: [`h`, `hB`, `H`],
  PL: [`H`, `h`],
  PM: [`H`, `hB`],
  PN: [`H`, `h`, `hb`, `hB`],
  PR: [`h`, `H`, `hB`, `hb`],
  PS: [`h`, `hB`, `hb`, `H`],
  PT: [`H`, `hB`],
  PW: [`h`, `H`],
  PY: [`h`, `H`, `hB`, `hb`],
  QA: [`h`, `hB`, `hb`, `H`],
  RE: [`H`, `hB`],
  RO: [`H`, `hB`],
  RS: [`H`, `hB`, `h`],
  RU: [`H`],
  RW: [`H`, `h`],
  SA: [`h`, `hB`, `hb`, `H`],
  SB: [`h`, `hb`, `H`, `hB`],
  SC: [`H`, `h`, `hB`],
  SD: [`h`, `hB`, `hb`, `H`],
  SE: [`H`],
  SG: [`h`, `hb`, `H`, `hB`],
  SH: [`H`, `h`, `hb`, `hB`],
  SI: [`H`, `hB`],
  SJ: [`H`],
  SK: [`H`],
  SL: [`h`, `hb`, `H`, `hB`],
  SM: [`H`, `h`, `hB`],
  SN: [`H`, `h`, `hB`],
  SO: [`h`, `H`],
  SR: [`H`, `hB`],
  SS: [`h`, `hb`, `H`, `hB`],
  ST: [`H`, `hB`],
  SV: [`h`, `H`, `hB`, `hb`],
  SX: [`H`, `h`, `hb`, `hB`],
  SY: [`h`, `hB`, `hb`, `H`],
  SZ: [`h`, `hb`, `H`, `hB`],
  TA: [`H`, `h`, `hb`, `hB`],
  TC: [`h`, `hb`, `H`, `hB`],
  TD: [`h`, `H`, `hB`],
  TF: [`H`, `h`, `hB`],
  TG: [`H`, `hB`],
  TH: [`H`, `h`],
  TJ: [`H`, `h`],
  TL: [`H`, `hB`, `hb`, `h`],
  TM: [`H`, `h`],
  TN: [`h`, `hB`, `hb`, `H`],
  TO: [`h`, `H`],
  TR: [`H`, `hB`],
  TT: [`h`, `hb`, `H`, `hB`],
  TW: [`hB`, `hb`, `h`, `H`],
  TZ: [`hB`, `hb`, `H`, `h`],
  UA: [`H`, `hB`, `h`],
  UG: [`hB`, `hb`, `H`, `h`],
  UM: [`h`, `hb`, `H`, `hB`],
  US: [`h`, `hb`, `H`, `hB`],
  UY: [`h`, `H`, `hB`, `hb`],
  UZ: [`H`, `hB`, `h`],
  VA: [`H`, `h`, `hB`],
  VC: [`h`, `hb`, `H`, `hB`],
  VE: [`h`, `H`, `hB`, `hb`],
  VG: [`h`, `hb`, `H`, `hB`],
  VI: [`h`, `hb`, `H`, `hB`],
  VN: [`H`, `h`],
  VU: [`h`, `H`],
  WF: [`H`, `hB`],
  WS: [`h`, `H`],
  XK: [`H`, `hB`, `h`],
  YE: [`h`, `hB`, `hb`, `H`],
  YT: [`H`, `hB`],
  ZA: [`H`, `h`, `hb`, `hB`],
  ZM: [`h`, `hb`, `H`, `hB`],
  ZW: [`H`, `h`],
  "af-ZA": [`H`, `h`, `hB`, `hb`],
  "ar-001": [`h`, `hB`, `hb`, `H`],
  "ca-ES": [`H`, `h`, `hB`],
  "en-001": [`h`, `hb`, `H`, `hB`],
  "en-HK": [`h`, `hb`, `H`, `hB`],
  "en-IL": [`H`, `h`, `hb`, `hB`],
  "en-MY": [`h`, `hb`, `H`, `hB`],
  "es-BR": [`H`, `h`, `hB`, `hb`],
  "es-ES": [`H`, `h`, `hB`, `hb`],
  "es-GQ": [`H`, `h`, `hB`, `hb`],
  "fr-CA": [`H`, `h`, `hB`],
  "gl-ES": [`H`, `h`, `hB`],
  "gu-IN": [`hB`, `hb`, `h`, `H`],
  "hi-IN": [`hB`, `h`, `H`],
  "it-CH": [`H`, `h`, `hB`],
  "it-IT": [`H`, `h`, `hB`],
  "kn-IN": [`hB`, `h`, `H`],
  "ku-SY": [`H`, `hB`],
  "ml-IN": [`hB`, `h`, `H`],
  "mr-IN": [`hB`, `hb`, `h`, `H`],
  "pa-IN": [`hB`, `hb`, `h`, `H`],
  "ta-IN": [`hB`, `h`, `hb`, `H`],
  "te-IN": [`hB`, `h`, `H`],
  "zu-ZA": [`H`, `hB`, `hb`, `h`],
};
function BLe(arg1, arg2) {
  let text = ``;
  for (let number = 0; number < arg1.length; number++) {
    let result = arg1.charAt(number);
    if (result === `j`) {
      let number2 = 0;
      for (; number + 1 < arg1.length && arg1.charAt(number + 1) === result; ) (number2++, number++);
      let value = 1 + (number2 & 1),
        value2 = number2 < 2 ? 1 : 3 + (number2 >> 1),
        result2 = VLe(arg2);
      for ((result2 == `H` || result2 == `k`) && (value2 = 0); value2-- > 0; ) text += `a`;
      for (; value-- > 0; ) text = result2 + text;
    } else text += result === `J` ? `H` : result;
  }
  return text;
}

function VLe(arg1) {
  let hourCycle = arg1.hourCycle;
  if (hourCycle === void 0) {
    let value2 = arg1;
    hourCycle = value2.getHourCycles?.()[0] ?? value2.hourCycles?.[0];
  }
  if (hourCycle)
    switch (hourCycle) {
      case `h24`:
        return `k`;
      case `h23`:
        return `H`;
      case `h12`:
        return `h`;
      case `h11`:
        return `K`;
      default:
        throw Error(`Invalid hourCycle`);
    }
  let language = arg1.language,
    value;
  language !== `root` && (value = arg1.maximize().region);
  return (m4[`${language}-${value}`] ||
    m4[value || ``] ||
    m4[language || ``] ||
    m4[`${language}-001`] ||
    m4[`001`])[0].charAt(0);
}

var HLe = RegExp(`^${RLe.source}*`);
var ULe = RegExp(`${RLe.source}*$`);
function h4(arg1, arg2) {
  return {
    start: arg1,
    end: arg2,
  };
}

var WLe = !!Object.fromEntries;
var GLe = !!String.prototype.trimStart;
var KLe = !!String.prototype.trimEnd;
var qLe = WLe
  ? Object.fromEntries
  : function (arg1) {
      let options = {};
      for (let [value, value2] of arg1) options[value] = value2;
      return options;
    };
var JLe = GLe
  ? function (arg1) {
      return arg1.trimStart();
    }
  : function (arg1) {
      return arg1.replace(HLe, ``);
    };
var YLe = KLe
  ? function (arg1) {
      return arg1.trimEnd();
    }
  : function (arg1) {
      return arg1.replace(ULe, ``);
    };
var XLe = ZLe();
function ZLe() {
  try {
    let result = RegExp(`([^\\p{White_Space}\\p{Pattern_Syntax}]*)`, `yu`);
    if (result.exec(`a `)?.[1] === `a`) return result;
  } catch {}
  return zLe;
}

function QLe(arg1, arg2) {
  XLe.lastIndex = arg2;
  return XLe.exec(arg1)[1] ?? ``;
}

function $Le(arg1) {
  if (arg1.length === 0) return null;
  let number = 1,
    number2 = 1;
  for (let number3 = 0; number3 < arg1.length; ) {
    let result = arg1.charCodeAt(number3);
    switch (result) {
      case 35:
      case 39:
      case 60:
      case 123:
      case 125:
        return null;
    }
    if (result === 10) (number++, (number2 = 1), number3++);
    else if ((number2++, result >= 55296 && result <= 56319 && number3 + 1 < arg1.length)) {
      let result2 = arg1.charCodeAt(number3 + 1);
      number3 += result2 >= 56320 && result2 <= 57343 ? 2 : 1;
    } else number3++;
  }
  return {
    offset: arg1.length,
    line: number,
    column: number2,
  };
}

var eRe = class {
  constructor(arg1, value = {}) {
    this.message = arg1;
    this.position = {
      offset: 0,
      line: 1,
      column: 1,
    };
    this.ignoreTag = !!value.ignoreTag;
    this.locale = value.locale;
    this.requiresOtherClause = !!value.requiresOtherClause;
    this.shouldParseSkeletons = !!value.shouldParseSkeletons;
  }
  parse() {
    if (this.offset() !== 0) throw Error(`parser can only be used once`);
    if (this.message.length > 0) {
      let result = this.message.charCodeAt(0);
      if (result !== 35 && result !== 39 && result !== 60 && result !== 123 && result !== 125) {
        let result2 = $Le(this.message);
        if (result2) {
          let result3 = this.clonePosition();
          this.position = result2;
          return {
            val: [
              {
                type: 0,
                value: this.message,
                location: h4(result3, this.clonePosition()),
              },
            ],
            err: null,
          };
        }
      }
    }
    return this.parseMessage(0, ``, false);
  }
  parseMessage(arg1, arg2, arg3) {
    let items = [];
    for (; !this.isEOF(); ) {
      let result = this.char();
      if (result === 123) {
        let result2 = this.parseArgument(arg1, arg3);
        if (result2.err) return result2;
        items.push(result2.val);
      } else if (result === 125 && arg1 > 0) break;
      else if (result === 35 && (arg2 === `plural` || arg2 === `selectordinal`)) {
        let result2 = this.clonePosition();
        this.bump();
        items.push({
          type: 7,
          location: h4(result2, this.clonePosition()),
        });
      } else if (result === 60 && !this.ignoreTag && this.peek() === 47) {
        if (arg3) break;
        return this.error(26, h4(this.clonePosition(), this.clonePosition()));
      } else if (result === 60 && !this.ignoreTag && tRe(this.peek() || 0)) {
        let result2 = this.parseTag(arg1, arg2);
        if (result2.err) return result2;
        items.push(result2.val);
      } else {
        let result2 = this.parseLiteral(arg1, arg2);
        if (result2.err) return result2;
        items.push(result2.val);
      }
    }
    return {
      val: items,
      err: null,
    };
  }
  parseTag(arg1, arg2) {
    let result = this.clonePosition();
    this.bump();
    let result2 = this.parseTagName();
    if ((this.bumpSpace(), this.bumpIf(`/>`)))
      return {
        val: {
          type: 0,
          value: `<${result2}/>`,
          location: h4(result, this.clonePosition()),
        },
        err: null,
      };
    if (this.bumpIf(`>`)) {
      let result3 = this.parseMessage(arg1 + 1, arg2, true);
      if (result3.err) return result3;
      let val = result3.val,
        result4 = this.clonePosition();
      if (this.bumpIf(`</`)) {
        if (this.isEOF() || !tRe(this.char())) return this.error(23, h4(result4, this.clonePosition()));
        let result5 = this.clonePosition();
        return result2 === this.parseTagName()
          ? (this.bumpSpace(),
            this.bumpIf(`>`)
              ? {
                  val: {
                    type: 8,
                    value: result2,
                    children: val,
                    location: h4(result, this.clonePosition()),
                  },
                  err: null,
                }
              : this.error(23, h4(result4, this.clonePosition())))
          : this.error(26, h4(result5, this.clonePosition()));
      }
      return this.error(27, h4(result, this.clonePosition()));
    }
    return this.error(23, h4(result, this.clonePosition()));
  }
  parseTagName() {
    let result = this.offset();
    for (this.bump(); !this.isEOF() && rRe(this.char()); ) this.bump();
    return this.message.slice(result, this.offset());
  }
  parseLiteral(arg1, arg2) {
    let result = this.clonePosition(),
      text = ``;
    for (;;) {
      let result3 = this.tryParseQuote(arg2);
      if (result3) {
        text += result3;
        continue;
      }
      let result4 = this.tryParseUnquoted(arg1, arg2);
      if (result4) {
        text += result4;
        continue;
      }
      let result5 = this.tryParseLeftAngleBracket();
      if (result5) text += result5;
      else break;
    }
    let result2 = h4(result, this.clonePosition());
    return {
      val: {
        type: 0,
        value: text,
        location: result2,
      },
      err: null,
    };
  }
  tryParseLeftAngleBracket() {
    return !this.isEOF() && this.char() === 60 && (this.ignoreTag || !nRe(this.peek() || 0))
      ? (this.bump(), `<`)
      : null;
  }
  tryParseQuote(arg1) {
    if (this.isEOF() || this.char() !== 39) return null;
    switch (this.peek()) {
      case 39:
        return (this.bump(), this.bump(), `'`);
      case 123:
      case 60:
      case 62:
      case 125:
        break;
      case 35:
        if (arg1 === `plural` || arg1 === `selectordinal`) break;
        return null;
      default:
        return null;
    }
    this.bump();
    let items = [this.char()];
    for (this.bump(); !this.isEOF(); ) {
      let result = this.char();
      if (result === 39) {
        if (this.peek() === 39) (items.push(39), this.bump());
        else {
          this.bump();
          break;
        }
      } else items.push(result);
      this.bump();
    }
    return String.fromCodePoint(...items);
  }
  tryParseUnquoted(arg1, arg2) {
    if (this.isEOF()) return null;
    let result = this.char();
    return result === 60 ||
      result === 123 ||
      (result === 35 && (arg2 === `plural` || arg2 === `selectordinal`)) ||
      (result === 125 && arg1 > 0)
      ? null
      : (this.bump(), String.fromCodePoint(result));
  }
  parseArgument(arg1, arg2) {
    let result = this.clonePosition();
    if ((this.bump(), this.bumpSpace(), this.isEOF()))
      return this.error(1, h4(result, this.clonePosition()));
    if (this.char() === 125) return (this.bump(), this.error(2, h4(result, this.clonePosition())));
    let value = this.parseIdentifierIfPossible().value;
    if (!value) return this.error(3, h4(result, this.clonePosition()));
    if ((this.bumpSpace(), this.isEOF())) return this.error(1, h4(result, this.clonePosition()));
    switch (this.char()) {
      case 125:
        return (
          this.bump(),
          {
            val: {
              type: 1,
              value,
              location: h4(result, this.clonePosition()),
            },
            err: null,
          }
        );
      case 44:
        return (
          this.bump(),
          this.bumpSpace(),
          this.isEOF()
            ? this.error(1, h4(result, this.clonePosition()))
            : this.parseArgumentOptions(arg1, arg2, value, result)
        );
      default:
        return this.error(3, h4(result, this.clonePosition()));
    }
  }
  parseIdentifierIfPossible() {
    let result = this.clonePosition(),
      result2 = this.offset(),
      result3 = QLe(this.message, result2),
      value = result2 + result3.length;
    this.bumpTo(value);
    return {
      value: result3,
      location: h4(result, this.clonePosition()),
    };
  }
  parseArgumentOptions(arg1, arg2, arg3, arg4) {
    let result = this.clonePosition(),
      value = this.parseIdentifierIfPossible().value,
      result2 = this.clonePosition();
    switch (value) {
      case ``:
        return this.error(4, h4(result, result2));
      case `number`:
      case `date`:
      case `time`: {
        this.bumpSpace();
        let value2 = null;
        if (this.bumpIf(`,`)) {
          this.bumpSpace();
          let result5 = this.clonePosition(),
            result6 = this.parseSimpleArgStyleIfPossible();
          if (result6.err) return result6;
          let result7 = YLe(result6.val);
          if (result7.length === 0) return this.error(6, h4(this.clonePosition(), this.clonePosition()));
          value2 = {
            style: result7,
            styleLocation: h4(result5, this.clonePosition()),
          };
        }
        let result3 = this.tryParseArgumentClose(arg4);
        if (result3.err) return result3;
        let result4 = h4(arg4, this.clonePosition());
        if (value2 && value2.style.startsWith(`::`)) {
          let result5 = JLe(value2.style.slice(2));
          if (value === `number`) {
            let result6 = this.parseNumberSkeletonFromString(result5, value2.styleLocation);
            return result6.err
              ? result6
              : {
                  val: {
                    type: 2,
                    value: arg3,
                    location: result4,
                    style: result6.val,
                  },
                  err: null,
                };
          }
          {
            if (result5.length === 0) return this.error(10, result4);
            let value3 = result5;
            this.locale && (value3 = BLe(result5, this.locale));
            let options = {
              type: 1,
              pattern: value3,
              location: value2.styleLocation,
              parsedOptions: this.shouldParseSkeletons ? fLe(value3) : {},
            };
            return {
              val: {
                type: value === `date` ? 3 : 4,
                value: arg3,
                location: result4,
                style: options,
              },
              err: null,
            };
          }
        }
        return {
          val: {
            type: value === `number` ? 2 : value === `date` ? 3 : 4,
            value: arg3,
            location: result4,
            style: value2?.style ?? null,
          },
          err: null,
        };
      }
      case `plural`:
      case `selectordinal`:
      case `select`: {
        let result3 = this.clonePosition();
        if ((this.bumpSpace(), !this.bumpIf(`,`)))
          return this.error(
            12,
            h4(result3, {
              ...result3,
            }),
          );
        this.bumpSpace();
        let result4 = this.parseIdentifierIfPossible(),
          number = 0;
        if (value !== `select` && result4.value === `offset`) {
          if (!this.bumpIf(`:`)) return this.error(13, h4(this.clonePosition(), this.clonePosition()));
          this.bumpSpace();
          let result8 = this.tryParseDecimalInteger(13, 14);
          if (result8.err) return result8;
          this.bumpSpace();
          result4 = this.parseIdentifierIfPossible();
          number = result8.val;
        }
        let result5 = this.tryParsePluralOrSelectOptions(arg1, value, arg2, result4);
        if (result5.err) return result5;
        let result6 = this.tryParseArgumentClose(arg4);
        if (result6.err) return result6;
        let result7 = h4(arg4, this.clonePosition());
        return value === `select`
          ? {
              val: {
                type: 5,
                value: arg3,
                options: qLe(result5.val),
                location: result7,
              },
              err: null,
            }
          : {
              val: {
                type: 6,
                value: arg3,
                options: qLe(result5.val),
                offset: number,
                pluralType: value === `plural` ? `cardinal` : `ordinal`,
                location: result7,
              },
              err: null,
            };
      }
      default:
        return this.error(5, h4(result, result2));
    }
  }
  tryParseArgumentClose(arg1) {
    return this.isEOF() || this.char() !== 125
      ? this.error(1, h4(arg1, this.clonePosition()))
      : (this.bump(),
        {
          val: true,
          err: null,
        });
  }
  parseSimpleArgStyleIfPossible() {
    let number = 0,
      result = this.clonePosition();
    for (; !this.isEOF(); )
      switch (this.char()) {
        case 39: {
          this.bump();
          let result2 = this.clonePosition();
          if (!this.bumpUntil(`'`)) return this.error(11, h4(result2, this.clonePosition()));
          this.bump();
          break;
        }
        case 123:
          ((number += 1), this.bump());
          break;
        case 125:
          if (number > 0) --number;
          else
            return {
              val: this.message.slice(result.offset, this.offset()),
              err: null,
            };
          break;
        default:
          this.bump();
      }
    return {
      val: this.message.slice(result.offset, this.offset()),
      err: null,
    };
  }
  parseNumberSkeletonFromString(arg1, arg2) {
    let items = [];
    try {
      items = mLe(arg1);
    } catch {
      return this.error(7, arg2);
    }
    return {
      val: {
        type: 0,
        tokens: items,
        location: arg2,
        parsedOptions: this.shouldParseSkeletons ? wLe(items) : {},
      },
      err: null,
    };
  }
  tryParsePluralOrSelectOptions(arg1, arg2, arg3, arg4) {
    let value = false,
      items = [],
      value2 = new Set(),
      { value: value3, location: location2 } = arg4;
    for (;;) {
      if (value3.length === 0) {
        let result4 = this.clonePosition();
        if (arg2 !== `select` && this.bumpIf(`=`)) {
          let result5 = this.tryParseDecimalInteger(16, 19);
          if (result5.err) return result5;
          location2 = h4(result4, this.clonePosition());
          value3 = this.message.slice(result4.offset, this.offset());
        } else break;
      }
      if (value2.has(value3)) return this.error(arg2 === `select` ? 21 : 20, location2);
      value3 === `other` && (value = true);
      this.bumpSpace();
      let result = this.clonePosition();
      if (!this.bumpIf(`{`))
        return this.error(arg2 === `select` ? 17 : 18, h4(this.clonePosition(), this.clonePosition()));
      let result2 = this.parseMessage(arg1 + 1, arg2, arg3);
      if (result2.err) return result2;
      let result3 = this.tryParseArgumentClose(result);
      if (result3.err) return result3;
      items.push([
        value3,
        {
          value: result2.val,
          location: h4(result, this.clonePosition()),
        },
      ]);
      value2.add(value3);
      this.bumpSpace();
      ({ value: value3, location: location2 } = this.parseIdentifierIfPossible());
    }
    return items.length === 0
      ? this.error(arg2 === `select` ? 15 : 16, h4(this.clonePosition(), this.clonePosition()))
      : this.requiresOtherClause && !value
        ? this.error(22, h4(this.clonePosition(), this.clonePosition()))
        : {
            val: items,
            err: null,
          };
  }
  tryParseDecimalInteger(arg1, arg2) {
    let number = 1,
      result = this.clonePosition();
    this.bumpIf(`+`) || (this.bumpIf(`-`) && (number = -1));
    let value = false,
      number2 = 0;
    for (; !this.isEOF(); ) {
      let result3 = this.char();
      if (result3 >= 48 && result3 <= 57)
        ((value = true), (number2 = number2 * 10 + (result3 - 48)), this.bump());
      else break;
    }
    let result2 = h4(result, this.clonePosition());
    return value
      ? ((number2 *= number),
        Number.isSafeInteger(number2)
          ? {
              val: number2,
              err: null,
            }
          : this.error(arg2, result2))
      : this.error(arg1, result2);
  }
  offset() {
    return this.position.offset;
  }
  isEOF() {
    return this.offset() === this.message.length;
  }
  clonePosition() {
    return {
      offset: this.position.offset,
      line: this.position.line,
      column: this.position.column,
    };
  }
  char() {
    let offset = this.position.offset;
    if (offset >= this.message.length) throw Error(`out of bound`);
    let result = this.message.codePointAt(offset);
    if (result === void 0) throw Error(`Offset ${offset} is at invalid UTF-16 code unit boundary`);
    return result;
  }
  error(arg1, arg2) {
    return {
      val: null,
      err: {
        kind: arg1,
        message: this.message,
        location: arg2,
      },
    };
  }
  bump() {
    if (this.isEOF()) return;
    let result = this.char();
    result === 10
      ? ((this.position.line += 1), (this.position.column = 1), (this.position.offset += 1))
      : ((this.position.column += 1), (this.position.offset += result < 65536 ? 1 : 2));
  }
  bumpIf(arg1) {
    let result = this.offset();
    if (this.message.slice(result, result + arg1.length) === arg1) {
      for (let number = 0; number < arg1.length; number++) this.bump();
      return true;
    }
    return false;
  }
  bumpUntil(arg1) {
    let result = this.offset(),
      result2 = this.message.indexOf(arg1, result);
    return result2 >= 0 ? (this.bumpTo(result2), true) : (this.bumpTo(this.message.length), false);
  }
  bumpTo(arg1) {
    if (this.offset() > arg1)
      throw Error(
        `targetOffset ${arg1} must be greater than or equal to the current offset ${this.offset()}`,
      );
    for (arg1 = Math.min(arg1, this.message.length); ; ) {
      let result = this.offset();
      if (result === arg1) break;
      if (result > arg1) throw Error(`targetOffset ${arg1} is at invalid UTF-16 code unit boundary`);
      if ((this.bump(), this.isEOF())) break;
    }
  }
  bumpSpace() {
    for (; !this.isEOF() && iRe(this.char()); ) this.bump();
  }
  peek() {
    if (this.isEOF()) return null;
    let result = this.char(),
      result2 = this.offset();
    return this.message.charCodeAt(result2 + (result >= 65536 ? 2 : 1)) ?? null;
  }
};
function tRe(arg1) {
  return (arg1 >= 97 && arg1 <= 122) || (arg1 >= 65 && arg1 <= 90);
}

function nRe(arg1) {
  return tRe(arg1) || arg1 === 47;
}

function rRe(arg1) {
  return (
    arg1 === 45 ||
    arg1 === 46 ||
    (arg1 >= 48 && arg1 <= 57) ||
    arg1 === 95 ||
    (arg1 >= 97 && arg1 <= 122) ||
    (arg1 >= 65 && arg1 <= 90) ||
    arg1 == 183 ||
    (arg1 >= 192 && arg1 <= 214) ||
    (arg1 >= 216 && arg1 <= 246) ||
    (arg1 >= 248 && arg1 <= 893) ||
    (arg1 >= 895 && arg1 <= 8191) ||
    (arg1 >= 8204 && arg1 <= 8205) ||
    (arg1 >= 8255 && arg1 <= 8256) ||
    (arg1 >= 8304 && arg1 <= 8591) ||
    (arg1 >= 11264 && arg1 <= 12271) ||
    (arg1 >= 12289 && arg1 <= 55295) ||
    (arg1 >= 63744 && arg1 <= 64975) ||
    (arg1 >= 65008 && arg1 <= 65533) ||
    (arg1 >= 65536 && arg1 <= 983039)
  );
}

function iRe(arg1) {
  return (
    (arg1 >= 9 && arg1 <= 13) ||
    arg1 === 32 ||
    arg1 === 133 ||
    (arg1 >= 8206 && arg1 <= 8207) ||
    arg1 === 8232 ||
    arg1 === 8233
  );
}

function aRe(arg1) {
  arg1.forEach((item) => {
    if ((delete item.location, MLe(item) || NLe(item)))
      for (let value in item.options)
        (delete item.options[value].location, aRe(item.options[value].value));
    else
      (kLe(item) && ILe(item.style)) || ((ALe(item) || jLe(item)) && LLe(item.style))
        ? delete item.style.location
        : FLe(item) && aRe(item.children);
  });
}

function oRe(arg1, value = {}) {
  value = {
    shouldParseSkeletons: true,
    requiresOtherClause: true,
    ...value,
  };
  let result = new eRe(arg1, value).parse();
  if (result.err) {
    let result2 = SyntaxError(TLe[result.err.kind]);
    throw (
      (result2.location = result.err.location),
      (result2.originalMessage = result.err.message),
      result2
    );
  }
  value?.captureLocation || aRe(result.val);
  return result.val;
}

var g4 = (function (arg1) {
  arg1.MISSING_VALUE = `MISSING_VALUE`;
  arg1.INVALID_VALUE = `INVALID_VALUE`;
  arg1.MISSING_INTL_API = `MISSING_INTL_API`;
  return arg1;
})({});
var _4 = class extends Error {
  constructor(arg1, arg2, arg3) {
    super(arg1);
    this.code = arg2;
    this.originalMessage = arg3;
  }
  toString() {
    return `[formatjs Error: ${this.code}] ${this.message}`;
  }
};
var sRe = class extends _4 {
  constructor(arg1, arg2, arg3, arg4) {
    super(
      `Invalid values for "${arg1}": "${arg2}". Options are "${Object.keys(arg3).join(`", "`)}"`,
      `INVALID_VALUE`,
      arg4,
    );
  }
};
var cRe = class extends _4 {
  constructor(arg1, arg2, arg3) {
    super(`Value for "${arg1}" must be of type ${arg2}`, `INVALID_VALUE`, arg3);
  }
};
var lRe = class extends _4 {
  constructor(arg1, arg2) {
    super(
      `The intl string context variable "${arg1}" was not provided to the string "${arg2}"`,
      `MISSING_VALUE`,
      arg2,
    );
  }
};
function uRe(arg1) {
  return arg1.length < 2
    ? arg1
    : arg1.reduce((total, item) => {
        let value = total[total.length - 1];
        !value || value.type !== 0 || item.type !== 0 ? total.push(item) : (value.value += item.value);
        return total;
      }, []);
}

function dRe(arg1) {
  return typeof arg1 == `function`;
}

function v4(arg1, arg2, arg3, arg4, arg5, arg6, arg7) {
  if (arg1.length === 1 && DLe(arg1[0]))
    return [
      {
        type: 0,
        value: arg1[0].value,
      },
    ];
  let items = [];
  for (let value of arg1) {
    if (DLe(value)) {
      items.push({
        type: 0,
        value: value.value,
      });
      continue;
    }
    if (PLe(value)) {
      typeof arg6 == `number` &&
        items.push({
          type: 0,
          value: arg3.getNumberFormat(arg2).format(arg6),
        });
      continue;
    }
    let { value: value2 } = value;
    if (!(arg5 && value2 in arg5)) throw new lRe(value2, arg7);
    let value3 = arg5[value2];
    if (OLe(value))
      ((value3 && typeof value3 != `string` && typeof value3 != `number` && typeof value3 != `bigint`) ||
        (value3 =
          typeof value3 == `string` || typeof value3 == `number` || typeof value3 == `bigint`
            ? String(value3)
            : ``),
        items.push({
          type: typeof value3 == `string` ? 0 : 1,
          value: value3,
        }));
    else if (ALe(value)) {
      let value4 =
        typeof value.style == `string`
          ? arg4.date[value.style]
          : LLe(value.style)
            ? value.style.parsedOptions
            : void 0;
      items.push({
        type: 0,
        value: arg3.getDateTimeFormat(arg2, value4).format(value3),
      });
    } else if (jLe(value)) {
      let value4 =
        typeof value.style == `string`
          ? arg4.time[value.style]
          : LLe(value.style)
            ? value.style.parsedOptions
            : arg4.time.medium;
      items.push({
        type: 0,
        value: arg3.getDateTimeFormat(arg2, value4).format(value3),
      });
    } else if (kLe(value)) {
      let value4 =
        typeof value.style == `string`
          ? arg4.number[value.style]
          : ILe(value.style)
            ? value.style.parsedOptions
            : void 0;
      if (value4 && value4.scale) {
        let value5 = value4.scale || 1;
        if (typeof value3 == `bigint`) {
          if (!Number.isInteger(value5))
            throw TypeError(
              `Cannot apply fractional scale ${value5} to bigint value. Scale must be an integer when formatting bigint.`,
            );
          value3 *= BigInt(value5);
        } else value3 *= value5;
      }
      items.push({
        type: 0,
        value: arg3.getNumberFormat(arg2, value4).format(value3),
      });
    } else {
      if (FLe(value)) {
        let { children, value: value4 } = value,
          value5 = arg5[value4];
        if (!dRe(value5)) throw new cRe(value4, `function`, arg7);
        let result = value5(v4(children, arg2, arg3, arg4, arg5, arg6).map((item) => item.value));
        Array.isArray(result) || (result = [result]);
        items.push(
          ...result.map((item) => ({
            type: typeof item == `string` ? 0 : 1,
            value: item,
          })),
        );
      }
      if (MLe(value)) {
        let value4 = value3,
          value5 =
            (Object.prototype.hasOwnProperty.call(value.options, value4)
              ? value.options[value4]
              : void 0) || value.options.other;
        if (!value5) throw new sRe(value.value, value3, Object.keys(value.options), arg7);
        items.push(...v4(value5.value, arg2, arg3, arg4, arg5));
      } else if (NLe(value)) {
        let text = `=${value3}`,
          value4 = Object.prototype.hasOwnProperty.call(value.options, text)
            ? value.options[text]
            : void 0;
        if (!value4) {
          if (!Intl.PluralRules)
            throw new _4(
              `Intl.PluralRules is not available in this environment.
Try polyfilling it using "@formatjs/intl-pluralrules"
`,
              `MISSING_INTL_API`,
              arg7,
            );
          let value6 = typeof value3 == `bigint` ? Number(value3) : value3,
            result = arg3
              .getPluralRules(arg2, {
                type: value.pluralType,
              })
              .select(value6 - (value.offset || 0));
          value4 =
            (Object.prototype.hasOwnProperty.call(value.options, result)
              ? value.options[result]
              : void 0) || value.options.other;
        }
        if (!value4) throw new sRe(value.value, value3, Object.keys(value.options), arg7);
        let value5 = typeof value3 == `bigint` ? Number(value3) : value3;
        items.push(...v4(value4.value, arg2, arg3, arg4, arg5, value5 - (value.offset || 0)));
      }
    }
  }
  return uRe(items);
}

function fRe(arg1, arg2) {
  return arg2
    ? {
        ...arg1,
        ...arg2,
        ...Object.keys(arg1).reduce(
          (total, item) => (
            (total[item] = {
              ...arg1[item],
              ...arg2[item],
            }),
            total
          ),
          {},
        ),
      }
    : arg1;
}

function pRe(arg1, arg2) {
  return arg2
    ? Object.keys(arg1).reduce((total, item) => ((total[item] = fRe(arg1[item], arg2[item])), total), {
        ...arg1,
      })
    : arg1;
}

function mRe(arg1) {
  return {
    create() {
      return {
        get(arg12) {
          return arg1[arg12];
        },
        set(arg12, arg2) {
          arg1[arg12] = arg2;
        },
      };
    },
  };
}

function hRe(
  value = {
    number: {},
    dateTime: {},
    pluralRules: {},
  },
) {
  return {
    getNumberFormat: f4((...value2) => new Intl.NumberFormat(...value2), {
      cache: mRe(value.number),
      strategy: p4.variadic,
    }),
    getDateTimeFormat: f4((...value2) => new Intl.DateTimeFormat(...value2), {
      cache: mRe(value.dateTime),
      strategy: p4.variadic,
    }),
    getPluralRules: f4((...value2) => new Intl.PluralRules(...value2), {
      cache: mRe(value.pluralRules),
      strategy: p4.variadic,
    }),
  };
}

var gRe = class value {
  constructor(arg1, value2 = value.defaultLocale, arg3, arg4) {
    if (
      ((this.formatterCache = {
        number: {},
        dateTime: {},
        pluralRules: {},
      }),
      (this.format = (arg12) => {
        let result = this.formatToParts(arg12);
        if (result.length === 1) return result[0].value;
        let result2 = result.reduce(
          (total, item) => (
            !total.length || item.type !== 0 || typeof total[total.length - 1] != `string`
              ? total.push(item.value)
              : (total[total.length - 1] += item.value),
            total
          ),
          [],
        );
        return result2.length <= 1 ? result2[0] || `` : result2;
      }),
      (this.formatToParts = (arg12) =>
        v4(this.ast, this.locales, this.formatters, this.formats, arg12, void 0, this.message)),
      (this.resolvedOptions = () => ({
        locale: this.resolvedLocale?.toString() || Intl.NumberFormat.supportedLocalesOf(this.locales)[0],
      })),
      (this.getAst = () => this.ast),
      (this.locales = value2),
      (this.resolvedLocale = value.resolveLocale(value2)),
      typeof arg1 == `string`)
    ) {
      if (((this.message = arg1), !value.__parse))
        throw TypeError("IntlMessageFormat.__parse must be set to process `message` of type `string`");
      let { ...rest } = arg4 || {};
      this.ast = value.__parse(arg1, {
        ...rest,
        locale: this.resolvedLocale,
      });
    } else this.ast = arg1;
    if (!Array.isArray(this.ast)) throw TypeError(`A message must be provided as a String or AST.`);
    this.formats = pRe(value.formats, arg3);
    this.formatters = (arg4 && arg4.formatters) || hRe(this.formatterCache);
  }
  static {
    this.memoizedDefaultLocale = null;
  }
  static get defaultLocale() {
    value.memoizedDefaultLocale ||= new Intl.NumberFormat().resolvedOptions().locale;
    return value.memoizedDefaultLocale;
  }
  static {
    this.resolveLocale = (arg1) => {
      if (Intl.Locale === void 0) return;
      let result = Intl.NumberFormat.supportedLocalesOf(arg1);
      return result.length > 0
        ? new Intl.Locale(result[0])
        : new Intl.Locale(typeof arg1 == `string` ? arg1 : arg1[0]);
    };
  }
  static {
    this.__parse = oRe;
  }
  static {
    this.formats = {
      number: {
        integer: {
          maximumFractionDigits: 0,
        },
        currency: {
          style: `currency`,
        },
        percent: {
          style: `percent`,
        },
      },
      date: {
        short: {
          month: `numeric`,
          day: `numeric`,
          year: `2-digit`,
        },
        medium: {
          month: `short`,
          day: `numeric`,
          year: `numeric`,
        },
        long: {
          month: `long`,
          day: `numeric`,
          year: `numeric`,
        },
        full: {
          weekday: `long`,
          month: `long`,
          day: `numeric`,
          year: `numeric`,
        },
      },
      time: {
        short: {
          hour: `numeric`,
          minute: `numeric`,
        },
        medium: {
          hour: `numeric`,
          minute: `numeric`,
          second: `numeric`,
        },
        long: {
          hour: `numeric`,
          minute: `numeric`,
          second: `numeric`,
          timeZoneName: `short`,
        },
        full: {
          hour: `numeric`,
          minute: `numeric`,
          second: `numeric`,
          timeZoneName: `short`,
        },
      },
    };
  }
};
function y4(arg1, arg2) {
  return arg1;
}

function defineMessages(arg1, arg2) {
  return arg1;
}

var _Re = (function (arg1) {
  arg1.FORMAT_ERROR = `FORMAT_ERROR`;
  arg1.UNSUPPORTED_FORMATTER = `UNSUPPORTED_FORMATTER`;
  arg1.INVALID_CONFIG = `INVALID_CONFIG`;
  arg1.MISSING_DATA = `MISSING_DATA`;
  arg1.MISSING_TRANSLATION = `MISSING_TRANSLATION`;
  return arg1;
})({});
var x4 = class value extends Error {
  constructor(arg1, arg2, arg3) {
    let value2 = arg3 ? (arg3 instanceof Error ? arg3 : Error(String(arg3))) : void 0;
    super(`[@formatjs/intl Error ${arg1}] ${arg2}
${value2 ? `\n${value2.message}\n${value2.stack}` : ``}`);
    this.code = arg1;
    typeof Error.captureStackTrace == `function` && Error.captureStackTrace(this, value);
  }
};
var vRe = class extends x4 {
  constructor(arg1, arg2) {
    super(`UNSUPPORTED_FORMATTER`, arg1, arg2);
  }
};
var yRe = class extends x4 {
  constructor(arg1, arg2) {
    super(`INVALID_CONFIG`, arg1, arg2);
  }
};
var bRe = class extends x4 {
  constructor(arg1, arg2) {
    super(`MISSING_DATA`, arg1, arg2);
  }
};
var S4 = class extends x4 {
  constructor(arg1, arg2, arg3) {
    super(
      `FORMAT_ERROR`,
      `${arg1}
Locale: ${arg2}
`,
      arg3,
    );
    this.locale = arg2;
  }
};
var xRe = class extends S4 {
  constructor(arg1, arg2, arg3, arg4) {
    super(
      `${arg1}
MessageID: ${arg3?.id}
Default Message: ${arg3?.defaultMessage}
Description: ${arg3?.description}
`,
      arg2,
      arg4,
    );
    this.descriptor = arg3;
    this.locale = arg2;
  }
};
var SRe = class extends x4 {
  constructor(arg1, arg2) {
    super(
      `MISSING_TRANSLATION`,
      `Missing message: "${arg1.id}" for locale "${arg2}", using ${arg1.defaultMessage ? `default message (${typeof arg1.defaultMessage == `string` ? arg1.defaultMessage : arg1.defaultMessage.map((item) => item.value ?? JSON.stringify(item)).join()})` : `id`} as fallback.`,
    );
    this.descriptor = arg1;
  }
};
function CRe(arg1, arg2, value = Error) {
  if (!arg1) throw new value(arg2);
}

function C4(arg1, arg2, value = {}) {
  return arg2.reduce(
    (total, item) => (
      item in arg1 ? (total[item] = arg1[item]) : item in value && (total[item] = value[item]),
      total
    ),
    {},
  );
}

var wRe = {
  formats: {},
  messages: {},
  timeZone: void 0,
  defaultLocale: `en`,
  defaultFormats: {},
  fallbackOnEmptyString: true,
  onError: (event) => {},
  onWarn: (event) => {},
};
function TRe() {
  return {
    dateTime: {},
    number: {},
    message: {},
    duration: {},
    relativeTime: {},
    pluralRules: {},
    list: {},
    displayNames: {},
  };
}

function w4(arg1) {
  return {
    create() {
      return {
        get(arg12) {
          return arg1[arg12];
        },
        set(arg12, arg2) {
          arg1[arg12] = arg2;
        },
      };
    },
  };
}

function ERe(value = TRe()) {
  let RelativeTimeFormat = Intl.RelativeTimeFormat,
    ListFormat = Intl.ListFormat,
    DisplayNames = Intl.DisplayNames,
    result = f4((...value2) => new Intl.DateTimeFormat(...value2), {
      cache: w4(value.dateTime),
      strategy: p4.variadic,
    }),
    result2 = f4((...value2) => new Intl.NumberFormat(...value2), {
      cache: w4(value.number),
      strategy: p4.variadic,
    }),
    result3 = f4((...value2) => new Intl.PluralRules(...value2), {
      cache: w4(value.pluralRules),
      strategy: p4.variadic,
    });
  return {
    getDateTimeFormat: result,
    getNumberFormat: result2,
    getMessageFormat: f4(
      (arg1, arg2, arg3, arg4) =>
        new gRe(arg1, arg2, arg3, {
          formatters: {
            getNumberFormat: result2,
            getDateTimeFormat: result,
            getPluralRules: result3,
          },
          ...arg4,
        }),
      {
        cache: w4(value.message),
        strategy: p4.variadic,
      },
    ),
    getDurationFormat: f4((...value2) => new Intl.DurationFormat(...value2), {
      cache: w4(value.duration),
      strategy: p4.variadic,
    }),
    getRelativeTimeFormat: f4((...value2) => new RelativeTimeFormat(...value2), {
      cache: w4(value.relativeTime),
      strategy: p4.variadic,
    }),
    getPluralRules: result3,
    getListFormat: f4((...value2) => new ListFormat(...value2), {
      cache: w4(value.list),
      strategy: p4.variadic,
    }),
    getDisplayNames: f4((...value2) => new DisplayNames(...value2), {
      cache: w4(value.displayNames),
      strategy: p4.variadic,
    }),
  };
}

function T4(arg1, arg2, arg3, arg4) {
  let value = arg1 && arg1[arg2],
    value2;
  if ((value && (value2 = value[arg3]), value2)) return value2;
  arg4(new vRe(`No ${arg2} format named: ${arg3}`));
}

function E4(arg1, arg2) {
  return Object.keys(arg1).reduce(
    (total, item) => (
      (total[item] = {
        timeZone: arg2,
        ...arg1[item],
      }),
      total
    ),
    {},
  );
}

function DRe(arg1, arg2) {
  return Object.keys({
    ...arg1,
    ...arg2,
  }).reduce(
    (total, item) => (
      (total[item] = {
        ...arg1[item],
        ...arg2[item],
      }),
      total
    ),
    {},
  );
}

function ORe(arg1, arg2) {
  if (!arg2) return arg1;
  let formats = gRe.formats;
  return {
    ...formats,
    ...arg1,
    date: DRe(E4(formats.date, arg2), E4(arg1.date || {}, arg2)),
    time: DRe(E4(formats.time, arg2), E4(arg1.time || {}, arg2)),
  };
}

function kRe(arg1) {
  let { defaultMessage } = arg1;
  try {
    return defaultMessage === void 0
      ? `\nMessage Descriptor: ${JSON.stringify(arg1)}`
      : `\nDefault Message: ${typeof defaultMessage == `string` ? defaultMessage : JSON.stringify(defaultMessage)}`;
  } catch {
    return ``;
  }
}

var ARe = (
  {
    locale,
    formats,
    messages,
    defaultLocale,
    defaultFormats,
    fallbackOnEmptyString,
    onError,
    timeZone,
    defaultRichTextElements,
  },
  arg2,
  value = {
    id: ``,
  },
  arg4,
  arg5,
) => {
  let { id: id2, defaultMessage } = value;
  id2 ||
    CRe(
      false,
      `[@formatjs/intl] An \`id\` must be provided to format a message. You can either:
1. Configure your build toolchain with [babel-plugin-formatjs](https://formatjs.github.io/docs/tooling/babel-plugin)
or [@formatjs/ts-transformer](https://formatjs.github.io/docs/tooling/ts-transformer) OR
2. Configure your \`eslint\` config to include [eslint-plugin-formatjs](https://formatjs.github.io/docs/tooling/linter#enforce-id)
to autofix this issue${kRe(value)}`,
    );
  let result = String(id2),
    value2 = messages && Object.prototype.hasOwnProperty.call(messages, result) && messages[result];
  if (Array.isArray(value2) && value2.length === 1 && value2[0].type === ELe.literal)
    return value2[0].value;
  if (
    ((arg4 = {
      ...defaultRichTextElements,
      ...arg4,
    }),
    (formats = ORe(formats, timeZone)),
    (defaultFormats = ORe(defaultFormats, timeZone)),
    !value2)
  ) {
    if (fallbackOnEmptyString === false && value2 === ``) return value2;
    if (
      ((!defaultMessage || (locale && locale.toLowerCase() !== defaultLocale.toLowerCase())) &&
        onError(new SRe(value, locale)),
      defaultMessage)
    )
      try {
        return arg2.getMessageFormat(defaultMessage, defaultLocale, defaultFormats, arg5).format(arg4);
      } catch (error) {
        onError(
          new xRe(
            `Error formatting default message for: "${result}", rendering default message verbatim`,
            locale,
            value,
            error,
          ),
        );
        return typeof defaultMessage == `string` ? defaultMessage : result;
      }
    return result;
  }
  try {
    return arg2
      .getMessageFormat(value2, locale, formats, {
        formatters: arg2,
        ...arg5,
      })
      .format(arg4);
  } catch (error) {
    onError(
      new xRe(
        `Error formatting message: "${result}", using ${defaultMessage ? `default message` : `id`} as fallback.`,
        locale,
        value,
        error,
      ),
    );
  }
  if (defaultMessage)
    try {
      return arg2.getMessageFormat(defaultMessage, defaultLocale, defaultFormats, arg5).format(arg4);
    } catch (error) {
      onError(
        new xRe(
          `Error formatting the default message for: "${result}", rendering message verbatim`,
          locale,
          value,
          error,
        ),
      );
    }
  return typeof value2 == `string`
    ? value2
    : typeof defaultMessage == `string`
      ? defaultMessage
      : result;
};
var jRe = [
  `formatMatcher`,
  `timeZone`,
  `hour12`,
  `weekday`,
  `era`,
  `year`,
  `month`,
  `day`,
  `hour`,
  `minute`,
  `second`,
  `timeZoneName`,
  `hourCycle`,
  `dateStyle`,
  `timeStyle`,
  `calendar`,
  `numberingSystem`,
  `fractionalSecondDigits`,
];
function D4({ locale, formats, onError, timeZone }, arg2, arg3, value = {}) {
  let { format } = value,
    result = C4(value, jRe, {
      ...(timeZone && {
        timeZone,
      }),
      ...(format && T4(formats, arg2, format, onError)),
    });
  arg2 !== `time` ||
    result.hour ||
    result.minute ||
    result.second ||
    result.timeStyle ||
    result.dateStyle ||
    (result = {
      ...result,
      hour: `numeric`,
      minute: `numeric`,
    });
  return arg3(locale, result);
}

function MRe(arg1, arg2, arg3, value = {}) {
  let value2 = typeof arg3 == `string` ? new Date(arg3 || 0) : arg3;
  try {
    return D4(arg1, `date`, arg2, value).format(value2);
  } catch (error) {
    arg1.onError(new S4(`Error formatting date.`, arg1.locale, error));
  }
  return String(value2);
}

function NRe(arg1, arg2, arg3, value = {}) {
  let value2 = typeof arg3 == `string` ? new Date(arg3 || 0) : arg3;
  try {
    return D4(arg1, `time`, arg2, value).format(value2);
  } catch (error) {
    arg1.onError(new S4(`Error formatting time.`, arg1.locale, error));
  }
  return String(value2);
}

function PRe(arg1, arg2, arg3, arg4, value = {}) {
  let value2 = typeof arg3 == `string` ? new Date(arg3 || 0) : arg3,
    value3 = typeof arg4 == `string` ? new Date(arg4 || 0) : arg4;
  try {
    return D4(arg1, `dateTimeRange`, arg2, value).formatRange(value2, value3);
  } catch (error) {
    arg1.onError(new S4(`Error formatting date time range.`, arg1.locale, error));
  }
  return String(value2);
}

function FRe(arg1, arg2, arg3, value = {}) {
  let value2 = typeof arg3 == `string` ? new Date(arg3 || 0) : arg3;
  try {
    return D4(arg1, `date`, arg2, value).formatToParts(value2);
  } catch (error) {
    arg1.onError(new S4(`Error formatting date.`, arg1.locale, error));
  }
  return [];
}

function IRe(arg1, arg2, arg3, value = {}) {
  let value2 = typeof arg3 == `string` ? new Date(arg3 || 0) : arg3;
  try {
    return D4(arg1, `time`, arg2, value).formatToParts(value2);
  } catch (error) {
    arg1.onError(new S4(`Error formatting time.`, arg1.locale, error));
  }
  return [];
}

var LRe = [
  `style`,
  `numberingSystem`,
  `years`,
  `yearsDisplay`,
  `months`,
  `monthsDisplay`,
  `weeks`,
  `weeksDisplay`,
  `days`,
  `daysDisplay`,
  `hours`,
  `hoursDisplay`,
  `minutes`,
  `minutesDisplay`,
  `seconds`,
  `secondsDisplay`,
  `milliseconds`,
  `millisecondsDisplay`,
  `microseconds`,
  `microsecondsDisplay`,
  `nanoseconds`,
  `nanosecondsDisplay`,
  `fractionalDigits`,
];
function RRe({ locale, formats, onError }, arg2, arg3) {
  if (!Intl.DurationFormat) {
    onError(
      new _4(
        `Intl.DurationFormat is not available in this environment.
Try polyfilling it using "@formatjs/intl-durationformat"`,
        g4.MISSING_INTL_API,
      ),
    );
    return;
  }
  let { format } = arg3;
  return arg2(locale, C4(arg3, LRe, (format && T4(formats, `duration`, format, onError)) || {}));
}

function zRe(arg1, arg2, arg3, value = {}) {
  try {
    return RRe(arg1, arg2, value)?.format(arg3) ?? ``;
  } catch (error) {
    arg1.onError(new S4(`Error formatting duration.`, arg1.locale, error));
  }
  return ``;
}

function BRe(arg1, arg2, arg3, value = {}) {
  try {
    return RRe(arg1, arg2, value)?.formatToParts(arg3) ?? [];
  } catch (error) {
    arg1.onError(new S4(`Error formatting duration.`, arg1.locale, error));
  }
  return [];
}

var VRe = [`style`, `type`, `fallback`, `languageDisplay`];
function HRe({ locale, onError }, arg2, arg3, arg4) {
  Intl.DisplayNames ||
    onError(
      new _4(
        `Intl.DisplayNames is not available in this environment.
Try polyfilling it using "@formatjs/intl-displaynames"
`,
        g4.MISSING_INTL_API,
      ),
    );
  let result = C4(arg4, VRe);
  try {
    return arg2(locale, result).of(arg3);
  } catch (error) {
    onError(new S4(`Error formatting display name.`, locale, error));
  }
}

var URe = [`type`, `style`];
var WRe = Date.now();
function GRe(arg1) {
  return `${WRe}_${arg1}_${WRe}`;
}

function KRe(arg1, arg2, arg3, value = {}) {
  let result = qRe(arg1, arg2, arg3, value).reduce((total, item) => {
    let value2 = item.value;
    typeof value2 == `string` && typeof total[total.length - 1] == `string`
      ? (total[total.length - 1] += value2)
      : total.push(value2);
    return total;
  }, []);
  return result.length === 1 ? result[0] : result.length === 0 ? `` : result;
}

function qRe({ locale, onError }, arg2, arg3, value = {}) {
  Intl.ListFormat ||
    onError(
      new _4(
        `Intl.ListFormat is not available in this environment.
Try polyfilling it using "@formatjs/intl-listformat"
`,
        g4.MISSING_INTL_API,
      ),
    );
  let result = C4(value, URe);
  try {
    let options = {},
      result2 = Array.from(arg3).map((item, index) => {
        if (typeof item == `object` && item) {
          let result3 = GRe(index);
          options[result3] = item;
          return result3;
        }
        return String(item);
      });
    return arg2(locale, result)
      .formatToParts(result2)
      .map((item) =>
        item.type === `literal`
          ? item
          : {
              ...item,
              value: options[item.value] || item.value,
            },
      );
  } catch (error) {
    onError(new S4(`Error formatting list.`, locale, error));
  }
  return arg3;
}

var JRe = [`type`];
function YRe({ locale, onError }, arg2, arg3, value = {}) {
  Intl.PluralRules ||
    onError(
      new _4(
        `Intl.PluralRules is not available in this environment.
Try polyfilling it using "@formatjs/intl-pluralrules"
`,
        g4.MISSING_INTL_API,
      ),
    );
  let result = C4(value, JRe);
  try {
    return arg2(locale, result).select(arg3);
  } catch (error) {
    onError(new S4(`Error formatting plural.`, locale, error));
  }
  return `other`;
}

var XRe = [`numeric`, `style`];
function ZRe({ locale, formats, onError }, arg2, value = {}) {
  let { format } = value;
  return arg2(locale, C4(value, XRe, (!!format && T4(formats, `relative`, format, onError)) || {}));
}

function QRe(arg1, arg2, arg3, arg4, value = {}) {
  arg4 ||= `second`;
  Intl.RelativeTimeFormat ||
    arg1.onError(
      new _4(
        `Intl.RelativeTimeFormat is not available in this environment.
Try polyfilling it using "@formatjs/intl-relativetimeformat"
`,
        g4.MISSING_INTL_API,
      ),
    );
  try {
    return ZRe(arg1, arg2, value).format(arg3, arg4);
  } catch (error) {
    arg1.onError(new S4(`Error formatting relative time.`, arg1.locale, error));
  }
  return String(arg3);
}

var $Re = [
  `style`,
  `currency`,
  `unit`,
  `unitDisplay`,
  `useGrouping`,
  `minimumIntegerDigits`,
  `minimumFractionDigits`,
  `maximumFractionDigits`,
  `minimumSignificantDigits`,
  `maximumSignificantDigits`,
  `compactDisplay`,
  `currencyDisplay`,
  `currencySign`,
  `notation`,
  `signDisplay`,
  `unit`,
  `unitDisplay`,
  `numberingSystem`,
  `trailingZeroDisplay`,
  `roundingPriority`,
  `roundingIncrement`,
  `roundingMode`,
];
function eze({ locale, formats, onError }, arg2, value = {}) {
  let { format } = value;
  return arg2(locale, C4(value, $Re, (format && T4(formats, `number`, format, onError)) || {}));
}

function tze(arg1, arg2, arg3, value = {}) {
  try {
    return eze(arg1, arg2, value).format(arg3);
  } catch (error) {
    arg1.onError(new S4(`Error formatting number.`, arg1.locale, error));
  }
  return String(arg3);
}

function nze(arg1, arg2, arg3, value = {}) {
  try {
    return eze(arg1, arg2, value).formatToParts(arg3);
  } catch (error) {
    arg1.onError(new S4(`Error formatting number.`, arg1.locale, error));
  }
  return [];
}

function rze(arg1) {
  return typeof (arg1 ? arg1[Object.keys(arg1)[0]] : void 0) == `string`;
}

function ize(arg1) {
  arg1.onWarn &&
    arg1.defaultRichTextElements &&
    rze(arg1.messages || {}) &&
    arg1.onWarn(`[@formatjs/intl] "defaultRichTextElements" was specified but "message" was not pre-compiled. 
Please consider using "@formatjs/cli" to pre-compile your messages for performance.
For more details see https://formatjs.github.io/docs/getting-started/message-distribution`);
}

function aze(arg1, arg2) {
  let result = ERe(arg2),
    options = {
      ...wRe,
      ...arg1,
    },
    { locale, defaultLocale, onError } = options;
  locale
    ? !Intl.NumberFormat.supportedLocalesOf(locale).length && onError
      ? onError(
          new bRe(
            `Missing locale data for locale: "${locale}" in Intl.NumberFormat. Using default locale: "${defaultLocale}" as fallback. See https://formatjs.github.io/docs/react-intl#runtime-requirements for more details`,
          ),
        )
      : !Intl.DateTimeFormat.supportedLocalesOf(locale).length &&
        onError &&
        onError(
          new bRe(
            `Missing locale data for locale: "${locale}" in Intl.DateTimeFormat. Using default locale: "${defaultLocale}" as fallback. See https://formatjs.github.io/docs/react-intl#runtime-requirements for more details`,
          ),
        )
    : (onError &&
        onError(
          new yRe(
            `"locale" was not configured, using "${defaultLocale}" as fallback. See https://formatjs.github.io/docs/react-intl/api#intlshape for more details`,
          ),
        ),
      (options.locale = options.defaultLocale || `en`));
  ize(options);
  return {
    ...options,
    formatters: result,
    formatNumber: tze.bind(null, options, result.getNumberFormat),
    formatNumberToParts: nze.bind(null, options, result.getNumberFormat),
    formatDuration: zRe.bind(null, options, result.getDurationFormat),
    formatDurationToParts: BRe.bind(null, options, result.getDurationFormat),
    formatRelativeTime: QRe.bind(null, options, result.getRelativeTimeFormat),
    formatDate: MRe.bind(null, options, result.getDateTimeFormat),
    formatDateToParts: FRe.bind(null, options, result.getDateTimeFormat),
    formatTime: NRe.bind(null, options, result.getDateTimeFormat),
    formatDateTimeRange: PRe.bind(null, options, result.getDateTimeFormat),
    formatTimeToParts: IRe.bind(null, options, result.getDateTimeFormat),
    formatPlural: YRe.bind(null, options, result.getPluralRules),
    formatMessage: ARe.bind(null, options, result),
    $t: ARe.bind(null, options, result),
    formatList: KRe.bind(null, options, result.getListFormat),
    formatListToParts: qRe.bind(null, options, result.getListFormat),
    formatDisplayName: HRe.bind(null, options, result.getDisplayNames),
  };
}

export { $Ie, ARe, TRe, _Re, aze, dRe, defineMessages, eLe, wRe, y4 };
