// Node 24. Run after a local build with a running Chrome debugging endpoint.
// Serve a synthetic document from memory. Never touch the user's local file.
import { createServer } from "node:http";
import { once } from "node:events";
import { fileURLToPath } from "node:url";
import sirv from "sirv";
import assert from "node:assert/strict";

const count = Number(process.argv[2] ?? 10000);
assert.ok(
  Number.isSafeInteger(count) && count >= 5000,
  "Use at least 5000 shapes",
);
const children = Array.from({ length: count }, (_, i) => ({
  id: "n" + i,
  type: i % 3 === 1 ? "ellipse" : "rectangle",
  x: (i % 100) * 64,
  y: Math.floor(i / 100) * 64,
  width: 48,
  height: 48,
  fill: i % 3 === 1 ? "#10b981" : "#ee3344",
  ...(i % 3 === 2 ? { cornerRadius: 8 } : {}),
  ...(i % 10 === 9 ? { stroke: { thickness: 2, fill: "#112233" } } : {}),
}));
const nested = process.argv.includes("--nested");
const doc = JSON.stringify({
  version: "2.6",
  children: nested
    ? [
        {
          type: "frame",
          id: "container",
          x: 0,
          y: 0,
          width: 6400,
          height: 64 * Math.ceil(count / 100),
          layout: "none",
          clip: true,
          children,
        },
      ]
    : children,
});
const assets = sirv(
  fileURLToPath(new URL("../../frontend/dist-local/", import.meta.url)),
);
const server = createServer((req, res) => {
  if (req.url !== "/api/document") return assets(req, res);
  res
    .writeHead(200, { "Content-Type": "application/json", ETag: '"bench"' })
    .end(doc);
});
server.listen(0, "127.0.0.1");
await once(server, "listening");
const endpoint = process.env.CHROME_ENDPOINT ?? "http://localhost:29229";
server.unref();
const tab = await (
  await fetch(endpoint + "/json/new?about:blank", { method: "PUT" })
).json();
const socket = new WebSocket(tab.webSocketDebuggerUrl);
await once(socket, "open");
let sequence = 0;
const pending = new Map();
socket.onmessage = ({ data }) => {
  const event = JSON.parse(data);
  if (event.id) {
    pending.get(event.id)(event);
    pending.delete(event.id);
  }
  if (event.method === "Runtime.exceptionThrown")
    console.error(event.params.exceptionDetails.exception?.description);
  if (
    event.method === "Runtime.consoleAPICalled" &&
    event.params.type === "error"
  )
    console.error(
      event.params.args
        .map((arg) => arg.description ?? arg.value)
        .join(" ")
        .slice(0, 500),
    );
};
async function send(method, params = {}) {
  const id = ++sequence;
  const response = new Promise((resolve) => pending.set(id, resolve));
  socket.send(JSON.stringify({ id, method, params }));
  const { result, error } = await response;
  if (error) throw Error(error.message);
  return result;
}
async function evaluate(expression) {
  const response = await send("Runtime.evaluate", {
    expression,
    returnByValue: true,
    awaitPromise: true,
  });
  if (response.exceptionDetails)
    throw Error(response.exceptionDetails.exception.description);
  return response.result.value;
}

