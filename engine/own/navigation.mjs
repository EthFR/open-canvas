import { collect, candidates } from "./scene.mjs";

// During navigation draw eligible viewports in one pass, without waiting for
// WebGL atlas uploads. A stationary camera always returns to the editor pass.
export class NavigationSurface {
  frames = 0;
  visible = [];
  commands = [];

  cacheHits = 0;
  dragFrames = 0;

  constructor(colorType, alignment, moveState) {
    this.moveState = moveState;
    this.colorType = colorType;
    this.alignment = alignment;
  }

  invalidate() {
    this.cache = undefined;
  }

  destroy() {
    this.invalidate();
    this.clip?.remove();
    this.clip = undefined;
    clearTimeout(this.timer);
    this.layer?.remove();
    this.layer = this.ctx = this.page = undefined;
    this.visible.length = 0;
    this.commands.length = 0;
  }

  render(manager, canvas) {
    const { camera, activePage, stateManager, selectionManager } = manager;
    const { minX, minY } = camera.renderBounds;
    const moved =
      this.x !== minX || this.y !== minY || this.zoom !== camera.zoom;
    const samePage = this.page === activePage;
    this.x = minX;
    this.y = minY;
    this.zoom = camera.zoom;
    this.page = activePage;
    const dragging =
      stateManager.state instanceof this.moveState &&
      !stateManager.state.deferredDropNode &&
      manager.didDrag;
    const navigating =
      moved &&
      !selectionManager.selectedNodes.size &&
      !stateManager.state.isPointerDown &&
      (!manager.input?.mouse.pointerDown ||
        stateManager.handState.canvasDragging);
    if (
      activePage &&
      (navigating || dragging) &&
      samePage &&
      (activePage.children.length >= 256 ||
        activePage.children.some((node) => node.children.length >= 256)) &&
      !activePage.isolatedChild &&
      !stateManager.isPresenting &&
      !stateManager.zoomState.boxActive &&
      !manager.scrollbars.dragging &&
      (manager.activeTool === "hand" || manager.activeTool === "move") &&
      camera.zoom <= 4 &&
      canvas?.isConnected &&
      canvas.style.display !== "none"
    ) {
      manager.scenegraph.updateLayout();
      try {
        if (this.present(manager, canvas, dragging)) {
          if (dragging) this.dragFrames++;
          this.frames++;
          clearTimeout(this.timer);
          if (!dragging)
            this.timer = setTimeout(() => manager.requestFrame(), 100);
          return true;
        }
      } finally {
        this.visible.length = 0;
        this.commands.length = 0;
      }
    }
    clearTimeout(this.timer);
    if (this.layer) this.layer.style.display = "none";
    this.invalidate();
    return false;
  }

  solid(fills) {
    return (
      fills?.length === 1 &&
      fills[0].enabled &&
      fills[0].type === this.colorType &&
      !fills[0].blendMode &&
      /^#([0-9a-f]{3}|[0-9a-f]{6}|[0-9a-f]{8})$/i.test(fills[0].color)
    );
  }

  // Validate the entire visible stack before presenting a single pixel. Null
  // commands close a container clip. Unsupported siblings force a full pass.
  plan(nodes, bounds) {
    for (const node of nodes) {
      if (
        node.destroyed ||
        !node.properties.resolved.enabled ||
        !node.getVisualWorldBounds().intersects(bounds)
      )
        continue;
      if (!this.supports(node)) return false;
      this.commands.push(node);
      if (node.type === "frame" || node.type === "group") {
        if (!this.plan(candidates(node, bounds), bounds)) return false;
        this.commands.push(null);
      }
    }
    return true;
  }

  supports(node) {
    const p = node.properties.resolved;
    if (
      node.renderOnTop ||
      p.effects?.length ||
      (p.opacity ?? 1) !== 1 ||
      node.visualOpacity !== 1 ||
      node.hasAnimations ||
      node.hasDeferredGeneration
    )
      return false;
    if (node.type === "group") return true;
    if (node.type === "frame") {
      if (node.drawsSlotHatch() || p.strokeFills?.length) return false;
    } else if (
      node.type !== "rectangle" &&
      !(node.type === "ellipse" && node.isPlainEllipse())
    ) {
      return false;
    }
    if (p.fills?.length && !this.solid(p.fills)) return false;
    if (p.width <= 0 || p.height <= 0 || p.cornerRadius?.some((r) => r < 0))
      return false;
    if (!p.strokeFills?.length) return true;
    return (
      this.solid(p.strokeFills) &&
      !p.lineDash?.length &&
      !p.strokeJoin &&
      p.strokeWidth?.every(
        (w) =>
          w === p.strokeWidth[0] && w >= 0 && w < Math.min(p.width, p.height),
      )
    );
  }

