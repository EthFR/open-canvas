import {
  DiamondIcon,
  DiamondMinusIcon,
  Hx,
  QN,
  classNames,
  createContextScope,
  lNt,
  rw,
} from "../runtime.js";

function VariableMarker({ bound, highlighted }) {
  return bound ? (
    <DiamondMinusIcon
      className={classNames(
        `w-4 h-4 p-0.5 rounded-[4px] group-hover/variable:bg-purple/[0.15] group-focus-visible/variable:focus-ring`,
        highlighted ? `text-purple` : `text-purple/70`,
      )}
    />
  ) : (
    <DiamondIcon className="w-4 h-4 p-0.5 rounded-[4px] text-muted-foreground group-hover/variable:bg-foreground/[0.085] group-hover/variable:text-foreground group-focus-visible/variable:focus-ring" />
  );
}

var Pln = {
  backgroundImage: `
    linear-gradient(90deg, #000, #F00),
    linear-gradient(0deg, #000, #0F0),
    linear-gradient(-90deg, #000, #00F)
  `,
  backgroundBlendMode: `screen`,
};
function Fln(arg1, arg2, arg3) {
  return `rgb(${Math.round(arg1 * 255)} ${Math.round(arg2 * 255)} ${Math.round(arg3 * 255)})`;
}

function ColorSwatch({ color, selected = false, className }) {
  let value = Pln,
    text = `ring-1 ring-inset ring-foreground/[0.08]`;
  if (color !== rw) {
    value = lNt(color);
    let result = Hx(color);
    if (result != null && result[3] >= 1) {
      let value2 = 0.2126 * result[0] + 0.7152 * result[1] + 0.0722 * result[2],
        text2 = `transparent`;
      value2 > 0.7 && (text2 = Fln(result[0] * 0.86, result[1] * 0.86, result[2] * 0.86));
      let text3 = `transparent`;
      value2 < 0.15 &&
        (text3 = Fln(
          result[0] + (1 - result[0]) * 0.12,
          result[1] + (1 - result[1]) * 0.12,
          result[2] + (1 - result[2]) * 0.12,
        ));
      value = {
        ...value,
        "--swatch-edge-light": text2,
        "--swatch-edge-dark": text3,
      };
      text = `shadow-[inset_0_0_0_1px_var(--swatch-edge-light)] dark:shadow-[inset_0_0_0_1px_var(--swatch-edge-dark)]`;
    }
  }
  selected && (text = `ring-2 ring-light-blue`);
  return <div className={classNames(text, className)} style={value} />;
}

var RI = `Popover`;
var [Iln, Lln] = createContextScope(RI, [QN]);
var zI = QN();
var [Rln, BI] = Iln(RI);

export { BI, ColorSwatch, Iln, RI, Rln, VariableMarker, zI };
