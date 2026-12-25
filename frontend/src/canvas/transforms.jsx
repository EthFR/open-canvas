import {
  B6,
  Ba,
  C6,
  FBe,
  FS,
  IBe,
  J4,
  LBe,
  Logger,
  Ma,
  PBe,
  R6,
  RBe,
  Rbt,
  TextNode,
  Ub,
  V$e,
  VS,
  Va,
  Wb,
  Wr,
  X4,
  Y4,
  Z4,
  _x,
  bKe,
  c4,
  defineExports,
  e4,
  e8,
  fb,
  gUe,
  hUe,
  j4,
  jBe,
  q,
  q4,
  rtt,
  v2,
  v6,
  w6,
  y4,
  y5,
  yKe,
  za,
} from "../runtime.js";

var rotatingStateLogger = new Logger(`pencil-editor:rotating-state`);
var iet = (15 * Math.PI) / 180;
var aet = class {
  constructor(arg1, arg2, arg3, arg4, arg5) {
    this.rotationCenter = new C6(0, 0);
    this.startAngle = 0;
    this.snapReferenceRotation = 0;
    this.initialWorldMatrices = new Map();
    this.rotation = new w6();
    this.rotated = new w6();
    this.sceneManager = arg1;
    this.startPointScreenSpace = arg2.clone();
    this.dirX = arg3;
    this.dirY = arg4;
    this.cursorAngle = arg5;
    this.updateBatch = arg1.scenegraph.createUpdateBatch();
  }
  onEnter() {
    rotatingStateLogger.debug(`Entering Rotating State`);
    let sceneManager = this.sceneManager,
      worldspaceBounds = sceneManager.selectionManager.getWorldspaceBounds();
    if (!worldspaceBounds) {
      sceneManager.stateManager.transitionTo(new FS(sceneManager));
      return;
    }
    this.rotationCenter = new C6(
      worldspaceBounds.x + worldspaceBounds.width / 2,
      worldspaceBounds.y + worldspaceBounds.height / 2,
    );
    let result = this.sceneManager.camera.toWorld(
      this.startPointScreenSpace.x,
      this.startPointScreenSpace.y,
    );
    this.startAngle = Math.atan2(result.y - this.rotationCenter.y, result.x - this.rotationCenter.x);
    let value = sceneManager.selectionManager.selectedNodes.size === 1;
    this.snapReferenceRotation = 0;
    this.initialWorldMatrices.clear();
    for (let value2 of sceneManager.selectionManager.selectedNodes) {
      let result3 = value2.getWorldMatrix().clone();
      this.initialWorldMatrices.set(value2, result3);
      value && (this.snapReferenceRotation = e8(result3).rotation);
    }
    let result2 = y5(`rotate`, this.dirX, this.dirY, this.cursorAngle);
    sceneManager.setCursor(result2);
  }
  onExit() {
    this.updateBatch.end();
    this.sceneManager.setCursor(`default`);
  }
  onPointerDown() {}
  onPointerMove(arg1) {
    if (!this.sceneManager.input) return;
    let sceneManager = this.sceneManager,
      worldMouse = this.sceneManager.input.worldMouse,
      value =
        Math.atan2(worldMouse.y - this.rotationCenter.y, worldMouse.x - this.rotationCenter.x) -
        this.startAngle;
    if (arg1.shiftKey) {
      let value2 = this.snapReferenceRotation + value;
      value = Math.round(value2 / iet) * iet - this.snapReferenceRotation;
    }
    this.rotation
      .identity()
      .translate(-this.rotationCenter.x, -this.rotationCenter.y)
      .rotate(value)
      .translate(this.rotationCenter.x, this.rotationCenter.y);
    for (let [value2, value3] of this.initialWorldMatrices)
      (this.rotated.copyFrom(value3).prepend(this.rotation),
        value2.setWorldTransform(this.updateBatch, this.rotated));
    let result = y5(`rotate`, this.dirX, this.dirY, this.cursorAngle + value);
    sceneManager.setCursor(result);
  }
  onPointerUp() {
    this.sceneManager.stateManager.transitionTo(new FS(this.sceneManager));
  }
  render() {}
};
var oet = ``;
var set = /\uE000([^\uE000]+)\uE000/g;
function b5(arg1) {
  return `${oet}${arg1}${oet}`;
}

var cet = class {
  constructor(arg1) {
    this.manager = arg1;
    this.messages = new Set();
    this.pendingLayoutsToValidate = new Set();
    this.processedNodes = new Set();
    this.invalidProperties = new Set();
  }
  queueLayoutValidation(arg1) {
    arg1.isPage || arg1.type === `root` || this.pendingLayoutsToValidate.add(arg1);
  }
  reportInvalidProperty(arg1) {
    this.invalidProperties.add(arg1);
  }
  reportWarning(arg1) {
    this.messages.add(arg1);
  }
  processPendingValidation(arg1) {
    if (this.processedNodes.has(arg1)) return;
    this.processedNodes.add(arg1);
    arg1.isInLayout() ||
      (arg1.properties.resolved.horizontalSizing !== B6.FillContainer &&
        arg1.properties.resolved.verticalSizing !== B6.FillContainer) ||
      this.messages.add(
        `Node '${b5(arg1.id)}' has 'fill_container' sizing but is not inside a flexbox layout. Make sure parent has 'layout' property set.`,
      );
    arg1.hasLayout() ||
      (arg1.properties.resolved.horizontalSizing !== B6.FitContent &&
        arg1.properties.resolved.verticalSizing !== B6.FitContent) ||
      (arg1 instanceof TextNode
        ? this.messages.add(
            `Text '${b5(arg1.id)}' can't use 'fit_content' sizing. Use textGrowth 'auto' to size text to its content.`,
          )
        : this.messages.add(
            `Node '${b5(arg1.id)}' has 'fit_content' sizing but does not have flexbox layout enabled. Set 'layout' property to enable layout.`,
          ));
    let direction = arg1.layout.direction;
    direction != null &&
      (this.validateFitContent(arg1, R6.Vertical, direction),
      this.validateFitContent(arg1, R6.Horizontal, direction));
    for (let value of arg1.children) this.processPendingValidation(value);
  }
  validateFitContent(arg1, arg2, arg3) {
    if (arg1.layout.sizingBehavior[arg2] !== B6.FitContent) return;
    let value, value2;
    switch (arg2) {
      case R6.Horizontal:
        ((value = `horizontal`), (value2 = arg1.properties.resolved.width));
        break;
      case R6.Vertical:
        ((value = `vertical`), (value2 = arg1.properties.resolved.height));
        break;
      default:
        throw Error(`Unhandled axis: ${arg2}`);
    }
    let number = 0,
      number2 = 0;
    for (let value3 of arg1.children)
      value3.layout.affectsLayout() &&
        (value3.layout.sizingBehavior[arg2] === B6.FillContainer ? number2++ : number++);
    number === 0
      ? value2 <= 0 &&
        this.messages.add(
          `Collapsed size: node '${b5(arg1.id)}' uses 'fit_content' on the ${value} axis, but no visible, non-absolute child has its own ${value} size, so it collapses to zero. Give such a child its own size, or the node a fixed size or a fallback like fit_content(100).`,
        )
      : arg3 === arg2 &&
        number2 !== 0 &&
        this.messages.add(
          `Collapsed size: the 'fill_container' children of node '${b5(arg1.id)}' get no ${value} space, because it uses 'fit_content' and is only as big as its other children. Give the node a fixed size, or those children their own size.`,
        );
  }
  validateInputProperties(arg1, arg2, arg3) {
    switch (
      (arg1.isInLayout() &&
        (typeof arg2.x == `number` || typeof arg2.y == `number`) &&
        this.messages.add(
          `Properties 'x' and 'y' are ignored on node '${b5(arg1.id)}' because it is inside a flexbox layout.`,
        ),
      arg1.type)
    ) {
      case `text`: {
        arg2 = arg2;
        let fills = arg1.properties.resolved.fills;
        if (
          ((fills == null || fills.length === 0) &&
            this.messages.add(
              `Node '${b5(arg1.id)}' has no 'fill' set, so the text is invisible. Set a 'fill' to make the text visible.`,
            ),
          arg2.fontFamily && arg1 instanceof TextNode)
        ) {
          let fontFamily = arg1.properties.resolved.fontFamily;
          this.manager.skiaRenderer.fontManager.getFontForFamily(fontFamily) ||
            this.messages.add(
              `Font family '${arg2.fontFamily}'${arg2.fontFamily === fontFamily ? `` : ` (aka '${fontFamily}')`} on node '${b5(arg1.id)}' is invalid.`,
            );
        }
        break;
      }
      case `icon`:
        if (
          ((arg2 = arg2),
          (arg2.library || arg2.icon) &&
            arg1.properties.resolved.iconFontFamily &&
            arg1.properties.resolved.iconFontName)
        ) {
          let result = this.manager.iconManager.lookupIconSet(arg1.properties.resolved.iconFontFamily);
          result
            ? result.map.get(arg1.properties.resolved.iconFontName) ||
              this.messages.add(
                `Icon '${arg1.properties.resolved.iconFontName}' on node '${b5(arg1.id)}' was not found in the '${arg1.properties.resolved.iconFontFamily}' icon set.`,
              )
            : this.messages.add(
                `Icon set '${arg1.properties.resolved.iconFontFamily}' on node '${b5(arg1.id)}' was not found.`,
              );
        }
    }
    arg3
      ? this.queueLayoutValidation(arg1)
      : ((arg2 = arg2), (arg2.width || arg2.height || arg2.layout) && this.queueLayoutValidation(arg1));
  }
  result(arg1) {
    this.manager.scenegraph.updateLayout();
    for (let value2 of this.pendingLayoutsToValidate) this.processPendingValidation(value2);
    if (this.messages.size === 0 && this.invalidProperties.size === 0) return;
    let value = new Map();
    if (arg1) for (let [value2, value3] of arg1) typeof value3 == `string` && value.set(value3, value2);
    let text = `## issues detected:
`;
    this.invalidProperties.size !== 0 &&
      (text += `- These properties were ignored because the node's type doesn't have them: ${[...this.invalidProperties].sort().join(`, `)}. The rest of the call was applied.\n`);
    for (let value2 of this.messages) text += `- ${value2}\n`;
    text += `

Review these issues and attempt to resolve them in subsequent calls.`;
    return text.replace(set, (arg12, arg2) => value.get(arg2) ?? arg2);
  }
};
function x5(arg1) {
  return arg1 instanceof V$e && arg1.status === 402;
}

