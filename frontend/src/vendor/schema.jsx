import { $4, $Fe, A2, C6, D2, DKe, E6, Egt, Ex, FS, Gb, Gx, H6, J$e, Jx, K$e, M3t, N2, O6, Ow, Q4, R6, S3, T6, U6, V6, Wx, X$e, Xx, Zx, _3, _5, _Ue, a3, aet, b3, c3, cVe, d3, dnt, e3, f3, g5, h5, i4, j2, j4, j6, jgt, k6, lnt, mnt, o3, q, qx, r3, subscribeLocale, t6, t7, u3, unt, w6, xet, y5, z6 } from "../runtime.js";

var hnt = 16;
var gnt = 16;
var _nt = 60;
var vnt = 15;
var ynt = 15.5;
var bnt = `M12 6v12 M17.196 9 6.804 15 M6.804 9 17.196 15`;
var xnt = Q4.MakeXYWH(0, 0, 24, 24);
function Snt(e, t) {
  let n = Object.keys(e);
  return n.length === Object.keys(t).length && n.every(n => e[n] === t[n]);
}

var Cnt = class {
  constructor(e) {
    this.open = false, this.cachedView = void 0, this.cachedProps = void 0, this.viewTransform = new w6(), this.fontsChanged = () => {
      this.cachedView?.onFontsChanged() && this.clearCache();
    }, this.clearCache = () => {
      this.cachedView && (this.cachedView.destroy(), this.cachedView = void 0, this.cachedProps = void 0, this.sceneManager.requestFrame());
    }, this.sceneManager = e, this.sceneManager.skiaRenderer.fontManager.events.on(`fontsChanged`, this.fontsChanged);
  }
  close() {
    this.open && (this.open = false, this.sceneManager.requestFrame());
  }
  destroy() {
    this.sceneManager.skiaRenderer.fontManager.events.off(`fontsChanged`, this.fontsChanged), this.cachedView &&= (this.cachedView.destroy(), void 0);
  }
  hide() {
    this.close(), this.clearCache();
  }
  canShowFrameActions(e, t) {
    if (t < _nt || this.sceneManager.scenegraph.isReadonly || e.size === 0) return false;
    for (let t of e) if (t.hasParent() || t.type !== `frame`) return false;
    return true;
  }
  renderFrameActions(e, {
    selectionWidth: t,
    selectionHeight: n,
    renderTransform: r,
    primaryColorHex: i
  }) {
    let {
      x: a,
      y: o
    } = wnt(r, t, n);
    this.viewTransform.set(1, 0, 0, 1, r.a * a + r.c * o + r.tx, r.b * a + r.d * o + r.ty), this.renderView(e, {
      primaryColorHex: i,
      panelShown: this.open
    });
  }
  renderView(e, t) {
    let n = this.cachedView;
    n && this.cachedProps && Snt(this.cachedProps, t) || (n && n.destroy(), n = this.build(t), this.cachedView = n, this.cachedProps = t), e.save(), e.concat(this.viewTransform.toArray(this.sceneManager.skiaRenderer.matrixArrayScratch)), n.render(this.sceneManager.skiaRenderer, e, Ow.Canvas), e.restore();
  }
  handlePointerDown(e, t, n) {
    if (!this.cachedView) return false;
    let r = this.viewTransform.applyInverse({
      x: t,
      y: n
    });
    return this.cachedView.handleViewPointerDown(e, r.x, r.y);
  }
  handlePointerMove(e, t) {
    if (!this.cachedView) return;
    let n = this.viewTransform.applyInverse({
      x: e,
      y: t
    });
    return this.cachedView.handlePointerMove(n.x, n.y);
  }
  hoveredTooltip() {
    let e = this.cachedView?.hoveredTooltipView;
    return e ? D2(e, this.viewTransform) : void 0;
  }
  clearHover() {
    this.cachedView?.clearHover();
  }
  togglePanel() {
    this.open ? this.close() : (this.open = true, this.sceneManager.requestFrame());
  }
  buildFrameButton(e) {
    return new Wx({
      x: -8,
      y: -8,
      width: hnt,
      height: gnt,
      layout: z6.Vertical,
      alignItems: H6.Center,
      justifyContent: V6.Center,
      padding: [1, 1, 1, 1],
      backgroundColor: e,
      hoverBackgroundColor: `#ffffff`,
      outlineColor: e,
      outlineWidth: 1,
      cornerRadius: 4,
      cursor: `pointer`,
      onPointerDown: e => {
        e.preventDefault(), e.stopPropagation(), this.togglePanel();
      },
      children: [new Zx({
        width: 16,
        height: 16,
        path: bnt,
        pathBounds: xnt,
        outlineColor: `#ffffff`,
        hoverOutlineColor: e,
        outlineWidth: 2
      })]
    });
  }
  build(e) {
    let {
        primaryColorHex: t,
        panelShown: n
      } = e,
      r = this.sceneManager.skiaRenderer,
      i = [this.buildFrameButton(t)];
    if (n) {
      let e = new Wx({
        layout: z6.Vertical,
        alignItems: H6.Start,
        childSpacing: 6,
        width: `fit`,
        height: `fit`,
        children: mnt.map(e => {
          let n = new Gx(r, {
            renderAsPath: false,
            fontSize: 11,
            fontFamily: `Inter`,
            fontWeight: `500`,
            color: `#ffffff`,
            content: e.title
          });
          return new Wx({
            layout: z6.Horizontal,
            alignItems: H6.Center,
            padding: [3, 8, 3, 8],
            cornerRadius: 100,
            backgroundColor: t,
            outlineColor: t,
            outlineWidth: 1,
            hoverBackgroundColor: DKe(t),
            cursor: `pointer`,
            onPointerDown: t => {
              t.preventDefault(), t.stopPropagation(), this.close(), e.onSelect(this.sceneManager);
            },
            children: [n]
          });
        })
      });
      e.x = -8, e.y = 16, i.push(e);
    }
    let a = new Wx({
      width: 0,
      height: 0,
      layout: z6.None,
      children: i
    });
    return a.performLayout(), a;
  }
};
function wnt(e, t, n) {
  let r = vnt,
    i = ynt;
  return Math.abs(e.a) >= Math.abs(e.c) ? {
    x: e.a >= 0 ? t + r : -15,
    y: e.d >= 0 ? i : n - i
  } : {
    x: e.b >= 0 ? i : t - i,
    y: e.c >= 0 ? n + r : -15
  };
}

var r7 = function (e) {
  return e[e.None = 0] = `None`, e[e.QuickAction = 1] = `QuickAction`, e[e.Handle = 2] = `Handle`, e;
}({});
var Tnt = 4;
var Ent = `M12 5v14 M5 12h14`;
var Dnt = Q4.MakeXYWH(0, 0, 24, 24);
var Ont = `M6 6L18 18 M18 6L6 18`;
var knt = Q4.MakeXYWH(0, 0, 24, 24);
var i7 = Math.sin(Math.PI / 4);
var Ant = {
  cr_tl: 0,
  cr_tr: 1,
  cr_br: 2,
  cr_bl: 3
};
var jnt = {
  tl: `tr`,
  tr: `tl`,
  bl: `br`,
  br: `bl`,
  l: `r`,
  r: `l`,
  t: `t`,
  b: `b`,
  cr_tl: `cr_tr`,
  cr_tr: `cr_tl`,
  cr_bl: `cr_br`,
  cr_br: `cr_bl`
};
var Mnt = {
  tl: `bl`,
  bl: `tl`,
  tr: `br`,
  br: `tr`,
  l: `l`,
  r: `r`,
  t: `b`,
  b: `t`,
  cr_tl: `cr_bl`,
  cr_bl: `cr_tl`,
  cr_tr: `cr_br`,
  cr_br: `cr_tr`
};
var Nnt = class {
  constructor(e) {
    this.enabled = true, this.viewDirty = true, this._view = void 0, this._labelView = void 0, this.labelTransform = new w6(), this.topEdgeViewDirty = true, this._topEdgeView = void 0, this.topEdgeTransform = new w6(), this.topEdgeShown = false, this._addVariantView = void 0, this.addVariantColor = void 0, this.addVariantTransform = new w6(), this.addVariantShown = false, this.labelTextRef = {
      current: null
    }, this.labelBackgroundRef = {
      current: null
    }, this.renderTransform = new w6(), this.screenWidth = 0, this.screenHeight = 0, this.worldWidth = 0, this.worldHeight = 0, this.rotation = 0, this.cornerRadii = [0, 0, 0, 0], this.normalizedFlipX = false, this.normalizedFlipY = false, this.primaryColor = Gb.LIGHT_BLUE, this.node = void 0, this.shaderURL = void 0, this.deferredGenerationUrl = void 0, this.noteSendable = false, this.returnToInstance = false, this.activeRadiusHandle = void 0, this.localeChanged = () => {
      this.topEdgeViewDirty = true, this.destroyAddVariantView(), this.sceneManager.requestFrame();
    }, this.fontsChanged = () => {
      this._labelView?.onFontsChanged() && this._labelView.performLayout(), this._topEdgeView?.onFontsChanged() && this._topEdgeView.performLayout();
    }, this.sceneManager = e, this.quickActions = new Cnt(e), this.sceneManager.skiaRenderer.fontManager.events.on(`fontsChanged`, this.fontsChanged), this.unsubscribeLocale = subscribeLocale(this.localeChanged);
  }
  destroy() {
    this._view &&= (this._view.destroy(), void 0), this._labelView &&= (this._labelView.destroy(), void 0), this._topEdgeView &&= (this._topEdgeView.destroy(), void 0), this.destroyAddVariantView(), this.quickActions.destroy(), this.unsubscribeLocale(), this.sceneManager.skiaRenderer.fontManager.events.off(`fontsChanged`, this.fontsChanged);
  }
  invalidateView() {
    this.viewDirty = true;
  }
  normalizeHandleId(e) {
    let t = e;
    return this.normalizedFlipX && (t = jnt[t]), this.normalizedFlipY && (t = Mnt[t]), t;
  }
  updateFromSelection() {
    this.sceneManager.scenegraph.updateLayout();
    let e = this.sceneManager.stateManager.state instanceof K$e ? this.sceneManager.stateManager.state.handle : void 0;
    this.activeRadiusHandle !== e && (this.activeRadiusHandle = e, this.invalidateView());
    let t = this.sceneManager.selectionManager.selectedNodes,
      n = t.size;
    if (n === 0) return false;
    if (n === 1) {
      let e = t.values().next().value;
      return this.updateForNode(e), true;
    }
    let r = g5.calculateCombinedBoundsNew(t);
    return r ? (this.updateFromWorldRect(r), true) : false;
  }
  updateForNode(e) {
    let t = e.getWorldMatrix(),
      n = e.localBounds(),
      r = t.a,
      i = t.b,
      a = t.c,
      o = t.d,
      s = b3(t),
      c = r < 0,
      l = s < 0 !== c;
    c && (r = -r, i = -i), l && (a = -a, o = -o);
    let u = t.apply({
        x: c ? n.minX + n.width : n.minX,
        y: l ? n.minY + n.height : n.minY
      }),
      d = Math.sqrt(r * r + i * i),
      f = Math.sqrt(a * a + o * o),
      p = this.sceneManager.camera.toScreen(u.x, u.y);
    this.renderTransform.set(r / d, i / d, a / f, o / f, p.x, p.y);
    let m = this.sceneManager.camera.zoom,
      h = n.width * d * m,
      g = n.height * f * m,
      _ = Math.atan2(i, r),
      v = e.type === `rectangle` ? e.properties.resolved.cornerRadius : void 0,
      y = Math.min(d, f) * m,
      b = (v?.[0] ?? 0) * y,
      x = (v?.[1] ?? 0) * y,
      S = (v?.[2] ?? 0) * y,
      C = (v?.[3] ?? 0) * y,
      w = e.getUIColor();
    (this.node !== e || this.screenWidth !== h || this.screenHeight !== g || this.rotation !== _ || this.normalizedFlipX !== c || this.normalizedFlipY !== l || this.primaryColor !== w || this.cornerRadii[0] !== b || this.cornerRadii[1] !== x || this.cornerRadii[2] !== S || this.cornerRadii[3] !== C) && (this.node = e, this.screenWidth = h, this.screenHeight = g, this.rotation = _, this.cornerRadii[0] = b, this.cornerRadii[1] = x, this.cornerRadii[2] = S, this.cornerRadii[3] = C, this.normalizedFlipX = c, this.normalizedFlipY = l, this.primaryColor = w, this.invalidateView());
    let T;
    if (this.sceneManager.shaderManager.hasShaders(e)) {
      let t = e.getFirstShaderBinding();
      t && (T = e.getShaderURL(t));
    }
    this.shaderURL !== T && (this.shaderURL = T, this.topEdgeViewDirty = true);
    let E = this.sceneManager.generations,
      D = e.hasDeferredGeneration && !this.sceneManager.scenegraph.isReadonly ? E.shownUrlFor(e) : void 0;
    this.deferredGenerationUrl !== D && (this.deferredGenerationUrl = D, this.topEdgeViewDirty = true);
    let O = !this.sceneManager.scenegraph.isReadonly && Fnt(e) != null;
    this.noteSendable !== O && (this.noteSendable = O, this.topEdgeViewDirty = true);
    let k = this.sceneManager.selectionManager.getReturnInstance() != null;
    this.returnToInstance !== k && (this.returnToInstance = k, this.topEdgeViewDirty = true), this.worldWidth = n.width, this.worldHeight = n.height;
  }
  updateFromWorldRect(e) {
    let t = this.sceneManager.camera.zoom,
      n = e.width * t,
      r = e.height * t;
    (this.node !== void 0 || this.screenWidth !== n || this.screenHeight !== r || this.rotation !== 0) && this.invalidateView(), this.shaderURL != null && (this.shaderURL = void 0, this.topEdgeViewDirty = true), this.deferredGenerationUrl != null && (this.deferredGenerationUrl = void 0, this.topEdgeViewDirty = true), this.noteSendable && (this.noteSendable = false, this.topEdgeViewDirty = true), this.returnToInstance && (this.returnToInstance = false, this.topEdgeViewDirty = true), this.node = void 0, this.screenWidth = n, this.screenHeight = r, this.worldWidth = e.width, this.worldHeight = e.height, this.rotation = 0, this.cornerRadii[0] = 0, this.cornerRadii[1] = 0, this.cornerRadii[2] = 0, this.cornerRadii[3] = 0, this.normalizedFlipX = false, this.normalizedFlipY = false, this.primaryColor = Gb.LIGHT_BLUE;
    let i = this.sceneManager.camera.toScreen(e.x, e.y);
    this.renderTransform.set(1, 0, 0, 1, i.x, i.y);
  }
  getLabelView() {
    this._labelView ||= new Wx({
      width: 0,
      height: 0,
      layout: z6.Vertical,
      alignItems: H6.Center,
      justifyContent: V6.Start,
      padding: [6, 0, 0, 0],
      children: [new Wx({
        ref: this.labelBackgroundRef,
        padding: [2, 4, 2, 4],
        backgroundColor: t6(this.primaryColor),
        cornerRadius: 4,
        children: [new Gx(this.sceneManager.skiaRenderer, {
          ref: this.labelTextRef,
          renderAsPath: false,
          fontSize: 12,
          color: `#ffffff`,
          fontFamily: `Inter`
        })]
      })]
    });
    let e = this.labelBackgroundRef.current;
    if (e) {
      let t = t6(this.primaryColor);
      e.props.backgroundColor !== t && (e.props.backgroundColor = t);
    }
    let t = `${Math.round(this.worldWidth * 100) / 100} x ${Math.round(this.worldHeight * 100) / 100}`,
      n = this.labelTextRef.current;
    return n && n.props.content !== t && (n.props.content = t, n.dirtyParagraph = true, this._labelView.performLayout()), this._labelView;
  }
  destroyAddVariantView() {
    this._addVariantView?.destroy(), this._addVariantView = void 0;
  }
  getAddVariantView(e, t) {
    return this._addVariantView && this.addVariantColor === e && this._addVariantView.children[0].height === t || (this.destroyAddVariantView(), this.addVariantColor = e, this._addVariantView = new Wx({
      width: 0,
      height: 0,
      layout: z6.None,
      children: [new Wx({
        x: 0,
        y: 0,
        width: t,
        height: t,
        layout: z6.Vertical,
        alignItems: H6.Center,
        justifyContent: V6.Center,
        backgroundColor: e,
        hoverBackgroundColor: DKe(e),
        cornerRadius: 4,
        cursor: `pointer`,
        tooltip: {
          label: j4().formatMessage(Egt.label)
        },
        onPointerDown: e => {
          e.preventDefault(), e.stopPropagation(), this.sceneManager.actions.run(Egt);
        },
        children: [new Zx({
          width: 12,
          height: 12,
          path: Ent,
          pathBounds: Dnt,
          outlineColor: `#ffffff`,
          outlineWidth: 2
        })]
      })]
    }), this._addVariantView.performLayout()), this._addVariantView;
  }
  getTopEdgeView() {
    if (!this.topEdgeViewDirty && this._topEdgeView) return this._topEdgeView;
    this._topEdgeView &&= (this._topEdgeView.destroy(), void 0);
    let e = [];
    if (this.shaderURL != null && e.push(new Wx({
      padding: [2, 4, 2, 4],
      backgroundColor: t6(Gb.LIGHT_BLUE),
      hoverBackgroundColor: `#2f86ea`,
      cornerRadius: 4,
      cursor: `pointer`,
      onPointerDown: e => {
        e.preventDefault(), e.stopPropagation();
        let t = this.sceneManager.stateManager.state;
        t instanceof FS && this.node && t.setShaderEditBinding(this.node.getFirstShaderBinding());
      },
      children: [new Gx(this.sceneManager.skiaRenderer, {
        renderAsPath: false,
        fontSize: 12,
        color: `#ffffff`,
        fontFamily: `Inter`,
        content: t7(this.shaderURL),
        maxWidth: 160,
        ellipsis: `...`,
        maxLines: 1
      })]
    })), this.noteSendable && e.push(new Wx({
      padding: [2, 4, 2, 4],
      backgroundColor: t6(Gb.LIGHT_BLUE),
      hoverBackgroundColor: `#2f86ea`,
      cornerRadius: 4,
      cursor: `pointer`,
      onPointerDown: e => {
        e.preventDefault(), e.stopPropagation();
        let t = this.node && Fnt(this.node);
        t != null && this.sceneManager.eventEmitter.emit(`promptAgent`, {
          prompt: t
        });
      },
      children: [new Gx(this.sceneManager.skiaRenderer, {
        renderAsPath: false,
        fontSize: 12,
        color: `#ffffff`,
        fontFamily: `Inter`,
        content: j4().formatMessage({
          id: `canvas.stickyNote.sendToAgent`,
          defaultMessage: `Send to Agent`
        })
      })]
    })), this.returnToInstance) {
      let t = t6(Gb.MAGENTA),
        n = DKe(t);
      e.push(new Wx({
        layout: z6.Horizontal,
        backgroundColor: t,
        cornerRadius: 4,
        clip: true,
        children: [new Wx({
          padding: [2, 4, 2, 4],
          hoverBackgroundColor: n,
          cursor: `pointer`,
          onPointerDown: e => {
            e.preventDefault(), e.stopPropagation(), this.sceneManager.actions.run(jgt);
          },
          children: [new Gx(this.sceneManager.skiaRenderer, {
            renderAsPath: false,
            fontSize: 12,
            color: `#ffffff`,
            fontFamily: `Inter`,
            content: j4().formatMessage(jgt.label)
          })]
        }), new Wx({
          height: `fill`,
          layout: z6.Vertical,
          justifyContent: V6.Center,
          padding: [0, 4, 0, 4],
          hoverBackgroundColor: n,
          cursor: `pointer`,
          tooltip: {
            label: j4().formatMessage({
              id: `canvas.returnToInstance.dismiss`,
              defaultMessage: `Dismiss`
            })
          },
          onPointerDown: e => {
            e.preventDefault(), e.stopPropagation(), this.sceneManager.selectionManager.dismissReturnToInstance();
          },
          children: [new Zx({
            width: 9,
            height: 9,
            path: Ont,
            pathBounds: knt,
            outlineColor: `#ffffff`,
            outlineWidth: 1.5
          })]
        })]
      }));
    }
    let t = this.deferredGenerationUrl;
    if (t != null) {
      let n = new Wx({
        padding: [2, 4, 2, 4],
        backgroundColor: lnt,
        hoverBackgroundColor: unt,
        cornerRadius: 4,
        cursor: `pointer`,
        onPointerDown: e => {
          e.preventDefault(), e.stopPropagation(), this.sceneManager.generations.generate(t);
        },
        children: [new Gx(this.sceneManager.skiaRenderer, {
          renderAsPath: false,
          fontSize: 12,
          color: dnt,
          fontFamily: `Inter`,
          content: j4().formatMessage(xet)
        })]
      });
      e.push(n);
    }
    return this._topEdgeView = new Wx({
      layout: z6.Horizontal,
      childSpacing: 4,
      padding: [0, 0, 6, 0],
      children: e
    }), this._topEdgeView.performLayout(), this.topEdgeViewDirty = false, this._topEdgeView;
  }
  getView() {
    if (!this.viewDirty && this._view) return this._view;
    this._view &&= (this._view.destroy(), void 0);
    let e = this.sceneManager,
      t = this.screenWidth,
      n = this.screenHeight,
      r = this.rotation,
      i = this.node,
      a = [],
      o = t6(this.primaryColor),
      s = i?.type === `browser` ? i : void 0;
    if ((i == null || !i.isInstanceBoundary && !s) && a.push(new Wx({
      width: t,
      height: n,
      outlineColor: o,
      outlineWidth: 1.25,
      outlineSide: `outside`
    })), !this.sceneManager.scenegraph.isReadonly && (t >= 10 || n >= 10)) {
      let c = [{
        x: 0,
        y: 0,
        dirX: -i7,
        dirY: -i7,
        id: this.normalizeHandleId(`tl`)
      }, {
        x: t,
        y: 0,
        dirX: i7,
        dirY: -i7,
        id: this.normalizeHandleId(`tr`)
      }, {
        x: 0,
        y: n,
        dirX: -i7,
        dirY: i7,
        id: this.normalizeHandleId(`bl`)
      }, {
        x: t,
        y: n,
        dirX: i7,
        dirY: i7,
        id: this.normalizeHandleId(`br`)
      }];
      for (let t of c) a.push(new Wx({
        x: t.x - 17.5,
        y: t.y - 17.5,
        width: 35,
        height: 35,
        backgroundColor: void 0,
        cursor: () => y5(`rotate`, t.dirX, t.dirY, r),
        onPointerDown: () => {
          if (!e.input) return;
          let n = e.input.worldMouse,
            i = e.camera.toScreen(n.x, n.y);
          e.stateManager.transitionTo(new aet(e, new C6(i.x, i.y), t.dirX, t.dirY, r));
        }
      }));
      a.push(new Wx({
        x: 0,
        y: 0,
        width: t,
        height: n,
        backgroundColor: void 0
      }));
      let l = 7.5,
        u = [{
          x: 0,
          y: -7.5,
          width: t,
          height: 15,
          dirX: 0,
          dirY: -1,
          id: this.normalizeHandleId(`t`)
        }, {
          x: 0,
          y: n - l,
          width: t,
          height: 15,
          dirX: 0,
          dirY: 1,
          id: this.normalizeHandleId(`b`)
        }, {
          x: -7.5,
          y: 0,
          width: 15,
          height: n,
          dirX: -1,
          dirY: 0,
          id: this.normalizeHandleId(`l`)
        }, {
          x: t - l,
          y: 0,
          width: 15,
          height: n,
          dirX: 1,
          dirY: 0,
          id: this.normalizeHandleId(`r`)
        }];
      for (let t of u) a.push(new Wx({
        x: t.x,
        y: t.y,
        width: t.width,
        height: t.height,
        backgroundColor: void 0,
        cursor: () => y5(`resize`, t.dirX, t.dirY, r),
        onPointerDown: () => {
          if (!e.input) return;
          let n = e.camera.toScreen(e.input.worldMouse.x, e.input.worldMouse.y);
          e.stateManager.transitionTo(new X$e(e, new C6(n.x, n.y), t.id, y5(`resize`, t.dirX, t.dirY, r)));
        }
      }));
      if (i && i.type === `rectangle` && t > 100 && n > 100) {
        let r = Math.min(t, n) / 2;
        if (12 < r) {
          let i = this.cornerRadii[0] === this.cornerRadii[1] && this.cornerRadii[1] === this.cornerRadii[2] && this.cornerRadii[2] === this.cornerRadii[3],
            s = [[0, 0, `cr_tl`], [t, 0, `cr_tr`], [0, n, `cr_bl`], [t, n, `cr_br`]];
          for (let [t, n, c] of s) {
            let s = this.normalizeHandleId(c),
              l = u3(Math.min(this.cornerRadii[Ant[s]], r), 0, r, 12, r),
              u = t === 0 ? l : t - l,
              d = n === 0 ? l : n - l;
            a.push(new Wx({
              x: u - 4.5,
              y: d - 4.5,
              width: 9,
              height: 9,
              cornerRadius: 9,
              backgroundColor: s === this.activeRadiusHandle ? o : `#ffffff`,
              hoverBackgroundColor: o,
              outlineColor: o,
              outlineWidth: 1,
              outlineSide: `outside`,
              cursor: `default`,
              layout: z6.Vertical,
              alignItems: H6.Center,
              justifyContent: V6.Center,
              children: i ? void 0 : [new Wx({
                width: 3,
                height: 3,
                cornerRadius: 3,
                backgroundColor: o
              })],
              onPointerDown: () => {
                if (!e.input) return;
                let t = e.camera.toScreen(e.input.worldMouse.x, e.input.worldMouse.y);
                e.stateManager.transitionTo(new K$e(e, new C6(t.x, t.y), s));
              }
            }));
          }
        }
      }
      for (let t of c) s || a.push(new Wx({
        x: t.x - 4,
        y: t.y - 4,
        width: 8,
        height: 8,
        backgroundColor: `#ffffff`,
        outlineColor: o,
        outlineWidth: 1
      })), a.push(new Wx({
        x: t.x - 7.5,
        y: t.y - 7.5,
        width: 15,
        height: 15,
        backgroundColor: void 0,
        cursor: () => y5(`resize`, t.dirX, t.dirY, r),
        onPointerDown: () => {
          if (!e.input) return;
          let n = e.camera.toScreen(e.input.worldMouse.x, e.input.worldMouse.y);
          e.stateManager.transitionTo(new X$e(e, new C6(n.x, n.y), t.id, y5(`resize`, t.dirX, t.dirY, r)));
        }
      }));
      (t < 25 || n < 25) && a.push(new Wx({
        x: 0,
        y: 0,
        width: t,
        height: n,
        backgroundColor: void 0
      }));
    }
    return this._view = new Wx({
      width: t,
      height: n,
      layout: z6.None,
      children: a
    }), this._view.performLayout(), this.viewDirty = false, this._view;
  }
  render(e, t) {
    if (this.topEdgeShown = false, this.addVariantShown = false, !this.enabled || !this.updateFromSelection()) return;
    let n = this.screenWidth,
      r = this.screenHeight,
      i = this.renderTransform;
    t.save(), t.concat(i.toArray(e.matrixArrayScratch)), this.getView().render(e, t, Ow.Canvas), t.restore();
    let a, o, s, c, l, u, d;
    Math.abs(i.d) >= Math.abs(i.b) ? (a = n / 2, o = i.d >= 0 ? r : 0, s = n, c = i.d >= 0 ? 0 : r, l = i.a, u = i.b, d = n) : (a = i.b >= 0 ? n : 0, o = r / 2, s = i.b >= 0 ? 0 : n, c = i.c < 0 ? 0 : r, l = i.c < 0 ? -i.c : i.c, u = i.c < 0 ? -i.d : i.d, d = r);
    let f = t6(this.primaryColor),
      p = this.node?.type === `browser` ? this.node : void 0;
    if (n > 10 || r > 10) {
      let n = this.getLabelView(),
        r = this.labelBackgroundRef.current?.getNodeBounds(),
        s = i.a * a + i.c * o + i.tx,
        c = i.b * a + i.d * o + i.ty,
        d = this.sceneManager.stateManager.state instanceof X$e;
      if (!p || d) {
        let i = this.sceneManager.selectionManager.selectedNodes,
          [a] = i,
          o = r !== void 0 && !d && i.size === 1 && $Fe(a) && !this.sceneManager.scenegraph.isReadonly,
          p = o ? -(Tnt + r.height) / 2 : 0;
        if (this.labelTransform.set(l, u, -u, l, s + l * p, c + u * p), t.save(), t.concat(this.labelTransform.toArray(e.matrixArrayScratch)), n.render(e, t, Ow.Canvas), t.restore(), o) {
          let n = p + r.maxX + Tnt,
            i = r.minY;
          this.addVariantTransform.set(l, u, -u, l, s + l * n - u * i, c + u * n + l * i), t.save(), t.concat(this.addVariantTransform.toArray(e.matrixArrayScratch)), this.getAddVariantView(f, r.height).render(e, t, Ow.Canvas), t.restore(), this.addVariantShown = true;
        }
      }
    }
    let m = this.getTopEdgeView();
    if (m.children.length > 0 && (d >= 90 || this.returnToInstance)) {
      let e = i.a * s + i.c * c + i.tx,
        t = i.b * s + i.d * c + i.ty;
      this.topEdgeTransform.set(l, u, -u, l, e - l * m.width + u * m.height, t - u * m.width - l * m.height), this.topEdgeShown = true;
    }
    let h = this.sceneManager.selectionManager.selectedNodes;
    !p && this.quickActions.canShowFrameActions(h, n) ? this.quickActions.renderFrameActions(t, {
      selectedNodes: h,
      selectionWidth: n,
      selectionHeight: r,
      renderTransform: i,
      primaryColorHex: f
    }) : this.quickActions.hide();
  }
  renderTopEdgeView(e, t) {
    this.topEdgeShown && (t.save(), t.concat(this.topEdgeTransform.toArray(e.matrixArrayScratch)), this.getTopEdgeView().render(e, t, Ow.Canvas), t.restore());
  }
  hoveredTooltip() {
    let e = this._addVariantView?.hoveredTooltipView;
    if (this.addVariantShown && e) return D2(e, this.addVariantTransform);
    if (!this.topEdgeShown) return;
    let t = this.getTopEdgeView().hoveredTooltipView;
    if (t) return D2(t, this.topEdgeTransform);
  }
  clearHover() {
    this._topEdgeView?.clearHover(), this._addVariantView?.clearHover(), this.quickActions.clearHover();
  }
  getTopEdgeReservedWidth(e) {
    return this.topEdgeShown && this.node === e ? this.getTopEdgeView().width + 8 : 0;
  }
  handlePointerDown(e, t, n) {
    if (!this.enabled || !this.updateFromSelection()) return 0;
    let r = this.sceneManager.camera.toScreen(t, n);
    if (this.quickActions.handlePointerDown(e, r.x, r.y)) return 1;
    if (this.addVariantShown && this._addVariantView) {
      let t = this.addVariantTransform.applyInverse(r);
      if (this._addVariantView.handleViewPointerDown(e, t.x, t.y)) return 1;
    }
    if (this.topEdgeShown) {
      let t = this.topEdgeTransform.applyInverse(r);
      if (this.getTopEdgeView().handleViewPointerDown(e, t.x, t.y)) return 2;
    }
    let i = this.renderTransform.applyInverse(r);
    return this.getView().handleViewPointerDown(e, i.x, i.y) ? 2 : (this.quickActions.close(), 0);
  }
  selectionContainsPoint(e, t) {
    let n = false;
    if (this.updateFromSelection()) {
      let r = this.sceneManager.camera.toScreen(e, t),
        i = this.renderTransform.applyInverse(r);
      n = i.x >= 0 && i.y >= 0 && i.x <= this.screenWidth && i.y <= this.screenHeight;
    }
    return n;
  }
  handlePointerMove(e, t) {
    if (!this.enabled || !this.updateFromSelection()) return;
    let n = this.sceneManager.camera.toScreen(e, t),
      r;
    if (this.topEdgeShown) {
      let e = this.topEdgeTransform.applyInverse(n);
      r = this.getTopEdgeView().handlePointerMove(e.x, e.y);
    }
    let i = this.quickActions.handlePointerMove(n.x, n.y);
    if (i) return i;
    if (this.addVariantShown && this._addVariantView) {
      let e = this.addVariantTransform.applyInverse(n),
        t = this._addVariantView.handlePointerMove(e.x, e.y);
      if (t) return t;
    }
    if (r) return r;
    let a = this.renderTransform.applyInverse(n);
    return this.getView().handlePointerMove(a.x, a.y);
  }
};
var Pnt = /\S/;
function Fnt(e) {
  if (e.type !== `note`) return;
  let t = e.properties.resolved.textContent;
  if (t != null && Pnt.test(t)) return t;
}

