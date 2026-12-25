import {
  ColorInput,
  ColorSwatch,
  FieldLabel,
  J,
  NHe,
  OU,
  PropertyGroup,
  PropertyRow,
  Tooltip,
  c3,
  l3,
  rw,
  useIntl,
  useProperty,
  xPn,
  zH,
} from "../runtime.js";

function NoteSection() {
  let intl = useIntl(),
    result = OU(),
    [value, value2] = useProperty(J.noteColor),
    value3,
    value4 = rw;
  value !== rw &&
    ((value3 = value.resolved ?? `#FEE484`),
    (value4 = {
      value: value.value ?? `#FEE484`,
      resolved: value3,
    }));
  let items = [];
  for (let value5 of xPn)
    items.push(
      <NoteColor
        label={intl.formatMessage(value5.label)}
        color={value5.color}
        selected={value3 != null && NHe(value3, value5.color)}
        onSelect={value2}
        key={value5.color}
      />,
    );
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.note.title`,
          defaultMessage: `Note`,
          description: `Sticky note`,
        })}
      />
      <div className="-mx-0.5 grid grid-cols-8">{items}</div>
      <FieldLabel
        label={intl.formatMessage({
          id: `properties.note.color`,
          defaultMessage: `Color`,
        })}
      >
        <ColorInput theme={result} showAlpha={false} value={value4} onChange={value2} />
      </FieldLabel>
    </PropertyGroup>
  );
}

function NoteColor({ label, color, selected, onSelect }) {
  function handleAction() {
    onSelect(color);
  }
  return (
    <Tooltip content={label}>
      <button
        type="button"
        aria-label={label}
        aria-pressed={selected}
        className="group flex h-7 items-center justify-center outline-none"
        onClick={handleAction}
      >
        <ColorSwatch
          color={color}
          selected={selected}
          className="size-5 rounded-full group-focus-visible:focus-ring"
        />
      </button>
    </Tooltip>
  );
}

var wPn = {
  name: `Note`,
  useAvailable() {
    return zH(J.noteColor);
  },
  Panel: NoteSection,
};
function TPn(arg1) {
  return c3(arg1 * -1);
}

function EPn(arg1) {
  return l3(arg1 * -1);
}

export { EPn, TPn, wPn };
