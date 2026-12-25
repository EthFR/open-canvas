import {
  $I,
  AlignmentButton,
  BH,
  Button,
  CopyIcon,
  FormattedMessage,
  LH,
  Nw,
  PanelRightIcon,
  PlayIcon,
  PropertyInput,
  QS,
  Qj,
  Tooltip,
  XDn,
  classNames,
  eC,
  iEn,
  jsxRuntime,
  oEn,
  platform,
  rC,
  rEn,
  rJt,
  rw,
  sU,
  useIntl,
  useProperty,
  useSceneManager,
} from "../runtime.js";

function PropertiesHeader() {
  let intl = useIntl(),
    { isCollapsed, setIsCollapsed } = XDn();
  return (
    <AlignmentButton
      icon={isCollapsed ? rJt : PanelRightIcon}
      tooltip={
        isCollapsed
          ? intl.formatMessage({
              id: `properties.header.showPanel`,
              defaultMessage: `Show panel`,
            })
          : intl.formatMessage({
              id: `properties.header.hidePanel`,
              defaultMessage: `Hide panel`,
            })
      }
      onClick={() => setIsCollapsed?.(!isCollapsed)}
    />
  );
}

function CollapseButton() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    { isCollapsed } = XDn(),
    [value, value2] = useProperty(rEn),
    result = LH(iEn),
    result2 = LH(oEn),
    text = ``;
  value !== rw &&
    ((text = value), text === `` && result !== rw && (text = intl.formatMessage(Nw(result))));
  let result3 = sU(eC),
    result4 = sU(QS),
    value3 = result3 || result4,
    value4 = result2 === rw ? void 0 : result2;
  return (
    <div className="py-2 pl-3 pr-3.5 flex items-center gap-0 no-drag">
      <PropertyInput
        wrapperClassName={classNames(
          `flex-1 rounded-sm mr-2`,
          result4 && `bg-purple/[0.12] dark:bg-purple/[0.2]`,
          result3 && `outline-1 -outline-offset-1 outline-dashed outline-purple/60`,
        )}
        transparent
        draggable={false}
        icon={
          value4 == null
            ? void 0
            : jsxRuntime.jsx(value4, {
                className: classNames(`size-3.5`, value3 ? `text-purple` : `text-foreground`),
                onClick: () => {
                  navigator.clipboard.writeText(text);
                  Qj.info(
                    intl.formatMessage({
                      id: `properties.header.nameCopied`,
                      defaultMessage: `Name copied to clipboard`,
                    }),
                  );
                },
              })
        }
        value={text}
        onCommit={(event, arg2) => {
          value2(event, arg2);
        }}
        className={classNames(`border-0 shadow-none`, value3 && `text-purple`)}
        iconClassName={value3 ? `text-purple` : void 0}
      />
      {platform.isVSCode && !isCollapsed && (
        <Tooltip
          content={intl.formatMessage({
            id: `properties.header.present`,
            defaultMessage: `Present`,
          })}
          shortcut={$I(rC)}
        >
          <Button
            variant="ghost"
            size="icon"
            onClick={() => sceneManager.actions.run(rC)}
            aria-label={intl.formatMessage({
              id: `properties.header.present`,
              defaultMessage: `Present`,
            })}
            className="w-7 h-7 z-100 mr-1.5 no-drag"
            tabIndex={-1}
          >
            <PlayIcon className="w-3.5 h-3.5" />
          </Button>
        </Tooltip>
      )}
      <PropertiesHeader />
    </div>
  );
}

function SelectionHeader() {
  let result = BH();
  return result === 1 ? (
    <CollapseButton />
  ) : result > 1 ? (
    <div className="py-2 pl-3 pr-3.5 flex items-center gap-0 no-drag">
      <div className="flex h-6 min-w-0 flex-1 items-center mr-2 text-xxs">
        <span className="flex w-6 shrink-0 items-center justify-center">
          <CopyIcon className="size-3.5" />
        </span>
        <span className="truncate">
          <FormattedMessage
            id="properties.header.selectedCount"
            defaultMessage="{count, number} selected"
            values={{
              count: result,
            }}
          />
        </span>
      </div>
      <PropertiesHeader />
    </div>
  ) : (
    <span className="text-xxs">{`\xA0`}</span>
  );
}

var eW = {
  name: `Header`,
  useAvailable() {
    return true;
  },
  Panel: SelectionHeader,
};
function tW(arg1) {
  return Array.isArray ? Array.isArray(arg1) : tAn(arg1) === `[object Array]`;
}