function S5(arg1) {
  let options = {};
  try {
    options = JSON.parse(arg1.body);
  } catch {}
  return {
    allowed: false,
    featureKey: typeof options.featureKey == `string` ? options.featureKey : void 0,
    limit: typeof options.limit == `number` ? options.limit : void 0,
    upgradeUrl: typeof options.upgradeUrl == `string` ? options.upgradeUrl : void 0,
    organizationId: typeof options.organizationId == `string` ? options.organizationId : void 0,
  };
}

function C5(arg1, arg2) {
  let value = arg1,
    number = 2;
  for (; arg2(value); ) value = `${arg1}-${number++}`;
  return value;
}

function w5(arg1) {
  let result = arg1.match(/-[0-9]+$/);
  return result ? arg1.substring(0, result.index) : arg1;
}

function uet(arg1, arg2, value = true) {
  return (value ? arg1.toLowerCase() : arg1).endsWith(value ? arg2.toLowerCase() : arg2)
    ? arg1.substring(0, arg1.length - arg2.length)
    : arg1;
}

function det(arg1) {
  switch (arg1.key) {
    case `Shift`:
    case `Control`:
    case `Alt`:
    case `Meta`:
      return true;
    default:
      return false;
  }
}

function T5() {
  return (
    document.activeElement instanceof Node &&
    (document.activeElement.nodeName === `INPUT` ||
      document.activeElement.nodeName === `TEXTAREA` ||
      document.activeElement.getAttribute(`contenteditable`) === `true` ||
      document.activeElement.getAttribute(`role`) === `option`)
  );
}

function fet(arg1) {
  let number = 0x811c9dc5;
  for (let number2 = 0; number2 < arg1.length; number2++)
    ((number ^= arg1[number2]), (number = Math.imul(number, 16777619)));
  return number >>> 0;
}

