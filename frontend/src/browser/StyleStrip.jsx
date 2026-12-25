import {
  ALargeSmallIcon,
  AlignHorizontalSpaceBetweenIcon,
  AlignVerticalJustifyCenterIcon,
  BoldIcon,
  CrosshairIcon,
  FormattedMessage,
  GripVerticalIcon,
  LayoutDashboardIcon,
  MU,
  NU,
  PenGlyph10,
  PenGlyph39,
  Qj,
  React,
  SDn,
  ScanIcon,
  SeparatorVerticalIcon,
  SquareIcon,
  TypeIcon,
  VectorSquareIcon,
  Xj,
  ZO,
  classNames,
  defineMessages,
  j4,
  jU,
  jsxRuntime,
  lNt,
  useIntl,
  xDn,
} from "../runtime.js";

function StyleSwatch({ color, image }) {
  let value = image === void 0 ? void 0 : SDn(image),
    value2;
  value2 = value
    ? {
        ...ZO,
        backgroundImage: `${value}, ${ZO.backgroundImage}`,
        backgroundSize: `cover, ${ZO.backgroundSize}`,
        backgroundPosition: `0 0, ${ZO.backgroundPosition}`,
      }
    : color
      ? lNt(color)
      : ZO;
  return (
    <span aria-hidden className="h-4 w-4 shrink-0 rounded-[4px] border border-input" style={value2} />
  );
}

async function PU(arg1, arg2) {
  let result = j4();
  try {
    await navigator.clipboard.writeText(arg1);
    Qj.info(
      result.formatMessage(
        {
          id: `browser.styleStrip.copied`,
          defaultMessage: `{label} copied`,
        },
        {
          label: result.formatMessage(arg2),
        },
      ),
    );
  } catch {
    Qj.error(
      result.formatMessage({
        id: `browser.styleStrip.copyFailed`,
        defaultMessage: `Failed to copy to clipboard`,
      }),
    );
  }
}

var wDn = Xj({
  id: `browser.styleStrip.copyLabel`,
  defaultMessage: `Copy {label}`,
});
function TDn(arg1) {
  return arg1.replace(/[A-Z]/g, (arg12) => `-${arg12.toLowerCase()}`);
}

function EDn(arg1) {
  let styles = arg1.styles,
    items = [`width: ${arg1.width}px;`, `height: ${arg1.height}px;`];
  if (
    ((arg1.x !== void 0 || arg1.y !== void 0) &&
      items.push(`/* viewport: ${arg1.x ?? `—`}px, ${arg1.y ?? `—`}px */`),
    !styles)
  )
    return items.join(`
`);
  let handleAction = (arg12) => {
    let value = styles[arg12];
    value && items.push(`${TDn(arg12)}: ${value};`);
  };
  if (
    (handleAction(`position`),
    handleAction(`top`),
    handleAction(`right`),
    handleAction(`bottom`),
    handleAction(`left`),
    handleAction(`zIndex`),
    handleAction(`display`),
    handleAction(`flexDirection`),
    handleAction(`justifyContent`),
    handleAction(`alignItems`),
    handleAction(`gap`),
    styles.flex)
  ) {
    let { grow, shrink, basis } = styles.flex;
    items.push(`flex: ${grow} ${shrink} ${basis};`);
  }
  styles.backgroundImage
    ? items.push(`background: ${styles.backgroundImage};`)
    : styles.backgroundColor && items.push(`background-color: ${styles.backgroundColor};`);
  handleAction(`color`);
  styles.border &&
    items.push(
      styles.borderColor
        ? `border: ${styles.border} ${styles.borderColor};`
        : `border: ${styles.border};`,
    );
  handleAction(`borderRadius`);
  handleAction(`padding`);
  handleAction(`margin`);
  handleAction(`fontFamily`);
  handleAction(`fontSize`);
  handleAction(`fontWeight`);
  handleAction(`lineHeight`);
  handleAction(`opacity`);
  handleAction(`boxShadow`);
  return items.join(`
`);
}

function StyleValue({ label, display, copy, icon, prefix }) {
  let intl = useIntl();
  return (
    <button
      type="button"
      title={intl.formatMessage(wDn, {
        label: intl.formatMessage(label),
      })}
      onClick={() => void PU(copy, label)}
      className="inline-flex items-center gap-0.5 whitespace-nowrap rounded px-0.5 py-0.5 hover:bg-accent"
    >
      {icon}
      {prefix !== void 0 && <span className="text-muted-foreground/70">{prefix}</span>}
      <span>{display}</span>
    </button>
  );
}