function Jkn(arg1) {
  if (typeof arg1 == `string`) return arg1;
  let value = arg1 + ``;
  return value == `0` && 1 / arg1 == -1 / 0 ? `-0` : value;
}

function Ykn(arg1) {
  return arg1 == null ? `` : Jkn(arg1);
}

function nW(arg1) {
  return typeof arg1 == `string`;
}

function Xkn(arg1) {
  return typeof arg1 == `number`;
}

function Zkn(arg1) {
  return arg1 === true || arg1 === false || ($kn(arg1) && tAn(arg1) == `[object Boolean]`);
}

function Qkn(arg1) {
  return typeof arg1 == `object`;
}

function $kn(arg1) {
  return Qkn(arg1) && arg1 !== null;
}

function rW(arg1) {
  return arg1 != null;
}

function eAn(arg1) {
  return !arg1.trim().length;
}

function tAn(arg1) {
  return arg1 == null
    ? arg1 === void 0
      ? `[object Undefined]`
      : `[object Null]`
    : Object.prototype.toString.call(arg1);
}

var nAn = `Incorrect 'index' type`;
var rAn = (arg1) => `Invalid value for key ${arg1}`;
var iAn = (arg1) => `Pattern length exceeds max of ${arg1}.`;
var aAn = (arg1) => `Missing ${arg1} property in key`;
var oAn = (arg1) => `Property 'weight' in key '${arg1}' must be a positive integer`;
var sAn = Object.prototype.hasOwnProperty;
var cAn = class {
  constructor(arg1) {
    this._keys = [];
    this._keyMap = {};
    let number = 0;
    arg1.forEach((item) => {
      let result = lAn(item);
      this._keys.push(result);
      this._keyMap[result.id] = result;
      number += result.weight;
    });
    this._keys.forEach((item) => {
      item.weight /= number;
    });
  }
  get(arg1) {
    return this._keyMap[arg1];
  }
  keys() {
    return this._keys;
  }
  toJSON() {
    return JSON.stringify(this._keys);
  }
};
function lAn(arg1) {
  let value = null,
    value2 = null,
    value3 = null,
    number = 1,
    value4 = null;
  if (nW(arg1) || tW(arg1)) ((value3 = arg1), (value = uAn(arg1)), (value2 = dAn(arg1)));
  else {
    if (!sAn.call(arg1, `name`)) throw Error(aAn(`name`));
    let name = arg1.name;
    if (((value3 = name), sAn.call(arg1, `weight`) && ((number = arg1.weight), number <= 0)))
      throw Error(oAn(name));
    value = uAn(name);
    value2 = dAn(name);
    value4 = arg1.getFn;
  }
  return {
    path: value,
    id: value2,
    weight: number,
    src: value3,
    getFn: value4,
  };
}

function uAn(arg1) {
  return tW(arg1) ? arg1 : arg1.split(`.`);
}

function dAn(arg1) {
  return tW(arg1) ? arg1.join(`.`) : arg1;
}

function fAn(arg1, arg2) {
  let items = [],
    value = false,
    handleAction = (arg12, arg22, arg3) => {
      if (rW(arg12)) {
        if (!arg22[arg3]) items.push(arg12);
        else {
          let value2 = arg12[arg22[arg3]];
          if (!rW(value2)) return;
          if (arg3 === arg22.length - 1 && (nW(value2) || Xkn(value2) || Zkn(value2)))
            items.push(Ykn(value2));
          else if (tW(value2)) {
            value = true;
            for (let number = 0, value3 = value2.length; number < value3; number += 1)
              handleAction(value2[number], arg22, arg3 + 1);
          } else arg22.length && handleAction(value2, arg22, arg3 + 1);
        }
      }
    };
  handleAction(arg1, nW(arg2) ? arg2.split(`.`) : arg2, 0);
  return value ? items : items[0];
}

