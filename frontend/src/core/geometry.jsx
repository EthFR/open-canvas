import { createCommonJS, toESModule } from "../runtime.js";

function Ee(arg1) {
  let value = arg1.longHold === true,
    value2 = value ? 1500 : 400,
    value3 = ((arg1.heightPx ?? 0) / 350) * 1e3,
    value4 = value ? Math.min(2e3, Math.max(300, value3)) : 300;
  return {
    attackMs: 200,
    holdMs: value2,
    releaseMs: 300,
    totalMs: 200 + value2 + 300,
    scanDelayMs: 40,
    scanMs: value4,
    scanRepeat: value ? 1.5 : 3,
  };
}

function De(arg1) {
  if (typeof Uint8Array.prototype.setFromBase64 == `function`) {
    let value2 = new Uint8Array(Math.ceil((arg1.length / 4) * 3)),
      { written } = value2.setFromBase64(arg1);
    return value2.slice(0, written);
  }
  let Buffer2 = globalThis.Buffer;
  if (Buffer2 !== void 0) return new Uint8Array(Buffer2.from(arg1, `base64`));
  let result = atob(arg1),
    value = new Uint8Array(result.length);
  for (let number = 0; number < result.length; number++) value[number] = result.charCodeAt(number);
  return value;
}

function Oe(arg1) {
  if (typeof Uint8Array.prototype.toBase64 == `function`) return arg1.toBase64();
  let Buffer2 = globalThis.Buffer;
  if (Buffer2 !== void 0) return Buffer2.from(arg1).toString(`base64`);
  let items = [];
  for (let number = 0; number < arg1.length; number += 32768)
    items.push(String.fromCharCode(...arg1.subarray(number, number + 32768)));
  return btoa(items.join(``));
}

function ke(arg1) {
  let items = [],
    number = 0,
    text = ``;
  for (let value of arg1)
    (value === `(` ? number++ : value === `)` && number--,
      value === `,` && number === 0 ? (items.push(text.trim()), (text = ``)) : (text += value));
  text.trim() && items.push(text.trim());
  return items;
}

function Ae(arg1) {
  return (arg1 >= `0` && arg1 <= `9`) || (arg1 >= `a` && arg1 <= `f`) || (arg1 >= `A` && arg1 <= `F`);
}

function je(arg1) {
  return (
    arg1 === ` ` ||
    arg1 === `	` ||
    arg1 ===
      `
` ||
    arg1 === `\r` ||
    arg1 === `\f`
  );
}

function Me(arg1, arg2) {
  let value = arg2 + 1;
  for (; value < arg1.length && value < arg2 + 7 && Ae(arg1[value]); ) value++;
  if (value > arg2 + 1) {
    let result = Number.parseInt(arg1.slice(arg2 + 1, value), 16),
      value3 = value - 1,
      value4 = arg1[value3 + 1];
    value4 === `\r`
      ? (value3 +=
          arg1[value3 + 2] ===
          `
`
            ? 2
            : 1)
      : (value4 === `	` ||
          value4 ===
            `
` ||
          value4 === `\f` ||
          value4 === ` `) &&
        value3++;
    return {
      text: result === 0 || result > 1114111 ? `�` : String.fromCodePoint(result),
      end: value3,
    };
  }
  let value2 = arg1[arg2 + 1];
  return value2 === void 0
    ? {
        text: `�`,
        end: arg2,
      }
    : {
        text: value2,
        end: arg2 + 1,
      };
}

function Ne(arg1, arg2, arg3) {
  let text = ``,
    value = arg2;
  for (; value < arg1.length; ) {
    let value2 = arg1[value];
    if (value2 === arg3)
      return {
        text,
        end: value,
      };
    if (
      value2 ===
        `
` ||
      value2 === `\r` ||
      value2 === `\f`
    )
      return;
    if (value2 === `\\`) {
      let value3 = arg1[value + 1];
      if (value3 === void 0) {
        value++;
        continue;
      }
      if (
        value3 ===
          `
` ||
        value3 === `\f`
      ) {
        value += 2;
        continue;
      }
      if (value3 === `\r`) {
        value +=
          arg1[value + 2] ===
          `
`
            ? 3
            : 2;
        continue;
      }
      let result = Me(arg1, value);
      text += result.text;
      value = result.end + 1;
    } else ((text += value2), value++);
  }
}

function Pe(arg1) {
  return arg1 <= 8 || arg1 === 11 || (arg1 >= 14 && arg1 <= 31) || arg1 === 127;
}

function Fe(arg1, arg2) {
  let value = arg2;
  for (; je(arg1[value]); ) value++;
  let value2 = arg1[value];
  if (value2 === `"` || value2 === `'`) {
    let result = Ne(arg1, value + 1, value2);
    if (!result) return;
    for (value = result.end + 1; je(arg1[value]); ) value++;
    return value < arg1.length && arg1[value] !== `)` ? void 0 : result.text;
  }
  let text = ``;
  for (; value < arg1.length; ) {
    let value3 = arg1[value];
    if (value3 === `)`) return text;
    if (je(value3)) {
      for (; je(arg1[value]); ) value++;
      return value >= arg1.length || arg1[value] === `)` ? text : void 0;
    }
    if (value3 === `"` || value3 === `'` || value3 === `(` || Pe(arg1.charCodeAt(value))) return;
    if (value3 === `\\`) {
      let value4 = arg1[value + 1];
      if (
        value4 ===
          `
` ||
        value4 === `\r` ||
        value4 === `\f`
      )
        return;
      let result = Me(arg1, value);
      text += result.text;
      value = result.end + 1;
    } else ((text += value3), value++);
  }
  return text;
}

function Ie(arg1) {
  for (let number = 0; number < arg1.length; number++) {
    let value = arg1[number];
    if (value === `"` || value === `'`) {
      let result = Ne(arg1, number + 1, value);
      if (!result) return;
      number = result.end;
    } else if (value === `\\`) number++;
    else if (
      (value === `u` || value === `U`) &&
      arg1.slice(number + 1, number + 4).toLowerCase() === `rl(` &&
      !/[a-z0-9_-]/i.test(arg1[number - 1] ?? ``)
    )
      return Fe(arg1, number + 4) || void 0;
  }
}

function Le(arg1) {
  if (!arg1.startsWith(`data:`)) return;
  let result = arg1.indexOf(`,`);
  if (result < 0) return;
  let result2 = arg1.slice(0, result),
    result3 = arg1.slice(result + 1),
    value = result2.slice(5).split(`;`)[0];
  if (/;base64/i.test(result2))
    try {
      return {
        bytes: De(result3),
        mime: value,
      };
    } catch {
      return;
    }
  let value2;
  try {
    value2 = decodeURIComponent(result3);
  } catch {
    value2 = result3;
  }
  return {
    bytes: new TextEncoder().encode(value2),
    mime: value,
  };
}

function Re(arg1) {
  let result = Le(arg1);
  return result ? new TextDecoder().decode(result.bytes) : void 0;
}

