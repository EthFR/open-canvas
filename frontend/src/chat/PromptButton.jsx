import {
  IpcSingleton,
  M_n,
  Qgn,
  React,
  Ygn,
  classNames,
  j_n,
  jsxRuntime,
  platform,
  useIntl,
} from "../runtime.js";

function PromptButton({
  className,
  buttonClassName,
  messages,
  truncate = true,
  endIcon,
  limit,
  formatPrompt,
  onSelectPrompt,
}) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    memo = React.useMemo(
      () => messages ?? (limit === void 0 ? Ygn : Qgn(Ygn, limit)),
      [messages, limit],
    ),
    handleAction = (arg1) => {
      let value = formatPrompt?.(arg1) ?? arg1;
      platform.canSendToExternalIDEChat
        ? iPC.notify(`submit-prompt`, {
            prompt: value,
            model: void 0,
          })
        : onSelectPrompt(value);
    };
  return (
    <div className={className} data-pencil-allow-chat-clipboard>
      {memo.map((item) => {
        let result = intl.formatMessage(item);
        return (
          <button
            type="button"
            onClick={() => {
              window.getSelection()?.toString() || handleAction(result);
            }}
            className={classNames(
              `select-text text-xs text-foreground px-2.5 py-1.5 rounded-md border transition-colors cursor-pointer hover:bg-black/[0.04] dark:hover:bg-zinc-700 bg-island dark:bg-zinc-800 border-zinc-200 dark:border-zinc-700`,
              truncate && !endIcon && `truncate`,
              buttonClassName,
            )}
            key={item.id}
          >
            {endIcon ? (
              <jsxRuntime.Fragment>
                <span className={classNames(`min-w-0 flex-1`, truncate && `truncate`)}>{result}</span>
                {endIcon}
              </jsxRuntime.Fragment>
            ) : (
              result
            )}
          </button>
        );
      })}
    </div>
  );
}

function sR(arg1) {
  this.content = arg1;
}

((sR.prototype = {
  constructor: sR,
  find: function (arg1) {
    for (var number = 0; number < this.content.length; number += 2)
      if (this.content[number] === arg1) return number;
    return -1;
  },
  get: function (arg1) {
    var result = this.find(arg1);
    return result == -1 ? void 0 : this.content[result + 1];
  },
  update: function (arg1, arg2, arg3) {
    var value = arg3 && arg3 != arg1 ? this.remove(arg3) : this,
      result = value.find(arg1),
      result2 = value.content.slice();
    result == -1
      ? result2.push(arg3 || arg1, arg2)
      : ((result2[result + 1] = arg2), arg3 && (result2[result] = arg3));
    return new sR(result2);
  },
  remove: function (arg1) {
    var result = this.find(arg1);
    if (result == -1) return this;
    var result2 = this.content.slice();
    result2.splice(result, 2);
    return new sR(result2);
  },
  addToStart: function (arg1, arg2) {
    return new sR([arg1, arg2].concat(this.remove(arg1).content));
  },
  addToEnd: function (arg1, arg2) {
    var result = this.remove(arg1).content.slice();
    result.push(arg1, arg2);
    return new sR(result);
  },
  addBefore: function (arg1, arg2, arg3) {
    var result = this.remove(arg2),
      result2 = result.content.slice(),
      result3 = result.find(arg1);
    result2.splice(result3 == -1 ? result2.length : result3, 0, arg2, arg3);
    return new sR(result2);
  },
  forEach: function (arg1) {
    for (var number = 0; number < this.content.length; number += 2)
      arg1(this.content[number], this.content[number + 1]);
  },
  prepend: function (arg1) {
    arg1 = sR.from(arg1);
    return arg1.size ? new sR(arg1.content.concat(this.subtract(arg1).content)) : this;
  },
  append: function (arg1) {
    arg1 = sR.from(arg1);
    return arg1.size ? new sR(this.subtract(arg1).content.concat(arg1.content)) : this;
  },
  subtract: function (arg1) {
    var value = this;
    arg1 = sR.from(arg1);
    for (var number = 0; number < arg1.content.length; number += 2)
      value = value.remove(arg1.content[number]);
    return value;
  },
  toObject: function () {
    var options = {};
    this.forEach(function (item, index) {
      options[item] = index;
    });
    return options;
  },
  get size() {
    return this.content.length >> 1;
  },
}),
  (sR.from = function (arg1) {
    if (arg1 instanceof sR) return arg1;
    var items = [];
    if (arg1) for (var value in arg1) items.push(value, arg1[value]);
    return new sR(items);
  }));
function e_n(arg1, arg2, arg3) {
  for (let number = 0; ; number++) {
    if (number == arg1.childCount || number == arg2.childCount)
      return arg1.childCount == arg2.childCount ? null : arg3;
    let result = arg1.child(number),
      result2 = arg2.child(number);
    if (result == result2) arg3 += result.nodeSize;
    else {
      if (!result.sameMarkup(result2)) return arg3;
      if (result.isText && result.text != result2.text) {
        let text = result.text,
          text2 = result2.text,
          number2 = 0;
        for (; text[number2] == text2[number2]; number2++) arg3++;
        number2 &&
          number2 < text.length &&
          number2 < text2.length &&
          r_n(text.charCodeAt(number2 - 1)) &&
          n_n(text.charCodeAt(number2)) &&
          arg3--;
        return arg3;
      }
      if (result.content.size || result2.content.size) {
        let result3 = e_n(result.content, result2.content, arg3 + 1);
        if (result3 != null) return result3;
      }
      arg3 += result.nodeSize;
    }
  }
}

function t_n(arg1, arg2, arg3, arg4) {
  for (let childCount = arg1.childCount, childCount2 = arg2.childCount; ; ) {
    if (childCount == 0 || childCount2 == 0)
      return childCount == childCount2
        ? null
        : {
            a: arg3,
            b: arg4,
          };
    let result = arg1.child(--childCount),
      result2 = arg2.child(--childCount2),
      nodeSize = result.nodeSize;
    if (result == result2) ((arg3 -= nodeSize), (arg4 -= nodeSize));
    else {
      if (!result.sameMarkup(result2))
        return {
          a: arg3,
          b: arg4,
        };
      if (result.isText && result.text != result2.text) {
        let text = result.text,
          text2 = result2.text,
          value = text.length,
          value2 = text2.length;
        for (; value > 0 && value2 > 0 && text[value - 1] == text2[value2 - 1]; )
          (value--, value2--, arg3--, arg4--);
        value &&
          value2 &&
          value < text.length &&
          r_n(text.charCodeAt(value - 1)) &&
          n_n(text.charCodeAt(value)) &&
          (arg3++, arg4++);
        return {
          a: arg3,
          b: arg4,
        };
      }
      if (result.content.size || result2.content.size) {
        let result3 = t_n(result.content, result2.content, arg3 - 1, arg4 - 1);
        if (result3) return result3;
      }
      arg3 -= nodeSize;
      arg4 -= nodeSize;
    }
  }
}

