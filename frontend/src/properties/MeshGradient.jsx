import {
  ColorInput,
  ColorSwatch,
  FS,
  FieldLabel,
  FormattedMessage,
  NHe,
  PenGlyph44,
  PenGlyph45,
  Popover,
  PopoverContent,
  PopoverTrigger,
  PropertyButton,
  PropertyRow,
  React,
  ToggleGroup,
  ToolbarToggle,
  d3,
  jkn,
  rw,
  sw,
  uDn,
  useIntl,
  useSceneManager,
} from "../runtime.js";

var MeshGridPicker = (0, React.memo)(function ({ max, columns, rows, onSelect }) {
  let intl = useIntl(),
    [state, setState] = React.useState(null),
    value = state ?? {
      width: columns,
      height: rows,
    };
  return (
    <div className="flex flex-col gap-1.5 items-start">
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.meshGradient.gridSize`,
          defaultMessage: `Grid Size`,
        })}
      />
      <div className="text-xxs text-muted-foreground text-center">
        {value.width}
        {` × `}
        {value.height}
      </div>
      <div
        className="inline-grid p-0.5 border border-input rounded bg-background"
        style={{
          gridTemplateColumns: `repeat(${max}, 24px)`,
          gridTemplateRows: `repeat(${max}, 24px)`,
        }}
        onMouseLeave={() => setState(null)}
      >
        {Array.from({
          length: max * max,
        }).map((item, index) => {
          let value2 = (index % max) + 1,
            value3 = Math.floor(index / max) + 1,
            value4 = value2 <= columns && value3 <= rows,
            value5 = state ? value2 <= state.width && value3 <= state.height : false;
          return (
            <button
              type="button"
              className="p-0.5 cursor-pointer"
              onMouseEnter={() => {
                setState({
                  width: value2,
                  height: value3,
                });
              }}
              onClick={() => {
                onSelect(value2, value3);
              }}
              key={index}
            >
              <div
                className={`w-full h-full rounded-[2px] border transition-colors ${value5 ? `border-primary` : `border-muted-foreground/20`} ${value4 ? `bg-primary/20` : ``}`}
              />
            </button>
          );
        })}
      </div>
    </div>
  );
});
var MeshGridPreview = (0, React.memo)(function ({ max, columns, rows, onSelect }) {
  let [open, setOpen] = React.useState(false),
    callback = React.useCallback(
      (arg1, arg2) => {
        onSelect(arg1, arg2);
        setOpen(false);
      },
      [onSelect],
    );
  return (
    <Popover open={open} onOpenChange={setOpen}>
      <PopoverTrigger asChild>
        <button
          type="button"
          className="relative w-full h-full border border-input rounded bg-background hover:bg-muted transition-colors cursor-pointer"
        >
          <div className="absolute inset-1 flex flex-col gap-0.5">
            {Array.from({
              length: rows,
            }).map((item, index) => (
              <div className="flex-1 flex gap-0.5" key={index}>
                {Array.from({
                  length: columns,
                }).map((item2, index2) => (
                  <div className="flex-1 rounded-[2px] border border-muted-foreground/20" key={index2} />
                ))}
              </div>
            ))}
          </div>
          <div className="absolute inset-0 flex items-center justify-center pointer-events-none">
            <span className="text-xxs font-medium px-1 rounded">
              {columns}
              {` × `}
              {rows}
            </span>
          </div>
        </button>
      </PopoverTrigger>
      <PopoverContent
        className="p-2"
        side="top"
        align="center"
        collisionPadding={8}
        style={{
          width: `max-content`,
        }}
      >
        <MeshGridPicker max={max} columns={columns} rows={rows} onSelect={callback} />
      </PopoverContent>
    </Popover>
  );
});
var dkn = 1;
var fkn = 5;
function MeshSelection({ selection, fill, theme, onChange }) {
  let value,
    value2 = false,
    value3 = true;
  for (let value4 of selection) {
    if (value4 < 0 || value4 >= fill.resolved.points.length) continue;
    let options = {
      value: fill.value.points[value4].color,
      resolved: fill.resolved.points[value4].color,
    };
    if (value == null) ((value = options), (value3 = true));
    else if (!uDn(value, options, NHe)) {
      value2 = true;
      break;
    }
  }
  return value3 ? (
    <ColorInput
      className="w-full h-6 flex"
      value={!value || value2 ? rw : value}
      theme={theme}
      onChange={(event, arg2) => {
        let items = [...fill.value.points];
        for (let value4 of selection)
          value4 < 0 ||
            value4 >= fill.resolved.points.length ||
            (items[value4] = {
              ...items[value4],
              color: event,
            });
        onChange(
          {
            ...fill.value,
            points: items,
          },
          arg2,
        );
      }}
    />
  ) : null;
}

function MeshGradientEditor({ fill, theme, onChange }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    [selection, setSelection] = React.useState(new Set()),
    [active, setActive] = React.useState(true),
    [active2, setActive2] = React.useState(true),
    columns = fill.resolved.columns,
    rows = fill.resolved.rows;
  React.useEffect(() => {
    let singleSelectedNode = sceneManager.selectionManager.getSingleSelectedNode();
    if (!singleSelectedNode) return;
    let value;
    sceneManager.stateManager.state instanceof sw
      ? (sceneManager.stateManager.state.setFill(singleSelectedNode, fill, onChange),
        (value = sceneManager.stateManager.state))
      : ((value = new sw(sceneManager, singleSelectedNode, fill, onChange)),
        sceneManager.stateManager.transitionTo(value));
    setSelection(value.selectedPoints);
    setActive(value.symmetricMode);
    setActive2(value.showOutline);
    value.setSelectionCallback(() => {
      setSelection(value.selectedPoints);
    });
    return () => {
      value.setSelectionCallback(void 0);
    };
  }, [sceneManager, fill, onChange]);
  React.useEffect(
    () => () => {
      sceneManager.stateManager.state instanceof sw &&
        sceneManager.stateManager.transitionTo(new FS(sceneManager));
    },
    [sceneManager],
  );
  let callback = React.useCallback(
      (arg1) => {
        setActive(arg1);
        sceneManager.stateManager.state instanceof sw &&
          (sceneManager.stateManager.state.symmetricMode = arg1);
      },
      [sceneManager],
    ),
    callback2 = React.useCallback(
      (arg1) => {
        setActive2(arg1);
        sceneManager.stateManager.state instanceof sw &&
          ((sceneManager.stateManager.state.showOutline = arg1), sceneManager.requestFrame());
      },
      [sceneManager],
    ),
    callback3 = React.useCallback(
      (arg1, arg2) => {
        let value = d3(dkn, arg1, fkn) + 1,
          value2 = d3(dkn, arg2, fkn) + 1;
        if (value === columns && value2 === rows) return;
        let result = jkn(
          value,
          value2,
          fill.value.points.map((item) => item.color),
        );
        onChange({
          ...fill.value,
          columns: value,
          rows: value2,
          points: result,
        });
        sceneManager.stateManager.state instanceof sw &&
          sceneManager.stateManager.state.setSelection(new Set());
      },
      [sceneManager, fill, onChange, columns, rows],
    ),
    callback4 = React.useCallback(() => {
      let items = [...fill.value.points];
      for (let value of selection) {
        if (value < 0 || value >= fill.resolved.points.length) continue;
        let value2 = 0.25 / Math.max(columns - 1, 1),
          value3 = 0.25 / Math.max(rows - 1, 1);
        items[value] = {
          ...items[value],
          leftHandle: [-value2, 0],
          rightHandle: [value2, 0],
          topHandle: [0, -value3],
          bottomHandle: [0, value3],
        };
      }
      onChange({
        ...fill.value,
        points: items,
      });
    }, [fill, columns, rows, selection, onChange]),
    callback5 = React.useCallback(() => {
      let items = [...fill.value.points];
      for (let value of selection) {
        if (value < 0 || value >= fill.resolved.points.length) continue;
        let result = Math.floor(value / columns),
          value2 = (value % columns) / Math.max(columns - 1, 1),
          value3 = result / Math.max(rows - 1, 1);
        items[value] = {
          ...items[value],
          position: [value2, value3],
        };
      }
      onChange({
        ...fill.value,
        points: items,
      });
    }, [fill, columns, rows, selection, onChange]),
    callback6 = React.useCallback(() => {
      let value =
          selection.size > 0 ? Array.from(selection) : fill.value.points.map((item, index) => index),
        result = value.map((item) => fill.value.points[item].color);
      for (let value2 = result.length - 1; value2 > 0; value2--) {
        let result2 = Math.floor(Math.random() * (value2 + 1));
        [result[value2], result[result2]] = [result[result2], result[value2]];
      }
      let items = [...fill.value.points];
      for (let number = 0; number < value.length; number++)
        items[value[number]] = {
          ...items[value[number]],
          color: result[number],
        };
      onChange({
        ...fill.value,
        points: items,
      });
    }, [fill, selection, onChange]);
  return (
    <div className="flex flex-col gap-2">
      <div className="grid grid-cols-2 gap-2">
        <div className="flex flex-col gap-1.5">
          <PropertyRow
            title={intl.formatMessage({
              id: `properties.meshGradient.grid`,
              defaultMessage: `Grid`,
            })}
          />
          <div className="flex-1">
            <MeshGridPreview max={fkn} columns={columns - 1} rows={rows - 1} onSelect={callback3} />
          </div>
        </div>
        <div className="flex flex-col gap-2">
          <div className="flex flex-col gap-1.5">
            <PropertyRow
              title={intl.formatMessage({
                id: `properties.meshGradient.mirroring`,
                defaultMessage: `Mirroring`,
              })}
            />
            <ToggleGroup>
              <ToolbarToggle
                tooltip={intl.formatMessage({
                  id: `properties.meshGradient.mirroredHandles`,
                  defaultMessage: `Mirrored handles`,
                })}
                active={active}
                onClick={() => callback(true)}
              >
                <PenGlyph44 />
              </ToolbarToggle>
              <ToolbarToggle
                tooltip={intl.formatMessage({
                  id: `properties.meshGradient.independentHandles`,
                  defaultMessage: `Independent handles`,
                })}
                active={!active}
                onClick={() => callback(false)}
              >
                <PenGlyph45 />
              </ToolbarToggle>
            </ToggleGroup>
          </div>
          <div className="flex flex-col gap-1.5">
            <PropertyRow
              title={intl.formatMessage({
                id: `properties.meshGradient.outline`,
                defaultMessage: `Outline`,
              })}
            />
            <ToggleGroup>
              <ToolbarToggle active={!active2} onClick={() => callback2(false)}>
                <FormattedMessage id="properties.meshGradient.outlineOff" defaultMessage="Off" />
              </ToolbarToggle>
              <ToolbarToggle active={active2} onClick={() => callback2(true)}>
                <FormattedMessage id="properties.meshGradient.outlineOn" defaultMessage="On" />
              </ToolbarToggle>
            </ToggleGroup>
          </div>
        </div>
      </div>
      <div className="flex flex-col gap-1.5">
        <div className="flex flex-col gap-1">
          <PropertyRow
            title={intl.formatMessage({
              id: `properties.meshGradient.colors`,
              defaultMessage: `Colors`,
            })}
          />
          <div className="flex flex-col gap-0.5">
            {Array.from({
              length: rows,
            }).map((item, index) => (
              <div className="flex-1 flex gap-0.5" key={index}>
                {Array.from({
                  length: columns,
                }).map((item2, index2) => {
                  let value = index * columns + index2,
                    value2 = fill.resolved.points[value],
                    result = selection.has(value);
                  return (
                    <button
                      type="button"
                      className="w-6 aspect-square rounded-sm outline-none"
                      onMouseDown={(event) => {
                        let state = sceneManager.stateManager.state;
                        if (state instanceof sw) {
                          if (event.shiftKey) {
                            let value3 = new Set(state.selectedPoints);
                            result ? value3.delete(value) : value3.add(value);
                            state.setSelection(value3);
                          } else state.setSelection(new Set([value]));
                        }
                      }}
                      key={index2}
                    >
                      <ColorSwatch
                        color={value2.color}
                        selected={result}
                        className="size-full rounded-sm"
                      />
                    </button>
                  );
                })}
              </div>
            ))}
          </div>
        </div>
        <PropertyButton onClick={callback6}>
          {selection.size > 0 ? (
            <FormattedMessage
              id="properties.meshGradient.shuffleSelectedColors"
              defaultMessage="Shuffle Selected Colors"
            />
          ) : (
            <FormattedMessage
              id="properties.meshGradient.shuffleColors"
              defaultMessage="Shuffle Colors"
            />
          )}
        </PropertyButton>
      </div>
      {selection.size > 0 ? (
        <div className="flex flex-col gap-1.5">
          <PropertyRow
            title={intl.formatMessage(
              {
                id: `properties.meshGradient.selectedPoints`,
                defaultMessage: `{count, plural, one {Selected Point} other {Selected Points}}`,
              },
              {
                count: selection.size,
              },
            )}
          />
          <FieldLabel
            label={intl.formatMessage({
              id: `properties.meshGradient.point`,
              defaultMessage: `Point`,
            })}
          >
            <PropertyButton onClick={callback5}>
              <FormattedMessage
                id="properties.meshGradient.resetPosition"
                defaultMessage="Reset Position"
              />
            </PropertyButton>
          </FieldLabel>
          <FieldLabel
            label={intl.formatMessage({
              id: `properties.meshGradient.handles`,
              defaultMessage: `Handles`,
            })}
          >
            <PropertyButton onClick={callback4}>
              <FormattedMessage id="properties.meshGradient.resetCurve" defaultMessage="Reset Curve" />
            </PropertyButton>
          </FieldLabel>
          <FieldLabel
            label={intl.formatMessage({
              id: `properties.meshGradient.color`,
              defaultMessage: `Color`,
            })}
          >
            <div className="flex gap-1">
              <MeshSelection selection={selection} fill={fill} theme={theme} onChange={onChange} />
            </div>
          </FieldLabel>
        </div>
      ) : (
        void 0
      )}
    </div>
  );
}

export { MeshGradientEditor };
