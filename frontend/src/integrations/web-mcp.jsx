import { Grn, Logger, Qe, Wrn, createCommonJS, toESModule } from "../runtime.js";

var webmcpManagerLogger = new Logger(`editor:webmcp-manager`);
function qrn() {
  if (typeof document < `u`) return document.modelContext ?? navigator.modelContext;
}

var Jrn = [`spawn_agents`, `browser`, `start_task`, `open_canvas`, `comments`];
var Yrn = [`Export`];
var fF = class value extends Qe.default {
  constructor(arg1, arg2) {
    super();
    this.ipc = arg1;
    this.sceneManager = arg2;
    this.abortController = new AbortController();
    this._status = {
      state: `registering`,
    };
  }
  static isSupported() {
    return !!qrn();
  }
  static isEnabled() {
    return typeof window > `u` || !value.isSupported()
      ? false
      : new URLSearchParams(window.location.search).has(`webmcp`);
  }
  get status() {
    return this._status;
  }
  async load() {
    let result = qrn();
    if (!result) {
      this.setStatus({
        state: `error`,
        errors: [`WebMCP is not available in this browser.`],
      });
      return;
    }
    let items = [],
      items2 = [];
    for (let value2 of Object.values(Wrn)) {
      if (Jrn.includes(value2.name)) continue;
      let value3 = value2.annotations?.title ?? value2.name;
      try {
        await result.registerTool(
          {
            name: value2.name,
            title: value3,
            description: value2.description,
            inputSchema: value2.inputSchema,
            annotations: {
              readOnlyHint: value2.annotations?.readOnlyHint ?? false,
            },
            execute: (arg1) => this.executeTool(value2.name, arg1),
          },
          {
            signal: this.abortController.signal,
          },
        );
        items.push({
          name: value2.name,
          title: value3,
          description: value2.description,
        });
      } catch (error) {
        webmcpManagerLogger.warn(`[webmcp] failed to register tool ${value2.name}`, error);
        items2.push(`${value2.name}: ${error instanceof Error ? error.message : String(error)}`);
      }
    }
    this.setStatus(
      items2.length > 0
        ? {
            state: `error`,
            errors: items2,
          }
        : {
            state: `active`,
            tools: items,
          },
    );
    this.sceneManager.telemetry(`webmcp-tools-registered`, {
      count: items.length,
      errorCount: items2.length,
    });
  }
  dispose() {
    this.abortController.abort();
  }
  setStatus(arg1) {
    this._status = arg1;
    this.emit(`status-change`, arg1);
  }
  async executeTool(arg1, arg2) {
    this.sceneManager.telemetry(`webmcp-tool-invoked`, {
      tool: arg1,
    });
    let value2 = await Grn(this.ipc, arg1, {
      id: crypto.randomUUID(),
      ...arg2,
      ...(arg1 === `get_app_state` && {
        disabled_functions: Yrn,
      }),
      source: `webmcp`,
      agentCursorParams: {
        color: [128 / 255, 128 / 255, 128 / 255],
        label: `WebMCP Agent`,
        size: `small`,
      },
    });
    value2.isError &&
      this.sceneManager.telemetry(`webmcp-tool-failed`, {
        tool: arg1,
      });
    return value2;
  }
};
var pF = toESModule(
  createCommonJS((arg1, arg2) => {
    var value = NaN,
      value2 = /^\s+|\s+$/g,
      value3 = /^[-+]0x[0-9a-f]+$/i,
      value4 = /^0b[01]+$/i,
      value5 = /^0o[0-7]+$/i,
      value6 = parseInt,
      value7 = typeof globalThis == `object` && globalThis && globalThis.Object === Object && globalThis,
      value8 = typeof self == `object` && self && self.Object === Object && self,
      value9 = value7 || value8 || Function(`return this`)(),
      value10 = Object.prototype.toString,
      max = Math.max,
      min2 = Math.min,
      handleAction = function () {
        return value9.Date.now();
      };
    function handleAction2(arg12) {
      var value11 = typeof arg12;
      return !!arg12 && (value11 == `object` || value11 == `function`);
    }
    function handleAction3(arg12) {
      return !!arg12 && typeof arg12 == `object`;
    }
    function handleAction4(arg12) {
      return (
        typeof arg12 == `symbol` || (handleAction3(arg12) && value10.call(arg12) == `[object Symbol]`)
      );
    }
    function handleAction5(arg12) {
      if (typeof arg12 == `number`) return arg12;
      if (handleAction4(arg12)) return value;
      if (handleAction2(arg12)) {
        var value11 = typeof arg12.valueOf == `function` ? arg12.valueOf() : arg12;
        arg12 = handleAction2(value11) ? value11 + `` : value11;
      }
      if (typeof arg12 != `string`) return arg12 === 0 ? arg12 : +arg12;
      arg12 = arg12.replace(value2, ``);
      var result = value4.test(arg12);
      return result || value5.test(arg12)
        ? value6(arg12.slice(2), result ? 2 : 8)
        : value3.test(arg12)
          ? value
          : +arg12;
    }
    arg2.exports = function (arg12, arg22, arg3) {
      var value11,
        value12,
        value13,
        value14,
        value15,
        value16,
        number = 0,
        value17 = false,
        value18 = false,
        value19 = true;
      if (typeof arg12 != `function`) throw TypeError(`Expected a function`);
      arg22 = handleAction5(arg22) || 0;
      handleAction2(arg3) &&
        ((value17 = !!arg3.leading),
        (value18 = `maxWait` in arg3),
        (value13 = value18 ? max(handleAction5(arg3.maxWait) || 0, arg22) : value13),
        (value19 = `trailing` in arg3 ? !!arg3.trailing : value19));
      function handleAction6(arg13) {
        var value20 = value11,
          value21 = value12;
        value11 = value12 = void 0;
        number = arg13;
        value14 = arg12.apply(value21, value20);
        return value14;
      }
      function handleAction7(arg13) {
        number = arg13;
        value15 = setTimeout(handleAction10, arg22);
        return value17 ? handleAction6(arg13) : value14;
      }
      function handleAction8(arg13) {
        var value20 = arg13 - value16,
          value21 = arg13 - number,
          value22 = arg22 - value20;
        return value18 ? min2(value22, value13 - value21) : value22;
      }
      function handleAction9(arg13) {
        var value20 = arg13 - value16,
          value21 = arg13 - number;
        return value16 === void 0 || value20 >= arg22 || value20 < 0 || (value18 && value21 >= value13);
      }
      function handleAction10() {
        var result = handleAction();
        if (handleAction9(result)) return handleAction11(result);
        value15 = setTimeout(handleAction10, handleAction8(result));
      }
      function handleAction11(arg13) {
        value15 = void 0;
        return value19 && value11 ? handleAction6(arg13) : ((value11 = value12 = void 0), value14);
      }
      function handleAction12() {
        var result = handleAction(),
          result2 = handleAction9(result);
        if (((value11 = arguments), (value12 = this), (value16 = result), result2)) {
          if (value15 === void 0) return handleAction7(value16);
          if (value18) return ((value15 = setTimeout(handleAction10, arg22)), handleAction6(value16));
        }
        value15 === void 0 && (value15 = setTimeout(handleAction10, arg22));
        return value14;
      }
      handleAction12.cancel = function () {
        value15 !== void 0 && clearTimeout(value15);
        number = 0;
        value11 = value16 = value12 = value15 = void 0;
      };
      handleAction12.flush = function () {
        return value15 === void 0 ? value14 : handleAction11(handleAction());
      };
      return handleAction12;
    };
  })(),
  1,
);

export { fF, pF };