function n_n(arg1) {
  return arg1 >= 56320 && arg1 < 57344;
}

function r_n(arg1) {
  return arg1 >= 55296 && arg1 < 56320;
}

var cR = class value {
  constructor(arg1, arg2) {
    if (((this.content = arg1), (this.size = arg2 || 0), arg2 == null))
      for (let number = 0; number < arg1.length; number++) this.size += arg1[number].nodeSize;
  }
  nodesBetween(arg1, arg2, arg3, value2 = 0, arg5) {
    for (let number = 0, number2 = 0; number2 < arg2; number++) {
      let value3 = this.content[number],
        value4 = number2 + value3.nodeSize;
      if (
        value4 > arg1 &&
        arg3(value3, value2 + number2, arg5 || null, number) !== false &&
        value3.content.size
      ) {
        let value5 = number2 + 1;
        value3.nodesBetween(
          Math.max(0, arg1 - value5),
          Math.min(value3.content.size, arg2 - value5),
          arg3,
          value2 + value5,
        );
      }
      number2 = value4;
    }
  }
  descendants(arg1) {
    this.nodesBetween(0, this.size, arg1);
  }
  textBetween(arg1, arg2, arg3, arg4) {
    let text = ``,
      value2 = true;
    this.nodesBetween(
      arg1,
      arg2,
      (arg12, arg22) => {
        let value3 = arg12.isText
          ? arg12.text.slice(Math.max(arg1, arg22) - arg22, arg2 - arg22)
          : arg12.isLeaf
            ? arg4
              ? typeof arg4 == `function`
                ? arg4(arg12)
                : arg4
              : arg12.type.spec.leafText
                ? arg12.type.spec.leafText(arg12)
                : ``
            : ``;
        arg12.isBlock &&
          ((arg12.isLeaf && value3) || arg12.isTextblock) &&
          arg3 &&
          (value2 ? (value2 = false) : (text += arg3));
        text += value3;
      },
      0,
    );
    return text;
  }
  append(arg1) {
    if (!arg1.size) return this;
    if (!this.size) return arg1;
    let lastChild = this.lastChild,
      firstChild = arg1.firstChild,
      result = this.content.slice(),
      number = 0;
    for (
      lastChild.isText &&
      lastChild.sameMarkup(firstChild) &&
      ((result[result.length - 1] = lastChild.withText(lastChild.text + firstChild.text)), (number = 1));
      number < arg1.content.length;
      number++
    )
      result.push(arg1.content[number]);
    return new value(result, this.size + arg1.size);
  }
  cut(arg1, value2 = this.size) {
    if (arg1 == 0 && value2 == this.size) return this;
    let items = [],
      number = 0;
    if (value2 > arg1)
      for (let number2 = 0, number3 = 0; number3 < value2; number2++) {
        let value3 = this.content[number2],
          value4 = number3 + value3.nodeSize;
        value4 > arg1 &&
          ((number3 < arg1 || value4 > value2) &&
            (value3 = value3.isText
              ? value3.cut(Math.max(0, arg1 - number3), Math.min(value3.text.length, value2 - number3))
              : value3.cut(
                  Math.max(0, arg1 - number3 - 1),
                  Math.min(value3.content.size, value2 - number3 - 1),
                )),
          items.push(value3),
          (number += value3.nodeSize));
        number3 = value4;
      }
    return new value(items, number);
  }
  cutByIndex(arg1, arg2) {
    return arg1 == arg2
      ? value.empty
      : arg1 == 0 && arg2 == this.content.length
        ? this
        : new value(this.content.slice(arg1, arg2));
  }
  replaceChild(arg1, arg2) {
    let value2 = this.content[arg1];
    if (value2 == arg2) return this;
    let result = this.content.slice(),
      value3 = this.size + arg2.nodeSize - value2.nodeSize;
    result[arg1] = arg2;
    return new value(result, value3);
  }
  addToStart(arg1) {
    return new value([arg1].concat(this.content), this.size + arg1.nodeSize);
  }
  addToEnd(arg1) {
    return new value(this.content.concat(arg1), this.size + arg1.nodeSize);
  }
  eq(arg1) {
    if (this.content.length != arg1.content.length) return false;
    for (let number = 0; number < this.content.length; number++)
      if (!this.content[number].eq(arg1.content[number])) return false;
    return true;
  }
  get firstChild() {
    return this.content.length ? this.content[0] : null;
  }
  get lastChild() {
    return this.content.length ? this.content[this.content.length - 1] : null;
  }
  get childCount() {
    return this.content.length;
  }
  child(arg1) {
    let value2 = this.content[arg1];
    if (!value2) throw RangeError(`Index ` + arg1 + ` out of range for ` + this);
    return value2;
  }
  maybeChild(arg1) {
    return this.content[arg1] || null;
  }
  forEach(arg1) {
    for (let number = 0, number2 = 0; number < this.content.length; number++) {
      let value2 = this.content[number];
      arg1(value2, number2, number);
      number2 += value2.nodeSize;
    }
  }
  findDiffStart(arg1, value2 = 0) {
    return e_n(this, arg1, value2);
  }
  findDiffEnd(arg1, value2 = this.size, value3 = arg1.size) {
    return t_n(this, arg1, value2, value3);
  }
  findIndex(arg1) {
    if (arg1 == 0) return lR(0, arg1);
    if (arg1 == this.size) return lR(this.content.length, arg1);
    if (arg1 > this.size || arg1 < 0) throw RangeError(`Position ${arg1} outside of fragment (${this})`);
    for (let number = 0, number2 = 0; ; number++) {
      let result = this.child(number),
        value2 = number2 + result.nodeSize;
      if (value2 >= arg1) return value2 == arg1 ? lR(number + 1, value2) : lR(number, number2);
      number2 = value2;
    }
  }
  toString() {
    return `<` + this.toStringInner() + `>`;
  }
  toStringInner() {
    return this.content.join(`, `);
  }
  toJSON() {
    return this.content.length ? this.content.map((item) => item.toJSON()) : null;
  }
  static fromJSON(arg1, arg2) {
    if (!arg2) return value.empty;
    if (!Array.isArray(arg2)) throw RangeError(`Invalid input for Fragment.fromJSON`);
    return value.fromArray(arg2.map(arg1.nodeFromJSON));
  }
  static fromArray(arg1) {
    if (!arg1.length) return value.empty;
    let value2,
      number = 0;
    for (let number2 = 0; number2 < arg1.length; number2++) {
      let value3 = arg1[number2];
      number += value3.nodeSize;
      number2 && value3.isText && arg1[number2 - 1].sameMarkup(value3)
        ? ((value2 ||= arg1.slice(0, number2)),
          (value2[value2.length - 1] = value3.withText(value2[value2.length - 1].text + value3.text)))
        : value2 && value2.push(value3);
    }
    return new value(value2 || arg1, number);
  }
  static from(arg1) {
    if (!arg1) return value.empty;
    if (arg1 instanceof value) return arg1;
    if (Array.isArray(arg1)) return this.fromArray(arg1);
    if (arg1.attrs) return new value([arg1], arg1.nodeSize);
    throw RangeError(
      `Can not convert ` +
        arg1 +
        ` to a Fragment` +
        (arg1.nodesBetween ? ` (looks like multiple versions of prosemirror-model were loaded)` : ``),
    );
  }
};
cR.empty = new cR([], 0);
var i_n = {
  index: 0,
  offset: 0,
};
function lR(arg1, arg2) {
  i_n.index = arg1;
  i_n.offset = arg2;
  return i_n;
}

