import { Logger, Xw, vbt, yr } from "../runtime.js";

var browserManagerLogger = new Logger(`pencil-editor:browser-manager`);
function eT(arg1) {
  return arg1.parent ? yr(arg1.path) : void 0;
}

var bbt = class {
  constructor(arg1) {
    this.ipc = arg1;
  }
  get sceneManager() {
    return this.manager;
  }
  setSceneManager(arg1) {
    this.manager = arg1;
    this.renderer?.setSceneManager(arg1);
  }
  mount(arg1, arg2) {
    this.renderer?.destroy();
    this.renderer = new vbt(this.ipc, arg1, arg2.openPage, arg2.requestPanel);
    this.renderer.setSceneManager(this.manager);
    return this.renderer.panel;
  }
  unmount() {
    this.renderer?.destroy();
    this.renderer = void 0;
  }
  openPanel() {
    this.renderer?.openPanel();
  }
  isSidebarFocused() {
    return this.renderer?.isSidebarFocused ?? false;
  }
  navigatePanel(arg1) {
    this.renderer?.panel.navigate(arg1);
  }
  async refreshSnapshot(arg1) {
    await this.renderer?.refreshSnapshot(arg1);
  }
  captureStill(arg1) {
    return this.renderer?.captureStill(arg1) ?? Promise.resolve(void 0);
  }
  present(arg1, arg2) {
    return this.renderer?.present(arg1, arg2);
  }
  async acquirePage(arg1) {
    let renderer = this.renderer;
    if (!renderer)
      return {
        error: `The integrated browser is still starting.`,
      };
    if (arg1) {
      let value = this.manager?.scenegraph.getNodeByPath(arg1);
      return (
        (value instanceof Xw ? renderer.pageForNode(value) : void 0) || {
          error: `No browser node with id "${arg1}" in this document. Check the current canvas browser ids and retry with the matching nodeId.`,
        }
      );
    }
    return (
      (await renderer.sidebarPage()) ?? {
        error: `The integrated browser sidebar could not be opened.`,
      }
    );
  }
  isInteractingPage(arg1) {
    return this.renderer?.isInteractingPage(arg1) ?? false;
  }
  renderCaptureIndicators(arg1, arg2) {
    this.renderer?.renderCaptureIndicators(arg1, arg2);
  }
  sidebarState() {
    return this.renderer?.sidebarState();
  }
  async documentOpened() {
    let manager = this.manager;
    if (manager)
      try {
        let items = [];
        for (let value of manager.scenegraph.getNodes())
          value.type === `browser` && items.push(value.path);
        await this.ipc.request(`browser-previews-cleanup`, {
          keepNodePaths: items,
          before: Date.now(),
        });
      } catch (error) {
        browserManagerLogger.warn(`Failed to cleanup browser previews:`, error);
      }
  }
};
var tT = (function (arg1) {
  arg1[(arg1.MoveTo = 0)] = `MoveTo`;
  arg1[(arg1.LineTo = 1)] = `LineTo`;
  arg1[(arg1.CubicTo = 2)] = `CubicTo`;
  arg1[(arg1.QuadTo = 3)] = `QuadTo`;
  arg1[(arg1.ArcTo = 4)] = `ArcTo`;
  arg1[(arg1.ClosePath = 5)] = `ClosePath`;
  return arg1;
})({});
var xbt = 3;
var Sbt = 4;
function nT(arg1) {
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

function Cbt(arg1) {
  return arg1
    .replace(/&lt;/g, `<`)
    .replace(/&gt;/g, `>`)
    .replace(/&quot;/g, `"`)
    .replace(/&apos;/g, `'`)
    .replace(/&#039;/g, `'`)
    .replace(/&amp;/g, `&`);
}

var wbt = class {
  constructor(arg1) {
    this.state = {
      kind: 0,
      text: ``,
    };
    this.openTags = [];
    this.numberText = ``;
    this.numberHasDot = false;
    this.numberHasExponent = false;
    this.segment = {
      command: 0,
      x: 0,
      y: 0,
      x1: 0,
      y1: 0,
      x2: 0,
      y2: 0,
      radiusX: 0,
      radiusY: 0,
      rotation: 0,
      largeArc: false,
      sweep: false,
    };
    this.handlers = arg1;
  }
  write(arg1) {
    for (let number = 0; number < arg1.length; number++) this.consume(arg1[number]);
  }
  end() {
    let state = this.state;
    switch (state.kind) {
      case 0:
      case 14:
        ((this.state = {
          kind: 0,
          text: ``,
        }),
          this.flushText(state.text));
        return;
      case 6:
      case 7:
      case 8:
      case 9:
        this.endGeometry(state.geometry);
        return;
      default:
        return;
    }
  }
  consume(arg1) {
    let state = this.state;
    switch (state.kind) {
      case 0:
        if (arg1 === `<`) {
          this.state = {
            kind: 1,
          };
          this.flushText(state.text);
          return;
        }
        state.text += arg1;
        return;
      case 1:
        if (arg1 === `/`) {
          this.state = {
            kind: 11,
            name: ``,
          };
          return;
        }
        if (arg1 === `!` || arg1 === `?`) {
          this.state = {
            kind: 12,
            markup: ``,
          };
          return;
        }
        this.state = {
          kind: 2,
          name: arg1,
        };
        return;
      case 2:
        if (arg1 === `>`) {
          this.finishTag(
            {
              name: state.name,
              attributes: {},
            },
            false,
          );
          return;
        }
        if (arg1 === `/`) {
          this.state = {
            kind: 10,
            tag: {
              name: state.name,
              attributes: {},
            },
          };
          return;
        }
        if (nT(arg1)) {
          this.state = {
            kind: 3,
            tag: {
              name: state.name,
              attributes: {},
            },
          };
          return;
        }
        state.name += arg1;
        return;
      case 3:
        if (arg1 === `>`) {
          this.finishTag(state.tag, false);
          return;
        }
        if (arg1 === `/`) {
          state.kind = 10;
          return;
        }
        if (nT(arg1)) return;
        this.state = {
          kind: 4,
          tag: state.tag,
          name: arg1,
        };
        return;
      case 4:
        if (arg1 === `=`) {
          this.state = {
            kind: 6,
            tag: state.tag,
            name: state.name,
            value: ``,
            quote: ``,
          };
          return;
        }
        if (nT(arg1)) {
          state.kind = 5;
          return;
        }
        if (arg1 === `>`) {
          this.setAttribute(state.tag, state.name, ``);
          this.finishTag(state.tag, false);
          return;
        }
        if (arg1 === `/`) {
          this.setAttribute(state.tag, state.name, ``);
          this.state = {
            kind: 10,
            tag: state.tag,
          };
          return;
        }
        state.name += arg1;
        return;
      case 5:
        if (arg1 === `=`) {
          this.state = {
            kind: 6,
            tag: state.tag,
            name: state.name,
            value: ``,
            quote: ``,
          };
          return;
        }
        if (nT(arg1)) return;
        (this.setAttribute(state.tag, state.name, ``),
          (this.state = {
            kind: 3,
            tag: state.tag,
          }),
          this.consume(arg1));
        return;
      case 6:
        if (nT(arg1)) return;
        if (arg1 === `"` || arg1 === `'`) {
          state.quote = arg1;
          state.geometry = this.beginGeometry(state.tag, state.name);
          state.kind = 7;
          return;
        }
        ((state.geometry = this.beginGeometry(state.tag, state.name)),
          (state.kind = 8),
          this.consume(arg1));
        return;
      case 7:
        if (arg1 === state.quote) {
          this.endGeometry(state.geometry);
          this.setAttribute(state.tag, state.name, state.value);
          this.state = {
            kind: 3,
            tag: state.tag,
          };
          return;
        }
        this.consumeValueChar(state, arg1);
        return;
      case 8:
        if (nT(arg1)) {
          this.endGeometry(state.geometry);
          this.setAttribute(state.tag, state.name, state.value);
          this.state = {
            kind: 3,
            tag: state.tag,
          };
          return;
        }
        if (arg1 === `>`) {
          this.endGeometry(state.geometry);
          this.setAttribute(state.tag, state.name, state.value);
          this.finishTag(state.tag, false);
          return;
        }
        if (arg1 === `/`) {
          state.kind = 9;
          return;
        }
        this.consumeValueChar(state, arg1);
        return;
      case 9:
        if (arg1 === `>`) {
          this.endGeometry(state.geometry);
          this.setAttribute(state.tag, state.name, state.value);
          this.finishTag(state.tag, true);
          return;
        }
        ((state.kind = 8), this.consumeValueChar(state, `/`), this.consume(arg1));
        return;
      case 10:
        if (arg1 === `>`) {
          this.finishTag(state.tag, true);
          return;
        }
        if (nT(arg1)) return;
        ((state.kind = 3), this.consume(arg1));
        return;
      case 11:
        if (arg1 === `>`) {
          this.finishCloseTag(state.name);
          return;
        }
        if (nT(arg1)) return;
        state.name += arg1;
        return;
      case 12:
        if (arg1 === `>`) {
          this.state = {
            kind: 0,
            text: ``,
          };
          return;
        }
        if (((state.markup += arg1), state.markup === `--`)) {
          state.markup = ``;
          state.kind = 13;
          return;
        }
        if (state.markup === `[CDATA[`) {
          this.state = {
            kind: 14,
            text: ``,
          };
          return;
        }
        state.markup.length >= 7 &&
          (this.state = {
            kind: 15,
          });
        return;
      case 13:
        ((state.markup = (state.markup + arg1).slice(-3)),
          state.markup === `-->` &&
            (this.state = {
              kind: 0,
              text: ``,
            }));
        return;
      case 14: {
        if (((state.text += arg1), !state.text.endsWith(`]]>`))) return;
        let result = state.text.slice(0, -3);
        this.state = {
          kind: 0,
          text: ``,
        };
        result.length > 0 && this.handlers.onText?.(result, this.openTags[this.openTags.length - 1]);
        return;
      }
      case 15:
        arg1 === `>` &&
          (this.state = {
            kind: 0,
            text: ``,
          });
        return;
    }
  }
  setAttribute(arg1, arg2, arg3) {
    arg2.length !== 0 &&
      (arg3.indexOf(`&`) === -1
        ? (arg1.attributes[arg2] = arg3.trim())
        : (arg1.attributes[arg2] = Cbt(arg3).trim()));
  }
  finishTag(arg1, arg2) {
    this.state = {
      kind: 0,
      text: ``,
    };
    this.handlers.onOpenTag?.(arg1);
    arg2 ? this.handlers.onCloseTag?.(arg1.name) : this.openTags.push(arg1);
  }
  finishCloseTag(arg1) {
    this.state = {
      kind: 0,
      text: ``,
    };
    let value = this.openTags.length - 1;
    for (; value >= 0 && this.openTags[value].name !== arg1; ) value--;
    if (!(value < 0)) {
      for (let value2 = this.openTags.length - 1; value2 > value; value2--)
        this.handlers.onCloseTag?.(this.openTags[value2].name);
      this.openTags.length = value;
      this.handlers.onCloseTag?.(arg1);
    }
  }
  flushText(arg1) {
    arg1.length !== 0 &&
      this.handlers.onText?.(
        arg1.indexOf(`&`) === -1 ? arg1 : Cbt(arg1),
        this.openTags[this.openTags.length - 1],
      );
  }
  consumeValueChar(arg1, arg2) {
    arg1.value += arg2;
    arg1.geometry != null && this.consumeGeometryChar(arg1.geometry, arg2);
  }
  beginGeometry(arg1, arg2) {
    let value;
    if (
      (arg2 === `points` && (arg1.name === `polygon` || arg1.name === `polyline`)
        ? (value = {
            kind: 0,
            pendingX: 0,
            hasPendingX: false,
          })
        : arg2 === `d` &&
          arg1.name === `path` &&
          (value = {
            kind: 1,
            command: 0,
            relative: false,
            expectedArgs: 0,
            args: [0, 0, 0, 0, 0, 0, 0],
            argCount: 0,
            currentX: 0,
            currentY: 0,
            subpathX: 0,
            subpathY: 0,
            controlX: 0,
            controlY: 0,
            previousCommand: 0,
          }),
      value != null)
    )
      return (
        (this.numberText = ``),
        (this.numberHasDot = false),
        (this.numberHasExponent = false),
        this.handlers.onGeometryStart?.(arg1),
        value
      );
  }
  endGeometry(arg1) {
    arg1 != null && this.finishNumber(arg1);
  }
  consumeGeometryChar(arg1, arg2) {
    if (arg2 >= `0` && arg2 <= `9`) {
      if (
        this.numberText.length === 0 &&
        arg1.kind === 1 &&
        arg1.command === 9 &&
        (arg1.argCount === xbt || arg1.argCount === Sbt)
      ) {
        this.pushValue(arg1, arg2 === `0` ? 0 : 1);
        return;
      }
      this.numberText += arg2;
    } else if (arg2 === `-` || arg2 === `+`) {
      if (this.numberText.length === 0) {
        this.numberText = arg2;
        return;
      }
      let value = this.numberText[this.numberText.length - 1];
      if (value === `e` || value === `E`) {
        this.numberText += arg2;
        return;
      }
      this.finishNumber(arg1);
      this.numberText = arg2;
    } else if (arg2 === `.`)
      ((this.numberHasDot || this.numberHasExponent) && this.finishNumber(arg1),
        (this.numberText += arg2),
        (this.numberHasDot = true));
    else if (arg2 === `e` || arg2 === `E`) {
      if (this.numberText.length > 0 && !this.numberHasExponent) {
        this.numberText += arg2;
        this.numberHasExponent = true;
        return;
      }
      this.finishNumber(arg1);
    } else (this.finishNumber(arg1), arg1.kind === 1 && this.startCommand(arg1, arg2));
  }
  finishNumber(arg1) {
    if (this.numberText.length === 0) return;
    let result = Number(this.numberText);
    this.numberText = ``;
    this.numberHasDot = false;
    this.numberHasExponent = false;
    Number.isNaN(result) || this.pushValue(arg1, result);
  }
  startCommand(arg1, arg2) {
    let value = arg2 >= `a` && arg2 <= `z`;
    switch (value ? arg2 : arg2.toLowerCase()) {
      case `m`:
        ((arg1.command = 1), (arg1.expectedArgs = 2));
        break;
      case `l`:
        ((arg1.command = 2), (arg1.expectedArgs = 2));
        break;
      case `h`:
        ((arg1.command = 3), (arg1.expectedArgs = 1));
        break;
      case `v`:
        ((arg1.command = 4), (arg1.expectedArgs = 1));
        break;
      case `c`:
        ((arg1.command = 5), (arg1.expectedArgs = 6));
        break;
      case `s`:
        ((arg1.command = 6), (arg1.expectedArgs = 4));
        break;
      case `q`:
        ((arg1.command = 7), (arg1.expectedArgs = 4));
        break;
      case `t`:
        ((arg1.command = 8), (arg1.expectedArgs = 2));
        break;
      case `a`:
        ((arg1.command = 9), (arg1.expectedArgs = 7));
        break;
      case `z`:
        ((arg1.command = 10),
          (arg1.expectedArgs = 0),
          (arg1.relative = value),
          (arg1.argCount = 0),
          this.emitSegment(arg1),
          (arg1.command = 0));
        return;
      default:
        return;
    }
    arg1.relative = value;
    arg1.argCount = 0;
  }
  pushValue(arg1, arg2) {
    switch (arg1.kind) {
      case 0:
        if (!arg1.hasPendingX) {
          arg1.pendingX = arg2;
          arg1.hasPendingX = true;
          return;
        }
        ((arg1.hasPendingX = false), this.handlers.onPoint?.(arg1.pendingX, arg2));
        return;
      case 1:
        if (arg1.command === 0) return;
        ((arg1.args[arg1.argCount] = arg2),
          arg1.argCount++,
          arg1.argCount >= arg1.expectedArgs && this.emitSegment(arg1));
        return;
    }
  }
  emitSegment(arg1) {
    let segment = this.segment,
      args = arg1.args,
      value = arg1.relative ? arg1.currentX : 0,
      value2 = arg1.relative ? arg1.currentY : 0;
    switch (arg1.command) {
      case 1:
        ((segment.command = 0),
          (segment.x = args[0] + value),
          (segment.y = args[1] + value2),
          (arg1.subpathX = segment.x),
          (arg1.subpathY = segment.y));
        break;
      case 2:
        ((segment.command = 1), (segment.x = args[0] + value), (segment.y = args[1] + value2));
        break;
      case 3:
        ((segment.command = 1), (segment.x = args[0] + value), (segment.y = arg1.currentY));
        break;
      case 4:
        ((segment.command = 1), (segment.x = arg1.currentX), (segment.y = args[0] + value2));
        break;
      case 5:
        ((segment.command = 2),
          (segment.x1 = args[0] + value),
          (segment.y1 = args[1] + value2),
          (segment.x2 = args[2] + value),
          (segment.y2 = args[3] + value2),
          (segment.x = args[4] + value),
          (segment.y = args[5] + value2),
          (arg1.controlX = segment.x2),
          (arg1.controlY = segment.y2));
        break;
      case 6:
        ((segment.command = 2),
          arg1.previousCommand === 2
            ? ((segment.x1 = arg1.currentX * 2 - arg1.controlX),
              (segment.y1 = arg1.currentY * 2 - arg1.controlY))
            : ((segment.x1 = arg1.currentX), (segment.y1 = arg1.currentY)),
          (segment.x2 = args[0] + value),
          (segment.y2 = args[1] + value2),
          (segment.x = args[2] + value),
          (segment.y = args[3] + value2),
          (arg1.controlX = segment.x2),
          (arg1.controlY = segment.y2));
        break;
      case 7:
        ((segment.command = 3),
          (segment.x1 = args[0] + value),
          (segment.y1 = args[1] + value2),
          (segment.x = args[2] + value),
          (segment.y = args[3] + value2),
          (arg1.controlX = segment.x1),
          (arg1.controlY = segment.y1));
        break;
      case 8:
        ((segment.command = 3),
          arg1.previousCommand === 3
            ? ((segment.x1 = arg1.currentX * 2 - arg1.controlX),
              (segment.y1 = arg1.currentY * 2 - arg1.controlY))
            : ((segment.x1 = arg1.currentX), (segment.y1 = arg1.currentY)),
          (segment.x = args[0] + value),
          (segment.y = args[1] + value2),
          (arg1.controlX = segment.x1),
          (arg1.controlY = segment.y1));
        break;
      case 9:
        ((segment.command = 4),
          (segment.radiusX = args[0]),
          (segment.radiusY = args[1]),
          (segment.rotation = args[2]),
          (segment.largeArc = args[3] !== 0),
          (segment.sweep = args[4] !== 0),
          (segment.x = args[5] + value),
          (segment.y = args[6] + value2));
        break;
      case 10:
        ((segment.command = 5), (segment.x = arg1.subpathX), (segment.y = arg1.subpathY));
        break;
      case 0:
        return;
    }
    arg1.argCount = 0;
    arg1.currentX = segment.x;
    arg1.currentY = segment.y;
    arg1.previousCommand = segment.command;
    arg1.command === 1 && ((arg1.command = 2), (arg1.expectedArgs = 2));
    this.handlers.onPathSegment?.(segment);
  }
};

export { bbt, eT, tT, wbt };