var Int = class {
  constructor(e, t, n) {
    this.frameParent = null, this.sceneManager = e, this.guidesGraph = e.guidesGraph, this.tool = t, this.startPointWorldSpace = n, this.sceneManager.config.data.roundToPixels && (this.startPointWorldSpace.x = Math.round(this.startPointWorldSpace.x), this.startPointWorldSpace.y = Math.round(this.startPointWorldSpace.y));
  }
  onEnter() {
    this.sceneManager.nodeManager.setIsDrawing(true), this.sceneManager.didDrag = false, this.sceneManager.nodeManager.startDrawing(this.startPointWorldSpace, this.tool), this.frameParent = this.sceneManager.selectionManager.findFrameForPosition(this.startPointWorldSpace.x, this.startPointWorldSpace.y, void 0, void 0);
  }
  onExit() {
    this.guidesGraph.finishDrawingGuide(), this.sceneManager.nodeManager.setIsDrawing(false), this.frameParent = null;
  }
  onPointerDown() {}
  onPointerMove(e) {
    if (!this.sceneManager.input) return;
    let t = this.sceneManager.input.worldMouse;
    this.sceneManager.config.data.roundToPixels && (t.x = Math.round(t.x), t.y = Math.round(t.y)), this.sceneManager.nodeManager.updateDrawing(t, e.shiftKey, e.altKey);
  }
  onPointerUp(e) {
    if (!this.sceneManager.input) return;
    let t = this.sceneManager,
      n = this.sceneManager.input.worldMouse;
    this.sceneManager.config.data.roundToPixels && (n.x = Math.round(n.x), n.y = Math.round(n.y));
    let r = this.sceneManager.scenegraph.beginUpdate();
    if (!r) return;
    let i = t.nodeManager.finishDrawing(r, n, e.shiftKey, e.altKey, this.frameParent);
    if (i && this.sceneManager.didDrag && i?.type === `frame`) {
      let e = i.parent?.children.slice();
      if (e) for (let t of e) t !== i && i.includesNode(t) && this.sceneManager.scenegraph.reparentNode(r, t, i);
    }
    i ? (t.selectionManager.clearSelection(false), t.setActiveTool(t.defaultTool), t.selectionManager.selectNode(i, false, true), i instanceof qx ? t.textEditorManager.startTextEditing(new Jx(i, t)) : t.stateManager.transitionTo(new FS(t))) : t.stateManager.transitionTo(new FS(t)), this.sceneManager.scenegraph.commitBlock(r, {
      undo: true
    }), this.frameParent = null;
  }
  onKeyUp() {}
  onToolChange() {}
  render() {}
};
var a7 = function (e) {
  return e[e.NotConsumed = 0] = `NotConsumed`, e[e.Consumed = 1] = `Consumed`, e;
}({});
var o7 = function (e) {
  return e[e.Single = 0] = `Single`, e[e.Double = 1] = `Double`, e;
}({});
var s7 = [{
  dx: -1,
  dy: -1
}, {
  dx: 1,
  dy: -1
}, {
  dx: 1,
  dy: 1
}, {
  dx: -1,
  dy: 1
}];
var Lnt = [{
  handle: {
    dx: 0,
    dy: -1
  },
  from: s7[0],
  to: s7[1]
}, {
  handle: {
    dx: 0,
    dy: 1
  },
  from: s7[3],
  to: s7[2]
}, {
  handle: {
    dx: -1,
    dy: 0
  },
  from: s7[0],
  to: s7[3]
}, {
  handle: {
    dx: 1,
    dy: 0
  },
  from: s7[1],
  to: s7[2]
}];
var Rnt = 8;
var znt = 14;
var Bnt = 3;
var Vnt = 12;
var Hnt = 28;
var Unt = 4;
var Wnt = 4;
var Gnt = 2;
var Knt = Math.PI / 12;
var c7 = 1;
var qnt = 1e-9;
var Jnt = [{
  x: 0,
  y: 0
}, {
  x: 1,
  y: 0
}, {
  x: .5,
  y: .5
}, {
  x: 0,
  y: 1
}, {
  x: 1,
  y: 1
}];
var l7 = [{
  x: 0,
  y: 0
}, {
  x: 1,
  y: 0
}, {
  x: 0,
  y: 1
}, {
  x: 1,
  y: 1
}];
var u7 = Q4.MakeXYWH(0, 0, 1, 1);
function Ynt(e, t) {
  let n = Math.sqrt(_3(t.a, t.b, t.a, t.b)),
    r = Math.sqrt(_3(t.c, t.d, t.c, t.d));
  return {
    x: o3(t.a, n) * e.dx + o3(t.c, r) * e.dy,
    y: o3(t.b, n) * e.dx + o3(t.d, r) * e.dy
  };
}

function d7(e, t, n = 0) {
  let r = t.apply({
    x: (e.dx + 1) / 2,
    y: (e.dy + 1) / 2
  });
  if (n !== 0) {
    let i = Ynt(e, t);
    r.x += i.x * n, r.y += i.y * n;
  }
  return r;
}

function f7(e, t) {
  let n = t.applyInverse(e);
  return n.x >= 0 && n.x <= 1 && n.y >= 0 && n.y <= 1;
}

function Xnt(e) {
  let t = [];
  for (let n of Jnt) {
    let r = e.apply(n);
    t.push([r.x, r.y]);
  }
  return t;
}

function Znt(e) {
  switch (e) {
    case E6.Stretch:
    case E6.Cover:
      return true;
    case E6.Contain:
      return false;
    default:
      throw Error(`Unhandled stretch mode: ${e}`);
  }
}

function Qnt(e, t, n, r, i) {
  let a = Vnt / r;
  for (let r of s7) {
    let i = d7(r, n);
    if (Math.abs(e.x - i.x) <= a && Math.abs(e.y - i.y) <= a) return {
      kind: 0,
      box: t,
      handle: r
    };
  }
  let o = Unt / r;
  for (let r of Lnt) {
    let i = d7(r.from, n),
      a = d7(r.to, n);
    if (e3(i, a) !== 0 && cVe(i, a, e).distanceSq <= o * o) return {
      kind: 0,
      box: t,
      handle: r.handle
    };
  }
  if (i && !f7(e, n)) {
    let i = Hnt / r;
    for (let r of s7) if ($4(e, d7(r, n)) <= i) return {
      kind: 1,
      box: t,
      handle: r
    };
  }
}

function p7(e, t, n) {
  let r = d3(0, e, 1),
    i = n;
  return t > qnt ? i = Math.min(n, (1 - r) / t) : t < -1e-9 && (i = Math.min(n, -r / t)), Math.max(0, i);
}

function $nt(e, t, n) {
  let r = e.scaleX;
  t.dx === 0 && (r = e.scaleY), r = Math.max(r, n), e.scaleX = r, e.scaleY = r;
}

function ert(e, t, n) {
  let r = t.apply({
    x: e.pivotX,
    y: e.pivotY
  });
  if (n) {
    let n = e.scaleX;
    for (let i of l7) {
      let a = i.x - e.pivotX,
        o = i.y - e.pivotY;
      n = p7(r.x, a * t.a + o * t.c, n), n = p7(r.y, a * t.b + o * t.d, n);
    }
    e.scaleX = n, e.scaleY = n;
  } else {
    let n = e.scaleX;
    for (let i of l7) {
      let a = i.x - e.pivotX,
        o = i.y - e.pivotY;
      n = p7(r.x + o * t.c, a * t.a, n), n = p7(r.y + o * t.d, a * t.b, n);
    }
    let i = e.scaleY;
    for (let a of l7) {
      let o = a.x - e.pivotX,
        s = a.y - e.pivotY;
      i = p7(r.x + n * o * t.a, s * t.c, i), i = p7(r.y + n * o * t.b, s * t.d, i);
    }
    e.scaleX = n, e.scaleY = i;
  }
}

function trt(e, t) {
  let n = 1 / 0;
  for (let r of l7) {
    let i = t.apply(r);
    n = p7(e.pivotX, i.x - e.pivotX, n), n = p7(e.pivotY, i.y - e.pivotY, n);
  }
  if (n > 0 && Number.isFinite(n)) {
    let t = Math.max(e.scaleX, 1 / n);
    e.scaleX = t, e.scaleY = t;
  }
}

var nrt = class {
  constructor(e, t) {
    this.view = void 0, this.mode = void 0, this.canReset = false, this.anchor = {
      x: 0,
      y: 0
    }, this.fontsChanged = () => {
      this.view?.onFontsChanged() && this.clear();
    }, this.clear = () => {
      this.view != null && (this.view.destroy(), this.view = void 0, this.mode = void 0, this.manager.requestFrame());
    }, this.state = e, this.manager = t;
  }
  handlePointerDown(e, t) {
    let n = false,
      r = this.view;
    if (r != null) {
      let i = this.viewPoint(r, t);
      n = r.handleViewPointerDown(e, i.x, i.y);
    }
    return n;
  }
  cursor(e) {
    let t,
      n = this.view;
    if (n != null) {
      let r = this.viewPoint(n, e);
      t = n.handlePointerMove(r.x, r.y);
    }
    return t;
  }
  render(e, t, n, r, i) {
    let a = this.view;
    (a == null || this.mode !== n || this.canReset !== r) && (a?.destroy(), a = this.build(n, r), this.view = a, this.mode = n, this.canReset = r), this.anchor.x = i.x, this.anchor.y = i.y;
    let o = this.manager.camera.zoom;
    t.save(), t.translate(i.x, i.y), t.scale(1 / o, 1 / o), t.translate(-a.width / 2, 0), a.render(e, t, Ow.Canvas), t.restore();
  }
  viewPoint(e, t) {
    let n = this.manager.camera.zoom;
    return {
      x: (t.x - this.anchor.x) * n + e.width / 2,
      y: (t.y - this.anchor.y) * n
    };
  }
  build(e, t) {
    let n = this.manager.skiaRenderer,
      r = t6(Gb.LIGHT_BLUE),
      i = [{
        mode: E6.Stretch,
        label: `Stretch`
      }, {
        mode: E6.Cover,
        label: `Fill`
      }, {
        mode: E6.Contain,
        label: `Fit`
      }],
      a = [];
    for (let t of i) {
      let i = t.mode === e;
      a.push(new Wx({
        width: 64,
        height: 28,
        layout: z6.Horizontal,
        alignItems: H6.Center,
        justifyContent: V6.Center,
        cornerRadius: 14,
        backgroundColor: i ? r : void 0,
        hoverBackgroundColor: i ? r : `#0000000d`,
        onPointerDown: () => {
          this.state.setMode(t.mode);
        },
        children: [new Gx(n, {
          renderAsPath: false,
          fontSize: 12,
          fontFamily: `Inter`,
          fontWeight: `500`,
          color: i ? `#ffffff` : `#000000b3`,
          content: t.label
        })]
      }));
    }
    let o = new Wx({
        layout: z6.Horizontal,
        alignItems: H6.Center,
        childSpacing: 2,
        padding: [3, 3, 3, 3],
        cornerRadius: 17,
        backgroundColor: `#fafafa`,
        outlineColor: `#e4e4e7`,
        outlineWidth: 1,
        cursor: `default`,
        onPointerDown: () => {},
        children: a
      }),
      s = new Wx({
        layout: z6.Horizontal,
        alignItems: H6.Center,
        padding: [3, 3, 3, 3],
        cornerRadius: 17,
        backgroundColor: `#fafafa`,
        outlineColor: `#e4e4e7`,
        outlineWidth: 1,
        cursor: `default`,
        onPointerDown: () => {},
        children: [new Wx({
          width: 80,
          height: 28,
          layout: z6.Horizontal,
          alignItems: H6.Center,
          justifyContent: V6.Center,
          cornerRadius: 14,
          hoverBackgroundColor: t ? `#0000000d` : void 0,
          onPointerDown: () => {
            this.state.resetCrop();
          },
          children: [new Gx(n, {
            renderAsPath: false,
            fontSize: 12,
            fontFamily: `Inter`,
            fontWeight: `500`,
            color: t ? `#000000b3` : `#00000040`,
            content: `Reset crop`
          })]
        })]
      }),
      c = new Wx({
        layout: z6.Horizontal,
        alignItems: H6.Center,
        childSpacing: 8,
        children: [o, s]
      });
    return c.performLayout(), c;
  }
};
var rrt = class e {
  constructor(e, t, n, r) {
    this.hidesSelectionOutline = true, this.selection = 0, this.drag = void 0, this.image = void 0, this.writing = false, this.onSelectionChange = () => {
      this.manager.selectionManager.getSingleSelectedNode() !== this.node && this.finish();
    }, this.onNodePropertyChange = e => {
      e === this.node && !this.writing && (this.drag != null && this.endDrag(), this.imageFill() ?? this.finish());
    }, this.manager = e, this.node = t, this.property = n, this.fillIndex = r, this.toolbar = new nrt(this, e), this.updateBatch = e.scenegraph.createUpdateBatch();
  }
  static enterForNode(t, n) {
    let r = n.properties.resolved.fills ?? [];
    for (let i = r.length - 1; i >= 0; i--) {
      let a = r[i];
      if (a.type === T6.Image && a.enabled) return e.enterForFill(t, n, `fills`, i) != null;
    }
    return false;
  }
  static enterForFill(t, n, r, i) {
    if (t.scenegraph.isReadonly) return;
    let a = t.stateManager.state;
    if (a instanceof e && a.edits(n, r, i)) return a;
    t.scenegraph.updateLayout();
    let o = n.localBounds();
    if (o.width <= 0 || o.height <= 0) return;
    let s = n.properties.resolved[r]?.[i];
    if (s?.type !== T6.Image || !s.enabled) return;
    t.selectionManager.selectNode(n);
    let c = new e(t, n, r, i);
    return t.stateManager.transitionTo(c), c;
  }
  edits(e, t, n) {
    return this.node === e && this.property === t && this.fillIndex === n;
  }
  onEnter() {
    this.manager.resizeHandles.enabled = false, this.manager.setHighlight(), this.manager.selectionManager.setHoveredNode(null), this.manager.eventEmitter.on(`selectionChange`, this.onSelectionChange), this.manager.scenegraph.on(`nodePropertyChange`, this.onNodePropertyChange), this.manager.skiaRenderer.fontManager.events.on(`fontsChanged`, this.toolbar.fontsChanged), this.manager.setCursor(`grab`);
  }
  onExit() {
    this.endDrag(), this.manager.resizeHandles.enabled = true, this.manager.eventEmitter.off(`selectionChange`, this.onSelectionChange), this.manager.scenegraph.off(`nodePropertyChange`, this.onNodePropertyChange), this.manager.skiaRenderer.fontManager.events.off(`fontsChanged`, this.toolbar.fontsChanged), this.toolbar.clear();
  }
  finish() {
    this.manager.stateManager.transitionTo(new FS(this.manager));
  }
  setMode(e) {
    let t = this.imageFill();
    if (t != null && t.mode !== e) {
      this.endDrag();
      let t = this.fillCopy();
      if (t != null) {
        t.mode = e, this.writing = true;
        try {
          this.writeFill(t);
        } finally {
          this.writing = false;
        }
      }
      this.updateBatch.end();
    }
  }
  resetCrop() {
    let e = this.image,
      t = this.fillCopy();
    if (e != null && t != null && b3(e.matrix) !== 0 && this.isCropped()) {
      this.endDrag();
      let n = e.matrix,
        r = Math.sqrt(_3(n.a, n.b, n.a, n.b)),
        i = Math.sqrt(_3(n.c, n.d, n.c, n.d)),
        a = this.node.getWorldMatrix().clone().append(n).append(new w6().set(o3(1, r), 0, 0, o3(1, i), 0, 0)),
        o = this.node.localBounds(),
        s = r,
        c = i;
      switch (e.mode) {
        case E6.Stretch:
          break;
        case E6.Cover:
        case E6.Contain:
          c = o3(r * e.height, e.width);
          break;
        default:
          {
            let t = e.mode;
            throw Error(`Unhandled stretch mode: ${t}`);
          }
      }
      let l = this.manager.config.data.roundToPixels;
      l && (s = Math.max(c7, Math.round(s)), c = Math.max(c7, Math.round(c))), t.transform = void 0, this.writing = true;
      try {
        let e = this.updateBatch;
        this.node.isInLayout() || (this.node.setWorldTransform(e, a), l && e.update(this.node, {
          x: Math.round(this.node.properties.resolved.x),
          y: Math.round(this.node.properties.resolved.y)
        })), h5(e, this.node, !f3(s, o.width), !f3(c, o.height)), e.update(this.node, {
          width: s,
          height: c
        }), this.writeFill(t);
      } finally {
        this.writing = false;
      }
      this.updateBatch.end();
    }
  }
  imageFill() {
    if (this.node.destroyed) return;
    let e = this.node.properties.resolved[this.property]?.[this.fillIndex];
    if (e?.type === T6.Image && e.enabled) return e;
  }
  fillCopy() {
    let e = this.node.properties[this.property]?.[this.fillIndex];
    if (e?.type === T6.Image) return {
      ...e
    };
  }
  writeFill(e) {
    let t = this.node.properties[this.property];
    if (t != null) {
      let n = [...t];
      n[this.fillIndex] = e;
      let r = {};
      r[this.property] = n, this.updateBatch.update(this.node, r);
    }
  }
  cropBoxLocal() {
    let e = this.image,
      t;
    if (e != null && !Znt(e.mode)) t = e.regionBox;else {
      let e = this.node.localBounds();
      t = new w6().set(e.width, 0, 0, e.height, 0, 0);
    }
    return t;
  }
  cropBoxWorld() {
    return this.node.getWorldMatrix().clone().append(this.cropBoxLocal());
  }
  imageBoxWorld() {
    let e = this.image;
    if (e != null) return this.node.getWorldMatrix().clone().append(e.matrix);
  }
  boxWorld(e) {
    switch (e) {
      case 0:
        return this.cropBoxWorld();
      case 1:
        return this.imageBoxWorld();
      default:
        throw Error(`Unhandled crop box: ${e}`);
    }
  }
  isCropped() {
    let e = false,
      t = this.image;
    if (t != null) {
      let n = t.matrix,
        r = this.node.localBounds(),
        i = .001;
      this.manager.config.data.roundToPixels && (i = 1), e = !(f3(n.a, r.width, i) && f3(n.b, 0, i) && f3(n.c, 0, i) && f3(n.d, r.height, i) && f3(n.tx, 0, i) && f3(n.ty, 0, i));
    }
    return e;
  }
  editedBox() {
    let e = this.selection,
      t = this.image;
    return t != null && !Znt(t.mode) && (e = 1), e;
  }
  hitBox(e, t, n) {
    let r,
      i = this.boxWorld(t);
    return i != null && b3(i) !== 0 && (r = Qnt(e, t, i, this.manager.camera.zoom, n)), r;
  }
  hitTarget(e) {
    let t,
      n = this.image;
    if (n != null) {
      let r = Znt(n.mode),
        i = this.editedBox(),
        a = +(i === 0);
      if (t = this.hitBox(e, i, true), t == null && r && (t = this.hitBox(e, a, false)), t == null) {
        let n = this.boxWorld(i),
          r = this.imageBoxWorld();
        n != null && f7(e, n) ? t = {
          kind: 2,
          box: i
        } : r != null && f7(e, r) ? t = {
          kind: 2,
          box: 1
        } : f7(e, this.cropBoxWorld()) && (t = {
          kind: 2,
          box: 0
        });
      }
      t != null && t.kind === 2 && t.box === 0 && (!r || this.node.isInLayout()) && (t = {
        kind: 2,
        box: 1
      });
    }
    return t;
  }
  cursor(e) {
    if (e == null) return `default`;
    switch (e.kind) {
      case 2:
        return this.drag == null ? `grab` : `grabbing`;
      case 0:
      case 1:
        {
          let t = this.boxWorld(e.box);
          if (t == null) return `default`;
          let n = Ynt(e.handle, t);
          return y5(e.kind === 0 ? `resize` : `rotate`, n.x, n.y, 0);
        }
      default:
        throw Error(`Unhandled crop target: ${JSON.stringify(e)}`);
    }
  }
  updateHoverCursor(e) {
    let t = this.toolbar.cursor(e);
    t ??= this.cursor(this.hitTarget(e)), this.manager.setCursor(t);
  }
  onPointerDown(e) {
    if (e.button !== 0 || this.manager.input == null) return;
    this.manager.scenegraph.updateLayout();
    let t = this.manager.input.worldMouse;
    if (this.toolbar.handlePointerDown(e, t)) return;
    let n = this.hitTarget(t);
    if (n == null || this.manager.scenegraph.isReadonly) {
      this.manager.stateManager.pressTracker.reset(), this.finish();
      return;
    }
    let r = this.image,
      i = this.node.localBounds();
    if (r != null && b3(r.matrix) !== 0 && i.width > 0 && i.height > 0) {
      switch (n.kind) {
        case 0:
        case 1:
          this.selection = n.box, this.manager.requestFrame();
          break;
        case 2:
          break;
        default:
          throw Error(`Unhandled crop target: ${JSON.stringify(n)}`);
      }
      let e = this.node.getWorldMatrix().clone(),
        a = this.cropBoxLocal();
      this.drag = {
        mode: r.mode,
        target: n,
        start: {
          x: t.x,
          y: t.y
        },
        transform: e,
        cropLocal: a,
        crop: e.clone().append(a),
        image: e.clone().append(r.matrix),
        cropToImage: r.matrix.clone().invert().append(a),
        width: i.width,
        height: i.height,
        flipX: this.node.properties.resolved.flipX ?? false,
        flipY: this.node.properties.resolved.flipY ?? false,
        moved: false
      }, this.manager.lockCursor(this.cursor(n));
    }
  }
  onPointerMove(e) {
    if (this.manager.input == null) return;
    let t = this.manager.input.worldMouse,
      n = this.drag;
    if (n == null) {
      this.updateHoverCursor(t);
      return;
    }
    if (!n.moved) {
      if ($4(t, n.start) * this.manager.camera.zoom < Gnt) return;
      n.moved = true, n.target.kind === 2 && (this.selection = n.target.box);
    }
    let r = n.target,
      i = n.crop,
      a = n.image;
    switch (r.box) {
      case 0:
        i = this.dragBox(n, n.crop, n.image, t, e);
        break;
      case 1:
        a = this.dragBox(n, n.image, n.crop, t, e);
        break;
      default:
        {
          let e = r.box;
          throw Error(`Unhandled crop box: ${e}`);
        }
    }
    switch (n.mode) {
      case E6.Stretch:
      case E6.Contain:
        break;
      case E6.Cover:
        {
          let e = i.clone().invert().append(a);
          _Ue(e), r.box === 0 && r.kind === 2 ? i = a.clone().append(e.invert()) : a = i.clone().append(e);
          break;
        }
      default:
        {
          let e = n.mode;
          throw Error(`Unhandled stretch mode: ${e}`);
        }
    }
    this.writing = true;
    try {
      let e = n.cropLocal;
      if (r.box === 0) {
        this.applyCropBox(n, i), this.manager.scenegraph.updateLayout();
        let t = this.node.localBounds();
        e = new w6().set(t.width, 0, 0, t.height, 0, 0);
      }
      let t = this.fillCopy();
      t != null && (j6(t, this.node.getWorldMatrix().clone().append(e).invert().append(a)), this.writeFill(t));
    } finally {
      this.writing = false;
    }
    this.manager.lockCursor(this.cursor(n.target)), this.manager.didDrag = true, this.manager.requestFrame();
  }
  onPointerUp() {
    let e = this.drag;
    if (this.endDrag(), e != null && !e.moved && e.target.kind === 2) {
      let t = f7(e.start, e.crop),
        n = f7(e.start, e.image);
      this.selection = t && n ? +(this.selection === 0) : +!!n, this.manager.requestFrame();
    }
    this.manager.input != null && this.updateHoverCursor(this.manager.input.worldMouse);
  }
  dragBox(e, t, n, r, i) {
    let a = e.target,
      o = this.manager.snapManager,
      s = a.box === 0 && this.manager.config.data.roundToPixels;
    switch (a.kind) {
      case 2:
        {
          let i = t.clone().translate(r.x - e.start.x, r.y - e.start.y),
            a = o.snapPointsToCandidates(Xnt(i), Xnt(n));
          return i.translate(a[0], a[1]), s && (i.tx = Math.round(i.tx), i.ty = Math.round(i.ty)), i;
        }
      case 0:
        {
          let c = d7(a.handle, t),
            l = {
              x: c.x + r.x - e.start.x,
              y: c.y + r.y - e.start.y
            },
            u = o.snapPointsToCandidates([[l.x, l.y]], Xnt(n));
          if (l.x += u[0], l.y += u[1], s) {
            let t = e.transform.applyInverse(l);
            t.x = Math.round(t.x), t.y = Math.round(t.y), l = e.transform.apply(t);
          }
          let d = o3(c7, Math.sqrt(_3(t.a, t.b, t.a, t.b))),
            f = o3(c7, Math.sqrt(_3(t.c, t.d, t.c, t.d))),
            p;
          switch (e.mode) {
            case E6.Stretch:
              p = _5(u7, {
                dx: a.handle.dx,
                dy: a.handle.dy,
                point: t.applyInverse(l),
                proportional: i.shiftKey,
                symmetric: i.altKey
              }), Math.abs(p.scaleX) < d && (p.scaleX = p.scaleX < 0 ? -d : d), Math.abs(p.scaleY) < f && (p.scaleY = p.scaleY < 0 ? -f : f);
              break;
            case E6.Contain:
              p = _5(u7, {
                dx: a.handle.dx,
                dy: a.handle.dy,
                point: t.applyInverse(l),
                proportional: true,
                symmetric: i.altKey
              }), $nt(p, a.handle, Math.max(d, f));
              break;
            case E6.Cover:
              switch (a.box) {
                case 0:
                  if (p = _5(u7, {
                    dx: a.handle.dx,
                    dy: a.handle.dy,
                    point: t.applyInverse(l),
                    proportional: i.shiftKey,
                    symmetric: i.altKey
                  }), i.shiftKey && $nt(p, a.handle, 0), ert(p, e.cropToImage, i.shiftKey), i.shiftKey) {
                    let e = Math.max(p.scaleX, d, f);
                    p.scaleX = e, p.scaleY = e;
                  } else p.scaleX = Math.max(p.scaleX, d), p.scaleY = Math.max(p.scaleY, f);
                  break;
                case 1:
                  p = _5(u7, {
                    dx: a.handle.dx,
                    dy: a.handle.dy,
                    point: t.applyInverse(l),
                    proportional: true,
                    symmetric: i.altKey
                  }), $nt(p, a.handle, Math.max(d, f)), trt(p, e.cropToImage);
                  break;
                default:
                  {
                    let e = a.box;
                    throw Error(`Unhandled crop box: ${e}`);
                  }
              }
              break;
            default:
              {
                let t = e.mode;
                throw Error(`Unhandled stretch mode: ${t}`);
              }
          }
          return t.clone().append(J$e(p));
        }
      case 1:
        {
          let n = t.apply({
              x: .5,
              y: .5
            }),
            a = r3(n, r) - r3(n, e.start);
          if (i.shiftKey) {
            let e = Math.atan2(t.b, t.a);
            a = S3(e + a, Knt) - e;
          }
          return t.clone().translate(-n.x, -n.y).rotate(a).translate(n.x, n.y);
        }
      default:
        throw Error(`Unhandled crop target: ${JSON.stringify(a)}`);
    }
  }
  applyCropBox(e, t) {
    let n = this.updateBatch;
    switch (e.target.kind) {
      case 2:
      case 1:
        {
          let r = t.clone().append(new w6().set(o3(1, e.width), 0, 0, o3(1, e.height), 0, 0));
          this.node.setWorldTransform(n, r);
          break;
        }
      case 0:
        {
          let r = e.transform.clone().invert().append(t),
            i = Math.abs(r.a),
            a = Math.abs(r.d),
            o = {
              width: i,
              height: a,
              flipX: e.flipX !== r.a < 0,
              flipY: e.flipY !== r.d < 0
            };
          if (!this.node.isInLayout()) {
            let t = e.transform.apply({
                x: r.tx,
                y: r.ty
              }),
              n = this.node.worldToParent(t.x, t.y);
            o.x = n.x, o.y = n.y;
          }
          h5(n, this.node, !f3(i, e.width), !f3(a, e.height)), n.update(this.node, o);
          break;
        }
      default:
        {
          let t = e.target;
          throw Error(`Unhandled crop target: ${JSON.stringify(t)}`);
        }
    }
  }
  endDrag() {
    this.drag = void 0, this.updateBatch.end(), this.manager.snapManager.reset(), this.manager.unlockCursor(), this.manager.requestFrame();
  }
  cancelDrag() {
    this.updateBatch.cancel(), this.endDrag();
  }
  onWindowBlur() {
    this.cancelDrag();
  }
  onKeyDown(e) {
    switch (e.key) {
      case `Escape`:
        return this.drag == null ? this.finish() : this.cancelDrag(), a7.Consumed;
      case `Enter`:
        return this.finish(), a7.Consumed;
    }
    return a7.NotConsumed;
  }
  onUndo() {
    return this.endDrag(), a7.NotConsumed;
  }
  onRedo() {
    return this.endDrag(), a7.NotConsumed;
  }
  onToolChange(e, t) {
    t !== `move` && t !== `hand` && this.finish();
  }
  render(e, t) {
    let n = this.imageFill();
    if (n == null) return;
    let {
        width: r,
        height: i
      } = this.node.localBounds(),
      a = this.manager.assetManager.requestAsset(n.url, this.node);
    switch (a.status.kind) {
      case i4.Resolved:
        {
          let e = new w6();
          O6(n, e);
          let t = new w6();
          k6(n.mode, e, r, i, a.status.width, a.status.height, t), this.image = {
            mode: n.mode,
            matrix: t.clone().append(e),
            regionBox: t,
            transform: e,
            width: a.status.width,
            height: a.status.height
          };
          break;
        }
      case i4.Unresolved:
      case i4.Unavailable:
        this.image = void 0;
        break;
      default:
        {
          let e = a.status;
          throw Error(`Unhandled asset status: ${JSON.stringify(e)}`);
        }
    }
    let o = this.manager.camera.zoom,
      s = this.editedBox(),
      c = new q.Paint();
    c.setAntiAlias(true), t.save(), t.concat(this.node.getWorldMatrix().toArray(e.matrixArrayScratch));
    let l = this.image;
    if (l != null) {
      let r = l.matrix;
      c.setAlphaf(.3 * n.opacityPercent / 100);
      let i = Q4.MakeXYWH(0, 0, 1, 1);
      i.transform(r), t.saveLayer(void 0, [i.minX, i.minY, i.maxX, i.maxY]), t.save(), t.concat(r.toArray(e.matrixArrayScratch));
      let u = t.getTotalMatrix(),
        d = this.manager.assetManager.requestImage(a, M3t(u[0], u[3], u[1], u[4], l.width, l.height));
      if (d != null && t.drawImageRect(d, [0, 0, d.width(), d.height()], [0, 0, 1, 1], c, true, q.FilterMode.Linear, q.MipmapMode.None), t.restore(), t.save(), !Znt(l.mode)) {
        let n = l.regionBox;
        t.concat(n.toArray(e.matrixArrayScratch)), t.clipRect([0, 0, 1, 1], q.ClipOp.Intersect, true), t.concat(n.clone().invert().toArray(e.matrixArrayScratch));
      }
      let f = new q.Paint();
      switch (f.setAntiAlias(true), f.setBlendMode(q.BlendMode.DstOut), e.silhouetteRenderer.draw(t, this.node, Ex.OwnPaint, f), f.delete(), t.restore(), t.restore(), c.setAlphaf(1), c.setStyle(q.PaintStyle.Stroke), c.setStrokeJoin(q.StrokeJoin.Miter), c.setStrokeWidth(1 / o), s) {
        case 0:
          {
            let e = irt(r, -.5 / o);
            c.setColor([1, 1, 1, .9]), t.drawPath(e, c), e.delete();
            let n = irt(r, .5 / o);
            c.setColor([0, 0, 0, .5]), t.drawPath(n, c), n.delete();
            break;
          }
        case 1:
          {
            let e = irt(r, 0);
            c.setColor(Gb.LIGHT_BLUE), t.drawPath(e, c), e.delete(), ort(t, c, r, o);
            break;
          }
        default:
          throw Error(`Unhandled crop box: ${s}`);
      }
    }
    {
      let e = this.cropBoxLocal();
      t.save(), t.translate(e.tx, e.ty);
      let n = Wnt / o,
        r = q.PathEffect.MakeDash([n, n]);
      c.setPathEffect(r), c.setStyle(q.PaintStyle.Stroke), c.setColor(Gb.LIGHT_BLUE), c.setStrokeWidth(1 / o), t.drawLine(0, 0, e.a, 0, c), t.drawLine(e.a, 0, e.a, e.d, c), t.drawLine(e.a, e.d, 0, e.d, c), t.drawLine(0, e.d, 0, 0, c), c.setPathEffect(void 0), r.delete(), s === 0 && art(t, c, e.a, e.d, o), t.restore();
    }
    if (t.restore(), c.delete(), !this.manager.scenegraph.isReadonly) {
      let r = Q4.MakeXYWH(0, 0, 1, 1);
      r.transform(this.cropBoxWorld());
      let i = r.maxY,
        a = this.imageBoxWorld();
      if (a != null) {
        let e = Q4.MakeXYWH(0, 0, 1, 1);
        e.transform(a), i = Math.max(i, e.maxY);
      }
      this.toolbar.render(e, t, n.mode, this.isCropped(), {
        x: (r.minX + r.maxX) / 2,
        y: i + 32 / this.manager.camera.zoom
      });
    }
  }
};
function irt(e, t) {
  let n = new q.PathBuilder();
  for (let r = 0; r < s7.length; r++) {
    let i = d7(s7[r], e, t);
    r === 0 ? n.moveTo(i.x, i.y) : n.lineTo(i.x, i.y);
  }
  return n.close(), n.detachAndDelete();
}

