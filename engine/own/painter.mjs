// Own-engine block renderer. It paints whole visible sub-trees in one pass:
// shapes are drawn from small compiled records (no per-paint property lookups),
// and plain frames/groups recurse here instead of the generic node renderer.
// Anything with effects, strokes, opacity layers or custom content falls back
// to the node's normal render method.
import { candidates, drawRecord, setDrawRecord } from "./scene.mjs";

const FALLBACK = 0;
const RECT = 1;
const ROUND = 2;
const PATH = 3;
const CONTAINER = 4;

class DrawRecord {
  constructor(node) {
    this.node = node;
    this.kind = FALLBACK;
    this.color = "";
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
    // Scratch RRect for drawRRect: the binding copies it, so reuse it.
    this.rrectScratch = new Float32Array(12);
    this.clipScratch = new Float32Array(4);
    this.boundsScratch = { minX: 0, minY: 0, maxX: 0, maxY: 0 };
    this.draws = 0;
    this.blocks = 0;
  }

  destroy() {
    this.paint.delete();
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
        )
          return i;
        const node = nodes[i];
        if (node.destroyed) continue;
        this.paintNode(node, renderer, canvas, job.cullBounds, scale, mode);
      }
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

  // Paint one node or a whole plain sub-tree. Mirrors the checks of the
  // generic render path: enabled, opacity, world bounds and sub-pixel size.
  paintNode(node, renderer, canvas, bounds, scale, mode) {
    if (node.destroyed) return;
    if (node._properties === undefined) {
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
        this.setColor(record.colorInt);
        canvas.drawRect4f(record.x0, record.y0, record.x1, record.y1, this.paint);
        this.draws++;
        return;
      case ROUND:
        this.setColor(record.colorInt);
        canvas.drawRRect(record.rrect, this.paint);
        this.draws++;
        return;
      case PATH: {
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
    if (record.kind === RECT) {
      this.setColor(record.colorInt);
      canvas.drawRect4f(record.x0, record.y0, record.x1, record.y1, this.paint);
    } else if (record.kind === ROUND) {
      this.setColor(record.colorInt);
      canvas.drawRRect(record.rrect, this.paint);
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
