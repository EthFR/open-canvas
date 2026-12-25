import * as browserInject from "@ha/browser-inject";
import type { WebContents } from "electron";
import { type SpacingHighlight, spacingLabels } from "./spacing-labels";
import { ensureDebugger } from "./web-contents";

const gapColor = { r: 127, g: 80, b: 204, a: 0.3 };
const gapHatch = { r: 127, g: 80, b: 204, a: 0.8 };
const highlightConfig = {
  showInfo: true,
  showAccessibilityInfo: false,
  contentColor: { r: 111, g: 168, b: 220, a: 0.3 },
  paddingColor: { r: 147, g: 196, b: 125, a: 0.45 },
  borderColor: { r: 255, g: 229, b: 153, a: 0.6 },
  marginColor: { r: 246, g: 178, b: 107, a: 0.45 },
  gridHighlightConfig: {
    rowGapColor: gapColor,
    rowHatchColor: gapHatch,
    columnGapColor: gapColor,
    columnHatchColor: gapHatch,
  },
  flexContainerHighlightConfig: {
    rowGapSpace: { fillColor: gapColor, hatchColor: gapHatch },
    columnGapSpace: { fillColor: gapColor, hatchColor: gapHatch },
    mainDistributedSpace: { fillColor: gapColor },
    crossDistributedSpace: { fillColor: gapColor },
  },
};

export class NativePickerOverlay {
  private debuggerEvents: WebContents["debugger"] | undefined;
  private ready = false;
  private disposed = false;
  private suspended = 0;
  private presentationScale = 1;
  private dirty = false;
  private inspecting = false;
  private hoverRevision = 0;
  private spacingRevision = 0;
  private initializing: Promise<void> | undefined;
  private updating: Promise<void> | undefined;

  constructor(
    private readonly wc: WebContents,
    private readonly warn: (message: string) => void,
    private readonly onSpacingLabels?: (
      labels: browserInject.SpacingLabel[],
    ) => void,
  ) {}

  async start(): Promise<void> {
    if (this.disposed || this.wc.isDestroyed()) return;
    if (!this.initializing) this.initializing = this.initialize();
    await this.initializing;
    await this.refresh();
  }

  async setPageZoom(zoom: number): Promise<void> {
    if (this.disposed || this.wc.isDestroyed()) return;
    const scale = Number.isFinite(zoom) && zoom > 0 ? zoom : 1;
    this.presentationScale = scale / this.wc.getZoomFactor();
    await this.wc.mainFrame
      .executeJavaScript(browserInject.pickerNotify("setPageZoom", scale), true)
      .catch(() => {});
    await this.refresh();
  }

  private async initialize() {
    try {
      ensureDebugger(this.wc);
      this.debuggerEvents = this.wc.debugger;
      this.debuggerEvents.on("message", this.onMessage);
      this.debuggerEvents.on("detach", this.onDetach);
      await this.wc.debugger.sendCommand("Runtime.enable");
      await this.wc.debugger.sendCommand("DOM.enable");
      await this.wc.debugger.sendCommand("DOM.getDocument", { depth: 0 });
      await this.wc.debugger.sendCommand("Overlay.enable");
      await this.wc.debugger.sendCommand("Runtime.addBinding", {
        name: browserInject.DOM_PICKER_OVERLAY_BINDING,
      });
      this.ready = !this.disposed && !this.wc.isDestroyed();
    } catch (error) {
      this.initializing = undefined;
      this.removeListeners();
      if (!this.disposed && !this.wc.isDestroyed()) {
        this.warn(`Could not enable browser inspection overlays: ${error}`);
      }
    }
  }

  private readonly onMessage = (
    _event: Electron.Event,
    method: string,
    params: Record<string, unknown>,
  ) => {
    if (this.disposed || this.wc.isDestroyed()) return;
    if (
      method === "Runtime.bindingCalled" &&
      params.name === browserInject.DOM_PICKER_OVERLAY_BINDING
    ) {
      void this.refresh();
    } else if (method === "DOM.documentUpdated" && this.ready) {
      void this.wc.debugger
        .sendCommand("DOM.getDocument", { depth: 0 })
        .then(() => this.refresh())
        .catch(() => {});
    } else if (method === "Overlay.inspectModeCanceled" && this.inspecting) {
      void this.wc.mainFrame
        .executeJavaScript(browserInject.pickerNotify("cancel"), true)
        .then(() => this.refresh())
        .catch(() => {});
    } else if (method === "Overlay.nodeHighlightRequested" && this.inspecting) {
      void this.forwardNode({ nodeId: params.nodeId }, false);
    } else if (method === "Overlay.inspectNodeRequested" && this.inspecting) {
      void this.forwardNode({ backendNodeId: params.backendNodeId }, true);
    }
  };

