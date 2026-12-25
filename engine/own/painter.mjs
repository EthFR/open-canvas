// A block shares one solid paint. The surrounding editor owns the GPU context,
// tile atlas, asset demand tracking, and the specialized node renderers.
export class BlockPainter {
  constructor(skia, colorType, parseColor, roundedRect) {
    this.skia = skia;
    this.colorType = colorType;
    this.parseColor = parseColor;
    this.roundedRect = roundedRect;
    this.paint = new skia.Paint();
    this.paint.setAntiAlias(true);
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
      for (let i = start; i < job.nodes.length; i++) {
        if (i > start && performance.now() > deadline) return i;
        const node = job.nodes[i];
        if (node.destroyed) continue;
        node.render(renderer, canvas, job.cullBounds, scale, mode);
      }
      return job.nodes.length;
    } finally {
      renderer.ownPainter = previous;
      canvas.restoreToCount(saved);
    }
  }

  // Called after the editor's visibility, subpixel and bounds checks.
  drawSolid(node, canvas) {
    const type = node.type;
    if (
      type !== "rectangle" &&
      type !== "ellipse" &&
      type !== "polygon" &&
      type !== "path" &&
      type !== "line"
    )
      return false;
    const props = node.properties.resolved;
    if (
      props.fills?.length !== 1 ||
      props.effects?.length ||
      props.strokeFills?.length
    )
      return false;
    const fill = props.fills[0];
    if (!fill.enabled || fill.type !== this.colorType || fill.blendMode)
      return false;

    const matrix = node.getLocalMatrix();
    const translated =
      matrix.a === 1 && matrix.d === 1 && matrix.b === 0 && matrix.c === 0;
    if (fill.color !== this.color) {
      this.paint.setColor(this.parseColor(fill.color));
      this.color = fill.color;
    }
    const { width, height } = node.properties;
    const { tx, ty } = matrix;
    if (translated && type === "rectangle" && width > 0 && height > 0) {
      const radii = props.cornerRadius;
      if (radii?.some((radius) => radius !== 0)) {
        canvas.drawRRect(
          this.roundedRect(tx, ty, width, height, radii),
          this.paint,
        );
      } else {
        canvas.drawRect4f(tx, ty, tx + width, ty + height, this.paint);
      }
    } else if (
      translated &&
      type === "ellipse" &&
      node.isPlainEllipse() &&
      width > 0 &&
      height > 0
    ) {
      const rect = this.skia.XYWHRect(tx, ty, width, height);
      canvas.drawRRect(
        this.skia.RRectXY(rect, width / 2, height / 2),
        this.paint,
      );
    } else {
      const saved = canvas.save();
      try {
        canvas.concat(matrix.toArray((this.matrix ??= new Float32Array(9))));
        canvas.drawPath(node.getFillPath().path, this.paint);
      } finally {
        canvas.restoreToCount(saved);
      }
    }
    this.draws++;
    return true;
  }
}
