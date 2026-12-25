import { FI, FS, Primitive, React, S3, classNames, useSceneManager } from "../runtime.js";

function Card({ className, ...rest }) {
  return (
    <div
      data-slot="card"
      className={classNames(
        `bg-card text-card-foreground flex flex-col gap-6 rounded-xl border py-6 shadow-sm`,
        className,
      )}
      {...rest}
    />
  );
}

function CardContent({ className, ...rest }) {
  return <div data-slot="card-content" className={classNames(`px-6`, className)} {...rest} />;
}

function $wn() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`toolChange`, arg1),
        () => {
          sceneManager.eventEmitter.off(`toolChange`, arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => sceneManager.getActiveTool());
}

function IH() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`stateChange`, arg1),
        () => {
          sceneManager.eventEmitter.off(`stateChange`, arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => sceneManager.stateManager.state);
}

function LH(arg1) {
  let sceneManager = useSceneManager(),
    [state, setState] = React.useState(() => sceneManager.selectionProperties.read(arg1));
  React.useEffect(() => {
    let handleAction = () => {
      let result = sceneManager.selectionProperties.read(arg1);
      setState(() => result);
    };
    sceneManager.selectionProperties.subscribe(arg1, handleAction);
    handleAction();
    return () => {
      sceneManager.selectionProperties.unsubscribe(arg1, handleAction);
    };
  }, [sceneManager, arg1]);
  return state;
}

function useProperty(arg1) {
  let sceneManager = useSceneManager();
  return [
    LH(arg1),
    React.useCallback(
      (arg12, arg2, arg3) => {
        arg2 == null
          ? FI(sceneManager, (arg13) => {
              sceneManager.selectionProperties.write(arg13, arg1, arg12, arg3);
            })
          : sceneManager.selectionProperties.write(arg2, arg1, arg12, arg3);
      },
      [sceneManager, arg1],
    ),
  ];
}

function zH(arg1) {
  let sceneManager = useSceneManager(),
    [state, setState] = React.useState(() => sceneManager.selectionProperties.supports(arg1));
  React.useEffect(() => {
    let handleAction = () => {
      setState(sceneManager.selectionProperties.supports(arg1));
    };
    sceneManager.selectionProperties.subscribe(arg1, handleAction);
    handleAction();
    return () => {
      sceneManager.selectionProperties.unsubscribe(arg1, handleAction);
    };
  }, [sceneManager, arg1]);
  return state;
}

function BH() {
  let sceneManager = useSceneManager(),
    [state, setState] = React.useState(() => sceneManager.selectionManager.selectedNodes.size);
  React.useEffect(() => {
    let handleAction = () => {
      setState(sceneManager.selectionManager.selectedNodes.size);
    };
    sceneManager.eventEmitter.on(`selectionChangeDebounced`, handleAction);
    handleAction();
    return () => {
      sceneManager.eventEmitter.off(`selectionChangeDebounced`, handleAction);
    };
  }, [sceneManager]);
  return state;
}

function eTn() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`stateChange`, arg1),
        sceneManager.eventEmitter.on(`shaderEditBindingChange`, arg1),
        () => {
          sceneManager.eventEmitter.off(`stateChange`, arg1);
          sceneManager.eventEmitter.off(`shaderEditBindingChange`, arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => {
    let state = sceneManager.stateManager.state;
    if (state instanceof FS) return state.shaderEditBinding;
  });
}

var tTn = `Label`;
var LabelImpl = React.forwardRef((value, ref) => (
  <Primitive.label
    {...value}
    ref={ref}
    onMouseDown={(event) => {
      event.target.closest(`button, input, select, textarea`) ||
        (value.onMouseDown?.(event),
        !event.defaultPrevented && event.detail > 1 && event.preventDefault());
    }}
  />
));
LabelImpl.displayName = tTn;
var LabelPrimitiveSlot = LabelImpl;
function Label({ className, ...rest }) {
  return (
    <LabelPrimitiveSlot
      data-slot="label"
      className={classNames(
        `flex items-center gap-2 text-sm leading-none font-medium select-none group-data-[disabled=true]:pointer-events-none group-data-[disabled=true]:opacity-50 peer-disabled:cursor-not-allowed peer-disabled:opacity-50`,
        className,
      )}
      {...rest}
    />
  );
}

var aTn = [
  {
    operator: 0,
    symbol: `+`,
    precedence: 1,
  },
  {
    operator: 1,
    symbol: `-`,
    precedence: 1,
  },
  {
    operator: 2,
    symbol: `*`,
    precedence: 2,
  },
  {
    operator: 3,
    symbol: `/`,
    precedence: 2,
  },
];
function VH(arg1) {
  let options = {
      tokens: oTn(arg1),
      index: 0,
    },
    result = sTn(options, 0);
  if (result == null || options.index < options.tokens.length) return;
  let result2 = UH(result);
  if (Number.isFinite(result2)) return result2;
}

