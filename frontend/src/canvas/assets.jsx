import {
  AIe,
  BIe,
  Cw,
  Dvt,
  Fi,
  Fw,
  Gb,
  Gx,
  H6,
  HIe,
  Iw,
  KIe,
  Logger,
  OIe,
  Ow,
  Pw,
  RIe,
  Ua,
  Ux,
  VIe,
  Vi,
  WWe,
  Wr,
  Wx,
  XIe,
  YIe,
  ZIe,
  _3,
  _x,
  a4,
  a7,
  ant,
  b3t,
  cUe,
  d3,
  d4,
  e4,
  e7,
  fb,
  i4,
  j4,
  jIe,
  kIe,
  kw,
  l4,
  m3,
  mx,
  n4,
  o4,
  pb,
  q,
  qIe,
  r4,
  ro,
  s4,
  subscribeLocale,
  u4,
  u6,
  v2,
  v3t,
  x3t,
  y3t,
  z6,
  zIe,
} from "../runtime.js";

var assetManagerLogger = new Logger(`pencil-editor:asset-manager`);
var kvt = class {
  constructor() {
    this.assets = 0;
    this.demanded = 0;
    this.detailNeeded = 0;
    this.detailReady = 0;
    this.activeLoads = 0;
    this.maxActiveLoads = 0;
    this.retries = 0;
    this.queuedBaseUploads = 0;
    this.queuedDetailUploads = 0;
    this.gpuBaseBytes = 0;
    this.gpuBaseSoftBudgetBytes = 0;
    this.gpuDetailBytes = 0;
    this.gpuDetailSoftBudgetBytes = 0;
    this.gpuDetailHardLimitBytes = 0;
  }
};
function Avt(arg1, arg2) {
  if (arg1.exportDemanded !== arg2.exportDemanded) return arg1.exportDemanded ? -1 : 1;
  if (arg1.demandDistanceSquared !== arg2.demandDistanceSquared)
    return arg1.demandDistanceSquared - arg2.demandDistanceSquared;
  let value = arg1.base.state === a4.NotLoaded;
  return value === (arg2.base.state === a4.NotLoaded) ? 0 : value ? -1 : 1;
}

function jvt(arg1, arg2) {
  return arg1.detail.lastUsedFrame === arg2.detail.lastUsedFrame
    ? arg2.detailTextureBytes() - arg1.detailTextureBytes()
    : arg1.detail.lastUsedFrame - arg2.detail.lastUsedFrame;
}

function Mvt(arg1, arg2) {
  return arg1.lastDemandedFrame === arg2.lastDemandedFrame
    ? arg2.baseTextureBytes() - arg1.baseTextureBytes()
    : arg1.lastDemandedFrame - arg2.lastDemandedFrame;
}

var HC = class extends Error {
  constructor(arg1) {
    super(arg1);
    this.name = `AssetDecodeError`;
  }
};
function Nvt(arg1) {
  switch (arg1) {
    case e4.PNG:
      return q.ImageFormat.PNG;
    case e4.JPEG:
      return q.ImageFormat.JPEG;
    case e4.WEBP:
      return q.ImageFormat.WEBP;
    default:
      throw Error(`Unsupported transcode format ${arg1}`);
  }
}

