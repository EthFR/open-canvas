// Own-engine block renderer. It paints whole visible sub-trees in one pass:
// shapes are drawn from small compiled records (no per-paint property lookups),
// plain frames/groups recurse here instead of the generic node renderer, and
// runs of solid rounded squares and circles go through one batched drawAtlas
// call backed by cached white sprites in one shared atlas image. Anything with
// effects, strokes, opacity layers or custom content falls back to the node's
// normal render method.
import { candidates, drawRecord, setDrawRecord } from "./scene.mjs";

const FALLBACK = 0;
const RECT = 1;
const ROUND = 2;
const PATH = 3;
const CONTAINER = 4;
const SPRITE_SIZE = 64;
const ATLAS_COLS = 8;
const ATLAS_SLOTS = 64;
const BATCH_SIZE = 1024;

function parseArgb(color) {
  let hex = color[0] === "#" ? color.slice(1) : color;
  if (hex.length === 3)
    hex = hex[0] + hex[0] + hex[1] + hex[1] + hex[2] + hex[2];
  if (hex.length === 6) {
    const value = parseInt(hex, 16);
    return Number.isNaN(value) ? 0 : (0xff000000 | value) >>> 0;
  }
  if (hex.length === 8) {
    const r = parseInt(hex.slice(0, 2), 16);
    const g = parseInt(hex.slice(2, 4), 16);
    const b = parseInt(hex.slice(4, 6), 16);
    const a = parseInt(hex.slice(6, 8), 16);
    if (Number.isNaN(r + g + b + a)) return 0;
    return ((a << 24) | (r << 16) | (g << 8) | b) >>> 0;
  }
  return 0;
}

class DrawRecord {
  constructor(node) {
    this.node = node;
    this.kind = FALLBACK;
    this.color = "";
    this.colorInt = undefined;
    this.x0 = 0;
    this.y0 = 0;
    this.x1 = 0;
    this.y1 = 0;
    this.rrect = undefined;
    this.matrix = undefined;
    this.path = undefined;
    this.width = 0;
    this.height = 0;
    this.fill = false;
    this.clip = false;
    this.world = undefined;
    this.sprite = -1;
    this.spriteScale = 0;
    this.tx = 0;
    this.ty = 0;
    this.argb = 0;
  }
}

export class BlockPainter {
  constructor(skia, colorType, parseColor, roundedRect) {
    this.skia = skia;
    this.colorType = colorType;
    this.parseColor = parseColor;
    this.roundedRect = roundedRect;
    this.paint = new skia.Paint();
    this.paint.setAntiAlias(true);
    this.atlasPaint = new skia.Paint();
    this.atlasPaint.setAntiAlias(true);
    this.atlasPaint.setColor([1, 1, 1, 1]);
    // Scratch RRect for drawRRect: the binding copies it, so reuse it.
    this.rrectScratch = new Float32Array(12);
    this.clipScratch = new Float32Array(4);
    this.boundsScratch = { minX: 0, minY: 0, maxX: 0, maxY: 0 };
    this.sprites = new Map();
    this.atlas = undefined;
    this.batch = {
      version: -1,
      count: 0,
      transforms: new Float32Array(BATCH_SIZE * 4),
      texs: new Float32Array(BATCH_SIZE * 4),
      colors: new Uint32Array(BATCH_SIZE),
    };
    this.sampling = {
      filter: skia.FilterMode.Linear,
      mipmap: skia.MipmapMode.None,
    };
    this.draws = 0;
    this.blocks = 0;
    this.batches = 0;
  }

  destroy() {
    this.paint.delete();
    this.atlasPaint.delete();
    if (this.atlas !== undefined) {
      this.atlas.image?.delete();
      this.atlas.surface?.delete();
      this.atlas = undefined;
    }
    this.sprites.clear();
  }

  render(renderer, canvas, job, scale, mode, start, deadline) {
    const previous = renderer.ownPainter;
    const saved = canvas.save();
    renderer.ownPainter = this;
    this.blocks++;
    try {
      if (!start) canvas.clear(job.backgroundColor);
      canvas.concat(job.transform.toArray(renderer.matrixArrayScratch));
      const nodes = job.nodes;
      for (let i = start; i < nodes.length; i++) {
        if (
          i > start &&
          ((i & 15) === 0 || deadline < 0) &&
          performance.now() > deadline
        ) {
          this.flush(canvas);
          return i;
        }
        const node = nodes[i];
        if (node.destroyed) continue;
        this.paintNode(node, renderer, canvas, job.cullBounds, scale, mode);
      }
      this.flush(canvas);
      return nodes.length;
    } finally {
      renderer.ownPainter = previous;
      canvas.restoreToCount(saved);
    }
  }

