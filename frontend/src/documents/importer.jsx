import {
  Be,
  Fi,
  FigmaPagePicker,
  IpcSingleton,
  Le,
  Logger,
  Mu,
  Qj,
  React,
  VP,
  g5,
  i1,
  j4,
  nmt,
  tmt,
  zi,
} from "../runtime.js";

var importerLogger2 = new Logger(`editor:importer`);
async function ign(arg1) {
  let value;
  try {
    value = await IpcSingleton.getIPC().request(
      `pick-files`,
      {
        title: j4().formatMessage({
          id: `import.picker.title`,
          defaultMessage: `Import Image, SVG or Figma`,
        }),
        filters: [
          {
            name: j4().formatMessage({
              id: `import.picker.imagesAndFigma`,
              defaultMessage: `Images & Figma`,
              description: `File type filter in the import file picker`,
            }),
            extensions: [`png`, `jpg`, `jpeg`, `webp`, `gif`, `bmp`, `ico`, `svg`, `fig`],
          },
          {
            name: j4().formatMessage({
              id: `import.picker.allFiles`,
              defaultMessage: `All Files`,
              description: `File type filter in the import file picker`,
            }),
            extensions: [`*`],
          },
        ],
        multiple: true,
      },
      -1,
    );
  } catch (error) {
    importerLogger2.error(`Failed to pick files to import:`, error);
    Mu(error);
    Qj.error(
      j4().formatMessage({
        id: `import.drop.readFailed`,
        defaultMessage: `Failed to read the selected files.`,
      }),
    );
    return;
  }
  if (value.length === 0) return;
  let value2 = new DataTransfer();
  for (let value3 of value) {
    let text = ``;
    (0, i1.extname)(value3.name).toLowerCase() === `.svg` && (text = `image/svg+xml`);
    value2.items.add(
      new File([value3.contents], value3.name, {
        type: text,
      }),
    );
  }
  await agn(arg1, value2.files, null, arg1.camera.centerX, arg1.camera.centerY);
}

async function agn(arg1, arg2, arg3, arg4, arg5) {
  let value, value2;
  if (arg3)
    for (let value3 of arg3)
      value3.type === `text/uri-list`
        ? (value = lgn(value3))
        : value3.type === `text/html` && (value2 = lgn(value3));
  let activePage = arg1.activePage,
    items = [];
  try {
    if (arg2) for (let value3 of arg2) await ogn(items, arg1, value3, null);
    if (items.length === 0 && (value || value2)) {
      let { localUris, remoteUrls, fromImageMarkup } = ugn((await value) ?? ``, (await value2) ?? ``);
      for (let value3 of localUris) {
        let value4 = await IpcSingleton.getIPC().request(`import-uri`, {
            uri: value3,
            kind: `image`,
          }),
          result2 = zi(Fi.from(value4.fileURI)),
          result3 = (0, i1.extname)(result2).toLowerCase();
        await ogn(
          items,
          arg1,
          new File([value4.fileContents], result2, {
            type: result3 === `.svg` ? `image/svg+xml` : `application/octet-stream`,
          }),
          value4.fileURI,
        );
      }
      for (let value3 of remoteUrls) {
        let value4 = await dgn(value3);
        value4
          ? await ogn(items, arg1, value4, null)
          : fromImageMarkup &&
            Qj.error(
              j4().formatMessage({
                id: `import.drop.urlFailed`,
                defaultMessage: `Unable to import image from URL`,
              }),
            );
      }
    }
  } catch (error) {
    sgn(error);
    return;
  }
  if (items.length === 0 || activePage.destroyed) return;
  let result = arg1.scenegraph.beginUpdate();
  if (result)
    try {
      let result2 = arg1.selectionManager.findFrameForPosition(arg4, arg5, activePage, void 0),
        result3 = tmt(result, arg1, activePage, items),
        nodes = result3.nodes,
        pages = result3.pages;
      arg1.scenegraph.updateLayout();
      let result4 = g5.calculateCombinedBoundsFromArray(nodes);
      if (result4) {
        let value3 = arg4 - result4.centerX,
          value4 = arg5 - result4.centerY;
        for (let value5 of nodes) {
          if (value5.parent && !value5.parent.isPage) continue;
          let result5 = value5.getWorldMatrix().clone();
          result5.translate(value3, value4);
          result2 && result.changeParent(value5, result2);
          value5.setWorldTransform(result, result5);
        }
      }
      arg1.scenegraph.commitBlock(result, {
        undo: true,
      });
      arg1.activePage === activePage &&
        (arg1.selectionManager.setSelection(new Set(nodes)),
        pages.length !== 0 && arg1.setActivePage(pages[0]));
    } catch (error) {
      arg1.scenegraph.rollbackBlock(result);
      sgn(error);
    }
}

