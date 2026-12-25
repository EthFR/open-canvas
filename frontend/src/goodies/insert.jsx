import {
  IpcSingleton,
  J,
  Logger,
  Mu,
  Qj,
  SceneGraph,
  T6,
  W9,
  XO,
  j4,
  lb,
  o9n,
  ppt,
  rH,
  tH,
  v6,
  z6,
} from "../runtime.js";

var insertLogger = new Logger(`editor:insert`);
async function iH(arg1, arg2) {
  let result = arg1.slice(arg1.lastIndexOf(`/`) + 1),
    result2 = rH(arg1, XO());
  try {
    let value = await fetch(result2);
    if (!value.ok) throw Error(`HTTP ${value.status}`);
    let value2 = await value.arrayBuffer(),
      [value3] = await IpcSingleton.getIPC().request(`import-files`, [
        {
          kind: arg2,
          fileName: result,
          fileContents: value2,
        },
      ]);
    return value3.fileURI;
  } catch (error) {
    insertLogger.error(`Failed to import Goodies asset:`, arg1, error);
    Mu(error);
    Qj.error(
      j4().formatMessage(
        {
          id: `goodies.toast.importFailed`,
          defaultMessage: `Failed to import {fileName}`,
        },
        {
          fileName: result,
        },
      ),
    );
    return;
  }
}

async function c9n(arg1) {
  let value = await iH(arg1.glslFile, `shader`);
  if (value == null) return;
  let value2 = new Map();
  if (arg1.bitmaps)
    for (let value4 of arg1.bitmaps) {
      let value5 = await iH(value4, `image`);
      if (value5 == null) return;
      value2.set(value4, value5);
    }
  let value3;
  if (arg1.uniforms) {
    value3 = {};
    for (let value4 in arg1.uniforms) {
      let value5 = arg1.uniforms[value4],
        value6 = typeof value5 == `string` ? value2.get(value5) : void 0;
      value6 == null ? (value3[value4] = value5) : (value3[value4] = value6);
    }
  }
  return {
    type: T6.Shader,
    enabled: true,
    opacityPercent: 100,
    url: value,
    uniforms: value3,
  };
}

async function l9n(arg1, arg2) {
  let value = await c9n(arg2);
  if (value == null) return false;
  let value2 = arg2.placement ?? tH.Fill;
  switch (value2) {
    case tH.Fill:
      return ppt(
        W9(
          {
            fills: [value],
          },
          arg1,
        ),
      );
    case tH.Effect:
      return ppt(
        W9(
          {
            effects: [
              {
                type: v6.Shader,
                enabled: true,
                url: value.url,
                uniforms: value.uniforms,
              },
            ],
          },
          arg1,
        ),
      );
    default:
      throw Error(`Unknown shader placement: ${value2}`);
  }
}

function u9n(arg1, arg2, arg3, arg4) {
  let result = arg1.scenegraph.beginUpdate();
  if (result == null) return false;
  try {
    for (let value of arg4) {
      let value2 = arg2.placement ?? tH.Fill;
      switch (value2) {
        case tH.Fill: {
          let items = [...(value.properties.fills ?? [])],
            result2 = items.findLastIndex((arg12) => arg12.type === T6.Shader);
          items[result2 < 0 ? items.length : result2] = arg3;
          result.update(value, {
            fills: items,
          });
          break;
        }
        case tH.Effect: {
          if (arg3.type !== T6.Shader) throw Error(`Expected a shader fill`);
          let items = [...(value.properties.effects ?? [])],
            result2 = items.findLastIndex((arg12) => arg12.type === v6.Shader);
          items[result2 < 0 ? items.length : result2] = {
            type: v6.Shader,
            enabled: true,
            url: arg3.url,
            uniforms: arg3.uniforms,
          };
          result.update(value, {
            effects: items,
          });
          break;
        }
        default:
          throw Error(`Unknown shader placement: ${value2}`);
      }
    }
    arg1.scenegraph.commitBlock(result, {
      undo: true,
    });
    return true;
  } catch (error) {
    throw (arg1.scenegraph.rollbackBlock(result), error);
  }
}