function ze(arg1) {
  return arg1.startsWith(`data:`)
    ? arg1.startsWith(`data:image/svg+xml`)
    : arg1.split(/[?#]/)[0].toLowerCase().endsWith(`.svg`);
}

function Be(arg1) {
  switch (arg1.split(`;`)[0].trim().toLowerCase()) {
    case `image/png`:
      return `png`;
    case `image/jpeg`:
    case `image/jpg`:
      return `jpg`;
    case `image/gif`:
      return `gif`;
    case `image/webp`:
      return `webp`;
    case `image/svg+xml`:
      return `svg`;
    case `image/avif`:
      return `avif`;
    case `image/bmp`:
      return `bmp`;
    case `image/x-icon`:
    case `image/vnd.microsoft.icon`:
      return `ico`;
    default:
      return;
  }
}

function Ve(arg1) {
  switch (arg1.split(`;`)[0].trim().toLowerCase()) {
    case `font/woff2`:
    case `application/font-woff2`:
      return `woff2`;
    case `font/woff`:
    case `application/font-woff`:
    case `application/x-font-woff`:
      return `woff`;
    case `font/ttf`:
    case `font/truetype`:
    case `application/x-font-ttf`:
    case `application/x-font-truetype`:
    case `application/font-sfnt`:
      return `ttf`;
    case `font/otf`:
    case `font/opentype`:
    case `application/x-font-otf`:
    case `application/x-font-opentype`:
    case `application/vnd.ms-opentype`:
      return `otf`;
    default:
      return;
  }
}

function He(arg1) {
  let items = [];
  for (let value of ke(arg1)) {
    if (!value.includes(`url(`)) continue;
    let result = Ie(value);
    if (!result) continue;
    let value2 = value
      .match(/format\(\s*(['"]?)([^'")]+)\1\s*\)/i)?.[2]
      ?.toLowerCase()
      .trim();
    items.push({
      url: result,
      format: value2,
    });
  }
  return items;
}

var Ue = {
  woff2: 0,
  woff: 1,
  ttf: 2,
  otf: 3,
};
var We = new Map([
  [`woff2`, `woff2`],
  [`woff2-variations`, `woff2`],
  [`woff`, `woff`],
  [`woff-variations`, `woff`],
  [`truetype`, `ttf`],
  [`truetype-variations`, `ttf`],
  [`ttf`, `ttf`],
  [`opentype`, `otf`],
  [`opentype-variations`, `otf`],
  [`otf`, `otf`],
]);
function Ge(arg1) {
  return arg1 === void 0 ? void 0 : We.get(arg1.toLowerCase().trim());
}

var Ke = new Set([`application/vnd.ms-fontobject`, `image/svg+xml`]);
function qe(arg1) {
  if (Je(arg1) !== void 0) return true;
  if (arg1.format !== void 0) return false;
  if (arg1.url.startsWith(`data:`)) {
    let result = arg1.url.slice(5).split(/[;,]/)[0].toLowerCase();
    return !Ke.has(result);
  }
  let value = arg1.url.split(/[?#]/)[0];
  return !value.slice(value.lastIndexOf(`/`) + 1).includes(`.`);
}

function Je(arg1) {
  let value = arg1.format && We.get(arg1.format);
  if (value) return value;
  if (arg1.url.startsWith(`data:`)) {
    let result2 = Ve(arg1.url.slice(5).split(/[;,]/)[0].toLowerCase());
    if (result2) return result2;
  }
  let result = arg1.url
    .split(/[?#]/)[0]
    .toLowerCase()
    .match(/\.(woff2|woff|ttf|otf)$/);
  return result ? We.get(result[1]) : void 0;
}

function Ye(arg1) {
  let result = Je(arg1);
  return result === void 0 ? 1 / 0 : Ue[result];
}

function Xe(arg1) {
  let result = He(arg1).filter(qe);
  if (result.length !== 0) return result.reduce((total, item) => (Ye(item) < Ye(total) ? item : total));
}

var Ze = {
  LIGHT_BLUE: `#3D99FF`,
  PURPLE: `#9580FF`,
};
var Qe = toESModule(
  createCommonJS((arg1, arg2) => {
    var hasOwnProperty2 = Object.prototype.hasOwnProperty,
      text = `~`;
    function handleAction() {}
    Object.create &&
      ((handleAction.prototype = Object.create(null)), new handleAction().__proto__ || (text = false));
    function handleAction2(arg12, arg22, arg3) {
      this.fn = arg12;
      this.context = arg22;
      this.once = arg3 || false;
    }
    function handleAction3(arg12, arg22, arg3, arg4, arg5) {
      if (typeof arg3 != `function`) throw TypeError(`The listener must be a function`);
      var hasOwn2 = new handleAction2(arg3, arg4 || arg12, arg5),
        value = text ? text + arg22 : arg22;
      arg12._events[value]
        ? arg12._events[value].fn
          ? (arg12._events[value] = [arg12._events[value], hasOwn2])
          : arg12._events[value].push(hasOwn2)
        : ((arg12._events[value] = hasOwn2), arg12._eventsCount++);
      return arg12;
    }
    function handleAction4(arg12, arg22) {
      --arg12._eventsCount === 0 ? (arg12._events = new handleAction()) : delete arg12._events[arg22];
    }
    function handleAction5() {
      this._events = new handleAction();
      this._eventsCount = 0;
    }
    handleAction5.prototype.eventNames = function () {
      var items = [],
        value,
        value2;
      if (this._eventsCount === 0) return items;
      for (value2 in (value = this._events))
        hasOwnProperty2.call(value, value2) && items.push(text ? value2.slice(1) : value2);
      return Object.getOwnPropertySymbols ? items.concat(Object.getOwnPropertySymbols(value)) : items;
    };
    handleAction5.prototype.listeners = function (arg12) {
      var value = text ? text + arg12 : arg12,
        value2 = this._events[value];
      if (!value2) return [];
      if (value2.fn) return [value2.fn];
      for (var number = 0, value3 = value2.length, result = Array(value3); number < value3; number++)
        result[number] = value2[number].fn;
      return result;
    };
    handleAction5.prototype.listenerCount = function (arg12) {
      var value = text ? text + arg12 : arg12,
        value2 = this._events[value];
      return value2 ? (value2.fn ? 1 : value2.length) : 0;
    };
    handleAction5.prototype.emit = function (arg12, arg22, arg3, arg4, arg5, arg6) {
      var value = text ? text + arg12 : arg12;
      if (!this._events[value]) return false;
      var value2 = this._events[value],
        value3 = arguments.length,
        value4,
        value5;
      if (value2.fn) {
        switch ((value2.once && this.removeListener(arg12, value2.fn, void 0, true), value3)) {
          case 1:
            return (value2.fn.call(value2.context), true);
          case 2:
            return (value2.fn.call(value2.context, arg22), true);
          case 3:
            return (value2.fn.call(value2.context, arg22, arg3), true);
          case 4:
            return (value2.fn.call(value2.context, arg22, arg3, arg4), true);
          case 5:
            return (value2.fn.call(value2.context, arg22, arg3, arg4, arg5), true);
          case 6:
            return (value2.fn.call(value2.context, arg22, arg3, arg4, arg5, arg6), true);
        }
        for (value5 = 1, value4 = Array(value3 - 1); value5 < value3; value5++)
          value4[value5 - 1] = arguments[value5];
        value2.fn.apply(value2.context, value4);
      } else {
        var value6 = value2.length,
          value7;
        for (value5 = 0; value5 < value6; value5++)
          switch (
            (value2[value5].once && this.removeListener(arg12, value2[value5].fn, void 0, true), value3)
          ) {
            case 1:
              value2[value5].fn.call(value2[value5].context);
              break;
            case 2:
              value2[value5].fn.call(value2[value5].context, arg22);
              break;
            case 3:
              value2[value5].fn.call(value2[value5].context, arg22, arg3);
              break;
            case 4:
              value2[value5].fn.call(value2[value5].context, arg22, arg3, arg4);
              break;
            default:
              if (!value4)
                for (value7 = 1, value4 = Array(value3 - 1); value7 < value3; value7++)
                  value4[value7 - 1] = arguments[value7];
              value2[value5].fn.apply(value2[value5].context, value4);
          }
      }
      return true;
    };
    handleAction5.prototype.on = function (arg12, arg22, arg3) {
      return handleAction3(this, arg12, arg22, arg3, false);
    };
    handleAction5.prototype.once = function (arg12, arg22, arg3) {
      return handleAction3(this, arg12, arg22, arg3, true);
    };
    handleAction5.prototype.removeListener = function (arg12, arg22, arg3, arg4) {
      var value = text ? text + arg12 : arg12;
      if (!this._events[value]) return this;
      if (!arg22) return (handleAction4(this, value), this);
      var value2 = this._events[value];
      if (value2.fn)
        value2.fn !== arg22 ||
          (arg4 && !value2.once) ||
          (arg3 && value2.context !== arg3) ||
          handleAction4(this, value);
      else {
        for (var number = 0, items = [], value3 = value2.length; number < value3; number++)
          (value2[number].fn !== arg22 ||
            (arg4 && !value2[number].once) ||
            (arg3 && value2[number].context !== arg3)) &&
            items.push(value2[number]);
        items.length
          ? (this._events[value] = items.length === 1 ? items[0] : items)
          : handleAction4(this, value);
      }
      return this;
    };
    handleAction5.prototype.removeAllListeners = function (arg12) {
      var value;
      arg12
        ? ((value = text ? text + arg12 : arg12), this._events[value] && handleAction4(this, value))
        : ((this._events = new handleAction()), (this._eventsCount = 0));
      return this;
    };
    handleAction5.prototype.off = handleAction5.prototype.removeListener;
    handleAction5.prototype.addListener = handleAction5.prototype.on;
    handleAction5.prefixed = text;
    handleAction5.EventEmitter = handleAction5;
    arg2 !== void 0 && (arg2.exports = handleAction5);
  })(),
  1,
);
var $e = Qe.default;
var et = ArrayBuffer;
var tt = Uint8Array;
var nt = Uint16Array;
var rt = Int16Array;
var it = Int32Array;
var at = function (arg1, arg2, arg3) {
  if (tt.prototype.slice) return tt.prototype.slice.call(arg1, arg2, arg3);
  (arg2 == null || arg2 < 0) && (arg2 = 0);
  (arg3 == null || arg3 > arg1.length) && (arg3 = arg1.length);
  var value = new tt(arg3 - arg2);
  value.set(arg1.subarray(arg2, arg3));
  return value;
};
var ot = function (arg1, arg2, arg3, arg4) {
  if (tt.prototype.fill) return tt.prototype.fill.call(arg1, arg2, arg3, arg4);
  for (
    (arg3 == null || arg3 < 0) && (arg3 = 0),
      (arg4 == null || arg4 > arg1.length) && (arg4 = arg1.length);
    arg3 < arg4;
    ++arg3
  )
    arg1[arg3] = arg2;
  return arg1;
};
var st = function (arg1, arg2, arg3, arg4) {
  if (tt.prototype.copyWithin) return tt.prototype.copyWithin.call(arg1, arg2, arg3, arg4);
  for (
    (arg3 == null || arg3 < 0) && (arg3 = 0),
      (arg4 == null || arg4 > arg1.length) && (arg4 = arg1.length);
    arg3 < arg4;

  )
    arg1[arg2++] = arg1[arg3++];
};
var ct = [
  `invalid zstd data`,
  `window size too large (>2046MB)`,
  `invalid block type`,
  `FSE accuracy too high`,
  `match distance too far back`,
  `unexpected EOF`,
];
var lt = function (arg1, arg2, arg3) {
  var result = Error(arg2 || ct[arg1]);
  if (((result.code = arg1), Error.captureStackTrace && Error.captureStackTrace(result, lt), !arg3))
    throw result;
  return result;
};
var ut = function (arg1, arg2, arg3) {
  for (var number = 0, number2 = 0; number < arg3; ++number) number2 |= arg1[arg2++] << (number << 3);
  return number2;
};
var dt = function (arg1, arg2) {
  return (arg1[arg2] | (arg1[arg2 + 1] << 8) | (arg1[arg2 + 2] << 16) | (arg1[arg2 + 3] << 24)) >>> 0;
};
var ft = function (arg1, arg2) {
  var value = arg1[0] | (arg1[1] << 8) | (arg1[2] << 16);
  if (value == 3126568 && arg1[3] == 253) {
    var value2 = arg1[4],
      value3 = (value2 >> 5) & 1,
      value4 = (value2 >> 2) & 1,
      value5 = value2 & 3,
      value6 = value2 >> 6;
    value2 & 8 && lt(0);
    var value7 = 6 - value3,
      value8 = value5 == 3 ? 4 : value5,
      result = ut(arg1, value7, value8);
    value7 += value8;
    var value9 = value6 ? 1 << value6 : value3,
      value10 = ut(arg1, value7, value9) + (value6 == 1 && 256),
      value11 = value10;
    if (!value3) {
      var value12 = 1 << (10 + (arg1[5] >> 3));
      value11 = value12 + (value12 >> 3) * (arg1[5] & 7);
    }
    value11 > 0x7fe00000 && lt(1);
    var value13 = new tt((arg2 == 1 ? value10 || value11 : arg2 ? 0 : value11) + 12);
    value13[0] = 1;
    value13[4] = 4;
    value13[8] = 8;
    return {
      b: value7 + value9,
      y: 0,
      l: 0,
      d: result,
      w: arg2 && arg2 != 1 ? arg2 : value13.subarray(12),
      e: value11,
      o: new it(value13.buffer, 0, 3),
      u: value10,
      c: value4,
      m: Math.min(131072, value11),
    };
  }
  if (((value >> 4) | (arg1[3] << 20)) == 25481893) return dt(arg1, 4) + 8;
  lt(0);
};
var pt = function (arg1) {
  for (var number = 0; 1 << number <= arg1; ++number);
  return number - 1;
};
var mt = function (arg1, arg2, arg3) {
  var value = (arg2 << 3) + 4,
    value2 = (arg1[arg2] & 15) + 5;
  value2 > arg3 && lt(3);
  for (
    var value3 = 1 << value2,
      value4 = value3,
      value5 = -1,
      value6 = -1,
      value7 = -1,
      value8 = value3,
      value9 = new et(512 + (value3 << 2)),
      value10 = new rt(value9, 0, 256),
      value11 = new nt(value9, 0, 256),
      value12 = new nt(value9, 512, value3),
      value13 = 512 + (value3 << 1),
      value14 = new tt(value9, value13, value3),
      value15 = new tt(value9, value13 + value3);
    value5 < 255 && value4 > 0;

  ) {
    var result = pt(value4 + 1),
      value16 = value >> 3,
      value17 = (1 << (result + 1)) - 1,
      value18 =
        ((arg1[value16] | (arg1[value16 + 1] << 8) | (arg1[value16 + 2] << 16)) >> (value & 7)) &
        value17,
      value19 = (1 << result) - 1,
      value20 = value17 - value4 - 1,
      value21 = value18 & value19;
    if (
      (value21 < value20
        ? ((value += result), (value18 = value21))
        : ((value += result + 1), value18 > value19 && (value18 -= value20)),
      (value10[++value5] = --value18),
      value18 == -1 ? ((value4 += value18), (value14[--value8] = value5)) : (value4 -= value18),
      !value18)
    )
      do {
        var value22 = value >> 3;
        value6 = ((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value & 7)) & 3;
        value += 2;
        value5 += value6;
      } while (value6 == 3);
  }
  (value5 > 255 || value4) && lt(0);
  for (
    var number = 0, value23 = (value3 >> 1) + (value3 >> 3) + 3, value24 = value3 - 1, number2 = 0;
    number2 <= value5;
    ++number2
  ) {
    var value25 = value10[number2];
    if (value25 < 1) value11[number2] = -value25;
    else
      for (value7 = 0; value7 < value25; ++value7) {
        value14[number] = number2;
        do number = (number + value23) & value24;
        while (number >= value8);
      }
  }
  for (number && lt(0), value7 = 0; value7 < value3; ++value7) {
    var value26 = value11[value14[value7]]++,
      value27 = (value15[value7] = value2 - pt(value26));
    value12[value7] = (value26 << value27) - value3;
  }
  return [
    (value + 7) >> 3,
    {
      b: value2,
      s: value14,
      n: value15,
      t: value12,
    },
  ];
};
var ht = function (arg1, arg2) {
  var number = 0,
    value = -1,
    value2 = new tt(292),
    value3 = arg1[arg2],
    result = value2.subarray(0, 256),
    result2 = value2.subarray(256, 268),
    value4 = new nt(value2.buffer, 268);
  if (value3 < 128) {
    var result3 = mt(arg1, arg2 + 1, 6),
      value5 = result3[0],
      value6 = result3[1];
    arg2 += value3;
    var value7 = value5 << 3,
      value8 = arg1[arg2];
    value8 || lt(0);
    for (
      var number2 = 0, number3 = 0, b4 = value6.b, value9 = b4, value10 = (++arg2 << 3) - 8 + pt(value8);
      (value10 -= b4), !(value10 < value7);

    ) {
      var value11 = value10 >> 3;
      if (
        ((number2 += ((arg1[value11] | (arg1[value11 + 1] << 8)) >> (value10 & 7)) & ((1 << b4) - 1)),
        (result[++value] = value6.s[number2]),
        (value10 -= value9),
        value10 < value7)
      )
        break;
      value11 = value10 >> 3;
      number3 += ((arg1[value11] | (arg1[value11 + 1] << 8)) >> (value10 & 7)) & ((1 << value9) - 1);
      result[++value] = value6.s[number3];
      b4 = value6.n[number2];
      number2 = value6.t[number2];
      value9 = value6.n[number3];
      number3 = value6.t[number3];
    }
    ++value > 255 && lt(0);
  } else {
    for (value = value3 - 127; number < value; number += 2) {
      var value12 = arg1[++arg2];
      result[number] = value12 >> 4;
      result[number + 1] = value12 & 15;
    }
    ++arg2;
  }
  var number4 = 0;
  for (number = 0; number < value; ++number) {
    var value13 = result[number];
    value13 > 11 && lt(0);
    number4 += value13 && 1 << (value13 - 1);
  }
  var value14 = pt(number4) + 1,
    value15 = 1 << value14,
    value16 = value15 - number4;
  for (
    value16 & (value16 - 1) && lt(0), result[value++] = pt(value16) + 1, number = 0;
    number < value;
    ++number
  ) {
    var value13 = result[number];
    ++result2[(result[number] = value13 && value14 + 1 - value13)];
  }
  var value17 = new tt(value15 << 1),
    result4 = value17.subarray(0, value15),
    result5 = value17.subarray(value15);
  for (value4[value14] = 0, number = value14; number > 0; --number) {
    var value18 = value4[number];
    ot(
      result5,
      number,
      value18,
      (value4[number - 1] = value18 + result2[number] * (1 << (value14 - number))),
    );
  }
  for (value4[0] != value15 && lt(0), number = 0; number < value; ++number) {
    var value19 = result[number];
    if (value19) {
      var value20 = value4[value19];
      ot(result4, number, value20, (value4[value19] = value20 + (1 << (value14 - value19))));
    }
  }
  return [
    arg2,
    {
      n: result5,
      b: value14,
      s: result4,
    },
  ];
};
var gt = mt(
  new tt([81, 16, 99, 140, 49, 198, 24, 99, 12, 33, 196, 24, 99, 102, 102, 134, 70, 146, 4]),
  0,
  6,
)[1];
var _t = mt(
  new tt([
    33, 20, 196, 24, 99, 140, 33, 132, 16, 66, 8, 33, 132, 16, 66, 8, 33, 68, 68, 68, 68, 68, 68, 68, 68,
    36, 9,
  ]),
  0,
  6,
)[1];
var vt = mt(new tt([32, 132, 16, 66, 102, 70, 68, 68, 68, 68, 36, 73, 2]), 0, 5)[1];
var yt = function (arg1, arg2) {
  for (var value = arg1.length, value2 = new it(value), number = 0; number < value; ++number)
    ((value2[number] = arg2), (arg2 += 1 << arg1[number]));
  return value2;
};
var bt = new tt(new it([0, 0, 0, 0, 16843009, 50528770, 0x8070604, 0xc0b0a09, 269422093]).buffer, 0, 36);
var xt = yt(bt, 0);
var St = new tt(
  new it([0, 0, 0, 0, 0, 0, 0, 0, 16843009, 50528770, 0x7050404, 0xb0a0908, 0xf0e0d0c, 16]).buffer,
  0,
  53,
);
var Ct = yt(St, 3);
var wt = function (arg1, arg2, arg3) {
  var value = arg1.length,
    value2 = arg2.length,
    value3 = arg1[value - 1],
    value4 = (1 << arg3.b) - 1,
    value5 = -arg3.b;
  value3 || lt(0);
  for (
    var number = 0, b4 = arg3.b, value6 = (value << 3) - 8 + pt(value3) - b4, value7 = -1;
    value6 > value5 && value7 < value2;

  ) {
    var value8 = value6 >> 3,
      value9 = (arg1[value8] | (arg1[value8 + 1] << 8) | (arg1[value8 + 2] << 16)) >> (value6 & 7);
    number = ((number << b4) | value9) & value4;
    arg2[++value7] = arg3.s[number];
    value6 -= b4 = arg3.n[number];
  }
  (value6 != value5 || value7 + 1 != value2) && lt(0);
};
var Tt = function (arg1, arg2, arg3) {
  var number = 6,
    value = (arg2.length + 3) >> 2,
    value2 = value << 1,
    value3 = value + value2;
  wt(arg1.subarray(number, (number += arg1[0] | (arg1[1] << 8))), arg2.subarray(0, value), arg3);
  wt(arg1.subarray(number, (number += arg1[2] | (arg1[3] << 8))), arg2.subarray(value, value2), arg3);
  wt(arg1.subarray(number, (number += arg1[4] | (arg1[5] << 8))), arg2.subarray(value2, value3), arg3);
  wt(arg1.subarray(number), arg2.subarray(value3), arg3);
};
var Et = function (arg1, arg2, arg3) {
  var value,
    b4 = arg2.b,
    value2 = arg1[b4],
    value3 = (value2 >> 1) & 3;
  arg2.l = value2 & 1;
  var value4 = (value2 >> 3) | (arg1[b4 + 1] << 5) | (arg1[b4 + 2] << 13),
    value5 = (b4 += 3) + value4;
  if (value3 == 1)
    return b4 >= arg1.length
      ? void 0
      : ((arg2.b = b4 + 1),
        arg3 ? (ot(arg3, arg1[b4], arg2.y, (arg2.y += value4)), arg3) : ot(new tt(value4), arg1[b4]));
  if (!(value5 > arg1.length)) {
    if (value3 == 0)
      return (
        (arg2.b = value5),
        arg3
          ? (arg3.set(arg1.subarray(b4, value5), arg2.y), (arg2.y += value4), arg3)
          : at(arg1, b4, value5)
      );
    if (value3 == 2) {
      var value6 = arg1[b4],
        value7 = value6 & 3,
        value8 = (value6 >> 2) & 3,
        value9 = value6 >> 4,
        number = 0,
        number2 = 0;
      value7 < 2
        ? value8 & 1
          ? (value9 |= (arg1[++b4] << 4) | (value8 & 2 && arg1[++b4] << 12))
          : (value9 = value6 >> 3)
        : ((number2 = value8),
          value8 < 2
            ? ((value9 |= (arg1[++b4] & 63) << 4), (number = (arg1[b4] >> 6) | (arg1[++b4] << 2)))
            : value8 == 2
              ? ((value9 |= (arg1[++b4] << 4) | ((arg1[++b4] & 3) << 12)),
                (number = (arg1[b4] >> 2) | (arg1[++b4] << 6)))
              : ((value9 |= (arg1[++b4] << 4) | ((arg1[++b4] & 63) << 12)),
                (number = (arg1[b4] >> 6) | (arg1[++b4] << 2) | (arg1[++b4] << 10))));
      ++b4;
      var value10 = arg3 ? arg3.subarray(arg2.y, arg2.y + arg2.m) : new tt(arg2.m),
        value11 = value10.length - value9;
      if (value7 == 0) value10.set(arg1.subarray(b4, (b4 += value9)), value11);
      else if (value7 == 1) ot(value10, arg1[b4++], value11);
      else {
        var h10 = arg2.h;
        if (value7 == 2) {
          var result = ht(arg1, b4);
          number += b4 - (b4 = result[0]);
          arg2.h = h10 = result[1];
        } else h10 || lt(0);
        (number2 ? Tt : wt)(arg1.subarray(b4, (b4 += number)), value10.subarray(value11), h10);
      }
      var value12 = arg1[b4++];
      if (value12) {
        value12 == 255
          ? (value12 = (arg1[b4++] | (arg1[b4++] << 8)) + 32512)
          : value12 > 127 && (value12 = ((value12 - 128) << 8) | arg1[b4++]);
        var value13 = arg1[b4++];
        value13 & 3 && lt(0);
        for (var items = [_t, vt, gt], number3 = 2; number3 > -1; --number3) {
          var value14 = (value13 >> ((number3 << 1) + 2)) & 3;
          if (value14 == 1) {
            var value15 = new tt([0, 0, arg1[b4++]]);
            items[number3] = {
              s: value15.subarray(2, 3),
              n: value15.subarray(0, 1),
              t: new nt(value15.buffer, 0, 1),
              b: 0,
            };
          } else
            value14 == 2
              ? ((value = mt(arg1, b4, 9 - (number3 & 1))), (b4 = value[0]), (items[number3] = value[1]))
              : value14 == 3 && (arg2.t || lt(0), (items[number3] = arg2.t[number3]));
        }
        var value16 = (arg2.t = items),
          value17 = value16[0],
          value18 = value16[1],
          value19 = value16[2],
          value20 = arg1[value5 - 1];
        value20 || lt(0);
        var value21 = (value5 << 3) - 8 + pt(value20) - value19.b,
          value22 = value21 >> 3,
          number4 = 0,
          value23 =
            ((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value21 & 7)) & ((1 << value19.b) - 1);
        value22 = (value21 -= value18.b) >> 3;
        var value24 =
          ((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value21 & 7)) & ((1 << value18.b) - 1);
        value22 = (value21 -= value17.b) >> 3;
        var value25 =
          ((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value21 & 7)) & ((1 << value17.b) - 1);
        for (++value12; --value12; ) {
          var value26 = value19.s[value23],
            value27 = value19.n[value23],
            value28 = value17.s[value25],
            value29 = value17.n[value25],
            value30 = value18.s[value24],
            value31 = value18.n[value24];
          value22 = (value21 -= value30) >> 3;
          var value32 = 1 << value30,
            value33 =
              value32 +
              (((arg1[value22] |
                (arg1[value22 + 1] << 8) |
                (arg1[value22 + 2] << 16) |
                (arg1[value22 + 3] << 24)) >>>
                (value21 & 7)) &
                (value32 - 1));
          value22 = (value21 -= St[value28]) >> 3;
          var value34 =
            Ct[value28] +
            (((arg1[value22] | (arg1[value22 + 1] << 8) | (arg1[value22 + 2] << 16)) >> (value21 & 7)) &
              ((1 << St[value28]) - 1));
          value22 = (value21 -= bt[value26]) >> 3;
          var value35 =
            xt[value26] +
            (((arg1[value22] | (arg1[value22 + 1] << 8) | (arg1[value22 + 2] << 16)) >> (value21 & 7)) &
              ((1 << bt[value26]) - 1));
          if (
            ((value22 = (value21 -= value27) >> 3),
            (value23 =
              value19.t[value23] +
              (((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value21 & 7)) & ((1 << value27) - 1))),
            (value22 = (value21 -= value29) >> 3),
            (value25 =
              value17.t[value25] +
              (((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value21 & 7)) & ((1 << value29) - 1))),
            (value22 = (value21 -= value31) >> 3),
            (value24 =
              value18.t[value24] +
              (((arg1[value22] | (arg1[value22 + 1] << 8)) >> (value21 & 7)) & ((1 << value31) - 1))),
            value33 > 3)
          )
            ((arg2.o[2] = arg2.o[1]), (arg2.o[1] = arg2.o[0]), (arg2.o[0] = value33 -= 3));
          else {
            var value36 = value33 - (value35 != 0);
            value36
              ? ((value33 = value36 == 3 ? arg2.o[0] - 1 : arg2.o[value36]),
                value36 > 1 && (arg2.o[2] = arg2.o[1]),
                (arg2.o[1] = arg2.o[0]),
                (arg2.o[0] = value33))
              : (value33 = arg2.o[0]);
          }
          for (var number3 = 0; number3 < value35; ++number3)
            value10[number4 + number3] = value10[value11 + number3];
          number4 += value35;
          value11 += value35;
          var value37 = number4 - value33;
          if (value37 < 0) {
            var value38 = -value37,
              value39 = arg2.e + value37;
            value38 > value34 && (value38 = value34);
            for (var number3 = 0; number3 < value38; ++number3)
              value10[number4 + number3] = arg2.w[value39 + number3];
            number4 += value38;
            value34 -= value38;
            value37 = 0;
          }
          for (var number3 = 0; number3 < value34; ++number3)
            value10[number4 + number3] = value10[value37 + number3];
          number4 += value34;
        }
        if (number4 != value11)
          for (; value11 < value10.length; ) value10[number4++] = value10[value11++];
        else number4 = value10.length;
        arg3 ? (arg2.y += number4) : (value10 = at(value10, 0, number4));
      } else if (arg3) {
        if (((arg2.y += value9), value11))
          for (var number3 = 0; number3 < value9; ++number3)
            value10[number3] = value10[value11 + number3];
      } else value11 && (value10 = at(value10, value11));
      arg2.b = value5;
      return value10;
    }
    lt(2);
  }
};
var Dt = function (arg1, arg2) {
  if (arg1.length == 1) return arg1[0];
  for (var value = new tt(arg2), number = 0, number2 = 0; number < arg1.length; ++number) {
    var value2 = arg1[number];
    value.set(value2, number2);
    number2 += value2.length;
  }
  return value;
};
function Ot(arg1, arg2) {
  for (var items = [], value = +!arg2, number = 0, number2 = 0; arg1.length; ) {
    var result = ft(arg1, value || arg2);
    if (typeof result == `object`) {
      for (
        value
          ? ((arg2 = null),
            result.w.length == result.u && (items.push((arg2 = result.w)), (number2 += result.u)))
          : (items.push(arg2), (result.e = 0));
        !result.l;

      ) {
        var result2 = Et(arg1, result, arg2);
        result2 || lt(5);
        arg2
          ? (result.e = result.y)
          : (items.push(result2),
            (number2 += result2.length),
            st(result.w, 0, result2.length),
            result.w.set(result2, result.w.length - result2.length));
      }
      number = result.b + result.c * 4;
    } else number = result;
    arg1 = arg1.subarray(number);
  }
  return Dt(items, number2);
}

var kt = toESModule(
  createCommonJS((arg1, arg2) => {
    var result = (() => {
      var defineProperty2 = Object.defineProperty,
        getOwnPropertyDescriptor = Object.getOwnPropertyDescriptor,
        getOwnPropertyNames = Object.getOwnPropertyNames,
        getOwnPropertySymbols = Object.getOwnPropertySymbols,
        hasOwnProperty2 = Object.prototype.hasOwnProperty,
        propertyIsEnumerable = Object.prototype.propertyIsEnumerable,
        handleAction = (arg12, arg22, arg3) =>
          arg22 in arg12
            ? defineProperty2(arg12, arg22, {
                enumerable: true,
                configurable: true,
                writable: true,
                value: arg3,
              })
            : (arg12[arg22] = arg3),
        handleAction2 = (arg12, arg22) => {
          for (var value3 in (arg22 ||= {}))
            hasOwnProperty2.call(arg22, value3) && handleAction(arg12, value3, arg22[value3]);
          if (getOwnPropertySymbols)
            for (var value3 of getOwnPropertySymbols(arg22))
              propertyIsEnumerable.call(arg22, value3) && handleAction(arg12, value3, arg22[value3]);
          return arg12;
        },
        handleAction3 = (arg12, arg22) => {
          for (var value3 in arg22)
            defineProperty2(arg12, value3, {
              get: arg22[value3],
              enumerable: true,
            });
        },
        handleAction4 = (arg12, arg22, arg3, arg4) => {
          if ((arg22 && typeof arg22 == `object`) || typeof arg22 == `function`)
            for (let value3 of getOwnPropertyNames(arg22))
              !hasOwnProperty2.call(arg12, value3) &&
                value3 !== arg3 &&
                defineProperty2(arg12, value3, {
                  get: () => arg22[value3],
                  enumerable: !(arg4 = getOwnPropertyDescriptor(arg22, value3)) || arg4.enumerable,
                });
          return arg12;
        },
        handleAction5 = (arg12) =>
          handleAction4(
            defineProperty2({}, `__esModule`, {
              value: true,
            }),
            arg12,
          ),
        handleAction6 = (arg12, arg22, arg3) =>
          handleAction(arg12, typeof arg22 == `symbol` ? arg22 : arg22 + ``, arg3),
        options = {};
      handleAction3(options, {
        DEFAULT_OPTIONS: () => options2,
        DEFAULT_UUID_LENGTH: () => number,
        default: () => value2,
      });
      var text = `5.3.2`,
        number = 6,
        options2 = {
          dictionary: `alphanum`,
          shuffle: true,
          debug: false,
          length: number,
          counter: 0,
        },
        value = class {
          constructor(value3 = {}) {
            handleAction6(this, `counter`);
            handleAction6(this, `debug`);
            handleAction6(this, `dict`);
            handleAction6(this, `version`);
            handleAction6(this, `dictIndex`, 0);
            handleAction6(this, `dictRange`, []);
            handleAction6(this, `lowerBound`, 0);
            handleAction6(this, `upperBound`, 0);
            handleAction6(this, `dictLength`, 0);
            handleAction6(this, `uuidLength`);
            handleAction6(this, `_digit_first_ascii`, 48);
            handleAction6(this, `_digit_last_ascii`, 58);
            handleAction6(this, `_alpha_lower_first_ascii`, 97);
            handleAction6(this, `_alpha_lower_last_ascii`, 123);
            handleAction6(this, `_hex_last_ascii`, 103);
            handleAction6(this, `_alpha_upper_first_ascii`, 65);
            handleAction6(this, `_alpha_upper_last_ascii`, 91);
            handleAction6(this, `_number_dict_ranges`, {
              digits: [this._digit_first_ascii, this._digit_last_ascii],
            });
            handleAction6(this, `_alpha_dict_ranges`, {
              lowerCase: [this._alpha_lower_first_ascii, this._alpha_lower_last_ascii],
              upperCase: [this._alpha_upper_first_ascii, this._alpha_upper_last_ascii],
            });
            handleAction6(this, `_alpha_lower_dict_ranges`, {
              lowerCase: [this._alpha_lower_first_ascii, this._alpha_lower_last_ascii],
            });
            handleAction6(this, `_alpha_upper_dict_ranges`, {
              upperCase: [this._alpha_upper_first_ascii, this._alpha_upper_last_ascii],
            });
            handleAction6(this, `_alphanum_dict_ranges`, {
              digits: [this._digit_first_ascii, this._digit_last_ascii],
              lowerCase: [this._alpha_lower_first_ascii, this._alpha_lower_last_ascii],
              upperCase: [this._alpha_upper_first_ascii, this._alpha_upper_last_ascii],
            });
            handleAction6(this, `_alphanum_lower_dict_ranges`, {
              digits: [this._digit_first_ascii, this._digit_last_ascii],
              lowerCase: [this._alpha_lower_first_ascii, this._alpha_lower_last_ascii],
            });
            handleAction6(this, `_alphanum_upper_dict_ranges`, {
              digits: [this._digit_first_ascii, this._digit_last_ascii],
              upperCase: [this._alpha_upper_first_ascii, this._alpha_upper_last_ascii],
            });
            handleAction6(this, `_hex_dict_ranges`, {
              decDigits: [this._digit_first_ascii, this._digit_last_ascii],
              alphaDigits: [this._alpha_lower_first_ascii, this._hex_last_ascii],
            });
            handleAction6(this, `_dict_ranges`, {
              _number_dict_ranges: this._number_dict_ranges,
              _alpha_dict_ranges: this._alpha_dict_ranges,
              _alpha_lower_dict_ranges: this._alpha_lower_dict_ranges,
              _alpha_upper_dict_ranges: this._alpha_upper_dict_ranges,
              _alphanum_dict_ranges: this._alphanum_dict_ranges,
              _alphanum_lower_dict_ranges: this._alphanum_lower_dict_ranges,
              _alphanum_upper_dict_ranges: this._alphanum_upper_dict_ranges,
              _hex_dict_ranges: this._hex_dict_ranges,
            });
            handleAction6(this, `log`, (...value5) => {
              let items = [...value5];
              items[0] = `[short-unique-id] ${value5[0]}`;
              this.debug === true && typeof console < `u` && console !== null && console.log(...items);
            });
            handleAction6(this, `_normalizeDictionary`, (arg12, arg22) => {
              let value5;
              if (arg12 && Array.isArray(arg12) && arg12.length > 1) value5 = arg12;
              else {
                value5 = [];
                this.dictIndex = 0;
                let text2 = `_${arg12}_dict_ranges`,
                  value6 = this._dict_ranges[text2],
                  number2 = 0;
                for (let [, value7] of Object.entries(value6)) {
                  let [value8, value9] = value7;
                  number2 += Math.abs(value9 - value8);
                }
                value5 = Array(number2);
                let number3 = 0;
                for (let [, value7] of Object.entries(value6)) {
                  this.dictRange = value7;
                  this.lowerBound = this.dictRange[0];
                  this.upperBound = this.dictRange[1];
                  let value8 = this.lowerBound <= this.upperBound,
                    lowerBound = this.lowerBound,
                    upperBound = this.upperBound;
                  if (value8)
                    for (let value9 = lowerBound; value9 < upperBound; value9++)
                      ((value5[number3++] = String.fromCharCode(value9)), (this.dictIndex = value9));
                  else
                    for (let value9 = lowerBound; value9 > upperBound; value9--)
                      ((value5[number3++] = String.fromCharCode(value9)), (this.dictIndex = value9));
                }
                value5.length = number3;
              }
              if (arg22) {
                let value6 = value5.length;
                for (let value7 = value6 - 1; value7 > 0; value7--) {
                  let result3 = Math.floor(Math.random() * (value7 + 1));
                  [value5[value7], value5[result3]] = [value5[result3], value5[value7]];
                }
              }
              return value5;
            });
            handleAction6(this, `setDictionary`, (arg12, arg22) => {
              this.dict = this._normalizeDictionary(arg12, arg22);
              this.dictLength = this.dict.length;
              this.setCounter(0);
            });
            handleAction6(this, `seq`, () => this.sequentialUUID());
            handleAction6(this, `sequentialUUID`, () => {
              let dictLength = this.dictLength,
                dict = this.dict,
                counter2 = this.counter,
                items = [];
              do {
                let value5 = counter2 % dictLength;
                counter2 = Math.trunc(counter2 / dictLength);
                items.push(dict[value5]);
              } while (counter2 !== 0);
              let result3 = items.join(``);
              this.counter += 1;
              return result3;
            });
            handleAction6(this, `rnd`, (value5 = this.uuidLength || number) => this.randomUUID(value5));
            handleAction6(this, `randomUUID`, (value5 = this.uuidLength || number) => {
              if (value5 == null || value5 < 1) throw Error(`Invalid UUID Length Provided`);
              let result3 = Array(value5),
                dictLength = this.dictLength,
                dict = this.dict;
              for (let number2 = 0; number2 < value5; number2++) {
                let result4 = Math.floor(Math.random() * dictLength);
                result3[number2] = dict[result4];
              }
              return result3.join(``);
            });
            handleAction6(this, `fmt`, (arg12, arg22) => this.formattedUUID(arg12, arg22));
            handleAction6(this, `formattedUUID`, (arg12, arg22) => {
              let options3 = {
                $r: this.randomUUID,
                $s: this.sequentialUUID,
                $t: this.stamp,
              };
              return arg12.replace(/\$[rs]\d{0,}|\$t0|\$t[1-9]\d{1,}/g, (arg13) => {
                let result3 = arg13.slice(0, 2),
                  result4 = Number.parseInt(arg13.slice(2), 10);
                return result3 === `$s`
                  ? options3[result3]().padStart(result4, `0`)
                  : result3 === `$t` && arg22
                    ? options3[result3](result4, arg22)
                    : options3[result3](result4);
              });
            });
            handleAction6(this, `availableUUIDs`, (value5 = this.uuidLength) =>
              Number.parseFloat(([...new Set(this.dict)].length ** value5).toFixed(0)),
            );
            handleAction6(this, `_collisionCache`, new Map());
            handleAction6(
              this,
              `approxMaxBeforeCollision`,
              (value5 = this.availableUUIDs(this.uuidLength)) => {
                let value6 = value5,
                  result3 = this._collisionCache.get(value6);
                if (result3 !== void 0) return result3;
                let result4 = Number.parseFloat(Math.sqrt((Math.PI / 2) * value5).toFixed(20));
                this._collisionCache.set(value6, result4);
                return result4;
              },
            );
            handleAction6(
              this,
              `collisionProbability`,
              (value5 = this.availableUUIDs(this.uuidLength), value6 = this.uuidLength) =>
                Number.parseFloat(
                  (this.approxMaxBeforeCollision(value5) / this.availableUUIDs(value6)).toFixed(20),
                ),
            );
            handleAction6(this, `uniqueness`, (value5 = this.availableUUIDs(this.uuidLength)) => {
              let result3 = Number.parseFloat(
                (1 - this.approxMaxBeforeCollision(value5) / value5).toFixed(20),
              );
              return result3 > 1 ? 1 : result3 < 0 ? 0 : result3;
            });
            handleAction6(this, `getVersion`, () => this.version);
            handleAction6(this, `stamp`, (arg12, arg22) => {
              let result3 = Math.floor((arg22 || new Date()) / 1e3).toString(16);
              if (typeof arg12 == `number` && arg12 === 0) return result3;
              if (typeof arg12 != `number` || arg12 < 10)
                throw Error(`Param finalLength must be a number greater than or equal to 10,
or 0 if you want the raw hexadecimal timestamp`);
              let value5 = arg12 - 9,
                result4 = Math.round(Math.random() * (value5 > 15 ? 15 : value5)),
                result5 = this.randomUUID(value5);
              return `${result5.substring(0, result4)}${result3}${result5.substring(result4)}${result4.toString(16)}`;
            });
            handleAction6(this, `parseStamp`, (arg12, arg22) => {
              if (arg22 && !/t0|t[1-9]\d{1,}/.test(arg22))
                throw Error(`Cannot extract date from a formated UUID with no timestamp in the format`);
              let value5 = arg22
                ? arg22
                    .replace(/\$[rs]\d{0,}|\$t0|\$t[1-9]\d{1,}/g, (arg13) => {
                      let options3 = {
                          $r: (arg14) => [...Array(arg14)].map(() => `r`).join(``),
                          $s: (arg14) => [...Array(arg14)].map(() => `s`).join(``),
                          $t: (arg14) => [...Array(arg14)].map(() => `t`).join(``),
                        },
                        result4 = arg13.slice(0, 2),
                        result5 = Number.parseInt(arg13.slice(2), 10);
                      return options3[result4](result5);
                    })
                    .replace(/^(.*?)(t{8,})(.*)$/g, (arg13, arg23, arg3) =>
                      arg12.substring(arg23.length, arg23.length + arg3.length),
                    )
                : arg12;
              if (value5.length === 8) return new Date(Number.parseInt(value5, 16) * 1e3);
              if (value5.length < 10) throw Error(`Stamp length invalid`);
              let result3 = Number.parseInt(value5.substring(value5.length - 1), 16);
              return new Date(Number.parseInt(value5.substring(result3, result3 + 8), 16) * 1e3);
            });
            handleAction6(this, `setCounter`, (arg12) => {
              this.counter = arg12;
            });
            handleAction6(this, `validate`, (arg12, arg22) => {
              let value5 = arg22 ? this._normalizeDictionary(arg22) : this.dict;
              return arg12.split(``).every((item) => value5.includes(item));
            });
            let result2 = handleAction2(handleAction2({}, options2), value3);
            this.counter = 0;
            this.debug = false;
            this.dict = [];
            this.version = text;
            let { dictionary, shuffle, length: value4, counter } = result2;
            this.uuidLength = value4;
            this.setDictionary(dictionary, shuffle);
            this.setCounter(counter);
            this.debug = result2.debug;
            this.log(this.dict);
            this.log(
              `Generator instantiated with Dictionary Size ${this.dictLength} and counter set to ${this.counter}`,
            );
            this.log = this.log.bind(this);
            this.setDictionary = this.setDictionary.bind(this);
            this.setCounter = this.setCounter.bind(this);
            this.seq = this.seq.bind(this);
            this.sequentialUUID = this.sequentialUUID.bind(this);
            this.rnd = this.rnd.bind(this);
            this.randomUUID = this.randomUUID.bind(this);
            this.fmt = this.fmt.bind(this);
            this.formattedUUID = this.formattedUUID.bind(this);
            this.availableUUIDs = this.availableUUIDs.bind(this);
            this.approxMaxBeforeCollision = this.approxMaxBeforeCollision.bind(this);
            this.collisionProbability = this.collisionProbability.bind(this);
            this.uniqueness = this.uniqueness.bind(this);
            this.getVersion = this.getVersion.bind(this);
            this.stamp = this.stamp.bind(this);
            this.parseStamp = this.parseStamp.bind(this);
          }
        };
      handleAction6(value, `default`, value);
      var value2 = value;
      return handleAction5(options);
    })();
    arg2 !== void 0 && (arg2.exports = result.default);
    typeof window < `u` && (result = result.default);
  })(),
  1,
);
var At = [`off`, `minimal`, `low`, `medium`, `high`, `xhigh`, `max`];
var jt = `medium`;
function Mt(arg1) {
  return At.includes(arg1);
}

var Nt = [`off`, `minimal`, `low`, `medium`, `high`];
function Pt(arg1) {
  let options = {};
  for (let value of At) options[value] = arg1.includes(value) ? value : null;
  return options;
}

function Ft(arg1, arg2) {
  if (arg1.includes(arg2)) return arg2;
  let result = At.indexOf(arg2);
  return (
    At.slice(result + 1).find((item) => arg1.includes(item)) ??
    At.slice(0, result)
      .reverse()
      .find((item) => arg1.includes(item))
  );
}

function It(arg1) {
  return (arg1?.effortLevels?.length ?? 0) > 1;
}

function Lt(arg1, arg2) {
  let effortLevels = arg1?.effortLevels;
  if (effortLevels && effortLevels.length !== 0)
    return arg2 && effortLevels.includes(arg2) ? arg2 : Ft(effortLevels, arg1.defaultEffort ?? jt);
}

var Rt = {
  "accounts/fireworks/models/minimax-m3p1-flash": `minimax-m3.1-flash`,
  "accounts/fireworks/models/minimax-m3": `deepseek-v4.1-flash`,
  "accounts/fireworks/models/glm-5p3-flash": `deepseek-v4.1-flash`,
  "glm-5.3-flash": `deepseek-v4.1-flash`,
  "accounts/fireworks/models/qwen3p8-max": `deepseek-v4.1-flash`,
  "accounts/fireworks/models/deepseek-v4p1-flash": `deepseek-v4.1-flash`,
  "accounts/fireworks/models/deepseek-v4p1-flash-1017": `deepseek-v4.1-flash`,
  "accounts/fireworks/models/deepseek-v4p1-flash-1214": `deepseek-v4.1-flash`,
};
function zt(arg1) {
  return Rt[arg1] ?? arg1;
}

async function Bt(arg1, arg2, arg3, arg4) {
  let value = arg3
      ? `?${new URLSearchParams({
          organizationId: arg3,
        })}`
      : ``,
    value2 = await fetch(`${arg1}/models${value}`, {
      headers: {
        Authorization: `Bearer ${arg2}`,
      },
      signal: arg4,
    });
  if (!value2.ok) throw Error(`Failed to load OpenCanvas models: ${value2.status}`);
  let value3 = await value2.json();
  if (!value3) throw Error(`Invalid OpenCanvas model catalog.`);
  return value3;
}

var Vt = (function (arg1) {
  arg1[(arg1.Bad = 0)] = `Bad`;
  arg1[(arg1.Good = 1)] = `Good`;
  return arg1;
})({});
var Ht = class extends Error {
  status;
  annotationIds;
  constructor(arg1, arg2) {
    super(`OpenCanvas feedback failed: ${arg1}`);
    this.status = arg1;
    this.annotationIds = arg2;
  }
};
async function Ut(arg1, arg2, arg3, arg4) {
  let value = await fetch(`${arg2}/feedback`, {
    method: arg1,
    headers: {
      Authorization: `Bearer ${arg3}`,
      "Content-Type": `application/json`,
    },
    body: JSON.stringify(arg4),
  });
  if (!value.ok) {
    let annotationIds = (await value.json().catch(() => void 0))?.error?.annotationIds;
    throw new Ht(
      value.status,
      Array.isArray(annotationIds) ? annotationIds.filter((item) => typeof item == `string`) : [],
    );
  }
  return value;
}

async function Wt(arg1, arg2, arg3) {
  return await (await Ut(`POST`, arg1, arg2, arg3)).json();
}

async function Gt(arg1, arg2, arg3) {
  await Ut(`DELETE`, arg1, arg2, arg3);
}

function Kt(arg1) {
  return arg1?.includes(`budget_exceeded`) ?? false;
}

var qt = `request_too_large`;
function Jt(arg1) {
  return arg1 ? arg1.startsWith(`413 `) || arg1.includes(`FUNCTION_PAYLOAD_TOO_LARGE`) : false;
}

var Yt = [`layout`, `style`, `creative`];
var Xt = [`openai-completions`, `openai-responses`, `anthropic-messages`];
var Zt = 512e3;
var Qt = [
  `google`,
  `deepseek`,
  `moonshotai`,
  `kimi-coding`,
  `openrouter`,
  `together`,
  `opencode`,
  `opencode-go`,
  `xai`,
  `fireworks`,
  `subq`,
  `zai`,
  `github-copilot`,
  `meta`,
  `pen.dev`,
];
var $t = [`fireworks`, `moonshotai`, `opencode`, `opencode-go`];
var en = `pen.dev`;
function tn(arg1) {
  return `pi;${en};${arg1}`;
}

function nn(arg1) {
  let result = tn(``);
  return arg1.startsWith(result) ? tn(zt(arg1.slice(result.length))) : arg1;
}

function rn(arg1) {
  return {
    id: tn(arg1.id),
    displayName: arg1.displayName,
    effortLevels: arg1.effortLevels ?? Nt,
  };
}

function an(arg1, arg2, value = false) {
  let result = arg1.pi.some((item) => item.provider === en),
    result2 = (arg2?.models ?? []).map(rn),
    handleAction = (arg12) => arg12?.startsWith(tn(``)) ?? false,
    { defaultModel } = arg1;
  result &&
    (!defaultModel || handleAction(defaultModel)) &&
    (defaultModel = arg2 ? tn(arg2.defaultModelId) : void 0);
  return {
    ...arg1,
    pi: arg1.pi.map((item) =>
      item.provider === `pen.dev`
        ? {
            ...item,
            supportedModels: result2,
          }
        : item,
    ),
    allSupportedModels: [
      ...arg1.allSupportedModels.filter((item) => !handleAction(item.id)),
      ...(result ? result2 : []),
    ],
    defaultModel,
    modelsLoading: arg1.modelsLoading || (result && value),
  };
}

function on(arg1) {
  return arg1 === `subscription` || arg1 === `api-key`;
}

function sn(arg1) {
  return Math.ceil(arg1 / 4);
}

var cn = `cursor;`;
var ln = {
  effortLevels: [`low`, `medium`, `high`, `xhigh`, `max`],
  defaultEffort: `high`,
};
var un = {
  effortLevels: [`low`, `medium`, `high`, `xhigh`, `max`],
  defaultEffort: `medium`,
};
function dn(arg1, arg2) {
  return arg1 === `codex`
    ? [
        {
          displayName: `GPT 6.3 Astra`,
          id: `gpt-6.3-astra`,
        },
        {
          displayName: `GPT 6.2 Astra`,
          id: `gpt-6.2-astra`,
        },
        {
          displayName: `GPT 6.2 Sol`,
          id: `gpt-6.2-sol`,
        },
        {
          displayName: `GPT 6.1 Sol`,
          id: `gpt-6.1-sol`,
        },
        {
          displayName: `GPT 6.1 Terra`,
          id: `gpt-6.1-terra`,
        },
        {
          displayName: `GPT 6 Astra`,
          id: `gpt-6-astra`,
        },
        {
          displayName: `GPT 6 Sol`,
          id: `gpt-6-sol`,
        },
        {
          displayName: `GPT 6 Luna`,
          id: `gpt-6-luna`,
        },
        {
          displayName: `GPT 5.6 Luna`,
          id: `gpt-5.6-luna`,
        },
      ].map((item) => ({
        ...item,
        ...un,
      }))
    : arg2 === `subscription` || arg2 === `api-key`
      ? [
          {
            displayName: `Claude Fable 5.2`,
            id: `claude-fable-5-2`,
            description: `Deepest reasoning, high cost`,
          },
          {
            displayName: `Claude Opus 5.6`,
            id: `claude-opus-5-6`,
            description: `Highly capable, moderate cost`,
            defaultEffort: `medium`,
          },
          {
            displayName: `Claude Opus 5.5`,
            id: `claude-opus-5-5`,
            description: `Highly capable, moderate cost`,
          },
          {
            displayName: `Claude Sonnet 5.6`,
            id: `claude-sonnet-5-6`,
            description: `Fast, balanced performance`,
          },
          {
            displayName: `Claude Sonnet 5.5`,
            id: `claude-sonnet-5-5`,
            description: `Fast, balanced performance`,
          },
          {
            displayName: `Claude Haiku 5.5`,
            id: `claude-haiku-5-5`,
            description: `Fastest, lowest cost`,
          },
          {
            displayName: `Claude Opus 5`,
            id: `claude-opus-5`,
            description: `Highly capable, moderate cost`,
          },
          {
            displayName: `Claude Sonnet 5`,
            id: `claude-sonnet-5`,
            description: `Fast, balanced performance`,
          },
          {
            displayName: `Claude Haiku 4.5`,
            id: `claude-haiku-4-5`,
            description: `Fastest, lowest cost`,
          },
        ].map((item) => ({
          ...ln,
          ...item,
        }))
      : [
          {
            displayName: `Custom Model`,
            id: `custom-model`,
            ...ln,
          },
        ];
}

function fn(arg1, arg2) {
  return arg1 === `cursor`
    ? `${cn}composer-2.5`
    : arg1 === `codex`
      ? `gpt-6.1-terra`
      : arg2 === `subscription` || arg2 === `api-key`
        ? `claude-opus-5-6`
        : `custom-model`;
}

function pn(arg1) {
  if (arg1.startsWith(`cursor;`))
    return {
      agentType: `cursor`,
    };
  if (arg1.startsWith(`claude-`) || arg1 === `custom-model`)
    return {
      agentType: `claude`,
    };
  if (arg1.startsWith(`gpt-`))
    return {
      agentType: `codex`,
    };
  {
    let [value, value2, value3] = arg1.split(`;`);
    return {
      agentType: `pi`,
      provider: value2,
    };
  }
}

function mn(arg1) {
  return arg1.split(`__`).pop();
}

function hn() {
  let result = dn(`claude`, `subscription`),
    result2 = dn(`codex`, `subscription`),
    result3 = dn(`cursor`, `api-key`);
  return {
    claude: {
      loginType: `subscription`,
      apiKeyStored: false,
      defaultModel: fn(`claude`, `subscription`),
      supportedModels: result,
    },
    codex: {
      loginType: `subscription`,
      apiKeyStored: false,
      defaultModel: fn(`codex`, `subscription`),
      supportedModels: result2,
    },
    cursor: {
      loginType: `api-key`,
      apiKeyStored: false,
      useHttp1: false,
      defaultModel: fn(`cursor`, `api-key`),
      supportedModels: result3,
    },
    pi: [],
    allSupportedModels: [...result, ...result2, ...result3],
  };
}

function gn(arg1) {
  switch (arg1.type) {
    case `image`:
    case `path`:
      return arg1.isTemp ? arg1.path : void 0;
    case `text`:
    case `pdf`:
      return;
    default:
      throw Error(`Unknown attachment ${arg1}`);
  }
}

var _n = {
  import_website: 6e5,
};
function vn(arg1) {
  return arg1 === `claude` || arg1 === `pi`;
}

function yn(arg1) {
  return [
    `# Current App State`,
    ...[
      {
        title: `Open Documents`,
        lines: bn(arg1),
      },
      {
        title: `Capabilities`,
        lines: xn(arg1),
      },
    ]
      .filter((item) => item.lines.length > 0)
      .map((item) =>
        [`## ${item.title}`, ...item.lines].join(`
`),
      ),
  ].join(`

`);
}

function bn({ documents }) {
  if (documents.length === 0) return [`- No document is open.`];
  let result = [...documents].sort((left, right) => (right.focusedAt ?? 0) - (left.focusedAt ?? 0)),
    [value] = result,
    value2 = value.focusedAt == null ? void 0 : value;
  return result.map((item) => {
    let value3 = item === value2 ? ` (most recently focused)` : ``;
    return `- \`${item.uri}\`: ${item.name}${value3}`;
  });
}

function xn({ isSignedIn, shouldAgentMakeImages }) {
  return shouldAgentMakeImages
    ? [`- Generate: unavailable. Create images with your own tools instead.`]
    : isSignedIn
      ? []
      : [
          `- Generate: unavailable until the user signs in to OpenCanvas. Create images with your own tools instead.`,
        ];
}

var Sn = [
  {
    id: `responsive`,
    label: `Desktop (Responsive)`,
    platform: `desktop`,
    mobile: false,
  },
  {
    id: `phone`,
    label: `Phone`,
    width: 390,
    height: 844,
    platform: `ios`,
    mobile: true,
    model: `iPhone`,
  },
  {
    id: `tablet-landscape`,
    label: `Tablet`,
    width: 1180,
    height: 820,
    platform: `ios`,
    mobile: true,
    model: `iPad`,
  },
];
function Cn(arg1) {
  return Sn.find((item) => item.id === arg1) ?? Sn[0];
}

function z(arg1) {
  return arg1.width !== void 0 && arg1.height !== void 0;
}

var wn = 0.5;
var Tn = 0.1;
var En = 0.25;
var Dn = 1.5;
function On(arg1) {
  return z(Cn(arg1)) ? Tn : En;
}

function kn(arg1, arg2) {
  return Math.min(Dn, Math.max(On(arg1), arg2));
}

var An = new Set([`avif`, `bmp`, `gif`, `ico`, `jpg`, `png`, `svg`, `webp`]);
var jn = new Set([`otf`, `ttf`, `woff`, `woff2`]);
function Mn(arg1, arg2, arg3) {
  let value = arg3 ?? ``;
  if (!value && !arg1.startsWith(`data:`))
    try {
      value = decodeURIComponent(new URL(arg1).pathname.split(`/`).pop() ?? ``);
    } catch {}
  value = value
    .replace(/\.[a-z0-9]+$/i, ``)
    .replace(/[/\\:*?"<>|]/g, ``)
    .trim()
    .slice(0, 80);
  return `${value || `browser-import`}.${arg2}`;
}

var Nn = `web application/vnd.pen.dev.browser-import+json`;
var Pn = (arg1) => typeof arg1 == `object` && !!arg1 && !Array.isArray(arg1);
var Fn = (arg1) => typeof arg1 == `number` && Number.isFinite(arg1);
var In = (arg1) => arg1 === void 0 || typeof arg1 == `string`;
var Ln = (arg1) => arg1 === void 0 || typeof arg1 == `boolean`;
function Rn(arg1) {
  return Pn(arg1) && Fn(arg1.x) && Fn(arg1.y) && Fn(arg1.w) && Fn(arg1.h);
}

function zn(arg1) {
  return Pn(arg1) && Object.values(arg1).every((item) => typeof item == `string`);
}

function Bn(arg1) {
  return arg1 === void 0 || (Pn(arg1) && Fn(arg1.w) && Fn(arg1.h));
}

function Vn(arg1) {
  return arg1 === void 0 || (Pn(arg1) && Fn(arg1.x) && Fn(arg1.y));
}

function Hn(arg1) {
  return (
    typeof arg1.tag == `string` &&
    Rn(arg1.rect) &&
    zn(arg1.style) &&
    Array.isArray(arg1.children) &&
    In(arg1.componentName) &&
    Bn(arg1.box) &&
    (arg1.styleScale === void 0 || Fn(arg1.styleScale)) &&
    (arg1.dataset === void 0 || zn(arg1.dataset)) &&
    In(arg1.htmlId) &&
    In(arg1.href) &&
    In(arg1.inputType) &&
    In(arg1.text) &&
    Ln(arg1.isTextLeaf) &&
    (arg1.textRect === void 0 || Rn(arg1.textRect)) &&
    In(arg1.imageSrc) &&
    In(arg1.svgSource) &&
    In(arg1.maskSrc) &&
    Ln(arg1.rasterize) &&
    In(arg1.embedSrc) &&
    (arg1.captureRect === void 0 || Rn(arg1.captureRect)) &&
    Vn(arg1.scroll) &&
    Ln(arg1.enabled)
  );
}

function Un(arg1) {
  if (!Pn(arg1)) return false;
  let items = [arg1];
  for (; items.length > 0; ) {
    let result = items.pop();
    if (!result || !Hn(result)) return false;
    for (let value of result.children) {
      if (!Pn(value)) return false;
      items.push(value);
    }
  }
  return true;
}

function Wn(arg1) {
  return (
    Pn(arg1) &&
    typeof arg1.family == `string` &&
    typeof arg1.src == `string` &&
    In(arg1.weight) &&
    In(arg1.style)
  );
}

function Gn(arg1) {
  return (
    Pn(arg1) &&
    typeof arg1.url == `string` &&
    Pn(arg1.viewport) &&
    Fn(arg1.viewport.w) &&
    Fn(arg1.viewport.h) &&
    (arg1.documentHeight === void 0 || (Fn(arg1.documentHeight) && arg1.documentHeight > 0)) &&
    Fn(arg1.dpr) &&
    Un(arg1.root) &&
    In(arg1.pageBackground) &&
    (arg1.fontFaces === void 0 || (Array.isArray(arg1.fontFaces) && arg1.fontFaces.every(Wn))) &&
    Ln(arg1.truncated)
  );
}

function Kn(arg1) {
  try {
    let value = new URL(arg1);
    return value.protocol === `http:` || value.protocol === `https:`;
  } catch {
    return false;
  }
}

function qn(arg1) {
  return (
    Pn(arg1) &&
    typeof arg1.url == `string` &&
    (Kn(arg1.url) || arg1.url.startsWith(`sprite:`)) &&
    typeof arg1.contentType == `string` &&
    typeof arg1.base64 == `string` &&
    In(arg1.name)
  );
}

function Jn(arg1) {
  let value;
  try {
    value = JSON.parse(arg1);
  } catch {
    throw Error(`The browser import payload is not valid JSON.`);
  }
  if (!Pn(value)) throw Error(`The browser import payload is malformed.`);
  if (value.version !== 1) throw Error(`This browser import uses an unsupported version.`);
  if (!Gn(value.snapshot)) throw Error(`The browser import snapshot is invalid.`);
  let result = Yn(value.fonts, Ve),
    result2 = Yn(value.images, Be);
  if (!result || !result2) throw Error(`The browser import assets are invalid.`);
  return {
    fonts: result,
    images: result2,
    snapshot: value.snapshot,
  };
}

function Yn(arg1, arg2) {
  if (!Array.isArray(arg1)) return;
  let items = [];
  for (let value of arg1) {
    if (!qn(value)) return;
    let result = arg2(value.contentType);
    if (!result) return;
    items.push({
      fileContents: De(value.base64).buffer,
      format: result,
      name: value.name,
      success: true,
      url: value.url,
    });
  }
  return items;
}

function Xn(arg1, arg2, arg3) {
  if (arg1.width <= 0 || arg1.height <= 0 || arg3.width <= 0 || arg3.height <= 0) return;
  let result = $n(arg2),
    result2 = tr(arg3, arg1, result.backgroundSize),
    result3 = nr(result2, arg1, result.backgroundPosition);
  if (
    (result3.x < -0.5 || result3.y < -0.5) &&
    result2.width <= arg1.width + 1 &&
    result2.height <= arg1.height + 1 &&
    (arg3.width > arg1.width + 1 || arg3.height > arg1.height + 1)
  ) {
    let value = arg3.width > 0 ? arg1.width / arg3.width : 1;
    result2 = {
      width: arg1.width,
      height: ar(arg3.height * value),
    };
    result3 = nr(result2, arg1, result.backgroundPosition);
  }
  if (
    result2.width <= arg1.width + 1 &&
    result2.height <= arg1.height + 1 &&
    result3.x >= -0.5 &&
    result3.y >= -0.5
  )
    return;
  let result4 = Zn(arg3, arg1, result2, result3);
  if (
    result4 &&
    !(
      result4.x <= 1 &&
      result4.y <= 1 &&
      result4.width >= arg3.width - 1 &&
      result4.height >= arg3.height - 1
    )
  )
    return result4;
}

function Zn(arg1, arg2, arg3, arg4) {
  if (arg3.width < 1 || arg3.height < 1) return;
  let value = arg1.width / arg3.width,
    value2 = arg1.height / arg3.height,
    value3 = -arg4.x * value,
    value4 = -arg4.y * value2,
    value5 = arg2.width * value,
    value6 = arg2.height * value2,
    result = Math.max(0, value3),
    result2 = Math.max(0, value4),
    result3 = Math.min(arg1.width, value3 + value5),
    result4 = Math.min(arg1.height, value4 + value6),
    value7 = result3 - result,
    value8 = result4 - result2;
  if (!(value7 < 1 || value8 < 1))
    return {
      x: ar(result),
      y: ar(result2),
      width: ar(value7),
      height: ar(value8),
    };
}

function Qn(arg1) {
  return $n(arg1);
}

function $n(arg1) {
  let result = er(arg1.backgroundImage ?? ``),
    number = 0;
  for (let number2 = 0; number2 < result.length; number2++)
    if (result[number2].includes(`url(`)) {
      number = number2;
      break;
    }
  let handleAction = (arg12, arg2) => {
    let result2 = er(arg12 ?? arg2);
    return result2.length > 0 ? result2[number % result2.length] : arg2;
  };
  return {
    backgroundSize: handleAction(arg1.backgroundSize, `auto`),
    backgroundPosition: handleAction(arg1.backgroundPosition, `0% 0%`),
    backgroundRepeat: handleAction(arg1.backgroundRepeat, `repeat`),
  };
}

function er(arg1) {
  let result = arg1.trim();
  if (!result) return [];
  let items = [],
    number = 0,
    number2 = 0;
  for (let number3 = 0; number3 < result.length; number3++) {
    let value = result[number3];
    value === `(`
      ? number++
      : value === `)`
        ? (number = Math.max(0, number - 1))
        : value === `,` &&
          number === 0 &&
          (items.push(result.slice(number2, number3).trim()), (number2 = number3 + 1));
  }
  items.push(result.slice(number2).trim());
  return items.filter((item) => item.length > 0);
}

function tr(arg1, arg2, arg3) {
  let result = (arg3 ?? `auto`).trim().toLowerCase();
  if (result === `cover`) {
    let result3 = Math.max(arg2.width / arg1.width, arg2.height / arg1.height);
    return {
      width: ar(arg1.width * result3),
      height: ar(arg1.height * result3),
    };
  }
  if (result === `contain`) {
    let result3 = Math.min(arg2.width / arg1.width, arg2.height / arg1.height);
    return {
      width: ar(arg1.width * result3),
      height: ar(arg1.height * result3),
    };
  }
  let result2 = rr(result),
    handleAction = (arg12, arg22, arg32) => {
      if (!arg12 || arg12 === `auto`) return arg32;
      let result3 = ir(arg12, arg22);
      return result3 === void 0 ? arg32 : ar(result3);
    };
  if (result2.length === 1) {
    if (result2[0] === `auto`)
      return {
        width: arg1.width,
        height: arg1.height,
      };
    let result3 = handleAction(result2[0], arg2.width, arg1.width),
      value3 = arg1.width > 0 ? result3 / arg1.width : 1;
    return {
      width: result3,
      height: ar(arg1.height * value3),
    };
  }
  let value = !result2[0] || result2[0] === `auto`,
    value2 = !result2[1] || result2[1] === `auto`;
  if (value && value2)
    return {
      width: arg1.width,
      height: arg1.height,
    };
  if (!value && value2) {
    let result3 = handleAction(result2[0], arg2.width, arg1.width),
      value3 = arg1.width > 0 ? result3 / arg1.width : 1;
    return {
      width: result3,
      height: ar(arg1.height * value3),
    };
  }
  if (value && !value2) {
    let result3 = handleAction(result2[1], arg2.height, arg1.height),
      value3 = arg1.height > 0 ? result3 / arg1.height : 1;
    return {
      width: ar(arg1.width * value3),
      height: result3,
    };
  }
  return {
    width: handleAction(result2[0], arg2.width, arg1.width),
    height: handleAction(result2[1], arg2.height, arg1.height),
  };
}

function nr(arg1, arg2, arg3) {
  let result = rr((arg3 ?? `0% 0%`).trim().toLowerCase()),
    handleAction = (arg12, arg22, arg32) => ar(ir(arg12, arg22 - arg32) ?? 0);
  return result.length === 1
    ? {
        x: handleAction(result[0], arg2.width, arg1.width),
        y: ar((arg2.height - arg1.height) / 2),
      }
    : {
        x: handleAction(result[0], arg2.width, arg1.width),
        y: handleAction(result[1], arg2.height, arg1.height),
      };
}

function rr(arg1) {
  let items = [],
    number = 0,
    text = ``;
  for (let value of arg1.trim())
    (value === `(` && number++,
      value === `)` && number--,
      number === 0 && /\s/.test(value) ? (text && items.push(text), (text = ``)) : (text += value));
  text && items.push(text);
  return items;
}

function ir(arg1, arg2) {
  let result = arg1.match(/^calc\((.*)\)$/),
    value = result ? result[1] : arg1;
  if (/[*/(]/.test(value)) return;
  let number = 0,
    value2 = false;
  for (let value3 of value.matchAll(/([+-])?\s*(\d*\.?\d+)(px|%)?/g)) {
    let value4 = Number.parseFloat(value3[2]) * (value3[1] === `-` ? -1 : 1);
    number += value3[3] === `%` ? (value4 / 100) * arg2 : value4;
    value2 = true;
  }
  return value2 && Number.isFinite(number) ? number : void 0;
}

function ar(arg1) {
  return Math.round(arg1 * 100) / 100;
}

var or = new Set([
  `invert`,
  `grayscale`,
  `brightness`,
  `contrast`,
  `saturate`,
  `sepia`,
  `hue-rotate`,
  `opacity`,
]);
function sr(arg1) {
  if (!arg1 || arg1 === `none`) return [];
  let items = [],
    number = 0;
  for (; number < arg1.length; ) {
    for (; number < arg1.length && /\s/.test(arg1[number]); ) number++;
    if (number >= arg1.length) break;
    let value = number;
    for (; number < arg1.length && /[a-zA-Z0-9_-]/.test(arg1[number]); ) number++;
    let result = arg1.slice(value, number);
    if (!result || arg1[number] !== `(`) {
      for (; number < arg1.length && !/\s/.test(arg1[number]); ) number++;
      continue;
    }
    let value2 = number + 1,
      number2 = 0;
    for (; number < arg1.length; number++)
      if (arg1[number] === `(`) number2++;
      else if (arg1[number] === `)` && --number2 === 0) {
        items.push({
          name: result,
          args: arg1.slice(value2, number),
          raw: arg1.slice(value, number + 1),
        });
        number++;
        break;
      }
  }
  return items;
}

function cr(arg1) {
  let result = sr(arg1)
    .filter((item) => or.has(item.name))
    .map((item) => item.raw);
  return result.length > 0 ? result.join(` `) : void 0;
}

function lr(arg1, arg2) {
  if (arg2.width < 1 || arg2.height < 1) return;
  let result = dr(arg1);
  if (result.length === 0) return;
  let value;
  for (let value3 of result) {
    let result2 = ur(value3, arg2);
    result2 <= 0 ||
      ((!value || result2 > value.area) &&
        (value = {
          tile: value3,
          area: result2,
        }));
  }
  if (!value) return;
  let value2 = arg2.width * arg2.height;
  if (!(value.area < value2 * 0.5 && value.area < value.tile.w * value.tile.h * 0.5))
    return mr(value.tile.markup);
}

function ur(arg1, arg2) {
  let result = Math.max(arg1.x, arg2.x),
    result2 = Math.max(arg1.y, arg2.y),
    result3 = Math.min(arg1.x + arg1.w, arg2.x + arg2.width),
    result4 = Math.min(arg1.y + arg1.h, arg2.y + arg2.height);
  return Math.max(0, result3 - result) * Math.max(0, result4 - result2);
}

function dr(arg1) {
  let result = arg1.match(/<svg\b[^>]*>/i);
  if (!result || result.index == null) return [];
  let value = result.index + result[0].length,
    result2 = arg1.lastIndexOf(`</svg>`);
  if (result2 <= value) return [];
  let result3 = arg1.slice(value, result2),
    items = [],
    number = 0;
  for (; number < result3.length; ) {
    let result4 = result3.slice(number).search(/<svg\b/i);
    if (result4 < 0) break;
    let value2 = number + result4,
      result5 = result3.indexOf(`>`, value2);
    if (result5 < 0) break;
    let result6 = result3.slice(value2, result5 + 1),
      result7 = fr(result3, result5 + 1);
    if (result7 < 0) break;
    let result8 = result3.slice(value2, result7),
      result9 = pr(result6),
      width = result9.width,
      height = result9.height;
    width != null &&
      height != null &&
      width > 0 &&
      height > 0 &&
      items.push({
        x: result9.x ?? 0,
        y: result9.y ?? 0,
        w: width,
        h: height,
        markup: result8,
      });
    number = result7;
  }
  return items;
}

function fr(arg1, arg2) {
  let number = 1,
    value = arg2;
  for (; value < arg1.length && number > 0; ) {
    let result = arg1.slice(value).search(/<svg\b/i),
      result2 = arg1.slice(value).search(/<\/svg>/i);
    if (result2 < 0) return -1;
    if (result >= 0 && result < result2) (number++, (value += result + 4));
    else if ((number--, (value += result2 + 6), number === 0)) return value;
  }
  return -1;
}

function pr(arg1) {
  let handleAction = (arg12) => {
    let result = arg1.match(RegExp(`\\b${arg12}\\s*=\\s*["']([^"']+)["']`, `i`));
    if (!result) return;
    let result2 = Number.parseFloat(result[1]);
    return Number.isFinite(result2) ? result2 : void 0;
  };
  return {
    x: handleAction(`x`),
    y: handleAction(`y`),
    width: handleAction(`width`),
    height: handleAction(`height`),
  };
}

function mr(arg1) {
  let result = arg1.trim();
  result = result.replace(/\s\bx\s*=\s*["'][^"']*["']/i, ``);
  result = result.replace(/\s\by\s*=\s*["'][^"']*["']/i, ``);
  result = result.replace(/\bxlink:href\s*=/gi, `href=`);
  result = result.replace(/\sxmlns:xlink\s*=\s*["'][^"']*["']/i, ``);
  /\sxmlns\s*=/i.test(result) ||
    (result = result.replace(/<svg\b/i, `<svg xmlns="http://www.w3.org/2000/svg"`));
  result.startsWith(`<?xml`) || (result = `<?xml version="1.0" encoding="UTF-8"?>${result}`);
  return result;
}

var hr = /(<image\b[^>]*?\s(?:xlink:)?href\s*=\s*)(["'])(.*?)\2/gi;
function gr(arg1, arg2) {
  return arg1.replace(hr, (arg12, arg22, arg3, arg4) => {
    let result = arg2(arg4.replace(/&amp;/g, `&`));
    return result === void 0 ? arg12 : `${arg22}${arg3}${result.replace(/&/g, `&amp;`)}${arg3}`;
  });
}

function _r(arg1) {
  let items = [];
  gr(arg1, (arg12) => {
    items.push(arg12);
  });
  return items;
}

var vr = `pencil:browser-`;
function yr(arg1) {
  return `${vr}${encodeURIComponent(arg1)}`;
}

function br(arg1) {
  return arg1.startsWith(vr) ? decodeURIComponent(arg1.slice(15)) : void 0;
}

var xr = `pencil:`;
var Sr = `untitled.pen`;
var Cr = (function (arg1) {
  arg1[(arg1.ComponentKit = 0)] = `ComponentKit`;
  arg1[(arg1.DesignSystem = 1)] = `DesignSystem`;
  return arg1;
})({});
var wr = [
  {
    fileName: `pencil-shadcn.pen`,
    title: `shadcn/ui`,
    category: 0,
    thumbnail: `design-kit-shadcn`,
  },
  {
    fileName: `pencil-heroui.pen`,
    title: `HeroUI`,
    category: 0,
    thumbnail: `design-kit-heroui`,
  },
  {
    fileName: `pencil-halo.pen`,
    title: `Halo`,
    category: 1,
    thumbnail: `design-kit-halo`,
  },
  {
    fileName: `pencil-lunaris.pen`,
    title: `Lunaris`,
    category: 1,
    thumbnail: `design-kit-lunaris`,
  },
  {
    fileName: `pencil-nitro.pen`,
    title: `Nitro`,
    category: 1,
    thumbnail: `design-kit-nitro`,
  },
];
function Tr(arg1) {
  return arg1.startsWith(xr);
}

function Er(arg1) {
  if (Tr(arg1)) return arg1.substring(7);
}

function Dr(arg1) {
  for (let value of wr) if (value.fileName === arg1) return value;
}

var Or = 864e5;
var kr = 3e5;
var Ar = 9e5;
var jr = `urn:ietf:wg:oauth:2.0:oob`;
var Mr = 1920;
var Nr = 1080;
var Pr = [`.md`, `.png`, `.jpg`, `.jpeg`, `.zip`];
var Fr = [`.png`, `.jpg`, `.jpeg`];
function Ir(arg1) {
  let result = arg1.trim().toLowerCase();
  return result ? (result.startsWith(`.`) ? result : `.${result}`) : ``;
}

function Lr(arg1) {
  return Pr.includes(Ir(arg1));
}

function Rr(arg1) {
  return Fr.includes(Ir(arg1));
}

function zr(arg1) {
  let result = Ir(arg1);
  return Lr(result) && result !== `.zip`;
}

var Br = 1200;
function Vr(arg1) {
  let text = `ftyp${arg1}`,
    value = new Uint8Array(12),
    value2 = new Uint8Array(12);
  for (let number = 0; number < text.length; number++)
    ((value[number + 4] = text.charCodeAt(number)), (value2[number + 4] = 255));
  return {
    magic: value,
    mask: value2,
  };
}

var Hr = [
  {
    magic: new Uint8Array([137, 80, 78, 71, 13, 10, 26, 10]),
    mime: `image/png`,
    ext: `png`,
  },
  {
    magic: new Uint8Array([71, 73, 70, 56, 55, 97]),
    mime: `image/gif`,
    ext: `gif`,
  },
  {
    magic: new Uint8Array([71, 73, 70, 56, 57, 97]),
    mime: `image/gif`,
    ext: `gif`,
  },
  {
    magic: new Uint8Array([255, 216, 255]),
    mime: `image/jpeg`,
    ext: `jpg`,
  },
  {
    magic: new Uint8Array([82, 73, 70, 70, 0, 0, 0, 0, 87, 69, 66, 80]),
    mask: new Uint8Array([255, 255, 255, 255, 0, 0, 0, 0, 255, 255, 255, 255]),
    mime: `image/webp`,
    ext: `webp`,
  },
  {
    ...Vr(`avif`),
    mime: `image/avif`,
    ext: `avif`,
  },
  {
    ...Vr(`avis`),
    mime: `image/avif`,
    ext: `avif`,
  },
  {
    ...Vr(`heic`),
    mime: `image/heic`,
    ext: `heic`,
  },
  {
    ...Vr(`heix`),
    mime: `image/heic`,
    ext: `heic`,
  },
  {
    ...Vr(`hevc`),
    mime: `image/heic`,
    ext: `heic`,
  },
  {
    ...Vr(`mif1`),
    mime: `image/heif`,
    ext: `heif`,
  },
  {
    ...Vr(`msf1`),
    mime: `image/heif`,
    ext: `heif`,
  },
  {
    magic: new Uint8Array([0, 0, 1, 0]),
    mime: `image/x-icon`,
    ext: `ico`,
  },
  {
    magic: new Uint8Array([37, 80, 68, 70, 45]),
    mime: `application/pdf`,
    ext: `pdf`,
  },
  {
    magic: new Uint8Array([66, 77]),
    mime: `image/bmp`,
    ext: `bmp`,
  },
];
function Ur(arg1, arg2, arg3) {
  if (arg1.length < arg2.length) return false;
  for (let number = 0; number < arg2.length; number++)
    if (!(arg3 && arg3[number] === 0) && arg2[number] !== arg1[number]) return false;
  return true;
}

function Wr(arg1) {
  for (let value of Hr) if (Ur(arg1, value.magic, value.mask)) return value;
}

function Gr(arg1) {
  let result = arg1.trim().toLowerCase();
  for (let value of Hr) if (value.mime === result) return value;
}

var Kr = 20971520;
var qr = 0x6400000;
var Jr = 5242880;
var Yr = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `AttachmentError`;
  }
};
async function Xr(arg1, arg2, arg3) {
  if (arg2.length > 20971520) return;
  let mime = Wr(arg2)?.mime;
  if (mime === `application/pdf`)
    return {
      type: `pdf`,
      name: arg1,
      data: Oe(arg2),
    };
  if (mime != null) return ti(mime) ? arg3(arg1, arg2, mime) : void 0;
  if (oi(arg2))
    return {
      type: `text`,
      name: arg1,
      content: new TextDecoder().decode(arg2),
    };
}

function Zr(arg1) {
  return new Yr(
    `${arg1} can't be attached here. Only images, PDFs, and text files up to ${si(Kr)} MB can.`,
  );
}

function Qr(arg1) {
  return new Yr(`${arg1} is larger than ${si(qr)} MB. Attach it from a file on disk instead.`);
}

function $r(arg1) {
  return new Yr(`${arg1} couldn't be read as an image.`);
}

function ei(arg1, arg2) {
  if (ai(arg2) > 5242880) throw new Yr(`${arg1} is still larger than ${si(Jr)} MB after resizing.`);
}

function ti(arg1) {
  switch (arg1) {
    case `image/png`:
    case `image/jpeg`:
    case `image/gif`:
    case `image/webp`:
      return true;
    default:
      return false;
  }
}

function ni(arg1, arg2, arg3) {
  return arg1 <= 1920 && arg2 <= 1080 && ai(arg3) <= 5242880;
}

function ri(arg1, arg2) {
  let result = Math.min(1, Mr / arg1, Nr / arg2);
  return {
    width: Math.max(1, Math.round(arg1 * result)),
    height: Math.max(1, Math.round(arg2 * result)),
  };
}

function ii(arg1) {
  switch (arg1) {
    case `image/png`:
    case `image/jpeg`:
    case `image/webp`:
      return arg1;
    case `image/gif`:
      return `image/png`;
    default:
      throw Error(`Unknown image type ${arg1}`);
  }
}

function ai(arg1) {
  return Math.ceil(arg1 / 3) * 4;
}

function oi(arg1) {
  if (arg1.length === 0) return true;
  let number = 0;
  for (let number2 = 0; number2 < arg1.length; number2++) {
    let value = arg1[number2];
    if (value === 0) return false;
    (value < 9 || (value > 13 && value < 32)) && number++;
  }
  try {
    new TextDecoder(`utf-8`, {
      fatal: true,
    }).decode(arg1);
  } catch {
    return false;
  }
  return number / arg1.length <= 0.3;
}

function si(arg1) {
  return Math.round(arg1 / 1048576);
}

var ci = (function (arg1) {
  arg1[(arg1.TooLarge = 0)] = `TooLarge`;
  arg1[(arg1.Unreadable = 1)] = `Unreadable`;
  return arg1;
})({});
function li() {
  return {
    inputTokens: 0,
    outputTokens: 0,
    cacheReadInputTokens: 0,
    cacheCreationInputTokens: 0,
    modelRequests: 0,
    totalCostUsd: 0,
    injectedContext: 0,
  };
}

function ui(arg1, arg2) {
  arg1.inputTokens += arg2.inputTokens;
  arg1.outputTokens += arg2.outputTokens;
  arg1.cacheReadInputTokens += arg2.cacheReadInputTokens;
  arg1.cacheCreationInputTokens += arg2.cacheCreationInputTokens;
  arg1.modelRequests += arg2.numTurns;
  arg1.totalCostUsd += arg2.totalCostUsd;
  arg1.injectedContext += arg2.injectedPromptTokensEstimate ?? 0;
  arg2.skillDocsTokensEstimate !== void 0 && (arg1.skillDocs = arg2.skillDocsTokensEstimate);
  arg2.contextTokens !== void 0 &&
    ((arg1.contextTokens = arg2.contextTokens), (arg1.contextWindow = arg2.contextWindow));
}

function di(arg1) {
  return arg1.trim().slice(0, 100);
}

var fi = (function (arg1) {
  arg1[(arg1.ToolOutputImage = 0)] = `ToolOutputImage`;
  arg1[(arg1.File = 1)] = `File`;
  return arg1;
})({});
var pi = 400;
var mi = 2e3;
function hi(arg1) {
  switch (arg1.type) {
    case `text`:
      return sn(arg1.content.length);
    case `image`:
      return pi;
    case `pdf`:
      return mi;
    case `path`:
      return sn(arg1.path.length);
    case `omitted`:
      return arg1.estimatedTokens;
    default:
      throw Error(`Unknown attachment ${arg1}`);
  }
}

function gi(arg1) {
  switch (arg1.type) {
    case `image`:
      return arg1.source.media_type;
    case `text`:
      return `text/plain`;
    case `pdf`:
      return `application/pdf`;
    case `path`:
      return arg1.mime;
    default:
      throw Error(`Unknown attachment ${arg1}`);
  }
}

function _i(arg1, arg2) {
  switch (arg1.type) {
    case `text`:
    case `image`:
    case `pdf`:
    case `path`:
      return {
        type: `omitted`,
        name: arg1.name,
        originalType: arg1.type,
        hidden: arg1.hidden,
        estimatedTokens: hi(arg1),
        storedFile: {
          request: arg2,
          mime: gi(arg1),
        },
      };
    case `omitted`:
      return arg1;
    default:
      throw Error(`Unknown attachment ${arg1}`);
  }
}

function vi(arg1, arg2) {
  let value;
  switch (arg2) {
    case 0:
      value = `This message is too large to show.`;
      break;
    case 1:
      value = `This message couldn't be read.`;
      break;
    default:
      throw Error(`Unknown unavailable reason ${arg2}`);
  }
  return {
    id: `unavailable-${arg1}`,
    role: `system`,
    text: value,
    createdAt: 0,
    unavailable: arg2,
  };
}

function yi(arg1) {
  let items = [];
  xi(arg1, items, 0);
  return items;
}

var bi = 4;
function xi(arg1, arg2, arg3) {
  if (arg3 > bi || typeof arg1 != `object` || !arg1) return;
  if (Array.isArray(arg1)) {
    for (let value2 of arg1) xi(value2, arg2, arg3 + 1);
    return;
  }
  let value = arg1;
  if (value.type === `image`) {
    if (value.source != null && typeof value.source.data == `string`) {
      arg2.push(value.source);
      return;
    }
    if (typeof value.data == `string`) {
      arg2.push(value);
      return;
    }
  }
  for (let value2 in value) xi(value[value2], arg2, arg3 + 1);
}

var Si = (function (arg1) {
  arg1[(arg1.File = 0)] = `File`;
  arg1[(arg1.RecoveredBackup = 1)] = `RecoveredBackup`;
  return arg1;
})({});
var Ci = (function (arg1) {
  arg1[(arg1.Saved = 0)] = `Saved`;
  arg1[(arg1.NothingToSave = 1)] = `NothingToSave`;
  arg1[(arg1.Cancelled = 2)] = `Cancelled`;
  arg1[(arg1.DiskFull = 3)] = `DiskFull`;
  arg1[(arg1.NotPermitted = 4)] = `NotPermitted`;
  arg1[(arg1.ReadOnlyDisk = 5)] = `ReadOnlyDisk`;
  arg1[(arg1.FolderMissing = 6)] = `FolderMissing`;
  arg1[(arg1.FileInUse = 7)] = `FileInUse`;
  arg1[(arg1.DocumentUnreadable = 8)] = `DocumentUnreadable`;
  arg1[(arg1.WriteFailed = 9)] = `WriteFailed`;
  return arg1;
})({});
var wi = (function (arg1) {
  arg1[(arg1.File = 0)] = `File`;
  arg1[(arg1.Managed = 1)] = `Managed`;
  arg1[(arg1.Bundled = 2)] = `Bundled`;
  return arg1;
})({});
var Ti = (function (arg1) {
  arg1[(arg1.New = 0)] = `New`;
  arg1[(arg1.Existing = 1)] = `Existing`;
  return arg1;
})({});
var Ei = (function (arg1) {
  arg1[(arg1.Local = 0)] = `Local`;
  arg1[(arg1.Cloud = 1)] = `Cloud`;
  return arg1;
})({});
var Di = (function (arg1) {
  arg1[(arg1.Clear = 0)] = `Clear`;
  arg1[(arg1.Recent = 1)] = `Recent`;
  arg1[(arg1.Choose = 2)] = `Choose`;
  return arg1;
})({});
var Oi = (function (arg1) {
  arg1[(arg1.Branch = 0)] = `Branch`;
  arg1[(arg1.RemoteBranch = 1)] = `RemoteBranch`;
  arg1[(arg1.Tag = 2)] = `Tag`;
  return arg1;
})({});
var ki = (function (arg1) {
  arg1[(arg1.Text = 0)] = `Text`;
  arg1[(arg1.URL = 1)] = `URL`;
  return arg1;
})({});
var Ai = [`hidden`, `small`, `medium`, `large`];
var ji = (function (arg1) {
  arg1[(arg1.Confirming = 0)] = `Confirming`;
  arg1[(arg1.Running = 1)] = `Running`;
  arg1[(arg1.Done = 2)] = `Done`;
  arg1[(arg1.Failed = 3)] = `Failed`;
  arg1[(arg1.Dismissed = 4)] = `Dismissed`;
  return arg1;
})({});
function Mi(arg1) {
  return arg1 === 0 || arg1 === 1;
}

function Ni(arg1, arg2) {
  let result = arg1.toLowerCase();
  return (
    arg2 !== 2 && result.startsWith(`file:`) && result.endsWith(`.pen`) && !result.endsWith(`.lib.pen`)
  );
}

var Pi = (function (arg1) {
  arg1[(arg1.Save = 0)] = `Save`;
  arg1[(arg1.Read = 1)] = `Read`;
  arg1[(arg1.Prepare = 2)] = `Prepare`;
  arg1[(arg1.TooManyFiles = 3)] = `TooManyFiles`;
  arg1[(arg1.Upload = 4)] = `Upload`;
  return arg1;
})({});
var Fi = class value {
  scheme;
  authority;
  path;
  query;
  fragment;
  static uriRegex = /^([^:/?#]+:)?(\/\/[^/?#]*)?([^?#]*)(\?[^#]*)?(#.*)?$/;
  constructor(arg1, arg2, arg3, arg4, arg5) {
    this.scheme = arg1;
    this.authority = arg2;
    this.path = arg3;
    this.query = arg4;
    this.fragment = arg5;
  }
  static from(arg1) {
    let result = arg1.match(value.uriRegex);
    return result ? new value(result[1], result[2], result[3], result[4], result[5]) : void 0;
  }
  get isRelative() {
    return this.scheme === void 0;
  }
  get isAbsolute() {
    return !this.isRelative;
  }
  get decodedPath() {
    return decodeURIComponent(this.path);
  }
  withBase(arg1) {
    if (arg1.isRelative) throw Error(`Base URI must be absolute!`);
    let value2, value3, value4, value5;
    this.scheme === void 0
      ? (this.authority === void 0
          ? (this.path === ``
              ? ((value4 = arg1.path), (value5 = this.query === void 0 ? arg1.query : this.query))
              : (this.path.startsWith(`/`)
                  ? (value4 = Ri(this.path))
                  : ((value4 = Li(this, arg1)), (value4 = Ri(value4))),
                (value5 = this.query)),
            (value3 = arg1.authority))
          : ((value3 = this.authority), (value4 = Ri(this.path)), (value5 = this.query)),
        (value2 = arg1.scheme))
      : ((value2 = this.scheme),
        (value3 = this.authority),
        (value4 = Ri(this.path)),
        (value5 = this.query));
    return new value(value2, value3, value4, value5, this.fragment);
  }
  relativeTo(arg1) {
    if (this.isRelative || arg1.isRelative) throw Error(`Both URIs must be absolute!`);
    if (this.scheme !== arg1.scheme || this.authority !== arg1.authority) return this;
    if (this.path === arg1.path)
      return this.query === arg1.query
        ? new value(void 0, void 0, ``, void 0, this.fragment)
        : this.query === void 0
          ? this.path === `` || !Ii(this.path)
            ? new value(void 0, this.authority, this.path, this.query, this.fragment)
            : new value(void 0, void 0, this.path, this.query, this.fragment)
          : new value(void 0, void 0, ``, this.query, this.fragment);
    if (this.path === ``) return new value(void 0, this.authority, this.path, this.query, this.fragment);
    {
      let result = this.path.split(`/`),
        result2 = arg1.path.split(`/`),
        items = [],
        number = 0;
      for (
        ;
        number < result.length - 1 && number < result2.length - 1 && result[number] === result2[number];

      )
        number++;
      for (let value2 = number; value2 < result2.length - 1; value2++) items.push(`..`);
      for (; number < result.length; ) (items.push(result[number]), number++);
      let result3 = items.join(`/`);
      (result3 !== `` && Ii(result3)) || (result3 = `./${result3}`);
      return new value(void 0, void 0, result3, this.query, this.fragment);
    }
  }
  toString() {
    return `${this.scheme ?? ``}${this.authority ?? ``}${this.path ?? ``}${this.query ?? ``}${this.fragment ?? ``}`;
  }
};
function Ii(arg1) {
  if (arg1.startsWith(`//`)) return false;
  let result = arg1.indexOf(`:`);
  if (result < 0) return true;
  let result2 = arg1.indexOf(`/`);
  return result2 < 0 ? false : result2 < result;
}

function Li(arg1, arg2) {
  if (arg2.authority !== void 0 && arg2.path === ``) return `/${arg1.path}`;
  {
    let result = arg2.path.lastIndexOf(`/`);
    return result < 0 ? arg1.path : arg2.path.substring(0, result + 1).concat(arg1.path);
  }
}

function Ri(arg1) {
  let text = ``;
  for (; arg1.length !== 0; )
    if (arg1.startsWith(`../`)) arg1 = arg1.substring(3);
    else if (arg1.startsWith(`./`)) arg1 = arg1.substring(2);
    else if (arg1.startsWith(`/./`) || arg1 === `/.`) arg1 = arg1.substring(2);
    else if (arg1.startsWith(`/../`) || arg1 === `/..`) {
      arg1 = arg1.substring(3);
      let result = text.lastIndexOf(`/`);
      text = result < 0 ? `` : text.substring(0, result);
    } else if (arg1 === `.` || arg1 === `..`) arg1 = ``;
    else {
      let result = arg1.indexOf(`/`, 1);
      result === -1
        ? ((text += arg1), (arg1 = ``))
        : ((text += arg1.substring(0, result)), (arg1 = arg1.substring(result)));
    }
  return text;
}

function zi(arg1) {
  let result = arg1.path.split(`/`);
  for (let value = result.length - 1; value >= 0; value--)
    if (result[value] !== ``) return decodeURIComponent(result[value]);
  return ``;
}

function Bi(arg1, arg2) {
  arg1.isAbsolute && arg2?.isAbsolute && (arg1 = arg1.relativeTo(arg2));
  return (arg1.scheme ?? arg2?.scheme) === `file:` ? arg1.decodedPath : arg1.toString();
}

function Vi(arg1, arg2) {
  let result = Fi.from(arg1);
  return result ? Bi(result, arg2) : arg1;
}

function Hi(arg1) {
  return Fi.from(
    (arg1.startsWith(`/`) ? `file://` : ``).concat(arg1.split(`/`).map(encodeURIComponent).join(`/`)),
  );
}

var Ui = `design.pen`;
var Wi = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
var Gi = /[\\\u0000-\u001f\u007f]/;
function Ki(arg1) {
  return arg1.length === 0 || arg1.length > 1024 || Gi.test(arg1)
    ? false
    : !arg1.split(`/`).some((item) => item === `` || item === `.` || item === `..`);
}

function qi(arg1) {
  return Wi.test(arg1);
}

function Ji(arg1) {
  let result = Fi.from(arg1.replace(/\/+$/, ``));
  if (result?.scheme && result.authority && result.path === ``)
    return `${result.scheme}${result.authority}`.toLowerCase();
}

function Yi(arg1) {
  try {
    return arg1.map((item) => decodeURIComponent(item));
  } catch {
    return;
  }
}

function Xi(arg1, arg2) {
  let result = Ji(arg2),
    result2 = Fi.from(arg1);
  if (
    !result ||
    !result2?.scheme ||
    !result2.authority ||
    result2.query !== void 0 ||
    result2.fragment !== void 0 ||
    `${result2.scheme}${result2.authority}`.toLowerCase() !== result
  )
    return;
  let result3 = result2.path.match(/^\/d\/([^/]+)\/([^/]+)$/);
  if (!result3 || !qi(result3[1])) return;
  let result4 = Yi([result3[2]]);
  if (result4 && result4[0].toLowerCase().endsWith(`.pen`))
    return {
      id: result3[1],
      fileName: result4[0],
    };
}

function Zi(arg1, arg2) {
  return `${arg1.replace(/\/+$/, ``)}/d/${arg2}`;
}

var Qi = [`debug`, `info`, `warn`, `error`];
var Logger = class value {
  static minLevelIndex = 0;
  static enabled = true;
  static output = ea;
  prefix;
  parent;
  enabled;
  static setLevel(arg1) {
    value.minLevelIndex = Qi.indexOf(arg1);
  }
  static setEnabled(arg1) {
    value.enabled = arg1;
  }
  static setOutput(arg1) {
    value.output = arg1;
  }
  constructor(arg1) {
    this.prefix = arg1;
  }
  setEnabled(arg1) {
    this.enabled = arg1;
  }
  debug(...value2) {
    this.shouldLog(0) && value.output(`debug`, this.prefix, value2);
  }
  info(...value2) {
    this.shouldLog(1) && value.output(`info`, this.prefix, value2);
  }
  warn(...value2) {
    this.shouldLog(2) && value.output(`warn`, this.prefix, value2);
  }
  error(...value2) {
    this.shouldLog(3) && value.output(`error`, this.prefix, value2);
  }
  extend(arg1) {
    let createObject2 = new value(`${this.prefix}:${arg1}`);
    createObject2.parent = this;
    return createObject2;
  }
  shouldLog(arg1) {
    return arg1 >= value.minLevelIndex && this.isEnabled();
  }
  isEnabled() {
    let value2 = this;
    for (; value2; ) {
      if (value2.enabled !== void 0) return value2.enabled;
      value2 = value2.parent;
    }
    return value.enabled;
  }
};
function ea(arg1, arg2, arg3) {
  switch (arg1) {
    case `debug`:
      console.log(`[DEBUG] [${arg2}]`, ...arg3);
      break;
    case `info`:
      console.info(`[INFO] [${arg2}]`, ...arg3);
      break;
    case `warn`:
      console.warn(`[WARN] [${arg2}]`, ...arg3);
      break;
    case `error`:
      console.error(`[ERROR] [${arg2}]`, ...arg3);
  }
}

export {
  $e,
  $r,
  $t,
  Ai,
  An,
  Ar,
  Be,
  Bi,
  Br,
  Bt,
  Ci,
  Cn,
  Cr,
  De,
  Di,
  Dn,
  Dr,
  Ee,
  Ei,
  En,
  Er,
  Fi,
  Ge,
  Gr,
  Gt,
  Hi,
  Ht,
  Ie,
  It,
  Je,
  Jn,
  Jt,
  Ki,
  Kt,
  Le,
  Logger,
  Lt,
  Mi,
  Mn,
  Mt,
  Ni,
  Nn,
  Oe,
  Oi,
  On,
  Or,
  Ot,
  Pi,
  Pt,
  Qe,
  Qn,
  Qr,
  Qt,
  Re,
  Rr,
  Si,
  Sn,
  Sr,
  Ti,
  Tn,
  Tr,
  Ui,
  Ve,
  Vi,
  Vt,
  Wr,
  Wt,
  Xe,
  Xi,
  Xn,
  Xr,
  Xt,
  Yr,
  Yt,
  Ze,
  Zi,
  Zr,
  Zt,
  _i,
  _n,
  _r,
  an,
  br,
  ci,
  cr,
  di,
  ei,
  en,
  fi,
  gn,
  gr,
  hi,
  hn,
  ii,
  ir,
  ji,
  jn,
  jr,
  ke,
  ki,
  kn,
  kr,
  kt,
  li,
  lr,
  mn,
  ni,
  nn,
  on,
  pn,
  qt,
  ri,
  rr,
  sn,
  sr,
  ti,
  ui,
  vi,
  vn,
  wi,
  wn,
  yi,
  yn,
  yr,
  z,
  ze,
  zi,
  zr,
};