  setColor(colorInt) {
    if (colorInt !== this.colorInt) {
      this.paint.setColor(colorInt);
      this.colorInt = colorInt;
    }
  }

  // Draw queued atlas sprites. Batches only hold sprites queued under the
  // current canvas transform, clip and atlas image, so every state change
  // flushes first.
  flush(canvas) {
    const batch = this.batch;
    if (batch === undefined || batch.count === 0) return;
    const count = batch.count;
    const atlas = this.atlas;
    canvas.drawAtlas(
      atlas.image,
      batch.texs.subarray(0, count * 4),
      batch.transforms.subarray(0, count * 4),
      this.atlasPaint,
      this.skia.BlendMode.Modulate,
      batch.colors.subarray(0, count),
      this.sampling,
    );
    this.batches++;
    this.draws += count;
    batch.count = 0;
    batch.version = -1;
  }

  queue(record, canvas) {
    const batch = this.batch;
    const atlas = this.atlas;
    if (batch.count === BATCH_SIZE) this.flush(canvas);
    batch.version = atlas.version;
    const i = batch.count++;
    const offset = i * 4;
    const transforms = batch.transforms;
    const texs = batch.texs;
    const scale = record.spriteScale;
    transforms[offset] = scale;
    transforms[offset + 1] = 0;
    transforms[offset + 2] = record.tx;
    transforms[offset + 3] = record.ty;
    const slot = record.sprite;
    const sx = (slot % ATLAS_COLS) * SPRITE_SIZE;
    const sy = Math.floor(slot / ATLAS_COLS) * SPRITE_SIZE;
    texs[offset] = sx;
    texs[offset + 1] = sy;
    texs[offset + 2] = sx + SPRITE_SIZE;
    texs[offset + 3] = sy + SPRITE_SIZE;
    batch.colors[i] = record.argb;
  }

  // Paint one node or a whole plain sub-tree. Mirrors the checks of the
  // generic render path: enabled, opacity, world bounds and sub-pixel size.
  paintNode(node, renderer, canvas, bounds, scale, mode) {
    if (node.destroyed) return;
    if (node._properties === undefined) {
      this.flush(canvas);
      node.render(renderer, canvas, bounds, scale, mode);
      return;
    }
    let record = drawRecord(node);
    if (record === undefined) {
      record = this.compile(node);
      setDrawRecord(node, record);
    }
    if (
      record.kind === FALLBACK ||
      node._visualOpacity !== 1 ||
      node._hasAnimations
    ) {
      this.flush(canvas);
      node.render(renderer, canvas, bounds, scale, mode);
      return;
    }
    const visual = node.getVisualWorldBounds();
    if (
      !(
        visual.minX < bounds.maxX &&
        bounds.minX < visual.maxX &&
        visual.minY < bounds.maxY &&
        bounds.minY < visual.maxY
      )
    )
      return;
    if (Math.max(visual.width, visual.height) * scale < 0.5) return;
    switch (record.kind) {
      case RECT:
        this.flush(canvas);
        this.setColor(record.colorInt);
        canvas.drawRect4f(record.x0, record.y0, record.x1, record.y1, this.paint);
        this.draws++;
        return;
      case ROUND:
        if (record.sprite >= 0) {
          this.queue(record, canvas);
          return;
        }
        this.flush(canvas);
        this.setColor(record.colorInt);
        canvas.drawRRect(record.rrect, this.paint);
        this.draws++;
        return;
      case PATH: {
        this.flush(canvas);
        this.setColor(record.colorInt);
        const saved = canvas.save();
        try {
          canvas.concat(record.matrix);
          canvas.drawPath(record.path, this.paint);
        } finally {
          canvas.restoreToCount(saved);
        }
        this.draws++;
        return;
      }
      case CONTAINER:
        this.flush(canvas);
        this.paintContainer(record, renderer, canvas, bounds, scale, mode);
    }
  }