var pAn = {
  includeMatches: false,
  findAllMatches: false,
  minMatchCharLength: 1,
};
var mAn = {
  isCaseSensitive: false,
  ignoreDiacritics: false,
  includeScore: false,
  keys: [],
  shouldSort: true,
  sortFn: (arg1, arg2) =>
    arg1.score === arg2.score ? (arg1.idx < arg2.idx ? -1 : 1) : arg1.score < arg2.score ? -1 : 1,
};
var hAn = {
  location: 0,
  threshold: 0.6,
  distance: 100,
};
var gAn = {
  useExtendedSearch: false,
  getFn: fAn,
  ignoreLocation: false,
  ignoreFieldNorm: false,
  fieldNormWeight: 1,
};
var iW = {
  ...mAn,
  ...pAn,
  ...hAn,
  ...gAn,
};
var _An = /[^ ]+/g;
function vAn(value = 1, value2 = 3) {
  let value3 = new Map(),
    value4 = 10 ** value2;
  return {
    get(arg1) {
      let value5 = arg1.match(_An).length;
      if (value3.has(value5)) return value3.get(value5);
      let value6 = 1 / value5 ** (0.5 * value),
        result = parseFloat(Math.round(value6 * value4) / value4);
      value3.set(value5, result);
      return result;
    },
    clear() {
      value3.clear();
    },
  };
}

var yAn = class {
  constructor({ getFn: value = iW.getFn, fieldNormWeight: value2 = iW.fieldNormWeight } = {}) {
    this.norm = vAn(value2, 3);
    this.getFn = value;
    this.isCreated = false;
    this.setIndexRecords();
  }
  setSources(value = []) {
    this.docs = value;
  }
  setIndexRecords(value = []) {
    this.records = value;
  }
  setKeys(value = []) {
    this.keys = value;
    this._keysMap = {};
    value.forEach((item, index) => {
      this._keysMap[item.id] = index;
    });
  }
  create() {
    !this.isCreated &&
      this.docs.length &&
      ((this.isCreated = true),
      nW(this.docs[0])
        ? this.docs.forEach((item, index) => {
            this._addString(item, index);
          })
        : this.docs.forEach((item, index) => {
            this._addObject(item, index);
          }),
      this.norm.clear());
  }
  add(arg1) {
    let result = this.size();
    nW(arg1) ? this._addString(arg1, result) : this._addObject(arg1, result);
  }
  removeAt(arg1) {
    this.records.splice(arg1, 1);
    for (let value = arg1, result = this.size(); value < result; value += 1) --this.records[value].i;
  }
  getValueForItemAtKeyId(arg1, arg2) {
    return arg1[this._keysMap[arg2]];
  }
  size() {
    return this.records.length;
  }
  _addString(arg1, arg2) {
    if (!rW(arg1) || eAn(arg1)) return;
    let options = {
      v: arg1,
      i: arg2,
      n: this.norm.get(arg1),
    };
    this.records.push(options);
  }
  _addObject(arg1, arg2) {
    let options = {
      i: arg2,
      $: {},
    };
    this.keys.forEach((item, index) => {
      let value = item.getFn ? item.getFn(arg1) : this.getFn(arg1, item.path);
      if (rW(value)) {
        if (tW(value)) {
          let items = [],
            items2 = [
              {
                nestedArrIndex: -1,
                value,
              },
            ];
          for (; items2.length; ) {
            let { nestedArrIndex, value: value2 } = items2.pop();
            if (rW(value2)) {
              if (nW(value2) && !eAn(value2)) {
                let options2 = {
                  v: value2,
                  i: nestedArrIndex,
                  n: this.norm.get(value2),
                };
                items.push(options2);
              } else
                tW(value2) &&
                  value2.forEach((item2, index2) => {
                    items2.push({
                      nestedArrIndex: index2,
                      value: item2,
                    });
                  });
            }
          }
          options.$[index] = items;
        } else if (nW(value) && !eAn(value)) {
          let options2 = {
            v: value,
            n: this.norm.get(value),
          };
          options.$[index] = options2;
        }
      }
    });
    this.records.push(options);
  }
  toJSON() {
    return {
      keys: this.keys,
      records: this.records,
    };
  }
};
function bAn(
  arg1,
  arg2,
  { getFn: value = iW.getFn, fieldNormWeight: value2 = iW.fieldNormWeight } = {},
) {
  let value3 = new yAn({
    getFn: value,
    fieldNormWeight: value2,
  });
  value3.setKeys(arg1.map(lAn));
  value3.setSources(arg2);
  value3.create();
  return value3;
}

function aW(
  arg1,
  {
    errors: value = 0,
    currentLocation: value2 = 0,
    expectedLocation: value3 = 0,
    distance: value4 = iW.distance,
    ignoreLocation: value5 = iW.ignoreLocation,
  } = {},
) {
  let value6 = value / arg1.length;
  if (value5) return value6;
  let result = Math.abs(value3 - value2);
  return value4 ? value6 + result / value4 : result ? 1 : value6;
}

