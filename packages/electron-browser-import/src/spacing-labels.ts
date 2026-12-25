import { type SpacingLabel, SpacingLabelKind } from "@ha/browser-inject";

type Path = (string | number)[];
type Point = { x: number; y: number };
type Quad = [Point, Point, Point, Point];

export interface SpacingHighlight {
  elementInfo?: { style?: { padding?: string; margin?: string } };
  paths?: { name: string; path: Path }[];
  gridInfo?: {
    rowGaps: Path;
    columnGaps: Path;
    rows: Path;
    columns: Path;
    rowTrackSizes: { computedSize: number }[];
    columnTrackSizes: { computedSize: number }[];
  }[];
  flexInfo?: {
    lines: { itemBorder: Path }[][];
    isHorizontalFlow: boolean;
    isReverse: boolean;
    mainGap: number;
    crossGap: number;
  }[];
}

const MAX_CANDIDATES = 128;

function quad(path: Path): Quad | undefined {
  if (
    path.length !== 13 ||
    path[0] !== "M" ||
    path[3] !== "L" ||
    path[6] !== "L" ||
    path[9] !== "L" ||
    path[12] !== "Z"
  )
    return undefined;
  const points: Point[] = [];
  for (let i = 1; i < 12; i += 3) {
    const x = path[i],
      y = path[i + 1];
    if (
      typeof x !== "number" ||
      typeof y !== "number" ||
      !Number.isFinite(x + y)
    )
      return undefined;
    points.push({ x, y });
  }
  return points as Quad;
}

function midpoint(a: Point, b: Point): Point {
  return { x: (a.x + b.x) / 2, y: (a.y + b.y) / 2 };
}

function side(points: Quad, index: number): Point {
  return midpoint(points[index], points[(index + 1) % 4]);
}

function sides(value: string | undefined): number[] {
  const values =
    value?.split(/\s+/).map((part) => Number.parseFloat(part)) ?? [];
  const [top = 0, right = top, bottom = top, left = right] = values;
  return [top, right, bottom, left];
}

// Track sizes are CSS pixels; their paths include page zoom and transforms.
function trackScale(
  lines: Path,
  tracks: { computedSize: number }[],
): number | undefined {
  for (let i = 0; i < tracks.length; i++) {
    if (tracks[i].computedSize <= 0) continue;
    const start = i * 12;
    const points = [0, 6].map((offset) => ({
      x:
        (Number(lines[start + offset + 1]) +
          Number(lines[start + offset + 4])) /
        2,
      y:
        (Number(lines[start + offset + 2]) +
          Number(lines[start + offset + 5])) /
        2,
    }));
    const scale =
      Math.hypot(points[1].x - points[0].x, points[1].y - points[0].y) /
      tracks[i].computedSize;
    if (Number.isFinite(scale) && scale > 0) return scale;
  }
}

export function spacingLabels(
  highlight: SpacingHighlight,
  zoom: number,
  scroll?: Point & { width: number; height: number },
): SpacingLabel[] {
  const labels: SpacingLabel[] = [];
  const paths = new Map(
    highlight.paths?.map((path) => [path.name, quad(path.path)]),
  );
  // Native layout paths omit the container's own scroll offset.
  const border = paths.get("border");
  const offset = { x: 0, y: 0 };
  if (border && scroll) {
    const x = scroll.x / (scroll.width || 1);
    const y = scroll.y / (scroll.height || 1);
    offset.x =
      (border[1].x - border[0].x) * x + (border[3].x - border[0].x) * y;
    offset.y =
      (border[1].y - border[0].y) * x + (border[3].y - border[0].y) * y;
  }
  const push = (point: Point, value: number, kind: SpacingLabelKind) => {
    if (
      labels.length < MAX_CANDIDATES &&
      Number.isFinite(value) &&
      Math.abs(value) >= 0.005
    ) {
      const gap = kind === SpacingLabelKind.Gap;
      labels.push({
        x: (point.x - (gap ? offset.x : 0)) / zoom,
        y: (point.y - (gap ? offset.y : 0)) / zoom,
        value,
        kind,
      });
    }
  };
  for (const [outerName, innerName, values, kind] of [
    [
      "padding",
      "content",
      sides(highlight.elementInfo?.style?.padding),
      SpacingLabelKind.Padding,
    ],
    [
      "margin",
      "border",
      sides(highlight.elementInfo?.style?.margin),
      SpacingLabelKind.Margin,
    ],
  ] as const) {
    const outer = paths.get(outerName),
      inner = paths.get(innerName);
    if (!outer || !inner) continue;
    for (let i = 0; i < 4; i++)
      push(midpoint(side(outer, i), side(inner, i)), values[i], kind);
  }
  for (const grid of highlight.gridInfo ?? []) {
    for (const [path, edge, scale] of [
      [grid.rowGaps, 3, trackScale(grid.rows, grid.rowTrackSizes)],
      [grid.columnGaps, 0, trackScale(grid.columns, grid.columnTrackSizes)],
    ] as const) {
      for (
        let i = 0;
        i < path.length && i < 4096 && labels.length < MAX_CANDIDATES;
        i += 13
      ) {
        const points = quad(path.slice(i, i + 13));
        if (!points) break;
        const a = points[edge],
          b = points[(edge + 1) % 4];
        push(
          midpoint(points[0], points[2]),
          Math.hypot(b.x - a.x, b.y - a.y) / (scale ?? zoom),
          SpacingLabelKind.Gap,
        );
      }
    }
  }
  for (const flex of highlight.flexInfo ?? []) {
    const lineBounds: {
      left: number;
      top: number;
      right: number;
      bottom: number;
    }[] = [];
    let visited = 0;
    for (const line of flex.lines) {
      let previous: Quad | undefined;
      let bounds: (typeof lineBounds)[number] | undefined;
      for (const item of line) {
        if (++visited > 256 || labels.length === MAX_CANDIDATES) break;
        const points = quad(item.itemBorder);
        if (!points) continue;
        for (const p of points) {
          if (!bounds)
            bounds = { left: p.x, top: p.y, right: p.x, bottom: p.y };
          else {
            bounds.left = Math.min(bounds.left, p.x);
            bounds.right = Math.max(bounds.right, p.x);
            bounds.top = Math.min(bounds.top, p.y);
            bounds.bottom = Math.max(bounds.bottom, p.y);
          }
        }
        if (previous && flex.mainGap > 0) {
          const end = flex.isHorizontalFlow
            ? flex.isReverse
              ? 3
              : 1
            : flex.isReverse
              ? 0
              : 2;
          push(
            midpoint(side(previous, end), side(points, (end + 2) % 4)),
            flex.mainGap,
            SpacingLabelKind.Gap,
          );
        }
        previous = points;
      }
      if (bounds) lineBounds.push(bounds);
      if (visited > 256 || labels.length === MAX_CANDIDATES) break;
    }
    if (flex.crossGap > 0) {
      lineBounds.sort((a, b) =>
        flex.isHorizontalFlow ? a.top - b.top : a.left - b.left,
      );
      for (let i = 1; i < lineBounds.length; i++) {
        const a = lineBounds[i - 1],
          b = lineBounds[i];
        push(
          flex.isHorizontalFlow
            ? {
                x: (Math.max(a.left, b.left) + Math.min(a.right, b.right)) / 2,
                y: (a.bottom + b.top) / 2,
              }
            : {
                x: (a.right + b.left) / 2,
                y: (Math.max(a.top, b.top) + Math.min(a.bottom, b.bottom)) / 2,
              },
          flex.crossGap,
          SpacingLabelKind.Gap,
        );
      }
    }
  }
  return labels;
}