  paintContainer(record, renderer, canvas, bounds, scale, mode) {
    const node = record.node;
    const saved = canvas.save();
    try {
      canvas.concat(record.matrix);
      if (record.fill && record.width > 0 && record.height > 0) {
        this.setColor(record.colorInt);
        canvas.drawRect4f(0, 0, record.width, record.height, this.paint);
        this.draws++;
      }
      // Query the spatial index with the clipped area, but keep the full
      // rect object for node.render: clips are enforced by the canvas.
      let query = bounds;
      if (record.clip) {
        const clip = this.clipScratch;
        clip[0] = 0;
        clip[1] = 0;
        clip[2] = record.width;
        clip[3] = record.height;
        canvas.clipRect(clip, 1, true);
        const world = record.world;
        const limit = this.boundsScratch;
        limit.minX = Math.max(world.minX, bounds.minX);
        limit.minY = Math.max(world.minY, bounds.minY);
        limit.maxX = Math.min(world.maxX, bounds.maxX);
        limit.maxY = Math.min(world.maxY, bounds.maxY);
        if (limit.minX >= limit.maxX || limit.minY >= limit.maxY) return;
        query = limit;
      }
      const children = candidates(node, query);
      let onTop;
      for (let i = 0; i < children.length; i++) {
        const child = children[i];
        if (child._renderOnTop) {
          (onTop ??= []).push(child);
          continue;
        }
        this.paintNode(child, renderer, canvas, bounds, scale, mode);
      }
      if (onTop) {
        for (let i = 0; i < onTop.length; i++)
          this.paintNode(onTop[i], renderer, canvas, bounds, scale, mode);
      }
    } finally {
      this.flush(canvas);
      canvas.restoreToCount(saved);
    }
  }

  // Build the record once per node state. ownScene.invalidate drops it when
  // any property, transform or bounds of the node changes.
  compile(node) {
    const record = new DrawRecord(node);
    const props = node.properties.resolved;
    if (props.enabled === false) return record;
    const opacity = props.opacity ?? 1;
    if (opacity !== 1) return record;
    if (node._renderOnTop || node._hasAnimations || node._hasDeferredGeneration)
      return record;
    if (props.effects?.length || props.strokeFills?.length) return record;
    const fills = props.fills;
    let color = "";
    if (fills?.length) {
      if (fills.length !== 1) return record;
      const fill = fills[0];
      if (
        !fill.enabled ||
        fill.type !== this.colorType ||
        fill.blendMode ||
        (fill.opacityPercent != null && fill.opacityPercent !== 100) ||
        typeof fill.color !== "string"
      )
        return record;
      color = fill.color;
    }
    const type = node.type;
    const width = props.width ?? 0;
    const height = props.height ?? 0;
    if (type === "frame" || type === "group") {
      if (node.drawsSlotHatch?.()) return record;
      const radii = props.cornerRadius;
      const rounded = radii?.some((radius) => radius !== 0);
      const clip = props.clip === true;
      if (rounded && (color !== "" || clip)) return record;
      if (clip && !(width > 0 && height > 0)) return record;
      record.kind = CONTAINER;
      record.fill = color !== "";
      record.color = color;
      if (color !== "") record.colorInt = this.parseColor(color);
      record.clip = clip;
      record.width = width;
      record.height = height;
      record.matrix = new Float32Array(9);
      node.getLocalMatrix().toArray(record.matrix);
      const world = node.getWorldBounds();
      record.world = {
        minX: world.minX,
        minY: world.minY,
        maxX: world.maxX,
        maxY: world.maxY,
      };
      return record;
    }
    if (
      type !== "rectangle" &&
      type !== "ellipse" &&
      type !== "polygon" &&
      type !== "path" &&
      type !== "line"
    )
      return record;
    if (color === "") return record;
    const matrix = node.getLocalMatrix();
    const translated =
      matrix.a === 1 && matrix.d === 1 && matrix.b === 0 && matrix.c === 0;
    record.color = color;
    record.colorInt = this.parseColor(color);
    if (translated && type === "rectangle" && width > 0 && height > 0) {
      const radii = props.cornerRadius;
      if (radii?.some((radius) => radius !== 0)) {
        if (width === height) {
          const r0 = radii[0] ?? 0;
          if (
            r0 > 0 &&
            (radii[1] ?? 0) === r0 &&
            (radii[2] ?? 0) === r0 &&
            (radii[3] ?? 0) === r0
          ) {
            const slot = this.sprite(1, r0 / width);
            if (slot >= 0) {
              this.useSprite(record, slot, matrix, width, color);
              return record;
            }
          }
        }
        record.rrect = this.rrect(matrix.tx, matrix.ty, width, height, radii);
        record.kind = ROUND;
      } else {
        record.x0 = matrix.tx;
        record.y0 = matrix.ty;
        record.x1 = matrix.tx + width;
        record.y1 = matrix.ty + height;
        record.kind = RECT;
      }
      return record;
    }
    if (
      translated &&
      type === "ellipse" &&
      node.isPlainEllipse() &&
      width > 0 &&
      height > 0
    ) {
      if (width === height) {
        const slot = this.sprite(0, 0.5);
        if (slot >= 0) {
          this.useSprite(record, slot, matrix, width, color);
          return record;
        }
      }
      record.rrect = this.rrect(matrix.tx, matrix.ty, width, height, undefined);
      record.kind = ROUND;
      return record;
    }
    record.kind = PATH;
    record.path = node.getFillPath().path;
    record.matrix = new Float32Array(9);
    matrix.toArray(record.matrix);
    return record;
  }