function StyleGroup({ label, children }) {
  let intl = useIntl();
  return (
    <span
      title={intl.formatMessage(label)}
      className="flex shrink-0 items-center gap-0.5 rounded px-0.5 text-xxs text-foreground has-[[data-copy-all]:hover]:bg-accent"
    >
      {children}
    </span>
  );
}

function StyleCopyButton({ label, copy, icon, swatch, parts }) {
  let intl = useIntl(),
    value = swatch === void 0 ? void 0 : <StyleSwatch color={swatch} />,
    [value2] = parts;
  return value2 && parts.length === 1 ? (
    <StyleGroup label={label}>
      <StyleValue
        {...value2}
        icon={
          <jsxRuntime.Fragment>
            {icon}
            {value}
            {value2.icon}
          </jsxRuntime.Fragment>
        }
      />
    </StyleGroup>
  ) : (
    <StyleGroup label={label}>
      {(icon !== void 0 || value !== void 0) && (
        <button
          type="button"
          data-copy-all
          title={intl.formatMessage(wDn, {
            label: intl.formatMessage(label),
          })}
          onClick={() => void PU(copy, label)}
          className="inline-flex shrink-0 items-center gap-1 rounded px-0.5 py-0.5"
        >
          {icon}
          {value}
        </button>
      )}
      {parts.map((item, index) => (
        <React.Fragment key={item.label.id}>
          {index > 0 && item.sepBefore !== void 0 && (
            <span aria-hidden className="text-muted-foreground/50">
              {item.sepBefore}
            </span>
          )}
          <StyleValue {...item} />
        </React.Fragment>
      ))}
    </StyleGroup>
  );
}

function DDn(arg1) {
  return /^0+(\.0+)?(%|px|em|rem|)$/i.test(arg1.trim());
}

function ODn(arg1) {
  let { grow, shrink, basis } = arg1,
    result = DDn(basis),
    text = `flex: ${grow} ${shrink} ${basis}`,
    result2 = Number(grow),
    result3 = Number(shrink);
  if (result2 === 1 && result3 === 1 && result)
    return [
      {
        label: MU.flex,
        display: `flex-1`,
        copy: text,
      },
    ];
  if (result2 === 1 && result3 === 1 && basis === `auto`)
    return [
      {
        label: MU.flex,
        display: `flex-auto`,
        copy: text,
      },
    ];
  if (result2 === 0 && result3 === 0 && (basis === `auto` || result))
    return [
      {
        label: MU.flex,
        display: `flex-none`,
        copy: text,
      },
    ];
  if (result2 === 0 && result3 === 1 && basis === `auto`)
    return [
      {
        label: MU.flex,
        display: `flex-initial`,
        copy: text,
      },
    ];
  let items = [];
  result2 !== 0 &&
    items.push({
      label: MU.flexGrow,
      display: result2 === 1 ? `grow` : `grow-[${grow}]`,
      copy: `flex-grow: ${grow}`,
    });
  result3 !== 1 &&
    items.push({
      label: MU.flexShrink,
      display: result3 === 0 ? `shrink-0` : `shrink-[${shrink}]`,
      copy: `flex-shrink: ${shrink}`,
    });
  basis !== `auto` &&
    items.push({
      label: MU.flexBasis,
      display: result ? `basis-0` : `basis-[${basis}]`,
      copy: `flex-basis: ${basis}`,
    });
  return items;
}

function kDn(arg1) {
  let result = arg1.trim(),
    [value = result, value2 = value, value3 = value, value4 = value2] = result
      .split(/\s+/)
      .filter(Boolean);
  return [value, value2, value3, value4];
}

function ADn(arg1, arg2, arg3) {
  let value = xDn[arg1],
    [value2, value3, value4, value5] = kDn(arg3);
  return value2 === value3 && value3 === value4 && value4 === value5
    ? [
        {
          label: value.name,
          prefix: arg2,
          display: value2,
          copy: value2,
        },
      ]
    : [
        {
          label: value.top,
          prefix: `T`,
          display: value2,
          copy: value2,
        },
        {
          label: value.right,
          prefix: `R`,
          display: value3,
          copy: value3,
        },
        {
          label: value.bottom,
          prefix: `B`,
          display: value4,
          copy: value4,
        },
        {
          label: value.left,
          prefix: `L`,
          display: value5,
          copy: value5,
        },
      ];
}

function jDn(arg1, arg2) {
  return arg1.length > arg2 ? `${arg1.slice(0, arg2)}…` : arg1;
}

