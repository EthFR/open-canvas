import type { DomSnapshotNode } from "@ha/shared";

export function forEachSnapshotNode(
  root: DomSnapshotNode,
  fn: (node: DomSnapshotNode) => void,
): void {
  fn(root);
  for (const child of root.children ?? []) {
    forEachSnapshotNode(child, fn);
  }
}