var AssetManager = class {
  async imageFromRawPixels(arg1, arg2, arg3, arg4) {
    let grContext = this.sceneManager.skiaRenderer.canvas.grContext;
    if (grContext == null) return;
    let result = Math.max(arg2, arg3),
      { base, detail } = await this.decoder.call(OIe.Decode, {
        format: {
          type: `raw`,
          pixelFormat: kIe.PremultipliedBgra,
          width: arg2,
          height: arg3,
          colorSpace: arg4,
        },
        bytes: arg1,
        wantBase: false,
        detailMaxDimension: result,
        requestedDimension: result,
      }),
      value = detail ?? base;
    if (value)
      try {
        return cUe(grContext, value) ?? void 0;
      } finally {
        base?.close();
        detail?.close();
      }
  }
  constructor(arg1) {
    this.decoder = new e7(Dvt);
    this.assets = new Map();
    this.overlayConsumer = new XIe(s4.Canvas);
    this.consumers = new Set([this.overlayConsumer]);
    this.visibleConsumers = [];
    this.thumbnailListeners = new Map();
    this.producingAssets = new Set();
    this.currentConsumer = void 0;
    this.frame = 0;
    this.tileConsumers = new Set();
    this.activeLoads = 0;
    this.loadWaiters = [];
    this.baseUploads = [];
    this.detailUploads = [];
    this.sceneManager = arg1;
  }
  createConsumer(arg1) {
    let value = new XIe(arg1);
    this.consumers.add(value);
    return value;
  }
  disposeConsumer(arg1) {
    this.consumers.delete(arg1);
    this.reconcile();
  }
  beginFrame(arg1) {
    this.frame++;
    arg1.demands.clear();
    this.currentConsumer = arg1;
  }
  continueFrame(arg1) {
    this.frame++;
    this.currentConsumer = arg1;
  }
  endFrame() {
    let currentConsumer = this.currentConsumer;
    if (currentConsumer == null) throw Error(`endFrame called outside a frame`);
    switch (((this.currentConsumer = void 0), currentConsumer.kind)) {
      case s4.Canvas:
      case s4.Tile:
        break;
      case s4.RasterExport:
      case s4.PdfExport:
        this.reconcile();
        break;
      default: {
        let kind = currentConsumer.kind;
        throw Error(`Unhandled asset consumer kind ${kind}`);
      }
    }
  }
  reconcileScreen(arg1) {
    this.visibleConsumers = arg1;
    this.reconcile();
  }
  beginProducing(arg1, arg2) {
    let value = new u4(`${HIe}${ro()}`);
    value.source = {
      kind: l4.Producer,
      producer: arg1,
      previewBytes: arg2,
    };
    this.assets.set(value.url, value);
    this.producingAssets.add(value);
    return value;
  }
  repaintProducing() {
    for (let value of this.producingAssets) this.invalidateDependents(value.url);
  }
  replacePreviewBytes(arg1, arg2) {
    !arg1.destroyed &&
      arg1.source.kind === l4.Producer &&
      ((arg1.source.previewBytes = arg2),
      (arg1.status = {
        kind: i4.Unresolved,
      }),
      (arg1.loadFailed = false),
      arg1.base.unload(),
      arg1.detail.unload(),
      arg1.pdf.unload(),
      this.invalidateDependents(arg1.url),
      this.scheduleLoads());
  }
  completeProducing(arg1, arg2) {
    if (!arg1.destroyed && arg1.source.kind === l4.Producer) {
      let result = this.assets.get(arg2);
      result != null && this.destroyAsset(result);
      let url = arg1.url;
      this.assets.delete(url);
      this.producingAssets.delete(arg1);
      arg1.url = arg2;
      arg1.source = {
        kind: l4.Url,
      };
      this.assets.set(arg2, arg1);
      arg1.status.kind === i4.Resolved && this.watchAssetFile(arg1);
      this.invalidateDependents(url);
      this.invalidateDependents(arg2);
      this.reconcile();
    }
  }
  failProducing(arg1) {
    !arg1.destroyed &&
      arg1.source.kind === l4.Producer &&
      (this.destroyAsset(arg1), this.invalidateDependents(arg1.url), this.reconcile());
  }
  retainThumbnail(arg1, arg2) {
    arg1 = this.sceneManager.generations.shownImageUrl(arg1) ?? ``;
    let result = this.thumbnailListeners.get(arg1);
    result ?? ((result = new Set()), this.thumbnailListeners.set(arg1, result));
    result.add(arg2);
    this.reconcile();
    return () => {
      result.delete(arg2);
      result.size === 0 &&
        this.thumbnailListeners.get(arg1) === result &&
        (this.thumbnailListeners.delete(arg1), this.reconcile());
    };
  }
  getThumbnail(arg1) {
    let result = this.assets.get(this.sceneManager.generations.shownImageUrl(arg1) ?? ``);
    return result == null
      ? KIe
      : result.thumbnail.thumbnail == null
        ? result.loadFailed || result.status.kind === i4.Unavailable
          ? qIe
          : KIe
        : result.thumbnail.thumbnail;
  }
  notifyThumbnailListeners(arg1) {
    let result = this.thumbnailListeners.get(arg1);
    if (result != null) for (let value of result) value();
  }
  producerFor(arg1) {
    let source = this.assets.get(arg1)?.source;
    if (source?.kind === l4.Producer) return source.producer;
  }
  isUnavailable(arg1) {
    let result = this.assets.get(arg1);
    return result?.loadFailed === true || result?.status.kind === i4.Unavailable;
  }
  requestAsset(arg1, arg2, arg3) {
    let currentConsumer = this.currentConsumer;
    if (currentConsumer == null) throw Error(`requestAsset called for "${arg1}" outside a frame`);
    arg1 = this.sceneManager.generations.shownImageUrl(arg1) ?? ``;
    let result = this.assets.get(arg1);
    result ??
      ((result = new u4(arg1)),
      (result.optional = arg3?.optional ?? false),
      this.assets.set(arg1, result));
    let result2 = currentConsumer.demands.get(arg1);
    switch (
      (result2 ??
        ((result2 = new YIe()),
        (result2.optional = result.optional),
        currentConsumer.demands.set(arg1, result2)),
      currentConsumer.kind)
    ) {
      case s4.Canvas:
        result2.distanceSquared = Math.min(
          result2.distanceSquared,
          this.distanceSquaredToCamera(arg2.getWorldBounds()),
        );
        break;
      case s4.Tile:
        (this.tileConsumers.add(currentConsumer),
          result2.nodes[result2.nodes.length - 1] !== arg2 && result2.nodes.push(arg2));
        break;
      case s4.RasterExport:
      case s4.PdfExport:
        break;
      default: {
        let kind = currentConsumer.kind;
        throw Error(`Unhandled asset consumer kind ${kind}`);
      }
    }
    return result;
  }
  requestImage(arg1, arg2, arg3) {
    let currentConsumer = this.currentConsumer,
      value = currentConsumer?.demands.get(arg1.url);
    if (currentConsumer == null || value == null)
      throw Error(`requestImage called for "${arg1.url}" without requestAsset in the current frame`);
    value.dimension = Math.max(value.dimension, arg2);
    let value2;
    switch (currentConsumer.kind) {
      case s4.Canvas:
      case s4.Tile:
      case s4.RasterExport:
        ((value2 = arg1.base),
          (arg1.detail.state === a4.Ready || arg3?.allowDowngrade === false) &&
            this.isBaseTooSmall(arg1, arg2) &&
            (value2 = arg1.detail));
        break;
      case s4.PdfExport:
        value2 = arg1.pdf;
        break;
      default: {
        let kind = currentConsumer.kind;
        throw Error(`Unhandled asset consumer kind ${kind}`);
      }
    }
    if (value2.state === a4.Ready) return ((value2.lastUsedFrame = this.frame), value2.image);
  }
  distanceSquaredToCamera(arg1) {
    let bounds = this.sceneManager.camera.bounds,
      result = Math.max(arg1.minX - bounds.centerX, 0, bounds.centerX - arg1.maxX),
      result2 = Math.max(arg1.minY - bounds.centerY, 0, bounds.centerY - arg1.maxY);
    return _3(result, result2, result, result2);
  }
  isBaseTooSmall(arg1, arg2) {
    if (!this.hasGpu) return false;
    switch (arg1.status.kind) {
      case i4.Resolved: {
        let { width, height } = arg1.status;
        return Math.max(width, height) > 512 && arg2 > AIe(width, height);
      }
      case i4.Unresolved:
        return true;
      case i4.Unavailable:
        return false;
      default: {
        let status = arg1.status;
        throw Error(`Unhandled asset status ${status}`);
      }
    }
  }
  isDetailNeeded(arg1) {
    return arg1.texturesDemanded && this.isBaseTooSmall(arg1, arg1.demandDimension);
  }
  neededSlots(arg1) {
    let number = 0;
    arg1.status.kind === i4.Unavailable ||
      arg1.loadFailed ||
      arg1.isLoading ||
      (arg1.source.kind !== l4.Url && arg1.source.previewBytes == null) ||
      (arg1.base.state === a4.NotLoaded && arg1.texturesDemanded && (number |= 1),
      arg1.detail.state === a4.NotLoaded && this.isDetailNeeded(arg1) && (number |= 2),
      arg1.pdf.state === a4.NotLoaded && arg1.pdfDemanded && (number |= 4),
      arg1.thumbnail.state === a4.NotLoaded && arg1.thumbnailDemanded && (number |= 8));
    return number;
  }
  hasPendingLoads(arg1) {
    for (let value of arg1.demands.keys()) {
      let result = this.assets.get(value);
      if (
        result != null &&
        (result.isLoading || (this.activeLoads > 0 && this.neededSlots(result) !== 0))
      )
        return true;
    }
    return false;
  }
  async waitForLoads(arg1) {
    for (; this.hasPendingLoads(arg1); )
      await new Promise((arg12) => {
        this.loadWaiters.push(arg12);
      });
  }
  reconcile() {
    for (let value2 of this.assets.values())
      ((value2.texturesDemanded = false),
        (value2.pdfDemanded = false),
        (value2.exportDemanded = false),
        (value2.thumbnailDemanded = false),
        (value2.demandDimension = 0),
        (value2.demandDistanceSquared = 1 / 0));
    for (let value2 of this.consumers) this.applyDemands(value2);
    for (let value2 of this.visibleConsumers) this.applyDemands(value2);
    for (let value2 of this.thumbnailListeners.keys()) {
      let result = this.assets.get(value2);
      result ?? ((result = new u4(value2)), this.assets.set(value2, result));
      result.lastDemandedFrame = this.frame;
      result.thumbnailDemanded = true;
    }
    let items = [],
      items2 = [],
      number = 0,
      number2 = 0;
    for (let value2 of this.assets.values())
      (value2.pdf.state === a4.Ready && !value2.pdfDemanded && value2.pdf.unload(),
        value2.thumbnail.state === a4.Ready && !value2.thumbnailDemanded && value2.thumbnail.unload(),
        value2.base.state === a4.Ready &&
          ((number += value2.baseTextureBytes()), value2.isDemanded || items.push(value2)),
        value2.detail.state === a4.Ready &&
          ((number2 += value2.detailTextureBytes()),
          this.isDetailNeeded(value2) || items2.push(value2)));
    if (number2 > RIe) {
      items2.sort(jvt);
      for (let value2 of items2) {
        if (number2 <= RIe) break;
        number2 -= value2.detailTextureBytes();
        value2.detail.unload();
      }
    }
    let value = 1 / 0;
    if ((this.hasGpu && (value = BIe), number > value)) {
      items.sort(Mvt);
      for (let value2 of items) {
        if (number <= value) break;
        number -= value2.baseTextureBytes();
        value2.source.kind === l4.Url && !value2.thumbnailDemanded
          ? this.destroyAsset(value2)
          : (value2.base.unload(), value2.detail.unload());
      }
    }
    this.scheduleLoads();
  }
  applyDemands(arg1) {
    let value = 1 / 0;
    arg1.worldBounds != null && (value = this.distanceSquaredToCamera(arg1.worldBounds));
    for (let [value2, value3] of arg1.demands) {
      let result = this.assets.get(value2);
      if (
        (result == null &&
          !value2.startsWith(`pencil:pending-image-`) &&
          ((result = new u4(value2)),
          (result.optional = value3.optional),
          this.assets.set(value2, result)),
        result != null)
      )
        switch (((result.lastDemandedFrame = this.frame), arg1.kind)) {
          case s4.Canvas:
            ((result.texturesDemanded = true),
              (result.demandDimension = Math.max(result.demandDimension, value3.dimension)),
              (result.demandDistanceSquared = Math.min(
                result.demandDistanceSquared,
                value3.distanceSquared,
              )));
            break;
          case s4.Tile:
            ((result.texturesDemanded = true),
              (result.demandDimension = Math.max(result.demandDimension, value3.dimension)),
              (result.demandDistanceSquared = Math.min(result.demandDistanceSquared, value)));
            break;
          case s4.RasterExport:
            ((result.texturesDemanded = true),
              (result.exportDemanded = true),
              (result.demandDimension = Math.max(result.demandDimension, value3.dimension)));
            break;
          case s4.PdfExport:
            ((result.pdfDemanded = true), (result.exportDemanded = true));
            break;
          default: {
            let kind = arg1.kind;
            throw Error(`Unhandled asset consumer kind ${kind}`);
          }
        }
    }
  }
  get hasGpu() {
    return this.sceneManager.skiaRenderer.canvas.grContext != null;
  }
  scheduleLoads() {
    if (!this.sceneManager.skiaRenderer.canvas.isContextLost) {
      let number = 0,
        items = [];
      for (let value of this.assets.values()) {
        let state = value.detail.state;
        switch (state) {
          case a4.Loading:
          case a4.Decoded:
            number += value.detailTextureBytes();
            break;
          case a4.Ready:
            this.isDetailNeeded(value) && (number += value.detailTextureBytes());
            break;
          case a4.NotLoaded:
            break;
          default:
            throw Error(`Unhandled asset slot state ${state}`);
        }
        this.neededSlots(value) !== 0 && items.push(value);
      }
      items.sort(Avt);
      for (let value of items) {
        if (this.activeLoads >= 5) break;
        let result = this.neededSlots(value),
          result2 = value.detailTextureBytes();
        result & 2 && number + result2 > zIe && (result &= -3);
        result !== 0 &&
          (result & 1 && (value.base.state = a4.Loading),
          result & 2 && ((value.detail.state = a4.Loading), (number += result2)),
          result & 4 && (value.pdf.state = a4.Loading),
          result & 8 && (value.thumbnail.state = a4.Loading),
          this.startLoad(value));
      }
    }
    if (this.loadWaiters.length > 0) {
      let loadWaiters = this.loadWaiters;
      this.loadWaiters = [];
      for (let value of loadWaiters) value();
    }
  }
  startLoad(arg1) {
    this.activeLoads++;
    this.load(arg1).finally(() => {
      this.activeLoads--;
      this.scheduleLoads();
    });
  }
  async load(arg1) {
    let value = arg1.base.state === a4.Loading,
      value2 = arg1.detail.state === a4.Loading,
      value3 = arg1.pdf.state === a4.Loading,
      value4 = arg1.thumbnail.state === a4.Loading,
      ImageBase = fb.ImageBase;
    arg1.exportDemanded ? (ImageBase = fb.ExportAsset) : value2 && (ImageBase = fb.ImageDetail);
    try {
      let value5,
        source = arg1.source;
      switch (source.kind) {
        case l4.Url:
          value5 = await this.sceneManager.resourceLoader.fetch(arg1.url, ImageBase);
          break;
        case l4.Producer:
          if (source.previewBytes == null) {
            this.cancelLoad(arg1);
            return;
          }
          value5 = source.previewBytes.slice(0);
          break;
        default:
          throw Error(`Unhandled asset source ${source}`);
      }
      if (arg1.destroyed) return;
      if (value5.byteLength === 0) throw new HC(`"${arg1.url}" is empty`);
      let result = Wr(new Uint8Array(value5));
      if (result == null || !VIe.includes(result.ext))
        throw new HC(`"${arg1.url}" is not a supported image (${result?.mime ?? `unknown type`})`);
      if (
        (value4 && (await this.decodeThumbnail(arg1, value5.slice(0))),
        value3 && this.decodeWithSkia(arg1, arg1.pdf, value5),
        value || value2)
      ) {
        let grContext = this.sceneManager.skiaRenderer.canvas.grContext;
        grContext == null
          ? (value && this.decodeWithSkia(arg1, arg1.base, value5), this.cancelLoad(arg1))
          : await this.decodeWithWorker(arg1, value5, grContext);
      }
    } catch (error) {
      if (arg1.destroyed) return;
      if (error instanceof pb) {
        this.markUnavailable(arg1);
        return;
      }
      if (((arg1.loadFailed = true), this.cancelLoad(arg1), arg1.status.kind === i4.Resolved)) {
        error instanceof HC || error instanceof WWe || error instanceof Ua
          ? assetManagerLogger.error(error)
          : v2(error);
        return;
      }
      if ((this.markUnavailable(arg1), arg1.optional)) return;
      if (arg1.source.kind === l4.Producer) {
        v2(error);
        _x.error(
          j4().formatMessage({
            id: `assets.toast.imageLoadFailed`,
            defaultMessage: `Failed to load image`,
          }),
        );
        return;
      }
      let result = Vi(arg1.url, this.sceneManager.documentManager.document.uri);
      error instanceof HC
        ? _x.error(
            j4().formatMessage(
              {
                id: `assets.toast.invalidImage`,
                defaultMessage: `Image asset “{url}” is not a valid image`,
              },
              {
                url: result,
              },
            ),
          )
        : error instanceof WWe
          ? _x.error(
              j4().formatMessage(
                {
                  id: `assets.toast.loadFailed`,
                  defaultMessage: `Failed to load “{url}”`,
                },
                {
                  url: result,
                },
              ),
            )
          : error instanceof Ua
            ? _x.error(
                j4().formatMessage(
                  {
                    id: `assets.toast.loadFailedWithReason`,
                    defaultMessage: `Failed to load “{url}”: {reason}`,
                  },
                  {
                    url: result,
                    reason: error.message,
                  },
                ),
              )
            : (v2(error),
              _x.error(
                j4().formatMessage(
                  {
                    id: `assets.toast.loadFailed`,
                    defaultMessage: `Failed to load “{url}”`,
                  },
                  {
                    url: result,
                  },
                ),
              ));
    }
  }
  cancelLoad(arg1) {
    arg1.base.state === a4.Loading && arg1.base.unload();
    arg1.thumbnail.state === a4.Loading &&
      (arg1.thumbnail.unload(), this.notifyThumbnailListeners(arg1.url));
    arg1.detail.state === a4.Loading && arg1.detail.unload();
    arg1.pdf.state === a4.Loading && arg1.pdf.unload();
  }
  async decodeThumbnail(arg1, arg2) {
    let value = await this.transcodeImage({
      bytes: arg2,
      format: e4.PNG,
      minDimension: 0,
      maxDimension: 512,
    });
    arg1.destroyed ||
      arg1.thumbnail.state !== a4.Loading ||
      (arg1.thumbnailDemanded
        ? ((arg1.thumbnail.state = a4.Ready),
          (arg1.thumbnail.thumbnail = {
            status: o4.Ready,
            url: URL.createObjectURL(
              new Blob([value.bytes], {
                type: `image/png`,
              }),
            ),
            width: value.width,
            height: value.height,
          }),
          this.notifyThumbnailListeners(arg1.url))
        : arg1.thumbnail.unload());
  }
  decodeWithSkia(arg1, arg2, arg3) {
    let result = q.Images.deferredFromEncodedData(arg3, q.AlphaType.Premul);
    if (!result) throw new HC(`Failed to decode "${arg1.url}"`);
    this.resolveAsset(arg1, result.width(), result.height());
    arg2.state === a4.Loading
      ? ((arg2.state = a4.Ready), (arg2.image = result), this.invalidateDependents(arg1.url))
      : result.delete();
  }
  async decodeWithWorker(arg1, arg2, arg3) {
    let number = 0;
    arg1.detail.state === a4.Loading && (number = Math.min(r4, arg3.maxTextureSize()));
    let options = {
        format: {
          type: `file`,
        },
        bytes: arg2,
        wantBase: arg1.base.state === a4.Loading,
        detailMaxDimension: number,
        requestedDimension: arg1.demandDimension,
      },
      value;
    try {
      value = await this.decoder.call(OIe.Decode, options);
    } catch (error) {
      throw new HC(`Failed to decode "${arg1.url}": ${error}`);
    }
    arg1.destroyed
      ? jIe(value)
      : (this.resolveAsset(arg1, value.width, value.height),
        value.base != null &&
          (arg1.base.state === a4.Loading
            ? ((arg1.base.state = a4.Decoded),
              (arg1.base.pendingUpload = value.base),
              this.baseUploads.push({
                asset: arg1,
                slot: arg1.base,
                bitmap: value.base,
              }))
            : value.base.close()),
        value.detail != null &&
          (arg1.detail.state === a4.Loading
            ? ((arg1.detail.state = a4.Decoded),
              (arg1.detail.pendingUpload = value.detail),
              this.detailUploads.push({
                asset: arg1,
                slot: arg1.detail,
                bitmap: value.detail,
              }))
            : value.detail.close()),
        this.cancelLoad(arg1),
        this.sceneManager.requestFrame());
  }
  transcodeImage(arg1) {
    let result = Wr(new Uint8Array(arg1.bytes));
    if (result == null || !VIe.includes(result.ext))
      throw new HC(
        `Requested image for transcoding has unsupported type (${result?.mime ?? `unknown type`})`,
      );
    return typeof OffscreenCanvas > `u`
      ? Promise.resolve(this.transcodeWithSkia(arg1))
      : this.decoder.call(OIe.Transcode, arg1);
  }
  transcodeWithSkia(arg1) {
    let result = q.Images.deferredFromEncodedData(arg1.bytes, q.AlphaType.Premul);
    if (result == null) throw new HC(`Failed to decode the image`);
    let result2 = n4(result.width(), result.height(), arg1.minDimension, arg1.maxDimension),
      result3 = q.MakeSurface(result2.width, result2.height);
    if (result3 == null)
      throw (
        result.delete(),
        Error(`Failed to create a ${result2.width}x${result2.height} surface for the resized image`)
      );
    result3
      .getCanvas()
      .drawImageRect(
        result,
        [0, 0, result.width(), result.height()],
        [0, 0, result2.width, result2.height],
        void 0,
        true,
        q.FilterMode.Linear,
        q.MipmapMode.Linear,
      );
    result.delete();
    let result4 = result3.makeImageSnapshot(),
      result5 = result4.encodeToBytes(void 0, Nvt(arg1.format), arg1.quality);
    if ((result4.delete(), result3.delete(), result5 == null))
      throw Error(`Failed to encode the resized image`);
    return {
      bytes: result5.buffer,
      width: result2.width,
      height: result2.height,
    };
  }
  flushUploads(arg1) {
    if (this.baseUploads.length === 0 && this.detailUploads.length === 0) return;
    let result = performance.now(),
      canvas = this.sceneManager.skiaRenderer.canvas,
      grContext = canvas.grContext;
    for (;;) {
      let value = this.baseUploads.shift() ?? this.detailUploads.shift();
      if (value == null) break;
      let asset = value.asset,
        slot = value.slot;
      if (slot.state === a4.Decoded && slot.pendingUpload === value.bitmap) {
        let value2 = arg1 || slot === asset.base || this.isDetailNeeded(asset);
        if (grContext != null && !canvas.isContextLost && value2) {
          let result2 = cUe(grContext, value.bitmap);
          slot.unload();
          result2 == null
            ? ((asset.loadFailed = true), v2(Error(`Failed to upload "${asset.url}" to the GPU`)))
            : ((slot.state = a4.Ready), (slot.image = result2), this.invalidateDependents(asset.url));
        } else slot.unload();
      }
      if (!arg1 && performance.now() - result >= 5) break;
    }
    (this.baseUploads.length > 0 || this.detailUploads.length > 0) && this.sceneManager.requestFrame();
    this.scheduleLoads();
  }
  resolveAsset(arg1, arg2, arg3) {
    arg1.status.kind === i4.Unresolved &&
      ((arg1.status = {
        kind: i4.Resolved,
        width: arg2,
        height: arg3,
      }),
      this.watchAssetFile(arg1));
  }
  watchAssetFile(arg1) {
    let result = Fi.from(arg1.url);
    result != null &&
      (result.isRelative ||
        result.scheme === `file:` ||
        this.sceneManager.resourceLoader.isDocumentFolderUrl(arg1.url)) &&
      (arg1.unwatchFile = this.sceneManager.resourceLoader.watchFile(result, () => {
        this.invalidateAsset(arg1.url);
      }));
  }
  invalidateAsset(arg1) {
    let result = this.assets.get(arg1);
    result != null && (this.destroyAsset(result), this.invalidateDependents(arg1), this.reconcile());
  }
  destroyAsset(arg1) {
    arg1.destroyed ||
      ((arg1.destroyed = true),
      this.assets.delete(arg1.url),
      this.producingAssets.delete(arg1),
      arg1.unwatchFile != null && (arg1.unwatchFile(), (arg1.unwatchFile = void 0)),
      arg1.base.unload(),
      arg1.detail.unload(),
      arg1.pdf.unload(),
      arg1.thumbnail.unload(),
      this.notifyThumbnailListeners(arg1.url));
  }
  markUnavailable(arg1) {
    arg1.status = {
      kind: i4.Unavailable,
    };
    this.cancelLoad(arg1);
    this.invalidateDependents(arg1.url);
    this.notifyThumbnailListeners(arg1.url);
  }
  invalidateDependents(arg1) {
    for (let value of this.tileConsumers) {
      let result = value.demands.get(arg1);
      if (result != null) for (let value2 of result.nodes) value2.destroyed || value2.damage();
    }
  }
  destroyAllAssets() {
    let result = Array.from(this.assets.values());
    for (let value of result) this.destroyAsset(value);
    this.baseUploads = [];
    this.detailUploads = [];
  }
  clear() {
    this.destroyAllAssets();
    this.scheduleLoads();
  }
  destroy() {
    this.thumbnailListeners.clear();
    this.tileConsumers.clear();
    this.clear();
    this.decoder.terminate();
  }
  readStats(arg1) {
    arg1.assets = this.assets.size;
    arg1.demanded = 0;
    arg1.detailNeeded = 0;
    arg1.detailReady = 0;
    arg1.gpuBaseBytes = 0;
    arg1.gpuDetailBytes = 0;
    for (let value of this.assets.values())
      (value.base.state === a4.Ready && (arg1.gpuBaseBytes += value.baseTextureBytes()),
        value.detail.state === a4.Ready && (arg1.gpuDetailBytes += value.detailTextureBytes()),
        value.isDemanded &&
          (arg1.demanded++,
          value.status.kind === i4.Resolved &&
            this.isBaseTooSmall(value, value.demandDimension) &&
            (arg1.detailNeeded++, value.detail.state === a4.Ready && arg1.detailReady++)));
    arg1.activeLoads = this.activeLoads;
    arg1.maxActiveLoads = 5;
    arg1.retries = this.sceneManager.resourceLoader.retryingFetches;
    arg1.queuedBaseUploads = this.baseUploads.length;
    arg1.queuedDetailUploads = this.detailUploads.length;
    this.hasGpu
      ? ((arg1.gpuBaseSoftBudgetBytes = BIe),
        (arg1.gpuDetailSoftBudgetBytes = RIe),
        (arg1.gpuDetailHardLimitBytes = zIe))
      : ((arg1.gpuBaseSoftBudgetBytes = 1 / 0),
        (arg1.gpuDetailSoftBudgetBytes = 1 / 0),
        (arg1.gpuDetailHardLimitBytes = 1 / 0));
  }
};
var Fvt = 12;
var Ivt = 68;
var UC = 140;
var WC = 8;
var Lvt = 15;
var GC = 8;
var Rvt = u6(`#3a3a3c`);
var zvt = u6(`#ff453a`);
function KC(arg1) {
  let value = arg1 / 1048576;
  return value >= 1024 ? `${(value / 1024).toFixed(2)} GB` : `${value.toFixed(1)} MB`;
}

