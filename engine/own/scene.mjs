import RBush from "rbush";

// Each sibling list has its own z order and clip stack. Weak ownership lets
// closing a page release all its indexes without a document-wide teardown.
const indexes = new WeakMap();
const draws = new WeakMap();
const threshold = 64;

// Compiled paint record per node, owned by the block painter.
export function drawRecord(node) {
  return draws.get(node);
}

export function setDrawRecord(node, record) {
  draws.set(node, record);
}

export function invalidate(node) {
  draws.delete(node);
  indexes.get(node.parent)?.dirty.add(node);
}

export function structureChanged(parent) {
  indexes.delete(parent);
}

function snapshot(node, order) {
  // Some tools pick the layout box even when the ink is smaller (e.g. icons).
  // Copy the coordinates: the editor mutates both rectangles in place.
  const ink = node.getVisualWorldBounds();
  const box = node.getWorldBounds();
  return {
    node,
    order,
    minX: Math.min(ink.minX, box.minX),
    minY: Math.min(ink.minY, box.minY),
    maxX: Math.max(ink.maxX, box.maxX),
    maxY: Math.max(ink.maxY, box.maxY),
  };
}

function valid(entry) {
  return (
    Number.isFinite(entry.minX) &&
    Number.isFinite(entry.minY) &&
    Number.isFinite(entry.maxX) &&
    Number.isFinite(entry.maxY) &&
    entry.minX <= entry.maxX &&
    entry.minY <= entry.maxY
  );
}

class SiblingIndex {
  tree = new RBush();
  dirty = new Set();
  entries = new Map();
  unbounded = new Set();

  constructor(children) {
    const entries = children.map(snapshot);
    for (const entry of entries) {
      this.entries.set(entry.node, entry);
      if (!valid(entry)) this.unbounded.add(entry);
    }
    this.tree.load(entries.filter(valid));
  }

  refresh() {
    for (const node of this.dirty) {
      const previous = this.entries.get(node);
      if (!this.unbounded.delete(previous)) this.tree.remove(previous);
      const next = snapshot(node, previous.order);
      this.entries.set(node, next);
      if (valid(next)) this.tree.insert(next);
      else this.unbounded.add(next);
    }
    this.dirty.clear();
  }

  candidates(bounds, children) {
    const root = this.tree.data;
    if (
      bounds.minX <= root.minX &&
      bounds.minY <= root.minY &&
      bounds.maxX >= root.maxX &&
      bounds.maxY >= root.maxY
    )
      return children;
    const hits = this.tree.search(bounds);
    for (const entry of this.unbounded) hits.push(entry);
    // Dense overviews are cheaper in native paint order than sorting.
    if (hits.length > children.length / 3) return children;
    hits.sort((a, b) => a.order - b.order);
    const nodes = new Array(hits.length);
    for (let i = 0; i < hits.length; i++) nodes[i] = hits[i].node;
    return nodes;
  }
}

function indexFor(parent) {
  const children = parent.children;
  if (children.length < threshold) return;
  let index = indexes.get(parent);
  if (!index || index.dirty.size > children.length / 5) {
    index = new SiblingIndex(children);
    indexes.set(parent, index);
  } else if (index.dirty.size) {
    index.refresh();
  }
  return index;
}

export function candidates(parent, bounds) {
  return (
    indexFor(parent)?.candidates(bounds, parent.children) ?? parent.children
  );
}

export function pick(parent, x, y) {
  return candidates(parent, { minX: x, minY: y, maxX: x, maxY: y });
}

function pageCandidates(page, bounds) {
  const nodes = page.isolatedChildren();
  return nodes === page.children ? candidates(page, bounds) : nodes;
}

export function collect(page, bounds, output) {
  for (const node of pageCandidates(page, bounds)) {
    if (node.getVisualWorldBounds().intersects(bounds)) output.push(node);
  }
}

export function occupied(page, bounds) {
  const nodes = page.isolatedChildren();
  const index = nodes === page.children && indexFor(page);
  if (!index)
    return nodes.some((node) => node.getVisualWorldBounds().intersects(bounds));
  // Stop at the first actual ink intersection, even in dense tiles.
  const stack = [index.tree.data];
  for (const entry of index.unbounded) {
    if (entry.node.getVisualWorldBounds().intersects(bounds)) return true;
  }
  while (stack.length) {
    const branch = stack.pop();
    for (const child of branch.children) {
      if (!bounds.intersects(child)) continue;
      if (!branch.leaf) stack.push(child);
      else if (child.node.getVisualWorldBounds().intersects(bounds))
        return true;
    }
  }
  return false;
}