function xAn(value = [], value2 = iW.minMatchCharLength) {
  let items = [],
    value3 = -1,
    value4 = -1,
    number = 0;
  for (let value5 = value.length; number < value5; number += 1) {
    let value6 = value[number];
    value6 && value3 === -1
      ? (value3 = number)
      : !value6 &&
        value3 !== -1 &&
        ((value4 = number - 1),
        value4 - value3 + 1 >= value2 && items.push([value3, value4]),
        (value3 = -1));
  }
  value[number - 1] && number - value3 >= value2 && items.push([value3, number - 1]);
  return items;
}

var oW = 32;
function SAn(
  arg1,
  arg2,
  arg3,
  {
    location: value = iW.location,
    distance: value2 = iW.distance,
    threshold: value3 = iW.threshold,
    findAllMatches: value4 = iW.findAllMatches,
    minMatchCharLength: value5 = iW.minMatchCharLength,
    includeMatches: value6 = iW.includeMatches,
    ignoreLocation: value7 = iW.ignoreLocation,
  } = {},
) {
  if (arg2.length > oW) throw Error(iAn(oW));
  let value8 = arg2.length,
    value9 = arg1.length,
    result = Math.max(0, Math.min(value, value9)),
    value10 = value3,
    value11 = result,
    value12 = value5 > 1 || value6,
    value13 = value12 ? Array(value9) : [],
    value14;
  for (; (value14 = arg1.indexOf(arg2, value11)) > -1; ) {
    let result2 = aW(arg2, {
      currentLocation: value14,
      expectedLocation: result,
      distance: value2,
      ignoreLocation: value7,
    });
    if (((value10 = Math.min(result2, value10)), (value11 = value14 + value8), value12)) {
      let number2 = 0;
      for (; number2 < value8; ) ((value13[value14 + number2] = 1), (number2 += 1));
    }
  }
  value11 = -1;
  let items = [],
    number = 1,
    value15 = value8 + value9,
    value16 = 1 << (value8 - 1);
  for (let number2 = 0; number2 < value8; number2 += 1) {
    let number3 = 0,
      value17 = value15;
    for (; number3 < value17; )
      (aW(arg2, {
        errors: number2,
        currentLocation: result + value17,
        expectedLocation: result,
        distance: value2,
        ignoreLocation: value7,
      }) <= value10
        ? (number3 = value17)
        : (value15 = value17),
        (value17 = Math.floor((value15 - number3) / 2 + number3)));
    value15 = value17;
    let result2 = Math.max(1, result - value17 + 1),
      value18 = value4 ? value9 : Math.min(result + value17, value9) + value8,
      result3 = Array(value18 + 2);
    result3[value18 + 1] = (1 << number2) - 1;
    for (let value19 = value18; value19 >= result2; --value19) {
      let value20 = value19 - 1,
        value21 = arg3[arg1.charAt(value20)];
      if (
        (value12 && (value13[value20] = +!!value21),
        (result3[value19] = ((result3[value19 + 1] << 1) | 1) & value21),
        number2 &&
          (result3[value19] |= ((items[value19 + 1] | items[value19]) << 1) | 1 | items[value19 + 1]),
        result3[value19] & value16 &&
          ((number = aW(arg2, {
            errors: number2,
            currentLocation: value20,
            expectedLocation: result,
            distance: value2,
            ignoreLocation: value7,
          })),
          number <= value10))
      ) {
        if (((value10 = number), (value11 = value20), value11 <= result)) break;
        result2 = Math.max(1, 2 * result - value11);
      }
    }
    if (
      aW(arg2, {
        errors: number2 + 1,
        currentLocation: result,
        expectedLocation: result,
        distance: value2,
        ignoreLocation: value7,
      }) > value10
    )
      break;
    items = result3;
  }
  let options = {
    isMatch: value11 >= 0,
    score: Math.max(0.001, number),
  };
  if (value12) {
    let result2 = xAn(value13, value5);
    result2.length ? value6 && (options.indices = result2) : (options.isMatch = false);
  }
  return options;
}

function CAn(arg1) {
  let options = {};
  for (let number = 0, value = arg1.length; number < value; number += 1) {
    let result = arg1.charAt(number);
    options[result] = (options[result] || 0) | (1 << (value - number - 1));
  }
  return options;
}

