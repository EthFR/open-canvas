import {
  $I,
  ButtonGroup,
  LTn,
  PenGlyph50,
  PenGlyph51,
  PenGlyph52,
  PenGlyph53,
  PenGlyph54,
  PenGlyph55,
  PropertyGroup,
  PropertyRow,
  React,
  Tooltip,
  cU,
  cgt,
  classNames,
  dgt,
  fgt,
  lgt,
  pgt,
  sU,
  ugt,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function AlignmentButton({
  onClick,
  icon,
  tooltip,
  shortcut,
  size = 0,
  active = false,
  className,
  children,
  ...rest
}) {
  return (
    <Tooltip content={tooltip} shortcut={shortcut}>
      <button
        type="button"
        onClick={onClick}
        className={classNames(
          `flex items-center justify-center transition-colors outline-none focus-visible:focus-ring`,
          LTn(size),
          active && `bg-accent-active/20`,
          rest.disabled && `opacity-50`,
          !rest.disabled &&
            (active
              ? `hover:bg-accent-active/30 active:bg-accent-active/40`
              : `hover:bg-foreground/8 active:bg-foreground/15 dark:hover:bg-foreground/10 dark:active:bg-foreground/20`),
          className,
        )}
        {...rest}
      >
        {React.createElement(icon, {
          className: classNames(`size-4`, active ? `text-accent-active` : `opacity-70`),
        })}
        {children}
      </button>
    </Tooltip>
  );
}

function AlignmentAction({ action, tooltip, "aria-label": value, ...rest }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = sU(action),
    result2 = intl.formatMessage(action.label);
  return (
    <AlignmentButton
      {...rest}
      tooltip={tooltip ?? result2}
      aria-label={value ?? result2}
      shortcut={$I(action)}
      disabled={!result}
      onClick={() => sceneManager.actions.run(action)}
    />
  );
}

var RTn = [
  {
    action: cgt,
    icon: PenGlyph50,
  },
  {
    action: lgt,
    icon: PenGlyph51,
  },
  {
    action: ugt,
    icon: PenGlyph52,
  },
];
var zTn = [
  {
    action: dgt,
    icon: PenGlyph53,
  },
  {
    action: fgt,
    icon: PenGlyph54,
  },
  {
    action: pgt,
    icon: PenGlyph55,
  },
];
function AlignmentButtons({ buttons }) {
  return (
    <ButtonGroup className="flex-1">
      {buttons.map((item) => (
        <AlignmentAction action={item.action} icon={item.icon} size={cU.Fill} key={item.action.id} />
      ))}
    </ButtonGroup>
  );
}

function AlignmentSection() {
  let intl = useIntl();
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.alignment.title`,
          defaultMessage: `Alignment`,
        })}
      />
      <div className="flex gap-1.5">
        <AlignmentButtons buttons={RTn} />
        <AlignmentButtons buttons={zTn} />
      </div>
    </PropertyGroup>
  );
}

var HTn = {
  name: `Alignment`,
  useAvailable() {
    return !useSceneManager().scenegraph.isReadonly;
  },
  Panel: AlignmentSection,
};

export { AlignmentAction, AlignmentButton, HTn };