  private async forwardNode(node: Record<string, unknown>, select: boolean) {
    const revision = ++this.hoverRevision;
    this.spacingRevision++;
    this.onSpacingLabels?.([]);
    let objectId: string | undefined;
    try {
      const { object } = await this.wc.debugger.sendCommand(
        "DOM.resolveNode",
        node,
      );
      objectId = object.objectId;
      while (
        objectId &&
        this.inspecting &&
        !this.disposed &&
        (select || revision === this.hoverRevision)
      ) {
        const { result } = await this.wc.debugger.sendCommand(
          "Runtime.callFunctionOn",
          {
            objectId,
            functionDeclaration: `function() {
            let element = this;
            let view = element.ownerDocument.defaultView;
            while (view && !view.__pencil?.picker && view.frameElement) {
              element = view.frameElement;
              view = element.ownerDocument.defaultView;
            }
            const picker = view?.__pencil?.picker;
            if (!picker) return false;
            return { revision: picker.${select ? "selectNativeElement" : "hoverNativeElement"}(element) };
          }`,
            returnByValue: true,
          },
        );
        if (result.value) {
          if (!select && revision === this.hoverRevision)
            await this.updateSpacingLabels(objectId, result.value.revision);
          return;
        }
        // A cross-origin frame cannot reach its owner through window.frameElement.
        const document = await this.wc.debugger.sendCommand(
          "Runtime.callFunctionOn",
          {
            objectId,
            functionDeclaration: "function() { return this.ownerDocument; }",
          },
        );
        let frameId: string | undefined;
        try {
          const { node: ownerDocument } = await this.wc.debugger.sendCommand(
            "DOM.describeNode",
            {
              objectId: document.result.objectId,
            },
          );
          frameId = ownerDocument.frameId;
        } finally {
          await this.wc.debugger.sendCommand("Runtime.releaseObject", {
            objectId: document.result.objectId,
          });
        }
        if (!frameId) return;
        const owner = await this.wc.debugger.sendCommand("DOM.getFrameOwner", {
          frameId,
        });
        await this.wc.debugger.sendCommand("Runtime.releaseObject", {
          objectId,
        });
        objectId = undefined;
        const resolved = await this.wc.debugger.sendCommand("DOM.resolveNode", {
          backendNodeId: owner.backendNodeId,
        });
        objectId = resolved.object.objectId;
      }
    } catch (error) {
      if (!this.disposed && !this.wc.isDestroyed()) {
        this.warn(`Could not inspect browser element: ${error}`);
      }
    } finally {
      if (objectId && !this.wc.isDestroyed() && this.ready) {
        await this.wc.debugger
          .sendCommand("Runtime.releaseObject", { objectId })
          .catch(() => {});
      }
    }
  }

  private readonly onDetach = () => {
    this.onSpacingLabels?.([]);
    this.ready = false;
    this.inspecting = false;
    this.spacingRevision++;
    this.initializing = undefined;
    this.removeListeners();
    if (!this.wc.isDestroyed()) void this.clearSpacingLabels().catch(() => {});
  };

  refresh(): Promise<void> {
    if (!this.ready || this.disposed || this.wc.isDestroyed())
      return Promise.resolve();
    this.spacingRevision++;
    this.onSpacingLabels?.([]);
    this.hoverRevision++;
    this.dirty = true;
    if (!this.updating) {
      this.updating = this.update().finally(() => {
        this.updating = undefined;
      });
    }
    return this.updating;
  }

  private async update() {
    try {
      while (
        this.dirty &&
        this.ready &&
        !this.disposed &&
        !this.wc.isDestroyed()
      ) {
        this.dirty = false;
        const state = this.suspended
          ? undefined
          : await this.wc.debugger.sendCommand("Runtime.evaluate", {
              expression: `(${browserInject.pickerNotify("setPageZoom", this.wc.getZoomFactor() * this.presentationScale)}, ${browserInject.pickerQuery("getNativeOverlayState")})`,
              returnByValue: true,
            });
        const inspect = !!state?.result?.value?.inspect;
        if (this.disposed || !this.ready) return;
        if (inspect !== this.inspecting) {
          await this.wc.debugger.sendCommand("Overlay.setInspectMode", {
            mode: inspect ? "searchForNode" : "none",
            highlightConfig,
          });
          this.inspecting = inspect;
        }
        let objectId: string | undefined;
        if (!this.suspended) {
          const { result } = await this.wc.debugger.sendCommand(
            "Runtime.evaluate",
            {
              expression: browserInject.pickerQuery("getHighlightElement"),
            },
          );
          objectId = result?.objectId;
        }
        try {
          if (this.disposed || !this.ready) return;
          // A newer picker state supersedes an element still being resolved by CDP.
          if (this.dirty) continue;
          if (objectId) {
            await this.wc.debugger.sendCommand("Overlay.highlightNode", {
              objectId,
              highlightConfig,
            });
            await this.updateSpacingLabels(
              objectId,
              state.result.value.revision,
            );
          } else {
            await this.clearSpacingLabels();
            await this.wc.debugger.sendCommand("Overlay.hideHighlight");
          }
        } finally {
          if (objectId && !this.wc.isDestroyed()) {
            await this.wc.debugger.sendCommand("Runtime.releaseObject", {
              objectId,
            });
          }
        }
      }
    } catch (error) {
      if (!this.disposed && !this.wc.isDestroyed()) {
        this.warn(`Could not update browser inspection overlays: ${error}`);
      }
    }
  }