var sW = String.prototype.normalize
  ? (arg1) =>
      arg1
        .normalize(`NFD`)
        .replace(
          /[\u0300-\u036F\u0483-\u0489\u0591-\u05BD\u05BF\u05C1\u05C2\u05C4\u05C5\u05C7\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06DC\u06DF-\u06E4\u06E7\u06E8\u06EA-\u06ED\u0711\u0730-\u074A\u07A6-\u07B0\u07EB-\u07F3\u07FD\u0816-\u0819\u081B-\u0823\u0825-\u0827\u0829-\u082D\u0859-\u085B\u08D3-\u08E1\u08E3-\u0903\u093A-\u093C\u093E-\u094F\u0951-\u0957\u0962\u0963\u0981-\u0983\u09BC\u09BE-\u09C4\u09C7\u09C8\u09CB-\u09CD\u09D7\u09E2\u09E3\u09FE\u0A01-\u0A03\u0A3C\u0A3E-\u0A42\u0A47\u0A48\u0A4B-\u0A4D\u0A51\u0A70\u0A71\u0A75\u0A81-\u0A83\u0ABC\u0ABE-\u0AC5\u0AC7-\u0AC9\u0ACB-\u0ACD\u0AE2\u0AE3\u0AFA-\u0AFF\u0B01-\u0B03\u0B3C\u0B3E-\u0B44\u0B47\u0B48\u0B4B-\u0B4D\u0B56\u0B57\u0B62\u0B63\u0B82\u0BBE-\u0BC2\u0BC6-\u0BC8\u0BCA-\u0BCD\u0BD7\u0C00-\u0C04\u0C3E-\u0C44\u0C46-\u0C48\u0C4A-\u0C4D\u0C55\u0C56\u0C62\u0C63\u0C81-\u0C83\u0CBC\u0CBE-\u0CC4\u0CC6-\u0CC8\u0CCA-\u0CCD\u0CD5\u0CD6\u0CE2\u0CE3\u0D00-\u0D03\u0D3B\u0D3C\u0D3E-\u0D44\u0D46-\u0D48\u0D4A-\u0D4D\u0D57\u0D62\u0D63\u0D82\u0D83\u0DCA\u0DCF-\u0DD4\u0DD6\u0DD8-\u0DDF\u0DF2\u0DF3\u0E31\u0E34-\u0E3A\u0E47-\u0E4E\u0EB1\u0EB4-\u0EB9\u0EBB\u0EBC\u0EC8-\u0ECD\u0F18\u0F19\u0F35\u0F37\u0F39\u0F3E\u0F3F\u0F71-\u0F84\u0F86\u0F87\u0F8D-\u0F97\u0F99-\u0FBC\u0FC6\u102B-\u103E\u1056-\u1059\u105E-\u1060\u1062-\u1064\u1067-\u106D\u1071-\u1074\u1082-\u108D\u108F\u109A-\u109D\u135D-\u135F\u1712-\u1714\u1732-\u1734\u1752\u1753\u1772\u1773\u17B4-\u17D3\u17DD\u180B-\u180D\u1885\u1886\u18A9\u1920-\u192B\u1930-\u193B\u1A17-\u1A1B\u1A55-\u1A5E\u1A60-\u1A7C\u1A7F\u1AB0-\u1ABE\u1B00-\u1B04\u1B34-\u1B44\u1B6B-\u1B73\u1B80-\u1B82\u1BA1-\u1BAD\u1BE6-\u1BF3\u1C24-\u1C37\u1CD0-\u1CD2\u1CD4-\u1CE8\u1CED\u1CF2-\u1CF4\u1CF7-\u1CF9\u1DC0-\u1DF9\u1DFB-\u1DFF\u20D0-\u20F0\u2CEF-\u2CF1\u2D7F\u2DE0-\u2DFF\u302A-\u302F\u3099\u309A\uA66F-\uA672\uA674-\uA67D\uA69E\uA69F\uA6F0\uA6F1\uA802\uA806\uA80B\uA823-\uA827\uA880\uA881\uA8B4-\uA8C5\uA8E0-\uA8F1\uA8FF\uA926-\uA92D\uA947-\uA953\uA980-\uA983\uA9B3-\uA9C0\uA9E5\uAA29-\uAA36\uAA43\uAA4C\uAA4D\uAA7B-\uAA7D\uAAB0\uAAB2-\uAAB4\uAAB7\uAAB8\uAABE\uAABF\uAAC1\uAAEB-\uAAEF\uAAF5\uAAF6\uABE3-\uABEA\uABEC\uABED\uFB1E\uFE00-\uFE0F\uFE20-\uFE2F]/g,
          ``,
        )
  : (arg1) => arg1;

export { CAn, Qkn, SAn, Xkn, bAn, cAn, dAn, eW, iW, nAn, nW, oW, rAn, rW, sW, tW, yAn };