var qC = class extends Ux {
  constructor(arg1) {
    super(arg1);
    this.primary = 0;
    this.paint = void 0;
    this.primaryColor = u6(arg1.primaryColor);
  }
  render(arg1, arg2) {
    this.paint ?? ((this.paint = new q.Paint()), this.paint.setAntiAlias(true));
    let paint = this.paint,
      relativeBounds = this.getRelativeBounds(),
      value = relativeBounds.height / 2;
    paint.setColor(Rvt);
    arg2.drawRRect(
      q.RRectXY(
        q.XYWHRect(relativeBounds.left, relativeBounds.top, relativeBounds.width, relativeBounds.height),
        value,
        value,
      ),
      paint,
    );
    let result = Math.max(1, this.primary),
      value2 = (relativeBounds.width * this.primary) / result;
    value2 > 0 &&
      (paint.setColor(this.primaryColor),
      arg2.drawRRect(
        q.RRectXY(
          q.XYWHRect(relativeBounds.left, relativeBounds.top, value2, relativeBounds.height),
          value,
          value,
        ),
        paint,
      ));
    this.primary > 1 &&
      (paint.setColor(zvt),
      arg2.drawRRect(
        q.RRectXY(
          q.XYWHRect(
            relativeBounds.left + relativeBounds.width - 2,
            relativeBounds.top - 2,
            2,
            relativeBounds.height + 4,
          ),
          1,
          1,
        ),
        paint,
      ));
  }
  destroy() {
    super.destroy();
    this.paint != null && (this.paint.delete(), (this.paint = void 0));
  }
};
var Bvt = class extends Ux {
  constructor(arg1) {
    super({
      ...arg1,
      width: GC,
      height: Lvt,
    });
    this.paint = void 0;
    this.color = u6(arg1.color);
  }
  render(arg1, arg2) {
    this.paint ?? ((this.paint = new q.Paint()), this.paint.setAntiAlias(true));
    let relativeBounds = this.getRelativeBounds(),
      value = relativeBounds.top + Math.round((relativeBounds.height - GC) / 2);
    this.paint.setColor(this.color);
    arg2.drawRRect(q.RRectXY(q.XYWHRect(relativeBounds.left, value, GC, GC), 2, 2), this.paint);
  }
  destroy() {
    super.destroy();
    this.paint != null && (this.paint.delete(), (this.paint = void 0));
  }
};
function JC(arg1, arg2) {
  arg1.props.content !== arg2 && ((arg1.props.content = arg2), (arg1.dirtyParagraph = true));
}