function uR(arg1, arg2) {
  if (arg1 === arg2) return true;
  if (!(arg1 && typeof arg1 == `object`) || !(arg2 && typeof arg2 == `object`)) return false;
  let result = Array.isArray(arg1);
  if (Array.isArray(arg2) != result) return false;
  if (result) {
    if (arg1.length != arg2.length) return false;
    for (let number = 0; number < arg1.length; number++)
      if (!uR(arg1[number], arg2[number])) return false;
  } else {
    for (let value in arg1) if (!(value in arg2) || !uR(arg1[value], arg2[value])) return false;
    for (let value in arg2) if (!(value in arg1)) return false;
  }
  return true;
}

var dR = class value {
  constructor(arg1, arg2) {
    this.type = arg1;
    this.attrs = arg2;
  }
  addToSet(arg1) {
    let value2,
      value3 = false;
    for (let number = 0; number < arg1.length; number++) {
      let value4 = arg1[number];
      if (this.eq(value4)) return arg1;
      if (this.type.excludes(value4.type)) value2 ||= arg1.slice(0, number);
      else if (value4.type.excludes(this.type)) return arg1;
      else
        (!value3 &&
          value4.type.rank > this.type.rank &&
          ((value2 ||= arg1.slice(0, number)), value2.push(this), (value3 = true)),
          value2 && value2.push(value4));
    }
    value2 ||= arg1.slice();
    value3 || value2.push(this);
    return value2;
  }
  removeFromSet(arg1) {
    for (let number = 0; number < arg1.length; number++)
      if (this.eq(arg1[number])) return arg1.slice(0, number).concat(arg1.slice(number + 1));
    return arg1;
  }
  isInSet(arg1) {
    for (let number = 0; number < arg1.length; number++) if (this.eq(arg1[number])) return true;
    return false;
  }
  eq(arg1) {
    return this == arg1 || (this.type == arg1.type && uR(this.attrs, arg1.attrs));
  }
  toJSON() {
    let options = {
      type: this.type.name,
    };
    for (let value2 in this.attrs) {
      options.attrs = this.attrs;
      break;
    }
    return options;
  }
  static fromJSON(arg1, arg2) {
    if (!arg2) throw RangeError(`Invalid input for Mark.fromJSON`);
    let value2 = arg1.marks[arg2.type];
    if (!value2) throw RangeError(`There is no mark type ${arg2.type} in this schema`);
    let result = value2.create(arg2.attrs);
    value2.checkAttrs(result.attrs);
    return result;
  }
  static sameSet(arg1, arg2) {
    if (arg1 == arg2) return true;
    if (arg1.length != arg2.length) return false;
    for (let number = 0; number < arg1.length; number++)
      if (!arg1[number].eq(arg2[number])) return false;
    return true;
  }
  static setFrom(arg1) {
    if (!arg1 || (Array.isArray(arg1) && arg1.length == 0)) return value.none;
    if (arg1 instanceof value) return [arg1];
    let result = arg1.slice();
    result.sort((left, right) => left.type.rank - right.type.rank);
    return result;
  }
};
dR.none = [];
var fR = class extends Error {};
var pR = class value {
  constructor(arg1, arg2, arg3) {
    this.content = arg1;
    this.openStart = arg2;
    this.openEnd = arg3;
  }
  get size() {
    return this.content.size - this.openStart - this.openEnd;
  }
  insertAt(arg1, arg2) {
    let result = o_n(this.content, arg1 + this.openStart, arg2, this.openStart + 1, this.openEnd + 1);
    return result && new value(result, this.openStart, this.openEnd);
  }
  removeBetween(arg1, arg2) {
    return new value(
      a_n(this.content, arg1 + this.openStart, arg2 + this.openStart),
      this.openStart,
      this.openEnd,
    );
  }
  eq(arg1) {
    return (
      this.content.eq(arg1.content) && this.openStart == arg1.openStart && this.openEnd == arg1.openEnd
    );
  }
  toString() {
    return this.content + `(` + this.openStart + `,` + this.openEnd + `)`;
  }
  toJSON() {
    if (!this.content.size) return null;
    let options = {
      content: this.content.toJSON(),
    };
    this.openStart > 0 && (options.openStart = this.openStart);
    this.openEnd > 0 && (options.openEnd = this.openEnd);
    return options;
  }
  static fromJSON(arg1, arg2) {
    if (!arg2) return value.empty;
    let value2 = arg2.openStart || 0,
      value3 = arg2.openEnd || 0;
    if (typeof value2 != `number` || typeof value3 != `number`)
      throw RangeError(`Invalid input for Slice.fromJSON`);
    return new value(cR.fromJSON(arg1, arg2.content), value2, value3);
  }
  static maxOpen(arg1, value2 = true) {
    let number = 0,
      number2 = 0;
    for (
      let firstChild = arg1.firstChild;
      firstChild && !firstChild.isLeaf && (value2 || !firstChild.type.spec.isolating);
      firstChild = firstChild.firstChild
    )
      number++;
    for (
      let lastChild = arg1.lastChild;
      lastChild && !lastChild.isLeaf && (value2 || !lastChild.type.spec.isolating);
      lastChild = lastChild.lastChild
    )
      number2++;
    return new value(arg1, number, number2);
  }
};
pR.empty = new pR(cR.empty, 0, 0);
function a_n(arg1, arg2, arg3) {
  let { index, offset } = arg1.findIndex(arg2),
    result = arg1.maybeChild(index),
    { index: index2, offset: offset2 } = arg1.findIndex(arg3);
  if (offset == arg2 || result.isText) {
    if (offset2 != arg3 && !arg1.child(index2).isText) throw RangeError(`Removing non-flat range`);
    return arg1.cut(0, arg2).append(arg1.cut(arg3));
  }
  if (index != index2) throw RangeError(`Removing non-flat range`);
  return arg1.replaceChild(
    index,
    result.copy(a_n(result.content, arg2 - offset - 1, arg3 - offset - 1)),
  );
}