function art(e, t, n, r, i) {
  let a = znt / i,
    o = Bnt / i,
    s = o / 2,
    c = new q.PathBuilder();
  for (let e of s7) {
    let t = (e.dx + 1) / 2 * n + e.dx * s,
      i = (e.dy + 1) / 2 * r + e.dy * s;
    c.moveTo(t - a * e.dx, i), c.lineTo(t, i), c.lineTo(t, i - a * e.dy);
  }
  for (let e of Lnt) {
    let t = e.handle,
      i = (t.dx + 1) / 2 * n + t.dx * s,
      o = (t.dy + 1) / 2 * r + t.dy * s;
    t.dx === 0 ? (c.moveTo(i - a / 2, o), c.lineTo(i + a / 2, o)) : (c.moveTo(i, o - a / 2), c.lineTo(i, o + a / 2));
  }
  let l = c.detachAndDelete();
  t.setStyle(q.PaintStyle.Stroke), t.setStrokeCap(q.StrokeCap.Butt), t.setStrokeJoin(q.StrokeJoin.Miter), t.setColor(Gb.LIGHT_BLUE), t.setStrokeWidth(o), e.drawPath(l, t), l.delete();
}

function ort(e, t, n, r) {
  let i = Rnt / 2 / r,
    a = Math.atan2(n.b, n.a);
  for (let o of s7) {
    let s = d7(o, n);
    e.save(), e.translate(s.x, s.y), e.rotate(c3(a), 0, 0), t.setStyle(q.PaintStyle.Fill), t.setColor([1, 1, 1, 1]), e.drawRect4f(-i, -i, i, i, t), t.setStyle(q.PaintStyle.Stroke), t.setColor(Gb.LIGHT_BLUE), t.setStrokeWidth(1 / r), e.drawRect4f(-i, -i, i, i, t), e.restore();
  }
}

function srt(e, t, n, r) {
  let i = Math.min(n.x, r.x),
    a = Math.min(n.y, r.y),
    o = Math.max(n.x, r.x),
    s = Math.max(n.y, r.y),
    c = 1 / t,
    l = new q.Paint();
  l.setAntiAlias(true), l.setColor(Gb.LIGHT_BLUE), l.setStyle(q.PaintStyle.Fill), l.setAlphaf(.1), e.drawRect4f(i, a, o, s, l), l.setStyle(q.PaintStyle.Stroke), l.setStrokeWidth(c), l.setAlphaf(1), e.drawRect4f(i - c / 2, a - c / 2, o + c / 2, s + c / 2, l), l.delete();
}

var m7 = class {
  constructor(e, t) {
    this.active = false, this.endWorldPoint = {
      x: 0,
      y: 0
    }, this.sceneManager = e, this.startWorldPoint = {
      x: t.x,
      y: t.y
    }, this.initialSelection = new Set(this.sceneManager.selectionManager.selectedNodes);
  }
  onEnter() {
    let e = this.sceneManager;
    e.didDrag = false, this.active = false;
  }
  onExit() {
    this.active = false;
  }
  onPointerDown() {
    this.active = false;
  }
  onPointerMove() {
    if (!this.sceneManager.input) return;
    let e = this.sceneManager,
      t = this.sceneManager.input.worldMouse;
    e.didDrag = true, this.endWorldPoint = t, this.active = true, this.updateSelection();
  }
  refreshHover() {
    this.active && this.updateSelection();
  }
  updateSelection() {
    if (!this.sceneManager.input) return;
    let e = a3(this.startWorldPoint.x, this.startWorldPoint.y, this.endWorldPoint.x, this.endWorldPoint.y),
      t = [];
    this.findNodesInRectRecursive(e, this.sceneManager.activePage, this.sceneManager.input.modifiers.platformMod, t);
    let n = new Set(this.initialSelection);
    for (let e of t) this.initialSelection.has(e) ? n.delete(e) : n.add(e);
    this.sceneManager.selectionManager.setSelection(n);
  }
  onPointerUp() {
    if (!this.sceneManager.input) return;
    let e = this.sceneManager,
      t = this.sceneManager.input.worldMouse;
    this.endWorldPoint = t, e.stateManager.transitionTo(new FS(e)), this.active = false;
  }
  onKeyUp() {}
  onToolChange() {}
  findNodesInRectRecursive(e, t, n, r) {
    for (let i of t.children) if (i.properties.resolved.enabled && i.intersectBounds(e)) {
      let t = i.type === `frame` || i.type === `group`;
      t && e.includes(i.getWorldBounds()) ? r.push(i) : n ? t ? this.findNodesInRectRecursive(e, i, n, r) : r.push(i) : i.type === `frame` && i.children.length > 0 && !i.hasParent() ? this.findNodesInRectRecursive(e, i, n, r) : r.push(i);
    }
  }
  render(e, t) {
    this.active && srt(t, this.sceneManager.camera.zoom, this.startWorldPoint, this.endWorldPoint);
  }
};
var h7 = function (e) {
  return e[e.Backspace = 8] = `Backspace`, e[e.Tab = 9] = `Tab`, e[e.Enter = 13] = `Enter`, e[e.Shift = 16] = `Shift`, e[e.Alt = 18] = `Alt`, e[e.Escape = 27] = `Escape`, e[e.Space = 32] = `Space`, e[e.PageUp = 33] = `PageUp`, e[e.PageDown = 34] = `PageDown`, e[e.End = 35] = `End`, e[e.Home = 36] = `Home`, e[e.ArrowLeft = 37] = `ArrowLeft`, e[e.ArrowUp = 38] = `ArrowUp`, e[e.ArrowRight = 39] = `ArrowRight`, e[e.ArrowDown = 40] = `ArrowDown`, e[e.Delete = 46] = `Delete`, e[e.Digit0 = 48] = `Digit0`, e[e.Digit1 = 49] = `Digit1`, e[e.Digit2 = 50] = `Digit2`, e[e.Digit3 = 51] = `Digit3`, e[e.Digit4 = 52] = `Digit4`, e[e.Digit5 = 53] = `Digit5`, e[e.Digit6 = 54] = `Digit6`, e[e.Digit7 = 55] = `Digit7`, e[e.Digit8 = 56] = `Digit8`, e[e.Digit9 = 57] = `Digit9`, e[e.A = 65] = `A`, e[e.B = 66] = `B`, e[e.C = 67] = `C`, e[e.D = 68] = `D`, e[e.E = 69] = `E`, e[e.F = 70] = `F`, e[e.G = 71] = `G`, e[e.H = 72] = `H`, e[e.I = 73] = `I`, e[e.J = 74] = `J`, e[e.K = 75] = `K`, e[e.L = 76] = `L`, e[e.M = 77] = `M`, e[e.N = 78] = `N`, e[e.O = 79] = `O`, e[e.P = 80] = `P`, e[e.Q = 81] = `Q`, e[e.R = 82] = `R`, e[e.S = 83] = `S`, e[e.T = 84] = `T`, e[e.U = 85] = `U`, e[e.V = 86] = `V`, e[e.W = 87] = `W`, e[e.X = 88] = `X`, e[e.Y = 89] = `Y`, e[e.Z = 90] = `Z`, e[e.Numpad0 = 96] = `Numpad0`, e[e.NumpadAdd = 107] = `NumpadAdd`, e[e.NumpadSubtract = 109] = `NumpadSubtract`, e[e.Semicolon = 186] = `Semicolon`, e[e.Equal = 187] = `Equal`, e[e.Comma = 188] = `Comma`, e[e.Minus = 189] = `Minus`, e[e.Period = 190] = `Period`, e[e.Slash = 191] = `Slash`, e[e.Backquote = 192] = `Backquote`, e[e.BracketLeft = 219] = `BracketLeft`, e[e.Backslash = 220] = `Backslash`, e[e.BracketRight = 221] = `BracketRight`, e[e.Quote = 222] = `Quote`, e[e.Process = 229] = `Process`, e;
}({});
var crt = {
  8: `Backspace`,
  9: `Tab`,
  13: `Enter`,
  16: `Shift`,
  18: `Alt`,
  27: `Esc`,
  32: `Space`,
  33: `Page Up`,
  34: `Page Down`,
  35: `End`,
  36: `Home`,
  37: `←`,
  38: `↑`,
  39: `→`,
  40: `↓`,
  46: `Delete`,
  48: `0`,
  49: `1`,
  50: `2`,
  51: `3`,
  52: `4`,
  53: `5`,
  54: `6`,
  55: `7`,
  56: `8`,
  57: `9`,
  65: `A`,
  66: `B`,
  67: `C`,
  68: `D`,
  69: `E`,
  70: `F`,
  71: `G`,
  72: `H`,
  73: `I`,
  74: `J`,
  75: `K`,
  76: `L`,
  77: `M`,
  78: `N`,
  79: `O`,
  80: `P`,
  81: `Q`,
  82: `R`,
  83: `S`,
  84: `T`,
  85: `U`,
  86: `V`,
  87: `W`,
  88: `X`,
  89: `Y`,
  90: `Z`,
  96: `0`,
  107: `+`,
  109: `-`,
  186: `;`,
  187: `+`,
  188: `,`,
  189: `-`,
  190: `.`,
  191: `/`,
  192: "`",
  219: `[`,
  220: `\\`,
  221: `]`,
  222: `'`,
  229: `Process`
};
function lrt(e, t, n, r) {
  let i = new q.Paint();
  i.setColor(Gb.LIGHT_BLUE), i.setAntiAlias(true), i.setStyle(q.PaintStyle.Stroke);
  let a = 3 / r,
    o = 2 / r,
    s = t.getWorldBounds();
  i.setStrokeWidth(a), e.drawRect4f(s.x - a / 2, s.y - a / 2, s.x + s.width + a / 2, s.y + s.height + a / 2, i);
  let c = t.children;
  if (n != null && n >= 0 && n <= c.length && c.length) {
    let a = t.layout.direction === R6.Horizontal,
      l = e => a ? e.left : e.top,
      u = e => a ? e.right : e.bottom,
      d,
      f;
    n === 0 ? (d = l(s), f = l(c[0].getWorldBounds())) : n >= c.length ? (d = u(c[c.length - 1].getWorldBounds()), f = u(s)) : (d = u(c[n - 1].getWorldBounds()), f = l(c[n].getWorldBounds()));
    let p = (d + f) / 2;
    i.setStrokeWidth(o);
    let m = q.PathEffect.MakeDash([8 / r, 8 / r]);
    i.setPathEffect(m), m.delete(), a ? e.drawLine(p, s.top, p, s.bottom, i) : e.drawLine(s.left, p, s.right, p, i);
  }
  i.delete();
}

var urt = 700;
var drt = 6;
var frt = class {
  constructor(e, t) {
    this.hidesSelectionOutline = true, this.nodes = [], this.nodeSet = new Set(), this.draggingBounds = void 0, this.mouseBoundsOffset = [0, 0], this.originalUndoSnapshot = void 0, this.duplicating = false, this.duplicateReleaseTimer = void 0, this.lastAllowAnySize = false, this.lastSnap = true, this.lastLockAxis = false, this.lockedAxis = void 0, this.pointer = {
      x: 0,
      y: 0
    }, this.worldPositionScratch = new C6(0, 0), this.originScratch = new C6(0, 0), this.deltaScratch = new C6(0, 0), this.positionUpdateScratch = {
      x: 0,
      y: 0
    }, this.freeAxes = [true, true], this.startingContainer = void 0, this.deferredDropNode = void 0, this.deferredDropChildIndex = void 0, this.manager = e, this.dragOriginWorld = t;
  }
  onEnter() {
    if (!this.manager.input) return;
    this.deferredDropNode = void 0, this.deferredDropChildIndex = void 0, this.draggingBounds = void 0, this.manager.didDrag = false, this.nodes.length = 0, this.nodeSet.clear(), this.duplicating = false, this.lockedAxis = void 0, this.mouseBoundsOffset[0] = 0, this.mouseBoundsOffset[1] = 0, this.manager.snapManager.reset();
    let e = this.manager.scenegraph.beginUpdate();
    if (!e) return;
    this.originalUndoSnapshot = e;
    let t = this.dragOriginWorld,
      n = this.manager.selectionManager.selectedNodes;
    for (let e of n) (!e.parent?.prototype?.node || e.parent.prototype.childrenOverridden || e.parent instanceof Xx && e.parent.isSlotInstance) && this.nodeSet.add(e);
    let r = g5.calculateCombinedBoundsNew(this.nodeSet);
    if (r) {
      this.draggingBounds = r;
      for (let e of this.nodeSet) {
        this.manager.removeAnimation(e);
        let t = e.getWorldPosition(),
          n = e.parent ?? void 0;
        this.nodes.push({
          node: e,
          original: e,
          offsetFromBoundingBox: [t.x - r.x, t.y - r.y],
          originalParent: n,
          originalIndex: n ? n.childIndex(e) : 0,
          originalLocalX: e.properties.resolved.x,
          originalLocalY: e.properties.resolved.y
        });
      }
      this.mouseBoundsOffset[0] = r.x - t.x, this.mouseBoundsOffset[1] = r.y - t.y;
    }
    {
      let e = new Map();
      for (let t of this.nodes) {
        let n = e.get(t.originalParent);
        n || (n = [], e.set(t.originalParent, n)), n.push(t);
      }
      for (let t of e.values()) t.sort((e, t) => e.originalIndex - t.originalIndex);
      this.nodes = Array.from(e.values()).flat();
    }
    for (let e = this.nodes.length - 1; e >= 0; e--) {
      let t = this.nodes[e];
      this.originalUndoSnapshot.snapshotProperties(t.node, [`x`, `y`]), t.node.properties.resolved.layoutPosition === U6.Absolute && !t.node.parent?.hasLayout() && this.originalUndoSnapshot.update(t.node, {
        layoutPosition: U6.Auto
      });
    }
    this.startingContainer = void 0, this.startingContainer = this.manager.selectionManager.findFrameForPosition(t.x, t.y, void 0, n) ?? void 0, this.manager.resizeHandles.enabled = false;
  }
  onExit() {
    if (this.duplicateReleaseTimer != null && (clearTimeout(this.duplicateReleaseTimer), this.duplicateReleaseTimer = void 0), this.manager.input) {
      if (this.forgetRemovedNodes(), this.manager.didDrag) {
        let e = this.deferredDropNode;
        if (e) {
          let t = this.manager.scenegraph.beginUpdate();
          if (!t) return;
          let n = this.nodes.slice(),
            r = this.deferredDropChildIndex;
          if (r != null) {
            let t = e.hasLayout() && e.layout.direction === R6.Horizontal;
            n.sort((e, n) => {
              let r = e.node.getWorldBounds(),
                i = n.node.getWorldBounds();
              return t ? r.x - i.x : r.y - i.y;
            });
            for (let t of n) {
              let n = e.childIndex(t.node);
              n !== -1 && n < r && r--;
            }
          }
          let i = new Set([e]);
          for (let a of n) {
            let n = a.node,
              o = n.parent,
              s = n.getWorldPosition();
            if (!this.place(n, e, r)) continue;
            r != null && r++, o && o !== e && o.hasLayout() && i.add(o);
            let c = n.worldToParent(s.x, s.y);
            t.update(n, {
              x: c.x,
              y: c.y
            });
          }
          this.manager.animateLayoutChange(i, void 0), this.manager.scenegraph.commitBlock(t, {
            undo: false
          });
        }
        this.duplicating && this.syncVariantCopies(), this.duplicating = false;
      }
      this.originalUndoSnapshot &&= (this.manager.scenegraph.commitBlock(this.originalUndoSnapshot, {
        undo: true
      }), void 0), this.manager.didDrag = false;
      for (let e of this.nodes) e.node.renderOnTop = false, this.manager.animateVisualOffset(e.node, e.node.visualOffset[0], e.node.visualOffset[1], e.node.visualOpacity);
      this.nodes.length = 0, this.nodeSet.clear(), this.startingContainer = void 0, this.deferredDropNode = void 0, this.deferredDropChildIndex = void 0, this.manager.snapManager.reset(), this.manager.resizeHandles.enabled = true;
    }
  }
  onPointerMove(e) {
    this.manager.input && this.draggingBounds && (this.manager.didDrag = true, this.requestDuplicate(e.altKey), this.performMove(e.metaKey || e.ctrlKey, !e.ctrlKey, e.shiftKey));
  }
  forgetRemovedNodes() {
    this.startingContainer?.destroyed && (this.startingContainer = void 0);
    let e = 0;
    for (let t of this.nodes) t.original.destroyed && (t.original = t.node), t.originalParent?.destroyed && (t.originalParent = void 0), t.node.destroyed ? this.nodeSet.delete(t.node) : (this.nodes[e] = t, e++);
    this.nodes.length = e;
  }
  place(e, t, n) {
    let r = this.originalUndoSnapshot;
    if (r == null || e.destroyed || t.destroyed || t === e || t.isDescendandOf(e)) return false;
    n != null && (n = d3(0, n, t.children.length));
    let i = e.parent,
      a = e.getWorldMatrix().clone();
    return r.changeParent(e, t, n), e.parent !== i && e.parent === t && e.setWorldTransform(r, a), true;
  }
  performMove(e, t, n) {
    if (!this.manager.input || !this.draggingBounds) return;
    this.lastAllowAnySize = e, this.lastSnap = t, this.lastLockAxis = n, this.forgetRemovedNodes(), this.deferredDropNode = void 0, this.deferredDropChildIndex = void 0, this.manager.snapManager.reset(), this.updatePointer(n);
    let r = this.pointer,
      i = this.startingContainer;
    if (this.manager.scenegraph.updateLayout(), i?.hasLayout() && this.nodes.some(e => e.node.isInLayout()) && i.containsPointInBoundingBox(r.x, r.y)) this.reorderNodes(i);else if (i == null || !i.containsPointInBoundingBox(r.x, r.y)) {
      let n = this.findDropFrame(r.x, r.y, this.draggingBounds.width, this.draggingBounds.height, e) ?? this.manager.activePage;
      (n.hasLayout() || n instanceof Xx && n.isSlotInstance) && this.nodes.every(e => e.node.layout.affectsLayout()) ? (this.deferredDropNode = n, this.deferredDropChildIndex = n.findInsertionIndexInLayout(r.x, r.y, this.nodeSet), this.translateNodes(this.manager.activePage, false)) : this.translateNodes(n, t);
    } else this.translateNodes(void 0, t);
    this.duplicating && this.syncVariantCopies(), this.manager.requestFrame();
  }
  updatePointer(e) {
    if (!this.manager.input) return;
    let t = this.manager.input.worldMouse,
      n = this.dragOriginWorld;
    if (e) {
      let e = drt / this.manager.camera.zoom,
        r = Math.abs(t.x - n.x),
        i = Math.abs(t.y - n.y);
      switch (this.lockedAxis) {
        case void 0:
          break;
        case R6.Horizontal:
          r += e;
          break;
        case R6.Vertical:
          i += e;
          break;
        default:
          {
            let e = this.lockedAxis;
            throw Error(`Unknown axis: ${e}`);
          }
      }
      this.lockedAxis = i > r ? R6.Vertical : R6.Horizontal;
    } else this.lockedAxis = void 0;
    switch (this.lockedAxis) {
      case void 0:
        this.pointer.x = t.x, this.pointer.y = t.y, this.freeAxes[0] = true, this.freeAxes[1] = true;
        break;
      case R6.Horizontal:
        this.pointer.x = t.x, this.pointer.y = n.y, this.freeAxes[0] = true, this.freeAxes[1] = false;
        break;
      case R6.Vertical:
        this.pointer.x = n.x, this.pointer.y = t.y, this.freeAxes[0] = false, this.freeAxes[1] = true;
        break;
      default:
        {
          let e = this.lockedAxis;
          throw Error(`Unknown axis: ${e}`);
        }
    }
  }
  reorderNodes(e) {
    let t = this.pointer,
      n = e.findInsertionIndexInLayout(t.x, t.y, this.nodeSet),
      r = new Map(),
      i = new Set(),
      a = new Set(this.nodeSet),
      o = this.manager.scenegraph.beginUpdate();
    if (!o) return;
    for (let t = this.nodes.length - 1; t >= 0; t--) {
      let o = this.nodes[t],
        s = o.node;
      s.renderOnTop = true;
      let c = o.originalParent ?? this.manager.activePage;
      if (s.parent !== c) continue;
      let l = n;
      if (l != null) {
        let e = r.get(c) ?? 0;
        l -= e, c.childIndex(s) < l && (r.set(c, e + 1), l--), l = Math.min(l, c.children.length - 1);
      }
      c.childIndex(s) !== l && this.place(s, c, l) && i.add(c), c !== e && a.delete(s);
    }
    this.manager.animateLayoutChange(i, a);
    let s = t.x + this.mouseBoundsOffset[0],
      c = t.y + this.mouseBoundsOffset[1];
    for (let t of this.nodes) {
      let n = t.node;
      if (n.parent === e) {
        let e = s + t.offsetFromBoundingBox[0],
          r = c + t.offsetFromBoundingBox[1],
          i = n.getWorldPosition(this.worldPositionScratch),
          a = e - i.x,
          o = r - i.y,
          l = n.worldToParent(0, 0, this.originScratch),
          u = n.worldToParent(a, o, this.deltaScratch);
        n.setVisualOffset(n.visualOffset[0] + u.x - l.x, n.visualOffset[1] + u.y - l.y);
      }
    }
    this.manager.scenegraph.commitBlock(o, {
      undo: false
    });
  }
  translateNodes(e, t) {
    if (!this.draggingBounds || !this.manager.input) return;
    let n = this.manager.scenegraph.beginUpdate();
    if (!n) return;
    let r = this.pointer,
      i = r.x + this.mouseBoundsOffset[0],
      a = r.y + this.mouseBoundsOffset[1];
    if (this.manager.config.data.roundToPixels && (this.freeAxes[0] && (i = Math.round(i)), this.freeAxes[1] && (a = Math.round(a))), this.draggingBounds.x = i, this.draggingBounds.y = a, t) {
      let e = this.manager.snapManager.snapBounds(this.draggingBounds, this.nodeSet, true, this.freeAxes);
      i += e[0], a += e[1];
    }
    let o = new Set();
    for (let t of this.nodes) {
      let r = t.node,
        s = e ?? t.originalParent ?? this.manager.activePage,
        c = i + t.offsetFromBoundingBox[0],
        l = a + t.offsetFromBoundingBox[1];
      if (t.originalParent?.type === `group` && t.originalParent?.parent === s && (s = t.originalParent), r.parent !== s) {
        let e = r.parent,
          n;
        if (s === t.originalParent && (n = t.originalIndex), !this.place(r, s, n)) continue;
        e && o.add(e), o.add(s);
      }
      let u = r.worldToParent(c, l, this.worldPositionScratch);
      this.positionUpdateScratch.x = u.x, this.positionUpdateScratch.y = u.y, n.update(r, this.positionUpdateScratch);
    }
    this.manager.animateLayoutChange(o, this.nodeSet), this.manager.scenegraph.commitBlock(n, {
      undo: false
    });
  }
  onPointerUp() {
    this.manager.stateManager.transitionTo(new FS(this.manager));
  }
  render(e, t) {
    let n = this.deferredDropNode;
    n && lrt(t, n, this.deferredDropChildIndex, this.manager.camera.zoom);
  }
  onPointerDown() {}
  onKeyDown(e) {
    return this.draggingBounds && this.handleModifierChange(e), a7.NotConsumed;
  }
  onKeyUp(e) {
    this.draggingBounds && this.handleModifierChange(e);
  }
  handleModifierChange(e) {
    switch (e.keyCode) {
      case h7.Alt:
        this.requestDuplicate(e.altKey);
        break;
      case h7.Shift:
        break;
      default:
        return;
    }
    this.performMove(e.metaKey || e.ctrlKey, !e.ctrlKey, e.shiftKey);
  }
  onWindowBlur() {
    this.duplicateReleaseTimer != null && (clearTimeout(this.duplicateReleaseTimer), this.duplicateReleaseTimer = void 0), this.clearDuplicates();
  }
  onToolChange() {}
  copyOriginalBounds(e) {
    e.reset();
    for (let t of this.nodes) t.original.destroyed || e.unionBounds(t.original.getWorldBounds());
  }
  requestDuplicate(e) {
    e ? (this.duplicateReleaseTimer != null && (clearTimeout(this.duplicateReleaseTimer), this.duplicateReleaseTimer = void 0), this.createDuplicates()) : this.duplicating && this.duplicateReleaseTimer == null && (this.duplicateReleaseTimer = setTimeout(() => {
      this.duplicateReleaseTimer = void 0, this.clearDuplicates(), this.performMove(this.lastAllowAnySize, this.lastSnap, this.lastLockAxis);
    }, urt));
  }
  createDuplicates() {
    if (this.duplicating) return;
    let e = this.manager.scenegraph.beginUpdate();
    if (!e) return;
    this.forgetRemovedNodes();
    let t = this.manager.activePage,
      n = new Set(),
      r = new Set(),
      i = [];
    for (let e of this.nodes) i.push(e.original.parent ?? t);
    for (let i of this.nodes) {
      let a = i.original;
      this.place(a, i.originalParent ?? t, i.originalIndex), e.update(a, {
        x: i.originalLocalX,
        y: i.originalLocalY
      }), a.setVisualOffset(0, 0), a.renderOnTop = false, r.add(a), this.manager.collectAnimatedParents(a, n);
    }
    for (let e = 0; e < this.nodes.length; e++) {
      let t = this.nodes[e];
      t.node = this.manager.scenegraph.components.copyNode(t.original, i[e]);
    }
    for (let e = 0; e < this.nodes.length; e++) {
      let t = this.nodes[e],
        a = t.node,
        o = i[e],
        s;
      t.original.parent === o && (s = o.childIndex(t.original) + 1), this.originalUndoSnapshot?.addNode(a, o, s), this.manager.trackCreatedNodes([a], `duplicate`), r.add(a), this.manager.collectAnimatedParents(a, n);
    }
    this.nodeSet.clear();
    for (let e of this.nodes) this.nodeSet.add(e.node);
    this.manager.selectionManager.setSelection(this.nodeSet), this.manager.animateLayoutChange(n, r), this.manager.scenegraph.commitBlock(e, {
      undo: false
    }), this.duplicating = true, this.manager.didDrag = true;
  }
  syncVariantCopies() {
    let e;
    for (let t of this.nodes) {
      let n = j2(t.original),
        r = t.node,
        i = r.parent;
      if (!n || !i || r === t.original) continue;
      let a = A2(i) === n;
      if (a ? r.reusable : N2(r)) continue;
      let o = a ? this.manager.scenegraph.components.copyNode(t.original, i) : this.manager.scenegraph.components.instantiate(t.original);
      if (o) {
        if (e ??= this.manager.scenegraph.beginUpdate(), !e) return;
        this.originalUndoSnapshot?.addNode(o, i, i.childIndex(r)), o.setWorldTransform(e, r.getWorldMatrix()), o.setVisualOffset(r.visualOffset[0], r.visualOffset[1]), o.renderOnTop = r.renderOnTop, this.nodeSet.delete(r), this.nodeSet.add(o), t.node = o, e.deleteNode(r);
      }
    }
    e && (this.manager.scenegraph.commitBlock(e, {
      undo: false
    }), this.manager.selectionManager.setSelection(this.nodeSet));
  }
  clearDuplicates() {
    if (this.forgetRemovedNodes(), !this.duplicating) return;
    let e = this.manager.scenegraph.beginUpdate();
    if (e) {
      let t = new Set(),
        n = new Set();
      for (let r of this.nodes) r.node !== r.original && (this.manager.collectAnimatedParents(r.node, t), e.deleteNode(r.node), r.node = r.original), n.add(r.original);
      this.manager.animateLayoutChange(t, n), this.manager.scenegraph.commitBlock(e, {
        undo: false
      });
    }
    this.nodeSet.clear();
    for (let e of this.nodes) this.nodeSet.add(e.node);
    this.manager.selectionManager.setSelection(this.nodeSet), this.duplicating = false;
  }
  findDropFrame(e, t, n, r, i) {
    let a = this.manager.selectionManager.findFrameForPosition(e, t, void 0, this.nodeSet);
    for (; a && !a.canAcceptChildren(this.nodeSet);) a = a.parent;
    if (a) {
      if (i || a.parent?.isPage) return a;
      for (; a && !a.isPage;) {
        if (a.type === `frame`) {
          let e = a.localBounds();
          if (e.width >= n && e.height >= r && a.canAcceptChildren(this.nodeSet)) return a;
        }
        a = a.parent;
      }
    }
  }
};
var g7 = Symbol(`singleComment`);
var prt = Symbol(`multiComment`);
var mrt = () => ``;
var hrt = (e, t, n) => e.slice(t, n).replace(/[^ \t\r\n]/g, ` `);
var grt = (e, t) => {
  let n = t - 1,
    r = 0;
  for (; e[n] === `\\`;) --n, r += 1;
  return !!(r % 2);
};
function _rt(e, {
  whitespace: t = true,
  trailingCommas: n = false
} = {}) {
  if (typeof e != `string`) throw TypeError(`Expected argument \`jsonString\` to be a \`string\`, got \`${typeof e}\``);
  let r = t ? hrt : mrt,
    i = false,
    a = false,
    o = 0,
    s = ``,
    c = ``,
    l = -1;
  for (let t = 0; t < e.length; t++) {
    let u = e[t],
      d = e[t + 1];
    if (a || u !== `"` || grt(e, t) || (i = !i), !i) {
      if (!a && u + d === `//`) s += e.slice(o, t), o = t, a = g7, t++;else if (a === g7 && u + d === `\r
`) {
        t++, a = false, s += r(e, o, t), o = t;
        continue;
      } else if (a === g7 && u === `
`) a = false, s += r(e, o, t), o = t;else if (!a && u + d === `/*`) {
        s += e.slice(o, t), o = t, a = prt, t++;
        continue;
      } else if (a === prt && u + d === `*/`) {
        t++, a = false, s += r(e, o, t + 1), o = t + 1;
        continue;
      } else n && !a && (l === -1 ? u === `,` && (c += s + e.slice(o, t), s = ``, o = t, l = t) : u === `}` || u === `]` ? (s += e.slice(o, t), c += r(s, 0, 1) + s.slice(1), s = ``, o = t, l = -1) : u !== ` ` && u !== `	` && u !== `\r` && u !== `
` && (s += e.slice(o, t), o = t, l = -1));
    }
  }
  let u = a === g7 ? r(e, o) : e.slice(o);
  return c + s + u;
}