var imageTransformManagerLogger = new Logger(`pencil-editor:image-transform-manager`);
var D5 = (function (arg1) {
  arg1[(arg1.KeepFrames = 0)] = `KeepFrames`;
  arg1[(arg1.DeleteFrames = 1)] = `DeleteFrames`;
  return arg1;
})({});
var O5 = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `ImageTransformError`;
  }
};
var k5 = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `ImageTransformValidationError`;
  }
};
var pet = class {
  constructor(arg1, arg2, arg3) {
    this.manager = arg1;
    this.ipc = arg2;
    this.sendApiRequest = arg3;
    this.nextId = 0;
    this.pendingRequests = new Map();
  }
  transformSource(arg1) {
    let result = this.manager.generations.shownImageUrl(arg1);
    if (result == null) throw new O5(`There's no image to transform yet.`);
    return result;
  }
  removeBackground(arg1) {
    if (this.manager.scenegraph.isReadonly) throw new O5(`Document is readonly.`);
    arg1 = this.transformSource(arg1);
    let result = this.manager.pendingImages.start(c4.Generate, void 0, async (arg12) => {
      try {
        let { bytes, mimeType } = await this.loadAndValidateSourceAsset(arg1, `remove-background`);
        this.manager.assetManager.replacePreviewBytes(result, bytes);
        let value = await (
            await this.transformAsset({
              operation: `remove-background`,
              mimeType,
              assetBytes: bytes,
            })
          ).arrayBuffer(),
          [{ fileURI: value2 }] = await this.ipc.request(`import-files`, [
            {
              kind: `image`,
              fileName: `generated.${Wr(new Uint8Array(value))?.ext ?? `webp`}`,
              fileContents: value,
            },
          ]);
        this.manager.assetManager.replacePreviewBytes(arg12, value);
        return value2;
      } catch (error) {
        if (x5(error))
          return (
            this.manager.eventEmitter.emit(`imageGenerationLimitReached`, S5(error)),
            Y4({
              operation: q4.RemoveBackground,
              source: arg1,
            })
          );
        if (error instanceof k5) {
          _x.error(error.message);
          return;
        }
        imageTransformManagerLogger.error(`Background removal failed:`, error);
        _x.error(
          j4().formatMessage({
            id: `images.toast.removeBackgroundFailed`,
            defaultMessage: `Failed to remove image background`,
          }),
        );
      }
    });
    return result.url;
  }
  replaceBackground(arg1, arg2) {
    if (this.manager.scenegraph.isReadonly) throw new O5(`Document is readonly.`);
    arg1 = this.transformSource(arg1);
    let result = this.manager.pendingImages.start(c4.Generate, void 0, async (arg12) => {
      try {
        let { bytes, mimeType } = await this.loadAndValidateSourceAsset(arg1, `replace-background`);
        this.manager.assetManager.replacePreviewBytes(result, bytes);
        let value = await (
            await this.transformAsset({
              operation: `replace-background`,
              mimeType,
              assetBytes: bytes,
              prompt: arg2,
            })
          ).arrayBuffer(),
          [{ fileURI: value2 }] = await this.ipc.request(`import-files`, [
            {
              kind: `image`,
              fileName: `generated.webp`,
              fileContents: value,
            },
          ]);
        this.manager.assetManager.replacePreviewBytes(arg12, value);
        return value2;
      } catch (error) {
        if (x5(error))
          return (
            this.manager.eventEmitter.emit(`imageGenerationLimitReached`, S5(error)),
            Y4({
              operation: q4.ReplaceBackground,
              prompt: arg2,
              source: arg1,
            })
          );
        if (error instanceof k5) {
          _x.error(error.message);
          return;
        }
        imageTransformManagerLogger.error(`Background removal failed:`, error);
        _x.error(
          j4().formatMessage({
            id: `images.toast.removeBackgroundFailed`,
            defaultMessage: `Failed to remove image background`,
          }),
        );
      }
    });
    return result.url;
  }
  vectorizeImage(arg1, arg2, arg3) {
    for (let value2 of arg1)
      if (value2.type !== `frame`)
        throw Error(
          `Cannot generate svg image in parent that's not a frame. Parent node: '${b5(value2.id)}'.`,
        );
    arg2 = this.transformSource(arg2);
    let value = this.nextId++,
      result = this.runVectorization(arg1, arg2)
        .catch((error) => {
          if (x5(error)) {
            this.manager.eventEmitter.emit(`imageGenerationLimitReached`, S5(error));
            let result2 = this.manager.scenegraph.beginUpdate();
            result2 != null &&
              (Ub(result2, arg1, {
                operation: q4.VectorizeImage,
                source: arg2,
              }),
              this.manager.scenegraph.commitBlock(result2, {
                undo: false,
              }));
          } else
            switch (
              (error instanceof k5
                ? _x.error(error.message)
                : error instanceof O5
                  ? (imageTransformManagerLogger.error(`Failed to vectorize image`, error),
                    _x.error(
                      j4().formatMessage(
                        {
                          id: `images.toast.vectorizeFailedWithReason`,
                          defaultMessage: `Failed to vectorize image - {reason}`,
                        },
                        {
                          reason: error.message,
                        },
                      ),
                    ))
                  : (imageTransformManagerLogger.error(`Failed to vectorize image`, error),
                    _x.error(
                      j4().formatMessage({
                        id: `images.toast.vectorizeFailed`,
                        defaultMessage: `Failed to vectorize image`,
                      }),
                    )),
              arg3)
            ) {
              case 0:
                break;
              case 1: {
                let result2 = this.manager.scenegraph.beginUpdate();
                if (result2 != null) {
                  for (let value2 of arg1) result2.deleteNode(value2);
                  this.manager.scenegraph.commitBlock(result2, {
                    undo: false,
                  });
                }
                break;
              }
              default:
                throw Error(`Unhandled vectorize failure action ${arg3}`);
            }
        })
        .finally(() => {
          this.pendingRequests.delete(value);
          let result2 = this.manager.scenegraph.beginUpdate();
          if (result2 != null) {
            for (let value2 of arg1)
              value2.destroyed ||
                result2.update(value2, {
                  placeholder: false,
                });
            this.manager.scenegraph.commitBlock(result2, {
              undo: false,
            });
          }
        });
    this.pendingRequests.set(value, result);
    return result;
  }
  async waitForPendingImages() {
    await Promise.allSettled(this.pendingRequests.values());
  }
  async runVectorization(arg1, arg2) {
    let { bytes, mimeType } = await this.loadAndValidateSourceAsset(arg2, `vectorize-image`),
      value = await this.transformAsset({
        operation: `vectorize-image`,
        mimeType,
        assetBytes: bytes,
      });
    if (value.body == null) throw Error(`Missing asset response body`);
    let result = arg1.map((item) => Rbt(this.manager, item)),
      reader = value.body.getReader(),
      value2 = new TextDecoder();
    try {
      for (;;) {
        let { done, value: value3 } = await reader.read();
        if (done) break;
        let result4 = value2.decode(value3, {
          stream: true,
        });
        for (let value4 of result) value4.write(result4);
      }
      let result3 = value2.decode();
      for (let value3 of result) value3.write(result3);
    } finally {
      for (let value3 of result) value3.end();
    }
    let result2 = this.manager.scenegraph.beginUpdate();
    if (result2 != null) {
      for (let value3 of arg1) bKe(result2, value3, jBe.Children);
      this.manager.scenegraph.commitBlock(result2, {
        undo: false,
      });
    }
  }
  async loadAndValidateSourceAsset(arg1, arg2) {
    let value;
    try {
      value = await this.manager.resourceLoader.fetch(arg1, fb.ExportAsset);
    } catch (error) {
      throw (
        v2(error),
        imageTransformManagerLogger.error(`Failed to load source asset`, error),
        new O5(`Failed to load the source image.`)
      );
    }
    let result = q.Images.deferredFromEncodedData(value);
    if (!result)
      throw (
        imageTransformManagerLogger.error(`Failed to load source asset into Skia`),
        new O5(`Failed to load source image.`)
      );
    let result2 = result.width(),
      result3 = result.height();
    result.delete();
    let result4 = za(Ma, arg2),
      mime = Wr(new Uint8Array(value))?.mime,
      result5 = result4.allowedMimeTypes.find((item) => item === mime),
      result6 = Ba(Ma, arg2, value.byteLength),
      result7 = Va(Ma, arg2, {
        width: result2,
        height: result3,
      });
    if (result6 && result7 && result5 != null)
      return {
        bytes: value,
        mimeType: result5,
      };
    let value2 = await this.manager.assetManager.transcodeImage({
      bytes: value,
      format: e4.WEBP,
      minDimension: result4.minDimension,
      maxDimension: result4.maxDimension,
      quality: 90,
    });
    if (!Ba(`recraft`, arg2, value2.bytes.byteLength))
      throw Error(
        `Transcoded image is above the transformation limit of ${result4.maxByteSize / 1e6}MB`,
      );
    return {
      bytes: value2.bytes,
      mimeType: `image/webp`,
    };
  }
  async transformAsset(arg1) {
    let value;
    try {
      value = await this.sendApiRequest(
        `POST`,
        `transform-image`,
        met({
          ...arg1,
          organizationId: await this.manager.getCurrentOrganizationId(),
        }),
      );
    } catch (error) {
      throw x5(error)
        ? error
        : (imageTransformManagerLogger.error(`Image transformation request failed`, error),
          new O5(`Image transformation request failed.`));
    }
    if (!value.success)
      throw (
        imageTransformManagerLogger.error(`Image transformation request failed`, value),
        new O5(`Image transformation request failed.`)
      );
    let value2;
    try {
      value2 = await fetch(value.asset_url);
    } catch (error) {
      throw (
        imageTransformManagerLogger.error(`Failed to download the transformed image.`, error),
        new O5(`Failed to download the transformed image.`)
      );
    }
    if (!value2.ok)
      throw (
        imageTransformManagerLogger.error(`Failed to download the transformed image.`, value2),
        new O5(`Failed to download the transformed image.`)
      );
    return value2;
  }
};
function met({ operation, mimeType, assetBytes, prompt: prompt2, organizationId }) {
  let value = new FormData();
  value.append(`operation`, operation);
  value.append(
    `asset`,
    new Blob([assetBytes], {
      type: mimeType,
    }),
  );
  prompt2 != null && value.append(`prompt`, prompt2);
  organizationId != null && value.append(`organizationId`, organizationId);
  return value;
}