function o_n(arg1, arg2, arg3, arg4, arg5, arg6) {
  let { index, offset } = arg1.findIndex(arg2),
    result = arg1.maybeChild(index);
  if (offset == arg2 || result.isText)
    return arg6 && arg4 <= 0 && arg5 <= 0 && !arg6.canReplace(index, index, arg3)
      ? null
      : arg1.cut(0, arg2).append(arg3).append(arg1.cut(arg2));
  let result2 = o_n(
    result.content,
    arg2 - offset - 1,
    arg3,
    index == 0 ? arg4 - 1 : 0,
    index == arg1.childCount - 1 ? arg5 - 1 : 0,
    result,
  );
  return result2 && arg1.replaceChild(index, result.copy(result2));
}

function s_n(arg1, arg2, arg3) {
  if (arg3.openStart > arg1.depth) throw new fR(`Inserted content deeper than insertion position`);
  if (arg1.depth - arg3.openStart != arg2.depth - arg3.openEnd) throw new fR(`Inconsistent open depths`);
  return c_n(arg1, arg2, arg3, 0);
}

function c_n(arg1, arg2, arg3, arg4) {
  let result = arg1.index(arg4),
    result2 = arg1.node(arg4);
  if (result == arg2.index(arg4) && arg4 < arg1.depth - arg3.openStart) {
    let result3 = c_n(arg1, arg2, arg3, arg4 + 1);
    return result2.copy(result2.content.replaceChild(result, result3));
  }
  if (!arg3.content.size) return gR(result2, _R(arg1, arg2, arg4));
  if (!arg3.openStart && !arg3.openEnd && arg1.depth == arg4 && arg2.depth == arg4) {
    let parent = arg1.parent,
      content = parent.content;
    return gR(
      parent,
      content.cut(0, arg1.parentOffset).append(arg3.content).append(content.cut(arg2.parentOffset)),
    );
  }
  {
    let { start, end } = f_n(arg3, arg1);
    return gR(result2, d_n(arg1, start, end, arg2, arg4));
  }
}

function l_n(arg1, arg2) {
  if (!arg2.type.compatibleContent(arg1.type))
    throw new fR(`Cannot join ` + arg2.type.name + ` onto ` + arg1.type.name);
}

function u_n(arg1, arg2, arg3) {
  let result = arg1.node(arg3);
  l_n(result, arg2.node(arg3));
  return result;
}

function mR(arg1, arg2) {
  let value = arg2.length - 1;
  value >= 0 && arg1.isText && arg1.sameMarkup(arg2[value])
    ? (arg2[value] = arg1.withText(arg2[value].text + arg1.text))
    : arg2.push(arg1);
}

function hR(arg1, arg2, arg3, arg4) {
  let result = (arg2 || arg1).node(arg3),
    number = 0,
    value = arg2 ? arg2.index(arg3) : result.childCount;
  arg1 &&
    ((number = arg1.index(arg3)),
    arg1.depth > arg3 ? number++ : arg1.textOffset && (mR(arg1.nodeAfter, arg4), number++));
  for (let value2 = number; value2 < value; value2++) mR(result.child(value2), arg4);
  arg2 && arg2.depth == arg3 && arg2.textOffset && mR(arg2.nodeBefore, arg4);
}

function gR(arg1, arg2) {
  if (!arg1.type.validContent(arg2)) throw new fR(`Invalid content for node ` + arg1.type.name);
  return arg1.copy(arg2);
}

function d_n(arg1, arg2, arg3, arg4, arg5) {
  let value = arg1.depth > arg5 && u_n(arg1, arg2, arg5 + 1),
    value2 = arg4.depth > arg5 && u_n(arg3, arg4, arg5 + 1),
    items = [];
  hR(null, arg1, arg5, items);
  value && value2 && arg2.index(arg5) == arg3.index(arg5)
    ? (l_n(value, value2), mR(gR(value, d_n(arg1, arg2, arg3, arg4, arg5 + 1)), items))
    : (value && mR(gR(value, _R(arg1, arg2, arg5 + 1)), items),
      hR(arg2, arg3, arg5, items),
      value2 && mR(gR(value2, _R(arg3, arg4, arg5 + 1)), items));
  hR(arg4, null, arg5, items);
  return new cR(items);
}

function _R(arg1, arg2, arg3) {
  let items = [];
  hR(null, arg1, arg3, items);
  arg1.depth > arg3 && mR(gR(u_n(arg1, arg2, arg3 + 1), _R(arg1, arg2, arg3 + 1)), items);
  hR(arg2, null, arg3, items);
  return new cR(items);
}

function f_n(arg1, arg2) {
  let value = arg2.depth - arg1.openStart,
    result = arg2.node(value).copy(arg1.content);
  for (let value2 = value - 1; value2 >= 0; value2--) result = arg2.node(value2).copy(cR.from(result));
  return {
    start: result.resolveNoCache(arg1.openStart + value),
    end: result.resolveNoCache(result.content.size - arg1.openEnd - value),
  };
}