  useSprite(record, slot, matrix, size, color) {
    record.kind = ROUND;
    record.sprite = slot;
    record.spriteScale = size / SPRITE_SIZE;
    record.tx = matrix.tx;
    record.ty = matrix.ty;
    record.argb = parseArgb(color);
  }

  // White sprite per shape class: a circle (kind 0) or a square rounded rect
  // whose corner radius is the given ratio of its width. All sprites live in
  // one shared atlas image so every batched shape uses the same texture.
  sprite(kind, radiusRatio) {
    const radius =
      kind === 0
        ? SPRITE_SIZE / 2
        : Math.round(radiusRatio * SPRITE_SIZE * 100) / 100;
    const key = kind + ":" + radius;
    const existing = this.sprites.get(key);
    if (existing !== undefined) return existing;
    if (this.sprites.size >= ATLAS_SLOTS) return -1;
    let slot = -1;
    try {
      const atlas = this.ensureAtlas();
      slot = atlas.used++;
      const offsetX = (slot % ATLAS_COLS) * SPRITE_SIZE;
      const offsetY = Math.floor(slot / ATLAS_COLS) * SPRITE_SIZE;
      const rrect =
        kind === 0
          ? this.rrect(offsetX, offsetY, SPRITE_SIZE, SPRITE_SIZE, undefined)
          : this.rrect(offsetX, offsetY, SPRITE_SIZE, SPRITE_SIZE, [
              radius,
              radius,
              radius,
              radius,
            ]);
      const paint = new this.skia.Paint();
      paint.setAntiAlias(true);
      paint.setColor([1, 1, 1, 1]);
      atlas.canvas.drawRRect(rrect, paint);
      paint.delete();
      // Refresh the snapshot so the batch draws the new atlas image.
      atlas.image?.delete();
      atlas.image = atlas.surface.makeImageSnapshot();
      atlas.version++;
    } catch {
      slot = -1;
    }
    this.sprites.set(key, slot);
    return slot;
  }

  ensureAtlas() {
    if (this.atlas !== undefined) return this.atlas;
    const surface = this.skia.MakeSurface(
      SPRITE_SIZE * ATLAS_COLS,
      SPRITE_SIZE * ATLAS_COLS,
    );
    this.atlas = {
      surface,
      canvas: surface.getCanvas(),
      image: undefined,
      used: 0,
      version: 0,
    };
    return this.atlas;
  }

  rrect(x, y, width, height, radii) {
    const rrect = new Float32Array(12);
    rrect[0] = x;
    rrect[1] = y;
    rrect[2] = x + width;
    rrect[3] = y + height;
    if (radii) {
      for (let corner = 0; corner < 4; corner++) {
        const radius = radii[corner] ?? 0;
        rrect[4 + corner * 2] = radius;
        rrect[5 + corner * 2] = radius;
      }
    } else {
      const rx = width / 2;
      const ry = height / 2;
      for (let i = 4; i < 12; i += 2) {
        rrect[i] = rx;
        rrect[i + 1] = ry;
      }
    }
    return rrect;
  }

  // Called by the generic render path after its own visibility checks.
  // Returns false for nodes the fast path does not handle.
  drawSolid(node, canvas) {
    let record = drawRecord(node);
    if (record === undefined) {
      record = this.compile(node);
      setDrawRecord(node, record);
    }
    if (record.kind === FALLBACK || record.kind === CONTAINER) return false;
    this.flush(canvas);
    if (record.kind === RECT) {
      this.setColor(record.colorInt);
      canvas.drawRect4f(record.x0, record.y0, record.x1, record.y1, this.paint);
    } else if (record.kind === ROUND) {
      if (record.sprite >= 0 && this.atlas !== undefined) {
        const sx = (record.sprite % ATLAS_COLS) * SPRITE_SIZE;
        const sy = Math.floor(record.sprite / ATLAS_COLS) * SPRITE_SIZE;
        canvas.drawAtlas(
          this.atlas.image,
          new Float32Array([sx, sy, sx + SPRITE_SIZE, sy + SPRITE_SIZE]),
          new Float32Array([record.spriteScale, 0, record.tx, record.ty]),
          this.atlasPaint,
          this.skia.BlendMode.Modulate,
          new Uint32Array([record.argb]),
          this.sampling,
        );
      } else {
        this.setColor(record.colorInt);
        canvas.drawRRect(record.rrect, this.paint);
      }
    } else {
      this.setColor(record.colorInt);
      const saved = canvas.save();
      try {
        canvas.concat(record.matrix);
        canvas.drawPath(record.path, this.paint);
      } finally {
        canvas.restoreToCount(saved);
      }
    }
    this.draws++;
    return true;
  }
}