function PickedStyles({ picked }) {
  let styles = picked.styles,
    items = [
      {
        label: MU.width,
        display: `${picked.width}`,
        copy: `${picked.width}px`,
      },
      {
        label: MU.height,
        display: `${picked.height}`,
        copy: `${picked.height}px`,
        sepBefore: `×`,
      },
    ];
  styles?.display &&
    items.push({
      label: MU.display,
      display: styles.display,
      copy: styles.display,
      icon: <LayoutDashboardIcon className={NU} />,
    });
  styles?.flexDirection &&
    items.push({
      label: MU.flexDirection,
      display: styles.flexDirection,
      copy: styles.flexDirection,
    });
  styles?.justifyContent &&
    items.push({
      label: MU.justifyContent,
      display: styles.justifyContent,
      copy: styles.justifyContent,
      icon: <AlignHorizontalSpaceBetweenIcon className={NU} />,
    });
  styles?.alignItems &&
    items.push({
      label: MU.alignItems,
      display: styles.alignItems,
      copy: styles.alignItems,
      icon: <AlignVerticalJustifyCenterIcon className={NU} />,
    });
  styles?.gap &&
    items.push({
      label: MU.gap,
      display: styles.gap,
      copy: styles.gap,
      icon: <SeparatorVerticalIcon className={NU} />,
    });
  styles?.flex && items.push(...ODn(styles.flex));
  return (
    <StyleCopyButton
      label={MU.layout}
      copy={items.map((item) => item.copy).join(` `)}
      icon={<VectorSquareIcon className={NU} />}
      parts={items}
    />
  );
}

function PickedLayout({ picked }) {
  let styles = picked.styles,
    { x, y } = picked;
  if (x === void 0 && y === void 0 && !styles?.position) return null;
  let items = [];
  x !== void 0 &&
    items.push({
      label: MU.x,
      prefix: `X`,
      display: `${x}`,
      copy: `${x}px`,
    });
  y !== void 0 &&
    items.push({
      label: MU.y,
      prefix: `Y`,
      display: `${y}`,
      copy: `${y}px`,
    });
  styles?.position &&
    items.push({
      label: MU.position,
      display: styles.position,
      copy: styles.position,
    });
  for (let [value, value2, value3] of [
    [MU.top, `T`, styles?.top],
    [MU.right, `R`, styles?.right],
    [MU.bottom, `B`, styles?.bottom],
    [MU.left, `L`, styles?.left],
    [MU.zIndex, `Z`, styles?.zIndex],
  ])
    value3 &&
      items.push({
        label: value,
        prefix: value2,
        display: value3,
        copy: value3,
      });
  return (
    <StyleCopyButton
      label={MU.position}
      copy={items.map((item) => item.copy).join(` `)}
      icon={<CrosshairIcon className={NU} />}
      parts={items}
    />
  );
}

function StyleList({ styles }) {
  let backgroundImage = styles?.backgroundImage,
    backgroundColor = styles?.backgroundColor;
  if (!backgroundImage && !backgroundColor) return null;
  let value = backgroundImage ?? backgroundColor ?? ``,
    value2 = backgroundImage ? `background: ${backgroundImage}` : (backgroundColor ?? ``);
  return (
    <StyleGroup label={MU.fill}>
      <StyleValue
        label={MU.fill}
        display={jDn(value, 42)}
        copy={value2}
        icon={
          <jsxRuntime.Fragment>
            <PenGlyph39 className={NU} />
            <StyleSwatch color={backgroundImage ? void 0 : backgroundColor} image={backgroundImage} />
          </jsxRuntime.Fragment>
        }
      />
    </StyleGroup>
  );
}

function StyleTypography({ styles }) {
  return styles?.border ? (
    <StyleCopyButton
      label={MU.border}
      copy={styles.borderColor ? `${styles.border} ${styles.borderColor}` : styles.border}
      icon={<SquareIcon className={NU} />}
      swatch={styles.borderColor}
      parts={[
        {
          label: MU.border,
          display: styles.border,
          copy: styles.border,
        },
        ...(styles.borderColor
          ? [
              {
                label: MU.borderColor,
                display: styles.borderColor,
                copy: styles.borderColor,
              },
            ]
          : []),
      ]}
    />
  ) : null;
}

function StyleSpacing({ styles }) {
  return styles?.borderRadius ? (
    <StyleGroup label={MU.radius}>
      <StyleValue
        label={MU.radius}
        display={styles.borderRadius}
        copy={styles.borderRadius}
        icon={<ScanIcon className={NU} />}
      />
    </StyleGroup>
  ) : null;
}

