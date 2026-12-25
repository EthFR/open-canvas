import {
  AlignmentButton,
  BH,
  C5,
  FI,
  J,
  LH,
  O2,
  P2,
  PlusIcon,
  PropertyAction,
  PropertyGroup,
  PropertyInput,
  PropertyRow,
  PropertySelect,
  Qj,
  React,
  SIe,
  Tooltip,
  TriangleAlertIcon,
  X2,
  XIcon,
  XTn,
  classNames,
  definePropertySelector,
  iL,
  j2,
  q2,
  rw,
  useIntl,
  useSceneManager,
  vIe,
  xIe,
} from "../runtime.js";

function VariantButton({ children, onClick }) {
  return (
    <Tooltip content={children}>
      <span
        className="inline-flex items-center"
        onClick={(event) => {
          onClick && (event.stopPropagation(), onClick());
        }}
      >
        <TriangleAlertIcon className="size-4 relative top-[-1px] shrink-0 text-amber-700 dark:text-amber-400" />
      </span>
    </Tooltip>
  );
}

function HFn(arg1) {
  let options = {
    normal: [],
    italic: [],
  };
  for (let value of arg1.styles) {
    let value2 = value.italic ? options.italic : options.normal;
    if (value.axes) {
      let result = value.axes.find((item) => item.tag === `wght`);
      if (result) {
        let value3 = result.start ?? 100,
          value4 = result.end ?? 900;
        for (let value5 of XTn) value5 >= value3 && value5 <= value4 && value2.push(value5);
        continue;
      }
    }
    value.weight && value2.push(value.weight);
  }
  options.normal.sort((left, right) => left - right);
  options.italic.sort((left, right) => left - right);
  return options;
}

var UFn = -1;
var WFn = `property`;
var GFn = `value`;
var KFn = {};
var qFn = new Map();
var JFn = definePropertySelector({
  dependencies: {
    anyNode: [`variants`, `variantClause`, J.variant, `prototype`, `reusable`, `children`],
  },
  read(arg1) {
    let options = {};
    O2(arg1) &&
      (options.container = {
        node: arg1,
        axes: arg1.variants,
        unreachable: vIe(arg1),
      });
    let value = arg1.isUnique ? j2(arg1) : void 0;
    value &&
      (options.component = {
        node: arg1,
        axes: value.variants,
        clause: arg1.variantClause,
      });
    let result = P2(arg1);
    result?.variants &&
      (options.instance = {
        node: arg1,
        axes: result.variants,
        variant: arg1.properties.variant ?? qFn,
      });
    return options.container || options.component || options.instance ? options : KFn;
  },
  equal(arg1, arg2) {
    return (
      arg1.container?.node === arg2.container?.node &&
      arg1.container?.axes === arg2.container?.axes &&
      YFn(arg1.container?.unreachable, arg2.container?.unreachable) &&
      arg1.component?.node === arg2.component?.node &&
      arg1.component?.axes === arg2.component?.axes &&
      arg1.component?.clause === arg2.component?.clause &&
      arg1.instance?.node === arg2.instance?.node &&
      arg1.instance?.axes === arg2.instance?.axes &&
      arg1.instance?.variant === arg2.instance?.variant
    );
  },
});
function YFn(arg1, arg2) {
  return (
    arg1 === arg2 ||
    (arg1 !== void 0 &&
      arg2 !== void 0 &&
      arg1.length === arg2.length &&
      arg1.every((item, index) => item === arg2[index]))
  );
}

function XFn(arg1) {
  return [...arg1].sort(([value], [value2]) => value.localeCompare(value2));
}

function ZFn(arg1) {
  return arg1.size === 1 ? arg1.keys().next().value : void 0;
}

function VariantAxis({ axis, value, options, onChange, labeled }) {
  return labeled ? (
    <div className="grid grid-cols-[4.5rem_minmax(0,1fr)] items-center gap-x-2 text-xxs">
      <span className="truncate text-muted-foreground" title={axis}>
        {axis}
      </span>
      <PropertySelect aria-label={axis} value={value} options={options} onChange={onChange} />
    </div>
  ) : (
    <PropertySelect aria-label={axis} value={value} options={options} onChange={onChange} />
  );
}