function het(arg1, arg2) {
  switch (arg1.type) {
    case v6.Shader: {
      let result = hUe(arg1.uniforms, (arg12) => {
        let result2 = arg2(arg12);
        return result2 == null ? void 0 : (Z4(result2) ?? ``);
      });
      return result === arg1.uniforms
        ? arg1
        : {
            ...arg1,
            uniforms: result,
          };
    }
    case v6.DropShadow:
    case v6.InnerShadow:
    case v6.LayerBlur:
    case v6.BackgroundBlur:
    case v6.Glass:
      return arg1;
    default:
      throw Error(`Unhandled effect type ${arg1}`);
  }
}

function get(arg1, arg2, arg3) {
  vet(arg1, arg2, arg3) &&
    arg2.properties.placeholder &&
    arg1.update(arg2, {
      placeholder: false,
    });
  for (let value of arg2.children) get(arg1, value, arg3);
}

function _et(arg1, arg2, arg3, arg4) {
  vet(arg1, arg2, (arg12) => (arg12 === arg3 ? arg4 : void 0));
}

function vet(arg1, arg2, arg3) {
  let { fills, strokeFills, effects } = arg2.properties,
    value = false;
  if (fills != null && (!arg2.prototype?.node || arg2.prototype.overriddenProperties?.has(`fills`))) {
    let result = fills.map((item) => gUe(item, arg3));
    result.some((item, index) => item !== fills[index]) &&
      (arg1.update(arg2, {
        fills: result,
      }),
      (value = true));
  }
  if (
    strokeFills != null &&
    (!arg2.prototype?.node || arg2.prototype.overriddenProperties?.has(`strokeFills`))
  ) {
    let result = strokeFills.map((item) => gUe(item, arg3));
    result.some((item, index) => item !== strokeFills[index]) &&
      (arg1.update(arg2, {
        strokeFills: result,
      }),
      (value = true));
  }
  if (
    effects != null &&
    (!arg2.prototype?.node || arg2.prototype.overriddenProperties?.has(`effects`))
  ) {
    let result = effects.map((item) => het(item, arg3));
    result.some((item, index) => item !== effects[index]) &&
      (arg1.update(arg2, {
        effects: result,
      }),
      (value = true));
  }
  return value;
}

function yet(arg1, arg2, arg3) {
  let value = new Map(),
    result = arg1.generations.usingSource(arg2);
  for (let [value2, value3] of result) value.set(value2, PBe(value2, value3, arg3));
  let handleAction = (arg12) => (arg12 === arg2 ? arg3 : value.get(arg12)),
    result2 = arg1.scenegraph.beginUpdate();
  result2 != null &&
    (get(result2, arg1.documentManager.document.rootNode, handleAction),
    arg1.scenegraph.commitBlock(result2, {
      undo: false,
    }));
}

