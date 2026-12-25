import {
  C5,
  ChevronDownIcon,
  ColorInput,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuPortal,
  DropdownMenuSeparator,
  DropdownMenuSub,
  DropdownMenuSubContent,
  DropdownMenuSubTrigger,
  DropdownMenuTrigger,
  EllipsisIcon,
  FormattedMessage,
  Logger,
  PenGlyph12,
  PenGlyph13,
  PenGlyph14,
  PenGlyph15,
  PenGlyph16,
  PenGlyph17,
  PenGlyph18,
  PenGlyph19,
  PlusIcon,
  PropertyInput,
  Qj,
  React,
  Ucr,
  VariableField,
  Wcr,
  XIcon,
  bT,
  classNames,
  j4,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function VariablesPanel({ onClose, boundsRef }) {
  let ref = React.useRef(new Map()),
    memo = React.useMemo(
      () => (arg1) => {
        let result = ref.current.get(arg1);
        result || ((result = crypto.randomUUID()), ref.current.set(arg1, result));
        return result;
      },
      [],
    ),
    intl = useIntl(),
    sceneManager = useSceneManager(),
    isReadonly = sceneManager.scenegraph.isReadonly,
    variableManager = sceneManager.variableManager,
    [{ themeAxes: value, currentThemeAxis: value2, variables: value3 }, dispatchState] =
      React.useReducer(
        (arg1, arg2) => {
          switch (arg2.type) {
            case `merge`: {
              let value4,
                value5 = new Map(arg2.themeAxes.map((item) => [item.name, item]));
              value4 =
                arg1.themeAxes.length === arg2.themeAxes.length &&
                arg1.themeAxes.every((item) => value5.has(item.name))
                  ? arg1.themeAxes.map((item) => value5.get(item.name))
                  : arg2.themeAxes;
              let value6 =
                value4.find(({ name }) => name === arg1.currentThemeAxis?.name) ??
                (value4.length === 0 ? void 0 : value4[0]);
              return {
                themeAxes: value4,
                currentThemeAxis: value6,
                variables: FX(arg2.allVariables, value6, value4),
              };
            }
            case `replace`:
              return {
                themeAxes: arg2.themeAxes,
                currentThemeAxis: arg2.currentThemeAxis,
                variables: arg2.variables,
              };
          }
          return arg1;
        },
        null,
        () => {
          let result = $cr(variableManager),
            value4 = result.length === 0 ? void 0 : result[0];
          return {
            themeAxes: result,
            currentThemeAxis: value4,
            variables: FX(
              Array.from(variableManager.variables.values()).filter(
                (item) => item.document.id === void 0,
              ),
              value4,
              result,
            ),
          };
        },
      );
  React.useEffect(() => {
    dispatchState({
      type: `replace`,
      themeAxes: value,
      currentThemeAxis: value2,
      variables: FX(
        Array.from(variableManager.variables.values()).filter((item) => item.document.id === void 0),
        value2,
        value,
      ),
    });
  }, [variableManager, value2, value]);
  let callback = React.useCallback(() => {
    dispatchState({
      type: `merge`,
      themeAxes: $cr(variableManager),
      allVariables: Array.from(variableManager.variables.values()).filter(
        (item) => item.document.id === void 0,
      ),
    });
  }, [variableManager]);
  React.useEffect(() => {
    let handleAction = () => callback();
    variableManager.addListener(handleAction);
    return () => variableManager.removeListener(handleAction);
  }, [variableManager, callback]);
  let callback2 = React.useCallback(
      (arg1, arg2) => {
        if (variableManager.variables.has(arg2)) return false;
        let result = sceneManager.scenegraph.beginUpdate();
        return result
          ? (result.renameVariable(arg1, arg2),
            sceneManager.scenegraph.commitBlock(result, {
              undo: true,
            }),
            dispatchState({
              type: `replace`,
              themeAxes: value,
              currentThemeAxis: value2,
              variables: value3,
            }),
            true)
          : false;
      },
      [variableManager, value, value2, value3],
    ),
    [state, setState] = React.useState(),
    [state2, setState2] = React.useState(),
    callback3 = React.useCallback(
      (arg1) => {
        let result = sceneManager.scenegraph.beginUpdate();
        if (!result) return;
        let result2 = result.addVariable(
          C5(arg1, (arg12) => variableManager.variables.has(arg12)),
          sceneManager.documentManager.document,
          arg1,
        );
        result.setVariable(
          result2,
          value2?.values.map((arg12) => ({
            value: result2.defaultValue,
            theme: new Map([[value2.name, arg12]]),
          })) ?? [
            {
              value: result2.defaultValue,
            },
          ],
        );
        sceneManager.scenegraph.commitBlock(result, {
          undo: true,
        });
        setState(result2);
        dispatchState({
          type: `replace`,
          themeAxes: value,
          currentThemeAxis: value2,
          variables: [...value3, result2],
        });
      },
      [variableManager, value3, value2, value],
    ),
    callback4 = React.useCallback(() => {
      let value4 = new Map(variableManager.themes);
      value4.size === 0 &&
        value4.set(`Theme`, {
          name: `Theme`,
          document: sceneManager.documentManager.document,
          values: [`Default`],
        });
      let result = C5(`Theme`, (arg1) => value4.has(arg1)),
        items = [`Default`];
      value4.set(result, {
        name: result,
        document: sceneManager.documentManager.document,
        values: items,
      });
      let result2 = sceneManager.scenegraph.beginUpdate();
      if (!result2) return;
      result2.setThemes(Array.from(value4.values()));
      sceneManager.scenegraph.commitBlock(result2, {
        undo: true,
      });
      let options = {
        name: result,
        values: items,
      };
      dispatchState({
        type: `replace`,
        themeAxes: [
          ...(value.length === 0
            ? [
                {
                  name: `Theme`,
                  values: [`Default`],
                },
              ]
            : value),
          options,
        ],
        currentThemeAxis: options,
        variables: value3,
      });
    }, [variableManager, value, value3]),
    callback5 = React.useCallback(() => {
      let result = C5(`Variant`, (arg1) => value2?.values.includes(arg1) ?? false),
        options = {
          name: value2?.name ?? `Theme`,
          isLocal: true,
          values: [...(value2?.values ?? [`Default`]), result],
        },
        value4 = options.values[options.values.length - 2],
        result2 = sceneManager.scenegraph.beginUpdate();
      if (!result2) return;
      let value5 = new Map(variableManager.themes);
      value5.set(options.name, {
        name: options.name,
        document: sceneManager.documentManager.document,
        values: options.values,
      });
      result2.setThemes(Array.from(value5.values()));
      for (let value7 of value3)
        result2.setVariable(
          value7,
          options.values.map((item) => ({
            value: IX(variableManager, value7, {
              name: options.name,
              value: item === result ? value4 : item,
            }),
            theme: new Map([[options.name, item]]),
          })),
        );
      sceneManager.scenegraph.commitBlock(result2, {
        undo: true,
      });
      let value6;
      if (value2) {
        let result3 = value.indexOf(value2);
        value6 = value.toSpliced(result3, 1, options);
      } else value6 = [options];
      dispatchState({
        type: `replace`,
        themeAxes: value6,
        currentThemeAxis: options,
        variables: value3,
      });
    }, [variableManager, value, value2, value3]),
    callback6 = React.useCallback(
      (arg1) => {
        let result = sceneManager.scenegraph.beginUpdate();
        result &&
          (result.deleteVariable(arg1.name),
          sceneManager.scenegraph.commitBlock(result, {
            undo: true,
          }),
          dispatchState({
            type: `replace`,
            themeAxes: value,
            currentThemeAxis: value2,
            variables: value3.toSpliced(value3.indexOf(arg1), 1),
          }));
      },
      [value, value2, value3],
    ),
    callback7 = React.useCallback(
      (arg1) => {
        let result = sceneManager.scenegraph.beginUpdate();
        if (!result) return;
        let result2 = result.addVariable(
          C5(arg1.type, (arg12) => variableManager.variables.has(arg12)),
          sceneManager.documentManager.document,
          arg1.type,
        );
        result.setVariable(result2, structuredClone(arg1.values));
        sceneManager.scenegraph.commitBlock(result, {
          undo: true,
        });
        setState(result2);
        dispatchState({
          type: `replace`,
          themeAxes: value,
          currentThemeAxis: value2,
          variables: [...value3, result2],
        });
      },
      [variableManager, value, value2, value3],
    ),
    callback8 = React.useCallback(
      (arg1, arg2) => {
        let result = sceneManager.scenegraph.beginUpdate();
        result &&
          (result.setVariable(
            arg1,
            arg2.values.map((item) => ({
              value: IX(variableManager, arg1, {
                name: arg2.name,
                value: item,
              }),
              theme: new Map([[arg2.name, item]]),
            })),
          ),
          sceneManager.scenegraph.commitBlock(result, {
            undo: true,
          }),
          setState2(arg1),
          dispatchState({
            type: `replace`,
            themeAxes: value,
            currentThemeAxis: arg2,
            variables: value3.toSpliced(value3.indexOf(arg1, 1)),
          }));
      },
      [sceneManager.scenegraph, variableManager, value, value3],
    ),
    callback9 = React.useCallback(
      (arg1, arg2) => {
        let result = sceneManager.scenegraph.beginUpdate();
        if (!result) return;
        result.setThemes(
          Array.from(variableManager.themes.entries()).map(([value4, value5]) =>
            value4 === value2?.name
              ? {
                  name: value5.name,
                  document: value5.document,
                  values: value5.values.toSpliced(value5.values.indexOf(arg1), 1, arg2),
                }
              : value5,
          ),
        );
        let handleAction = (arg12) => {
          if (arg12.properties.theme && arg12.properties.theme.get(value2.name) === arg1) {
            let value4 = new Map(arg12.properties.theme);
            value4.set(value2.name, arg2);
            result.update(arg12, {
              theme: value4,
            });
          }
          arg12.children.forEach(handleAction);
        };
        handleAction(sceneManager.documentManager.document.rootNode);
        for (let value4 of value3)
          result.setVariable(
            value4,
            value4.values.map(({ value: value5, theme }) => ({
              value: value5,
              theme:
                theme &&
                new Map(
                  theme
                    .entries()
                    .map(([value6, value7]) => [
                      value6,
                      value6 === value2?.name && value7 === arg1 ? arg2 : value7,
                    ]),
                ),
            })),
          );
        sceneManager.scenegraph.commitBlock(result, {
          undo: true,
        });
        let result2 = structuredClone(value2);
        result2.values.splice(result2.values.indexOf(arg1), 1, arg2);
        dispatchState({
          type: `replace`,
          themeAxes: value.toSpliced(value.indexOf(value2), 1, result2),
          currentThemeAxis: result2,
          variables: value3,
        });
      },
      [
        sceneManager.scenegraph,
        variableManager,
        value2,
        value,
        value3,
        sceneManager.documentManager.document.rootNode,
      ],
    ),
    callback10 = React.useCallback(
      (arg1) => {
        let result = sceneManager.scenegraph.beginUpdate();
        if (!result) return;
        let value4 = new Map(
          Array.from(variableManager.themes.entries()).map(([value5, value6]) =>
            value5 === value2?.name
              ? [
                  value5,
                  {
                    name: value6.name,
                    document: value6.document,
                    values: value6.values.toSpliced(value6.values.indexOf(arg1), 1),
                  },
                ]
              : [value5, value6],
          ),
        );
        for (let value5 of value3)
          result.setVariable(
            value5,
            value4.get(value2.name).values.map((item) => ({
              value: IX(variableManager, value5, {
                name: value2.name,
                value: item,
              }),
              theme: new Map([[value2.name, item]]),
            })),
          );
        result.setThemes(Array.from(value4.values()));
        let handleAction = (arg12) => {
          if (arg12.properties.theme?.get(value2.name) === arg1) {
            let value5 = new Map(arg12.properties.theme);
            value5.delete(value2.name);
            result.update(arg12, {
              theme: value5,
            });
          }
          arg12.children.forEach(handleAction);
        };
        handleAction(sceneManager.documentManager.document.rootNode);
        sceneManager.scenegraph.commitBlock(result, {
          undo: true,
        });
        let result2 = structuredClone(value2);
        result2.values.splice(result2.values.indexOf(arg1), 1);
        dispatchState({
          type: `replace`,
          themeAxes: value.toSpliced(value.indexOf(value2), 1, result2),
          currentThemeAxis: result2,
          variables: value3,
        });
      },
      [
        sceneManager.scenegraph,
        variableManager,
        value2,
        value,
        value3,
        sceneManager.documentManager.document.rootNode,
      ],
    ),
    callback11 = React.useCallback(
      (arg1, arg2) => {
        let result = sceneManager.scenegraph.beginUpdate();
        if (!result) return;
        result.setThemes(
          Array.from(variableManager.themes.entries()).map(([value4, value5]) =>
            value4 === arg1.name
              ? {
                  name: arg2,
                  document: value5.document,
                  values: value5.values,
                }
              : value5,
          ),
        );
        let handleAction = (arg12) => {
          if (arg12.properties.theme?.has(arg1.name)) {
            let value4 = new Map(arg12.properties.theme);
            value4.set(arg2, value4.get(arg1.name));
            value4.delete(arg1.name);
            result.update(arg12, {
              theme: value4,
            });
          }
          arg12.children.forEach(handleAction);
        };
        handleAction(sceneManager.documentManager.document.rootNode);
        for (let value4 of variableManager.variables.values())
          value4.values.find((item) => item.theme?.has(arg1.name)) &&
            result.setVariable(
              value4,
              arg1.values.map((item) => ({
                value: IX(variableManager, value4, {
                  name: arg1.name,
                  value: item,
                }),
                theme: new Map([[arg2, item]]),
              })),
            );
        sceneManager.scenegraph.commitBlock(result, {
          undo: true,
        });
        let result2 = structuredClone(arg1);
        result2.name = arg2;
        dispatchState({
          type: `replace`,
          themeAxes: value.toSpliced(value.indexOf(arg1), 1, result2),
          currentThemeAxis: value2 === arg1 ? result2 : value2,
          variables: value3,
        });
      },
      [variableManager, value, value2, value3],
    ),
    callback12 = React.useCallback(
      (arg1) => {
        let result = sceneManager.scenegraph.beginUpdate();
        if (!result) return;
        let value4 = new Map(variableManager.themes);
        value4.delete(arg1.name);
        result.setThemes(Array.from(value4.values()));
        let handleAction = (arg12) => {
          if (arg12.properties.theme?.has(arg1.name)) {
            let value5 = new Map(arg12.properties.theme);
            value5.delete(arg1.name);
            result.update(arg12, {
              theme: value5,
            });
          }
          arg12.children.forEach(handleAction);
        };
        handleAction(sceneManager.documentManager.document.rootNode);
        let result2 = FX([...variableManager.variables.values()], arg1, value);
        for (let value5 of result2) result.deleteVariable(value5.name);
        for (let value5 of variableManager.variables.values())
          value5.values.find((item) => item.theme?.has(arg1.name)) &&
            result.setVariable(
              value5,
              value5.values.map(({ value: value6, theme }) => ({
                value: value6,
                theme:
                  theme && new Map(theme.entries().filter(([value7, value8]) => value7 !== arg1.name)),
              })),
            );
        sceneManager.scenegraph.commitBlock(result, {
          undo: true,
        });
        let result3 = value.indexOf(arg1);
        dispatchState({
          type: `replace`,
          themeAxes: value.toSpliced(result3, 1),
          currentThemeAxis: value2 === arg1 ? value[Math.abs(result3 - 1)] : value2,
          variables: value3,
        });
      },
      [variableManager, value, value2, value3],
    ),
    callback13 = React.useCallback(
      (arg1) =>
        dispatchState({
          type: `replace`,
          themeAxes: value,
          currentThemeAxis: arg1,
          variables: value3,
        }),
      [value, value3],
    ),
    callback14 = React.useCallback(
      (arg1) => {
        if (!arg1) return;
        let variable = arg1.getVariable();
        variable === state
          ? (arg1.focusNameField(), setState(void 0))
          : variable === state2 &&
            value3.includes(variable) &&
            (arg1.scrollIntoView(), setState2(void 0));
      },
      [value3, state, state2],
    ),
    { panelRef, panelStyle, dragHandleProps, resizeHandleProps } = Ucr({
      defaultWidth: 640,
      defaultHeight: 480,
      minWidth: 400,
      maxWidth: 900,
      minHeight: 300,
      maxHeight: 800,
      defaultCorner: `top-left`,
      boundsRef,
      leftOffset: 2,
      toolbarWidth: Wcr,
      manageDimensions: true,
      storageKey: `pencil-variables-panel-corner`,
    });
  React.useEffect(() => {
    let handleAction = (arg1) => {
      arg1.key === `Escape` && onClose();
    };
    document.addEventListener(`keydown`, handleAction);
    return () => document.removeEventListener(`keydown`, handleAction);
  }, [onClose]);
  return (
    <div
      ref={panelRef}
      role="dialog"
      aria-label={intl.formatMessage({
        id: `variables.panel.label`,
        defaultMessage: `Variables`,
      })}
      className={classNames(
        `absolute z-50 bg-island rounded-island island-shine shadow-island overflow-hidden flex text-xxs flex-col pointer-events-auto`,
      )}
      style={panelStyle}
      onMouseMove={resizeHandleProps.onMouseMove}
      onMouseDown={resizeHandleProps.onMouseDown}
      onMouseLeave={resizeHandleProps.onMouseLeave}
    >
      <div
        role="toolbar"
        aria-label={intl.formatMessage({
          id: `variables.panel.toolbarLabel`,
          defaultMessage: `Variables panel controls and drag handle`,
        })}
        className="handle flex flex-row pl-2 pb-2 pr-1 mt-2 border-b cursor-grab active:cursor-grabbing"
        data-drag-handle
        onMouseDown={dragHandleProps.onMouseDown}
      >
        {value.length === 0 ? (
          <VariableMenu
            selected
            name={intl.formatMessage({
              id: `variables.panel.defaultThemeAxis`,
              defaultMessage: `Theme`,
              description: `Placeholder name of the theme axis tab when the document has none`,
            })}
          />
        ) : (
          value.map((item) => (
            <VariableMenu
              selected={item === value2}
              name={item.name}
              onSelect={() => callback13(item)}
              onRename={isReadonly ? void 0 : (arg1) => callback11(item, arg1)}
              onDelete={value.length > 1 && !isReadonly ? () => callback12(item) : void 0}
              key={item.name}
            />
          ))
        )}
        {!isReadonly && (
          <button
            type="button"
            className="p-1"
            onClick={callback4}
            aria-label={intl.formatMessage({
              id: `variables.panel.addThemeAxis`,
              defaultMessage: `Add theme`,
            })}
          >
            <PlusIcon className="size-3" />
          </button>
        )}
        <button
          type="button"
          className="ml-auto mr-1 p-1"
          onClick={onClose}
          aria-label={intl.formatMessage({
            id: `variables.panel.close`,
            defaultMessage: `Close`,
          })}
        >
          <XIcon className="size-4" />
        </button>
      </div>
      <div className="overflow-auto min-h-0 px-px">
        <table className="w-full table-fixed">
          <thead className="sticky top-0 bg-card z-[1]">
            <tr>
              <th className="p-2 pl-3 text-left w-[30%]">
                <FormattedMessage id="variables.panel.nameColumn" defaultMessage="Name" />
              </th>
              {value2?.values.map((arg1) => (
                <VariableName
                  value={arg1}
                  onRename={isReadonly ? void 0 : (arg12) => callback9(arg1, arg12)}
                  onDelete={value2.values.length > 1 && !isReadonly ? () => callback10(arg1) : void 0}
                  key={arg1}
                />
              )) ?? (
                <th className="p-2 text-left">
                  <FormattedMessage id="variables.panel.valueColumn" defaultMessage="Value" />
                </th>
              )}
              {!isReadonly && (
                <th className="p-1 pr-2 w-9 text-center">
                  <button
                    type="button"
                    className="p-1"
                    onClick={callback5}
                    aria-label={intl.formatMessage({
                      id: `variables.panel.addThemeValue`,
                      defaultMessage: `Add theme value`,
                    })}
                  >
                    <PlusIcon className="size-4" />
                  </button>
                </th>
              )}
            </tr>
            <tr>
              <th
                colSpan={(value2?.values.length ?? 1) + 1 + +!isReadonly}
                className="h-[0.5px] bg-secondary"
              />
            </tr>
          </thead>
          <tbody>
            {value3.map((item) => (
              <VariableRow
                ref={callback14}
                variable={item}
                name={item.name}
                isReadonly={isReadonly}
                themeAxes={value}
                currentThemeAxis={value2}
                handleRename={callback2}
                handleDelete={callback6}
                handleDuplicate={callback7}
                handleMove={callback8}
                key={memo(item)}
              />
            ))}
          </tbody>
        </table>
      </div>
      <div className="flex flex-row p-2 gap-2 border-t mt-auto ">
        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <button
              type="button"
              className="hover:bg-secondary p-1 rounded-sm flex flex-row items-center gap-1 whitespace-nowrap "
            >
              <PlusIcon className="size-3" />
              <FormattedMessage id="variables.panel.addVariable" defaultMessage="Add variable" />
              <ChevronDownIcon className="size-2" />
            </button>
          </DropdownMenuTrigger>
          <DropdownMenuPortal>
            <DropdownMenuContent>
              <DropdownMenuItem className="text-xxs" onSelect={() => PX(() => callback3(`color`))}>
                <PenGlyph14 className="size-3" />
                <FormattedMessage id="variables.panel.type.color" defaultMessage="Color" />
              </DropdownMenuItem>
              <DropdownMenuItem className="text-xxs" onSelect={() => PX(() => callback3(`number`))}>
                <PenGlyph13 className="size-3" />
                <FormattedMessage id="variables.panel.type.number" defaultMessage="Number" />
              </DropdownMenuItem>
              <DropdownMenuItem className="text-xxs" onSelect={() => PX(() => callback3(`string`))}>
                <PenGlyph12 className="size-3" />
                <FormattedMessage id="variables.panel.type.string" defaultMessage="String" />
              </DropdownMenuItem>
              <DropdownMenuItem className="text-xxs" onSelect={() => PX(() => callback3(`boolean`))}>
                <PenGlyph15 className="size-3" />
                <FormattedMessage id="variables.panel.type.boolean" defaultMessage="Boolean" />
              </DropdownMenuItem>
            </DropdownMenuContent>
          </DropdownMenuPortal>
        </DropdownMenu>
      </div>
    </div>
  );
}

function VariableMenu({ name, selected, onSelect, onRename, onDelete }) {
  let [open, setOpen] = React.useState(false),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState(false),
    callback = React.useCallback(
      (arg1) => {
        switch (arg1.key) {
          case `Enter`:
            onRename?.(arg1.currentTarget.value);
          case `Escape`:
            (arg1.preventDefault(), setState2(false));
        }
      },
      [onRename],
    );
  return (
    <div
      className="flex flex-row whitespace-nowrap"
      onMouseEnter={() => setState(true)}
      onMouseLeave={() => setState(false)}
    >
      {state2 ? (
        <input
          ref={(element) => {
            state3 && (element?.focus(), element?.select(), setState3(false));
          }}
          className={classNames(`field-sizing-content rounded-sm p-1`, selected && `bg-secondary`)}
          type="text"
          defaultValue={name}
          onKeyDown={callback}
          onBlur={() => setState2(false)}
        />
      ) : (
        <button
          type="button"
          className={classNames(`rounded-sm p-1`, selected && `bg-secondary`)}
          onClick={onSelect}
        >
          {name}
        </button>
      )}
      {(onRename || onDelete) && (
        <DropdownMenu
          open={open}
          onOpenChange={(event) => {
            setState(false);
            setOpen(event);
          }}
        >
          <DropdownMenuTrigger asChild>
            <button
              type="button"
              className={classNames(
                `pl-1 pr-3 hover:text-sidebar-foreground`,
                !(state || open || selected) && `invisible`,
              )}
            >
              <ChevronDownIcon className="size-2" />
            </button>
          </DropdownMenuTrigger>
          <DropdownMenuPortal>
            <DropdownMenuContent>
              {onRename && (
                <DropdownMenuItem
                  onSelect={() =>
                    PX(() => {
                      setState2(true);
                      setState3(true);
                    })
                  }
                >
                  <PenGlyph18 />
                  <FormattedMessage id="variables.menu.rename" defaultMessage="Rename" />
                </DropdownMenuItem>
              )}
              {onDelete && (
                <DropdownMenuItem onSelect={() => PX(() => onDelete())}>
                  <PenGlyph19 />
                  <FormattedMessage id="variables.menu.delete" defaultMessage="Delete" />
                </DropdownMenuItem>
              )}
            </DropdownMenuContent>
          </DropdownMenuPortal>
        </DropdownMenu>
      )}
    </div>
  );
}

function VariableName({ value, onRename, onDelete }) {
  let [open, setOpen] = React.useState(false),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState(false),
    callback = React.useCallback(
      (arg1) => {
        switch (arg1.key) {
          case `Enter`:
            onRename?.(arg1.currentTarget.value);
          case `Escape`:
            (arg1.preventDefault(), setState2(false));
        }
      },
      [onRename],
    );
  return (
    <th
      className="p-2 text-left"
      onMouseEnter={() => setState(true)}
      onMouseLeave={() => setState(false)}
    >
      <div className="flex flex-row">
        {state2 ? (
          <input
            ref={(element) => {
              state3 && (element?.focus(), element?.select(), setState3(false));
            }}
            className="field-sizing-content"
            type="text"
            defaultValue={value}
            onKeyDown={callback}
            onBlur={() => setState2(false)}
          />
        ) : (
          <span>{value}</span>
        )}
        {(onRename || onDelete) && (
          <DropdownMenu
            open={open}
            onOpenChange={(event) => {
              setState(false);
              setOpen(event);
            }}
          >
            <DropdownMenuTrigger asChild>
              <button
                type="button"
                className={classNames(
                  `pl-1 pr-3 hover:text-sidebar-foreground`,
                  ((!state && !open) || state2) && `invisible`,
                )}
              >
                <ChevronDownIcon className="size-2" />
              </button>
            </DropdownMenuTrigger>
            <DropdownMenuPortal>
              <DropdownMenuContent>
                {onRename && (
                  <DropdownMenuItem
                    onSelect={() =>
                      PX(() => {
                        setState2(true);
                        setState3(true);
                      })
                    }
                  >
                    <PenGlyph18 />
                    <FormattedMessage id="variables.menu.rename" defaultMessage="Rename" />
                  </DropdownMenuItem>
                )}
                {onDelete && (
                  <DropdownMenuItem onSelect={() => PX(() => onDelete())}>
                    <PenGlyph19 />
                    <FormattedMessage id="variables.menu.delete" defaultMessage="Delete" />
                  </DropdownMenuItem>
                )}
              </DropdownMenuContent>
            </DropdownMenuPortal>
          </DropdownMenu>
        )}
      </div>
    </th>
  );
}

var VariableRow = React.memo(function ({
  ref,
  variable,
  name,
  isReadonly,
  themeAxes,
  currentThemeAxis,
  handleRename,
  handleDelete,
  handleDuplicate,
  handleMove,
}) {
  let ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    callback = React.useCallback((arg1) => {
      arg1 && ref2.current?.scrollIntoView();
      ref2.current?.focus();
      setTimeout(() => ref2.current?.select(), 0);
    }, []),
    callback2 = React.useCallback(
      (arg1) => {
        !handleRename(variable, arg1) && ref2.current && (ref2.current.value = variable.name);
      },
      [handleRename, variable],
    );
  React.useImperativeHandle(
    ref,
    () => ({
      getVariable: () => variable,
      focusNameField: () => callback(true),
      scrollIntoView: () => ref3.current?.scrollIntoView(),
    }),
    [variable, callback],
  );
  return (
    <tr ref={ref3} className="border-b" key={variable.name}>
      <td className="p-2 pr-0">
        <PropertyInput
          className="font-sans focus:outline-none focus-visible:ring-0"
          inputRef={ref2}
          value={name}
          onCommit={callback2}
          readOnly={isReadonly}
          icon={VariableTypeIcon(variable.type)}
          iconClassName="text-sidebar-secondary"
          allowArrowKeysChange={false}
        />
      </td>
      {currentThemeAxis?.values.map((arg1) => (
        <td className="p-2 pr-0 last:pr-2" key={arg1}>
          <VariableEditor
            variable={variable}
            isReadonly={isReadonly}
            themeAxis={{
              name: currentThemeAxis.name,
              value: arg1,
            }}
            key={`${currentThemeAxis.name}-${arg1}`}
          />
        </td>
      )) ?? (
        <td className="p-2 pr-0 last:pr-2">
          <VariableEditor variable={variable} isReadonly={isReadonly} />
        </td>
      )}
      {!isReadonly && (
        <td className="text-center">
          <DropdownMenu>
            <DropdownMenuTrigger asChild>
              <button type="button" className="p-1">
                <EllipsisIcon className="size-4" />
              </button>
            </DropdownMenuTrigger>
            <DropdownMenuPortal>
              <DropdownMenuContent>
                <DropdownMenuItem onSelect={() => PX(() => callback(false))}>
                  <PenGlyph18 />
                  <FormattedMessage id="variables.menu.rename" defaultMessage="Rename" />
                </DropdownMenuItem>
                <DropdownMenuItem onSelect={() => PX(() => handleDuplicate(variable))}>
                  <PenGlyph16 />
                  <FormattedMessage id="variables.menu.duplicate" defaultMessage="Duplicate" />
                </DropdownMenuItem>
                {themeAxes.length > 1 && (
                  <DropdownMenuSub>
                    <DropdownMenuSubTrigger>
                      <PenGlyph17 />
                      <FormattedMessage id="variables.menu.moveTo" defaultMessage="Move to…" />
                    </DropdownMenuSubTrigger>
                    <DropdownMenuPortal>
                      <DropdownMenuSubContent>
                        {themeAxes
                          .filter((item) => item !== currentThemeAxis)
                          .map((item) => (
                            <DropdownMenuItem
                              onSelect={() => handleMove(variable, item)}
                              key={item.name}
                            >
                              {item.name}
                            </DropdownMenuItem>
                          ))}
                      </DropdownMenuSubContent>
                    </DropdownMenuPortal>
                  </DropdownMenuSub>
                )}
                <DropdownMenuSeparator />
                <DropdownMenuItem onSelect={() => handleDelete(variable)}>
                  <PenGlyph19 />
                  <FormattedMessage id="variables.menu.delete" defaultMessage="Delete" />
                </DropdownMenuItem>
              </DropdownMenuContent>
            </DropdownMenuPortal>
          </DropdownMenu>
        </td>
      )}
    </tr>
  );
});
function VariableEditor({ variable, isReadonly, themeAxis }) {
  let sceneManager = useSceneManager(),
    variableManager = sceneManager.variableManager,
    [state, setState] = React.useState(IX(variableManager, variable, themeAxis)),
    callback = React.useCallback(
      (arg1, arg2) => {
        if (arg1 instanceof bT && arg1.hasDependency(variable)) {
          let result = j4();
          Qj.error(
            result.formatMessage({
              id: `variables.toast.invalidAssignment`,
              defaultMessage: `Invalid variable assignment`,
            }),
            {
              description: result.formatMessage(
                {
                  id: `variables.toast.circularDependency`,
                  defaultMessage: `“{variable}” can’t refer to “{reference}” because it would create a circular dependency`,
                },
                {
                  variable: variable.name,
                  reference: arg1.name,
                },
              ),
            },
          );
          return;
        }
        let value = themeAxis
          ? variableManager.themes.get(themeAxis.name).values.map((item) => ({
              value:
                item === themeAxis.value
                  ? arg1
                  : IX(variableManager, variable, {
                      name: themeAxis.name,
                      value: item,
                    }),
              theme: new Map([[themeAxis.name, item]]),
            }))
          : [
              {
                value: arg1,
              },
            ];
        arg2.setVariable(variable, value);
      },
      [variableManager, themeAxis?.name, themeAxis?.value, sceneManager.scenegraph, variable],
    );
  React.useEffect(() => {
    let handleAction = () => setState(IX(variableManager, variable, themeAxis));
    variable.addListener(handleAction);
    return () => variable.removeListener(handleAction);
  }, [variableManager, variable, themeAxis?.name, themeAxis?.value]);
  return <VariableCell type={variable.type} value={state} onCommit={isReadonly ? void 0 : callback} />;
}

function VariableCell({ type, value, onCommit }) {
  switch (type) {
    case `boolean`:
      return <VariableColor value={value} onCommit={onCommit} />;
    case `string`:
      return (
        <PropertyInput
          className="font-sans focus:outline-none focus-visible:ring-0"
          variables="string"
          displayVariableName
          value={value}
          icon={VariableTypeIcon(type)}
          iconClassName="text-sidebar-secondary"
          allowArrowKeysChange={false}
          readOnly={!onCommit}
          onCommit={(event, arg2) => {
            event === void 0 ? onCommit?.(``, arg2) : onCommit?.(event, arg2);
          }}
        />
      );
    case `number`:
      return (
        <PropertyInput
          className="focus:outline-none focus-visible:ring-0"
          variables="number"
          displayVariableName
          value={value}
          allowArrowKeysChange
          icon={VariableTypeIcon(type)}
          iconClassName="text-sidebar-secondary"
          readOnly={!onCommit}
          onCommit={(event, arg2) => {
            if (event === void 0) onCommit?.(0, arg2);
            else if (typeof event == `string`) {
              let result = parseFloat(event);
              if (Number.isNaN(result)) return;
              onCommit?.(result, arg2);
            } else onCommit?.(event, arg2);
          }}
        />
      );
    case `color`:
      return (
        <ColorInput
          className="h-6 text-xxs focus:outline-none focus-visible:ring-0"
          value={value}
          readOnly={!onCommit}
          onChange={(event, arg2) => onCommit?.(event, arg2)}
        />
      );
  }
}

function VariableColor({ value, onCommit }) {
  let value2 = value instanceof bT ? value : void 0;
  return (
    <VariableField
      value={value}
      readOnly={!onCommit}
      className="h-6 gap-1.5"
      pickerClassName="ml-auto"
      onCommit={(event, arg2) => onCommit?.(event ?? false, arg2)}
    >
      {value2 && <span className="truncate text-[#D480FF]">{value2.name}</span>}
    </VariableField>
  );
}

function VariableTypeIcon(value) {
  switch (value) {
    case `boolean`:
      return <PenGlyph15 />;
    case `string`:
      return <PenGlyph12 />;
    case `number`:
      return <PenGlyph13 />;
    case `color`:
      return <PenGlyph14 />;
  }
}

function PX(arg1) {
  setTimeout(arg1, 200);
}

function $cr(arg1) {
  return Array.from(arg1.themes.values())
    .filter((item) => item.document.id === void 0)
    .map((item) => ({
      name: item.name,
      values: [...item.values],
    }))
    .sort((left, right) => left.name.localeCompare(right.name));
}

function FX(arg1, arg2, arg3) {
  return arg1
    .filter(
      (item) =>
        !arg2 || (item.values.find((item2) => item2.theme)?.theme?.has(arg2.name) ?? arg2 === arg3[0]),
    )
    .sort((left, right) => left.name.localeCompare(right.name));
}

function IX(arg1, arg2, arg3) {
  let value = new Map(arg1.defaultTheme);
  arg3 && value.set(arg3.name, arg3.value);
  return arg2.getValue(value);
}

var cloudDocumentPreviewLogger = new Logger(`editor:cloud-document-preview`);
var tlr = class {
  constructor(arg1) {
    this.changed = false;
    this.capturing = false;
    this.disposed = false;
    this.onModified = () => {
      this.changed = true;
      this.schedule();
    };
    this.options = arg1;
    arg1.sceneManager.eventEmitter.on(`document-modified`, this.onModified);
  }
  markStale() {
    this.changed = true;
    this.schedule();
  }
  dispose() {
    this.disposed = true;
    clearTimeout(this.timer);
    this.timer = void 0;
    this.options.sceneManager.eventEmitter.off(`document-modified`, this.onModified);
  }
  now() {
    return this.options.now?.() ?? Date.now();
  }
  schedule() {
    if (this.disposed || this.capturing || this.timer !== void 0) return;
    let result = this.now(),
      value = result + (this.options.settleMs ?? 3e4),
      value2 =
        this.lastCaptureAt === void 0 ? value : this.lastCaptureAt + (this.options.intervalMs ?? 3e5);
    this.timer = setTimeout(
      () => {
        this.timer = void 0;
        this.capture();
      },
      Math.max(value, value2) - result,
    );
  }
  async capture() {
    if (!this.disposed && this.changed) {
      this.capturing = true;
      this.changed = false;
      this.lastCaptureAt = this.now();
      try {
        let value = await this.options.render(this.options.sceneManager);
        value && value.byteLength > 0 && !this.disposed && (await this.options.upload(value));
      } catch (error) {
        cloudDocumentPreviewLogger.warn(`Failed to store the cloud document preview`, error);
        this.changed = true;
      } finally {
        this.capturing = false;
        this.changed && this.schedule();
      }
    }
  }
};
var nlr = 6;

export { VariablesPanel, nlr, tlr };
