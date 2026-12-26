import { test } from "node:test";
import assert from "node:assert/strict";
import { serializeSvg, boundsOfShape, transformBox, boxesIntersect } from "./svg.mjs";

test("serializes visible shapes and leaves hidden layers out", () => {
  const svg = serializeSvg({ x: 0, y: 0, width: 24, height: 24 }, [
    { type: "path", attrs: { d: "M2 2 L10 10 Z", fill: "#ff0000", stroke: "none" } },
    { type: "rect", attrs: { x: 4, y: 4, width: 8, height: 8, fill: "none" }, hidden: true },
    { type: "ellipse", attrs: { cx: 12, cy: 12, rx: 5, ry: 3, fill: "#00ff00" } },
  ]);
  assert.match(svg, /viewBox="0 0 24 24"/);
  assert.match(svg, /<path d="M2 2 L10 10 Z" fill="#ff0000" stroke="none"\/>/);
  assert.doesNotMatch(svg, /<rect/);
  assert.match(svg, /<ellipse cx="12" cy="12" rx="5" ry="3" fill="#00ff00"\/>/);
});

test("writes a linear gradient definition and its reference", () => {
  const svg = serializeSvg({ x: 0, y: 0, width: 24, height: 24 }, [
    {
      type: "path",
      attrs: { d: "M0 0 H24 V24 Z", fill: "#6675ff", stroke: "none" },
      gradient: {
        type: "linear",
        from: [0, 12],
        to: [24, 12],
        stops: [{ offset: 0, color: "#6675ff" }, { offset: 1, color: "#de5abb" }],
      },
    },
  ]);
  assert.match(svg, /<defs><linearGradient id="grad-0" gradientUnits="userSpaceOnUse" x1="0" y1="12" x2="24" y2="12">/);
  assert.match(svg, /fill="url\(#grad-0\)"/);
  assert.match(svg, /stop-color="#de5abb"/);
});

test("escapes attribute text", () => {
  const svg = serializeSvg({ x: 0, y: 0, width: 24, height: 24 }, [
    { type: "path", attrs: { d: 'M0 0" <x>', fill: "#000000" } },
  ]);
  assert.match(svg, /&quot; &lt;x&gt;/);
});

test("computes boxes for paths, shapes and transforms", () => {
  const path = boundsOfShape({ type: "path", attrs: { d: "M2 4 L10 4 L10 12 Z", stroke: "none", strokeWidth: 0 } });
  assert.deepEqual(path, { x: 2, y: 4, width: 8, height: 8 });
  const stroked = boundsOfShape({ type: "path", attrs: { d: "M0 0 L4 0", strokeWidth: 2 } });
  assert.deepEqual(stroked, { x: -1, y: -1, width: 6, height: 2 });
  const rect = boundsOfShape({ type: "rect", attrs: { x: 3, y: 5, width: 4, height: 6 } });
  assert.deepEqual(rect, { x: 3, y: 5, width: 4, height: 6 });
  const ellipse = boundsOfShape({ type: "ellipse", attrs: { cx: 5, cy: 5, rx: 2, ry: 3 } });
  assert.deepEqual(ellipse, { x: 3, y: 2, width: 4, height: 6 });
  const line = boundsOfShape({ type: "line", attrs: { x1: 1, y1: 7, x2: 4, y2: 2 } });
  assert.deepEqual(line, { x: 1, y: 2, width: 3, height: 5 });
  const box = transformBox({ x: 0, y: 0, width: 2, height: 1 }, "matrix(1 0 0 1 4 5)");
  assert.deepEqual(box, { x: 4, y: 5, width: 2, height: 1 });
  assert.equal(boxesIntersect({ x: 0, y: 0, width: 5, height: 5 }, { x: 4, y: 4, width: 4, height: 4 }), true);
  assert.equal(boxesIntersect({ x: 0, y: 0, width: 2, height: 2 }, { x: 4, y: 4, width: 4, height: 4 }), false);
});
