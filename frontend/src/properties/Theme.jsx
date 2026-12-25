import {
  AlignmentButton,
  FormattedMessage,
  J,
  MinusIcon,
  PlusIcon,
  PropertyAction,
  PropertyGroup,
  PropertyInput,
  PropertyRow,
  PropertySelect,
  REn,
  React,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectTriggerImpl,
  StrokeSection,
  defineMessages,
  ext,
  rw,
  useIntl,
  useProperty,
  useSceneManager,
  zH,
} from "../runtime.js";

function StrokeValue() {
  let [value, value2] = useProperty(REn),
    value3 = rw;
  if (value !== rw) {
    value3 = ``;
    for (let number = 0; number < value.length; number++)
      (number > 0 && (value3 += `, `), (value3 += Math.round(value[number] * 100) / 100));
  }
  return (
    <PropertyInput
      value={value3}
      draggable={false}
      onCommit={(event, arg2) => {
        let result = hFn(event);
        result != null && value2(result, arg2);
      }}
    />
  );
}

function hFn(arg1) {
  let items = [];
  for (let value of arg1.split(/[\s,]+/)) {
    if (value === ``) continue;
    let result = Number(value);
    if (!Number.isFinite(result) || result < 0) return;
    items.push(result);
  }
  return items;
}

var gFn = {
  name: `Stroke`,
  useAvailable() {
    return zH(J.strokeFills);
  },
  Panel: StrokeSection,
};
function _Fn() {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.variableManager.addListener(arg1),
        () => {
          sceneManager.variableManager.removeListener(arg1);
        }
      ),
      [sceneManager],
    );
  return React.useSyncExternalStore(callback, () => sceneManager.variableManager.themes);
}

function ThemeChoice({ value, values, onChange, onRemove }) {
  let intl = useIntl(),
    items = [];
  for (let value2 of values)
    items.push({
      value: value2,
      label: value2,
    });
  return (
    <PropertyAction
      action={
        <AlignmentButton
          icon={MinusIcon}
          tooltip={intl.formatMessage({
            id: `properties.theme.remove`,
            defaultMessage: `Remove theme`,
          })}
          onClick={onRemove}
        />
      }
    >
      <PropertySelect value={value} options={items} onChange={onChange} />
    </PropertyAction>
  );
}

function ThemeSection() {
  let intl = useIntl(),
    [value, value2] = useProperty(J.theme),
    value3 = value === rw ? rw : value.value,
    result = _Fn(),
    items = [];
  for (let [value5, value6] of result)
    (value3 !== rw && value3 != null && value3.has(value5)) ||
      items.push({
        id: value5,
        name: value6.name,
      });
  items.sort((left, right) => left.name.localeCompare(right.name));
  let handleAction = (arg1) => {
      let value5;
      value5 = value3 === rw || value3 == null ? new Map() : new Map(value3);
      value5.set(arg1, result.get(arg1).values[0]);
      value2(value5);
    },
    value4;
  if (value3 === rw)
    value4 = (
      <div className="text-xxs text-center text-muted-foreground">
        <FormattedMessage id="properties.theme.mixed" defaultMessage="Mixed themes" />
      </div>
    );
  else if (value3 != null) {
    let items2 = [];
    for (let value5 of value3) items2.push(value5);
    items2.sort((left, right) => ext(left[0]).localeCompare(ext(right[0])));
    let items3 = [];
    for (let [value5, value6] of items2)
      items3.push(
        <ThemeChoice
          value={value6}
          values={result.get(value5)?.values ?? [value6]}
          onChange={(event) => {
            let value7 = new Map(value3);
            value7.set(value5, event);
            value2(value7);
          }}
          onRemove={() => {
            let value7;
            value3.size !== 1 && ((value7 = new Map(value3)), value7.delete(value5));
            value2(value7);
          }}
          key={value5}
        />,
      );
    value4 = items3;
  }
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.theme.title`,
          defaultMessage: `Theme`,
        })}
      >
        {items.length !== 0 && (
          <Select
            value=""
            onValueChange={(event) => {
              event != null && event !== `` && handleAction(event);
            }}
          >
            <SelectTriggerImpl
              render={
                <AlignmentButton
                  icon={PlusIcon}
                  tooltip={intl.formatMessage({
                    id: `properties.theme.add`,
                    defaultMessage: `Add theme`,
                  })}
                />
              }
            />
            <SelectPopupWrapper side="bottom" align="end" alignItemWithTrigger={false}>
              <SelectContent finalFocus={false} className="max-h-72 *:max-h-72">
                {items.map(({ id: id2, name }) => (
                  <SelectItem value={id2} key={id2}>
                    {name}
                  </SelectItem>
                ))}
              </SelectContent>
            </SelectPopupWrapper>
          </Select>
        )}
      </PropertyRow>
      {value4}
    </PropertyGroup>
  );
}

var bFn = {
  name: `Theme`,
  useAvailable() {
    return _Fn().size !== 0;
  },
  Panel: ThemeSection,
};
var xFn = `.ttf,.otf,.woff,.woff2`;
var SFn = defineMessages({
  readFailed: {
    id: `properties.fonts.readFailed`,
    defaultMessage: `Could not read the file`,
  },
  invalidFont: {
    id: `properties.fonts.invalidFont`,
    defaultMessage: `File is not a valid font`,
  },
  importFailed: {
    id: `properties.fonts.importFailed`,
    defaultMessage: `Failed to import font file`,
  },
});

export { SFn, StrokeValue, bFn, gFn, xFn };
