import {
  De,
  FS,
  Gb,
  Gx,
  Logger,
  Ow,
  Q4,
  S5,
  Wx,
  Y4,
  _x,
  c4,
  d3,
  f3,
  frt,
  h3,
  iconSets,
  j4,
  q,
  q4,
  t6,
  vx,
  x5,
} from "../runtime.js";

var myt = 14;
function hyt(arg1, arg2, arg3) {
  let result = q.Path.MakeFromSVGString(arg1);
  if (!result) throw Error(`Failed to create empty path for missing icon`);
  let result2 = result.computeTightBounds();
  return {
    key: void 0,
    refcount: 1,
    path: result,
    bounds: new Q4(result2[0], result2[1], result2[2], result2[3]),
    width: arg2,
    height: arg3,
  };
}

var gyt = class {
  constructor(arg1) {
    this.manager = arg1;
    this.iconSetLookup = new Map();
    this.cache = new Map();
    this.paragraphBuilder = q.ParagraphBuilder.MakeFromFontCollection(
      {
        applyRoundingHack: false,
        textStyle: {},
      },
      this.manager.skiaRenderer.fontManager.builtInFontLibrary.fontCollection,
    );
    for (let value of iconSets.sets) {
      let options = {
        map: new Map(),
        list: value.icons,
        variableWeights: value.variableWeights,
      };
      for (let value2 of value.icons) options.map.set(value2.name, value2);
      for (let value2 of value.families) this.iconSetLookup.set(value2, options);
    }
    this._loadingPath = hyt(
      `M11 6c0 .55.45 1 1 1s1-.45 1-1V2c0-.55-.45-1-1-1s-1 .45-1 1V6Zm7.4-1.8-2.9 2.9c-.39.39-.39 1.02 0 1.41s1.02.39 1.41 0L19.8 5.6c.39-.39.39-1.02 0-1.41-.39-.39-1.02-.39-1.41 0ZM4.19 4.2c-.39.39-.39 1.02 0 1.41L7.1 8.5c.39.39 1.02.39 1.41 0s.39-1.02 0-1.41L5.6 4.19c-.39-.39-1.02-.39-1.41 0ZM22 11H18c-.55 0-1 .45-1 1s.45 1 1 1h4c.55 0 1-.45 1-1s-.45-1-1-1ZM6 11H2c-.55 0-1 .45-1 1s.45 1 1 1H6c.55 0 1-.45 1-1s-.45-1-1-1Zm9.49 4.49c-.39.39-.39 1.02 0 1.41l2.9 2.9c.39.39 1.02.39 1.41 0s.39-1.02 0-1.41l-2.9-2.9c-.39-.39-1.02-.39-1.41 0ZM7.1 15.5 4.2 18.4c-.39.39-.39 1.02 0 1.41s1.02.39 1.41 0L8.5 16.9c.39-.39.39-1.02 0-1.41s-1.02-.39-1.41 0ZM11 22c0 .55.45 1 1 1s1-.45 1-1V18c0-.55-.45-1-1-1s-1 .45-1 1v4Z`,
      24,
      24,
    );
    this._missingPath = hyt(
      `M23 12C23 5.92 18.08 1 12 1 5.92 1 1 5.92 1 12S5.92 23 12 23s11-4.92 11-11ZM9.89 6.55c-.81.48-1.43 1.23-1.74 2.12-.19.52.09 1.09.61 1.27.52.19 1.09-.09 1.27-.61.16-.44.47-.82.88-1.06.4-.24.88-.33 1.35-.25.46.08.89.33 1.19.69.3.36.47.82.47 1.29s-.37.96-1.05 1.42c-.32.21-.64.37-.89.48-.12.05-.22.09-.29.12-.03.01-.06.02-.07.03H11.6c-.52.18-.8.74-.63 1.27.18.52.74.8 1.27.63 0 0 0 0 0 0 .01 0 .01-.01.01-.01.01 0 .02 0 .04-.01.03-.01.07-.02.12-.04.09-.04.23-.09.38-.16.32-.14.75-.36 1.18-.65.82-.54 1.95-1.55 1.95-3.08 0-.94-.33-1.86-.94-2.58-.61-.72-1.45-1.21-2.38-1.37s-1.89.02-2.71.5ZM12.01 16H12c-.55 0-1 .45-1 1s.45 1 1 1h.01c.55 0 1-.45 1-1s-.45-1-1-1ZM21 12c0 4.97-4.03 9-9 9s-9-4.03-9-9c0-4.97 4.03-9 9-9s9 4.03 9 9Z`,
      24,
      24,
    );
  }
  lookupIconSet(arg1) {
    return this.iconSetLookup.get(arg1);
  }
  getMissingPath() {
    let _missingPath = this._missingPath;
    this.ref(_missingPath);
    return _missingPath;
  }
  isLoadingPath(arg1) {
    return arg1 === this._loadingPath;
  }
  getLoadingPath() {
    let _loadingPath = this._loadingPath;
    this.ref(_loadingPath);
    return _loadingPath;
  }
  requestFont(arg1, arg2) {
    if (arg1 != null && this.iconSetLookup.has(arg1)) {
      let fontManager = this.manager.skiaRenderer.fontManager,
        result = fontManager.matchFont(arg1, arg2, false);
      result != null &&
        fontManager.getFontStatus(result) === vx.NotLoaded &&
        fontManager.loadFont(result);
    }
  }
  getIconPath(arg1, arg2, arg3) {
    if (!arg1 || !arg2) return this.getMissingPath();
    let text = `${arg1.replace(/-/g, `\\-`)}-${arg2.replace(/-/g, `\\-`)}-${arg3}`,
      result = this.cache.get(text);
    if (!result) {
      let value = this.iconSetLookup.get(arg1)?.map.get(arg2);
      if (!value) return this.getMissingPath();
      let result2 = this.manager.skiaRenderer.fontManager.matchFont(arg1, arg3, false);
      if (!result2) return this.getMissingPath();
      let fontStatus = this.manager.skiaRenderer.fontManager.getFontStatus(result2);
      if (
        (fontStatus === vx.NotLoaded && this.manager.skiaRenderer.fontManager.loadFont(result2),
        fontStatus === vx.NotLoaded || fontStatus === vx.Loading)
      )
        return this.getLoadingPath();
      if (fontStatus !== vx.Loaded) return this.getMissingPath();
      let paragraphBuilder = this.paragraphBuilder;
      paragraphBuilder.reset();
      paragraphBuilder.pushStyle({
        fontFamilies: [result2.key],
        heightMultiplier: 1,
        halfLeading: true,
        fontSize: myt,
        fontVariations: [
          {
            axis: `wght`,
            value: arg3,
          },
        ],
      });
      paragraphBuilder.addText(
        value.codepoint == null ? value.name : String.fromCodePoint(value.codepoint),
      );
      let result3 = paragraphBuilder.build();
      result3.layout(9999999);
      let path = result3.getPath(),
        result4 = path.computeTightBounds(),
        maxIntrinsicWidth = result3.getMaxIntrinsicWidth(),
        height = result3.getHeight();
      result3.delete();
      result = {
        key: text,
        path,
        bounds: new Q4(result4[0], result4[1], result4[2], result4[3]),
        width: maxIntrinsicWidth,
        height,
        refcount: 0,
      };
      this.cache.set(text, result);
    }
    this.ref(result);
    return result;
  }
  destroy() {
    for (let value of this.cache.values()) value.path.delete();
    this.cache.clear();
    this._loadingPath.path.delete();
    this._missingPath.path.delete();
    this.paragraphBuilder.delete();
  }
  ref(arg1) {
    arg1.refcount++;
  }
  unref(arg1) {
    arg1.refcount--;
    arg1.refcount <= 0 && (arg1.key && this.cache.delete(arg1.key), arg1.path.delete());
  }
};
var imageGeneratorManagerLogger = new Logger(`pencil-editor:image-generator-manager`);
var _yt = class {
  constructor(arg1, arg2, arg3) {
    this.manager = arg1;
    this.ipc = arg2;
    this.sendAPIRequest = arg3;
  }
  generateImage(arg1, arg2) {
    return this.manager.pendingImages.start(c4.Generate, void 0, async (arg12) => {
      try {
        let { imageGeneratorProvider } = this.manager.config.data,
          { success, image, error } = await this.sendAPIRequest(`POST`, `generate-image`, {
            prompt: arg1,
            imageGeneratorProvider,
            organizationId: await this.manager.getCurrentOrganizationId(),
          });
        if (!success) {
          imageGeneratorManagerLogger.error(`Image generation failed:`, error);
          _x.error(
            j4().formatMessage({
              id: `images.toast.generateFailed`,
              defaultMessage: `Failed to generate image`,
            }),
          );
          return;
        }
        if (image == null) {
          imageGeneratorManagerLogger.error(`Image generation api returned no image`);
          _x.error(
            j4().formatMessage({
              id: `images.toast.generateFailed`,
              defaultMessage: `Failed to generate image`,
            }),
          );
          return;
        }
        this.manager.assetManager.replacePreviewBytes(arg12, De(image).buffer);
        let [{ fileURI: value }] = await this.ipc.request(`import-files`, [
          {
            kind: `image`,
            fileName: `generated.png`,
            fileContents: De(image).buffer,
          },
        ]);
        return value;
      } catch (error) {
        if (x5(error))
          return (
            this.manager.eventEmitter.emit(`imageGenerationLimitReached`, S5(error)),
            Y4({
              operation: q4.GenerateImage,
              prompt: arg1,
              source: arg2,
            })
          );
        imageGeneratorManagerLogger.error(`Image generation failed:`, error);
        _x.error(
          j4().formatMessage({
            id: `images.toast.generateFailed`,
            defaultMessage: `Failed to generate image`,
          }),
        );
      }
    }).url;
  }
  getStockImage(arg1, arg2) {
    return this.manager.pendingImages.start(c4.Generate, void 0, async (arg12) => {
      try {
        let { success, image, error } = await this.sendAPIRequest(`POST`, `get-stock-image`, {
          prompt: arg2,
        });
        if (!success) {
          imageGeneratorManagerLogger.error(`Fetching stock image failed:`, error);
          _x.error(
            j4().formatMessage({
              id: `images.toast.stockImageFailed`,
              defaultMessage: `Failed to get stock image`,
            }),
          );
          return;
        }
        if (image == null) {
          imageGeneratorManagerLogger.error(`Stock image api returned no image`);
          _x.error(
            j4().formatMessage({
              id: `images.toast.stockImageFailed`,
              defaultMessage: `Failed to get stock image`,
            }),
          );
          return;
        }
        let result = this.manager.scenegraph.beginUpdate();
        result != null &&
          (result.update(arg1, {
            metadata: {
              type: `unsplash`,
              username: image.attribution?.username,
              link: image.attribution?.link,
              author: image.attribution?.name,
            },
          }),
          this.manager.scenegraph.commitBlock(result, {
            undo: false,
          }));
        return image.url;
      } catch (error) {
        imageGeneratorManagerLogger.error(`Fetching stock image failed:`, error);
        _x.error(
          j4().formatMessage({
            id: `images.toast.stockImageFailed`,
            defaultMessage: `Failed to get stock image`,
          }),
        );
      }
    }).url;
  }
};
function vyt(arg1, arg2, arg3) {
  arg3.length = 0;
  let items = [arg1.minX, arg1.minY],
    items2 = [arg1.maxX, arg1.maxY],
    items3 = [arg2.minX, arg2.minY],
    items4 = [arg2.maxX, arg2.maxY];
  for (let number = 0; number < 2; number++) {
    let value = +(number === 0),
      value2 = Math.max(items[value], items3[value]) <= Math.min(items2[value], items4[value]),
      value3 = (items[value] + items2[value]) / 2,
      result = d3(items3[value], value3, items4[value]);
    items2[number] <= items3[number]
      ? tw(arg3, number, items2[number], items3[number], value3, result)
      : items4[number] <= items[number]
        ? tw(arg3, number, items[number], items4[number], value3, result)
        : value2 &&
          (tw(arg3, number, items[number], items3[number], value3, result),
          tw(arg3, number, items2[number], items4[number], value3, result));
  }
}