  private async clearSpacingLabels() {
    this.spacingRevision++;
    this.onSpacingLabels?.([]);
    await this.wc.mainFrame.executeJavaScript(
      browserInject.pickerNotify("setSpacingLabels", []),
      true,
    );
  }

  private isSpacingCurrent(revision: number) {
    return (
      revision === this.spacingRevision &&
      this.inspecting &&
      !this.suspended &&
      !this.disposed
    );
  }

  private async updateSpacingLabels(objectId: string, pageRevision: number) {
    const revision = ++this.spacingRevision;
    if (this.suspended || !this.inspecting) return;
    const { result } = await this.wc.debugger.sendCommand(
      "Runtime.callFunctionOn",
      {
        objectId,
        functionDeclaration: `function() {
        const style = this.ownerDocument.defaultView.getComputedStyle(this);
        const layout = style.display.includes("flex") || style.display.includes("grid");
        return { padding: style.padding, margin: style.margin,
          scroll: this.scrollLeft || this.scrollTop ? {
            x: this.scrollLeft, y: this.scrollTop,
            width: this.offsetWidth, height: this.offsetHeight,
          } : undefined,
          layout: layout && this.childElementCount <= 256 &&
            style.gridTemplateColumns.length + style.gridTemplateRows.length < 4096 };
      }`,
        returnByValue: true,
      },
    );
    const info = result?.value;
    if (!info || !this.isSpacingCurrent(revision)) return;
    let highlight: SpacingHighlight;
    const zoom = this.wc.getZoomFactor();
    // Large containers keep box-model labels without serializing every flex item or grid track.
    if (info.layout) {
      const { nodeId } = await this.wc.debugger.sendCommand("DOM.requestNode", {
        objectId,
      });
      ({ highlight } = await this.wc.debugger.sendCommand(
        "Overlay.getHighlightObjectForTest",
        { nodeId, includeStyle: true, showAccessibilityInfo: false },
      ));
    } else {
      const { model } = await this.wc.debugger.sendCommand("DOM.getBoxModel", {
        objectId,
      });
      highlight = {
        elementInfo: { style: info },
        paths: ["content", "padding", "border", "margin"].map((name) => ({
          name,
          path: [
            "M",
            ...model[name].slice(0, 2),
            "L",
            ...model[name].slice(2, 4),
            "L",
            ...model[name].slice(4, 6),
            "L",
            ...model[name].slice(6, 8),
            "Z",
          ],
        })),
      };
    }
    if (!this.isSpacingCurrent(revision)) return;
    const labels = spacingLabels(
      highlight,
      info.layout ? zoom : 1,
      info.scroll,
    );
    const visible = (await this.wc.mainFrame.executeJavaScript(
      browserInject.pickerQuery(
        "setSpacingLabels",
        labels,
        pageRevision,
        !!this.onSpacingLabels,
      ),
      true,
    )) as browserInject.SpacingLabel[] | undefined;
    if (this.isSpacingCurrent(revision)) {
      this.onSpacingLabels?.(
        (visible ?? []).map((label) => ({
          ...label,
          x: label.x * zoom,
          y: label.y * zoom,
        })),
      );
    }
  }

  async suspend(): Promise<void> {
    this.suspended++;
    await this.refresh();
  }

  async resume(): Promise<void> {
    this.suspended = Math.max(0, this.suspended - 1);
    await this.refresh();
  }

  private removeListeners() {
    this.debuggerEvents?.off("message", this.onMessage);
    this.debuggerEvents?.off("detach", this.onDetach);
    this.debuggerEvents = undefined;
  }

  dispose() {
    if (this.disposed) return;
    this.onSpacingLabels?.([]);
    this.disposed = true;
    this.ready = false;
    this.inspecting = false;
    this.dirty = false;
    this.spacingRevision++;
    this.removeListeners();
    if (!this.wc.isDestroyed()) void this.clearSpacingLabels().catch(() => {});
    void this.initializing
      ?.then(async () => {
        await this.updating;
        if (this.wc.isDestroyed() || !this.wc.debugger.isAttached()) return;
        await this.wc.debugger.sendCommand("Overlay.setInspectMode", {
          mode: "none",
        });
        await this.wc.debugger.sendCommand("Overlay.hideHighlight");
        await this.wc.debugger.sendCommand("Runtime.removeBinding", {
          name: browserInject.DOM_PICKER_OVERLAY_BINDING,
        });
      })
      .catch(() => {});
  }
}