var p_n = class value {
  constructor(arg1, arg2, arg3) {
    this.pos = arg1;
    this.path = arg2;
    this.parentOffset = arg3;
    this.depth = arg2.length / 3 - 1;
  }
  resolveDepth(arg1) {
    return arg1 == null ? this.depth : arg1 < 0 ? this.depth + arg1 : arg1;
  }
  get parent() {
    return this.node(this.depth);
  }
  get doc() {
    return this.node(0);
  }
  node(arg1) {
    return this.path[this.resolveDepth(arg1) * 3];
  }
  index(arg1) {
    return this.path[this.resolveDepth(arg1) * 3 + 1];
  }
  indexAfter(arg1) {
    arg1 = this.resolveDepth(arg1);
    return this.index(arg1) + (arg1 == this.depth && !this.textOffset ? 0 : 1);
  }
  start(arg1) {
    arg1 = this.resolveDepth(arg1);
    return arg1 == 0 ? 0 : this.path[arg1 * 3 - 1] + 1;
  }
  end(arg1) {
    arg1 = this.resolveDepth(arg1);
    return this.start(arg1) + this.node(arg1).content.size;
  }
  before(arg1) {
    if (((arg1 = this.resolveDepth(arg1)), !arg1))
      throw RangeError(`There is no position before the top-level node`);
    return arg1 == this.depth + 1 ? this.pos : this.path[arg1 * 3 - 1];
  }
  after(arg1) {
    if (((arg1 = this.resolveDepth(arg1)), !arg1))
      throw RangeError(`There is no position after the top-level node`);
    return arg1 == this.depth + 1 ? this.pos : this.path[arg1 * 3 - 1] + this.path[arg1 * 3].nodeSize;
  }
  get textOffset() {
    return this.pos - this.path[this.path.length - 1];
  }
  get nodeAfter() {
    let parent = this.parent,
      result = this.index(this.depth);
    if (result == parent.childCount) return null;
    let value2 = this.pos - this.path[this.path.length - 1],
      result2 = parent.child(result);
    return value2 ? parent.child(result).cut(value2) : result2;
  }
  get nodeBefore() {
    let result = this.index(this.depth),
      value2 = this.pos - this.path[this.path.length - 1];
    return value2
      ? this.parent.child(result).cut(0, value2)
      : result == 0
        ? null
        : this.parent.child(result - 1);
  }
  posAtIndex(arg1, arg2) {
    arg2 = this.resolveDepth(arg2);
    let value2 = this.path[arg2 * 3],
      value3 = arg2 == 0 ? 0 : this.path[arg2 * 3 - 1] + 1;
    for (let number = 0; number < arg1; number++) value3 += value2.child(number).nodeSize;
    return value3;
  }
  marks() {
    let parent = this.parent,
      result = this.index();
    if (parent.content.size == 0) return dR.none;
    if (this.textOffset) return parent.child(result).marks;
    let result2 = parent.maybeChild(result - 1),
      result3 = parent.maybeChild(result);
    if (!result2) {
      let value2 = result2;
      result2 = result3;
      result3 = value2;
    }
    let marks = result2.marks;
    for (var number = 0; number < marks.length; number++)
      marks[number].type.spec.inclusive !== false ||
        (result3 && marks[number].isInSet(result3.marks)) ||
        (marks = marks[number--].removeFromSet(marks));
    return marks;
  }
  marksAcross(arg1) {
    let result = this.parent.maybeChild(this.index());
    if (!result || !result.isInline) return null;
    let marks = result.marks,
      result2 = arg1.parent.maybeChild(arg1.index());
    for (var number = 0; number < marks.length; number++)
      marks[number].type.spec.inclusive !== false ||
        (result2 && marks[number].isInSet(result2.marks)) ||
        (marks = marks[number--].removeFromSet(marks));
    return marks;
  }
  sharedDepth(arg1) {
    for (let depth = this.depth; depth > 0; depth--)
      if (this.start(depth) <= arg1 && this.end(depth) >= arg1) return depth;
    return 0;
  }
  blockRange(value2 = this, arg2) {
    if (value2.pos < this.pos) return value2.blockRange(this);
    for (
      let value3 = this.depth - (this.parent.inlineContent || this.pos == value2.pos ? 1 : 0);
      value3 >= 0;
      value3--
    )
      if (value2.pos <= this.end(value3) && (!arg2 || arg2(this.node(value3))))
        return new vR(this, value2, value3);
    return null;
  }
  sameParent(arg1) {
    return this.pos - this.parentOffset == arg1.pos - arg1.parentOffset;
  }
  max(arg1) {
    return arg1.pos > this.pos ? arg1 : this;
  }
  min(arg1) {
    return arg1.pos < this.pos ? arg1 : this;
  }
  toString() {
    let text = ``;
    for (let number = 1; number <= this.depth; number++)
      text += (text ? `/` : ``) + this.node(number).type.name + `_` + this.index(number - 1);
    return text + `:` + this.parentOffset;
  }
  static resolve(arg1, arg2) {
    if (!(arg2 >= 0 && arg2 <= arg1.content.size))
      throw RangeError(`Position ` + arg2 + ` out of range`);
    let items = [],
      number = 0,
      value2 = arg2;
    for (let value3 = arg1; ; ) {
      let { index, offset } = value3.content.findIndex(value2),
        value4 = value2 - offset;
      if (
        (items.push(value3, index, number + offset),
        !value4 || ((value3 = value3.child(index)), value3.isText))
      )
        break;
      value2 = value4 - 1;
      number += offset + 1;
    }
    return new value(arg2, items, value2);
  }
  static resolveCached(arg1, arg2) {
    let result = g_n.get(arg1);
    if (result)
      for (let number = 0; number < result.elts.length; number++) {
        let value3 = result.elts[number];
        if (value3.pos == arg2) return value3;
      }
    else g_n.set(arg1, (result = new m_n()));
    let value2 = (result.elts[result.i] = value.resolve(arg1, arg2));
    result.i = (result.i + 1) % h_n;
    return value2;
  }
};
var m_n = class {
  constructor() {
    this.elts = [];
    this.i = 0;
  }
};
var h_n = 12;
var g_n = new WeakMap();
var vR = class {
  constructor(arg1, arg2, arg3) {
    this.$from = arg1;
    this.$to = arg2;
    this.depth = arg3;
  }
  get start() {
    return this.$from.before(this.depth + 1);
  }
  get end() {
    return this.$to.after(this.depth + 1);
  }
  get parent() {
    return this.$from.node(this.depth);
  }
  get startIndex() {
    return this.$from.index(this.depth);
  }
  get endIndex() {
    return this.$to.indexAfter(this.depth);
  }
};
var __n = Object.create(null);
var yR = class value {
  constructor(arg1, arg2, arg3, value2 = dR.none) {
    this.type = arg1;
    this.attrs = arg2;
    this.marks = value2;
    this.content = arg3 || cR.empty;
  }
  get children() {
    return this.content.content;
  }
  get nodeSize() {
    return this.isLeaf ? 1 : 2 + this.content.size;
  }
  get childCount() {
    return this.content.childCount;
  }
  child(arg1) {
    return this.content.child(arg1);
  }
  maybeChild(arg1) {
    return this.content.maybeChild(arg1);
  }
  forEach(arg1) {
    this.content.forEach(arg1);
  }
  nodesBetween(arg1, arg2, arg3, value2 = 0) {
    this.content.nodesBetween(arg1, arg2, arg3, value2, this);
  }
  descendants(arg1) {
    this.nodesBetween(0, this.content.size, arg1);
  }
  get textContent() {
    return this.isLeaf && this.type.spec.leafText
      ? this.type.spec.leafText(this)
      : this.textBetween(0, this.content.size, ``);
  }
  textBetween(arg1, arg2, arg3, arg4) {
    return this.content.textBetween(arg1, arg2, arg3, arg4);
  }
  get firstChild() {
    return this.content.firstChild;
  }
  get lastChild() {
    return this.content.lastChild;
  }
  eq(arg1) {
    return this == arg1 || (this.sameMarkup(arg1) && this.content.eq(arg1.content));
  }
  sameMarkup(arg1) {
    return this.hasMarkup(arg1.type, arg1.attrs, arg1.marks);
  }
  hasMarkup(arg1, arg2, arg3) {
    return (
      this.type == arg1 &&
      uR(this.attrs, arg2 || arg1.defaultAttrs || __n) &&
      dR.sameSet(this.marks, arg3 || dR.none)
    );
  }
  copy(value2 = null) {
    return value2 == this.content ? this : new value(this.type, this.attrs, value2, this.marks);
  }
  mark(arg1) {
    return arg1 == this.marks ? this : new value(this.type, this.attrs, this.content, arg1);
  }
  cut(arg1, value2 = this.content.size) {
    return arg1 == 0 && value2 == this.content.size ? this : this.copy(this.content.cut(arg1, value2));
  }
  slice(arg1, value2 = this.content.size, value3 = false) {
    if (arg1 == value2) return pR.empty;
    let result = this.resolve(arg1),
      result2 = this.resolve(value2),
      value4 = value3 ? 0 : result.sharedDepth(value2),
      result3 = result.start(value4);
    return new pR(
      result.node(value4).content.cut(result.pos - result3, result2.pos - result3),
      result.depth - value4,
      result2.depth - value4,
    );
  }
  replace(arg1, arg2, arg3) {
    return s_n(this.resolve(arg1), this.resolve(arg2), arg3);
  }
  nodeAt(arg1) {
    for (let value2 = this; ; ) {
      let { index, offset } = value2.content.findIndex(arg1);
      if (((value2 = value2.maybeChild(index)), !value2)) return null;
      if (offset == arg1 || value2.isText) return value2;
      arg1 -= offset + 1;
    }
  }
  childAfter(arg1) {
    let { index, offset } = this.content.findIndex(arg1);
    return {
      node: this.content.maybeChild(index),
      index,
      offset,
    };
  }
  childBefore(arg1) {
    if (arg1 == 0)
      return {
        node: null,
        index: 0,
        offset: 0,
      };
    let { index, offset } = this.content.findIndex(arg1);
    if (offset < arg1)
      return {
        node: this.content.child(index),
        index,
        offset,
      };
    let result = this.content.child(index - 1);
    return {
      node: result,
      index: index - 1,
      offset: offset - result.nodeSize,
    };
  }
  resolve(arg1) {
    return p_n.resolveCached(this, arg1);
  }
  resolveNoCache(arg1) {
    return p_n.resolve(this, arg1);
  }
  rangeHasMark(arg1, arg2, arg3) {
    let value2 = false;
    arg2 > arg1 &&
      this.nodesBetween(arg1, arg2, (arg12) => (arg3.isInSet(arg12.marks) && (value2 = true), !value2));
    return value2;
  }
  get isBlock() {
    return this.type.isBlock;
  }
  get isTextblock() {
    return this.type.isTextblock;
  }
  get inlineContent() {
    return this.type.inlineContent;
  }
  get isInline() {
    return this.type.isInline;
  }
  get isText() {
    return this.type.isText;
  }
  get isLeaf() {
    return this.type.isLeaf;
  }
  get isAtom() {
    return this.type.isAtom;
  }
  toString() {
    if (this.type.spec.toDebugString) return this.type.spec.toDebugString(this);
    let name = this.type.name;
    this.content.size && (name += `(` + this.content.toStringInner() + `)`);
    return y_n(this.marks, name);
  }
  contentMatchAt(arg1) {
    let result = this.type.contentMatch.matchFragment(this.content, 0, arg1);
    if (!result) throw Error(`Called contentMatchAt on a node with invalid content`);
    return result;
  }
  canReplace(arg1, arg2, value2 = cR.empty, value3 = 0, value4 = value2.childCount) {
    let result = this.contentMatchAt(arg1).matchFragment(value2, value3, value4),
      value5 = result && result.matchFragment(this.content, arg2);
    if (!value5 || !value5.validEnd) return false;
    for (let value6 = value3; value6 < value4; value6++)
      if (!this.type.allowsMarks(value2.child(value6).marks)) return false;
    return true;
  }
  canReplaceWith(arg1, arg2, arg3, arg4) {
    if (arg4 && !this.type.allowsMarks(arg4)) return false;
    let result = this.contentMatchAt(arg1).matchType(arg3),
      value2 = result && result.matchFragment(this.content, arg2);
    return value2 ? value2.validEnd : false;
  }
  canAppend(arg1) {
    return arg1.content.size
      ? this.canReplace(this.childCount, this.childCount, arg1.content)
      : this.type.compatibleContent(arg1.type);
  }
  check() {
    this.type.checkContent(this.content);
    this.type.checkAttrs(this.attrs);
    let none = dR.none;
    for (let number = 0; number < this.marks.length; number++) {
      let value2 = this.marks[number];
      value2.type.checkAttrs(value2.attrs);
      none = value2.addToSet(none);
    }
    if (!dR.sameSet(none, this.marks))
      throw RangeError(
        `Invalid collection of marks for node ${this.type.name}: ${this.marks.map((item) => item.type.name)}`,
      );
    this.content.forEach((item) => item.check());
  }
  toJSON() {
    let options = {
      type: this.type.name,
    };
    for (let value2 in this.attrs) {
      options.attrs = this.attrs;
      break;
    }
    this.content.size && (options.content = this.content.toJSON());
    this.marks.length && (options.marks = this.marks.map((item) => item.toJSON()));
    return options;
  }
  static fromJSON(arg1, arg2) {
    if (!arg2) throw RangeError(`Invalid input for Node.fromJSON`);
    let value2;
    if (arg2.marks) {
      if (!Array.isArray(arg2.marks)) throw RangeError(`Invalid mark data for Node.fromJSON`);
      value2 = arg2.marks.map(arg1.markFromJSON);
    }
    if (arg2.type == `text`) {
      if (typeof arg2.text != `string`) throw RangeError(`Invalid text node in JSON`);
      return arg1.text(arg2.text, value2);
    }
    let result = cR.fromJSON(arg1, arg2.content),
      result2 = arg1.nodeType(arg2.type).create(arg2.attrs, result, value2);
    result2.type.checkAttrs(result2.attrs);
    return result2;
  }
};
yR.prototype.text = void 0;
var v_n = class value extends yR {
  constructor(arg1, arg2, arg3, arg4) {
    if ((super(arg1, arg2, null, arg4), !arg3)) throw RangeError(`Empty text nodes are not allowed`);
    this.text = arg3;
  }
  toString() {
    return this.type.spec.toDebugString
      ? this.type.spec.toDebugString(this)
      : y_n(this.marks, JSON.stringify(this.text));
  }
  get textContent() {
    return this.text;
  }
  textBetween(arg1, arg2) {
    return this.text.slice(arg1, arg2);
  }
  get nodeSize() {
    return this.text.length;
  }
  mark(arg1) {
    return arg1 == this.marks ? this : new value(this.type, this.attrs, this.text, arg1);
  }
  withText(arg1) {
    return arg1 == this.text ? this : new value(this.type, this.attrs, arg1, this.marks);
  }
  cut(value2 = 0, value3 = this.text.length) {
    return value2 == 0 && value3 == this.text.length
      ? this
      : this.withText(this.text.slice(value2, value3));
  }
  eq(arg1) {
    return this.sameMarkup(arg1) && this.text == arg1.text;
  }
  toJSON() {
    let result = super.toJSON();
    result.text = this.text;
    return result;
  }
};
function y_n(arg1, arg2) {
  for (let value = arg1.length - 1; value >= 0; value--) arg2 = arg1[value].type.name + `(` + arg2 + `)`;
  return arg2;
}