var bet = class {
  constructor(arg1) {
    this.pending = new Map();
    this.manager = arg1;
  }
  start(arg1, arg2, arg3) {
    let result = this.manager.assetManager.beginProducing(arg1, arg2);
    this.pending.set(result, this.run(result, arg3));
    return result;
  }
  async run(arg1, arg2) {
    let value;
    try {
      value = await arg2(arg1);
    } catch (error) {
      v2(error);
      _x.error(
        j4().formatMessage({
          id: `assets.toast.imageLoadFailed`,
          defaultMessage: `Failed to load image`,
        }),
      );
    }
    if (this.pending.delete(arg1)) {
      let url = arg1.url;
      value == null
        ? this.manager.assetManager.failProducing(arg1)
        : this.manager.assetManager.completeProducing(arg1, value);
      yet(this.manager, url, value ?? ``);
    }
  }
  async waitForAll() {
    await Promise.all(this.pending.values());
  }
  clear() {
    this.pending.clear();
  }
};
var xet = y4({
  id: `deferredGeneration.generateButton.generate`,
  defaultMessage: `Generate`,
});
var Cet = class {
  constructor(arg1) {
    this.manager = arg1;
    this.parsedByUrl = new Map();
    this.generatingUrls = new Set();
    this.pickedUrlByNode = new WeakMap();
  }
  generationFor(arg1) {
    if (!J4(arg1)) return;
    let result = this.parsedByUrl.get(arg1);
    result ?? ((result = X4(arg1)), result != null && this.parsedByUrl.set(arg1, result));
    return result;
  }
  shownImageUrl(arg1) {
    if (!J4(arg1)) return arg1;
    let result = this.generationFor(arg1);
    return result == null ? void 0 : FBe(result);
  }
  readableUrlsFor(arg1) {
    let items = [];
    return arg1.hasDeferredGeneration
      ? (Wb(arg1, (arg12) => {
          this.generationFor(arg12) != null && items.push(arg12);
        }),
        items.reverse())
      : items;
  }
  shownUrlFor(arg1) {
    let result = this.readableUrlsFor(arg1),
      result2 = this.pickedUrlByNode.get(arg1);
    return result2 != null && result.includes(result2) ? result2 : result[0];
  }
  pick(arg1, arg2) {
    this.pickedUrlByNode.set(arg1, arg2);
    this.manager.scenegraph.emit(`nodePropertyChange`, arg1, `deferredGenerationPick`);
    this.manager.requestFrame();
  }
  usingSource(arg1) {
    let value = new Map();
    for (let value2 of this.manager.documentManager.document.pages)
      for (let value3 of value2.nodesWithDeferredGenerations)
        Wb(value3, (arg12) => {
          let result = this.generationFor(arg12);
          result != null &&
            result.operation !== q4.GenerateSvg &&
            result.operation !== q4.GenerateIcon &&
            result.source === arg1 &&
            value.set(arg12, result);
        });
    return Array.from(value);
  }
  async generate(arg1, arg2) {
    let result = this.generationFor(arg1);
    if (result == null || this.generatingUrls.has(arg1) || this.manager.scenegraph.isReadonly) return;
    if (!this.manager.isSignedIn()) {
      this.manager.eventEmitter.emit(`uiCommand`, VS.SignIn);
      return;
    }
    let result2 = LBe(result),
      value = result2 != null && arg2 != null && arg2 !== result2,
      value2 = value ? RBe(result, arg2) : result;
    this.generatingUrls.add(arg1);
    try {
      let value3 = await this.manager.checkImageGenerationQuota(),
        result3 = this.nodesUsing(arg1);
      if (result3.length === 0) return;
      if (!value3.allowed) {
        if (value) {
          let result4 = Y4(value2);
          this.replaceUrl(result3, arg1, result4, {
            undo: true,
          });
        }
        return;
      }
      switch (value2.operation) {
        case q4.GenerateImage:
        case q4.RemoveBackground:
        case q4.ReplaceBackground: {
          let result4 = this.startImage(value2);
          this.replaceUrl(result3, arg1, result4, {
            undo: false,
          });
          break;
        }
        case q4.GenerateSvg:
        case q4.GenerateIcon:
        case q4.VectorizeImage: {
          let result4 = this.takeFramesFor(arg1, result3);
          result4.length > 0 && this.startChildren(value2, result4, D5.KeepFrames);
          break;
        }
        default:
          throw Error(`Unhandled generation request ${value2}`);
      }
    } finally {
      this.generatingUrls.delete(arg1);
    }
  }
  startImage(arg1) {
    let imageTransformManager = this.manager.imageTransformManager;
    switch (arg1.operation) {
      case q4.GenerateImage:
        return this.manager.imageGeneratorManager.generateImage(arg1.prompt, arg1.source);
      case q4.RemoveBackground:
        return imageTransformManager.removeBackground(arg1.source);
      case q4.ReplaceBackground:
        return imageTransformManager.replaceBackground(arg1.source, arg1.prompt);
      default:
        throw Error(`Unhandled generation request ${arg1}`);
    }
  }
  startChildren(arg1, arg2, arg3, arg4) {
    switch (arg1.operation) {
      case q4.GenerateSvg:
        return this.manager.svgGeneratorManager.generateSvg(arg2, arg1.prompt, arg4);
      case q4.GenerateIcon:
        return this.manager.svgGeneratorManager.generateIcons(
          [
            {
              subject: arg1.prompt,
              frames: arg2,
            },
          ],
          arg1.style,
          arg4,
        );
      case q4.VectorizeImage:
        return this.manager.imageTransformManager.vectorizeImage(arg2, arg1.source, arg3);
      default:
        throw Error(`Unhandled generation request ${arg1}`);
    }
  }
  async requestImage(arg1) {
    return (await this.manager.checkImageGenerationQuota()).allowed ? this.startImage(arg1) : Y4(arg1);
  }
  discard(arg1, arg2) {
    let result = this.generationFor(arg1);
    if (result == null) return;
    let result2 = this.manager.scenegraph.beginUpdate();
    if (result2 == null) return;
    let result3 = IBe(result);
    for (let value of arg2) yKe(result2, value, arg1, result3);
    this.manager.scenegraph.commitBlock(result2, {
      undo: true,
    });
  }
  nodesUsing(arg1) {
    let items = [];
    for (let value of this.manager.documentManager.document.pages)
      for (let value2 of value.nodesWithDeferredGenerations) {
        let value3 = false;
        Wb(value2, (arg12) => {
          value3 ||= arg12 === arg1;
        });
        value3 && items.push(value2);
      }
    return items;
  }
  replaceUrl(arg1, arg2, arg3, arg4) {
    let result = this.manager.scenegraph.beginUpdate();
    if (result != null) {
      for (let value of arg1) _et(result, value, arg2, arg3);
      this.manager.scenegraph.commitBlock(result, arg4);
    }
  }
  takeFramesFor(arg1, arg2) {
    let result = arg2.filter(
      (item) =>
        item.type === `frame` &&
        (item.prototype == null || item.prototype.overriddenProperties?.has(`fills`) === true),
    );
    if (result.length === 0) return result;
    let result2 = this.manager.scenegraph.beginUpdate();
    if (result2 == null) return [];
    for (let value of result)
      (yKe(result2, value, arg1, void 0),
        result2.update(value, {
          placeholder: true,
        }));
    this.manager.scenegraph.commitBlock(result2, {
      undo: false,
    });
    return result;
  }
};
var wet = function (arg1) {
  var handleAction = function (arg12) {
    return typeof arg12 == `string`
      ? arg12
      : arg12 == null
        ? ``
        : Array.isArray(arg12)
          ? arg12.map(handleAction).join(``)
          : arg12.type in arg1
            ? arg1[arg12.type](arg12)
            : `NO GENERATOR FOR ${arg12.type}` + arg12;
  };
  return handleAction;
};
var Tet = function (arg1) {
  return function (arg12, arg2) {
    return arg12.reduce(function (total, item, index) {
      return total + arg1(item) + (index === arg12.length - 1 ? `` : arg1(arg2[index]));
    }, ``);
  };
};
var Eet = function (arg1) {
  return !!arg1?.type;
};
var Det = function (arg1) {
  return Eet(arg1) || Array.isArray(arg1);
};
var Oet = function (arg1, arg2, arg3, arg4, arg5) {
  return {
    node: arg1,
    parent: arg2,
    parentPath: arg3,
    key: arg4,
    index: arg5,
    stop: function () {
      this.stopped = true;
    },
    skip: function () {
      this.skipped = true;
    },
    remove: function () {
      this.removed = true;
    },
    replaceWith: function (arg12) {
      this.replaced = arg12;
    },
    findParent: function (arg12) {
      return arg3 && (arg12(arg3) ? arg3 : arg3.findParent(arg12));
    },
  };
};
var A5 = function (arg1, arg2) {
  var value = false,
    handleAction = function (arg12, arg22, arg3, arg4, arg5) {
      var value2;
      if (!value) {
        var value3 = arg2[arg12.type],
          result = Oet(arg12, arg22, arg3, arg4, arg5),
          value4 = arg22;
        if (value3?.enter) {
          if ((value3.enter(result), result.removed)) {
            if (!arg4 || !arg22)
              throw Error(`Asked to remove ${arg12} but no parent key was present in ${arg22}`);
            typeof arg5 == `number` ? value4[arg4].splice(arg5, 1) : (value4[arg4] = null);
            return result;
          }
          if (result.replaced) {
            if (!arg4 || !arg22)
              throw Error(`Asked to remove ${arg12} but no parent key was present in ${arg22}`);
            typeof arg5 == `number`
              ? value4[arg4].splice(arg5, 1, result.replaced)
              : (value4[arg4] = result.replaced);
          }
          if (result.skipped) return result;
        }
        result.stopped
          ? (value = true)
          : result.replaced
            ? handleAction(result.replaced, arg22, arg3, arg4, arg5)
            : (Object.entries(arg12)
                .filter(function (item) {
                  item[0];
                  return Det(item[1]);
                })
                .forEach(function (item) {
                  var value5 = item[0],
                    value6 = item[1];
                  if (Array.isArray(value6))
                    for (
                      var number = 0, number2 = 0;
                      number - number2 < value6.length && !value;
                      number++
                    )
                      handleAction(value6[number - number2], arg12, result, value5, number - number2)
                        ?.removed && (number2 += 1);
                  else value || handleAction(value6, arg12, result, value5);
                }),
              value || (value2 = value3?.exit) == null || value2.call(value3, result));
      }
    };
  handleAction(arg1);
};
var ket = (function () {
  var handleAction = function (arg1, arg2) {
    handleAction =
      Object.setPrototypeOf ||
      ({
        __proto__: [],
      } instanceof Array &&
        function (arg12, arg22) {
          arg12.__proto__ = arg22;
        }) ||
      function (arg12, arg22) {
        for (var value in arg22)
          Object.prototype.hasOwnProperty.call(arg22, value) && (arg12[value] = arg22[value]);
      };
    return handleAction(arg1, arg2);
  };
  return function (arg1, arg2) {
    if (typeof arg2 != `function` && arg2 !== null)
      throw TypeError(`Class extends value ` + String(arg2) + ` is not a constructor or null`);
    handleAction(arg1, arg2);
    function handleAction2() {
      this.constructor = arg1;
    }
    arg1.prototype =
      arg2 === null
        ? Object.create(arg2)
        : ((handleAction2.prototype = arg2.prototype), new handleAction2());
  };
})();
var Aet = function () {
  Aet =
    Object.assign ||
    function (arg1) {
      for (var value, number = 1, value2 = arguments.length; number < value2; number++)
        for (var value3 in ((value = arguments[number]), value))
          Object.prototype.hasOwnProperty.call(value, value3) && (arg1[value3] = value[value3]);
      return arg1;
    };
  return Aet.apply(this, arguments);
};
var jet = (function (arg1) {
  ket(handleAction, arg1);
  function handleAction(arg12, arg2, arg3) {
    var value =
      arg1.call(
        this,
        arg3.format([
          {
            source: arg2,
            text: arg12,
          },
        ]),
      ) || this;
    value.location = arg3.location;
    value.expected = arg3.expected;
    value.found = arg3.found;
    return value;
  }
  return handleAction;
})(Error);
var Met = `location`;
var Net = function (arg1, arg2) {
  arg2 === void 0 && (arg2 = Met);
  return function () {
    var items = [...arguments],
      value = items[0],
      value2 = items[1];
    try {
      return arg1.parse(
        value,
        Aet(
          {
            grammarSource: arg2,
          },
          value2,
        ),
      );
    } catch (error) {
      throw error instanceof arg1.SyntaxError ? new jet(value, arg2, error) : error;
    }
  };
};
var Pet = function (arg1, arg2) {
  return (arg1 || arg2) && !(arg1 && arg2);
};
var Fet = function (arg1, arg2, arg3) {
  if (arg3 || arguments.length === 2)
    for (var number = 0, value = arg2.length, value2; number < value; number++)
      (value2 || !(number in arg2)) &&
        ((value2 ||= Array.prototype.slice.call(arg2, 0, number)), (value2[number] = arg2[number]));
  return arg1.concat(value2 || Array.prototype.slice.call(arg2));
};
var Iet = `UNKNOWN TYPE`;
var Let = function (arg1, arg2) {
  return {
    declaration: arg2,
    references: [arg1],
  };
};
var Ret = function (arg1, arg2) {
  return arg1 ? (arg2 in arg1.types ? arg1 : Ret(arg1.parent, arg2)) : null;
};
var zet = function (arg1, arg2) {
  return Ret(arg1, arg2) !== null;
};
var Bet = function (arg1, arg2) {
  return arg1 ? (arg2 in arg1.bindings ? arg1 : Bet(arg1.parent, arg2)) : null;
};
var Vet = function (arg1) {
  var value = Iet;
  `token` in arg1
    ? (value = arg1.token)
    : `identifier` in arg1 && typeof arg1.identifier == `string`
      ? (value = arg1.identifier)
      : console.warn(value, arg1);
  return value;
};
var Het = function (arg1) {
  return arg1
    .map(function (item) {
      return `[${Vet(item.expression)}]`;
    })
    .join(``);
};
var Uet = function (arg1) {
  var value = arg1.type === `function` ? arg1.prototype : arg1,
    specifier = value.header.returnType.specifier,
    value2 = specifier.quantifier || [],
    value3 = value?.parameters?.map(function (arg12) {
      var specifier2 = arg12.specifier,
        quantifier = arg12.quantifier,
        value4 = specifier2.quantifier || quantifier || [];
      return `${Vet(specifier2.specifier)}${Het(value4)}`;
    }) || [`void`],
    text = `${specifier.specifier.token}${Het(value2)}`;
  return [text, value3, `${text}: ${value3.join(`, `)}`];
};
var Wet = function (arg1, arg2, arg3) {
  if (arg1 === arg3[0]) return true;
  var result = Fet([arg2.returnType], arg2.parameterTypes, true),
    result2 = Fet([arg3[0]], arg3[1], true);
  return result.length === 2 && Pet(result[1] === `void`, result2[1] === `void`)
    ? false
    : result.length === result2.length &&
        result.every(function (item, index) {
          return item === result2[index] || item === `UNKNOWN TYPE` || result2[index] === `UNKNOWN TYPE`;
        });
};
var Get = function (arg1, arg2) {
  return Object.entries(arg2).reduce(
    function (total, item) {
      var value = item[0],
        value2 = item[1];
      return total || (Wet(value, value2, arg1) ? value2 : void 0);
    },
    void 0,
  );
};
var Ket = function (arg1) {
  var value =
      arg1.args.length === 0
        ? [`void`]
        : arg1.args
            .filter(function (item) {
              return item.literal !== `,`;
            })
            .map(function () {
              return Iet;
            }),
    value2 = Iet;
  return [value2, value, `${value2}: ${value.join(`, `)}`];
};
var j5 = function (arg1, arg2, arg3, arg4) {
  return {
    returnType: arg1,
    parameterTypes: arg2,
    declaration: arg4,
    references: [arg3],
  };
};
var M5 = function (arg1) {
  return arg1.parent ? M5(arg1.parent) : arg1;
};
var qet = function (arg1, arg2) {
  return arg2 in M5(arg1).functions;
};
var N5 = function () {
  N5 =
    Object.assign ||
    function (arg1) {
      for (var value, number = 1, value2 = arguments.length; number < value2; number++)
        for (var value3 in ((value = arguments[number]), value))
          Object.prototype.hasOwnProperty.call(value, value3) && (arg1[value3] = value[value3]);
      return arg1;
    };
  return N5.apply(this, arguments);
};
var P5 = function (arg1, arg2, arg3) {
  if (arg3 || arguments.length === 2)
    for (var number = 0, value = arg2.length, value2; number < value; number++)
      (value2 || !(number in arg2)) &&
        ((value2 ||= Array.prototype.slice.call(arg2, 0, number)), (value2[number] = arg2[number]));
  return arg1.concat(value2 || Array.prototype.slice.call(arg2));
};
var F5 = function (arg1, arg2) {
  return {
    partial:
      arg2 === void 0
        ? arg1
        : N5(
            {
              type: arg1,
            },
            arg2,
          ),
  };
};
var I5 = function () {
  return [...arguments].flat().filter(function (item) {
    return item != null && item !== `` && item.length !== 0;
  });
};
var Jet = function (arg1) {
  return arg1.length > 1 ? arg1 : arg1[0];
};
var Yet = function () {
  return Jet(I5([...arguments]));
};
var Xet = function (arg1) {
  return [...arguments]
    .slice(1)
    .flat()
    .reduce(function (total, item) {
      return {
        type: `binary`,
        operator: item[0],
        left: total,
        right: item[1],
      };
    }, arg1);
};
var L5 = {
  vertex: new Set([
    `gl_VertexID`,
    `gl_InstanceID`,
    `gl_DrawID`,
    `gl_BaseVertex`,
    `gl_BaseInstance`,
    `gl_Position`,
    `gl_PointSize`,
    `gl_ClipDistance`,
  ]),
  fragment: new Set([
    `gl_FragColor`,
    `gl_FragData`,
    `gl_FragCoord`,
    `gl_FrontFacing`,
    `gl_PointCoord`,
    `gl_SampleID`,
    `gl_SamplePosition`,
    `gl_SampleMaskIn`,
    `gl_ClipDistance`,
    `gl_PrimitiveID`,
    `gl_Layer`,
    `gl_ViewportIndex`,
    `gl_FragDepth`,
    `gl_SampleMask`,
  ]),
};
var Zet = new Set(
  `abs.acos.acosh.all.any.asin.asinh.atan.atanh.atomicAdd.atomicAnd.atomicCompSwap.atomicCounter.atomicCounterDecrement.atomicCounterIncrement.atomicExchange.atomicMax.atomicMin.atomicOr.atomicXor.barrier.bitCount.bitfieldExtract.bitfieldInsert.bitfieldReverse.ceil.clamp.cos.cosh.cross.degrees.determinant.dFdx.dFdxCoarse.dFdxFine.dFdy.dFdyCoarse.dFdyFine.distance.dot.EmitStreamVertex.EmitVertex.EndPrimitive.EndStreamPrimitive.equal.exp.exp2.faceforward.findLSB.findMSB.floatBitsToInt.floatBitsToUint.floor.fma.fract.frexp.fwidth.fwidthCoarse.fwidthFine.greaterThan.greaterThanEqual.groupMemoryBarrier.imageAtomicAdd.imageAtomicAnd.imageAtomicCompSwap.imageAtomicExchange.imageAtomicMax.imageAtomicMin.imageAtomicOr.imageAtomicXor.imageLoad.imageSamples.imageSize.imageStore.imulExtended.intBitsToFloat.interpolateAtCentroid.interpolateAtOffset.interpolateAtSample.inverse.inversesqrt.isinf.isnan.ldexp.length.lessThan.lessThanEqual.log.log2.matrixCompMult.max.memoryBarrier.memoryBarrierAtomicCounter.memoryBarrierBuffer.memoryBarrierImage.memoryBarrierShared.min.mix.mod.modf.noise.noise1.noise2.noise3.noise4.normalize.not.notEqual.outerProduct.packDouble2x32.packHalf2x16.packSnorm2x16.packSnorm4x8.packUnorm.packUnorm2x16.packUnorm4x8.pow.radians.reflect.refract.round.roundEven.sign.sin.sinh.smoothstep.sqrt.step.tan.tanh.texelFetch.texelFetchOffset.texture.textureGather.textureGatherOffset.textureGatherOffsets.textureGrad.textureGradOffset.textureLod.textureLodOffset.textureOffset.textureProj.textureProjGrad.textureProjGradOffset.textureProjLod.textureProjLodOffset.textureProjOffset.textureQueryLevels.textureQueryLod.textureSamples.textureSize.transpose.trunc.uaddCarry.uintBitsToFloat.umulExtended.unpackDouble2x32.unpackHalf2x16.unpackSnorm2x16.unpackSnorm4x8.unpackUnorm.unpackUnorm2x16.unpackUnorm4x8.usubBorrow.texture2D.textureCube`.split(
    `.`,
  ),
);
var Qet = function (arg1) {
  var handleAction = function (arg12) {
      if (arg1.options.includeLocation) {
        var value = arg12 || arg1.location();
        return {
          start: value.start,
          end: value.end,
        };
      }
    },
    handleAction2 = function (arg12, arg2) {
      var result = N5(
        {
          type: arg12,
        },
        arg2,
      );
      arg1.options.includeLocation && (result.location = handleAction());
      return result;
    },
    handleAction3 = function (arg12, arg2, arg3) {
      var result = handleAction(arg3);
      return N5(
        N5(
          {
            name: arg12,
            parent: arg2,
          },
          result
            ? {
                location: result,
              }
            : false,
        ),
        {
          bindings: {},
          types: {},
          functions: {},
        },
      );
    },
    handleAction4 = function (arg12) {
      if (arg1.options.failOnWarn) throw Error(arg12);
      arg1.options.quiet || console.warn(arg12);
    },
    handleAction5 = function (arg12) {
      arg1.scopes.push(arg12);
      return arg12;
    },
    handleAction6 = function (arg12) {
      if (!arg12.parent) throw Error(`Popped bad scope ${arg12} at ${arg1.text()}`);
      return arg12.parent;
    },
    handleAction7 = function (arg12, arg2) {
      arg1.options.includeLocation &&
        (arg12.location
          ? (arg12.location.end = arg2)
          : console.error(`No end location at ${arg1.text()}`));
    },
    handleAction8 = function (arg12, arg2, arg3) {
      var value,
        result = M5(arg12),
        result2 = Ket(arg3);
      if (!result.functions[arg2])
        (handleAction4(`Encountered undeclared function: "${arg2}" with signature "${result2[2]}"`),
          (result.functions[arg2] =
            ((value = {}), (value[result2[2]] = j5(result2[0], result2[1], arg3)), value)));
      else {
        var result3 = Get(result2, result.functions[arg2]);
        result3
          ? result3.references.push(arg3)
          : (handleAction4(
              `No matching overload for function: "${arg2}" with signature "${result2[2]}"`,
            ),
            (result.functions[arg2][result2[2]] = j5(result2[0], result2[1], arg3)));
      }
    },
    handleAction9 = function (arg12, arg2, arg3) {
      var result = M5(arg12),
        result2 = Uet(arg3);
      result.functions[arg2] || (result.functions[arg2] = {});
      var value = result.functions[arg2][result2[2]];
      value
        ? (value.declaration
            ? handleAction4(
                `Encountered duplicate function definition: "${arg2}" with signature "${result2[2]}"`,
              )
            : (value.declaration = arg3),
          value.references.push(arg3))
        : ((result.functions[arg2][result2[2]] = j5(result2[0], result2[1], arg3)),
          (result.functions[arg2][result2[2]].declaration = arg3));
    },
    handleAction10 = function (arg12, arg2, arg3) {
      var result = M5(arg12),
        result2 = Uet(arg3);
      result.functions[arg2] || (result.functions[arg2] = {});
      var value = result.functions[arg2][result2[2]];
      value
        ? (handleAction4(
            `Encountered duplicate function prototype: "${arg2}" with signature "${result2[2]}"`,
          ),
          value.references.push(arg3))
        : (result.functions[arg2][result2[2]] = j5(result2[0], result2[1], arg3));
    },
    handleAction11 = function (arg12, arg2, arg3) {
      var result = Ret(arg12, arg2);
      result
        ? result.types[arg2].references.push(arg3)
        : (handleAction4(`Encountered undeclared type: "${arg2}"`),
          (arg12.types[arg2] = {
            references: [arg3],
          }));
    };
  arg1.scope = handleAction3(`global`);
  arg1.scopes = [arg1.scope];
  return {
    getLocation: handleAction,
    node: handleAction2,
    makeScope: handleAction3,
    warn: handleAction4,
    pushScope: handleAction5,
    popScope: handleAction6,
    setScopeEnd: handleAction7,
    createFunctionDefinition: handleAction9,
    addFunctionCallReference: handleAction8,
    createFunctionPrototype: handleAction10,
    groupCases: function (arg12) {
      return arg12.reduce(function (total, item) {
        var value = `partial` in item ? item.partial : {};
        if (value.type === `case_label`)
          return P5(
            P5([], total, true),
            [
              handleAction2(`switch_case`, {
                statements: [],
                case: value.case,
                test: value.test,
                colon: value.colon,
              }),
            ],
            false,
          );
        if (value.type === `default_label`)
          return P5(
            P5([], total, true),
            [
              handleAction2(`default_case`, {
                statements: [],
                default: value.default,
                colon: value.colon,
              }),
            ],
            false,
          );
        if (total.length) {
          var value2 = total.slice(-1)[0];
          return P5(
            P5([], total.slice(0, -1), true),
            [
              N5(N5({}, value2), {
                statements: P5(P5([], value2.statements, true), [item], false),
              }),
            ],
            false,
          );
        }
        throw Error(`A switch statement body must start with a case or default label`);
      }, []);
    },
    addTypeReference: handleAction11,
    addTypeIfFound: function (arg12, arg2) {
      var value = arg2.type === `fully_specified_type` ? arg2?.specifier?.specifier : arg2?.specifier;
      if (value.type === `type_name`) handleAction11(arg12, value.identifier, value);
      else if (value.type !== `struct` && value.type !== `keyword`)
        throw (
          console.warn(`Unknown specifier`, value),
          Error(
            `Unknown declarator specifier ${value?.type}. Please file a bug against @shaderfrog/glsl-parser and incldue your source grammar.`,
          )
        );
    },
    createType: function (arg12, arg2, arg3) {
      arg2 in arg12.types
        ? (arg12.types[arg2].declaration
            ? handleAction4(`Encountered duplicate type declaration: "${arg2}"`)
            : (handleAction4(`Type "${arg2}" was used before it was declared`),
              (arg12.types[arg2].declaration = arg3)),
          arg12.types[arg2].references.push(arg3))
        : (arg12.types[arg2] = {
            declaration: arg3,
            references: [arg3],
          });
    },
    createBindings: function (arg12) {
      [...arguments].slice(1).forEach(function (item) {
        var value = item[0],
          value2 = item[1],
          value3 = arg12.bindings[value];
        value3
          ? (handleAction4(`Encountered duplicate variable declaration: "${value}"`),
            value3.references.unshift(value2))
          : (arg12.bindings[value] = Let(value2, value2));
      });
    },
    addOrCreateBindingReference: function (arg12, arg2, arg3) {
      var result = Bet(arg12, arg2);
      result
        ? result.bindings[arg2].references.push(arg3)
        : ((!arg1.options.stage ||
            (arg1.options.stage === `vertex` && !L5.vertex.has(arg2)) ||
            (arg1.options.stage === `fragment` && !L5.fragment.has(arg2)) ||
            (arg1.options.stage === `either` && !L5.vertex.has(arg2) && !L5.fragment)) &&
            handleAction4(`Encountered undefined variable: "${arg2}"`),
          (arg12.bindings[arg2] = Let(arg3)));
    },
  };
};
var $et = defineExports({
  SyntaxError: () => R5,
  parse: () => rtt,
});
var ett = `{`;
function ttt(arg1, arg2) {
  function handleAction() {
    this.constructor = arg1;
  }
  handleAction.prototype = arg2.prototype;
  arg1.prototype = new handleAction();
}

