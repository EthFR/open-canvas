// Own-engine SVG support. Pure functions with no DOM and no Skia calls, so the
// vector editor, exports and tests share one serializer and one box model.

const ATTRIBUTES = {
  d: "d",
  transform: "transform",
  opacity: "opacity",
  fill: "fill",
  stroke: "stroke",
  strokeWidth: "stroke-width",
  strokeLinecap: "stroke-linecap",
  strokeLinejoin: "stroke-linejoin",
  strokeDasharray: "stroke-dasharray",
  "stroke-alignment": "stroke-alignment",
  fillRule: "fill-rule",
  fillOpacity: "fill-opacity",
  strokeOpacity: "stroke-opacity",
};

function escapeXml(value) {
  return String(value)
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

function number(value) {
  const n = Number(value);
  if (!Number.isFinite(n)) return "0";
  return String(Math.round(n * 1000) / 1000);
}

// Serialize the flat draft model (or any scene-like shape list) to one SVG
// document. Hidden layers are skipped. Gradients become userSpaceOnUse defs.
export function serializeSvg({ x = 0, y = 0, width = 24, height = 24 }, shapes = []) {
  const definitions = [];
  const body = [];
  let gradientCount = 0;
  for (const shape of shapes) {
    if (!shape || shape.hidden) continue;
    const attrs = shape.attrs ?? {};
    const parts = [];
    let fill = attrs.fill;
    if (shape.gradient?.type === "linear") {
      const id = "grad-" + gradientCount++;
      const g = shape.gradient;
      const stops = (g.stops ?? [])
        .map(
          (stop) =>
            '<stop offset="' +
            escapeXml(number(stop.offset)) +
            '" stop-color="' +
            escapeXml(stop.color) +
            '"/>',
        )
        .join("");
      definitions.push(
        '<linearGradient id="' +
          id +
          '" gradientUnits="userSpaceOnUse" x1="' +
          number(g.from[0]) +
          '" y1="' +
          number(g.from[1]) +
          '" x2="' +
          number(g.to[0]) +
          '" y2="' +
          number(g.to[1]) +
          '">' +
          stops +
          "</linearGradient>",
      );
      fill = "url(#" + id + ")";
    }
    for (const [key, value] of Object.entries(attrs)) {
      if (value === undefined || value === null) continue;
      const name = ATTRIBUTES[key] ?? key;
      if (key === "fill" && fill) parts.push('fill="' + escapeXml(fill) + '"');
      else parts.push(name + '="' + escapeXml(key === "opacity" ? number(value) : value) + '"');
    }
    if (attrs.fill === undefined && fill) parts.push('fill="' + escapeXml(fill) + '"');
    const type = shape.type ?? "path";
    body.push("<" + type + (parts.length ? " " + parts.join(" ") : "") + "/>");
  }
  return (
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="' +
    [number(x), number(y), number(width), number(height)].join(" ") +
    '" width="' +
    number(width) +
    '" height="' +
    number(height) +
    '">' +
    (definitions.length ? "<defs>" + definitions.join("") + "</defs>" : "") +
    body.join("") +
    "</svg>"
  );
}

// Tight box of one shape in its own coordinates, from geometry attributes.
// Arcs use their endpoints. This is an approximate box used for hit testing
// and marquee selection, not for final export.
export function boundsOfShape(shape) {
  const attrs = shape?.attrs ?? {};
  const points = [];
  const add = (x, y) => {
    if (Number.isFinite(x) && Number.isFinite(y)) points.push([x, y]);
  };
  const d = attrs.d;
  if (typeof d === "string" && d) {
    const tokens = d.match(/[a-zA-Z]|-?\d*\.?\d+(?:e[-+]?\d+)?/g) ?? [];
    let i = 0,
      command = "",
      cx = 0,
      cy = 0,
      sx = 0,
      sy = 0;
    const next = () => parseFloat(tokens[i++]);
    while (i < tokens.length) {
      if (/[a-zA-Z]/.test(tokens[i])) command = tokens[i++];
      const relative = command === command.toLowerCase();
      const upper = command.toUpperCase();
      if (upper === "Z") {
        cx = sx;
        cy = sy;
        continue;
      }
      if (upper === "M" || upper === "L" || upper === "T") {
        const x = next(),
          y = next();
        cx = relative ? cx + x : x;
        cy = relative ? cy + y : y;
        if (upper === "M") {
          sx = cx;
          sy = cy;
          command = relative ? "l" : "L";
        }
        add(cx, cy);
      } else if (upper === "H") {
        const x = next();
        cx = relative ? cx + x : x;
        add(cx, cy);
      } else if (upper === "V") {
        const y = next();
        cy = relative ? cy + y : y;
        add(cx, cy);
      } else if (upper === "C") {
        const x1 = next(),
          y1 = next(),
          x2 = next(),
          y2 = next(),
          x = next(),
          y = next();
        const bx = relative ? cx : 0,
          by = relative ? cy : 0;
        add(bx + x1, by + y1);
        add(bx + x2, by + y2);
        cx = bx + x;
        cy = by + y;
        add(cx, cy);
      } else if (upper === "S" || upper === "Q") {
        const x1 = next(),
          y1 = next(),
          x = next(),
          y = next();
        const bx = relative ? cx : 0,
          by = relative ? cy : 0;
        add(bx + x1, by + y1);
        cx = bx + x;
        cy = by + y;
        add(cx, cy);
      } else if (upper === "A") {
        next();
        next();
        next();
        next();
        next();
        const x = next(),
          y = next();
        cx = relative ? cx + x : x;
        cy = relative ? cy + y : y;
        add(cx, cy);
      } else if (upper === "V" || upper === "H" || upper === "Z") {
        continue;
      } else {
        i++;
      }
    }
  } else if (attrs.cx !== undefined || attrs.rx !== undefined) {
    const cx = Number(attrs.cx ?? 0),
      cy = Number(attrs.cy ?? 0),
      rx = Number(attrs.rx ?? 0),
      ry = Number(attrs.ry ?? 0);
    add(cx - rx, cy - ry);
    add(cx + rx, cy + ry);
  } else if (attrs.x1 !== undefined || attrs.y1 !== undefined) {
    add(Number(attrs.x1 ?? 0), Number(attrs.y1 ?? 0));
    add(Number(attrs.x2 ?? 0), Number(attrs.y2 ?? 0));
  } else if (attrs.x !== undefined || attrs.y !== undefined) {
    const x = Number(attrs.x ?? 0),
      y = Number(attrs.y ?? 0),
      w = Number(attrs.width ?? 0),
      h = Number(attrs.height ?? 0);
    add(x, y);
    add(x + w, y + h);
  }
  if (!points.length) return null;
  let minX = Infinity,
    minY = Infinity,
    maxX = -Infinity,
    maxY = -Infinity;
  for (const [px, py] of points) {
    minX = Math.min(minX, px);
    minY = Math.min(minY, py);
    maxX = Math.max(maxX, px);
    maxY = Math.max(maxY, py);
  }
  const pad = Math.max(0, Number(attrs.strokeWidth ?? 0) / 2 || 0);
  return { x: minX - pad, y: minY - pad, width: maxX - minX + pad * 2, height: maxY - minY + pad * 2 };
}

// Apply a matrix string of the form "matrix(a b c d e f)" to a box.
export function transformBox(box, matrix) {
  if (!box) return null;
  const match = /matrix\(\s*([^)]+)\)/.exec(matrix ?? "");
  if (!match) return box;
  const [a, b, c, d, e, f] = match[1].trim().split(/[ ,]+/).map(Number);
  const corners = [
    [box.x, box.y],
    [box.x + box.width, box.y],
    [box.x, box.y + box.height],
    [box.x + box.width, box.y + box.height],
  ].map(([x, y]) => [a * x + c * y + e, b * x + d * y + f]);
  const xs = corners.map((p) => p[0]),
    ys = corners.map((p) => p[1]);
  const minX = Math.min(...xs),
    minY = Math.min(...ys);
  return { x: minX, y: minY, width: Math.max(...xs) - minX, height: Math.max(...ys) - minY };
}

export function boxesIntersect(a, b) {
  return (
    !!a &&
    !!b &&
    a.x < b.x + b.width &&
    a.x + a.width > b.x &&
    a.y < b.y + b.height &&
    a.y + a.height > b.y
  );
}