var Vvt = class {
  constructor(arg1) {
    this.stats = new kvt();
    this.manager = arg1;
    let skiaRenderer = arg1.skiaRenderer;
    this.header = new Gx(skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 15,
      },
      fontFamily: `JetBrains Mono`,
      fontWeight: `400`,
      color: `#ffffff`,
      textAlign: `left`,
      content: ``,
    });
    this.detailMeter = new qC({
      width: UC,
      height: WC,
      primaryColor: `#30d158`,
    });
    this.detailValue = new Gx(skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 15,
      },
      fontFamily: `JetBrains Mono`,
      fontWeight: `400`,
      color: `#ffffff`,
      textAlign: `left`,
      content: ``,
    });
    this.loadsMeter = new qC({
      width: UC,
      height: WC,
      primaryColor: `#ff9f0a`,
    });
    this.loadsValue = new Gx(skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 15,
      },
      fontFamily: `JetBrains Mono`,
      fontWeight: `400`,
      color: `#ffffff`,
      textAlign: `left`,
      content: ``,
    });
    this.detailGpuMeter = new qC({
      width: UC,
      height: WC,
      primaryColor: `#0a84ff`,
    });
    this.detailGpuValue = new Gx(skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 15,
      },
      fontFamily: `JetBrains Mono`,
      fontWeight: `400`,
      color: `#ffffff`,
      textAlign: `left`,
      content: ``,
    });
    this.baseGpuMeter = new qC({
      width: UC,
      height: WC,
      primaryColor: `#64d2ff`,
    });
    this.baseGpuValue = new Gx(skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 15,
      },
      fontFamily: `JetBrains Mono`,
      fontWeight: `400`,
      color: `#ffffff`,
      textAlign: `left`,
      content: ``,
    });
    this.footer = new Gx(skiaRenderer, {
      renderAsPath: false,
      fontSize: 11,
      strut: {
        fontSize: 11,
        lineHeight: 15,
      },
      fontFamily: `JetBrains Mono`,
      fontWeight: `400`,
      color: `#9a9a9e`,
      textAlign: `left`,
      content: ``,
    });
    let items = [],
      items2 = [
        {
          label: `detail`,
          meter: this.detailMeter,
          value: this.detailValue,
        },
        {
          label: `loads`,
          meter: this.loadsMeter,
          value: this.loadsValue,
        },
        {
          label: `base gpu`,
          meter: this.baseGpuMeter,
          value: this.baseGpuValue,
        },
        {
          label: `detail gpu`,
          meter: this.detailGpuMeter,
          value: this.detailGpuValue,
        },
      ];
    for (let value2 of items2) {
      let value3 = new Gx(skiaRenderer, {
        renderAsPath: false,
        fontSize: 11,
        strut: {
          fontSize: 11,
          lineHeight: 15,
        },
        fontFamily: `JetBrains Mono`,
        fontWeight: `400`,
        color: `#9a9a9e`,
        textAlign: `left`,
        content: value2.label,
        width: Ivt,
        textGrowth: `fixed-width`,
      });
      items.push(
        new Wx({
          layout: z6.Horizontal,
          alignItems: H6.Center,
          childSpacing: 8,
          children: [value3, value2.meter, value2.value],
        }),
      );
    }
    let items3 = [
        {
          label: `detail`,
          tint: v3t,
        },
        {
          label: `missing detail`,
          tint: y3t,
        },
        {
          label: `base`,
          tint: b3t,
        },
        {
          label: `loading`,
          tint: x3t,
        },
      ],
      items4 = [];
    for (let value2 of items3) {
      let value3 = new Bvt({
          color: value2.tint.slice(0, 7),
        }),
        value4 = new Gx(skiaRenderer, {
          renderAsPath: false,
          fontSize: 11,
          strut: {
            fontSize: 11,
            lineHeight: Lvt,
          },
          fontFamily: `JetBrains Mono`,
          fontWeight: `400`,
          color: `#9a9a9e`,
          textAlign: `left`,
          content: value2.label,
        });
      items4.push(
        new Wx({
          layout: z6.Horizontal,
          childSpacing: 4,
          children: [value3, value4],
        }),
      );
    }
    let value = new Wx({
      padding: [6, 0, 0, 0],
      childSpacing: 2,
      children: [
        new Gx(skiaRenderer, {
          renderAsPath: false,
          fontSize: 11,
          strut: {
            fontSize: 11,
            lineHeight: Lvt,
          },
          fontFamily: `JetBrains Mono`,
          fontWeight: `400`,
          color: `#ffffff`,
          textAlign: `left`,
          content: `Canvas overlay`,
        }),
        new Wx({
          layout: z6.Horizontal,
          childSpacing: 10,
          children: items4,
        }),
      ],
    });
    this.container = new Wx({
      padding: [6, 8, 6, 8],
      childSpacing: 2,
      backgroundColor: `#1c1c1e`,
      opacity: 0.9,
      cornerRadius: 6,
      children: [this.header, ...items, this.footer, value],
    });
  }
  render(arg1, arg2) {
    let stats = this.stats;
    this.manager.assetManager.readStats(stats);
    JC(this.header, `assets ${stats.assets}  demanded ${stats.demanded}`);
    stats.detailNeeded > 0
      ? (this.detailMeter.primary = stats.detailReady / stats.detailNeeded)
      : (this.detailMeter.primary = 0);
    JC(this.detailValue, `${stats.detailReady}/${stats.detailNeeded}`);
    stats.maxActiveLoads > 0
      ? (this.loadsMeter.primary = stats.activeLoads / stats.maxActiveLoads)
      : (this.loadsMeter.primary = 0);
    let text = `${stats.activeLoads}/${stats.maxActiveLoads}`;
    stats.retries > 0 && (text += `  retries ${stats.retries}`);
    JC(this.loadsValue, text);
    let text2 = `unbounded`;
    Number.isFinite(stats.gpuDetailSoftBudgetBytes)
      ? ((text2 = KC(stats.gpuDetailSoftBudgetBytes)),
        (this.detailGpuMeter.primary = stats.gpuDetailBytes / stats.gpuDetailSoftBudgetBytes))
      : (this.detailGpuMeter.primary = 0);
    let text3 = `${KC(stats.gpuDetailBytes)} / ${text2}`;
    Number.isFinite(stats.gpuDetailHardLimitBytes) &&
      (text3 += `  max ${KC(stats.gpuDetailHardLimitBytes)}`);
    JC(this.detailGpuValue, text3);
    let text4 = `unbounded`;
    Number.isFinite(stats.gpuBaseSoftBudgetBytes)
      ? ((text4 = KC(stats.gpuBaseSoftBudgetBytes)),
        (this.baseGpuMeter.primary = stats.gpuBaseBytes / stats.gpuBaseSoftBudgetBytes))
      : (this.baseGpuMeter.primary = 0);
    JC(this.baseGpuValue, `${KC(stats.gpuBaseBytes)} / ${text4}`);
    JC(this.footer, `uploads base ${stats.queuedBaseUploads}  detail ${stats.queuedDetailUploads}`);
    this.container.performLayout();
    let nodeBounds = this.container.getNodeBounds(),
      camera = this.manager.camera;
    arg2.save();
    arg2.translate(Math.round(camera.screenWidth - nodeBounds.width - Fvt), Fvt);
    this.container.render(arg1, arg2, Ow.Canvas);
    arg2.restore();
  }
  destroy() {
    this.container.destroy();
  }
};
var YC = class {
  constructor(arg1) {
    this.value = arg1;
    this.refcount = 1;
  }
  ref() {
    this.refcount++;
    return this;
  }
  unref() {
    this.refcount--;
    this.refcount === 0 && this.value.delete();
    return this;
  }
};
var Hvt = 2048;
var Uvt = class {
  constructor(arg1) {
    this.sceneManager = arg1;
    this.cache = new Map();
    this.releaseEntry = (arg12) => {
      this.sceneManager.sdfManager.releaseImageSDF(arg12.texture.value);
      arg12.texture.unref();
    };
  }
  getContent(arg1, arg2, arg3, arg4) {
    let result = Cw(arg1, arg2);
    return this.getTexture(
      arg1,
      arg2,
      0,
      this.sceneManager.skiaRenderer.contentJob(
        arg1,
        result,
        ...Wvt(result.width, result.height, arg4),
        {
          node: arg1,
          binding: arg2,
        },
      ),
      arg3,
    );
  }
  getBackdrop(arg1, arg2, arg3, arg4) {
    let result = Cw(arg1, arg2);
    return this.getTexture(
      arg1,
      arg2,
      1,
      this.sceneManager.skiaRenderer.backdropJob(
        arg1,
        result,
        ...Wvt(result.width, result.height, arg4),
      ),
      arg3,
    );
  }
  getTexture(arg1, arg2, arg3, arg4, arg5) {
    if (arg5 === Ow.Prefetch) Iw(this.sceneManager.skiaRenderer, arg4);
    else
      return kw(arg5)
        ? this.getEntry(arg1, arg2, arg3, arg4, arg5)?.texture.ref()
        : this.capture(arg4, arg5);
  }
  getEntry(arg1, arg2, arg3, arg4, arg5) {
    let result = this.cache.get(arg1);
    result || ((result = new Map()), this.cache.set(arg1, result));
    let text = `${arg2.property},${arg2.index},${arg3}`,
      result2 = result.get(text);
    if (
      (result2 &&
        (result2.texture.value.width() !== arg4.width ||
          result2.texture.value.height() !== arg4.height ||
          (arg3 === 0 && result2.descendantsChangedGeneration !== arg1.descendantsChangedGeneration)) &&
        (this.releaseEntry(result2), result.delete(text), (result2 = void 0)),
      !result2)
    ) {
      let result3 = this.capture(arg4, arg5);
      if (!result3) return;
      result2 = {
        binding: arg2,
        role: arg3,
        texture: result3,
        descendantsChangedGeneration: arg1.descendantsChangedGeneration,
      };
      result.set(text, result2);
    }
    return result2;
  }
  releaseBackdrop(arg1) {
    let result = this.cache.get(arg1);
    if (result)
      for (let [value, value2] of result)
        value2.role === 1 && (this.releaseEntry(value2), result.delete(value));
  }
  clearForNode(arg1, arg2) {
    let result = this.cache.get(arg1);
    result &&
      (arg2
        ? result.forEach((item, index) => {
            item.role === 0 &&
              ant(item.binding, arg2) > 0 &&
              (this.releaseEntry(item), result.delete(index));
          })
        : (result.forEach(this.releaseEntry), this.cache.delete(arg1)));
  }
  clear() {
    this.cache.forEach((item) => {
      item.forEach(this.releaseEntry);
    });
    this.cache.clear();
  }
  capture(arg1, arg2) {
    let skiaRenderer = this.sceneManager.skiaRenderer,
      result = skiaRenderer.surface.makeSurface({
        width: arg1.width,
        height: arg1.height,
      });
    if (!result) return;
    Fw(skiaRenderer, result.getCanvas(), arg1, kw(arg2) ? Ow.Backdrop : arg2);
    let result2 = result.makeImageSnapshot();
    result.delete();
    let result3 = result2.makeCopyWithDefaultMipmaps();
    result2.delete();
    return new YC(result3);
  }
};
function Wvt(arg1, arg2, arg3) {
  let value = Math.max(arg1, arg2) * arg3,
    value2 = (arg3 * Math.min(value, Hvt)) / value;
  return [Math.ceil(arg1 * value2), Math.ceil(arg2 * value2), value2];
}