async function benchmark() {
  const sm = window.pen.sceneManager;
  const { camera, tileRenderer, selectionManager, activePage } = sm;
  const frame = () => new Promise((resolve) => requestAnimationFrame(resolve));
  camera.setZoom(1, true);
  camera.setCenter(1400, 1400);
  for (let i = 0; i < 20; i++) await frame();
  const nodes =
    activePage.children[0].type === "frame"
      ? activePage.children[0].children
      : activePage.children;
  const pixels = [];
  for (let i = 2020; i < 2030; i++) {
    const node = nodes[i];
    const x = node.properties.resolved.x + 24,
      y = node.properties.resolved.y + 24;
    const point = camera.toScreen(x, y);
    pixels.push([...tileRenderer.readPixel(point.x, point.y)]);
    if (selectionManager.findNodeAtWorldPosition(x, y, true) !== node)
      throw Error("Pick failed at " + i);
  }
  const frames = [],
    picks = [];
  let last = await frame();
  for (let i = 0; i < 120; i++) {
    camera.translate(12, 4);
    if (i % 30 === 0) camera.setZoom(i % 60 === 0 ? 0.8 : 1, true);
    const start = performance.now();
    selectionManager.findNodeAtWorldPosition(camera.centerX, camera.centerY);
    picks.push(performance.now() - start);
    const now = await frame();
    frames.push(now - last);
    last = now;
  }
  function stats(list, timingOnly = false) {
    list.sort((a, b) => a - b);
    return {
      fps: timingOnly
        ? undefined
        : Math.round((1000 * list.length) / list.reduce((a, b) => a + b, 0)),
      median: list[60],
      p95: list[114],
      max: list[119],
      over33ms: list.filter((n) => n > 33.5).length,
    };
  }
  const painter = tileRenderer.ownPainter;
  const motion = sm.skiaRenderer.navigationSurface;
  const layer = motion?.layer;
  const stress = {};
  if (motion) {
    if (!layer?.isConnected || layer.style.display === "none")
      throw Error("Missing navigation frame");
    const raster = motion.cache;
    const bounds = raster?.bounds ?? camera.renderBounds;
    const scale = raster?.rasterScale ?? camera.zoom * motion.ratio;
    const sampled = motion.ctx.getImageData(
      (44 * 64 + 24 - bounds.minX) * scale,
      (29 * 64 + 24 - bounds.minY) * scale,
      1,
      1,
    );
    if (sampled.data[0] !== 16 || sampled.data[1] !== 185)
      throw Error("Incorrect motion pixel: " + sampled.data);
    await new Promise((resolve) => setTimeout(resolve, 150));
    for (let i = 0; i < 5; i++) await frame();
    if (layer.style.display !== "none")
      throw Error("Navigation did not settle");
  }
  if (motion) {
    const dragNode = nodes[2944];
    const origin = { x: 2840, y: 1880 };
    selectionManager.selectNode(dragNode);
    const drag = new motion.moveState(sm, origin);
    sm.stateManager.transitionTo(drag);
    const dragging = [];
    last = await frame();
    for (let i = 0; i < 120; i++) {
      Object.assign(
        sm.input.mouse.canvas,
        camera.toScreen(origin.x + i + 1, origin.y + Math.sin(i / 16) * 36),
      );
      drag.onPointerMove({
        ctrlKey: false,
        shiftKey: false,
        altKey: false,
        metaKey: false,
      });
      const now = await frame();
      dragging.push(now - last);
      last = now;
    }
    drag.onPointerUp();
    if (dragNode.properties.resolved.x < 2900) throw Error("Drag failed");
    sm.undoManager.undo();
    if (dragNode.properties.resolved.x !== 2816)
      throw Error("Drag undo failed");
    selectionManager.clearSelection();
    stress.dragMs = stats(dragging);
    stress.dragFrames = motion.dragFrames;
    for (let i = 0; i < 10; i++) await frame();
    const overview = [];
    stress.navigationCacheHits = motion.cacheHits;
    camera.setCenter(3200, (nodes.length / 100) * 32);
    const zoom = Math.max(
      0.02,
      Math.min(
        camera.screenWidth / 7000,
        camera.screenHeight / ((nodes.length / 100) * 70),
      ),
    );
    camera.setZoom(zoom, true);
    const overviewStart = performance.now();
    last = await frame();
    stress.firstOverviewMs = performance.now() - overviewStart;
    stress.visible = nodes.filter((node) =>
      camera.renderBounds.intersects(node.getWorldBounds()),
    ).length;
    for (let i = 0; i < 120; i++) {
      camera.translate(
        (Math.sin(i / 12) * 3) / zoom,
        (Math.cos(i / 12) * 3) / zoom,
      );
      camera.setZoom(zoom * (1 + 0.08 * Math.sin(i / 20)), true);
      const now = await frame();
      overview.push(now - last);
      last = now;
    }
    stress.overviewMs = stats(overview);
    stress.cacheHits = motion.cacheHits - stress.navigationCacheHits;
  }
  const node = nodes[2020];
  const hit = () => selectionManager.findNodeAtWorldPosition(1304, 1304, true);
  const update = sm.scenegraph.beginUpdate();
  update.update(node, { x: 1300 + 128 });
  sm.scenegraph.commitBlock(update, { undo: true });
  if (hit() === node) throw Error("Old location still picks moved node");
  sm.undoManager.undo();
  if (hit() !== node) throw Error("Undo failed to restore pick");
  sm.undoManager.redo();
  if (hit() === node) throw Error("Redo failed to move pick");
  sm.undoManager.undo();
  return {
    count: nodes.length,
    ...stress,
    pixels,
    frameMs: stats(frames),
    pickMs: stats(picks, true),
    navigationFrames: sm.skiaRenderer.navigationSurface?.frames,
    blocks: painter?.blocks,
    solidDraws: painter?.draws,
    zoom: camera.zoom,
    viewport: [camera.screenWidth, camera.screenHeight],
  };
}
try {
  await send("Runtime.enable");
  await send("Page.enable");
  await send("Page.addScriptToEvaluateOnNewDocument", {
    source: "window.IS_DEV = true",
  });
  await send("Page.navigate", {
    url: "http://127.0.0.1:" + server.address().port + "/",
  });
  for (let attempt = 0; attempt < 120; attempt++) {
    await new Promise((resolve) => setTimeout(resolve, 500));
    const loaded = nested ? "children[0]?.children?.length" : "children.length";
    if (
      await evaluate(
        "window.pen?.sceneManager?.activePage?." + loaded + " === " + count,
      )
    )
      break;
  }
  const result = await evaluate("(" + benchmark.toString() + ")()");
  console.log(JSON.stringify(result, null, 2));
  assert.equal(result.count, count);
  if (!process.argv.includes("--baseline")) {
    assert.ok(result.solidDraws > 0);
    assert.ok(result.navigationFrames >= 300);
    assert.ok(result.dragFrames >= 100);
    assert.ok(result.cacheHits >= 80);
  } else assert.equal(result.solidDraws, undefined);
  for (let i = 0; i < 10; i++) {
    assert.deepEqual(
      result.pixels[i],
      (2020 + i) % 3 === 1 ? [16, 185, 129, 255] : [238, 51, 68, 255],
    );
  }
} finally {
  socket.close();
  await fetch(endpoint + "/json/close/" + tab.id);
  server.close();
}