  present(manager, canvas, dragging) {
    if (!this.layer) {
      this.clip = document.createElement("div");
      this.clip.style.cssText = canvas.style.cssText;
      this.clip.style.overflow = "hidden";
      this.clip.style.pointerEvents = "none";
      this.layer = document.createElement("canvas");
      this.layer.style.transformOrigin = "0 0";
      this.layer.style.willChange = "transform";
      this.clip.append(this.layer);
      this.ctx = this.layer.getContext("2d", { alpha: false });
    }
    if (!this.ctx) return false;
    if (this.clip.previousSibling !== canvas) canvas.after(this.clip);
    this.clip.style.width = manager.camera.screenWidth + "px";
    this.clip.style.height = manager.camera.screenHeight + "px";
    const view = manager.camera.renderBounds;
    this.ratio = manager.camera.pixelRatio;
    const scale = this.zoom * this.ratio;
    const cache = this.cache;
    if (
      !dragging &&
      cache &&
      cache.page === manager.activePage &&
      cache.ratio === this.ratio &&
      cache.theme === manager.colorScheme &&
      cache.bounds.includes(view) &&
      this.zoom >= cache.zoom * 0.65 &&
      this.zoom <= cache.zoom * 1.5
    ) {
      this.cacheHits++;
      this.position(cache);
      return true;
    }
    this.invalidate();
    // During dense overview navigation, crop a single overscanned canvas in the
    // compositor. Repaint only after damage or leaving the cached region.
    if (!dragging && this.zoom < 0.5) {
      const bounds = view.clone();
      bounds.inflate(Math.min(view.width, view.height) * 0.28);
      collect(manager.activePage, bounds, this.visible);
      if (this.plan(this.visible, bounds)) {
        const rasterScale = Math.min(
          scale,
          Math.sqrt(8000000 / (bounds.width * bounds.height)),
          8192 / bounds.width,
          8192 / bounds.height,
        );
        this.resize(bounds, rasterScale);
        this.paint(this.ctx, manager, bounds, rasterScale);
        this.cache = {
          ratio: this.ratio,
          page: manager.activePage,
          theme: manager.colorScheme,
          bounds,
          zoom: this.zoom,
          rasterScale,
        };
        this.position(this.cache);
        return true;
      }
      this.visible.length = this.commands.length = 0;
    }
    collect(manager.activePage, view, this.visible);
    if (!this.plan(this.visible, view)) return false;
    this.resize(view, scale);
    this.layer.style.transform = "none";
    this.paint(this.ctx, manager, view, scale);
    if (dragging) this.drawSnaps(manager, scale);
    return true;
  }

  resize(bounds, scale) {
    const width = Math.ceil(bounds.width * scale);
    const height = Math.ceil(bounds.height * scale);
    if (this.layer.width !== width) this.layer.width = width;
    if (this.layer.height !== height) this.layer.height = height;
    this.layer.style.width = width / this.ratio + "px";
    this.layer.style.height = height / this.ratio + "px";
    this.layer.style.display = "block";
  }

  position(cache) {
    const x = (cache.bounds.minX - this.x) * this.zoom;
    const y = (cache.bounds.minY - this.y) * this.zoom;
    const scale = (this.zoom * this.ratio) / cache.rasterScale;
    this.layer.style.transform = `translate3d(${x}px,${y}px,0) scale(${scale})`;
  }

  drawSnaps(manager, scale) {
    const ctx = this.ctx;
    ctx.setTransform(scale, 0, 0, scale, -this.x * scale, -this.y * scale);
    ctx.strokeStyle = "#f24518";
    ctx.lineWidth = 1 / this.zoom;
    ctx.lineCap = "round";
    ctx.beginPath();
    manager.snapManager.render({
      drawLine(x1, y1, x2, y2) {
        ctx.moveTo(x1, y1);
        ctx.lineTo(x2, y2);
      },
    });
    ctx.stroke();
    ctx.lineCap = "butt";
  }

  paint(ctx, manager, bounds, scale) {
    ctx.resetTransform();
    const background = manager.getBackgroundColor();
    ctx.fillStyle =
      "rgb(" +
      background
        .slice(0, 3)
        .map((n) => Math.round(n * 255))
        .join(",") +
      ")";
    ctx.fillRect(0, 0, ctx.canvas.width, ctx.canvas.height);
    for (const node of this.commands) {
      if (!node) {
        ctx.restore();
        continue;
      }
      if (node.type === "group") {
        ctx.save();
        continue;
      }
      const p = node.properties.resolved;
      const { a, b, c, d, tx, ty } = node.getWorldMatrix();
      ctx.setTransform(
        a * scale,
        b * scale,
        c * scale,
        d * scale,
        (tx - bounds.minX) * scale,
        (ty - bounds.minY) * scale,
      );
      this.path(ctx, node, 0);
      if (p.fills?.length) {
        ctx.fillStyle = p.fills[0].color;
        ctx.fill();
      }
      if (node.type === "frame") {
        ctx.save();
        if (p.clip) ctx.clip();
        continue;
      }
      if (!p.strokeFills?.length || !p.strokeWidth[0]) continue;
      const width = p.strokeWidth[0];
      let inset = 0;
      if (p.strokeAlignment === this.alignment.Inside) inset = width / 2;
      if (p.strokeAlignment === this.alignment.Outside) inset = -width / 2;
      if (inset) this.path(ctx, node, inset);
      ctx.lineWidth = width;
      ctx.strokeStyle = p.strokeFills[0].color;
      ctx.stroke();
    }
    return true;
  }

  path(ctx, node, inset) {
    const { width, height, cornerRadius } = node.properties.resolved;
    ctx.beginPath();
    if (node.type === "ellipse") {
      ctx.ellipse(
        width / 2,
        height / 2,
        width / 2 - inset,
        height / 2 - inset,
        0,
        0,
        Math.PI * 2,
      );
    } else if (cornerRadius?.some((r) => r > 0)) {
      const radii = Array.from(cornerRadius, (r) => Math.max(0, r - inset));
      ctx.roundRect(inset, inset, width - 2 * inset, height - 2 * inset, radii);
    } else {
      ctx.rect(inset, inset, width - 2 * inset, height - 2 * inset);
    }
  }
}