var Gvt = 0.2;
var Kvt = 80;
var qvt = 0.5;
var Jvt = 0.7;
var Yvt = 18;
var Xvt = 2;
var XC = 2;
var Zvt = 0.6;
var Qvt = 0.2;
var ZC = 3;
var QC = 10;
var $vt = 2e4;
var eyt = class {
  constructor(arg1) {
    this.fade = 0;
    this.pulseStart = 0;
    this.shownMarked = [];
    this.marksFade = 0;
    this.manager = arg1;
  }
  get focused() {
    return this._focused;
  }
  setFocused(arg1) {
    arg1.destroyed || ((this._focused = arg1), (this.shownNode = arg1), this.manager.requestFrame());
  }
  focus(arg1) {
    if (arg1.destroyed) return;
    this._focused = arg1;
    this.shownNode = arg1;
    this.pulseStart = this.manager.currentTime;
    let camera = this.manager.camera,
      visualWorldBounds = arg1.getVisualWorldBounds(),
      result = Math.min(camera.fitZoom(visualWorldBounds, Kvt), 1);
    camera.zoom < result * qvt
      ? camera.zoomToBounds(visualWorldBounds, Kvt, {
          animate: true,
          maxZoom: result,
        })
      : camera.ensureVisible(visualWorldBounds, {
          padding: Kvt,
          animate: true,
        });
    this.manager.requestFrame();
  }
  clearFocus() {
    this._focused != null && ((this._focused = void 0), this.manager.requestFrame());
  }
  setMarked(arg1) {
    this.marked = arg1;
    arg1 != null && (this.shownMarked = arg1);
    this.manager.requestFrame();
  }
  update() {
    let manager = this.manager,
      value = manager.deltaTime / Gvt;
    this._focused != null && manager.currentTime - this.pulseStart < Jvt * 1e3 && manager.requestFrame();
    let value2 = this._focused == null ? 0 : 1;
    this.fade !== value2 &&
      ((this.fade =
        value2 > this.fade ? Math.min(value2, this.fade + value) : Math.max(value2, this.fade - value)),
      this.fade === 0 && (this.shownNode = void 0),
      manager.requestFrame());
    let number = 0;
    this.marked != null && this.marked.length <= $vt && (number = 1);
    this.marksFade !== number &&
      ((this.marksFade =
        number > this.marksFade
          ? Math.min(number, this.marksFade + value)
          : Math.max(number, this.marksFade - value)),
      this.marksFade === 0 && (this.shownMarked = []),
      manager.requestFrame());
  }
  render(arg1) {
    this.marksFade > 0 && this.renderDim(arg1);
    let manager = this.manager,
      shownNode = this.shownNode;
    if (
      this.fade === 0 ||
      shownNode == null ||
      shownNode.destroyed ||
      !manager.isOnActivePage(shownNode)
    )
      return;
    let camera = manager.camera,
      renderBounds = camera.renderBounds,
      zoom = camera.zoom,
      result = m3(this.fade),
      worldBounds = shownNode.getWorldBounds(),
      value = ((worldBounds.minX + worldBounds.maxX) / 2 - renderBounds.left) * zoom,
      value2 = ((worldBounds.minY + worldBounds.maxY) / 2 - renderBounds.top) * zoom,
      value3 = Math.max(worldBounds.width * zoom, QC) / 2 + XC,
      value4 = Math.max(worldBounds.height * zoom, QC) / 2 + XC,
      paint = new q.Paint();
    paint.setAntiAlias(true);
    paint.setStyle(q.PaintStyle.Stroke);
    paint.setStrokeWidth(Xvt);
    paint.setColor(Gb.LIGHT_BLUE);
    paint.setAlphaf(result);
    arg1.drawRRect(
      q.RRectXY([value - value3, value2 - value4, value + value3, value2 + value4], ZC, ZC),
      paint,
    );
    let value5 = (manager.currentTime - this.pulseStart) / 1e3;
    if (this._focused === shownNode && value5 < Jvt) {
      let result2 = d3(0, value5 / Jvt, 1),
        value6 = Yvt * m3(result2);
      paint.setAlphaf(result * (1 - result2));
      arg1.drawRRect(
        q.RRectXY(
          [
            value - value3 - value6,
            value2 - value4 - value6,
            value + value3 + value6,
            value2 + value4 + value6,
          ],
          ZC + value6,
          ZC + value6,
        ),
        paint,
      );
    }
    paint.delete();
  }
  renderDim(arg1) {
    let manager = this.manager,
      pathBuilder = new q.PathBuilder();
    pathBuilder.setFillType(q.FillType.Winding);
    this.addHoles(pathBuilder);
    let result = pathBuilder.detachAndDelete(),
      result2 = m3(this.marksFade),
      paint = new q.Paint();
    if (manager.colorScheme === `dark`) {
      let backgroundColor = manager.getBackgroundColor();
      paint.setColorComponents(
        backgroundColor[0],
        backgroundColor[1],
        backgroundColor[2],
        Zvt * result2,
      );
    } else paint.setColorComponents(0, 0, 0, Qvt * result2);
    arg1.save();
    arg1.clipPath(result, q.ClipOp.Difference, false);
    arg1.drawPaint(paint);
    arg1.restore();
    paint.delete();
    result.delete();
  }
  addHoles(arg1) {
    let camera = this.manager.camera,
      renderBounds = camera.renderBounds,
      zoom = camera.zoom,
      activePage = this.manager.activePage;
    for (let value of this.shownMarked) {
      if (value.destroyed || value.page !== activePage) continue;
      let worldBounds = value.getWorldBounds();
      if (
        worldBounds.maxX <= renderBounds.minX ||
        worldBounds.minX >= renderBounds.maxX ||
        worldBounds.maxY <= renderBounds.minY ||
        worldBounds.minY >= renderBounds.maxY
      )
        continue;
      let value2 = ((worldBounds.minX + worldBounds.maxX) / 2 - renderBounds.left) * zoom,
        value3 = ((worldBounds.minY + worldBounds.maxY) / 2 - renderBounds.top) * zoom,
        value4 = Math.max(worldBounds.width * zoom, QC) / 2 + XC,
        value5 = Math.max(worldBounds.height * zoom, QC) / 2 + XC;
      arg1.addRect([value2 - value4, value3 - value5, value2 + value4, value3 + value5]);
    }
  }
};
var tyt = class {
  constructor(arg1) {
    this.open = false;
    this.sm = arg1;
  }
  hitTest(arg1, arg2, value = this.sm.activePage) {
    let result = this.sm.selectionManager.findNodeAtWorldPosition(arg1, arg2, true, void 0, value, {
      selectBackground: true,
    });
    return this.pin(result, arg1, arg2, value);
  }
  pin(arg1, arg2, arg3, arg4) {
    let value = arg1;
    for (; value != null && value !== arg4 && !value.isUnique; ) value = value.parent;
    if (value == null || value === arg4 || value.destroyed)
      return {
        node: arg4,
        x: arg2,
        y: arg3,
      };
    let result = value.worldToLocal(arg2, arg3);
    return {
      node: value,
      x: result.x,
      y: result.y,
    };
  }
  worldPoint(arg1, arg2, arg3) {
    if (arg1.destroyed) return;
    if (arg1.isPage)
      return {
        x: arg2,
        y: arg3,
      };
    let result = arg1.localBounds();
    return arg1.getWorldMatrix().apply({
      x: d3(result.minX, arg2, result.maxX),
      y: d3(result.minY, arg3, result.maxY),
    });
  }
  handlePointerDown(arg1) {
    return this.open ? (this.sm.eventEmitter.emit(`comments:dismiss`), a7.Consumed) : a7.NotConsumed;
  }
};
var nyt = class {
  constructor(arg1, arg2, arg3, arg4) {
    this.ipc = arg1;
    this.waiting = [];
    this.handleSignIn = () => {
      let waiting = this.waiting;
      this.waiting = [];
      for (let value of waiting) value();
    };
    this.ipc.on(`did-sign-in`, this.handleSignIn, {
      signal: arg2,
    });
    this.sendAPIRequest = (arg12, arg22, arg32) =>
      d4(
        this.waitForSession().then(() => arg3(arg12, arg22, arg32)),
        arg2,
      );
    let handleAction = () => this.waitForSession();
    this.sendAPIStreamRequest = async function* (arg12, arg22, arg32, arg42) {
      await d4(handleAction(), arg2);
      let value = arg2;
      arg42 != null && (value = AbortSignal.any([arg42, arg2]));
      yield* ZIe(arg4(arg12, arg22, arg32, value), arg2);
    };
  }
  async waitForSession() {
    for (; !mx && !(await this.hasSession()); ) await new Promise((arg1) => this.waiting.push(arg1));
  }
  async hasSession() {
    try {
      let value = await this.ipc.request(`get-session`);
      return !!(value?.email && value?.token);
    } catch {
      return false;
    }
  }
};
var ryt = 2.5;
var iyt = 32;
var ayt = 1024;
var oyt = 1e3;
var syt = (function (arg1) {
  arg1[(arg1.Id = 0)] = `Id`;
  arg1[(arg1.Name = 1)] = `Name`;
  arg1[(arg1.Text = 2)] = `Text`;
  return arg1;
})({});
var $C = (function (arg1) {
  arg1[(arg1.Page = 0)] = `Page`;
  arg1[(arg1.Document = 1)] = `Document`;
  return arg1;
})({});
var cyt = class {
  constructor(arg1) {
    this._openRequest = 0;
    this._version = 0;
    this._query = ``;
    this._scope = 0;
    this._status = 0;
    this.published = [];
    this.found = [];
    this.queryCursor = 0;
    this._resultsQuery = ``;
    this.resultsMayHaveRemoved = false;
    this._currentIndex = -1;
    this.indexState = 0;
    this.indexStale = false;
    this.nodes = [];
    this.names = [];
    this.texts = [];
    this.walkParents = [];
    this.walkIndices = [];
    this.walkGeneration = 0;
    this.onPropertyChange = (arg12, arg2) => {
      switch (arg2) {
        case `name`:
        case `textContent`:
        case `reusable`:
          (this.markIndexStale(), this.published.length > 0 && this.notifyChange());
          break;
        case `children`:
        case `prototype`:
          (this.markIndexStale(),
            this.published.length > 0 &&
              ((this.resultsMayHaveRemoved = true), this.manager.requestFrame()));
      }
    };
    this.onLocaleChange = () => {
      this.markIndexStale();
      this.published.length > 0 && this.notifyChange();
    };
    this.onActivePageChange = () => {
      switch (this._scope) {
        case 0:
          this.markIndexStale();
          break;
        case 1:
          break;
        default: {
          let _scope = this._scope;
          throw Error(`Unhandled search scope ${_scope}`);
        }
      }
    };
    this.subscribe = (arg12) => (
      this.manager.eventEmitter.on(`documentSearchChangeDebounced`, arg12),
      () => {
        this.manager.eventEmitter.off(`documentSearchChangeDebounced`, arg12);
      }
    );
    this.getVersion = () => this._version;
    this.getOpenRequest = () => this._openRequest;
    this.manager = arg1;
    arg1.scenegraph.on(`nodePropertyChange`, this.onPropertyChange);
    arg1.eventEmitter.on(`activePageChange`, this.onActivePageChange);
    this.unsubscribeLocale = subscribeLocale(this.onLocaleChange);
  }
  destroy() {
    this.manager.scenegraph.off(`nodePropertyChange`, this.onPropertyChange);
    this.manager.eventEmitter.off(`activePageChange`, this.onActivePageChange);
    this.unsubscribeLocale();
  }
  get query() {
    return this._query;
  }
  open() {
    this.manager.selectionManager.clearSelection();
    this._openRequest++;
    this.notifyChange();
  }
  close() {
    this._openRequest !== 0 && ((this._openRequest = 0), this.notifyChange());
  }
  get current() {
    return this._current;
  }
  get currentIndex() {
    return this._currentIndex;
  }
  setCurrent(arg1) {
    let value = this.published[arg1];
    value == null
      ? ((this._current = void 0), (this._currentIndex = -1))
      : ((this._current = value), (this._currentIndex = arg1));
    this.notifyChange();
  }
  get resultsPattern() {
    return this._resultsPattern;
  }
  get status() {
    return this._status;
  }
  get results() {
    return this.published;
  }
  get resultsQuery() {
    return this._resultsQuery;
  }
  get scope() {
    return this._scope;
  }
  setScope(arg1) {
    arg1 !== this._scope &&
      ((this._scope = arg1),
      this.dropIndex(),
      this._pattern != null &&
        ((this.found.length = 0),
        (this.queryCursor = 0),
        (this._status = 1),
        this.startBuild(),
        this.manager.requestFrame()),
      this.notifyChange());
  }
  setQuery(arg1) {
    let result = arg1.slice(0, oyt).trim();
    result !== this._query &&
      ((this._query = result),
      (this.found.length = 0),
      (this.queryCursor = 0),
      result.length === 0
        ? ((this._pattern = void 0),
          (this._status = 0),
          (this.published = []),
          (this._resultsPattern = void 0),
          (this._resultsQuery = ``),
          (this._current = void 0),
          (this._currentIndex = -1),
          (this.indexState === 1 || this.indexStale) && this.dropIndex(),
          this.notifyChange())
        : ((this._pattern = new RegExp(fyt(result), `iu`)),
          (this._status = 1),
          this.indexStale && this.dropIndex(),
          this.indexState === 0 && this.startBuild(),
          this.notifyChange()));
  }
  matchResult(arg1) {
    let _resultsPattern = this._resultsPattern;
    if (_resultsPattern == null) return;
    let resolved = arg1.properties.resolved,
      textContent = resolved.textContent;
    return dyt(
      _resultsPattern,
      this._resultsQuery,
      uyt(arg1.type, resolved.name, textContent),
      textContent,
      arg1,
    );
  }
  update() {
    let _pattern = this._pattern;
    if (
      _pattern == null ||
      (this.resultsMayHaveRemoved &&
        ((this.resultsMayHaveRemoved = false),
        lyt(this.published) && (this.findCurrent(), this.notifyChange())),
      this._openRequest === 0) ||
      (this.indexStale &&
        this._status === 2 &&
        ((this.found.length = 0),
        (this.queryCursor = 0),
        (this._status = 1),
        this.dropIndex(),
        this.startBuild()),
      this._status !== 1)
    )
      return;
    let value = performance.now() + ryt;
    if (this.indexState === 1) {
      if (!this.buildSlice(value)) {
        this.manager.requestFrame();
        return;
      }
      this.indexState = 2;
    }
    this.querySlice(_pattern, value)
      ? (this.indexStale && lyt(this.found),
        (this.published = this.found),
        (this.found = []),
        (this._resultsPattern = _pattern),
        (this._resultsQuery = this._query),
        (this._status = 2),
        this.findCurrent(),
        this.notifyChange())
      : this.manager.requestFrame();
  }
  findCurrent() {
    let _current = this._current;
    _current != null &&
      ((this._currentIndex = this.published.indexOf(_current)),
      this._currentIndex === -1 && (this._current = void 0));
  }
  notifyChange() {
    this._version++;
    this.manager.queueFrameEvent(`documentSearchChangeDebounced`);
  }
  markIndexStale() {
    this._pattern == null
      ? this.indexState !== 0 && this.dropIndex()
      : ((this.indexStale = true), this.manager.requestFrame());
  }
  startBuild() {
    switch (((this.indexState = 1), (this.indexStale = false), this.walkGeneration++, this._scope)) {
      case 0:
        this.walkParents.push(this.manager.activePage);
        break;
      case 1:
        this.walkParents.push(this.manager.documentManager.document.rootNode);
        break;
      default: {
        let _scope = this._scope;
        throw Error(`Unhandled search scope ${_scope}`);
      }
    }
    this.walkIndices.push(0);
  }
  dropIndex() {
    this.indexState = 0;
    this.indexStale = false;
    this.nodes.length = 0;
    this.names.length = 0;
    this.texts.length = 0;
    this.walkParents.length = 0;
    this.walkIndices.length = 0;
  }
  buildSlice(arg1) {
    let walkParents = this.walkParents,
      walkIndices = this.walkIndices,
      walkGeneration = this.walkGeneration,
      number = 0;
    for (; walkParents.length > 0; ) {
      let value = walkParents.length - 1,
        value2 = walkParents[value],
        value3 = walkIndices[value];
      if (value3 >= value2.children.length) {
        walkParents.pop();
        walkIndices.pop();
        continue;
      }
      walkIndices[value] = value3 + 1;
      let value4 = value2.children[value3];
      if (!value4.isPage && value4.searchWalkGeneration !== walkGeneration) {
        value4.searchWalkGeneration = walkGeneration;
        let resolved = value4.properties.resolved,
          textContent = resolved.textContent;
        this.nodes.push(value4);
        this.names.push(uyt(value4.type, resolved.name, textContent));
        this.texts.push(textContent);
      }
      if (
        (value4.children.length > 0 && (walkParents.push(value4), walkIndices.push(0)),
        number++,
        number % iyt === 0 && performance.now() >= arg1)
      )
        return false;
    }
    return true;
  }
  querySlice(arg1, arg2) {
    let nodes = this.nodes,
      names = this.names,
      texts = this.texts,
      found = this.found,
      _query = this._query,
      number = 0;
    for (; this.queryCursor < nodes.length; ) {
      let queryCursor = this.queryCursor;
      this.queryCursor++;
      let value = nodes[queryCursor],
        value2 = texts[queryCursor];
      if (
        (!value.destroyed &&
          dyt(arg1, _query, names[queryCursor], value2, value) != null &&
          found.push(value),
        number++,
        value2 != null && (number += Math.floor(value2.length / ayt)),
        number >= iyt && ((number = 0), performance.now() >= arg2))
      )
        return false;
    }
    return true;
  }
};
function lyt(arg1) {
  let number = 0;
  for (let value2 of arg1) value2.destroyed || ((arg1[number] = value2), number++);
  let value = number !== arg1.length;
  arg1.length = number;
  return value;
}

function uyt(arg1, arg2, arg3) {
  return arg2 || (arg1 === `text` && arg3 ? `` : Pw(arg1));
}

function dyt(arg1, arg2, arg3, arg4, arg5) {
  if (arg3.length > 0 && arg1.test(arg3)) return 1;
  if (arg4 != null && arg1.test(arg4)) return 2;
  if (arg2.endsWith(arg5.id) && arg5.path === arg2) return 0;
}

function fyt(arg1) {
  return arg1.replace(/[.*+?^${}()|[\]\\]/g, `\\$&`);
}

export { $C, AssetManager, Uvt, Vvt, YC, cyt, eyt, nyt, oyt, syt, tyt };
