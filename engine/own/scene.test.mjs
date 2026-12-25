import { test } from "node:test";
import assert from "node:assert/strict";
import {
  candidates,
  collect,
  occupied,
  pick,
  invalidate,
  structureChanged,
} from "./scene.mjs";
import { BlockPainter } from "./painter.mjs";
import { NavigationSurface } from "./navigation.mjs";

function intersects(other) {
  return (
    this.minX < other.maxX &&
    other.minX < this.maxX &&
    this.minY < other.maxY &&
    other.minY < this.maxY
  );
}
function rect(x, y, w, h) {
  return { minX: x, minY: y, maxX: x + w, maxY: y + h, intersects };
}
function pageWith(count) {
  const page = {
    isolatedChildren() {
      return this.isolatedChild ? [this.isolatedChild] : this.children;
    },
  };
  page.children = Array.from({ length: count }, (_, i) => ({
    parent: page,
    id: i,
    type: "rectangle",
    box: rect((i % 500) * 20, Math.floor(i / 500) * 20, 16, 16),
    getWorldBounds() {
      return this.box;
    },
    getVisualWorldBounds() {
      return this.ink ?? this.box;
    },
  }));
  return page;
}
function check(page, area) {
  const expected = page
    .isolatedChildren()
    .filter((n) => area.intersects(n.getVisualWorldBounds()));
  const actual = [];
  collect(page, area, actual);
  assert.deepEqual(
    actual.map((n) => n.id),
    expected.map((n) => n.id),
  );
  assert.equal(occupied(page, area), expected.length > 0);
}

test("100,000 nodes match brute force in paint order across tiles and overviews", () => {
  const page = pageWith(100000);
  for (let i = 0; i < 40; i++)
    check(page, rect(i * 257 - 97, i * 97 - 46, 512, 256));
  check(page, rect(-100, -100, 12000, 6000));
  check(page, rect(16, 16, 4, 4));
  const timings = [];
  for (let i = 0; i < 2000; i++) {
    const start = performance.now();
    const visible = [];
    collect(page, rect((i * 37) % 9000, (i * 13) % 3500, 512, 256), visible);
    timings.push(performance.now() - start);
  }
  timings.sort((a, b) => a - b);
  console.log(
    "100k scene, 2k warm tile queries, p95 ms",
    timings[1900].toFixed(3),
  );
});

test("dirty in-place geometry, batch moves, reordering, removal, and isolation", () => {
  const page = pageWith(2000);
  const area = rect(-100, -100, 200, 200);
  check(page, area);
  const node = page.children.at(-1);
  Object.assign(node.box, rect(0, 0, 10, 10));
  invalidate(node);
  check(page, area);
  assert.equal(pick(page, 1, 1).at(-1), node);
  for (const child of page.children.slice(200, 1200)) {
    child.box = rect(1, 1, 5, 5);
    invalidate(child);
  }
  check(page, area);
  page.children.reverse();
  structureChanged(page);
  check(page, area);
  page.children.shift();
  structureChanged(page);
  check(page, area);
  page.isolatedChild = page.children.at(-1);
  check(page, area);
  check(page, rect(200, 0, 200, 200));
});

test("layout and effect bounds are both selectable, only ink is drawn", () => {
  const page = pageWith(1000);
  const node = page.children[0];
  node.ink = rect(-30, -30, 20, 20);
  assert.ok(pick(page, 0, 0).includes(node));
  assert.ok(pick(page, -29, -29).includes(node));
  check(page, rect(0, 0, 10, 10));
  check(page, rect(-30, -30, 5, 5));
  node.ink = rect(NaN, 0, 1, 1);
  invalidate(node);
  check(page, rect(0, 0, 100, 100));
  assert.ok(candidates(page, rect(-40, -40, 5, 5)).includes(node));
});

test("interrupt and resume a block without clearing or drawing twice", () => {
  const calls = [];
  const canvas = {
    save: () => 1,
    restoreToCount: (n) => assert.equal(n, 1),
    clear: () => calls.push("clear"),
    concat() {},
  };
  const painter = Object.create(BlockPainter.prototype);
  const renderer = {};
  const job = {
    nodes: [1, 2, 3].map((id) => ({ render: () => calls.push(id) })),
    transform: { toArray: () => [] },
  };
  const next = painter.render(renderer, canvas, job, 1, 0, 0, -1);
  assert.equal(next, 1);
  assert.equal(painter.render(renderer, canvas, job, 1, 0, next, Infinity), 3);
  assert.deepEqual(calls, ["clear", 1, 2, 3]);
  assert.equal(renderer.ownPainter, undefined);
  job.nodes[0].render = () => {
    throw Error("failed draw");
  };
  assert.throws(
    () => painter.render(renderer, canvas, job, 1, 0, 0, Infinity),
    /failed draw/,
  );
  assert.equal(renderer.ownPainter, undefined);
});

test("specialized tools and effects use the full pass", () => {
  const nav = new NavigationSurface(1, {});
  const node = {
    visualOpacity: 1,
    properties: { resolved: { width: 50, height: 50 } },
  };
  for (const type of [
    "text",
    "path",
    "line",
    "polygon",
    "icon_font",
    "script",
    "browser",
    "ref",
    "note",
  ]) {
    node.type = type;
    assert.equal(nav.supports(node), false);
  }
  node.type = "rectangle";
  assert.equal(nav.supports(node), true);
  for (const props of [
    { effects: [{}] },
    { opacity: 0.5 },
    { fills: [{ enabled: true, type: 2 }] },
  ]) {
    node.properties.resolved = { width: 50, height: 50, ...props };
    assert.equal(nav.supports(node), false);
  }
});