var bR = class value {
  constructor(arg1) {
    this.validEnd = arg1;
    this.next = [];
    this.wrapCache = [];
  }
  static parse(arg1, arg2) {
    let value2 = new b_n(arg1, arg2);
    if (value2.next == null) return value.empty;
    let result = x_n(value2);
    value2.next && value2.err(`Unexpected trailing text`);
    let result2 = j_n(O_n(result));
    M_n(result2, value2);
    return result2;
  }
  matchType(arg1) {
    for (let number = 0; number < this.next.length; number++)
      if (this.next[number].type == arg1) return this.next[number].next;
    return null;
  }
  matchFragment(arg1, value2 = 0, value3 = arg1.childCount) {
    let value4 = this;
    for (let value5 = value2; value4 && value5 < value3; value5++)
      value4 = value4.matchType(arg1.child(value5).type);
    return value4;
  }
  get inlineContent() {
    return this.next.length != 0 && this.next[0].type.isInline;
  }
  get defaultType() {
    for (let number = 0; number < this.next.length; number++) {
      let { type } = this.next[number];
      if (!(type.isText || type.hasRequiredAttrs())) return type;
    }
    return null;
  }
  compatible(arg1) {
    for (let number = 0; number < this.next.length; number++)
      for (let number2 = 0; number2 < arg1.next.length; number2++)
        if (this.next[number].type == arg1.next[number2].type) return true;
    return false;
  }
  fillBefore(arg1, value2 = false, value3 = 0) {
    let items = [this];
    function handleAction(arg12, arg2) {
      let result = arg12.matchFragment(arg1, value3);
      if (result && (!value2 || result.validEnd))
        return cR.from(arg2.map((item) => item.createAndFill()));
      for (let number = 0; number < arg12.next.length; number++) {
        let { type, next } = arg12.next[number];
        if (!(type.isText || type.hasRequiredAttrs()) && items.indexOf(next) == -1) {
          items.push(next);
          let value4 = handleAction(next, arg2.concat(type));
          if (value4) return value4;
        }
      }
      return null;
    }
    return handleAction(this, []);
  }
  findWrapping(arg1) {
    for (let number = 0; number < this.wrapCache.length; number += 2)
      if (this.wrapCache[number] == arg1) return this.wrapCache[number + 1];
    let result = this.computeWrapping(arg1);
    this.wrapCache.push(arg1, result);
    return result;
  }
  computeWrapping(arg1) {
    let result = Object.create(null),
      items = [
        {
          match: this,
          type: null,
          via: null,
        },
      ];
    for (; items.length; ) {
      let result2 = items.shift(),
        match = result2.match;
      if (match.matchType(arg1)) {
        let items2 = [];
        for (let value2 = result2; value2.type; value2 = value2.via) items2.push(value2.type);
        return items2.reverse();
      }
      for (let number = 0; number < match.next.length; number++) {
        let { type, next } = match.next[number];
        type.isLeaf ||
          type.hasRequiredAttrs() ||
          type.name in result ||
          (result2.type && !next.validEnd) ||
          (items.push({
            match: type.contentMatch,
            type,
            via: result2,
          }),
          (result[type.name] = true));
      }
    }
    return null;
  }
  get edgeCount() {
    return this.next.length;
  }
  edge(arg1) {
    if (arg1 >= this.next.length) throw RangeError(`There's no ${arg1}th edge in this content match`);
    return this.next[arg1];
  }
  toString() {
    let items = [];
    function handleAction(arg1) {
      items.push(arg1);
      for (let number = 0; number < arg1.next.length; number++)
        items.indexOf(arg1.next[number].next) == -1 && handleAction(arg1.next[number].next);
    }
    handleAction(this);
    return items.map((item, index) => {
      let value2 = index + (item.validEnd ? `*` : ` `) + ` `;
      for (let number = 0; number < item.next.length; number++)
        value2 +=
          (number ? `, ` : ``) +
          item.next[number].type.name +
          `->` +
          items.indexOf(item.next[number].next);
      return value2;
    }).join(`
`);
  }
};
bR.empty = new bR(true);
var b_n = class {
  constructor(arg1, arg2) {
    this.string = arg1;
    this.nodeTypes = arg2;
    this.inline = null;
    this.pos = 0;
    this.tokens = arg1.split(/\s*(?=\b|\W|$)/);
    this.tokens[this.tokens.length - 1] == `` && this.tokens.pop();
    this.tokens[0] == `` && this.tokens.shift();
  }
  get next() {
    return this.tokens[this.pos];
  }
  eat(arg1) {
    return this.next == arg1 && (this.pos++ || true);
  }
  err(arg1) {
    throw SyntaxError(arg1 + ` (in content expression '` + this.string + `')`);
  }
};
function x_n(arg1) {
  let items = [];
  do items.push(S_n(arg1));
  while (arg1.eat(`|`));
  return items.length == 1
    ? items[0]
    : {
        type: `choice`,
        exprs: items,
      };
}

