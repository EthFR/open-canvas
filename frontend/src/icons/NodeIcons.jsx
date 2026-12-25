import {
  AlignStartHorizontalIcon,
  AlignStartVerticalIcon,
  BlocksIcon,
  CircleIcon,
  CodeXmlIcon,
  DiamondIcon,
  GlobeIcon,
  ImageIcon,
  Logger,
  O2,
  PenGlyph32,
  QGt,
  SquareDashedIcon,
  SquareIcon,
  T6,
  TriangleAlertIcon,
  TypeIcon,
  z6,
} from "../runtime.js";

var nodeIconsLogger = new Logger(`editor:node-icons`);
function Adn(arg1) {
  if (!arg1.supportsImageFill()) return false;
  if (arg1.properties.resolved.fills) {
    for (let value of arg1.properties.resolved.fills) if (value.type === T6.Image) return true;
  }
  return false;
}

function jdn(arg1) {
  if (O2(arg1)) return BlocksIcon;
  if (arg1.reusable) return PenGlyph32;
  if (arg1.prototype && arg1.isUnique) return DiamondIcon;
  let layoutMode = arg1.properties.resolved.layoutMode;
  if (layoutMode === z6.Horizontal) return AlignStartHorizontalIcon;
  if (layoutMode === z6.Vertical) return AlignStartVerticalIcon;
  if (Adn(arg1)) return ImageIcon;
  let type = arg1.type;
  switch (type) {
    case `frame`:
      return QGt;
    case `group`:
      return SquareDashedIcon;
    case `rectangle`:
      return SquareIcon;
    case `ellipse`:
      return CircleIcon;
    case `text`:
      return TypeIcon;
    case `broken_ref`:
      return TriangleAlertIcon;
    case `script`:
      return CodeXmlIcon;
    case `browser`:
      return GlobeIcon;
    case `icon`:
    case `path`:
    case `line`:
    case `polygon`:
    case `note`:
    case `page`:
    case `root`:
      return SquareIcon;
    default: {
      let value = type;
      nodeIconsLogger.warn(`Unknown layer type for icon:`, value);
      return SquareIcon;
    }
  }
}

export { jdn };