function vrt(e) {
  let t = Object.values(e).filter(e => typeof e == `number`);
  return Object.entries(e).filter(([e, n]) => t.indexOf(+e) === -1).map(([e, t]) => t);
}

function yrt(e, t = `|`) {
  return e.map(e => Frt(e)).join(t);
}

function brt(e, t) {
  return typeof t == `bigint` ? t.toString() : t;
}

var xrt = class {
  constructor(e) {
    this._getter = e, this._value = void 0;
  }
  get value() {
    let e = this._getter;
    return e !== void 0 && (this._value = e(), this._getter = void 0), this._value;
  }
};
function _7(e) {
  return new xrt(e);
}

function Srt(e) {
  return e == null;
}

function Crt(e) {
  let t = +!!e.startsWith(`^`),
    n = e.endsWith(`$`) ? e.length - 1 : e.length;
  return e.slice(t, n);
}

function wrt(e, t) {
  let n = e / t,
    r = Math.round(n),
    i = 4 * 2 ** -52 * Math.max(Math.abs(n), 1);
  return Math.abs(n - r) < i ? 0 : n - r;
}

function v7(e, t, n) {
  Object.defineProperty(e, t, {
    value: n,
    writable: true,
    enumerable: true,
    configurable: true
  });
}

function Trt(e) {
  let t = Object.getOwnPropertyDescriptor(e, `shape`);
  return t?.get ? t.get.raw : t?.value;
}

function y7(e) {
  return Trt(e._zod.def) ?? e._zod.def.shape;
}

function Ert(e, t, n) {
  Object.defineProperty(e, t, {
    get() {
      let e = n();
      return v7(this, t, e), e;
    },
    enumerable: true,
    configurable: true
  });
}

function Drt(e, t, n) {
  t in e ? v7(e, t, n) : e[t] = n;
}

function b7(e, t, n, r) {
  let i = y7(t);
  for (let a of n) {
    let n = Object.getOwnPropertyDescriptor(i, a);
    n.enumerable && (n.get ? Ert(e, a, () => {
      let e = t._zod.def.shape[a];
      return r ? r(e, a) : e;
    }) : Drt(e, a, r ? r(n.value, a) : n.value));
  }
}

function Ort(e, t) {
  for (let n of Reflect.ownKeys(t)) {
    let r = Object.getOwnPropertyDescriptor(t, n);
    r.enumerable && (r.get ? Ert(e, n, () => t[n]) : Drt(e, n, r.value));
  }
}

function x7(...e) {
  let t = {};
  for (let n of e) {
    let e = Object.getOwnPropertyDescriptors(n);
    Object.assign(t, e);
  }
  return Object.defineProperties({}, t);
}

function krt(e) {
  return JSON.stringify(e);
}

function Art(e) {
  return e.toLowerCase().trim().replace(/[^\w\s-]/g, ``).replace(/[\s_-]+/g, `-`).replace(/^-+|-+$/g, ``);
}

var jrt = `captureStackTrace` in Error ? Error.captureStackTrace : (...e) => {};
function S7(e) {
  return typeof e == `object` && !!e && !Array.isArray(e);
}

var Mrt = _7(() => {
  if (R7.jitless || typeof navigator < `u` && navigator?.userAgent?.includes(`Cloudflare`)) return false;
  try {
    return Function(``), true;
  } catch {
    return false;
  }
});
function C7(e) {
  if (S7(e) === false) return false;
  let t = e.constructor;
  if (t === void 0 || typeof t != `function`) return true;
  let n = t.prototype;
  return S7(n) !== false && Object.prototype.hasOwnProperty.call(n, `isPrototypeOf`) !== false;
}

function Nrt(e) {
  return C7(e) ? {
    ...e
  } : Array.isArray(e) ? [...e] : e instanceof Map ? new Map(e) : e instanceof Set ? new Set(e) : e;
}

var Prt = new Set([`string`, `number`, `symbol`]);
function w7(e) {
  return e.replace(/[.*+?^${}()|[\]\\]/g, `\\$&`);
}

function T7(e, t, n) {
  let r = new e._zod.constr(t ?? e._zod.def);
  return (!t || n?.parent) && (r._zod.parent = e), r;
}

function E7(e) {
  let t = e;
  if (!t) return {};
  if (typeof t == `string`) return {
    error: () => t
  };
  if (t?.message !== void 0) {
    if (t?.error !== void 0) throw Error("Cannot specify both `message` and `error` params");
    t.error = t.message;
  }
  return delete t.message, typeof t.error == `string` ? {
    ...t,
    error: () => t.error
  } : t;
}

function Frt(e) {
  return typeof e == `bigint` ? e.toString() + `n` : typeof e == `string` ? `"${e}"` : `${e}`;
}

function Irt(e) {
  return Object.keys(e).filter(t => e[t]._zod.optin !== void 0 && e[t]._zod.optout === `optional`);
}

var Lrt = {
  safeint: [-(2 ** 53 - 1), 2 ** 53 - 1],
  int32: [-0x80000000, 0x7fffffff],
  uint32: [0, 0xffffffff],
  float32: [-34028234663852886e22, 34028234663852886e22],
  float64: [-Number.MAX_VALUE, Number.MAX_VALUE]
};
var Rrt = {
  int64: [BigInt(`-9223372036854775808`), BigInt(`9223372036854775807`)],
  uint64: [BigInt(0), BigInt(`18446744073709551615`)]
};
function zrt(e, t) {
  let n = e._zod.def,
    r = n.checks;
  if (r && r.length > 0) throw Error(`.pick() cannot be used on object schemas containing refinements`);
  let i = {};
  return b7(i, e, D7(e, t)), T7(e, x7(n, {
    shape: i,
    checks: []
  }));
}

function D7(e, t) {
  let n = y7(e),
    r = [];
  for (let e of Reflect.ownKeys(t)) {
    if (!Object.getOwnPropertyDescriptor(n, e)?.enumerable) throw Error(`Unrecognized key: "${String(e)}"`);
    t[e] && r.push(e);
  }
  return r;
}

function Brt(e, t) {
  let n = e._zod.def,
    r = n.checks;
  if (r && r.length > 0) throw Error(`.omit() cannot be used on object schemas containing refinements`);
  let i = new Set(D7(e, t)),
    a = {};
  return b7(a, e, Reflect.ownKeys(y7(e)).filter(e => !i.has(e))), T7(e, x7(n, {
    shape: a,
    checks: []
  }));
}

function Vrt(e, t) {
  if (!C7(t)) throw Error(`Invalid input to extend: expected a plain object`);
  let n = e._zod.def.checks;
  if (n && n.length > 0) {
    let n = y7(e);
    for (let e of Reflect.ownKeys(t)) if (Object.getOwnPropertyDescriptor(n, e) !== void 0) throw Error("Cannot overwrite keys on object schemas containing refinements. Use `.safeExtend()` instead.");
  }
  return T7(e, x7(e._zod.def, {
    shape: Hrt(e, t)
  }));
}

function Hrt(e, t) {
  let n = {};
  return b7(n, e, Reflect.ownKeys(y7(e))), Ort(n, t), n;
}

function Urt(e, t) {
  if (!C7(t)) throw Error(`Invalid input to safeExtend: expected a plain object`);
  return T7(e, x7(e._zod.def, {
    shape: Hrt(e, t)
  }));
}

function Wrt(e, t) {
  if (!t?._zod?.def) throw Error("Invalid input to merge: expected an object schema. To merge a plain shape, use `.extend()`.");
  if (e._zod.def.checks?.length) throw Error(`.merge() cannot be used on object schemas containing refinements. Use .safeExtend() instead.`);
  let n = {};
  return b7(n, e, Reflect.ownKeys(y7(e))), b7(n, t, Reflect.ownKeys(y7(t))), T7(e, x7(e._zod.def, {
    shape: n,
    get catchall() {
      return t._zod.def.catchall;
    },
    checks: t._zod.def.checks ?? []
  }));
}

function Grt(e, t, n, r = `partial`) {
  let i = t._zod.def.checks;
  if (i && i.length > 0) throw Error(`.${r}() cannot be used on object schemas containing refinements`);
  let a = n ? new Set(D7(t, n)) : void 0,
    o = {};
  return b7(o, t, Reflect.ownKeys(y7(t)), e && ((t, n) => a && !a.has(n) ? t : new e({
    type: `optional`,
    innerType: t
  }))), T7(t, x7(t._zod.def, {
    shape: o,
    checks: []
  }));
}

function Krt(e, t, n) {
  let r = n ? new Set(D7(t, n)) : void 0,
    i = {};
  return b7(i, t, Reflect.ownKeys(y7(t)), (t, n) => r && !r.has(n) ? t : new e({
    type: `nonoptional`,
    innerType: t
  })), T7(t, x7(t._zod.def, {
    shape: i
  }));
}

function O7(e, t = 0) {
  if (e.aborted === true) return true;
  for (let n = t; n < e.issues.length; n++) if (e.issues[n]?.continue !== true) return true;
  return false;
}

function qrt(e, t = 0) {
  if (e.aborted === true) return true;
  for (let n = t; n < e.issues.length; n++) if (e.issues[n]?.continue === false) return true;
  return false;
}

function k7(e, t) {
  return t.map(t => {
    var n;
    return (n = t).path ?? (n.path = []), t.path.unshift(e), t;
  });
}

function A7(e) {
  return typeof e == `string` ? e : e?.message;
}

function Jrt(e) {
  let t = [];
  for (let n of e ?? []) {
    let e = n._zod.def;
    if (!/_(length|size)$|_equals$/.test(e.check)) break;
    let r = e.maximum ?? e.length ?? e.size;
    r >= 0 && t.push([r, n]);
  }
  return t;
}

function Yrt(e, t, n) {
  var r;
  for (let i = t; i < e.length; i++) (r = e[i]).schema ?? (r.schema = n);
}

function j7(e, t, n) {
  var r;
  let i = e.inst?._zod?.traits;
  i?.has(`$ZodType`) && (i.has(`$ZodCheck`) ? (r = e).schema ?? (r.schema = e.inst) : e.schema = e.inst);
  let a = e.schema === e.inst ? void 0 : e.schema?._zod.def?.error,
    o = e.message ? e.message : A7(e.inst?._zod.def?.error?.(e)) ?? A7(a?.(e)) ?? A7(t?.error?.(e)) ?? A7(n.customError?.(e)) ?? A7(n.localeError?.(e)) ?? `Invalid input`,
    s = {};
  for (let t of Object.keys(e)) t !== `inst` && t !== `schema` && t !== `continue` && t !== `input` && t !== `__proto__` && (s[t] = e[t]);
  return s.path ??= [], s.message = o, t?.reportInput && (s.input = e.input), s;
}

var Xrt = /[\uD800-\uDBFF]/;
function Zrt(e) {
  let t = e.length;
  if (!Xrt.test(e)) return t;
  let n = t;
  for (let r = 0; r < t - 1; r++) (e.charCodeAt(r) & 64512) == 55296 && (e.charCodeAt(r + 1) & 64512) == 56320 && (n--, r++);
  return n;
}

function Qrt(e) {
  return Array.isArray(e) ? `array` : typeof e == `string` ? `string` : `unknown`;
}

function $rt(e) {
  let t = typeof e;
  switch (t) {
    case `number`:
      return Number.isNaN(e) ? `nan` : `number`;
    case `object`:
      {
        if (e === null) return `null`;
        if (Array.isArray(e)) return `array`;
        let t = e;
        if (t && Object.getPrototypeOf(t) !== Object.prototype && `constructor` in t && t.constructor) return t.constructor.name;
      }
  }
  return t;
}

function M7(...e) {
  let [t, n, r] = e;
  return typeof t == `string` ? {
    message: t,
    code: `custom`,
    input: n,
    inst: r
  } : {
    ...t
  };
}

function eit(e, t) {
  for (let n in t) {
    let r = Object.getOwnPropertyDescriptor(t, n);
    r.get ? Object.defineProperty(e, n, {
      ...r,
      enumerable: false
    }) : rit(e, n, r.value);
  }
}

function N7(e, t, n, r = true) {
  return Object.defineProperty(e, t, {
    configurable: true,
    writable: true,
    enumerable: r,
    value: n
  }), n;
}

function tit(e, t, n) {
  return N7(e, t, n, false);
}

function nit(e, t) {
  for (let n in e) {
    let r = e[n];
    Object.defineProperty(t, n, {
      configurable: true,
      enumerable: true,
      get() {
        return N7(this, n, r(this));
      },
      set(e) {
        N7(this, n, e);
      }
    });
  }
  return t;
}

function rit(e, t, n) {
  Object.defineProperty(e, t, {
    configurable: true,
    get() {
      return this == null ? n : N7(this, t, n.bind(this));
    },
    set(e) {
      N7(this, t, e);
    }
  });
}

function iit(e, t) {
  let n = Object.getPrototypeOf(e);
  return t in n ? void 0 : n;
}

var ait;
var P7 = false;
var oit = {
  configurable: true,
  get() {
    P7 = true;
  }
};
function F7(e, t, n) {
  let r = Object.getPrototypeOf(e._zod);
  t in r && ait !== e._zod ? ait = void 0 : (ait = e._zod, Object.defineProperty(r, t, {
    configurable: true,
    get() {
      Object.defineProperty(this, t, oit);
      let e = P7;
      P7 = false;
      try {
        let r = n(this);
        return P7 ? delete this[t] : Object.defineProperty(this, t, {
          configurable: true,
          writable: true,
          value: r
        }), P7 ||= e, r;
      } catch (n) {
        throw delete this[t], P7 ||= e, n;
      }
    },
    set(e) {
      Object.defineProperty(this, t, {
        configurable: true,
        writable: true,
        value: e
      });
    }
  }));
}

function sit(e, t, n, r) {
  let i = iit(e, t);
  i && Object.defineProperty(i, t, {
    configurable: true,
    get() {
      let e = {
        configurable: true,
        writable: true,
        enumerable: r,
        value: void 0
      };
      return Object.defineProperty(this, t, e), e.value = n(this), Object.defineProperty(this, t, e), e.value;
    },
    set(e) {
      Object.defineProperty(this, t, {
        configurable: true,
        writable: true,
        enumerable: r,
        value: e
      });
    }
  });
}

var cit = `~constantCatch`;
function lit(e) {
  let t = () => e;
  return t[cit] = true, t;
}

var uit;
var dit = {
  value: void 0,
  enumerable: false
};
var fit = `captureStackTrace` in Error ? Error : null;
function pit(e) {
  let t = fit;
  if (t) {
    let n = t.stackTraceLimit;
    if (typeof n == `number`) {
      try {
        t.stackTraceLimit = 0;
      } catch {
        return fit = null, new e();
      }
      try {
        return new e();
      } finally {
        t.stackTraceLimit = n;
      }
    }
  }
  return new e();
}

function I7(e, t, n, r) {
  let i = {};
  function a(e) {
    this.def = e, this.constr = d, this.traits = new Set();
  }
  a.prototype = i;
  let o = n,
    s = o && new WeakSet();
  function c(n, r) {
    if (!n._zod) {
      dit.value = new a(r);
      try {
        Object.defineProperty(n, "_zod", dit);
      } finally {
        dit.value = void 0;
      }
    } else if (n._zod.traits.has(e)) return;
    if (n._zod.traits.add(e), t(n, r), s) {
      let e = Object.getPrototypeOf(n),
        t = n._zod.constr.prototype,
        r = e;
      for (; r && r !== t;) r = Object.getPrototypeOf(r);
      let i = r ?? e;
      s.has(i) || (s.add(i), eit(i, o));
    }
    let i = d.prototype;
    for (let e in i) Object.prototype.hasOwnProperty.call(i, e) && (e in n || (n[e] = i[e].bind(n)));
  }
  let l = r?.Parent ?? Object;
  class u extends l {}
  Object.defineProperty(u, "name", {
    value: e
  });
  function d(e) {
    let t = r?.Parent ? pit(u) : this;
    c(t, e);
    let n = t._zod.deferred;
    if (n) {
      for (let e of n) e();
      t._zod.deferred = void 0;
    }
    let i = globalThis.__zod_globalConfig?.postProcessor;
    return i && i(t), t;
  }
  return Object.defineProperty(d, "init", {
    value: c
  }), Object.defineProperty(d, Symbol.hasInstance, {
    value: t => r?.Parent && t instanceof r.Parent ? true : t?._zod?.traits?.has(e)
  }), Object.defineProperty(d, "name", {
    value: e
  }), d;
}

var L7 = class extends Error {
  constructor() {
    super(`Encountered Promise during synchronous parse. Use .parseAsync() instead.`);
  }
};
var mit = class extends Error {
  constructor(e) {
    super(`Encountered unidirectional transform during encode: ${e}`), this.name = `ZodEncodeError`;
  }
};
(uit = globalThis).__zod_globalConfig ?? (uit.__zod_globalConfig = {});
var R7 = globalThis.__zod_globalConfig;
function z7(e) {
  return e && Object.assign(R7, e), R7;
}

function hit() {
  let e = this._zod;
  return e.message ??= JSON.stringify(e.def, brt, 2), e.message;
}

function git(e) {
  this._zod.message = e;
}

var _it = {
  get: hit,
  set: git,
  enumerable: true,
  configurable: true
};
var vit = {
  value: void 0,
  enumerable: false
};
var yit = new WeakSet([Object.prototype, Error.prototype]);
var bit = I7(`$ZodError`, (e, t) => {
  e.name = `$ZodError`, vit.value = t, Object.defineProperty(e, "issues", vit), vit.value = void 0, Object.defineProperty(e, "message", _it);
  let n = Object.getPrototypeOf(e);
  yit.has(n) || (yit.add(n), Object.defineProperty(n, "toString", {
    configurable: true,
    enumerable: false,
    get() {
      let e = () => this.message;
      return Object.defineProperty(this, "toString", {
        value: e,
        configurable: true,
        writable: true
      }), e;
    },
    set(e) {
      Object.defineProperty(this, "toString", {
        value: e,
        configurable: true,
        writable: true
      });
    }
  }));
});
function xit(e, t, n) {
  return Object.prototype.hasOwnProperty.call(e, t) || (t === `__proto__` ? Object.defineProperty(e, t, {
    value: n(),
    writable: true,
    enumerable: true,
    configurable: true
  }) : e[t] = n()), e[t];
}

function Sit(e, t = e => e.message) {
  let n = {},
    r = [];
  for (let i of e.issues) i.path.length > 0 ? xit(n, i.path[0], () => []).push(t(i)) : r.push(t(i));
  return {
    formErrors: r,
    fieldErrors: n
  };
}

function Cit(e, t = e => e.message) {
  let n = {
      _errors: []
    },
    r = (e, i = []) => {
      for (let a of e.issues) if (a.code === `invalid_union` && a.errors.length) a.errors.map(e => r({
        issues: e
      }, [...i, ...a.path]));else if (a.code === `invalid_key`) r({
        issues: a.issues
      }, [...i, ...a.path]);else if (a.code === `invalid_element`) r({
        issues: a.issues
      }, [...i, ...a.path]);else {
        let e = [...i, ...a.path];
        if (e.length === 0) n._errors.push(t(a));else {
          let r = n,
            i = 0;
          for (; i < e.length;) {
            let n = e[i],
              o = i === e.length - 1;
            if (n === `_errors`) {
              o && r._errors.push(t(a)), i++;
              continue;
            }
            Object.prototype.hasOwnProperty.call(r, n) || Object.defineProperty(r, n, {
              value: {
                _errors: []
              },
              enumerable: true,
              writable: true,
              configurable: true
            });
            let s = r[n];
            o && s._errors.push(t(a)), r = s, i++;
          }
        }
      }
    };
  return r(e), n;
}

function B7(e, t) {
  return {
    callee: t?.callee ?? e,
    Err: t?.Err
  };
}

var wit = e => {
  let t = (n, r, i, a) => {
    let o = i ? {
        ...i,
        async: false
      } : {
        async: false
      },
      s = n._zod.run({
        value: r,
        issues: []
      }, o);
    if (s instanceof Promise) throw new L7();
    if (s.issues.length) {
      let n = new (a?.Err ?? e)(s.issues.map(e => j7(e, o, z7())));
      throw jrt(n, a?.callee ?? t), n;
    }
    return s.value;
  };
  return t;
};
var Tit = e => {
  let t = async (n, r, i, a) => {
    let o = i ? {
        ...i,
        async: true
      } : {
        async: true
      },
      s = n._zod.run({
        value: r,
        issues: []
      }, o);
    if (s instanceof Promise && (s = await s), s.issues.length) {
      let n = new (a?.Err ?? e)(s.issues.map(e => j7(e, o, z7())));
      throw jrt(n, a?.callee ?? t), n;
    }
    return s.value;
  };
  return t;
};
var Eit = e => (t, n, r) => {
  let i = r ? {
      ...r,
      async: false
    } : {
      async: false
    },
    a = t._zod.run({
      value: n,
      issues: []
    }, i);
  if (a instanceof Promise) throw new L7();
  return a.issues.length ? Dit(e, a.issues, i) : {
    success: true,
    data: a.value
  };
};
function Dit(e, t, n) {
  let r;
  return {
    success: false,
    get error() {
      return r || (r = new e(t.map(e => j7(e, n, z7()))), t = void 0, n = void 0), r;
    },
    set error(e) {
      r = e, t = void 0, n = void 0;
    }
  };
}

var Oit = e => async (t, n, r) => {
  let i = r ? {
      ...r,
      async: true
    } : {
      async: true
    },
    a = t._zod.run({
      value: n,
      issues: []
    }, i);
  return a instanceof Promise && (a = await a), a.issues.length ? Dit(e, a.issues, i) : {
    success: true,
    data: a.value
  };
};
var kit = Symbol.for(`zod.compile.invalid`);
var Ait = Symbol.for(`zod.compile.fallback`);
var jit = (e, t, n) => {
  let r = e._zod.bag.validator;
  if (r !== void 0) {
    if (r(t) !== kit) return true;
    if (r.definite === true && n === void 0) return false;
  }
  return Mit(e, t, n);
};
function Mit(e, t, n) {
  let r = n ? {
      ...n,
      async: false,
      abortEarly: true
    } : {
      async: false,
      abortEarly: true
    },
    i = e._zod.bag.fallbackRun,
    a;
  if (i ? (r[Ait] = true, a = i({
    value: t,
    issues: []
  }, r)) : a = e._zod.run({
    value: t,
    issues: []
  }, r), a instanceof Promise) throw new L7();
  return a.issues.length === 0;
}

var Nit = async (e, t, n) => {
  let r = n ? {
      ...n,
      async: true,
      abortEarly: true
    } : {
      async: true,
      abortEarly: true
    },
    i = e._zod.run({
      value: t,
      issues: []
    }, r);
  return i instanceof Promise && (i = await i), i.issues.length === 0;
};
var Pit = e => {
  let t = wit(e),
    n = (e, r, i, a) => {
      let o = i ? {
        ...i,
        direction: `backward`
      } : {
        direction: `backward`
      };
      return t(e, r, o, B7(n, a));
    };
  return n;
};
var Fit = e => {
  let t = wit(e),
    n = (e, r, i, a) => t(e, r, i, B7(n, a));
  return n;
};
var Iit = e => {
  let t = Tit(e),
    n = async (e, r, i, a) => {
      let o = i ? {
        ...i,
        direction: `backward`
      } : {
        direction: `backward`
      };
      return await t(e, r, o, B7(n, a));
    };
  return n;
};
var Lit = e => {
  let t = Tit(e),
    n = async (e, r, i, a) => await t(e, r, i, B7(n, a));
  return n;
};
var Rit = e => (t, n, r) => {
  let i = r ? {
    ...r,
    direction: `backward`
  } : {
    direction: `backward`
  };
  return Eit(e)(t, n, i);
};
var zit = e => (t, n, r) => Eit(e)(t, n, r);
var Bit = e => async (t, n, r) => {
  let i = r ? {
    ...r,
    direction: `backward`
  } : {
    direction: `backward`
  };
  return Oit(e)(t, n, i);
};
var Vit = e => async (t, n, r) => Oit(e)(t, n, r);
var Hit = /^[cC][0-9a-z]{6,}$/;
var Uit = /^[0-9a-z]+$/;
var Wit = /^[0-7][0-9A-HJKMNP-TV-Za-hjkmnp-tv-z]{25}$/;
var Git = /^[0-9a-vA-V]{20}$/;
var Kit = /^[A-Za-z0-9]{27}$/;
var qit = /^[a-zA-Z0-9_-]{21}$/;
function Jit(e) {
  return RegExp(`^[a-zA-Z0-9_-]{${e}}$`);
}