function S_n(arg1) {
  let items = [];
  do items.push(C_n(arg1));
  while (arg1.next && arg1.next != `)` && arg1.next != `|`);
  return items.length == 1
    ? items[0]
    : {
        type: `seq`,
        exprs: items,
      };
}

function C_n(arg1) {
  let result = D_n(arg1);
  for (;;)
    if (arg1.eat(`+`))
      result = {
        type: `plus`,
        expr: result,
      };
    else if (arg1.eat(`*`))
      result = {
        type: `star`,
        expr: result,
      };
    else if (arg1.eat(`?`))
      result = {
        type: `opt`,
        expr: result,
      };
    else if (arg1.eat(`{`)) result = T_n(arg1, result);
    else break;
  return result;
}

function w_n(arg1) {
  /\D/.test(arg1.next) && arg1.err(`Expected number, got '` + arg1.next + `'`);
  let result = Number(arg1.next);
  arg1.pos++;
  return result;
}

function T_n(arg1, arg2) {
  let result = w_n(arg1),
    value = result;
  arg1.eat(`,`) && (value = arg1.next == `}` ? -1 : w_n(arg1));
  arg1.eat(`}`) || arg1.err(`Unclosed braced range`);
  return {
    type: `range`,
    min: result,
    max: value,
    expr: arg2,
  };
}