async function ogn(arg1, arg2, arg3, arg4) {
  let value = await nmt(arg2, arg3, arg4, FigmaPagePicker);
  value == null
    ? Qj.error(cgn((0, i1.basename)(arg3.name)))
    : value.type !== `cancelled` && arg1.push(value);
}

function sgn(arg1) {
  importerLogger2.error(`Failed to import file:`, arg1);
  Mu(arg1);
  Qj.error(
    j4().formatMessage({
      id: `import.drop.failed`,
      defaultMessage: `Failed to import files.`,
    }),
  );
}

function cgn(arg1) {
  return j4().formatMessage(
    {
      id: `import.drop.fileFailed`,
      defaultMessage: `Unable to import file: {name}`,
    },
    {
      name: arg1,
    },
  );
}

function lgn(arg1) {
  return new Promise((arg12) => arg1.getAsString((arg13) => arg12(arg13)));
}

function ugn(arg1, arg2) {
  let result = arg1
      .split(/\r?\n/)
      .map((item) => item.trim())
      .filter((item) => item !== `` && !item.startsWith(`#`)),
    result2 = result.filter((item) => !/^(https?|data):/i.test(item)),
    items = [];
  if (arg2) {
    let result3 = new DOMParser().parseFromString(arg2, `text/html`);
    for (let value of result3.querySelectorAll(`img`)) {
      let attribute = value.getAttribute(`src`);
      attribute && /^(https?:|data:)/i.test(attribute) && items.push(attribute);
    }
  }
  return {
    localUris: result2,
    remoteUrls: [
      ...new Set(items.length > 0 ? items : result.filter((item) => /^(https?|data):/i.test(item))),
    ],
    fromImageMarkup: items.length > 0,
  };
}

async function dgn(arg1) {
  if (arg1.startsWith(`data:`)) {
    let result = Le(arg1);
    if (!result) return;
    let value2 = Be(result.mime) || `png`;
    return new File([result.bytes], `image.${value2}`, {
      type: result.mime || `application/octet-stream`,
    });
  }
  let value;
  try {
    value = await IpcSingleton.getIPC().request(`fetch-remote-asset`, {
      url: arg1,
    });
  } catch (error) {
    importerLogger2.debug(`Remote asset import unavailable:`, arg1, error);
    return;
  }
  if (!value.success || !value.fileContents)
    importerLogger2.debug(`Remote asset import skipped:`, arg1, value.error);
  else
    return new File([value.fileContents], value.fileName ?? `image`, {
      type: value.mimeType ?? `application/octet-stream`,
    });
}

function fgn(arg1) {
  return arg1.name.toLowerCase().endsWith(`.pen`);
}

function pgn(arg1, arg2) {
  let handleAction = (arg12) => {
      let dataTransfer = arg12.dataTransfer;
      dataTransfer?.types.includes(`Files`) &&
        VP() == null &&
        (arg12.preventDefault(), arg12.stopPropagation(), (dataTransfer.dropEffect = `copy`));
    },
    handleAction2 = (arg12) => {
      let files = arg12.dataTransfer?.files;
      if (!files?.length || VP() != null) return;
      arg12.preventDefault();
      arg12.stopPropagation();
      let items = [],
        items2 = [];
      for (let value of files) arg2 && fgn(value) ? items2.push(value) : items.push(value);
      items.length > 0 && arg1(items);
      for (let value of items2) arg2?.(value);
    };
  document.addEventListener(`dragover`, handleAction, true);
  document.addEventListener(`drop`, handleAction2, true);
  return () => {
    document.removeEventListener(`dragover`, handleAction, true);
    document.removeEventListener(`drop`, handleAction2, true);
  };
}

function mgn() {
  let value,
    value2 = new Set();
  return {
    get: () => value,
    set: (arg1) => {
      if (value?.clearance !== arg1?.clearance) {
        value = arg1;
        for (let value3 of value2) value3();
      }
    },
    subscribe: (arg1) => (value2.add(arg1), () => value2.delete(arg1)),
  };
}

function hgn(arg1) {
  return React.useSyncExternalStore(arg1.subscribe, arg1.get);
}

export { agn, fgn, hgn, ign, mgn, pgn };