async function d9n(arg1, arg2) {
  let activePage = arg1.activePage,
    centerX = arg1.camera.centerX,
    centerY = arg1.camera.centerY,
    value = await fetch(`${XO()}${arg2.exampleFile}`);
  if (!value.ok) throw Error(`Failed to load ${arg2.name}: HTTP ${value.status}`);
  let value2 = await value.json(),
    value3 = Array.isArray(value2) ? value2[arg2.exampleIndex ?? 0] : void 0;
  if (typeof value3 != `object` || !value3) throw Error(`Invalid shader example`);
  let value4 = new Map(),
    handleAction = (arg12) => {
      typeof arg12 == `string` && o9n(arg12)
        ? value4.set(arg12, ``)
        : Array.isArray(arg12)
          ? arg12.forEach(handleAction)
          : typeof arg12 == `object` && arg12 && Object.values(arg12).forEach(handleAction);
    };
  handleAction(value3);
  for (let value7 of value4.keys()) {
    let value8 = await iH(value7, value7.endsWith(`.glsl`) ? `shader` : `image`);
    if (value8 == null) return false;
    value4.set(value7, value8);
  }
  let handleAction2 = (arg12) =>
      typeof arg12 == `string`
        ? (value4.get(arg12) ?? arg12)
        : Array.isArray(arg12)
          ? arg12.map(handleAction2)
          : typeof arg12 == `object` && arg12
            ? Object.fromEntries(
                Object.entries(arg12).map(([value7, value8]) => [value7, handleAction2(value8)]),
              )
            : arg12,
    result = handleAction2(value3),
    handleAction3 = (arg12) => {
      arg12.id = SceneGraph.createUniqueID();
      Array.isArray(arg12.children) && arg12.children.forEach(handleAction3);
    };
  if ((handleAction3(result), activePage.destroyed)) return false;
  let value5 =
      arg1.selectionManager.findFrameForPosition(centerX, centerY, activePage, void 0) ?? activePage,
    result2 = value5.worldToLocal(centerX, centerY),
    result3 = arg1.scenegraph.beginUpdate();
  if (result3 == null) return false;
  let value6;
  try {
    let items = [],
      result4 = arg1.fileManager
        .insertNodes(
          result3,
          value5,
          void 0,
          [
            {
              ...result,
              name: arg2.name,
              x: result2.x - arg2.width / 2,
              y: result2.y - arg2.height / 2,
            },
          ],
          (arg12) => items.push(arg12),
        )
        .find((item) => item.id === result.id);
    if (!result4 || items.length > 0) throw Error(`Invalid shader example: ${items.join(`; `)}`);
    value6 = result4;
    arg1.scenegraph.commitBlock(result3, {
      undo: true,
    });
  } catch (error) {
    throw (arg1.scenegraph.rollbackBlock(result3), error);
  }
  arg1.trackCreatedNodes([value6], `goodies`);
  arg1.selectionManager.selectNode(value6);
  return true;
}

async function f9n(arg1, arg2) {
  let activePage = arg1.activePage,
    centerX = arg1.camera.centerX,
    centerY = arg1.camera.centerY,
    value,
    value2;
  switch (arg2.kind) {
    case `script`: {
      let value7 = await iH(arg2.scriptFile, `script`);
      if (value7 == null) return false;
      value = `script`;
      value2 = {
        clip: arg2.clip ?? false,
        scriptUri: value7,
        scriptInputs: arg2.inputs,
      };
      break;
    }
    case `shader`: {
      let result4 = Array.from(arg1.selectionManager.selectedNodes),
        value7 = arg2.placement === tH.Effect ? J.effects : J.fills,
        result5 = result4.filter((item) => item.supportsProperty(value7));
      if (result5.length === 0 && arg2.exampleFile) return d9n(arg1, arg2);
      let value8 = await c9n(arg2);
      if (value8 == null) return false;
      if (result5.length > 0) {
        if (!u9n(arg1, arg2, value8, result5)) return false;
        let value10 = result4.length - result5.length;
        Qj.success(
          j4().formatMessage(
            {
              id: `goodies.toast.applied`,
              defaultMessage: `Applied {name} to {count, plural, one {# layer} other {# layers}}{skipped, plural, =0 {} other { — # skipped}}`,
            },
            {
              name: arg2.name,
              count: result5.length,
              skipped: value10,
            },
          ),
        );
        return true;
      }
      value = `frame`;
      let value9 = arg2.placement ?? tH.Fill;
      switch (value9) {
        case tH.Fill:
          value2 = {
            layoutMode: z6.None,
            fills: [value8],
          };
          break;
        case tH.Effect:
          value2 = {
            layoutMode: z6.None,
            fills: [
              {
                type: T6.Color,
                enabled: true,
                color: `#ffffff`,
              },
            ],
            effects: [
              {
                type: v6.Shader,
                enabled: true,
                url: value8.url,
                uniforms: value8.uniforms,
              },
            ],
          };
          break;
        default:
          throw Error(`Unknown shader placement: ${value9}`);
      }
      break;
    }
    default: {
      let value7 = arg2;
      insertLogger.error(`Unknown goodie kind:`, value7);
      return false;
    }
  }
  if (activePage.destroyed) return false;
  let value3 =
      arg1.selectionManager.findFrameForPosition(centerX, centerY, activePage, void 0) ?? activePage,
    result = value3.worldToLocal(centerX, centerY),
    value4 = result.x - arg2.width / 2,
    value5 = result.y - arg2.height / 2,
    result2 = arg1.scenegraph.beginUpdate();
  if (result2 == null) return false;
  let value6;
  arg2.kind === `shader` &&
    arg2.cornerRadius &&
    (value6 = [arg2.cornerRadius, arg2.cornerRadius, arg2.cornerRadius, arg2.cornerRadius]);
  let result3 = arg1.scenegraph.createAndInsertNode(
    result2,
    void 0,
    value,
    lb(value, {
      name: arg2.name,
      x: value4,
      y: value5,
      width: arg2.width,
      height: arg2.height,
      cornerRadius: value6,
      ...value2,
    }),
    value3,
  );
  arg1.scenegraph.commitBlock(result2, {
    undo: true,
  });
  arg1.trackCreatedNodes([result3], `goodies`);
  arg1.selectionManager.selectNode(result3);
  return true;
}

export { c9n, f9n, l9n };