function StyleDeclaration({ name, value }) {
  let intl = useIntl();
  if (!value) return null;
  let result = intl.formatMessage(xDn[name].name),
    result2 = ADn(name, result, value);
  return (
    <StyleCopyButton
      label={xDn[name].name}
      copy={value}
      icon={result2.length === 1 ? void 0 : <span className="text-muted-foreground/50">{result}</span>}
      parts={result2}
    />
  );
}

function StyleBorders({ styles }) {
  let items = [];
  styles?.fontFamily &&
    items.push({
      label: MU.fontFamily,
      display: styles.fontFamily,
      copy: styles.fontFamily,
    });
  styles?.color &&
    items.push({
      label: MU.color,
      display: styles.color,
      copy: styles.color,
      icon: <StyleSwatch color={styles.color} />,
    });
  styles?.fontSize &&
    items.push({
      label: MU.fontSize,
      display: styles.fontSize,
      copy: styles.fontSize,
      icon: <ALargeSmallIcon className={NU} />,
    });
  styles?.fontWeight &&
    items.push({
      label: MU.fontWeight,
      display: styles.fontWeight,
      copy: styles.fontWeight,
      icon: <BoldIcon className={NU} />,
    });
  styles?.lineHeight &&
    items.push({
      label: MU.lineHeight,
      display: styles.lineHeight,
      copy: styles.lineHeight,
      icon: <PenGlyph10 className={`${NU} opacity-70`} />,
    });
  return items.length === 0 ? null : (
    <StyleCopyButton
      label={MU.typography}
      copy={items.map((item) => item.copy).join(` `)}
      icon={<TypeIcon className={NU} />}
      parts={items}
    />
  );
}

function StyleEffects({ styles }) {
  if (!styles?.opacity) return null;
  let result = Math.round(Number.parseFloat(styles.opacity) * 100);
  return (
    <StyleGroup label={MU.opacity}>
      <StyleValue
        label={MU.opacity}
        display={Number.isFinite(result) ? `${result}%` : styles.opacity}
        copy={styles.opacity}
        icon={<span className="text-[9px] font-medium leading-none text-muted-foreground">{`%`}</span>}
      />
    </StyleGroup>
  );
}

function StyleColors({ styles }) {
  return styles?.boxShadow ? (
    <StyleGroup label={MU.shadow}>
      <StyleValue
        label={MU.shadow}
        display={jDn(styles.boxShadow, 28)}
        copy={styles.boxShadow}
        icon={<GripVerticalIcon className={NU} />}
      />
    </StyleGroup>
  ) : null;
}