function E_n(arg1, arg2) {
  let nodeTypes = arg1.nodeTypes,
    value = nodeTypes[arg2];
  if (value) return [value];
  let items = [];
  for (let value2 in nodeTypes) {
    let value3 = nodeTypes[value2];
    value3.isInGroup(arg2) && items.push(value3);
  }
  items.length == 0 && arg1.err(`No node type or group '` + arg2 + `' found`);
  return items;
}

function D_n(arg1) {
  if (arg1.eat(`(`)) {
    let result = x_n(arg1);
    arg1.eat(`)`) || arg1.err(`Missing closing paren`);
    return result;
  }
  if (/\W/.test(arg1.next)) arg1.err(`Unexpected token '` + arg1.next + `'`);
  else {
    let result = E_n(arg1, arg1.next).map(
      (item) => (
        arg1.inline == null
          ? (arg1.inline = item.isInline)
          : arg1.inline != item.isInline && arg1.err(`Mixing inline and block content`),
        {
          type: `name`,
          value: item,
        }
      ),
    );
    arg1.pos++;
    return result.length == 1
      ? result[0]
      : {
          type: `choice`,
          exprs: result,
        };
  }
}

function O_n(arg1) {
  let items = [[]];
  handleAction3(handleAction4(arg1, 0), handleAction());
  return items;
  function handleAction() {
    return items.push([]) - 1;
  }
  function handleAction2(arg12, arg2, arg3) {
    let options = {
      term: arg3,
      to: arg2,
    };
    items[arg12].push(options);
    return options;
  }
  function handleAction3(arg12, arg2) {
    arg12.forEach((item) => (item.to = arg2));
  }
  function handleAction4(arg12, arg2) {
    if (arg12.type == `choice`)
      return arg12.exprs.reduce((total, item) => total.concat(handleAction4(item, arg2)), []);
    if (arg12.type == `seq`)
      for (let number = 0; ; number++) {
        let result = handleAction4(arg12.exprs[number], arg2);
        if (number == arg12.exprs.length - 1) return result;
        handleAction3(result, (arg2 = handleAction()));
      }
    else if (arg12.type == `star`) {
      let descriptor = handleAction();
      handleAction2(arg2, descriptor);
      handleAction3(handleAction4(arg12.expr, descriptor), descriptor);
      return [handleAction2(descriptor)];
    } else if (arg12.type == `plus`) {
      let descriptor = handleAction();
      handleAction3(handleAction4(arg12.expr, arg2), descriptor);
      handleAction3(handleAction4(arg12.expr, descriptor), descriptor);
      return [handleAction2(descriptor)];
    } else if (arg12.type == `opt`) return [handleAction2(arg2)].concat(handleAction4(arg12.expr, arg2));
    else if (arg12.type == `range`) {
      let value = arg2;
      for (let number = 0; number < arg12.min; number++) {
        let descriptor = handleAction();
        handleAction3(handleAction4(arg12.expr, value), descriptor);
        value = descriptor;
      }
      if (arg12.max == -1) handleAction3(handleAction4(arg12.expr, value), value);
      else
        for (let min2 = arg12.min; min2 < arg12.max; min2++) {
          let descriptor = handleAction();
          handleAction2(value, descriptor);
          handleAction3(handleAction4(arg12.expr, value), descriptor);
          value = descriptor;
        }
      return [handleAction2(value)];
    } else if (arg12.type == `name`) return [handleAction2(arg2, void 0, arg12.value)];
    else throw Error(`Unknown expr type`);
  }
}

function k_n(arg1, arg2) {
  return arg2 - arg1;
}

export { PromptButton, bR, cR, dR, fR, k_n, pR, sR, vR, v_n, yR };