var yyt = 0.005;
function tw(arg1, arg2, arg3, arg4, arg5, arg6) {
  if (!f3(arg3, arg4, yyt)) {
    let value = +(arg2 === 0),
      items = [0, 0],
      items2 = [0, 0],
      items3 = [0, 0];
    items[arg2] = arg3;
    items[value] = arg5;
    items2[arg2] = arg4;
    items2[value] = arg5;
    items3[arg2] = arg4;
    items3[value] = arg6;
    arg1.push({
      axis: arg2,
      start: items,
      end: items2,
      extensionEnd: items3,
    });
  }
}

var byt = class {
  constructor(arg1) {
    this.measurements = [];
    this.active = false;
    this.sourceBounds = new Q4();
    this.targetBounds = new Q4();
    this.labels = [];
    this.fontsChanged = () => {
      let value = false;
      for (let value2 of this.labels)
        value2.container.onFontsChanged() && (value2.container.performLayout(), (value = true));
      value && this.manager.requestFrame();
    };
    this.manager = arg1;
    this.manager.skiaRenderer.fontManager.events.on(`fontsChanged`, this.fontsChanged);
  }
  ensureLabel(arg1) {
    arg1 >= this.labels.length && this.labels.push(this.createLabel());
    return this.labels[arg1];
  }
  createLabel() {
    let value = new Gx(this.manager.skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 12,
      },
      fontFamily: `Inter`,
      fontWeight: `500`,
      color: `#ffffff`,
      textAlign: `center`,
      content: ``,
    });
    return {
      container: new Wx({
        padding: [1, 4, 1, 4],
        backgroundColor: t6(Gb.SNAP),
        cornerRadius: 3,
        children: [value],
      }),
      text: value,
    };
  }
  shouldMeasure() {
    let manager = this.manager;
    return (
      manager.input?.modifiers.alt === true &&
      manager.activeTool === `move` &&
      manager.selectionManager.selectedNodes.size > 0
    );
  }
  update() {
    let manager = this.manager;
    if (((this.measurements.length = 0), (this.active = false), this.shouldMeasure())) {
      manager.scenegraph.updateLayout();
      let state = manager.stateManager.state;
      if (state instanceof frt) {
        if (state.duplicating) {
          state.copyOriginalBounds(this.sourceBounds);
          let worldspaceBounds = manager.selectionManager.getWorldspaceBounds();
          Number.isFinite(this.sourceBounds.minX) &&
            worldspaceBounds != null &&
            (this.targetBounds.copyFrom(worldspaceBounds), (this.active = true));
        }
      } else if (state instanceof FS) {
        let highlightedNode = manager.highlightedNode;
        if (
          highlightedNode != null &&
          !highlightedNode.destroyed &&
          !manager.selectionManager.selectedNodes.has(highlightedNode)
        ) {
          let worldspaceBounds = manager.selectionManager.getWorldspaceBounds();
          worldspaceBounds != null &&
            (this.sourceBounds.copyFrom(worldspaceBounds),
            this.targetBounds.copyFrom(highlightedNode.getWorldBounds()),
            (this.active = true));
        }
      }
    }
    this.active && vyt(this.sourceBounds, this.targetBounds, this.measurements);
    for (let number = 0; number < this.measurements.length; number++) {
      let value = this.measurements[number],
        result = this.ensureLabel(number),
        result2 = Math.abs(value.end[value.axis] - value.start[value.axis]),
        result3 = String(Math.round(result2 * 100) / 100);
      result.text.props.content !== result3 &&
        ((result.text.props.content = result3),
        (result.text.dirtyParagraph = true),
        result.container.performLayout());
    }
  }
  render(arg1, arg2) {
    if (!this.active) return;
    let camera = this.manager.camera,
      paint = new q.Paint();
    paint.setAntiAlias(true);
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setStrokeWidth(1);
    paint.setColor(Gb.SNAP);
    let result = q.PathEffect.MakeDash([3, 3]);
    Syt(arg2, camera, this.sourceBounds, paint);
    Syt(arg2, camera, this.targetBounds, paint);
    for (let number = 0; number < this.measurements.length; number++) {
      let value = this.measurements[number],
        value2 = this.labels[number],
        nodeBounds = value2.container.getNodeBounds(),
        axis = value.axis,
        value3 = +(axis === 0),
        result2 = xyt(camera, value.start),
        result3 = xyt(camera, value.end),
        result4 = xyt(camera, value.extensionEnd),
        items = [nodeBounds.width, nodeBounds.height],
        items2 = [0, 0];
      result2[axis] = Math.round(result2[axis]) + 0.5;
      result2[value3] = Math.round(result2[value3]) + 0.5;
      result3[axis] = Math.round(result3[axis]) + 0.5;
      result3[value3] = result2[value3];
      result4[axis] = result3[axis];
      let result5 = h3(result2[axis], result3[axis], 0.5);
      items2[axis] = Math.round(result5 - items[axis] / 2);
      items2[value3] = Math.round(result2[value3] + 4);
      arg2.drawLine(result2[0], result2[1], result3[0], result3[1], paint);
      value.extensionEnd[value3] !== value.end[value3] &&
        (paint.setPathEffect(result),
        arg2.drawLine(result3[0], result3[1], result4[0], result4[1], paint),
        paint.setPathEffect(void 0));
      arg2.save();
      arg2.translate(items2[0], items2[1]);
      value2.container.render(arg1, arg2, Ow.Canvas);
      arg2.restore();
    }
    result.delete();
    paint.delete();
  }
  destroy() {
    this.manager.skiaRenderer.fontManager.events.off(`fontsChanged`, this.fontsChanged);
    for (let value of this.labels) value.container.destroy();
    this.labels.length = 0;
  }
};
function xyt(arg1, arg2) {
  return [(arg2[0] - arg1.renderBounds.left) * arg1.zoom, (arg2[1] - arg1.renderBounds.top) * arg1.zoom];
}

function Syt(arg1, arg2, arg3, arg4) {
  let result = arg2.toScreen(arg3.minX, arg3.minY),
    result2 = arg2.toScreen(arg3.maxX, arg3.maxY),
    value = Math.round(result.x) + 0.5,
    value2 = Math.round(result.y) + 0.5,
    value3 = Math.round(result2.x) - 0.5,
    value4 = Math.round(result2.y) - 0.5;
  arg1.drawRect4f(value, value2, value3, value4, arg4);
}

export { _yt, byt, gyt };