function R5(arg1, arg2, arg3, arg4) {
  var result = Error.call(this, arg1);
  Object.setPrototypeOf && Object.setPrototypeOf(result, R5.prototype);
  result.expected = arg2;
  result.found = arg3;
  result.location = arg4;
  result.name = `SyntaxError`;
  return result;
}

ttt(R5, Error);
function ntt(arg1, arg2, arg3) {
  arg3 ||= ` `;
  return arg1.length > arg2
    ? arg1
    : ((arg2 -= arg1.length), (arg3 += arg3.repeat(arg2)), arg1 + arg3.slice(0, arg2));
}

((R5.prototype.format = function (arg1) {
  var value = `Error: ` + this.message;
  if (this.location) {
    for (var value2 = null, number = 0; number < arg1.length; number++)
      if (arg1[number].source === this.location.source) {
        value2 = arg1[number].text.split(/\r\n|\n|\r/g);
        break;
      }
    var start = this.location.start,
      value3 = this.location.source + `:` + start.line + `:` + start.column;
    if (value2) {
      var end = this.location.end,
        result = ntt(``, start.line.toString().length),
        value4 = value2[start.line - 1],
        value5 = start.line === end.line ? end.column : value4.length + 1;
      value +=
        `
 --> ` +
        value3 +
        `
` +
        result +
        ` |
` +
        start.line +
        ` | ` +
        value4 +
        `
` +
        result +
        ` | ` +
        ntt(``, start.column - 1) +
        ntt(``, value5 - start.column, `^`);
    } else
      value +=
        `
 at ` + value3;
  }
  return value;
}),
  (R5.buildMessage = function (arg1, arg2) {
    var options = {
      literal: function (arg12) {
        return `"` + handleAction2(arg12.text) + `"`;
      },
      class: function (arg12) {
        var result = arg12.parts.map(function (item) {
          return Array.isArray(item)
            ? handleAction3(item[0]) + `-` + handleAction3(item[1])
            : handleAction3(item);
        });
        return `[` + (arg12.inverted ? `^` : ``) + result + `]`;
      },
      any: function () {
        return `any character`;
      },
      end: function () {
        return `end of input`;
      },
      other: function (arg12) {
        return arg12.description;
      },
    };
    function handleAction(arg12) {
      return arg12.charCodeAt(0).toString(16).toUpperCase();
    }
    function handleAction2(arg12) {
      return arg12
        .replace(/\\/g, `\\\\`)
        .replace(/"/g, `\\"`)
        .replace(/\0/g, `\\0`)
        .replace(/\t/g, `\\t`)
        .replace(/\n/g, `\\n`)
        .replace(/\r/g, `\\r`)
        .replace(/[\x00-\x0F]/g, function (arg13) {
          return `\\x0` + handleAction(arg13);
        })
        .replace(/[\x10-\x1F\x7F-\x9F]/g, function (arg13) {
          return `\\x` + handleAction(arg13);
        });
    }
    function handleAction3(arg12) {
      return arg12
        .replace(/\\/g, `\\\\`)
        .replace(/\]/g, `\\]`)
        .replace(/\^/g, `\\^`)
        .replace(/-/g, `\\-`)
        .replace(/\0/g, `\\0`)
        .replace(/\t/g, `\\t`)
        .replace(/\n/g, `\\n`)
        .replace(/\r/g, `\\r`)
        .replace(/[\x00-\x0F]/g, function (arg13) {
          return `\\x0` + handleAction(arg13);
        })
        .replace(/[\x10-\x1F\x7F-\x9F]/g, function (arg13) {
          return `\\x` + handleAction(arg13);
        });
    }
    function handleAction4(arg12) {
      return options[arg12.type](arg12);
    }
    function handleAction5(arg12) {
      var result = arg12.map(handleAction4),
        value,
        value2;
      if ((result.sort(), result.length > 0)) {
        for (value = 1, value2 = 1; value < result.length; value++)
          result[value - 1] !== result[value] && ((result[value2] = result[value]), value2++);
        result.length = value2;
      }
      switch (result.length) {
        case 1:
          return result[0];
        case 2:
          return result[0] + ` or ` + result[1];
        default:
          return result.slice(0, -1).join(`, `) + `, or ` + result[result.length - 1];
      }
    }
    function handleAction6(arg12) {
      return arg12 ? `"` + handleAction2(arg12) + `"` : `end of input`;
    }
    return `Expected ` + handleAction5(arg1) + ` but ` + handleAction6(arg2) + ` found.`;
  }));

export {
  $et,
  A5,
  C5,
  Cet,
  D5,
  F5,
  I5,
  Net,
  O5,
  Qet,
  R5,
  S5,
  T5,
  Tet,
  Xet,
  Yet,
  Zet,
  aet,
  b5,
  bet,
  cet,
  det,
  ett,
  fet,
  k5,
  pet,
  qet,
  uet,
  w5,
  wet,
  x5,
  xet,
  zet,
};
