import {
  AlignmentButton,
  BH,
  LH,
  Nw,
  PlusIcon,
  PropertyButton,
  PropertyGroup,
  PropertyRow,
  React,
  ValuePicker,
  W6,
  XIcon,
  ZEn,
  defineMessages,
  nEn,
  rw,
  useIntl,
  useProperty,
  useSceneManager,
} from "../runtime.js";

function SlotEntry({ name, onDelete }) {
  let intl = useIntl();
  return (
    <div className="group flex items-center text-xxs">
      <span className="min-w-0 flex-1 truncate">{name}</span>
      <AlignmentButton
        icon={XIcon}
        tooltip={intl.formatMessage({
          id: `properties.slot.remove`,
          defaultMessage: `Remove slot`,
        })}
        className="opacity-0 group-hover:opacity-100 focus-visible:opacity-100"
        onClick={onDelete}
      />
    </div>
  );
}

function SlotChoice({ name, onSelect }) {
  return (
    <PropertyButton className="w-full justify-start" onClick={onSelect}>
      <span className="truncate">{name}</span>
    </PropertyButton>
  );
}

function jG(arg1, arg2) {
  return arg1.properties.resolved.name ?? arg2.formatMessage(Nw(arg1.type));
}

function tFn(arg1, arg2, arg3) {
  let value = new Set(arg2),
    items = [],
    items2 = [];
  for (let value2 of arg1.documentManager.documents.values())
    value2.isValid() && items2.push(value2.rootNode);
  for (; items2.length > 0; ) {
    let result = items2.pop();
    result.reusable && !value.has(result) && items.push(result);
    for (let value2 of result.children) items2.push(value2);
  }
  items.sort((left, right) => jG(left, arg3).localeCompare(jG(right, arg3)));
  return items;
}

function SlotSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    [value, value2] = useProperty(ZEn),
    ref = React.useRef(null),
    [open, setOpen] = React.useState(false);
  if (value === rw || value == null) return null;
  let { slot, isSlotInstance, hasDefaultContent } = value;
  return slot == null || !hasDefaultContent || (isSlotInstance && slot.length === 0) ? null : (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.slot.title`,
          defaultMessage: `Slot`,
        })}
      >
        {!isSlotInstance && (
          <ValuePicker
            values={open ? tFn(sceneManager, slot, intl) : []}
            valueKey={(arg1) => arg1.localID.toString()}
            renderItem={(arg1) => <span>{jG(arg1, intl)}</span>}
            onFilter={(event, arg2) =>
              arg2.properties.resolved.name?.toLowerCase().includes(event.toLowerCase()) ?? false
            }
            onCommit={(event) => {
              setOpen(false);
              event != null &&
                value2({
                  kind: nEn.Add,
                  component: event,
                });
            }}
            open={open}
            onOpenChange={setOpen}
            anchorRef={ref}
          >
            <AlignmentButton ref={ref} icon={PlusIcon} />
          </ValuePicker>
        )}
      </PropertyRow>
      {isSlotInstance
        ? slot.map((item) => (
            <SlotChoice
              name={jG(item, intl)}
              onSelect={() => {
                value2({
                  kind: nEn.Insert,
                  component: item,
                });
              }}
              key={item.localID}
            />
          ))
        : slot.map((item) => (
            <SlotEntry
              name={jG(item, intl)}
              onDelete={() => {
                value2({
                  kind: nEn.Remove,
                  component: item,
                });
              }}
              key={item.localID}
            />
          ))}
    </PropertyGroup>
  );
}

var rFn = {
  name: `Slot`,
  useAvailable() {
    let result = BH(),
      result2 = LH(ZEn);
    return result === 1 && result2 !== rw && result2 != null;
  },
  Panel: SlotSection,
};
var MG = defineMessages({
  alignCenter: {
    id: `properties.stroke.alignCenter`,
    defaultMessage: `Center`,
    description: `Stroke drawn centered on the shape outline`,
  },
  alignInside: {
    id: `properties.stroke.alignInside`,
    defaultMessage: `Inside`,
    description: `Stroke drawn inside the shape outline`,
  },
  alignOutside: {
    id: `properties.stroke.alignOutside`,
    defaultMessage: `Outside`,
    description: `Stroke drawn outside the shape outline`,
  },
  joinMiter: {
    id: `properties.stroke.joinMiter`,
    defaultMessage: `Miter`,
    description: `Line join style with sharp corners`,
  },
  joinRound: {
    id: `properties.stroke.joinRound`,
    defaultMessage: `Round`,
    description: `Line join style with rounded corners`,
  },
  joinBevel: {
    id: `properties.stroke.joinBevel`,
    defaultMessage: `Bevel`,
    description: `Line join style with cut-off corners`,
  },
  capNone: {
    id: `properties.stroke.capNone`,
    defaultMessage: `None`,
    description: `Line cap style that ends exactly at the endpoint`,
  },
  capRound: {
    id: `properties.stroke.capRound`,
    defaultMessage: `Round`,
    description: `Line cap style with a rounded end`,
  },
  capSquare: {
    id: `properties.stroke.capSquare`,
    defaultMessage: `Square`,
    description: `Line cap style with a square end`,
  },
  dashSolid: {
    id: `properties.stroke.dashSolid`,
    defaultMessage: `Solid`,
    description: `Stroke style drawn as one continuous line`,
  },
  dashDashed: {
    id: `properties.stroke.dashDashed`,
    defaultMessage: `Dashed`,
    description: `Stroke style drawn as repeating dashes and gaps`,
  },
  dashCustom: {
    id: `properties.stroke.dashCustom`,
    defaultMessage: `Custom`,
    description: `Stroke style with a typed dash and gap pattern`,
  },
});
var iFn = [
  {
    value: W6.Center,
    label: MG.alignCenter,
  },
  {
    value: W6.Inside,
    label: MG.alignInside,
  },
  {
    value: W6.Outside,
    label: MG.alignOutside,
  },
];

export { MG, iFn, rFn };