function VariantPicker({ node, axes, variant }) {
  let sceneManager = useSceneManager(),
    result = q2(axes, variant),
    handleAction = (arg1, arg2) => {
      let value;
      FI(sceneManager, (arg12) => {
        value = sceneManager.fileManager.setInstanceVariant(
          arg12,
          node,
          new Map(variant).set(arg1, arg2),
        );
      });
      value && value !== node && sceneManager.selectionManager.setSelection(new Set([value]));
    };
  return XFn(axes).map(([value, value2]) => (
    <VariantAxis
      axis={value}
      value={value2.indexOf(result.get(value) ?? ``)}
      options={value2.map((item, index) => ({
        value: index,
        label: item,
      }))}
      onChange={(event) => handleAction(value, value2[event])}
      labeled={axes.size > 1}
      key={value}
    />
  ));
}

function VariantClause({ node, axes, clause }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = intl.formatMessage({
      id: `properties.variants.anyValue`,
      defaultMessage: `Any`,
      description: `Variant axis option that matches every value of the axis`,
    }),
    handleAction = (arg1, arg2) => {
      let value = new Map(clause);
      arg2 === void 0 ? value.delete(arg1) : value.set(arg1, arg2);
      FI(sceneManager, (arg12) => {
        node.setVariantClause(arg12.rollback, value.size === 0 ? void 0 : value);
      });
    };
  return XFn(axes).map(([value, value2]) => {
    let value3 = clause?.get(value);
    return (
      <VariantAxis
        axis={value}
        value={value3 === void 0 ? UFn : value2.indexOf(value3)}
        options={[
          {
            value: UFn,
            label: result,
          },
          ...value2.map((item, index) => ({
            value: index,
            label: item,
          })),
        ]}
        onChange={(event) => handleAction(value, event === UFn ? void 0 : value2[event])}
        labeled={axes.size > 1}
        key={value}
      />
    );
  });
}

function tIn(arg1, arg2, arg3) {
  arg3 === void 0 ? FI(arg1, arg2) : Qj.error(arg3);
}

function VariantAxisEditor({ container, axes, axis, values }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    handleAction = (arg1) => {
      FI(sceneManager, (arg12) => X2(arg12, container, new Map(axes).set(axis, arg1)));
    };
  return (
    <div className="grid gap-1.5">
      <PropertyAction
        action={
          <AlignmentButton
            icon={PlusIcon}
            tooltip={intl.formatMessage({
              id: `properties.variants.addValue`,
              defaultMessage: `Add value`,
            })}
            onClick={() => handleAction([...values, C5(GFn, (arg1) => values.includes(arg1))])}
          />
        }
      >
        <div className="group/axis relative">
          <PropertyInput
            value={axis}
            className="pr-6 font-medium"
            onCommit={(event) => {
              let result = event.trim();
              result !== `` &&
                result !== axis &&
                tIn(
                  sceneManager,
                  (arg1) => xIe(arg1, container, axis, result),
                  axes.has(result)
                    ? intl.formatMessage(
                        {
                          id: `properties.variants.propertyExists`,
                          defaultMessage: `A property named {name} already exists`,
                        },
                        {
                          name: result,
                        },
                      )
                    : void 0,
                );
            }}
          />
          <AlignmentButton
            icon={XIcon}
            tooltip={intl.formatMessage({
              id: `properties.variants.removeProperty`,
              defaultMessage: `Remove property`,
            })}
            className={`absolute top-0 right-0 rounded-none rounded-r-sm opacity-0 group-hover/axis:opacity-100 focus-visible:opacity-100 [&_svg]:size-3`}
            onClick={() => {
              let value = new Map(axes);
              value.delete(axis);
              FI(sceneManager, (arg1) => X2(arg1, container, value));
            }}
          />
        </div>
      </PropertyAction>
      <div className="grid gap-px">
        {values.map((item, index) => (
          <div className="group/value relative pl-4" key={item}>
            <span
              aria-hidden
              className={classNames(
                `absolute left-1.5 w-2.5 border-l border-foreground/15`,
                index === 0 ? `-top-1.5` : `-top-px`,
                index === values.length - 1 ? `bottom-1/2 rounded-bl-sm border-b` : `bottom-0`,
              )}
            />
            {index !== values.length - 1 && (
              <span
                aria-hidden
                className="absolute top-1/2 left-[7px] w-[9px] border-t border-foreground/15"
              />
            )}
            <PropertyInput
              value={item}
              className={classNames(
                `rounded-none`,
                index === 0 && `rounded-t-sm`,
                index === values.length - 1 && `rounded-b-sm`,
                values.length > 1 && `pr-6`,
              )}
              onCommit={(event) => {
                let result = event.trim();
                result !== `` &&
                  result !== item &&
                  tIn(
                    sceneManager,
                    (arg1) => SIe(arg1, container, axis, item, result),
                    values.includes(result)
                      ? intl.formatMessage(
                          {
                            id: `properties.variants.valueExists`,
                            defaultMessage: `{axis} already has a value named {name}`,
                          },
                          {
                            axis,
                            name: result,
                          },
                        )
                      : void 0,
                  );
              }}
            />
            {values.length > 1 && (
              <AlignmentButton
                icon={XIcon}
                tooltip={intl.formatMessage({
                  id: `properties.variants.removeValue`,
                  defaultMessage: `Remove value`,
                })}
                className={classNames(
                  `absolute top-0 right-0 rounded-none opacity-0 group-hover/value:opacity-100 focus-visible:opacity-100 [&_svg]:size-3`,
                  index === 0 && `rounded-tr-sm`,
                  index === values.length - 1 && `rounded-br-sm`,
                )}
                onClick={() => handleAction(values.filter((item2) => item2 !== item))}
              />
            )}
          </div>
        ))}
      </div>
    </div>
  );
}