var Yit = /^P(?:(\d+W)|(?!.*W)(?=\d|T\d)(\d+Y)?(\d+M)?(\d+D)?(T(?=\d)(\d+H)?(\d+M)?(\d+([.,]\d+)?S)?)?)$/;
var Xit = /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12})$/;
var Zit = e => e ? RegExp(`^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-${e}[0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12})$`) : /^([0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[1-8][0-9a-fA-F]{3}-[89abAB][0-9a-fA-F]{3}-[0-9a-fA-F]{12}|00000000-0000-0000-0000-000000000000|ffffffff-ffff-ffff-ffff-ffffffffffff)$/;
var Qit = /^(?:[A-Za-z0-9_'+\-]+\.)*[A-Za-z0-9_'+\-]*[A-Za-z0-9_+-]@(?:[A-Za-z0-9][A-Za-z0-9\-]*\.)+[A-Za-z]{2,}$/;
var $it = `^(?=[\\s\\S]*[\\p{Extended_Pictographic}\\p{Regional_Indicator}\\u20E3])[\\p{Extended_Pictographic}\\p{Emoji_Component}]+$`;
function eat() {
  return new RegExp($it, `u`);
}

var tat = /^(?:(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])$/;
var nat = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))$/;
var rat = /^((25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\/([0-9]|[1-2][0-9]|3[0-2])$/;
var iat = /^(([0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,7}:|([0-9a-fA-F]{1,4}:){1,6}:[0-9a-fA-F]{1,4}|([0-9a-fA-F]{1,4}:){1,5}(:[0-9a-fA-F]{1,4}){1,2}|([0-9a-fA-F]{1,4}:){1,4}(:[0-9a-fA-F]{1,4}){1,3}|([0-9a-fA-F]{1,4}:){1,3}(:[0-9a-fA-F]{1,4}){1,4}|([0-9a-fA-F]{1,4}:){1,2}(:[0-9a-fA-F]{1,4}){1,5}|[0-9a-fA-F]{1,4}:((:[0-9a-fA-F]{1,4}){1,6})|:((:[0-9a-fA-F]{1,4}){1,7}|:))\/(12[0-8]|1[01][0-9]|[1-9]?[0-9])$/;
var aat = /^$|^(?:[0-9a-zA-Z+/]{4})*(?:(?:[0-9a-zA-Z+/]{2}==)|(?:[0-9a-zA-Z+/]{3}=))?$/;
var oat = /^(?:[A-Za-z0-9_-]{4})*(?:[A-Za-z0-9_-]{2,3})?$/;
var sat = /^https?$/;
var cat = /^\+[1-9]\d{6,14}$/;
var lat = `(?:(?:\\d\\d[2468][048]|\\d\\d[13579][26]|\\d\\d0[48]|[02468][048]00|[13579][26]00)-02-29|\\d{4}-(?:(?:0[13578]|1[02])-(?:0[1-9]|[12]\\d|3[01])|(?:0[469]|11)-(?:0[1-9]|[12]\\d|30)|(?:02)-(?:0[1-9]|1\\d|2[0-8])))`;
function uat(e) {
  return RegExp(`^${e}$`);
}

var dat = uat(lat);
function fat(e) {
  let t = `(?:[01]\\d|2[0-3]):[0-5]\\d`;
  return typeof e.precision == `number` ? e.precision === -1 ? `${t}` : e.precision === 0 ? `${t}:[0-5]\\d` : `${t}:[0-5]\\d\\.\\d{${e.precision}}` : e.seconds ? `${t}:[0-5]\\d(?:\\.\\d+)?` : `${t}(?::[0-5]\\d(?:\\.\\d+)?)?`;
}

function pat(e) {
  return RegExp(`^${fat(e)}$`);
}

function mat(e) {
  let t = [`Z`];
  e.offset && t.push(`([+-](?:[01]\\d|2[0-3]):[0-5]\\d)`);
  let n = `${fat({
      precision: e.precision,
      seconds: true
    })}(?:${t.join(`|`)})`,
    r = e.local ? `${n}|${fat({
      precision: e.precision
    })}` : n;
  return RegExp(`^${lat}T(?:${r})$`);
}

var hat = /^[\s\S]{0,}$/;
var gat = /^-?\d+$/;
var _at = /^-?\d+(?:\.\d+)?$/;
var vat = /^(?:true|false)$/i;
var yat = /^null$/i;
var bat = /^undefined$/i;
var xat = /^[^A-Z]*$/;
var Sat = /^[^a-z]*$/;
var V7 = I7(`$ZodCheck`, (e, t) => {
  var n;
  e._zod ??= {}, e._zod.def = t, (n = e._zod).onattach ?? (n.onattach = []);
});
var Cat = e => {
  let t = e.value;
  return !Srt(t) && t.length !== void 0;
};
var H7 = {
  number: `number`,
  bigint: `bigint`,
  object: `date`
};
var wat = I7(`$ZodCheckLessThan`, (e, t) => {
  V7.init(e, t);
  let n = H7[typeof t.value];
  e._zod.check = r => {
    (t.inclusive ? r.value <= t.value : r.value < t.value) || r.issues.push({
      origin: H7[typeof r.value] ?? n,
      code: `too_big`,
      maximum: typeof t.value == `object` ? t.value.getTime() : t.value,
      input: r.value,
      inclusive: t.inclusive,
      inst: e,
      continue: !t.abort
    });
  };
});
var Tat = I7(`$ZodCheckGreaterThan`, (e, t) => {
  V7.init(e, t);
  let n = H7[typeof t.value];
  e._zod.check = r => {
    (t.inclusive ? r.value >= t.value : r.value > t.value) || r.issues.push({
      origin: H7[typeof r.value] ?? n,
      code: `too_small`,
      minimum: typeof t.value == `object` ? t.value.getTime() : t.value,
      input: r.value,
      inclusive: t.inclusive,
      inst: e,
      continue: !t.abort
    });
  };
});
var Eat = I7(`$ZodCheckMultipleOf`, (e, t) => {
  V7.init(e, t), e._zod.check = n => {
    if (typeof n.value != typeof t.value) throw Error(`Cannot mix number and bigint in multiple_of check.`);
    (typeof n.value == `bigint` ? t.value !== BigInt(0) && n.value % t.value === BigInt(0) : wrt(n.value, t.value) === 0) || n.issues.push({
      origin: typeof n.value,
      code: `not_multiple_of`,
      divisor: t.value,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Dat = I7(`$ZodCheckNumberFormat`, (e, t) => {
  V7.init(e, t), t.format = t.format || `float64`;
  let n = t.format?.includes(`int`),
    r = n ? `int` : `number`,
    [i, a] = Lrt[t.format];
  e._zod.check = o => {
    let s = o.value;
    if (n) {
      if (!Number.isInteger(s)) {
        o.issues.push({
          expected: r,
          format: t.format,
          code: `invalid_type`,
          continue: false,
          input: s,
          inst: e
        });
        return;
      }
      if (!Number.isSafeInteger(s)) {
        s > 0 ? o.issues.push({
          input: s,
          code: `too_big`,
          maximum: 2 ** 53 - 1,
          note: `Integers must be within the safe integer range.`,
          inst: e,
          origin: r,
          inclusive: true,
          continue: !t.abort
        }) : o.issues.push({
          input: s,
          code: `too_small`,
          minimum: -(2 ** 53 - 1),
          note: `Integers must be within the safe integer range.`,
          inst: e,
          origin: r,
          inclusive: true,
          continue: !t.abort
        });
        return;
      }
    }
    s < i && o.issues.push({
      origin: `number`,
      input: s,
      code: `too_small`,
      minimum: i,
      inclusive: true,
      inst: e,
      continue: !t.abort
    }), s > a && o.issues.push({
      origin: `number`,
      input: s,
      code: `too_big`,
      maximum: a,
      inclusive: true,
      inst: e,
      continue: !t.abort
    });
  };
});
var Oat = I7(`$ZodCheckMaxLength`, (e, t) => {
  var n;
  V7.init(e, t), (n = e._zod.def).when ?? (n.when = Cat), e._zod.check = n => {
    let r = n.value,
      i = r.length;
    if ((typeof r == `string` && i > t.maximum ? Zrt(r) : i) <= t.maximum) return;
    let a = Qrt(r);
    n.issues.push({
      origin: a,
      code: `too_big`,
      maximum: t.maximum,
      inclusive: true,
      input: r,
      inst: e,
      continue: !t.abort
    });
  };
});
var kat = I7(`$ZodCheckMinLength`, (e, t) => {
  var n;
  V7.init(e, t), (n = e._zod.def).when ?? (n.when = Cat), e._zod.check = n => {
    let r = n.value,
      i = r.length;
    if ((typeof r == `string` && i >= t.minimum && i < t.minimum * 2 ? Zrt(r) : i) >= t.minimum) return;
    let a = Qrt(r);
    n.issues.push({
      origin: a,
      code: `too_small`,
      minimum: t.minimum,
      inclusive: true,
      input: r,
      inst: e,
      continue: !t.abort
    });
  };
});
var Aat = I7(`$ZodCheckLengthEquals`, (e, t) => {
  var n;
  V7.init(e, t), (n = e._zod.def).when ?? (n.when = Cat), e._zod.check = n => {
    let r = n.value,
      i = r.length,
      a = typeof r == `string` && i >= t.length && i <= t.length * 2 ? Zrt(r) : i;
    if (a === t.length) return;
    let o = Qrt(r),
      s = a > t.length;
    n.issues.push({
      origin: o,
      ...(s ? {
        code: `too_big`,
        maximum: t.length
      } : {
        code: `too_small`,
        minimum: t.length
      }),
      inclusive: true,
      exact: true,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var U7 = I7(`$ZodCheckStringFormat`, (e, t) => {
  var n, r;
  V7.init(e, t), t.pattern ? (n = e._zod).check ?? (n.check = n => {
    t.pattern.lastIndex = 0, t.pattern.test(n.value) || n.issues.push({
      origin: `string`,
      code: `invalid_format`,
      format: t.format,
      input: n.value,
      ...(t.pattern ? {
        pattern: t.pattern.toString()
      } : {}),
      inst: e,
      continue: !t.abort
    });
  }) : (r = e._zod).check ?? (r.check = () => {});
});
var jat = I7(`$ZodCheckRegex`, (e, t) => {
  U7.init(e, t), e._zod.check = n => {
    t.pattern.lastIndex = 0, t.pattern.test(n.value) || n.issues.push({
      origin: `string`,
      code: `invalid_format`,
      format: `regex`,
      input: n.value,
      pattern: t.pattern.toString(),
      inst: e,
      continue: !t.abort
    });
  };
});
var Mat = I7(`$ZodCheckLowerCase`, (e, t) => {
  t.pattern ??= xat, U7.init(e, t);
});
var Nat = I7(`$ZodCheckUpperCase`, (e, t) => {
  t.pattern ??= Sat, U7.init(e, t);
});
var Pat = I7(`$ZodCheckIncludes`, (e, t) => {
  V7.init(e, t);
  let n = w7(t.includes);
  t.pattern = new RegExp(typeof t.position == `number` ? `^.{${t.position},}${n}` : n), e._zod.check = n => {
    n.value.includes(t.includes, t.position) || n.issues.push({
      origin: `string`,
      code: `invalid_format`,
      format: `includes`,
      includes: t.includes,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Fat = I7(`$ZodCheckStartsWith`, (e, t) => {
  V7.init(e, t);
  let n = RegExp(`^${w7(t.prefix)}.*`);
  t.pattern ??= n, e._zod.check = n => {
    n.value.startsWith(t.prefix) || n.issues.push({
      origin: `string`,
      code: `invalid_format`,
      format: `starts_with`,
      prefix: t.prefix,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Iat = I7(`$ZodCheckEndsWith`, (e, t) => {
  V7.init(e, t);
  let n = RegExp(`.*${w7(t.suffix)}$`);
  t.pattern ??= n, e._zod.check = n => {
    n.value.endsWith(t.suffix) || n.issues.push({
      origin: `string`,
      code: `invalid_format`,
      format: `ends_with`,
      suffix: t.suffix,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Lat = I7(`$ZodCheckOverwrite`, (e, t) => {
  V7.init(e, t), e._zod.check = e => {
    e.value = t.tx(e.value);
  };
});
var Rat = class {
  constructor(e = [], t = {}) {
    this.content = [], this.indent = 0, this.args = e, this.closed = t;
  }
  indented(e) {
    this.indent += 1;
    try {
      e(this);
    } finally {
      --this.indent;
    }
  }
  write(e) {
    if (typeof e == `function`) {
      e(this, {
        execution: `sync`
      }), e(this, {
        execution: `async`
      });
      return;
    }
    let t = e.split(`
`).filter(e => e),
      n = Math.min(...t.map(e => e.length - e.trimStart().length)),
      r = t.map(e => e.slice(n)).map(e => ` `.repeat(this.indent * 2) + e);
    for (let e of r) this.content.push(e);
  }
  compile() {
    let e = Function,
      t = this?.content ?? [``];
    return new e(...Object.keys(this.closed), `return function (${this.args.join(`, `)}) {\n${t.join(`
`)}\n};`)(...Object.values(this.closed));
  }
};
var zat = {
  major: 4,
  minor: 6,
  patch: 7
};
var W7 = I7(`$ZodType`, (e, t) => {
  var n;
  e ??= {}, e._zod.def = t, e._zod.bag = e._zod.bag || {}, e._zod.version = zat;
  let r = e._zod.def.checks,
    i = e._zod.traits.has(`$ZodCheck`) ? [e, ...(r ?? [])] : r?.length ? [...r] : [];
  for (let t of i) for (let n of t._zod.onattach) n(e);
  if (i.length === 0) (n = e._zod).deferred ?? (n.deferred = []), e._zod.deferred?.push(() => {
    e._zod.run = e._zod.parse;
  });else {
    let t = (t, n, r) => {
        if (t.memo) return t;
        let i = O7(t),
          a;
        for (let o of n) {
          if (o._zod.def.when) {
            if (qrt(t) || !o._zod.def.when(t)) continue;
          } else if (i) continue;
          let n = t.issues.length,
            s = o._zod.check(t);
          if (s instanceof Promise && r?.async === false) throw new L7();
          if (a || s instanceof Promise) a = (a ?? Promise.resolve()).then(async () => {
            await s, t.issues.length !== n && (Yrt(t.issues, n, e), i ||= O7(t, n));
          });else {
            if (t.issues.length === n) continue;
            Yrt(t.issues, n, e), i ||= O7(t, n);
          }
        }
        return a ? a.then(() => t) : t;
      },
      n = (n, r, a) => {
        if (O7(n)) return n.aborted = true, n;
        let o = t(r, i, a);
        if (o instanceof Promise) {
          if (a.async === false) throw new L7();
          return o.then(t => e._zod.parse(t, a));
        }
        return e._zod.parse(o, a);
      };
    e._zod.run = (r, a) => {
      if (a.skipChecks) return e._zod.parse(r, a);
      if (a.direction === `backward`) {
        let t = e._zod.parse({
          value: r.value,
          issues: []
        }, {
          ...a,
          skipChecks: true
        });
        return t instanceof Promise ? t.then(e => n(e, r, a)) : n(t, r, a);
      }
      let o = e._zod.parse(r, a);
      if (o instanceof Promise) {
        if (a.async === false) throw new L7();
        return o.then(e => t(e, i, a));
      }
      return t(o, i, a);
    };
  }
}, {
  get "~standard"() {
    return tit(this, `~standard`, Hat(this));
  },
  set "~standard"(e) {
    N7(this, `~standard`, e);
  }
});
var Bat = (e, t) => e.issues.length ? {
  issues: e.issues.map(e => j7(e, t, z7()))
} : {
  value: e.value
};
async function Vat(e, t) {
  let n = {
    async: true
  };
  return Bat(await e._zod.run({
    value: t,
    issues: []
  }, n), n);
}

function Hat(e) {
  return {
    validate: t => {
      let n = {
        async: false
      };
      try {
        let r = e._zod.run({
          value: t,
          issues: []
        }, n);
        if (!(r instanceof Promise)) return Bat(r, n);
      } catch {}
      return Vat(e, t);
    },
    vendor: `zod`,
    version: 1
  };
}

var Uat = I7(`$ZodString`, (e, t) => {
  W7.init(e, t), e._zod.pattern = t.pattern ?? hat, e._zod.parse = (n, r) => {
    if (t.coerce) try {
      n.value = String(n.value);
    } catch {}
    return typeof n.value == `string` || n.issues.push({
      expected: `string`,
      code: `invalid_type`,
      input: n.value,
      inst: e
    }), n;
  };
});
var G7 = I7(`$ZodStringFormat`, (e, t) => {
  U7.init(e, t), Uat.init(e, t);
});
var Wat = I7(`$ZodGUID`, (e, t) => {
  t.pattern ??= Xit, G7.init(e, t);
});
var Gat = I7(`$ZodUUID`, (e, t) => {
  if (t.version) {
    let e = {
      v1: 1,
      v2: 2,
      v3: 3,
      v4: 4,
      v5: 5,
      v6: 6,
      v7: 7,
      v8: 8
    }[t.version];
    if (e === void 0) throw Error(`Invalid UUID version: "${t.version}"`);
    t.pattern ??= Zit(e);
  } else t.pattern ??= Zit();
  G7.init(e, t);
});
var Kat = I7(`$ZodEmail`, (e, t) => {
  t.pattern ??= Qit, G7.init(e, t);
});
function qat(e) {
  try {
    return typeof URL < `u` && typeof URL.canParse == `function` ? URL.canParse(e) : (new URL(e), true);
  } catch {
    return false;
  }
}

function Jat(e, t) {
  return !(`normalize` in t) && !(`hostname` in t) && !(`protocol` in t) ? qat(e) || 2 : Yat(e, t);
}

function Yat(e, t) {
  if (!t.normalize && t.protocol?.source === sat.source && !/^https?:\/\//i.test(e)) return 1;
  try {
    if (typeof URL < `u`) {
      let t = URL;
      if (typeof t.parse == `function`) return t.parse(e) ?? 2;
    }
    return new URL(e);
  } catch {
    return 2;
  }
}

var Xat = /[\t\n\r]/g;
function Zat(e) {
  return e.replace(Xat, ``);
}

function Qat(e, t) {
  return t.lastIndex = 0, t.test(e.hostname);
}

function $at(e, t) {
  return t.lastIndex = 0, t.test(e.protocol.endsWith(`:`) ? e.protocol.slice(0, -1) : e.protocol);
}

var eot = I7(`$ZodURL`, (e, t) => {
  G7.init(e, t), e._zod.check = n => {
    try {
      let r = n.value.trim(),
        i = Jat(r, t);
      if (i === 1) {
        n.issues.push({
          code: `invalid_format`,
          format: `url`,
          note: `Invalid URL format`,
          input: n.value,
          inst: e,
          continue: !t.abort
        });
        return;
      }
      if (i === 2) {
        n.issues.push({
          code: `invalid_format`,
          format: `url`,
          input: n.value,
          inst: e,
          continue: !t.abort
        });
        return;
      }
      if (i === true) {
        n.value = Zat(r);
        return;
      }
      t.hostname && !Qat(i, t.hostname) && n.issues.push({
        code: `invalid_format`,
        format: `url`,
        note: `Invalid hostname`,
        pattern: t.hostname.source,
        input: n.value,
        inst: e,
        continue: !t.abort
      }), t.protocol && !$at(i, t.protocol) && n.issues.push({
        code: `invalid_format`,
        format: `url`,
        note: `Invalid protocol`,
        pattern: t.protocol.source,
        input: n.value,
        inst: e,
        continue: !t.abort
      }), n.value = t.normalize ? i.href : Zat(r);
      return;
    } catch {
      n.issues.push({
        code: `invalid_format`,
        format: `url`,
        input: n.value,
        inst: e,
        continue: !t.abort
      });
    }
  };
});
var tot = I7(`$ZodEmoji`, (e, t) => {
  t.pattern ??= eat(), G7.init(e, t);
});
var not = I7(`$ZodNanoID`, (e, t) => {
  if (t.length !== void 0 && (!Number.isInteger(t.length) || t.length < 1)) throw Error(`Invalid nanoid length: ${t.length}`);
  t.pattern ??= t.length === void 0 ? qit : Jit(t.length), G7.init(e, t);
});
var rot = I7(`$ZodCUID`, (e, t) => {
  t.pattern ??= Hit, G7.init(e, t);
});
var iot = I7(`$ZodCUID2`, (e, t) => {
  t.pattern ??= Uit, G7.init(e, t);
});
var aot = I7(`$ZodULID`, (e, t) => {
  t.pattern ??= Wit, G7.init(e, t);
});
var oot = I7(`$ZodXID`, (e, t) => {
  t.pattern ??= Git, G7.init(e, t);
});
var sot = I7(`$ZodKSUID`, (e, t) => {
  t.pattern ??= Kit, G7.init(e, t);
});
var cot = I7(`$ZodISODateTime`, (e, t) => {
  t.pattern ??= mat(t), G7.init(e, t);
});
var lot = I7(`$ZodISODate`, (e, t) => {
  t.pattern ??= dat, G7.init(e, t);
});
var uot = I7(`$ZodISOTime`, (e, t) => {
  t.pattern ??= pat(t), G7.init(e, t);
});
var dot = I7(`$ZodISODuration`, (e, t) => {
  t.pattern ??= Yit, G7.init(e, t);
});
var fot = I7(`$ZodIPv4`, (e, t) => {
  t.pattern ??= tat, G7.init(e, t);
});
var pot = /^[0-9a-fA-F:.]+$/;
function mot(e) {
  return pot.test(e) ? qat(`http://[${e}]`) : false;
}

var hot = I7(`$ZodIPv6`, (e, t) => {
  t.pattern ??= nat, G7.init(e, t), e._zod.check = n => {
    mot(n.value) || n.issues.push({
      code: `invalid_format`,
      format: `ipv6`,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var got = I7(`$ZodCIDRv4`, (e, t) => {
  t.pattern ??= rat, G7.init(e, t);
});
function _ot(e) {
  let t = e.split(`/`);
  if (t.length !== 2) return false;
  let [n, r] = t;
  if (!r) return false;
  let i = Number(r);
  return `${i}` !== r || i < 0 || i > 128 ? false : mot(n);
}

var vot = I7(`$ZodCIDRv6`, (e, t) => {
  t.pattern ??= iat, G7.init(e, t), e._zod.check = n => {
    _ot(n.value) || n.issues.push({
      code: `invalid_format`,
      format: `cidrv6`,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
function yot(e) {
  if (e === ``) return true;
  if (/\s/.test(e) || e.length % 4 != 0) return false;
  try {
    return atob(e), true;
  } catch {
    return false;
  }
}

var bot = /^[0-9a-zA-Z+/]*={0,2}$/;
var xot = I7(`$ZodBase64`, (e, t) => {
  t.pattern ??= bot, G7.init(e, t), e._zod.check = n => {
    yot(n.value) || n.issues.push({
      code: `invalid_format`,
      format: `base64`,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Sot = /^[A-Za-z0-9_-]*$/;
function Cot(e) {
  if (!Sot.test(e)) return false;
  let t = e.replace(/[-_]/g, e => e === `-` ? `+` : `/`);
  return yot(t.padEnd(Math.ceil(t.length / 4) * 4, `=`));
}

var wot = I7(`$ZodBase64URL`, (e, t) => {
  t.pattern ??= Sot, G7.init(e, t), e._zod.check = n => {
    Cot(n.value) || n.issues.push({
      code: `invalid_format`,
      format: `base64url`,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Tot = I7(`$ZodE164`, (e, t) => {
  t.pattern ??= cat, G7.init(e, t);
});
function Eot(e, t = null) {
  try {
    let n = e.split(`.`);
    if (n.length !== 3) return false;
    let [r] = n;
    if (!r) return false;
    let i = JSON.parse(atob(r));
    return !(`typ` in i && i?.typ !== `JWT` || !i.alg || t && (!(`alg` in i) || i.alg !== t));
  } catch {
    return false;
  }
}

var Dot = I7(`$ZodJWT`, (e, t) => {
  G7.init(e, t), e._zod.check = n => {
    Eot(n.value, t.alg) || n.issues.push({
      code: `invalid_format`,
      format: `jwt`,
      input: n.value,
      inst: e,
      continue: !t.abort
    });
  };
});
var Oot = I7(`$ZodNumber`, (e, t) => {
  W7.init(e, t), e._zod.pattern = _at, e._zod.parse = (n, r) => {
    if (t.coerce) try {
      n.value = Number(n.value);
    } catch {}
    let i = n.value;
    if (typeof i == `number` && !Number.isNaN(i) && Number.isFinite(i)) return n;
    let a = typeof i == `number` ? Number.isNaN(i) ? `NaN` : Number.isFinite(i) ? void 0 : String(i) : void 0;
    return n.issues.push({
      expected: `number`,
      code: `invalid_type`,
      input: i,
      inst: e,
      ...(a ? {
        received: a
      } : {})
    }), n;
  };
});
var kot = I7(`$ZodNumberFormat`, (e, t) => {
  Dat.init(e, t), Oot.init(e, t);
});
var Aot = I7(`$ZodBoolean`, (e, t) => {
  W7.init(e, t), e._zod.pattern = vat, e._zod.parse = (n, r) => {
    if (t.coerce) try {
      n.value = !!n.value;
    } catch {}
    let i = n.value;
    return typeof i == `boolean` || n.issues.push({
      expected: `boolean`,
      code: `invalid_type`,
      input: i,
      inst: e
    }), n;
  };
});
var jot = I7(`$ZodUndefined`, (e, t) => {
  W7.init(e, t), e._zod.pattern = bat, e._zod.values = new Set([void 0]), e._zod.parse = (t, n) => {
    let r = t.value;
    return r === void 0 || t.issues.push({
      expected: `undefined`,
      code: `invalid_type`,
      input: r,
      inst: e
    }), t;
  };
});
var Mot = I7(`$ZodNull`, (e, t) => {
  W7.init(e, t), e._zod.pattern = yat, e._zod.values = new Set([null]), e._zod.parse = (t, n) => {
    let r = t.value;
    return r === null || t.issues.push({
      expected: `null`,
      code: `invalid_type`,
      input: r,
      inst: e
    }), t;
  };
});
var Not = I7(`$ZodUnknown`, (e, t) => {
  W7.init(e, t), e._zod.parse = e => e;
});
var Pot = I7(`$ZodNever`, (e, t) => {
  W7.init(e, t), e._zod.parse = (t, n) => (t.issues.push({
    expected: `never`,
    code: `invalid_type`,
    input: t.value,
    inst: e
  }), t);
});
var Fot = I7(`$ZodDate`, (e, t) => {
  W7.init(e, t), e._zod.parse = (n, r) => {
    if (t.coerce) try {
      n.value = new Date(n.value);
    } catch {}
    let i = n.value,
      a = i instanceof Date;
    return a && !Number.isNaN(i.getTime()) || n.issues.push({
      expected: `date`,
      code: `invalid_type`,
      input: i,
      ...(a ? {
        received: `Invalid Date`
      } : {}),
      inst: e
    }), n;
  };
});
function Iot(e, t) {
  let n = Jrt(e._zod.def.checks);
  if (!n.length) return;
  let r = Math.min(...n.map(e => e[0])),
    i = e._zod.parse;
  e._zod.parse = (n, a) => {
    let o = t(n.value);
    if (o > r && !a?.skipChecks && a?.direction !== `backward`) {
      for (let [t, r] of Jrt(e._zod.def.checks)) if (o > t && r._zod.def.when(n)) {
        let t = n.issues.length;
        return r._zod.check(n), n.issues[t].continue = false, Yrt(n.issues, t, e), n;
      }
    }
    return i(n, a);
  };
}

var Lot = e => Array.isArray(e) ? e.length : -1;
function Rot(e, t, n) {
  e.issues.length && t.issues.push(...k7(n, e.issues)), t.value[n] = e.value;
}

var zot = I7(`$ZodArray`, (e, t) => {
  W7.init(e, t);
  let n = R7.memoizer;
  n?.attach(e), e._zod.parse = (r, i) => {
    let a = r.value;
    if (!Array.isArray(a)) return r.issues.push({
      expected: `array`,
      code: `invalid_type`,
      input: a,
      inst: e
    }), r;
    r.value = n ? n.alloc(e, r, Array(a.length), i) : Array(a.length);
    let o = [],
      s = i?.abortEarly;
    for (let e = 0; e < a.length; e++) {
      let n = a[e],
        c = t.element._zod.run({
          value: n,
          issues: []
        }, i);
      if (c instanceof Promise) o.push(c.then(t => Rot(t, r, e)));else if (Rot(c, r, e), s && c.issues.length !== 0 && O7(c)) break;
    }
    return o.length ? Promise.all(o).then(() => r) : r;
  }, Iot(e, Lot);
});
function K7(e, t, n, r, i, a) {
  let o = n in r,
    s = a === `optional`;
  if (o || !s || i !== `optional`) {
    if (e.issues.length) {
      if (i !== void 0 && s && !o) return;
      t.issues.push(...k7(n, e.issues));
    }
    !o && i === void 0 ? e.issues.length || t.issues.push({
      code: `invalid_type`,
      expected: `nonoptional`,
      input: void 0,
      path: [n]
    }) : e.value === void 0 ? (o || i === `defaulted` && !s) && (t.value[n] = void 0) : t.value[n] = e.value;
  }
}

var Bot = [];
function Vot(e) {
  let t = Object.keys(e.shape),
    n = Object.getOwnPropertySymbols(e.shape),
    r = n.length ? n : Bot,
    i = r.length ? [...t, ...r] : t;
  for (let t of i) if (!e.shape?.[t]?._zod?.traits?.has(`$ZodType`)) throw Error(`Invalid element at key "${String(t)}": expected a Zod schema`);
  let a = Irt(e.shape);
  return {
    ...e,
    allKeys: i,
    symbolKeys: r,
    keySet: new Set(t),
    numKeys: t.length,
    optionalKeys: new Set(a)
  };
}

function Hot(e, t, n, r, i, a, o) {
  let s = [],
    c = i.keySet,
    l = i.catchall._zod,
    u = l.def.type,
    d = l.optin,
    f = l.optout,
    p = 0;
  for (let i in t) {
    if (o && n.issues.length !== p) {
      if (O7(n, p)) break;
      p = n.issues.length;
    }
    if (c.has(i)) continue;
    if (i === `__proto__`) {
      u === `never` && s.push(i);
      continue;
    }
    if (u === `never`) {
      s.push(i);
      continue;
    }
    let a = l.run({
      value: t[i],
      issues: []
    }, r);
    a instanceof Promise ? e.push(a.then(e => K7(e, n, i, t, d, f))) : K7(a, n, i, t, d, f);
  }
  return s.length && n.issues.push({
    code: `unrecognized_keys`,
    keys: s,
    input: t,
    inst: a,
    continue: true
  }), e.length ? Promise.all(e).then(() => n) : n;
}

var Uot = I7(`$ZodObject`, (e, t) => {
  W7.init(e, t);
  let n = Object.getOwnPropertyDescriptor(t, `shape`),
    r = n?.get ? n.get.raw : t.shape ?? {};
  if (r) {
    let e = () => {
      let n = {
        ...r
      };
      return Object.defineProperty(t, "shape", {
        value: n
      }), e.raw = n, n;
    };
    e.raw = r, Object.defineProperty(t, "shape", {
      get: e
    });
  }
  let i = _7(() => Vot(t));
  F7(e, `propValues`, e => {
    let t = e.def.shape,
      n = {};
    for (let e in t) {
      let r = t[e]._zod;
      if (r.values) {
        Object.prototype.hasOwnProperty.call(n, e) || v7(n, e, new Set());
        for (let t of r.values) n[e].add(t);
        r.optin !== void 0 && n[e].add(void 0);
      }
    }
    return n;
  });
  let a = S7,
    o = t.catchall,
    s,
    c = R7.memoizer;
  c?.attach(e), e._zod.parse = (t, n) => {
    s ??= i.value;
    let r = t.value;
    if (!a(r)) return t.issues.push({
      expected: `object`,
      code: `invalid_type`,
      input: r,
      inst: e
    }), t;
    t.value = c ? c.alloc(e, t, {}, n) : {};
    let l = [],
      u = s.shape,
      d = n?.abortEarly,
      f = t.issues.length;
    for (let e of s.allKeys) {
      if (d && t.issues.length !== f) {
        if (O7(t, f)) break;
        f = t.issues.length;
      }
      if (e === `__proto__`) continue;
      let i = u[e],
        a = i._zod.optin,
        o = i._zod.optout,
        s = i._zod.run({
          value: r[e],
          issues: []
        }, n);
      s instanceof Promise ? l.push(s.then(n => K7(n, t, e, r, a, o))) : K7(s, t, e, r, a, o);
    }
    return o ? Hot(l, r, t, n, i.value, e, d === true) : l.length ? Promise.all(l).then(() => t) : t;
  };
});
var Wot = I7(`$ZodObjectJIT`, (e, t) => {
  Uot.init(e, t);
  let n = e._zod.parse,
    r = _7(() => Vot(t)),
    i = R7.memoizer,
    a = t => {
      let n = r.value,
        a = n.symbolKeys,
        o = new Rat([`payload`, `ctx`], {
          shape: t,
          inst: e,
          memo: i,
          syms: a
        }),
        s = e => `shape[${e}]._zod.run({ value: input[${e}], issues: [] }, ctx)`,
        c = (e, t) => `
          let ${e}_ab = false;
          for (let i = 0; i < ${e}.issues.length; i++) {
            const iss = ${e}.issues[i];
            iss.path = iss.path ? [${t}, ...iss.path] : [${t}];
            payload.issues.push(iss);
            if (iss.continue !== true) ${e}_ab = true;
          }
          if (${e}_ab && ctx && ctx.abortEarly) {
            payload.value = newResult;
            return payload;
          }`;
      o.write(`const input = payload.value;`);
      let l = Object.create(null),
        u = 0;
      for (let e of n.allKeys) l[e] = `key_${u++}`;
      o.write(i ? `const newResult = memo.alloc(inst, payload, {}, ctx);` : `const newResult = {};`);
      for (let e of n.allKeys) {
        if (e === `__proto__`) continue;
        let n = l[e],
          r = typeof e == `symbol` ? `syms[${a.indexOf(e)}]` : krt(e),
          i = `${r} in input`,
          u = t[e],
          d = u?._zod?.optin,
          f = d !== void 0,
          p = u?._zod?.optout === `optional`;
        if (o.write(`const ${n} = ${s(r)};`), f && p) {
          let e = d === `optional` ? `${n}_present` : `${n}.value !== undefined || ${n}_present`;
          o.write(`
        const ${n}_present = ${i};
        if (!${n}.issues.length || ${n}_present) {
          if (${n}.issues.length) {${c(n, r)}
          }

          if (${e}) {
            newResult[${r}] = ${n}.value;
          }
        }

      `);
        } else f ? (o.write(`
        if (${n}.issues.length) {${c(n, r)}
        }
      `), d === `defaulted` ? o.write(`newResult[${r}] = ${n}.value;`) : o.write(`
        if (${n}.value !== undefined || ${i}) {
          newResult[${r}] = ${n}.value;
        }
      `)) : o.write(`
        const ${n}_present = ${i};
        if (${n}.issues.length) {${c(n, r)}
        }
        if (!${n}_present && !${n}.issues.length) {
          payload.issues.push({
            code: "invalid_type",
            expected: "nonoptional",
            input: undefined,
            path: [${r}]
          });
          if (ctx && ctx.abortEarly) {
            payload.value = newResult;
            return payload;
          }
        }

        if (${n}_present) {
          newResult[${r}] = ${n}.value;
        }

      `);
      }
      return o.write(`payload.value = newResult;`), o.write(`return payload;`), o.compile();
    },
    o,
    s = S7,
    c = !R7.jitless,
    l = c && Mrt.value,
    u = t.catchall,
    d;
  e._zod.parse = (i, f) => {
    d ??= r.value;
    let p = i.value;
    return s(p) ? c && l && f?.async === false && f.jitless !== true ? (o ||= a(t.shape), i = o(i, f), u ? Hot([], p, i, f, d, e, f?.abortEarly === true) : i) : n(i, f) : (i.issues.push({
      expected: `object`,
      code: `invalid_type`,
      input: p,
      inst: e
    }), i);
  };
});
function Got(e, t, n, r) {
  for (let n of e) if (n.issues.length === 0) return t.value = n.value, t;
  let i = e.filter(e => !O7(e));
  return i.length === 1 ? (t.value = i[0].value, i[0]) : (t.issues.push({
    code: `invalid_union`,
    input: t.value,
    inst: n,
    errors: e.map(e => e.issues.map(e => j7(e, r, z7())))
  }), t);
}

var Kot = I7(`$ZodUnion`, (e, t) => {
  W7.init(e, t), F7(e, `optin`, e => e.def.options.some(e => e._zod.optin === `defaulted`) ? `defaulted` : e.def.options.some(e => e._zod.optin !== void 0) ? `optional` : void 0), F7(e, `optout`, e => e.def.options.some(e => e._zod.optout === `optional`) ? `optional` : void 0), F7(e, `values`, e => {
    if (e.def.options.every(e => e._zod.values)) return new Set(e.def.options.flatMap(e => Array.from(e._zod.values)));
  }), F7(e, `pattern`, e => {
    if (e.def.options.every(e => e._zod.pattern)) {
      let t = e.def.options.map(e => e._zod.pattern);
      return RegExp(`^(${t.map(e => Crt(e.source)).join(`|`)})$`);
    }
  });
  let n = t.options.length === 1 ? t.options[0]._zod.run : null;
  e._zod.parse = (r, i) => {
    if (n) return n(r, i);
    let a = false,
      o = [];
    for (let e of t.options) {
      let t = e._zod.run({
        value: r.value,
        issues: []
      }, i);
      if (t instanceof Promise) o.push(t), a = true;else {
        if (t.issues.length === 0) return t;
        o.push(t);
      }
    }
    return a ? Promise.all(o).then(t => Got(t, r, e, i)) : Got(o, r, e, i);
  };
});
function qot(e) {
  let t = new Map();
  for (let n of e.options) {
    let r = n._zod.propValues?.[e.discriminator];
    if (!r || r.size === 0) throw Error(`Invalid discriminated union option at index "${e.options.indexOf(n)}"`);
    for (let e of r) if (t.has(e)) {
      if (e !== void 0) throw Error(`Duplicate discriminator value "${String(e)}"`);
      t.set(e, null);
    } else t.set(e, n);
  }
  return t;
}

var Jot = I7(`$ZodDiscriminatedUnion`, (e, t) => {
  t.inclusive = false, Kot.init(e, t);
  let n = e._zod.parse;
  F7(e, `propValues`, e => {
    let t = {},
      n = 0;
    for (let r of e.def.options) {
      let i = r._zod.propValues;
      if (!i || Object.keys(i).length === 0) throw Error(`Invalid discriminated union option at index "${e.def.options.indexOf(r)}"`);
      i[e.def.discriminator]?.has(void 0) && n++;
      for (let [e, n] of Object.entries(i)) {
        Object.prototype.hasOwnProperty.call(t, e) || v7(t, e, new Set());
        for (let r of n) t[e].add(r);
      }
    }
    return !e.def.unionFallback && n > 1 && t[e.def.discriminator]?.delete(void 0), t;
  }), t.options.forEach((e, n) => {
    let r = Trt(e._zod.def);
    if (r && !Object.prototype.hasOwnProperty.call(r, t.discriminator)) throw Error(`Invalid discriminated union option at index "${n}"`);
  });
  let r = _7(() => qot(t));
  e._zod.parse = (i, a) => {
    let o = i.value;
    if (!S7(o)) return i.issues.push({
      code: `invalid_type`,
      expected: `object`,
      input: o,
      inst: e
    }), i;
    let s = o?.[t.discriminator],
      c = r.value.get(s);
    return c && (s !== void 0 || a.direction !== `backward`) ? c._zod.run(i, a) : t.unionFallback || a.direction === `backward` ? n(i, a) : (i.issues.push({
      code: `invalid_union`,
      errors: [],
      note: `No matching discriminator`,
      discriminator: t.discriminator,
      options: Array.from(r.value.keys()).filter(e => r.value.get(e) !== null),
      input: o,
      path: [t.discriminator],
      inst: e
    }), i);
  };
});
var Yot = I7(`$ZodIntersection`, (e, t) => {
  W7.init(e, t), e._zod.parse = (e, n) => {
    let r = e.value,
      i = t.left._zod.run({
        value: r,
        issues: []
      }, n),
      a = t.right._zod.run({
        value: r,
        issues: []
      }, n);
    return i instanceof Promise || a instanceof Promise ? Promise.all([i, a]).then(([t, n]) => Zot(e, t, n)) : Zot(e, i, a);
  };
});
function Xot(e, t) {
  if (e === t || e instanceof Date && t instanceof Date && +e == +t) return {
    valid: true,
    data: e
  };
  if (C7(e) && C7(t)) {
    let n = Object.keys(t),
      r = Object.keys(e).filter(e => n.indexOf(e) !== -1),
      i = {
        ...e,
        ...t
      };
    Object.prototype.hasOwnProperty.call(i, `__proto__`) && delete i.__proto__;
    for (let n of r) {
      if (n === `__proto__`) continue;
      let r = Xot(e[n], t[n]);
      if (!r.valid) return {
        valid: false,
        mergeErrorPath: [n, ...r.mergeErrorPath]
      };
      i[n] = r.data;
    }
    return {
      valid: true,
      data: i
    };
  }
  if (Array.isArray(e) && Array.isArray(t)) {
    if (e.length !== t.length) return {
      valid: false,
      mergeErrorPath: []
    };
    let n = [];
    for (let r = 0; r < e.length; r++) {
      let i = Xot(e[r], t[r]);
      if (!i.valid) return {
        valid: false,
        mergeErrorPath: [r, ...i.mergeErrorPath]
      };
      n.push(i.data);
    }
    return {
      valid: true,
      data: n
    };
  }
  return {
    valid: false,
    mergeErrorPath: []
  };
}

function Zot(e, t, n) {
  let r = new Map(),
    i,
    a = new Map(),
    o = (e, t) => {
      let n;
      if (e.code === `unrecognized_keys` && !e.path?.length) i ??= e, n = e.keys;else if (e.code === `invalid_key` && e.origin === `record` && e.path?.length === 1) {
        let t = String(e.path[0]);
        a.has(t) || a.set(t, e), n = [t];
      } else return false;
      for (let e of n) r.has(e) || r.set(e, {}), r.get(e)[t] = true;
      return true;
    };
  for (let n of t.issues) o(n, `l`) || e.issues.push(n);
  for (let t of n.issues) o(t, `r`) || e.issues.push(t);
  let s = [...r].filter(([, e]) => e.l && e.r).map(([e]) => e);
  if (s.length) {
    let t = i ? s.filter(e => i.keys.includes(e)) : [];
    t.length && e.issues.push({
      ...i,
      keys: t
    });
    for (let n of s) !t.includes(n) && a.has(n) && e.issues.push(a.get(n));
  }
  let c = Xot(t.value, n.value);
  if (!c.valid) {
    if (O7(e)) return e;
    throw Error(`Unmergable intersection. Error path: ${JSON.stringify(c.mergeErrorPath)}`);
  }
  return e.value = c.data, e;
}

var Qot = I7(`$ZodRecord`, (e, t) => {
  W7.init(e, t);
  let n = R7.memoizer;
  n?.attach(e), e._zod.parse = (r, i) => {
    let a = r.value;
    if (!C7(a)) return r.issues.push({
      expected: `record`,
      code: `invalid_type`,
      input: a,
      inst: e
    }), r;
    let o = [],
      s = t.keyType._zod.values;
    if (s && !t.partial) {
      r.value = n ? n.alloc(e, r, {}, i) : {};
      let c = new Set();
      for (let n of s) if (typeof n == `string` || typeof n == `number` || typeof n == `symbol`) {
        if (c.add(typeof n == `number` ? n.toString() : n), n === `__proto__`) continue;
        let s = t.keyType._zod.run({
          value: n,
          issues: []
        }, i);
        if (s instanceof Promise) throw Error(`Async schemas not supported in object keys currently`);
        if (s.issues.length) {
          r.issues.push({
            code: `invalid_key`,
            origin: `record`,
            issues: s.issues.map(e => j7(e, i, z7())),
            input: n,
            path: [n],
            inst: e
          });
          continue;
        }
        let l = s.value;
        if (l === `__proto__`) continue;
        let u = t.valueType._zod.run({
          value: a[n],
          issues: []
        }, i);
        u instanceof Promise ? o.push(u.then(e => {
          e.issues.length && r.issues.push(...k7(n, e.issues)), r.value[l] = e.value;
        })) : (u.issues.length && r.issues.push(...k7(n, u.issues)), r.value[l] = u.value);
      }
      let l;
      for (let e in a) if (!c.has(e)) {
        if (t.mode === `loose`) {
          if (e === `__proto__`) continue;
          r.value[e] = a[e];
        } else l ??= [], l.push(e);
      }
      l && l.length > 0 && r.issues.push({
        code: `unrecognized_keys`,
        input: a,
        inst: e,
        keys: l,
        continue: true
      });
    } else {
      r.value = n ? n.alloc(e, r, {}, i) : {};
      let c;
      for (let n of Reflect.ownKeys(a)) {
        if (n === `__proto__` || !Object.prototype.propertyIsEnumerable.call(a, n)) continue;
        let l = t.keyType._zod.run({
          value: n,
          issues: []
        }, i);
        if (l instanceof Promise) throw Error(`Async schemas not supported in object keys currently`);
        if (typeof n == `string` && _at.test(n) && l.issues.length) {
          let e = t.keyType._zod.run({
            value: Number(n),
            issues: []
          }, i);
          if (e instanceof Promise) throw Error(`Async schemas not supported in object keys currently`);
          e.issues.length === 0 && (l = e);
        }
        if (l.issues.length) {
          t.mode === `loose` ? r.value[n] = a[n] : s ? (c ??= [], c.push(n)) : r.issues.push({
            code: `invalid_key`,
            origin: `record`,
            issues: l.issues.map(e => j7(e, i, z7())),
            input: n,
            path: [n],
            inst: e
          });
          continue;
        }
        let u = l.value;
        if (u === `__proto__`) continue;
        let d = t.valueType._zod.run({
          value: a[n],
          issues: []
        }, i);
        d instanceof Promise ? o.push(d.then(e => {
          e.issues.length && r.issues.push(...k7(n, e.issues)), r.value[u] = e.value;
        })) : (d.issues.length && r.issues.push(...k7(n, d.issues)), r.value[u] = d.value);
      }
      c && c.length > 0 && r.issues.push({
        code: `unrecognized_keys`,
        input: a,
        inst: e,
        keys: c,
        continue: true
      });
    }
    return o.length ? Promise.all(o).then(() => r) : r;
  };
});
var $ot = I7(`$ZodEnum`, (e, t) => {
  W7.init(e, t);
  let n = vrt(t.entries),
    r = new Set(n);
  e._zod.values = r, F7(e, `pattern`, e => {
    let t = vrt(e.def.entries).filter(e => Prt.has(typeof e));
    return RegExp(t.length ? `^(${t.map(e => w7(e.toString())).join(`|`)})$` : `^[^\\s\\S]$`);
  }), e._zod.parse = (t, i) => {
    let a = t.value;
    return r.has(a) || t.issues.push({
      code: `invalid_value`,
      values: n,
      input: a,
      inst: e
    }), t;
  };
});
var est = I7(`$ZodLiteral`, (e, t) => {
  W7.init(e, t);
  let n = new Set(t.values);
  e._zod.values = n, F7(e, `pattern`, e => {
    let t = e.def.values;
    return RegExp(t.length ? `^(${t.map(e => typeof e == `string` ? w7(e) : e ? w7(e.toString()) : String(e)).join(`|`)})$` : `^[^\\s\\S]$`);
  }), e._zod.parse = (r, i) => {
    let a = r.value;
    return n.has(a) || r.issues.push({
      code: `invalid_value`,
      values: t.values,
      input: a,
      inst: e
    }), r;
  };
});
var tst = I7(`$ZodTransform`, (e, t) => {
  W7.init(e, t), e._zod.optin = `optional`, R7.memoizer?.guard(e), e._zod.parse = (n, r) => {
    if (r.direction === `backward`) throw new mit(e.constructor.name);
    let i = t.transform(n.value, n);
    if (r.async) return (i instanceof Promise ? i : Promise.resolve(i)).then(e => (n.value = e, n));
    if (i instanceof Promise) throw new L7();
    return n.value = i, n;
  };
});
function nst(e, t) {
  return e.value = t.issues.length ? void 0 : t.value, e;
}

var rst = I7(`$ZodOptional`, (e, t) => {
  W7.init(e, t), F7(e, `optin`, e => e.def.innerType._zod.optin === `defaulted` ? `defaulted` : `optional`), e._zod.optout = `optional`, F7(e, `values`, e => {
    let t = e.def.innerType._zod.values;
    return t ? new Set([...t, void 0]) : void 0;
  }), F7(e, `pattern`, e => {
    let t = e.def.innerType._zod.pattern;
    return t ? RegExp(`^(${Crt(t.source)})?$`) : void 0;
  }), e._zod.parse = (e, n) => {
    if (e.value === void 0) {
      if (t.innerType._zod.optin !== `defaulted`) return e;
      let r = t.innerType._zod.run({
        value: e.value,
        issues: []
      }, n);
      return r instanceof Promise ? r.then(t => nst(e, t)) : nst(e, r);
    }
    return t.innerType._zod.run(e, n);
  };
});
var ist = I7(`$ZodExactOptional`, (e, t) => {
  rst.init(e, t), F7(e, `values`, e => e.def.innerType._zod.values), F7(e, `pattern`, e => e.def.innerType._zod.pattern), e._zod.parse = (e, n) => t.innerType._zod.run(e, n);
});
var ast = I7(`$ZodNullable`, (e, t) => {
  W7.init(e, t), F7(e, `optin`, e => e.def.innerType._zod.optin), F7(e, `optout`, e => e.def.innerType._zod.optout), F7(e, `pattern`, e => {
    let t = e.def.innerType._zod.pattern;
    return t ? RegExp(`^(${Crt(t.source)}|null)$`) : void 0;
  }), F7(e, `values`, e => e.def.innerType._zod.values ? new Set([...e.def.innerType._zod.values, null]) : void 0), e._zod.parse = (e, n) => e.value === null ? e : t.innerType._zod.run(e, n);
});
var ost = I7(`$ZodDefault`, (e, t) => {
  W7.init(e, t), e._zod.optin = `defaulted`, F7(e, `values`, e => e.def.innerType._zod.values), e._zod.parse = (e, n) => {
    if (n.direction === `backward`) return t.innerType._zod.run(e, n);
    if (e.value === void 0) return e.value = t.defaultValue, e;
    let r = t.innerType._zod.run(e, n);
    return r instanceof Promise ? r.then(e => sst(e, t)) : sst(r, t);
  };
});
function sst(e, t) {
  return e.value === void 0 && (e.value = t.defaultValue), e;
}

var cst = I7(`$ZodPrefault`, (e, t) => {
  W7.init(e, t), e._zod.optin = `defaulted`, F7(e, `values`, e => e.def.innerType._zod.values), e._zod.parse = (e, n) => (n.direction === `backward` || e.value === void 0 && (e.value = t.defaultValue), t.innerType._zod.run(e, n));
});
var lst = I7(`$ZodNonOptional`, (e, t) => {
  W7.init(e, t), F7(e, `values`, e => {
    let t = e.def.innerType._zod.values;
    return t ? new Set([...t].filter(e => e !== void 0)) : void 0;
  }), e._zod.parse = (n, r) => {
    let i = t.innerType._zod.run(n, r);
    return i instanceof Promise ? i.then(t => ust(t, e)) : ust(i, e);
  };
});
function ust(e, t) {
  return !e.issues.length && e.value === void 0 && e.issues.push({
    code: `invalid_type`,
    expected: `nonoptional`,
    input: e.value,
    inst: t
  }), e;
}

function dst(e, t, n, r) {
  return t.issues.length ? (e.value = n.catchValue({
    ...t,
    value: e.value,
    error: {
      issues: t.issues.map(e => j7(e, r, z7()))
    },
    input: e.value
  }), e) : (e.value = t.value, t.memo && (e.memo = true), e);
}

var fst = I7(`$ZodCatch`, (e, t) => {
  W7.init(e, t), F7(e, `optin`, e => e.def.innerType._zod.optin === `defaulted` ? `defaulted` : `optional`), F7(e, `optout`, e => e.def.innerType._zod.optout), F7(e, `values`, e => e.def.innerType._zod.values), e._zod.parse = (e, n) => {
    if (n.direction === `backward`) return t.innerType._zod.run(e, n);
    let r = t.innerType._zod.run({
      value: e.value,
      issues: []
    }, n);
    return r instanceof Promise ? r.then(r => dst(e, r, t, n)) : dst(e, r, t, n);
  };
});
var pst = I7(`$ZodPipe`, (e, t) => {
  W7.init(e, t), F7(e, `values`, e => e.def.in._zod.values), F7(e, `optin`, e => e.def.in._zod.optin), F7(e, `optout`, e => e.def.out._zod.optout), F7(e, `propValues`, e => e.def.in._zod.propValues), e._zod.parse = (e, n) => {
    if (n.direction === `backward`) {
      let r = t.out._zod.run(e, n);
      return r instanceof Promise ? r.then(e => q7(e, t.in, n)) : q7(r, t.in, n);
    }
    let r = t.in._zod.run(e, n);
    return r instanceof Promise ? r.then(e => q7(e, t.out, n)) : q7(r, t.out, n);
  };
});
function q7(e, t, n) {
  return e.issues.some(e => e.code !== `unrecognized_keys`) ? (e.aborted = true, e) : t._zod.run({
    value: e.value,
    issues: e.issues
  }, n);
}

var mst = I7(`$ZodReadonly`, (e, t) => {
  W7.init(e, t), F7(e, `propValues`, e => e.def.innerType._zod.propValues), F7(e, `values`, e => e.def.innerType._zod.values), F7(e, `optin`, e => e.def.innerType?._zod?.optin), F7(e, `optout`, e => e.def.innerType?._zod?.optout), e._zod.parse = (e, n) => {
    if (n.direction === `backward`) return t.innerType._zod.run(e, n);
    let r = t.innerType._zod.run(e, n);
    return r instanceof Promise ? r.then(hst) : hst(r);
  };
});
function hst(e) {
  return e.memo || (e.value = Object.freeze(e.value)), e;
}

var gst = I7(`$ZodCustom`, (e, t) => {
  V7.init(e, t), W7.init(e, t), e._zod.parse = (e, t) => e, e._zod.check = n => {
    let r = n.value,
      i = t.fn(r);
    if (i instanceof Promise) return i.then(t => _st(t, n, r, e));
    _st(i, n, r, e);
  };
});
function _st(e, t, n, r) {
  if (!e) {
    let e = {
      code: `custom`,
      input: n,
      inst: r,
      path: [...(r._zod.def.path ?? [])],
      continue: !r._zod.def.abort
    };
    r._zod.def.params && (e.params = r._zod.def.params), t.issues.push(M7(e));
  }
}

var vst = class extends Error {
  constructor() {
    super(`Cannot parse a reference cycle that closes through a transform`), this.name = `ZodCyclicError`;
  }
};
var yst = `~memo`;
var bst = [];
function xst(e) {
  return typeof e == `object` && !!e;
}

function Sst(e) {
  return e.map(e => e.path ? {
    ...e,
    path: e.path.slice()
  } : {
    ...e
  });
}

var Cst = new WeakMap();
var J7 = 0;
var Y7 = 1;
var X7 = 2;
function Z7(e, t, n) {
  let r = Cst.get(e);
  if (r !== void 0) return r ? X7 : J7;
  if (t.has(e)) return X7;
  t.add(e);
  let i = J7,
    a = e => {
      if (i !== X7 && e?._zod) {
        let r = Z7(e, t, n);
        r > i && (i = r);
      }
    },
    o = (e, r) => {
      let i = J7;
      for (let a of Reflect.ownKeys(e)) {
        let o = Object.getOwnPropertyDescriptor(e, a);
        if (r && !o.enumerable) continue;
        let s = o.get ? Y7 : o.value?._zod ? Z7(o.value, t, n) : J7;
        s > i && (i = s);
      }
      return i;
    },
    s = e => {
      e > i && (i = e);
    },
    c = e._zod.def;
  switch (c.type) {
    case `object`:
      {
        let e = Trt(c);
        s(e ? o(e, true) : Y7), a(c.catchall);
        break;
      }
    case `array`:
      a(c.element);
      break;
    case `tuple`:
      for (let e of c.items) a(e);
      a(c.rest);
      break;
    case `record`:
    case `map`:
      a(c.keyType), a(c.valueType);
      break;
    case `set`:
      a(c.valueType);
      break;
    case `union`:
      for (let e of c.options) a(e);
      break;
    case `intersection`:
      a(c.left), a(c.right);
      break;
    case `optional`:
    case `nullable`:
    case `default`:
    case `prefault`:
    case `catch`:
    case `readonly`:
    case `nonoptional`:
    case `promise`:
    case `success`:
      a(c.innerType);
      break;
    case `pipe`:
      a(c.in), a(c.out);
      break;
    case `function`:
      a(c.input), a(c.output);
      break;
    case `lazy`:
      {
        let r = c._cachedInner ?? (n ? e._zod.innerType : void 0);
        s(r ? Z7(r, t, false) : Y7);
        break;
      }
    case `template_literal`:
    case `string`:
    case `number`:
    case `int`:
    case `boolean`:
    case `bigint`:
    case `symbol`:
    case `undefined`:
    case `null`:
    case `void`:
    case `never`:
    case `any`:
    case `unknown`:
    case `date`:
    case `nan`:
    case `enum`:
    case `literal`:
    case `file`:
    case `transform`:
    case `custom`:
      break;
    default:
      for (let e in c) {
        let t = Object.getOwnPropertyDescriptor(c, e);
        if (!t || t.get) continue;
        let n = t.value;
        if (n && typeof n == `object`) {
          if (n._zod) a(n);else if (Array.isArray(n)) for (let e of n) a(e);
        }
      }
  }
  return t.delete(e), wst(e, i);
}

function wst(e, t) {
  return t !== Y7 && Cst.set(e, t === X7), t;
}

function Tst(e, t) {
  let n = e.buckets.get(t);
  return n || (n = new WeakMap(), e.buckets.set(t, n)), n;
}

var Q7;
var $7 = [];
var Est = {
  alloc(e, t, n) {
    let r = Q7;
    if (!r) return n;
    Q7 = void 0;
    let i = {
      value: n,
      issues: null
    };
    return r.set(t.value, i), $7.push(i), n;
  },
  guard(e) {
    var t;
    (t = e._zod).deferred ?? (t.deferred = []), e._zod.deferred.push(() => {
      let t = e._zod.parse,
        n = (e, n) => {
          if (n.direction !== `backward` && Ost(n, e.value)) throw new vst();
          return t(e, n);
        };
      e._zod.parse = n, e._zod.run === t && (e._zod.run = n);
    });
  },
  attach(e) {
    var t;
    let n,
      r = false,
      i,
      a;
    (t = e._zod).deferred ?? (t.deferred = []), e._zod.deferred.push(() => {
      let t = e._zod.parse,
        o = (s, c) => {
          if (n === void 0) {
            let i = Z7(e, new Set(), false);
            if (i === J7) return e._zod.parse = t, e._zod.run === o && (e._zod.run = t), t(s, c);
            i === X7 || r ? n = true : r = true;
          }
          let l = s.value;
          if (!xst(l)) return t(s, c);
          let u = c[yst];
          u || (u = {
            buckets: new WeakMap(),
            backEdges: void 0
          }, c[yst] = u);
          let d;
          i === c ? d = a : (d = Tst(u, e), i = c, a = d);
          let f = d.get(l);
          if (f) return s.value = f.value, f.issues ? f.issues.length && s.issues.push(...Sst(f.issues)) : (s.memo = true, u.backEdges ?? (u.backEdges = new WeakSet()), u.backEdges.add(f.value)), s;
          Q7 = d;
          let p = $7.length,
            m = t(s, c);
          Q7 = void 0;
          let h = $7.length > p ? $7.pop() : void 0;
          return m instanceof Promise ? m.then(e => (h && (h.issues = e.issues.length ? Sst(e.issues) : bst), e)) : (h && (h.issues = m.issues.length ? Sst(m.issues) : bst), m);
        };
      e._zod.parse = o, e._zod.run === t && (e._zod.run = o);
    });
  }
};
function Dst() {
  return Est;
}

function Ost(e, t) {
  let n = e[yst]?.backEdges;
  return n !== void 0 && xst(t) && n.has(t);
}

var kst = () => {
  let e = {
    string: {
      unit: `characters`,
      verb: `to have`
    },
    file: {
      unit: `bytes`,
      verb: `to have`
    },
    array: {
      unit: `items`,
      verb: `to have`
    },
    set: {
      unit: `items`,
      verb: `to have`
    },
    map: {
      unit: `entries`,
      verb: `to have`
    }
  };
  function t(t) {
    return e[t] ?? null;
  }
  let n = {
      regex: `input`,
      email: `email address`,
      url: `URL`,
      emoji: `emoji`,
      uuid: `UUID`,
      uuidv4: `UUIDv4`,
      uuidv6: `UUIDv6`,
      nanoid: `nanoid`,
      guid: `GUID`,
      cuid: `cuid`,
      cuid2: `cuid2`,
      ulid: `ULID`,
      xid: `XID`,
      ksuid: `KSUID`,
      datetime: `ISO datetime`,
      date: `ISO date`,
      time: `ISO time`,
      duration: `ISO duration`,
      ipv4: `IPv4 address`,
      ipv6: `IPv6 address`,
      mac: `MAC address`,
      cidrv4: `IPv4 range`,
      cidrv6: `IPv6 range`,
      base64: `base64-encoded string`,
      base64url: `base64url-encoded string`,
      json_string: `JSON string`,
      e164: `E.164 number`,
      currency_code: `currency code`,
      credit_card: `credit card number`,
      iban: `IBAN`,
      jwt: `JWT`,
      template_literal: `input`
    },
    r = {
      nan: `NaN`
    };
  function i(e, t) {
    return e === `number` && typeof t == `number` && !Number.isFinite(t) ? String(t) : r[e] ?? e;
  }
  return e => {
    switch (e.code) {
      case `invalid_type`:
        return `Invalid input: expected ${i(e.expected)}, received ${i($rt(e.input), e.input)}`;
      case `invalid_value`:
        return e.values.length === 1 ? `Invalid input: expected ${Frt(e.values[0])}` : `Invalid option: expected one of ${yrt(e.values, `|`)}`;
      case `too_big`:
        {
          let n = e.exact ? `exactly ` : e.inclusive ? `<=` : `<`,
            r = t(e.origin);
          return r ? `Too big: expected ${e.origin ?? `value`} to have ${n}${e.maximum.toString()} ${r.unit ?? `elements`}` : `Too big: expected ${e.origin ?? `value`} to be ${n}${e.maximum.toString()}`;
        }
      case `too_small`:
        {
          let n = e.exact ? `exactly ` : e.inclusive ? `>=` : `>`,
            r = t(e.origin);
          return r ? `Too small: expected ${e.origin} to have ${n}${e.minimum.toString()} ${r.unit}` : `Too small: expected ${e.origin} to be ${n}${e.minimum.toString()}`;
        }
      case `invalid_format`:
        {
          let t = e;
          return t.format === `starts_with` ? `Invalid string: must start with "${t.prefix}"` : t.format === `ends_with` ? `Invalid string: must end with "${t.suffix}"` : t.format === `includes` ? `Invalid string: must include "${t.includes}"` : t.format === `regex` ? `Invalid string: must match pattern ${t.pattern}` : `Invalid ${n[t.format] ?? e.format}`;
        }
      case `not_multiple_of`:
        return `Invalid number: must be a multiple of ${e.divisor}`;
      case `unrecognized_keys`:
        return `Unrecognized key${e.keys.length > 1 ? `s` : ``}: ${yrt(e.keys, `, `)}`;
      case `invalid_key`:
        return `Invalid key in ${e.origin}`;
      case `invalid_union`:
        return e.options && Array.isArray(e.options) && e.options.length > 0 ? `Invalid discriminator value. Expected ${e.options.map(e => `'${e}'`).join(` | `)}` : e.inclusive === false ? `Invalid input: more than one option matched` : `Invalid input`;
      case `invalid_element`:
        return `Invalid value in ${e.origin}`;
      default:
        return `Invalid input`;
    }
  };
};
function Ast() {
  return {
    localeError: kst()
  };
}

var jst;
var Mst = class {
  constructor() {
    this._map = new WeakMap(), this._idmap = new Map();
  }
  add(e, ...t) {
    let n = t[0];
    return this._map.set(e, n), n && typeof n == `object` && `id` in n && this._idmap.set(n.id, e), this;
  }
  clear() {
    return this._map = new WeakMap(), this._idmap = new Map(), this;
  }
  remove(e) {
    let t = this._map.get(e);
    return t && typeof t == `object` && `id` in t && this._idmap.delete(t.id), this._map.delete(e), this;
  }
  get(e) {
    let t = e._zod.parent;
    if (t) {
      let n = {
        ...(this.get(t) ?? {})
      };
      delete n.id;
      let r = {
        ...n,
        ...this._map.get(e)
      };
      return Object.keys(r).length ? r : void 0;
    }
    return this._map.get(e);
  }
  has(e) {
    return this._map.has(e);
  }
};
function Nst() {
  return new Mst();
}

(jst = globalThis).__zod_globalRegistry ?? (jst.__zod_globalRegistry = Nst());
var e9 = globalThis.__zod_globalRegistry;
function Pst(e) {
  return e.checks &&= [...e.checks], e;
}

function Fst(e, t) {
  return new e(Pst({
    type: `string`,
    ...E7(t)
  }));
}

function Ist(e, t) {
  return new e({
    type: `string`,
    format: `email`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Lst(e, t) {
  return new e({
    type: `string`,
    format: `guid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Rst(e, t) {
  return new e({
    type: `string`,
    format: `uuid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function zst(e, t) {
  return new e({
    type: `string`,
    format: `uuid`,
    check: `string_format`,
    abort: false,
    version: `v4`,
    ...E7(t)
  });
}

function Bst(e, t) {
  return new e({
    type: `string`,
    format: `uuid`,
    check: `string_format`,
    abort: false,
    version: `v6`,
    ...E7(t)
  });
}

function Vst(e, t) {
  return new e({
    type: `string`,
    format: `uuid`,
    check: `string_format`,
    abort: false,
    version: `v7`,
    ...E7(t)
  });
}

function Hst(e, t) {
  return new e({
    type: `string`,
    format: `url`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Ust(e, t) {
  return new e({
    type: `string`,
    format: `emoji`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Wst(e, t) {
  return new e({
    type: `string`,
    format: `nanoid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Gst(e, t) {
  return new e({
    type: `string`,
    format: `cuid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Kst(e, t) {
  return new e({
    type: `string`,
    format: `cuid2`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function qst(e, t) {
  return new e({
    type: `string`,
    format: `ulid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Jst(e, t) {
  return new e({
    type: `string`,
    format: `xid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Yst(e, t) {
  return new e({
    type: `string`,
    format: `ksuid`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Xst(e, t) {
  return new e({
    type: `string`,
    format: `ipv4`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Zst(e, t) {
  return new e({
    type: `string`,
    format: `ipv6`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function Qst(e, t) {
  return new e({
    type: `string`,
    format: `cidrv4`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function $st(e, t) {
  return new e({
    type: `string`,
    format: `cidrv6`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function ect(e, t) {
  return new e({
    type: `string`,
    format: `base64`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function tct(e, t) {
  return new e({
    type: `string`,
    format: `base64url`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function nct(e, t) {
  return new e({
    type: `string`,
    format: `e164`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function rct(e, t) {
  return new e({
    type: `string`,
    format: `jwt`,
    check: `string_format`,
    abort: false,
    ...E7(t)
  });
}

function ict(e, t) {
  return new e({
    type: `string`,
    format: `datetime`,
    check: `string_format`,
    offset: false,
    local: false,
    precision: null,
    ...E7(t)
  });
}

function act(e, t) {
  return new e({
    type: `string`,
    format: `date`,
    check: `string_format`,
    ...E7(t)
  });
}

function oct(e, t) {
  return new e({
    type: `string`,
    format: `time`,
    check: `string_format`,
    precision: null,
    ...E7(t)
  });
}

function sct(e, t) {
  return new e({
    type: `string`,
    format: `duration`,
    check: `string_format`,
    ...E7(t)
  });
}

function cct(e, t) {
  return new e(Pst({
    type: `number`,
    checks: [],
    ...E7(t)
  }));
}

function lct(e, t) {
  return new e(Pst({
    type: `number`,
    coerce: true,
    checks: [],
    ...E7(t)
  }));
}

function uct(e, t) {
  return new e({
    type: `number`,
    check: `number_format`,
    abort: false,
    format: `safeint`,
    ...E7(t)
  });
}

function dct(e, t) {
  return new e({
    type: `boolean`,
    ...E7(t)
  });
}

function fct(e, t) {
  return new e({
    type: `undefined`,
    ...E7(t)
  });
}

function pct(e, t) {
  return new e({
    type: `null`,
    ...E7(t)
  });
}

function mct(e) {
  return new e({
    type: `unknown`
  });
}

function hct(e, t) {
  return new e({
    type: `never`,
    ...E7(t)
  });
}

function gct(e, t) {
  return new e({
    type: `date`,
    ...E7(t)
  });
}

function _ct(e, t) {
  return new wat({
    check: `less_than`,
    ...E7(t),
    value: e,
    inclusive: false
  });
}

function t9(e, t) {
  return new wat({
    check: `less_than`,
    ...E7(t),
    value: e,
    inclusive: true
  });
}

function vct(e, t) {
  return new Tat({
    check: `greater_than`,
    ...E7(t),
    value: e,
    inclusive: false
  });
}

function n9(e, t) {
  return new Tat({
    check: `greater_than`,
    ...E7(t),
    value: e,
    inclusive: true
  });
}

function yct(e, t) {
  return new Eat({
    check: `multiple_of`,
    ...E7(t),
    value: e
  });
}

function bct(e, t) {
  return new Oat({
    check: `max_length`,
    ...E7(t),
    maximum: e
  });
}

function r9(e, t) {
  return new kat({
    check: `min_length`,
    ...E7(t),
    minimum: e
  });
}

function xct(e, t) {
  return new Aat({
    check: `length_equals`,
    ...E7(t),
    length: e
  });
}

function Sct(e, t) {
  return new jat({
    check: `string_format`,
    format: `regex`,
    ...E7(t),
    pattern: e
  });
}

function Cct(e) {
  return new Mat({
    check: `string_format`,
    format: `lowercase`,
    ...E7(e)
  });
}

function wct(e) {
  return new Nat({
    check: `string_format`,
    format: `uppercase`,
    ...E7(e)
  });
}

function Tct(e, t) {
  return new Pat({
    check: `string_format`,
    format: `includes`,
    ...E7(t),
    includes: e
  });
}

function Ect(e, t) {
  return new Fat({
    check: `string_format`,
    format: `starts_with`,
    ...E7(t),
    prefix: e
  });
}

function Dct(e, t) {
  return new Iat({
    check: `string_format`,
    format: `ends_with`,
    ...E7(t),
    suffix: e
  });
}

function i9(e) {
  return new Lat({
    check: `overwrite`,
    tx: e
  });
}

function Oct(e) {
  return i9(t => t.normalize(e));
}

function kct() {
  return i9(e => e.trim());
}

function Act() {
  return i9(e => e.toLowerCase());
}

function jct() {
  return i9(e => e.toUpperCase());
}

function Mct() {
  return i9(e => Art(e));
}

function Nct(e, t, n) {
  return new e({
    type: `array`,
    element: t,
    ...E7(n)
  });
}

function Pct(e, t, n) {
  return new e({
    type: `custom`,
    check: `custom`,
    fn: t,
    ...E7(n)
  });
}

function Fct(e, t) {
  let n = Ict(t => (t.addIssue = e => {
    if (typeof e == `string`) t.issues.push(M7(e, t.value, n._zod.def));else {
      let r = e;
      r.fatal && (r.continue = false), r.code ??= `custom`, `input` in r || (r.input = t.value), r.inst ??= n, r.continue ??= !n._zod.def.abort, t.issues.push(M7(r));
    }
  }, e(t.value, t)), t);
  return n;
}

function Ict(e, t) {
  let n = new V7({
    check: `custom`,
    ...E7(t)
  });
  return n._zod.check = e, n;
}

function a9(e, ...t) {
  for (let n of t) for (let t of Reflect.ownKeys(n)) Object.prototype.propertyIsEnumerable.call(n, t) && v7(e, t, n[t]);
  return e;
}

function Lct(e) {
  let t = e?.target ?? `draft-2020-12`;
  return t === `draft-4` && (t = `draft-04`), t === `draft-7` && (t = `draft-07`), {
    processors: e.processors ?? {},
    metadataRegistry: e?.metadata ?? e9,
    target: t,
    unrepresentable: e?.unrepresentable ?? `throw`,
    override: e?.override ?? (() => {}),
    io: e?.io ?? `output`,
    counter: 0,
    seen: new Map(),
    sharedDefsExtractedFor: void 0,
    sharedEmitDoneFor: void 0,
    cycles: e?.cycles ?? `ref`,
    reused: e?.reused ?? `inline`,
    intersections: [],
    deferred: [],
    external: e?.external ?? void 0
  };
}

function o9(e, t, n, r, i) {
  let a = typeof t.unrepresentable == `function` ? t.unrepresentable({
    zodSchema: e,
    path: r.path,
    message: i
  }) : t.unrepresentable;
  if (a === `any`) return false;
  if (a === void 0 || a === `throw`) throw Error(i);
  return Object.assign(n, a), true;
}

function s9(e, t, n = {
  path: [],
  schemaPath: []
}) {
  var r;
  let i = e._zod.def,
    a = t.seen.get(e);
  if (a) return a.count++, n.schemaPath.includes(e) && (a.cycle = n.path), a.schema;
  let o = {
    schema: {},
    count: 1,
    cycle: void 0,
    path: n.path
  };
  t.seen.set(e, o), t.sharedDefsExtractedFor = void 0, t.sharedEmitDoneFor = void 0;
  let s = e._zod.toJSONSchema?.();
  if (s) o.schema = s;else {
    let r = {
      ...n,
      schemaPath: [...n.schemaPath, e],
      path: n.path
    };
    if (e._zod.processJSONSchema) e._zod.processJSONSchema(t, o.schema, r);else {
      let n = o.schema,
        a = t.processors[i.type];
      if (!a) throw Error(`[toJSONSchema]: Non-representable type encountered: ${i.type}`);
      a(e, t, n, r);
    }
    let a = e._zod.parent;
    a && (o.ref ||= a, s9(a, t, r), t.seen.get(a).isParent = true);
  }
  let c = t.metadataRegistry.get(e);
  return c && a9(o.schema, c), t.io === `input` && c9(e) && (delete o.schema.examples, delete o.schema.default), t.io === `input` && `_prefault` in o.schema && ((r = o.schema).default ?? (r.default = o.schema._prefault)), delete o.schema._prefault, t.seen.get(e).schema;
}

function Rct(e) {
  return e.replace(/~/g, `~0`).replace(/\//g, `~1`);
}

function zct(e, t) {
  let n = e.seen.get(t);
  if (!n) throw Error(`Unprocessed schema. This is a bug in Zod.`);
  if (e.external && e.sharedDefsExtractedFor === e.external) return;
  let r = new Map();
  for (let t of e.seen.entries()) {
    let n = e.metadataRegistry.get(t[0])?.id;
    if (n) {
      let e = r.get(n);
      if (e && e !== t[0]) throw Error(`Duplicate schema id "${n}" detected during JSON Schema conversion. Two different schemas cannot share the same id when converted together.`);
      r.set(n, t[0]);
    }
  }
  let i = t => {
      let r = e.target === `draft-2020-12` ? `$defs` : `definitions`;
      if (e.external) {
        let n = e.external.registry.get(t[0])?.id,
          i = e.external.uri ?? (e => e);
        if (n) return {
          ref: i(n)
        };
        let a = t[1].defId ?? t[1].schema.id ?? `schema${e.counter++}`;
        return t[1].defId = a, {
          defId: a,
          ref: `${i(`__shared`)}#/${r}/${Rct(a)}`
        };
      }
      let i = `#/${r}/`;
      if (t[1] === n && !t[1].schema.id) return {
        ref: `#`
      };
      let a = t[1].schema.id ?? `__schema${e.counter++}`;
      return {
        defId: a,
        ref: i + Rct(a)
      };
    },
    a = e => {
      if (e[1].schema.$ref) return;
      let t = e[1],
        {
          ref: n,
          defId: r
        } = i(e);
      t.def = {
        ...t.schema
      }, r && (t.defId = r);
      let a = t.schema;
      for (let e in a) delete a[e];
      a.$ref = n;
    };
  if (e.cycles === `throw`) for (let t of e.seen.entries()) {
    let e = t[1];
    if (e.cycle) throw Error(`Cycle detected: #/${e.cycle?.join(`/`)}/<root>

Set the \`cycles\` parameter to \`"ref"\` to resolve cyclical schemas with defs.`);
  }
  for (let n of e.seen.entries()) {
    let r = n[1];
    if (t === n[0]) a(n);else {
      if (e.external) {
        let r = e.external.registry.get(n[0])?.id;
        if (t !== n[0] && r) {
          a(n);
          continue;
        }
      }
      (e.metadataRegistry.get(n[0])?.id || r.cycle || r.count > 1 && e.reused === `ref`) && a(n);
    }
  }
  e.external && (e.sharedDefsExtractedFor = e.external);
}

function Bct(e) {
  let t = e.anyOf;
  if (!Array.isArray(t) || t.length === 0 || e.type !== void 0) return;
  let n = [];
  for (let e of t) {
    if (!e || typeof e != `object`) return;
    Bct(e);
    let t = Object.keys(e);
    if (t.length !== 1 || t[0] !== `type`) return;
    let r = e.type;
    for (let e of Array.isArray(r) ? r : [r]) {
      if (typeof e != `string`) return;
      n.includes(e) || n.push(e);
    }
  }
  delete e.anyOf, e.type = n.length === 1 ? n[0] : n;
}

var Vct = new Set([`type`, `properties`, `required`, `additionalProperties`]);
var Hct = [`oneOf`, `anyOf`];
function Uct(e) {
  let t = e.additionalProperties;
  return t === void 0 || t === false || typeof t != `object` || !t ? null : Object.keys(t).length ? t : null;
}

function Wct(e) {
  let t = [];
  for (let n of e) {
    if (typeof n != `object` || n.type !== `object`) return null;
    for (let e in n) if (!Vct.has(e)) return null;
    t.push(n);
  }
  let n = {},
    r = new Set();
  for (let e of t) {
    for (let r in e.properties) {
      if (Object.prototype.hasOwnProperty.call(n, r)) continue;
      let e = [];
      for (let n of t) {
        let t = n.properties?.[r] ?? Uct(n);
        t != null && (e.some(e => JSON.stringify(e) === JSON.stringify(t)) || e.push(t));
      }
      v7(n, r, e.length === 1 ? e[0] : Wct(e) ?? {
        allOf: e
      });
    }
    for (let t of e.required ?? []) r.add(t);
  }
  let i = {
    type: `object`,
    properties: n
  };
  if (r.size && (i.required = [...r]), t.every(e => e.additionalProperties === false)) i.additionalProperties = false;else {
    let e = [];
    for (let n of t) {
      let t = Uct(n);
      t && !e.some(e => JSON.stringify(e) === JSON.stringify(t)) && e.push(t);
    }
    e.length === 1 ? i.additionalProperties = e[0] : e.length > 1 && (i.additionalProperties = {
      allOf: e
    });
  }
  return i;
}

function Gct(e) {
  let t = e.allOf;
  if (!Array.isArray(t) || t.length < 2) return;
  for (let t of Vct) if (t in e) return;
  let n = t.filter(e => Hct.some(t => Array.isArray(e[t]))),
    r = null;
  if (!n.length) r = Wct(t);else {
    let e = n[0],
      i = Hct.find(t => Array.isArray(e[t]));
    if (Object.keys(e).length !== 1) return;
    let a = t.filter(t => t !== e),
      o = e[i].map(e => Wct([...a, e]));
    if (o.some(e => !e)) return;
    r = {
      [i]: o
    };
  }
  r && (delete e.allOf, a9(e, r));
}

function Kct(e, t) {
  let n = e.seen.get(t);
  if (!n) throw Error(`Unprocessed schema. This is a bug in Zod.`);
  let r = t => {
    let n = e.seen.get(t);
    if (n.ref === null) return;
    let i = n.def ?? n.schema,
      a = {
        ...i
      },
      o = n.ref;
    if (n.ref = null, o) {
      r(o);
      let n = e.seen.get(o),
        s = n.schema;
      if (s.$ref && (e.target === `draft-07` || e.target === `draft-04` || e.target === `openapi-3.0`) ? (i.allOf = i.allOf ?? [], i.allOf.push(s)) : a9(i, s), a9(i, a), t._zod.parent === o) for (let e in i) e !== `$ref` && e !== `allOf` && (e in a || delete i[e]);
      if (s.$ref && n.def) for (let e in i) e !== `$ref` && e !== `allOf` && e in n.def && JSON.stringify(i[e]) === JSON.stringify(n.def[e]) && delete i[e];
    }
    let s = t._zod.parent;
    if (s && s !== o) {
      r(s);
      let t = e.seen.get(s);
      if (t?.schema.$ref && (i.$ref = t.schema.$ref, t.def)) for (let e in i) e !== `$ref` && e !== `allOf` && e in t.def && JSON.stringify(i[e]) === JSON.stringify(t.def[e]) && delete i[e];
    }
    e.override({
      zodSchema: t,
      jsonSchema: i,
      path: n.path ?? []
    });
  };
  if (!e.external || e.sharedEmitDoneFor !== e.external) {
    for (let t of [...e.seen.entries()].reverse()) r(t[0]);
    if (e.target !== `openapi-3.0`) for (let t of e.seen.entries()) Bct(t[1].def ?? t[1].schema);
    for (let t of e.deferred) t();
    if (e.intersections.length) {
      let t = new Map();
      for (let n of e.seen.values()) for (let e of [n.schema, n.def]) {
        let n = e?.allOf;
        if (!Array.isArray(n)) continue;
        let r = t.get(n);
        r ? r.push(e) : t.set(n, [e]);
      }
      for (let n of e.intersections) for (let e of t.get(n) ?? []) Gct(e);
    }
  }
  let i = {};
  if (e.target === `draft-2020-12` ? i.$schema = `https://json-schema.org/draft/2020-12/schema` : e.target === `draft-07` ? i.$schema = `http://json-schema.org/draft-07/schema#` : e.target === `draft-04` ? i.$schema = `http://json-schema.org/draft-04/schema#` : e.target, e.external?.uri) {
    let n = e.external.registry.get(t)?.id;
    if (!n) throw Error("Schema is missing an `id` property");
    i.$id = e.external.uri(n);
  }
  a9(i, n.defId ? n.schema : n.def ?? n.schema);
  let a = e.metadataRegistry.get(t)?.id;
  a !== void 0 && i.id === a && delete i.id;
  let o = e.external?.defs ?? {};
  if (!e.external || e.sharedEmitDoneFor !== e.external) for (let t of e.seen.entries()) {
    let e = t[1];
    e.def && e.defId && (e.def.id === e.defId && delete e.def.id, v7(o, e.defId, e.def));
  }
  e.external && (e.sharedEmitDoneFor = e.external), e.external || Object.keys(o).length > 0 && (e.target === `draft-2020-12` ? i.$defs = o : i.definitions = o);
  try {
    let n = JSON.parse(JSON.stringify(i));
    return Object.defineProperty(n, "~standard", {
      value: {
        ...t[`~standard`],
        jsonSchema: {
          input: l9(t, `input`, e.processors),
          output: l9(t, `output`, e.processors)
        }
      },
      enumerable: false,
      writable: false
    }), n;
  } catch {
    throw Error(`Error converting schema to JSON.`);
  }
}

function c9(e, t) {
  let n = t ?? {
    seen: new Set()
  };
  if (n.seen.has(e)) return false;
  n.seen.add(e);
  let r = e._zod.def;
  if (r.type === `transform`) return true;
  if (r.type === `array`) return c9(r.element, n);
  if (r.type === `set`) return c9(r.valueType, n);
  if (r.type === `lazy`) return c9(r.getter(), n);
  if (r.type === `promise` || r.type === `optional` || r.type === `nonoptional` || r.type === `nullable` || r.type === `readonly` || r.type === "default" || r.type === `prefault` || r.type === `catch`) return c9(r.innerType, n);
  if (r.type === `intersection`) return c9(r.left, n) || c9(r.right, n);
  if (r.type === `record` || r.type === `map`) return c9(r.keyType, n) || c9(r.valueType, n);
  if (r.type === `pipe`) return e._zod.traits.has(`$ZodCodec`) ? true : c9(r.in, n) || c9(r.out, n);
  if (r.type === `object`) {
    for (let e in r.shape) if (c9(r.shape[e], n)) return true;
    return false;
  }
  if (r.type === `union`) {
    for (let e of r.options) if (c9(e, n)) return true;
    return false;
  }
  if (r.type === `tuple`) {
    for (let e of r.items) if (c9(e, n)) return true;
    return !!(r.rest && c9(r.rest, n));
  }
  return false;
}

var qct = (e, t = {}) => n => {
  let r = Lct({
    ...n,
    processors: t
  });
  return s9(e, r), zct(r, e), Kct(r, e);
};
var l9 = (e, t, n = {}) => r => {
  let {
      libraryOptions: i,
      target: a
    } = r ?? {},
    o = Lct({
      ...(i ?? {}),
      target: a,
      io: t,
      processors: n
    });
  return s9(e, o), zct(o, e), Kct(o, e);
};
var u9 = (e, t, n) => {
  (e[t] === void 0 || n > e[t]) && (e[t] = n);
};
var d9 = (e, t, n) => {
  (e[t] === void 0 || n < e[t]) && (e[t] = n);
};
var Jct = (e, t) => {
  u9(e, `minimum`, t), d9(e, `maximum`, t);
};
var Yct = (e, t) => {
  e.multipleOf ??= [], e.multipleOf.includes(t) || e.multipleOf.push(t);
};
var Xct = (e, t) => {
  e.patterns ??= new Set(), e.patterns.add(t);
};
var Zct = (e, t) => {
  e.mime = e.mime ? e.mime.filter(e => t.includes(e)) : [...t];
};
var Qct = (e, t) => {
  e.format = t, t.includes(`int`) && (e.isInt = true);
};
var $ct = (e, t) => u9(e, `minimum`, t.minimum);
var elt = (e, t) => d9(e, `maximum`, t.maximum);
var tlt = e => (t, n) => {
  Qct(t, n.format);
  let [r, i] = e[n.format];
  u9(t, `minimum`, r), d9(t, `maximum`, i);
};
var nlt = {
  greater_than: (e, t) => u9(e, t.inclusive ? `minimum` : `exclusiveMinimum`, t.value),
  less_than: (e, t) => d9(e, t.inclusive ? `maximum` : `exclusiveMaximum`, t.value),
  multiple_of: (e, t) => Yct(e, t.value),
  number_format: tlt(Lrt),
  bigint_format: tlt(Rrt),
  min_length: $ct,
  max_length: elt,
  length_equals: (e, t) => Jct(e, t.length),
  min_size: $ct,
  max_size: elt,
  size_equals: (e, t) => Jct(e, t.size),
  string_format: (e, t) => {
    Qct(e, t.format), t.pattern && Xct(e, t.pattern), (t.format === `base64` || t.format === `base64url`) && (e.contentEncoding = t.format), (t.local || t.precision === -1) && (e.laxFormat = true);
  },
  mime_type: (e, t) => Zct(e, t.mime)
};
function f9(e) {
  let t = {},
    n = e._zod.def,
    r = e._zod.traits.has(`$ZodCheck`) ? [e, ...(n.checks ?? [])] : n.checks ?? [];
  for (let e of r) nlt[e._zod.def.check]?.(t, e._zod.def);
  let i = e._zod.bag;
  i.minimum !== void 0 && u9(t, `minimum`, i.minimum), i.exclusiveMinimum !== void 0 && u9(t, `exclusiveMinimum`, i.exclusiveMinimum), i.maximum !== void 0 && d9(t, `maximum`, i.maximum), i.exclusiveMaximum !== void 0 && d9(t, `exclusiveMaximum`, i.exclusiveMaximum), i.multipleOf !== void 0 && Yct(t, i.multipleOf), i.format !== void 0 && (t.format ??= i.format, i.format.includes(`int`) && (t.isInt = true)), i.mime && Zct(t, i.mime);
  for (let e of i.patterns ?? []) Xct(t, e);
  return t;
}

var rlt = {
  guid: `uuid`,
  url: `uri`,
  datetime: `date-time`,
  json_string: `json-string`,
  regex: ``
};
var ilt = new Map([[bot, aat], [Sot, oat]]);
var alt = e => ilt.get(e) ?? e;
var olt = (e, t, n, r) => {
  let i = n;
  i.type = `string`;
  let {
    minimum: a,
    maximum: o,
    format: s,
    patterns: c,
    contentEncoding: l,
    laxFormat: u
  } = f9(e);
  if (typeof a == `number` && (i.minLength = a), typeof o == `number` && (i.maxLength = o), s && (i.format = rlt[s] ?? s, i.format === `` && delete i.format, (s === `time` || u) && delete i.format), l && (i.contentEncoding = l), c && c.size > 0) {
    let e = [...c].map(alt);
    e.length === 1 ? i.pattern = e[0].source : e.length > 1 && (i.allOf = [...e.map(e => ({
      ...(t.target === `draft-07` || t.target === `draft-04` || t.target === `openapi-3.0` ? {
        type: `string`
      } : {}),
      pattern: e.source
    }))]);
  }
};
var slt = (e, t, n, r) => {
  let i = n,
    {
      minimum: a,
      maximum: o,
      multipleOf: s,
      exclusiveMaximum: c,
      exclusiveMinimum: l,
      isInt: u
    } = f9(e);
  i.type = u ? `integer` : `number`;
  let d = typeof l == `number` && l >= (a ?? -1 / 0),
    f = typeof c == `number` && c <= (o ?? 1 / 0),
    p = t.target === `draft-04` || t.target === `openapi-3.0`;
  if (d ? p ? (i.minimum = l, i.exclusiveMinimum = true) : i.exclusiveMinimum = l : typeof a == `number` && (i.minimum = a), f ? p ? (i.maximum = c, i.exclusiveMaximum = true) : i.exclusiveMaximum = c : typeof o == `number` && (i.maximum = o), s) {
    let n = new Set();
    for (let a of s) Number.isFinite(a) && a !== 0 ? n.add(Math.abs(a)) : o9(e, t, i, r, `A multipleOf divisor of ${a} cannot be represented in JSON Schema`);
    let [a, ...o] = n;
    a !== void 0 && (i.multipleOf = a), o.length && (i.allOf = [...(i.allOf ?? []), ...o.map(e => ({
      multipleOf: e
    }))]);
  }
};
var clt = (e, t, n, r) => {
  n.type = `boolean`;
};
var llt = (e, t, n, r) => {
  t.target === `openapi-3.0` ? (n.type = `string`, n.nullable = true, n.enum = [null]) : n.type = `null`;
};
var ult = (e, t, n, r) => {
  o9(e, t, n, r, `Undefined cannot be represented in JSON Schema`);
};
var dlt = (e, t, n, r) => {
  n.not = {};
};
var flt = (e, t, n, r) => {
  o9(e, t, n, r, `Date cannot be represented in JSON Schema`);
};
var plt = (e, t, n, r) => {
  let i = vrt(e._zod.def.entries);
  i.length === 0 ? n.not = {} : (i.every(e => typeof e == `number`) && (n.type = `number`), i.every(e => typeof e == `string`) && (n.type = `string`), n.enum = i);
};
var mlt = (e, t, n, r) => {
  let i = e._zod.def;
  if (i.values.length === 0) {
    n.not = {};
    return;
  }
  let a = [];
  for (let o of i.values) if (o === void 0) {
    if (o9(e, t, n, r, "Literal `undefined` cannot be represented in JSON Schema")) return;
  } else if (typeof o == `bigint`) {
    if (o9(e, t, n, r, `BigInt literals cannot be represented in JSON Schema`)) return;
    a.push(Number(o));
  } else a.push(o);
  if (a.length !== 0) {
    if (a.length === 1) {
      let e = a[0];
      n.type = e === null ? `null` : typeof e, t.target === `draft-04` || t.target === `openapi-3.0` ? n.enum = [e] : n.const = e;
    } else a.every(e => typeof e == `number`) && (n.type = `number`), a.every(e => typeof e == `string`) && (n.type = `string`), a.every(e => typeof e == `boolean`) && (n.type = `boolean`), a.every(e => e === null) && (n.type = `null`), n.enum = a;
  }
};
var hlt = (e, t, n, r) => {
  o9(e, t, n, r, `Custom types cannot be represented in JSON Schema`);
};
var glt = (e, t, n, r) => {
  o9(e, t, n, r, `Transforms cannot be represented in JSON Schema`);
};
var _lt = (e, t, n, r) => {
  let i = n,
    a = e._zod.def,
    {
      minimum: o,
      maximum: s
    } = f9(e);
  typeof o == `number` && (i.minItems = o), typeof s == `number` && (i.maxItems = s), i.type = `array`, i.items = s9(a.element, t, {
    ...r,
    path: [...r.path, `items`]
  });
};
function p9(e) {
  let t = e._zod.def;
  return t.type === `pipe` && t.in._zod.traits.has(`$ZodTransform`) ? p9(t.out) : t.type === `catch` ? p9(t.innerType) : e._zod.optin;
}

var vlt = (e, t, n, r) => {
  let i = n,
    a = e._zod.def,
    o = a.shape;
  if (Object.getOwnPropertySymbols(o).length && o9(e, t, i, r, `Symbol keys cannot be represented in JSON Schema`)) return;
  i.type = `object`, i.properties = {};
  for (let e in o) v7(i.properties, e, s9(o[e], t, {
    ...r,
    path: [...r.path, `properties`, e]
  }));
  let s = [];
  for (let e of Object.keys(o)) {
    let n = a.shape[e];
    (t.io === `input` ? p9(n) === void 0 : n._zod.optout === void 0) && s.push(e);
  }
  s.length > 0 && (i.required = s), a.catchall?._zod.def.type === `never` ? i.additionalProperties = false : a.catchall ? a.catchall && (i.additionalProperties = s9(a.catchall, t, {
    ...r,
    path: [...r.path, `additionalProperties`]
  })) : t.io === `output` && (i.additionalProperties = false);
};
var ylt = (e, t, n, r) => {
  let i = e._zod.def,
    a = i.inclusive === false,
    o = i.options.map((e, n) => s9(e, t, {
      ...r,
      path: [...r.path, a ? `oneOf` : `anyOf`, n]
    }));
  a ? n.oneOf = o : n.anyOf = o;
};
var blt = (e, t, n, r) => {
  let i = e._zod.def,
    a = s9(i.left, t, {
      ...r,
      path: [...r.path, `allOf`, 0]
    }),
    o = s9(i.right, t, {
      ...r,
      path: [...r.path, `allOf`, 1]
    }),
    s = e => `allOf` in e && Object.keys(e).length === 1,
    c = [...(s(a) ? a.allOf : [a]), ...(s(o) ? o.allOf : [o])];
  n.allOf = c, t.intersections.push(c);
};
function xlt(e, t, n) {
  if (t.$ref) {
    if (n.has(t)) return t;
    n.add(t);
    let r = e.get(t)?.def;
    if (!r) return t;
    let i = xlt(e, r, n);
    return i === r ? t : i;
  }
  for (let r of [`anyOf`, `oneOf`]) {
    let i = t[r];
    if (!Array.isArray(i)) continue;
    let a = i.map(t => xlt(e, t, n));
    a.some((e, t) => e !== i[t]) && (t = {
      ...t,
      [r]: a
    });
  }
  let r = Array.isArray(t.type) ? t.type : [t.type],
    i = !r.includes(`string`) && r.some(e => e === `number` || e === `integer`),
    a = t.enum ?? (t.const === void 0 ? void 0 : [t.const]);
  if (!i && !a?.some(e => typeof e == `number`)) return t;
  let {
    minimum: o,
    maximum: s,
    exclusiveMinimum: c,
    exclusiveMaximum: l,
    multipleOf: u,
    format: d,
    id: f,
    ...p
  } = t;
  return p.enum ? p.enum = p.enum.map(e => typeof e == `number` ? String(e) : e) : typeof p.const == `number` && (p.const = String(p.const)), i && (p.type = `string`, a || (p.pattern = (r.includes(`number`) ? _at : gat).source)), p;
}

var Slt = new WeakMap();
function Clt(e) {
  let t = new Map();
  for (let n of e.seen.values()) n.def && !t.has(n.schema) && t.set(n.schema, n);
  let n = new Map();
  for (let r of Slt.get(e) ?? []) {
    let i = e.seen.get(r),
      a = (i?.def ?? i?.schema)?.propertyNames;
    if (!a || a === true || n.has(a)) continue;
    let o = xlt(t, a, new Set());
    o !== a && n.set(a, o);
  }
  if (n.size) for (let t of e.seen.values()) for (let e of [t.schema, t.def]) {
    let t = e && n.get(e.propertyNames);
    t && (e.propertyNames = t);
  }
}

var wlt = (e, t, n, r) => {
  let i = n,
    a = e._zod.def;
  i.type = `object`;
  let o = a.keyType,
    s = f9(o).patterns;
  if (a.mode === `loose` && s && s.size > 0) {
    let e = s9(a.valueType, t, {
      ...r,
      path: [...r.path, `patternProperties`, `*`]
    });
    i.patternProperties = {};
    for (let t of s) v7(i.patternProperties, alt(t).source, e);
  } else {
    if (t.target === `draft-07` || t.target === `draft-2020-12`) {
      i.propertyNames = s9(a.keyType, t, {
        ...r,
        path: [...r.path, `propertyNames`]
      });
      let n = Slt.get(t);
      n || (n = [], Slt.set(t, n), t.deferred.push(() => Clt(t))), n.push(e);
    }
    i.additionalProperties = s9(a.valueType, t, {
      ...r,
      path: [...r.path, `additionalProperties`]
    });
  }
  let c = o._zod.values,
    l = t.io === `input` && p9(a.valueType) !== void 0;
  if (c && !a.partial && !l) {
    let e = [...c].filter(e => typeof e == `string` || typeof e == `number`);
    e.length > 0 && (i.required = e.map(String));
  }
};
var Tlt = (e, t, n, r) => {
  let i = e._zod.def,
    a = s9(i.innerType, t, r),
    o = t.seen.get(e);
  t.target === `openapi-3.0` ? (o.ref = i.innerType, n.nullable = true) : n.anyOf = [a, {
    type: `null`
  }];
};
var Elt = (e, t, n, r) => {
  let i = e._zod.def;
  s9(i.innerType, t, r);
  let a = t.seen.get(e);
  a.ref = i.innerType;
};
var Dlt = Symbol();
function Olt(e, t, n, r, i) {
  let a = false,
    o = JSON.stringify(e, (e, t) => typeof t == `bigint` ? (a = true, null) : t);
  return a ? (o9(t, n, r, i, `BigInt defaults cannot be represented in JSON Schema`), Dlt) : JSON.parse(o);
}

var klt = (e, t, n, r) => {
  let i = e._zod.def;
  s9(i.innerType, t, r);
  let a = t.seen.get(e);
  a.ref = i.innerType;
  let o = Olt(i.defaultValue, e, t, n, r);
  o !== Dlt && (n.default = o);
};
var Alt = (e, t, n, r) => {
  let i = e._zod.def;
  s9(i.innerType, t, r);
  let a = t.seen.get(e);
  if (a.ref = i.innerType, t.io !== `input`) return;
  let o = Olt(i.defaultValue, e, t, n, r);
  o !== Dlt && (n._prefault = o);
};
var jlt = (e, t, n, r) => {
  let i = e._zod.def;
  s9(i.innerType, t, r);
  let a = t.seen.get(e);
  a.ref = i.innerType;
  let o;
  try {
    o = i.catchValue(void 0);
  } catch {
    o9(e, t, n, r, `Dynamic catch values are not supported in JSON Schema`);
    return;
  }
  n.default = o;
};
var Mlt = (e, t, n, r) => {
  let i = e._zod.def,
    a = i.in._zod.traits.has(`$ZodTransform`),
    o = t.io === `input` ? a ? i.out : i.in : i.out;
  s9(o, t, r);
  let s = t.seen.get(e);
  s.ref = o;
};
var Nlt = (e, t, n, r) => {
  let i = e._zod.def;
  s9(i.innerType, t, r);
  let a = t.seen.get(e);
  a.ref = i.innerType, n.readOnly = true;
};
var Plt = (e, t, n, r) => {
  let i = e._zod.def;
  s9(i.innerType, t, r);
  let a = t.seen.get(e);
  a.ref = i.innerType;
};
var Flt = new WeakSet([Object.prototype, Error.prototype]);
function m9(e, t, n) {
  Object.defineProperty(e, t, {
    configurable: true,
    enumerable: false,
    get() {
      let e = n(this);
      return Object.defineProperty(this, t, {
        value: e,
        configurable: true,
        writable: true
      }), e;
    },
    set(e) {
      Object.defineProperty(this, t, {
        value: e,
        configurable: true,
        writable: true
      });
    }
  });
}

var h9 = I7(`ZodError`, (e, t) => {
  bit.init(e, t), e.name = `ZodError`;
  let n = Object.getPrototypeOf(e);
  Flt.has(n) || (Flt.add(n), m9(n, `format`, e => t => Cit(e, t)), m9(n, `flatten`, e => t => Sit(e, t)), m9(n, `addIssue`, e => t => {
    e.issues.push(t), e.message = JSON.stringify(e.issues, brt, 2);
  }), m9(n, `addIssues`, e => t => {
    e.issues.push(...t), e.message = JSON.stringify(e.issues, brt, 2);
  }), Object.defineProperty(n, "isEmpty", {
    configurable: true,
    enumerable: false,
    get() {
      return this.issues.length === 0;
    }
  }));
}, void 0, {
  Parent: Error
});
var Ilt = wit(h9);
var Llt = Tit(h9);
var Rlt = Eit(h9);
var zlt = Oit(h9);
var Blt = Pit(h9);
var Vlt = Fit(h9);
var Hlt = Iit(h9);
var Ult = Lit(h9);
var Wlt = Rit(h9);
var Glt = zit(h9);
var Klt = Bit(h9);
var qlt = Vit(h9);
function Jlt() {
  R7.localeError || z7(Ast());
}

function g9() {
  R7.memoizer || z7({
    memoizer: Dst()
  });
}

var _9 = I7(`ZodType`, (e, t) => (Jlt(), W7.init(e, t), e.def = t, e.type = t.type, e), {
  check(...e) {
    let t = this.def;
    return this.clone(x7(t, {
      checks: [...(t.checks ?? []), ...e.map(e => typeof e == `function` ? {
        _zod: {
          check: e,
          def: {
            check: `custom`
          },
          onattach: []
        }
      } : e)]
    }), {
      parent: true
    });
  },
  with(...e) {
    return this.check(...e);
  },
  clone(e, t) {
    return T7(this, e, t);
  },
  brand() {
    return this;
  },
  register(e, t) {
    return e.add(this, t), this;
  },
  refine(e, t) {
    return this.check(cdt(e, t));
  },
  superRefine(e, t) {
    return this.check(ldt(e, t));
  },
  overwrite(e) {
    return this.check(i9(e));
  },
  optional() {
    return Wut(this);
  },
  exactOptional() {
    return Kut(this);
  },
  nullable() {
    return Jut(this);
  },
  nullish() {
    return Wut(Jut(this));
  },
  nonoptional(e) {
    return edt(this, e);
  },
  array() {
    return O9(this);
  },
  or(e) {
    return A9([this, e]);
  },
  and(e) {
    return Lut(this, e);
  },
  transform(e) {
    return idt(this, Hut(e));
  },
  default(e) {
    return Xut(this, e);
  },
  prefault(e) {
    return Qut(this, e);
  },
  catch(e) {
    return ndt(this, e);
  },
  pipe(e) {
    return idt(this, e);
  },
  readonly() {
    return odt(this);
  },
  describe(e) {
    let t = this.clone();
    return e9.add(t, {
      description: e
    }), t;
  },
  meta(...e) {
    if (e.length === 0) return e9.get(this);
    let t = this.clone();
    return e9.add(t, e[0]), t;
  },
  isOptional() {
    return this.safeParse(void 0).success;
  },
  isNullable() {
    return this.safeParse(null).success;
  },
  apply(e, ...t) {
    return t.length === 0 ? e(this) : e(this, ...t);
  },
  get "~standard"() {
    return tit(this, `~standard`, {
      ...Hat(this),
      jsonSchema: {
        input: l9(this, `input`),
        output: l9(this, `output`)
      }
    });
  },
  set "~standard"(e) {
    N7(this, `~standard`, e);
  },
  parse: function e(t, n) {
    return Ilt(this, t, n, {
      callee: e
    });
  },
  parseAsync: async function e(t, n) {
    return await Llt(this, t, n, {
      callee: e
    });
  },
  safeParse(e, t) {
    return Rlt(this, e, t);
  },
  async safeParseAsync(e, t) {
    return zlt(this, e, t);
  },
  get spa() {
    return this?.safeParseAsync;
  },
  set spa(e) {
    N7(this, `spa`, e);
  },
  validate(e, t) {
    return jit(this, e, t);
  },
  validateAsync(e, t) {
    return Nit(this, e, t);
  },
  encode: function e(t, n) {
    return Blt(this, t, n, {
      callee: e
    });
  },
  decode: function e(t, n) {
    return Vlt(this, t, n, {
      callee: e
    });
  },
  encodeAsync: async function e(t, n) {
    return await Hlt(this, t, n, {
      callee: e
    });
  },
  decodeAsync: async function e(t, n) {
    return await Ult(this, t, n, {
      callee: e
    });
  },
  safeEncode(e, t) {
    return Wlt(this, e, t);
  },
  safeDecode(e, t) {
    return Glt(this, e, t);
  },
  async safeEncodeAsync(e, t) {
    return Klt(this, e, t);
  },
  async safeDecodeAsync(e, t) {
    return qlt(this, e, t);
  },
  toJSONSchema(e) {
    return qct(this, {})(e);
  },
  get description() {
    return e9.get(this)?.description;
  },
  get _def() {
    return this._zod.def;
  }
});
var Ylt = I7(`_ZodString`, (e, t) => {
  Uat.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => olt(e, t, n, r);
}, nit({
  format: e => f9(e).format ?? null,
  minLength: e => f9(e).minimum ?? null,
  maxLength: e => f9(e).maximum ?? null
}, {
  regex(...e) {
    return this.check(Sct(...e));
  },
  includes(...e) {
    return this.check(Tct(...e));
  },
  startsWith(...e) {
    return this.check(Ect(...e));
  },
  endsWith(...e) {
    return this.check(Dct(...e));
  },
  min(...e) {
    return this.check(r9(...e));
  },
  max(...e) {
    return this.check(bct(...e));
  },
  length(...e) {
    return this.check(xct(...e));
  },
  nonempty(...e) {
    return this.check(r9(1, ...e));
  },
  lowercase(e) {
    return this.check(Cct(e));
  },
  uppercase(e) {
    return this.check(wct(e));
  },
  trim() {
    return this.check(kct());
  },
  normalize(...e) {
    return this.check(Oct(...e));
  },
  toLowerCase() {
    return this.check(Act());
  },
  toUpperCase() {
    return this.check(jct());
  },
  slugify() {
    return this.check(Mct());
  }
}));
var Xlt = I7(`ZodString`, (e, t) => {
  Uat.init(e, t), Ylt.init(e, t);
}, {
  email(e) {
    return this.check(Ist(tut, e));
  },
  url(e) {
    return this.check(Hst(rut, e));
  },
  jwt(e) {
    return this.check(rct(vut, e));
  },
  emoji(e) {
    return this.check(Ust(iut, e));
  },
  guid(e) {
    return this.check(Lst(nut, e));
  },
  uuid(e) {
    return this.check(Rst(x9, e));
  },
  uuidv4(e) {
    return this.check(zst(x9, e));
  },
  uuidv6(e) {
    return this.check(Bst(x9, e));
  },
  uuidv7(e) {
    return this.check(Vst(x9, e));
  },
  nanoid(e) {
    return this.check(Wst(aut, e));
  },
  cuid(e) {
    return this.check(Gst(out, e));
  },
  cuid2(e) {
    return this.check(Kst(sut, e));
  },
  ulid(e) {
    return this.check(qst(cut, e));
  },
  base64(e) {
    return this.check(ect(hut, e));
  },
  base64url(e) {
    return this.check(tct(gut, e));
  },
  xid(e) {
    return this.check(Jst(lut, e));
  },
  ksuid(e) {
    return this.check(Yst(uut, e));
  },
  ipv4(e) {
    return this.check(Xst(dut, e));
  },
  ipv6(e) {
    return this.check(Zst(fut, e));
  },
  cidrv4(e) {
    return this.check(Qst(put, e));
  },
  cidrv6(e) {
    return this.check($st(mut, e));
  },
  e164(e) {
    return this.check(nct(_ut, e));
  },
  datetime(e) {
    return this.check(ict(Zlt, e));
  },
  date(e) {
    return this.check(act(Qlt, e));
  },
  time(e) {
    return this.check(oct($lt, e));
  },
  duration(e) {
    return this.check(sct(eut, e));
  }
});
function v9(e) {
  return Fst(Xlt, e);
}

var y9 = I7(`ZodStringFormat`, (e, t) => {
  G7.init(e, t), Ylt.init(e, t);
});
var Zlt = I7(`ZodISODateTime`, (e, t) => {
  cot.init(e, t), y9.init(e, t);
});
var Qlt = I7(`ZodISODate`, (e, t) => {
  lot.init(e, t), y9.init(e, t);
});
var $lt = I7(`ZodISOTime`, (e, t) => {
  uot.init(e, t), y9.init(e, t);
});
var eut = I7(`ZodISODuration`, (e, t) => {
  dot.init(e, t), y9.init(e, t);
});
var tut = I7(`ZodEmail`, (e, t) => {
  Kat.init(e, t), y9.init(e, t);
});
function b9(e) {
  return Ist(tut, e);
}

var nut = I7(`ZodGUID`, (e, t) => {
  Wat.init(e, t), y9.init(e, t);
});
var x9 = I7(`ZodUUID`, (e, t) => {
  Gat.init(e, t), y9.init(e, t);
});
function S9(e) {
  return Rst(x9, e);
}

var rut = I7(`ZodURL`, (e, t) => {
  eot.init(e, t), y9.init(e, t);
});
function C9(e) {
  return Hst(rut, e);
}

var iut = I7(`ZodEmoji`, (e, t) => {
  tot.init(e, t), y9.init(e, t);
});
var aut = I7(`ZodNanoID`, (e, t) => {
  not.init(e, t), y9.init(e, t);
});
var out = I7(`ZodCUID`, (e, t) => {
  rot.init(e, t), y9.init(e, t);
});
var sut = I7(`ZodCUID2`, (e, t) => {
  iot.init(e, t), y9.init(e, t);
});
var cut = I7(`ZodULID`, (e, t) => {
  aot.init(e, t), y9.init(e, t);
});
var lut = I7(`ZodXID`, (e, t) => {
  oot.init(e, t), y9.init(e, t);
});
var uut = I7(`ZodKSUID`, (e, t) => {
  sot.init(e, t), y9.init(e, t);
});
var dut = I7(`ZodIPv4`, (e, t) => {
  fot.init(e, t), y9.init(e, t);
});
var fut = I7(`ZodIPv6`, (e, t) => {
  hot.init(e, t), y9.init(e, t);
});
var put = I7(`ZodCIDRv4`, (e, t) => {
  got.init(e, t), y9.init(e, t);
});
var mut = I7(`ZodCIDRv6`, (e, t) => {
  vot.init(e, t), y9.init(e, t);
});
var hut = I7(`ZodBase64`, (e, t) => {
  xot.init(e, t), y9.init(e, t);
});
var gut = I7(`ZodBase64URL`, (e, t) => {
  wot.init(e, t), y9.init(e, t);
});
var _ut = I7(`ZodE164`, (e, t) => {
  Tot.init(e, t), y9.init(e, t);
});
var vut = I7(`ZodJWT`, (e, t) => {
  Dot.init(e, t), y9.init(e, t);
});
var yut = I7(`ZodNumber`, (e, t) => {
  Oot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => slt(e, t, n, r), e.isFinite = true;
}, nit({
  minValue: e => {
    let {
      minimum: t,
      exclusiveMinimum: n
    } = f9(e);
    return Math.max(t ?? -1 / 0, n ?? -1 / 0);
  },
  maxValue: e => {
    let {
      maximum: t,
      exclusiveMaximum: n
    } = f9(e);
    return Math.min(t ?? 1 / 0, n ?? 1 / 0);
  },
  isInt: e => {
    let {
      isInt: t,
      multipleOf: n
    } = f9(e);
    return !!t || !!n?.some(Number.isSafeInteger);
  },
  format: e => f9(e).format ?? null
}, {
  gt(e, t) {
    return this.check(vct(e, t));
  },
  gte(e, t) {
    return this.check(n9(e, t));
  },
  min(e, t) {
    return this.check(n9(e, t));
  },
  lt(e, t) {
    return this.check(_ct(e, t));
  },
  lte(e, t) {
    return this.check(t9(e, t));
  },
  max(e, t) {
    return this.check(t9(e, t));
  },
  int(e) {
    return this.check(xut(e));
  },
  safe(e) {
    return this.check(xut(e));
  },
  positive(e) {
    return this.check(vct(0, e));
  },
  nonnegative(e) {
    return this.check(n9(0, e));
  },
  negative(e) {
    return this.check(_ct(0, e));
  },
  nonpositive(e) {
    return this.check(t9(0, e));
  },
  multipleOf(e, t) {
    return this.check(yct(e, t));
  },
  step(e, t) {
    return this.check(yct(e, t));
  },
  finite() {
    return this;
  }
}));
function w9(e) {
  return cct(yut, e);
}

var but = I7(`ZodNumberFormat`, (e, t) => {
  kot.init(e, t), yut.init(e, t);
});
function xut(e) {
  return uct(but, e);
}

var Sut = I7(`ZodBoolean`, (e, t) => {
  Aot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => clt(e, t, n, r);
});
function T9(e) {
  return dct(Sut, e);
}

var Cut = I7(`ZodUndefined`, (e, t) => {
  jot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => ult(e, t, n, r);
});
function E9(e) {
  return fct(Cut, e);
}

var wut = I7(`ZodNull`, (e, t) => {
  Mot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => llt(e, t, n, r);
});
function Tut(e) {
  return pct(wut, e);
}

var Eut = I7(`ZodUnknown`, (e, t) => {
  Not.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (e, t, n) => void 0;
});
function D9() {
  return mct(Eut);
}

var Dut = I7(`ZodNever`, (e, t) => {
  Pot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => dlt(e, t, n, r);
});
function Out(e) {
  return hct(Dut, e);
}

var kut = I7(`ZodDate`, (e, t) => {
  Fot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => flt(e, t, n, r), e.min = (t, n) => e.check(n9(t, n)), e.max = (t, n) => e.check(t9(t, n));
}, nit({
  minDate: e => {
    let {
      minimum: t
    } = f9(e);
    return t ? new Date(t) : null;
  },
  maxDate: e => {
    let {
      maximum: t
    } = f9(e);
    return t ? new Date(t) : null;
  }
}, {}));
function Aut(e) {
  return gct(kut, e);
}

var jut = I7(`ZodArray`, (e, t) => {
  g9(), zot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => _lt(e, t, n, r), e.element = t.element;
}, {
  min(e, t) {
    return this.check(r9(e, t));
  },
  nonempty(e) {
    return this.check(r9(1, e));
  },
  max(e, t) {
    return this.check(bct(e, t));
  },
  length(e, t) {
    return this.check(xct(e, t));
  },
  unwrap() {
    return this.element;
  }
});
function O9(e, t) {
  return Nct(jut, e, t);
}

var Mut = I7(`ZodObject`, (e, t) => {
  g9(), Wot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => vlt(e, t, n, r), sit(e, `shape`, e => e._zod.def.shape, false);
}, {
  keyof() {
    return N9(Object.keys(this._zod.def.shape));
  },
  catchall(e) {
    return this.clone(x7(this._zod.def, {
      catchall: e
    }));
  },
  passthrough() {
    return this.clone(x7(this._zod.def, {
      catchall: D9()
    }));
  },
  loose() {
    return this.clone(x7(this._zod.def, {
      catchall: D9()
    }));
  },
  strict() {
    return this.clone(x7(this._zod.def, {
      catchall: Out()
    }));
  },
  strip() {
    return this.clone(x7(this._zod.def, {
      catchall: void 0
    }));
  },
  extend(e) {
    return Vrt(this, e);
  },
  safeExtend(e) {
    return Urt(this, e);
  },
  merge(e) {
    return Wrt(this, e);
  },
  pick(e) {
    return zrt(this, e);
  },
  omit(e) {
    return Brt(this, e);
  },
  partial(...e) {
    return Grt(Uut, this, e[0]);
  },
  exactPartial(...e) {
    return Grt(Gut, this, e[0], `exactPartial`);
  },
  required(...e) {
    return Krt($ut, this, e[0]);
  }
});
function k9(e, t) {
  return new Mut({
    type: `object`,
    shape: e ?? {},
    ...E7(t)
  });
}

function Nut(e, t) {
  return new Mut({
    type: `object`,
    shape: e,
    catchall: Out(),
    ...E7(t)
  });
}

var Put = I7(`ZodUnion`, (e, t) => {
  Kot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => ylt(e, t, n, r), e.options = t.options;
});
function A9(e, t) {
  return new Put({
    type: `union`,
    options: e,
    ...E7(t)
  });
}

var Fut = I7(`ZodDiscriminatedUnion`, (e, t) => {
  Put.init(e, t), Jot.init(e, t);
});
function j9(e, t, n) {
  return new Fut({
    type: `union`,
    options: t,
    discriminator: e,
    ...E7(n)
  });
}

var Iut = I7(`ZodIntersection`, (e, t) => {
  Yot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => blt(e, t, n, r);
});
function Lut(e, t) {
  return new Iut({
    type: `intersection`,
    left: e,
    right: t
  });
}

var Rut = I7(`ZodRecord`, (e, t) => {
  g9(), Qot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => wlt(e, t, n, r), e.keyType = t.keyType, e.valueType = t.valueType;
});
function M9(e, t, n) {
  return !t || !t._zod ? new Rut({
    type: `record`,
    keyType: v9(),
    valueType: e,
    ...E7(t)
  }) : new Rut({
    type: `record`,
    keyType: e,
    valueType: t,
    ...E7(n)
  });
}

var zut = I7(`ZodEnum`, (e, t) => {
  $ot.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => plt(e, t, n, r), e.enum = t.entries, e.options = [...e._zod.values];
  let n = new Set(Object.keys(t.entries));
  e.extract = (e, r) => {
    let i = {};
    for (let r of e) if (n.has(r)) i[r] = t.entries[r];else throw Error(`Key ${r} not found in enum`);
    return new zut({
      ...t,
      checks: [],
      ...E7(r),
      entries: i
    });
  }, e.exclude = (e, r) => {
    let i = {
      ...t.entries
    };
    for (let t of e) if (n.has(t)) delete i[t];else throw Error(`Key ${t} not found in enum`);
    return new zut({
      ...t,
      checks: [],
      ...E7(r),
      entries: i
    });
  };
});
function N9(e, t) {
  return new zut({
    type: `enum`,
    entries: Array.isArray(e) ? Object.fromEntries(e.map(e => [e, e])) : e,
    ...E7(t)
  });
}

var But = I7(`ZodLiteral`, (e, t) => {
  est.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => mlt(e, t, n, r), e.values = new Set(t.values), Object.defineProperty(e, "value", {
    get() {
      if (t.values.length > 1) throw Error("This schema contains multiple valid literal values. Use `.values` instead.");
      return t.values[0];
    }
  });
});
function P9(e, t) {
  return new But({
    type: `literal`,
    values: Array.isArray(e) ? e : [e],
    ...E7(t)
  });
}

var Vut = I7(`ZodTransform`, (e, t) => {
  g9(), tst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => glt(e, t, n, r), e._zod.parse = (n, r) => {
    if (r.direction === `backward`) throw new mit(e.constructor.name);
    n.addIssue = r => {
      if (typeof r == `string`) n.issues.push(M7(r, n.value, t));else {
        let t = r;
        t.fatal && (t.continue = false), t.code ??= `custom`, `input` in t || (t.input = n.value), t.inst ??= e, n.issues.push(M7(t));
      }
    };
    let i = t.transform(n.value, n);
    return i instanceof Promise ? i.then(e => (n.value = e, n)) : (n.value = i, n);
  };
});
function Hut(e) {
  return new Vut({
    type: `transform`,
    transform: e
  });
}

var Uut = I7(`ZodOptional`, (e, t) => {
  rst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Plt(e, t, n, r), e.unwrap = () => e._zod.def.innerType;
});
function Wut(e) {
  return new Uut({
    type: `optional`,
    innerType: e
  });
}

var Gut = I7(`ZodExactOptional`, (e, t) => {
  ist.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Plt(e, t, n, r), e.unwrap = () => e._zod.def.innerType;
});
function Kut(e) {
  return new Gut({
    type: `optional`,
    innerType: e
  });
}

var qut = I7(`ZodNullable`, (e, t) => {
  ast.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Tlt(e, t, n, r), e.unwrap = () => e._zod.def.innerType;
});
function Jut(e) {
  return new qut({
    type: `nullable`,
    innerType: e
  });
}

var Yut = I7(`ZodDefault`, (e, t) => {
  ost.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => klt(e, t, n, r), e.unwrap = () => e._zod.def.innerType, e.removeDefault = e.unwrap;
});
function Xut(e, t) {
  return new Yut({
    type: `default`,
    innerType: e,
    get defaultValue() {
      return typeof t == `function` ? t() : Nrt(t);
    }
  });
}

var Zut = I7(`ZodPrefault`, (e, t) => {
  cst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Alt(e, t, n, r), e.unwrap = () => e._zod.def.innerType;
});
function Qut(e, t) {
  return new Zut({
    type: `prefault`,
    innerType: e,
    get defaultValue() {
      return typeof t == `function` ? t() : Nrt(t);
    }
  });
}

var $ut = I7(`ZodNonOptional`, (e, t) => {
  lst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Elt(e, t, n, r), e.unwrap = () => e._zod.def.innerType;
});
function edt(e, t) {
  return new $ut({
    type: `nonoptional`,
    innerType: e,
    ...E7(t)
  });
}

var tdt = I7(`ZodCatch`, (e, t) => {
  fst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => jlt(e, t, n, r), e.unwrap = () => e._zod.def.innerType, e.removeCatch = e.unwrap;
});
function ndt(e, t) {
  return new tdt({
    type: `catch`,
    innerType: e,
    catchValue: typeof t == `function` ? t : lit(t)
  });
}

var rdt = I7(`ZodPipe`, (e, t) => {
  pst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Mlt(e, t, n, r), e.in = t.in, e.out = t.out;
});
function idt(e, t) {
  return new rdt({
    type: `pipe`,
    in: e,
    out: t
  });
}

var adt = I7(`ZodReadonly`, (e, t) => {
  mst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => Nlt(e, t, n, r), e.unwrap = () => e._zod.def.innerType;
});
function odt(e) {
  return new adt({
    type: `readonly`,
    innerType: e
  });
}

var sdt = I7(`ZodCustom`, (e, t) => {
  gst.init(e, t), _9.init(e, t), e._zod.processJSONSchema = (t, n, r) => hlt(e, t, n, r);
});
function cdt(e, t = {}) {
  return Pct(sdt, e, t);
}

function ldt(e, t) {
  return Fct(e, t);
}

function F9(e) {
  return ict(Zlt, e);
}

function udt(e) {
  return lct(yut, e);
}

function I9(e) {
  return j4().formatMessage({
    id: `pages.defaultName`,
    defaultMessage: `Page {number}`,
    description: `Name of a new page`
  }, {
    number: e
  });
}

function ddt(e, t) {
  let n = 0;
  for (let r of e.pages) {
    if (r === t) continue;
    let e = r.name.match(/\d+/);
    if (e != null) {
      let t = Number(e[0]);
      I9(t) === r.name && (n = Math.max(n, t));
    }
  }
  return I9(n + 1);
}

function fdt(e) {
  return j4().formatMessage({
    id: `pages.copyName`,
    defaultMessage: `{name} copy`,
    description: `Name of a page made by duplicating another page`
  }, {
    name: e
  });
}

var L9 = [];
for (let e = 0; e < 256; ++e) L9.push((e + 256).toString(16).slice(1));
function pdt(e, t = 0) {
  return (L9[e[t + 0]] + L9[e[t + 1]] + L9[e[t + 2]] + L9[e[t + 3]] + `-` + L9[e[t + 4]] + L9[e[t + 5]] + `-` + L9[e[t + 6]] + L9[e[t + 7]] + `-` + L9[e[t + 8]] + L9[e[t + 9]] + `-` + L9[e[t + 10]] + L9[e[t + 11]] + L9[e[t + 12]] + L9[e[t + 13]] + L9[e[t + 14]] + L9[e[t + 15]]).toLowerCase();
}

var mdt;
var hdt = new Uint8Array(16);
function gdt() {
  if (!mdt) {
    if (typeof crypto > `u` || !crypto.getRandomValues) throw Error(`crypto.getRandomValues() not supported. See https://github.com/uuidjs/uuid#getrandomvalues-not-supported`);
    mdt = crypto.getRandomValues.bind(crypto);
  }
  return mdt(hdt);
}

var _dt = {
  randomUUID: typeof crypto < `u` && crypto.randomUUID && crypto.randomUUID.bind(crypto)
};
function vdt(e, t, n) {
  e ||= {};
  let r = e.random ?? e.rng?.() ?? gdt();
  if (r.length < 16) throw Error(`Random bytes length must be >= 16`);
  if (r[6] = r[6] & 15 | 64, r[8] = r[8] & 63 | 128, t) {
    if (n ||= 0, n < 0 || n + 16 > t.length) throw RangeError(`UUID byte range ${n}:${n + 15} is out of buffer bounds`);
    for (let e = 0; e < 16; ++e) t[n + e] = r[e];
    return t;
  }
  return pdt(r);
}

function ydt(e, t, n) {
  return _dt.randomUUID && !t && !e ? _dt.randomUUID() : vdt(e, t, n);
}


export { A9, Ant, Aut, C9, D9, E9, F9, I9, Int, M9, N9, Nnt, Nut, O9, P9, S9, T9, Tut, _rt, a7, b9, crt, ddt, fdt, frt, h7, j9, k9, lrt, m7, o7, r7, rrt, srt, udt, v9, w9, ydt };