function HH(arg1, arg2, arg3) {
  let value = arg1 + arg2;
  arg3 > 0 && (value = S3(value, arg3));
  return Math.round(value * 1e4) / 1e4;
}

function oTn(arg1) {
  let items = [],
    number = 0;
  for (; number < arg1.length; ) {
    let value = arg1[number];
    if (lTn(value)) {
      let value2 = number;
      for (; number < arg1.length && (lTn(arg1[number]) || fTn(arg1[number])); ) number++;
      if (arg1[number] === `e` || arg1[number] === `E`) {
        let value3 = number + 1;
        if (((arg1[value3] === `+` || arg1[value3] === `-`) && value3++, uTn(arg1[value3]))) {
          for (; uTn(arg1[value3]); ) value3++;
          number = value3;
        }
      }
      let result = arg1.slice(value2, number).replace(/\s/g, ``),
        result2 = Number(result.replace(`,`, `.`));
      items.push({
        type: 0,
        value: result2,
      });
    } else {
      let value2 = items[items.length - 1],
        value3 = dTn(value) && value2?.type === 0;
      if (value === `(`)
        items.push({
          type: 2,
        });
      else if (value === `)`)
        items.push({
          type: 3,
        });
      else if (!fTn(value) && !value3) {
        let value4;
        for (let value5 of aTn)
          if (value5.symbol === value) {
            value4 = value5;
            break;
          }
        value4 == null
          ? items.push({
              type: 4,
            })
          : items.push({
              type: 1,
              info: value4,
            });
      }
      number++;
    }
  }
  return items;
}

function sTn(arg1, arg2) {
  let result = cTn(arg1);
  for (; result != null; ) {
    let value = arg1.tokens[arg1.index];
    if (value == null || value.type !== 1 || value.info.precedence < arg2) break;
    arg1.index++;
    let result2 = sTn(arg1, value.info.precedence + 1);
    result =
      result2 == null
        ? void 0
        : {
            type: 2,
            operator: value.info.operator,
            left: result,
            right: result2,
          };
  }
  return result;
}

function cTn(arg1) {
  let value = arg1.tokens[arg1.index];
  if (value != null)
    switch ((arg1.index++, value.type)) {
      case 0:
        return {
          type: 0,
          value: value.value,
        };
      case 1:
        switch (value.info.operator) {
          case 1: {
            let result = cTn(arg1);
            return result == null
              ? void 0
              : {
                  type: 1,
                  operand: result,
                };
          }
          case 0:
            return cTn(arg1);
          case 2:
          case 3:
            return;
          default: {
            let operator = value.info.operator;
            throw Error(`Unknown operator ${operator}`);
          }
        }
      case 2: {
        let result = sTn(arg1, 0);
        return arg1.tokens[arg1.index]?.type === 3 ? (arg1.index++, result) : void 0;
      }
      case 3:
      case 4:
        return;
      default:
        throw Error(`Unknown token ${value}`);
    }
}

function UH(arg1) {
  switch (arg1.type) {
    case 0:
      return arg1.value;
    case 1:
      return -UH(arg1.operand);
    case 2: {
      let result = UH(arg1.left),
        result2 = UH(arg1.right);
      switch (arg1.operator) {
        case 0:
          return result + result2;
        case 1:
          return result - result2;
        case 2:
          return result * result2;
        case 3:
          return result / result2;
        default: {
          let operator = arg1.operator;
          throw Error(`Unknown operator ${operator}`);
        }
      }
    }
    default:
      throw Error(`Unknown node ${arg1}`);
  }
}

function lTn(arg1) {
  return uTn(arg1) || arg1 === `.` || arg1 === `,`;
}

function uTn(arg1) {
  return arg1 != null && arg1 >= `0` && arg1 <= `9`;
}

function dTn(arg1) {
  return (arg1 >= `a` && arg1 <= `z`) || (arg1 >= `A` && arg1 <= `Z`) || arg1 === `%` || arg1 === `°`;
}

function fTn(arg1) {
  return arg1 === ` ` || arg1 === `\xA0` || arg1 === ` `;
}

var WH = 16;
var pTn = 3;
var GH = 8;
var mTn = 16;
var hTn = `rgb(0 0 0 / 0.12)`;
var gTn = 3;

export {
  $wn,
  BH,
  Card,
  CardContent,
  GH,
  HH,
  IH,
  LH,
  Label,
  VH,
  WH,
  eTn,
  gTn,
  hTn,
  mTn,
  pTn,
  useProperty,
  zH,
};