var StyleStrip = (0, React.memo)(function ({ picked }) {
  let intl = useIntl(),
    styles = picked.styles,
    value = picked.className?.trim() || ``;
  return (
    <div
      className="flex w-full min-w-0 flex-shrink-0 items-center gap-1.5 overflow-x-auto py-1.5 pl-2 pr-2 scrollbar-hidden"
      onWheel={jU}
    >
      <span className="flex shrink-0 items-center gap-1">
        <button
          type="button"
          title={intl.formatMessage({
            id: `browser.styleStrip.copyAllStyles`,
            defaultMessage: `Copy all styles`,
          })}
          onClick={() => void PU(EDn(picked), MU.styles)}
          className="shrink-0 rounded p-0.5 text-xxs font-medium text-muted-foreground hover:bg-accent hover:text-foreground"
        >
          <FormattedMessage id="browser.styleStrip.style" defaultMessage="Style" />
        </button>
        <button
          type="button"
          title={
            value ||
            intl.formatMessage({
              id: `browser.styleStrip.noClass`,
              defaultMessage: `No class on this element`,
            })
          }
          disabled={!value}
          onClick={() => void PU(value, MU.className)}
          className="shrink-0 rounded p-0.5 text-xxs font-medium text-muted-foreground hover:bg-accent hover:text-foreground disabled:pointer-events-none disabled:opacity-40"
        >
          <FormattedMessage id="browser.styleStrip.class" defaultMessage="Class" />
        </button>
      </span>
      <PickedStyles picked={picked} />
      <PickedLayout picked={picked} />
      <StyleList styles={styles} />
      <StyleTypography styles={styles} />
      <StyleSpacing styles={styles} />
      <StyleDeclaration name="Padding" value={styles?.padding} />
      <StyleDeclaration name="Margin" value={styles?.margin} />
      <StyleBorders styles={styles} />
      <StyleEffects styles={styles} />
      <StyleColors styles={styles} />
    </div>
  );
});
var HDn = Xj({
  id: `browser.styleStrip.componentTitle`,
  defaultMessage: `Component: {name}`,
});
function PickedComponent({ label, componentName, isActive, sizeText, onSelect, buttonRef }) {
  let intl = useIntl(),
    value = label.split(/[#.]/)[0] || label,
    result = label.slice(value.length),
    [state, setState] = React.useState(false),
    ref = React.useRef(void 0),
    handleMouseEnter = () => {
      ref.current && clearTimeout(ref.current);
      setState(true);
    },
    handleMouseLeave = () => {
      ref.current && clearTimeout(ref.current);
      ref.current = setTimeout(() => setState(false), 1e3);
    };
  React.useEffect(
    () => () => {
      ref.current && clearTimeout(ref.current);
    },
    [],
  );
  let handleAction = (arg1) =>
    classNames(
      `overflow-hidden whitespace-nowrap transition-all duration-200 ease-out`,
      state ? `${arg1} opacity-70` : `max-w-0 opacity-0`,
    );
  return (
    <button
      ref={buttonRef}
      type="button"
      onClick={onSelect}
      onMouseEnter={handleMouseEnter}
      onMouseLeave={handleMouseLeave}
      title={isActive ? `${label} — ${sizeText}` : label}
      className={classNames(
        `inline-flex shrink-0 items-center rounded p-0.5 text-xxs`,
        isActive
          ? `bg-accent font-medium text-foreground`
          : `text-muted-foreground hover:bg-accent hover:text-foreground`,
      )}
    >
      {componentName && (
        <span
          className="mr-1 shrink-0 rounded bg-sky-400/15 px-1 font-medium text-sky-500"
          title={intl.formatMessage(HDn, {
            name: componentName,
          })}
        >
          {componentName}
        </span>
      )}
      {value}
      {result && <span className={handleAction(`max-w-[24ch]`)}>{result}</span>}
      {isActive && <span className={handleAction(`max-w-[16ch]`)}>{` · ${sizeText}`}</span>}
    </button>
  );
}

function PickedElements({ pick, onSelect }) {
  let intl = useIntl(),
    ref = React.useRef(null),
    element = pick.element,
    path = pick.path,
    pathIndex = pick.pathIndex;
  React.useEffect(() => {
    path.length === 0 ||
      pathIndex < 0 ||
      pathIndex >= path.length ||
      ref.current?.scrollIntoView({
        block: `nearest`,
        inline: `nearest`,
      });
  }, [pathIndex, path.length]);
  let value = element.componentName ? (
    <span
      className="mr-1 shrink-0 rounded bg-sky-400/15 px-1 py-0.5 font-medium text-sky-500 text-xxs"
      title={intl.formatMessage(HDn, {
        name: element.componentName,
      })}
    >
      {element.componentName}
    </span>
  ) : null;
  return path.length === 0 ? (
    <span
      className="flex min-w-0 flex-1 items-center truncate text-xxs text-muted-foreground"
      title={`<${element.tag}> ${element.width}×${element.height}`}
    >
      {value}
      {`<${element.tag}>`}
    </span>
  ) : (
    <div
      className="flex min-w-0 flex-1 items-center overflow-x-auto whitespace-nowrap text-xxs scrollbar-hidden"
      onWheel={jU}
    >
      {path.map((item, index) => (
        <span className="flex shrink-0 items-center" key={index}>
          {index > 0 && <span className="px-0.5 text-muted-foreground/60">{`›`}</span>}
          <PickedComponent
            label={item.label}
            componentName={item.componentName}
            isActive={index === pathIndex}
            sizeText={`${element.width}×${element.height}`}
            onSelect={() => onSelect(index)}
            buttonRef={index === pathIndex ? ref : void 0}
          />
        </span>
      ))}
    </div>
  );
}

var GDn = [0.1, 0.15, 0.2, 0.25, 0.3, 0.5, 0.75, 1, 1.25, 1.5];
var KDn = defineMessages({
  responsive: {
    id: `properties.browser.deviceResponsive`,
    defaultMessage: `Desktop (Responsive)`,
  },
  phone: {
    id: `properties.browser.devicePhone`,
    defaultMessage: `Phone`,
  },
  "tablet-landscape": {
    id: `properties.browser.deviceTablet`,
    defaultMessage: `Tablet`,
  },
});

export { GDn, KDn, PickedElements, StyleStrip };