function VariantNode({ node }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    callback = React.useCallback(() => {
      sceneManager.highlightedNode === node && sceneManager.setHighlight();
    }, [sceneManager, node]);
  React.useEffect(() => callback, [callback]);
  return (
    <button
      type="button"
      className="rounded-xs text-foreground underline decoration-foreground/30 underline-offset-2 outline-none hover:decoration-foreground focus-visible:focus-ring"
      onMouseEnter={() => sceneManager.setHighlight(node)}
      onMouseLeave={callback}
      onClick={() => {
        sceneManager.selectionManager.setSelection(new Set([node]));
        sceneManager.camera.zoomToBounds(node.getWorldBounds(), 40, {
          animate: true,
          maxZoom: 1,
        });
      }}
    >
      {iL(node, intl)}
    </button>
  );
}

function VariantsSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = LH(JFn);
  if (result === rw) return null;
  let { container, component, instance } = result,
    items = [];
  if (container) {
    let { node, axes } = container;
    items.push(
      <PropertyGroup key={`container`}>
        <PropertyRow
          title={intl.formatMessage({
            id: `properties.variants.propertiesTitle`,
            defaultMessage: `Variant properties`,
          })}
        >
          <AlignmentButton
            icon={PlusIcon}
            tooltip={intl.formatMessage({
              id: `properties.variants.addProperty`,
              defaultMessage: `Add property`,
            })}
            onClick={() => {
              let result2 = C5(WFn, (arg1) => axes.has(arg1));
              FI(sceneManager, (arg1) => X2(arg1, node, new Map(axes).set(result2, [GFn])));
            }}
          />
        </PropertyRow>
        <div className="grid gap-3">
          {XFn(axes).map(([value, value2]) => (
            <VariantAxisEditor container={node} axes={axes} axis={value} values={value2} key={value} />
          ))}
        </div>
        {container.unreachable.length !== 0 && (
          <div className="flex gap-1.5 pt-1.5 text-xxs text-muted-foreground">
            <TriangleAlertIcon className="mt-px size-3 shrink-0 text-amber-600 dark:text-amber-400" />
            <span>
              {intl.formatMessage(
                {
                  id: `properties.variants.unreachable`,
                  defaultMessage: `{count, plural, one {{names} is} other {{names} are}} not reachable with any combination of property values.`,
                },
                {
                  count: container.unreachable.length,
                  names: intl.formatList(
                    container.unreachable.map((item) => <VariantNode node={item} key={item.id} />),
                  ),
                },
              )}
            </span>
          </div>
        )}
      </PropertyGroup>,
    );
  }
  component &&
    component.axes.size !== 0 &&
    items.push(
      <PropertyGroup key={`component`}>
        <PropertyRow
          title={
            ZFn(component.axes) ??
            intl.formatMessage({
              id: `properties.variants.componentTitle`,
              defaultMessage: `Variant`,
            })
          }
        />
        <VariantClause node={component.node} axes={component.axes} clause={component.clause} />
      </PropertyGroup>,
    );
  instance &&
    instance.axes.size !== 0 &&
    items.push(
      <PropertyGroup key={`instance`}>
        <PropertyRow
          title={
            ZFn(instance.axes) ??
            intl.formatMessage({
              id: `properties.variants.instanceTitle`,
              defaultMessage: `Variant`,
            })
          }
        />
        <VariantPicker node={instance.node} axes={instance.axes} variant={instance.variant} />
      </PropertyGroup>,
    );
  return items;
}

var aIn = {
  name: `Variants`,
  useAvailable() {
    let result = BH(),
      result2 = LH(JFn);
    return result === 1 && result2 !== rw && result2 !== KFn;
  },
  Panel: VariantsSection,
};

export { HFn, VariantButton, aIn };
