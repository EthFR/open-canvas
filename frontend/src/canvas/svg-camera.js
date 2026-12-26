import { React } from "../runtime.js";

// Project the editable paths through the same camera as the scene behind them.
export function useSvgCamera(draft, width, height) {
  const { manager, matrix, page, session } = draft;
  const { previous } = session;
  const { camera } = manager;
  const stage = React.useRef(null);
  const controls = React.useRef(null);
  const [view, setView] = React.useState({ boardStyle: { visibility: "hidden" }, zoom: camera.zoom, spacing: 1 });

  React.useLayoutEffect(() => {
    const element = stage.current;
    const workspace = element.closest(".svg-workspace");
    const { a, b, c, d, tx, ty } = matrix;
    const centerX = tx + (a * width + c * height) / 2;
    const centerY = ty + (b * width + d * height) / 2;
    const worldWidth = Math.abs(a * width) + Math.abs(c * height);
    const worldHeight = Math.abs(b * width) + Math.abs(d * height);
    let frame, space = false, pan, exiting = false;
    function project() {
      const area = element.getBoundingClientRect();
      const screen = workspace.getBoundingClientRect();
      const { zoom } = camera;
      const origin = camera.toScreen(tx, ty);
      const step = Math.max(1, Math.round(Math.max(width, height) / 24));
      const spacing = step * 2 ** Math.round(Math.log2(21 / (step * zoom)));
      setView({
        zoom, spacing,
        boardStyle: {
          position: "absolute",
          left: screen.left + origin.x - area.left,
          top: screen.top + origin.y - area.top,
          width: width * zoom,
          height: height * zoom,
          transformOrigin: "0 0",
          transform: "matrix(" + [a,b,c,d,0,0].join(",") + ")",
        },
      });
    }
    function focus(animate = false) {
      if (exiting) return;
      cancelAnimationFrame(frame);
      const area = element.getBoundingClientRect();
      const screen = workspace.getBoundingClientRect();
      if (!area.width || !area.height) return;
      const scale = camera.constrainZoom(Math.min(area.width / worldWidth, area.height / worldHeight) * .84);
      const start = performance.now();
      const fromX = camera.centerX, fromY = camera.centerY, fromZoom = camera.zoom;
      function tick(now) {
        // The inspector can change the camera insets during the first frame.
        const x = centerX + camera.centerOffsetX(scale) - (area.left - screen.left + area.width / 2) / scale;
        const y = centerY + camera.centerOffsetY(scale) - (area.top - screen.top + area.height / 2) / scale;
        const t = animate ? 1 - (1 - Math.min(1, (now - start) / 250)) ** 3 : 1;
        const z = fromZoom * (scale / fromZoom) ** t;
        camera.setView(fromX + (x - fromX) * t, fromY + (y - fromY) * t, z);
        if (t < 1) frame = requestAnimationFrame(tick);
      }
      tick(start);
    }
    function zoomBy(factor, event) {
      if (exiting) return;
      cancelAnimationFrame(frame);
      const area = element.getBoundingClientRect();
      const screen = workspace.getBoundingClientRect();
      const point = camera.toWorld(
        (event?.clientX ?? area.left + area.width / 2) - screen.left,
        (event?.clientY ?? area.top + area.height / 2) - screen.top,
      );
      camera.zoomTowardsPoint(point.x, point.y, camera.zoom * factor);
    }
    function wheel(event) {
      if (event.target.closest("aside")) return;
      event.preventDefault();
      zoomBy(Math.exp(-Math.max(-1, Math.min(1, event.deltaY * (event.deltaMode ? .09 : .002)))), event);
    }
    function key(event) {
      if (event.code !== "Space" || event.target.closest?.('input, button, [contenteditable=true]')) return;
      space = event.type === "keydown";
      event.preventDefault();
    }
    function press(event) {
      if (exiting) return;
      if (!(event.button === 1 || (space && event.button === 0))) return;
      event.preventDefault();
      event.stopPropagation();
      cancelAnimationFrame(frame);
      pan = event;
      workspace.setPointerCapture(event.pointerId);
    }
    function move(event) {
      if (event.pointerId !== pan?.pointerId) return;
      camera.translate((pan.clientX - event.clientX) / camera.zoom, (pan.clientY - event.clientY) / camera.zoom);
      pan = event;
    }
    function reset() { pan = null; space = false; }
    controls.current = { fit: () => focus() };
    manager.editingSvg = true;
    camera.on("change", project);
    project();
    focus(!matchMedia("(prefers-reduced-motion: reduce)").matches);
    let size = [element.offsetWidth, element.offsetHeight];
    const observer = new ResizeObserver(() => {
      if (size[0] !== element.offsetWidth || size[1] !== element.offsetHeight) {
        size = [element.offsetWidth, element.offsetHeight];
        focus();
      } else project();
    });
    observer.observe(element);
    draft.exit = (done) => {
      if (exiting) return;
      exiting = true;
      reset();
      cancelAnimationFrame(frame);
      if (matchMedia("(prefers-reduced-motion: reduce)").matches) return done();
      const start = performance.now();
      const fromX = camera.centerX, fromY = camera.centerY, fromZoom = camera.zoom;
      const x = previous.left + camera.centerOffsetX(previous.zoom);
      const y = previous.top + camera.centerOffsetY(previous.zoom);
      function restore(now) {
        const t = Math.min(1, (now - start) / 220);
        const k = t * t * (3 - 2 * t);
        camera.setView(fromX + (x - fromX) * k, fromY + (y - fromY) * k,
          fromZoom * (previous.zoom / fromZoom) ** k);
        if (t < 1) frame = requestAnimationFrame(restore);
        else done();
      }
      frame = requestAnimationFrame(restore);
    };
    const events = new AbortController();
    const options = { capture: true, signal: events.signal, passive: false };
    workspace.addEventListener("wheel", wheel, options);
    workspace.addEventListener("pointerdown", press, options);
    workspace.addEventListener("pointermove", move, options);
    workspace.addEventListener("lostpointercapture", () => { pan = null; }, options);
    window.addEventListener("keydown", key, options);
    window.addEventListener("keyup", key, options);
    window.addEventListener("blur", reset, options);
    return () => {
      cancelAnimationFrame(frame);
      events.abort();
      observer.disconnect();
      camera.off("change", project);
      manager.editingSvg = false;
      if (session.active !== draft) return;
      const { left, top, zoom } = previous;
      const x = left + camera.centerOffsetX(zoom), y = top + camera.centerOffsetY(zoom);
      if (manager.activePage === page) camera.setView(x, y, zoom);
      else page.savedCamera = { centerX: x, centerY: y, zoom };
    };
  }, [draft, width, height]);
  return { stage, ...view, fit: () => controls.current.fit() };
}
