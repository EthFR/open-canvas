import {
  AnchoredMenu,
  Button,
  CheckIcon,
  ChevronRightIcon,
  ControlledTooltip,
  JX,
  MenuCheckboxIndicator,
  MenuCheckboxItem,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  MenuSeparator,
  MenuTrigger,
  QI,
  React,
  SubmenuRoot,
  SubmenuTrigger,
  Xur,
  Yur,
  Zur,
  classNames,
  jsxRuntime,
  sk,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function MenuAnchor({ render, children, align, disabled, popupClassName, build, onAction, onOpen }) {
  return (
    <MenuRoot
      onOpenChange={(event) => {
        event && onOpen?.();
      }}
    >
      <MenuTrigger render={render} disabled={disabled}>
        {children}
      </MenuTrigger>
      <MenuPortal>
        <MenuPositioner className="z-50 outline-none" side="bottom" align={align} sideOffset={4}>
          <MenuPopup className={classNames(Yur, popupClassName)}>
            <AppMenuItems build={build} onAction={onAction} />
          </MenuPopup>
        </MenuPositioner>
      </MenuPortal>
    </MenuRoot>
  );
}

function AppMenuItems({ build, onAction }) {
  let handleAction = (arg1) => {
    let value = arg1.some((item) => !(`type` in item) && item.checked !== void 0) ? `pl-7` : void 0;
    return arg1.map((item, index) =>
      `type` in item ? (
        <MenuSeparator className={Zur} key={`separator-${index}`} />
      ) : item.submenu ? (
        <SubmenuRoot disabled={item.enabled === false} key={item.id}>
          <SubmenuTrigger className={classNames(JX, value)}>
            <span className="truncate">{item.label}</span>
            <ChevronRightIcon className="ml-auto size-3.5 text-muted-foreground" />
          </SubmenuTrigger>
          <MenuPortal>
            <MenuPositioner className="z-50 outline-none" sideOffset={8}>
              <MenuPopup className={Yur}>{handleAction(item.submenu)}</MenuPopup>
            </MenuPositioner>
          </MenuPortal>
        </SubmenuRoot>
      ) : item.checked === void 0 ? (
        <MenuItem
          className={classNames(item.destructive ? Xur : JX, value)}
          disabled={item.enabled === false}
          onClick={() => onAction(item.id)}
          key={item.id}
        >
          {item.icon}
          <span className="truncate">{item.label}</span>
          {item.detail && (
            <span className="ml-auto shrink-0 pl-2 text-xs text-muted-foreground">{item.detail}</span>
          )}
        </MenuItem>
      ) : (
        <MenuCheckboxItem
          className={classNames(JX, `pl-7`)}
          checked={item.checked}
          disabled={item.enabled === false}
          closeOnClick
          onClick={() => onAction(item.id)}
          key={item.id}
        >
          <MenuCheckboxIndicator className="absolute left-2 flex size-3.5 items-center justify-center">
            <CheckIcon className="size-3" />
          </MenuCheckboxIndicator>
          <span className="truncate">{item.label}</span>
        </MenuCheckboxItem>
      ),
    );
  };
  return <jsxRuntime.Fragment>{handleAction(build())}</jsxRuntime.Fragment>;
}

var edr = `bg-foreground/5 dark:bg-foreground/10`;
function AppMenuButton({ children, label, icon = false, active = false, className, ...rest }) {
  return (
    <Button
      type="button"
      variant="ghost"
      size={icon ? `icon` : `default`}
      aria-label={label}
      tabIndex={-1}
      {...rest}
      className={classNames(
        icon ? `h-7 w-7` : `h-7 gap-1.5 px-2.5`,
        `no-drag rounded-full`,
        `data-[popup-open]:bg-foreground/5 dark:data-[popup-open]:bg-foreground/10`,
        active && edr,
        `disabled:opacity-30 dark:disabled:opacity-45`,
        className,
      )}
    >
      {children}
    </Button>
  );
}

function AppMenu({ containerRef }) {
  let sceneManager = useSceneManager(),
    [state, setState] = React.useState(sceneManager.canvasMenu);
  React.useEffect(() => {
    setState(sceneManager.canvasMenu);
    let handleAction = () => sceneManager.setCanvasMenu(void 0);
    sceneManager.eventEmitter.on(`canvasMenuChange`, setState);
    sceneManager.eventEmitter.on(`cameraChangeDebounced`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`canvasMenuChange`, setState);
      sceneManager.eventEmitter.off(`cameraChangeDebounced`, handleAction);
    };
  }, [sceneManager]);
  let memo = React.useMemo(
    () =>
      state && {
        contextElement: containerRef.current ?? void 0,
        getBoundingClientRect: () => {
          let value = containerRef.current?.getBoundingClientRect();
          return new DOMRect(
            (value?.left ?? 0) + state.anchor.x,
            (value?.top ?? 0) + state.anchor.y,
            state.anchor.width,
            state.anchor.height,
          );
        },
      },
    [state, containerRef],
  );
  return !state || !memo ? null : (
    <AnchoredMenu
      items={state.items}
      anchor={memo}
      open
      onOpenChange={(event, arg2) => {
        event ||
          (arg2.reason === `outside-press` && arg2.event.target === containerRef.current) ||
          sceneManager.closeCanvasMenu(state.owner);
      }}
    />
  );
}

function CloudEditLockBanner({ containerRef }) {
  let sceneManager = useSceneManager(),
    intl = useIntl(),
    [state, setState] = React.useState(),
    [open, setOpen] = React.useState(false),
    [instant, setInstant] = React.useState(false);
  React.useEffect(() => {
    let value2,
      value3,
      value4 = false,
      value5 = -1 / 0,
      handleAction = (arg1, arg2) => {
        value4 = true;
        setState(arg1);
        setInstant(arg2);
        setOpen(true);
      },
      handleAction2 = (arg1) => {
        value3 && arg1 && value3.content.label === arg1.content.label
          ? (value3 = arg1)
          : (clearTimeout(value2),
            (value3 = void 0),
            arg1
              ? value4 || performance.now() - value5 < 400
                ? handleAction(arg1, true)
                : ((value3 = arg1),
                  (value2 = setTimeout(() => {
                    value3 &&= (handleAction(value3, false), void 0);
                  }, 500)))
              : value4 &&
                ((value4 = false), (value5 = performance.now()), setInstant(false), setOpen(false)));
      };
    handleAction2(sceneManager.canvasTooltip);
    sceneManager.eventEmitter.on(`canvasTooltipChange`, handleAction2);
    return () => {
      clearTimeout(value2);
      sceneManager.eventEmitter.off(`canvasTooltipChange`, handleAction2);
    };
  }, [sceneManager]);
  let memo = React.useMemo(() => {
    if (!state) return;
    let { anchor } = state;
    return {
      contextElement: containerRef.current ?? void 0,
      getBoundingClientRect: () => {
        let value2 = containerRef.current?.getBoundingClientRect(),
          value3 = (value2?.left ?? 0) + anchor.x,
          value4 = (value2?.top ?? 0) + anchor.y;
        return {
          x: value3,
          y: value4,
          left: value3,
          top: value4,
          right: value3 + anchor.width,
          bottom: value4 + anchor.height,
          width: anchor.width,
          height: anchor.height,
        };
      },
    };
  }, [state, containerRef]);
  if (!state || !memo) return null;
  let { content } = state,
    value = content.shortcut ? sk(QI(content.shortcut)) : void 0;
  return (
    <ControlledTooltip
      open={open}
      instant={instant}
      anchor={memo}
      content={content.label}
      shortcut={
        value && content.shortcutMessage
          ? intl.formatMessage(content.shortcutMessage, {
              shortcut: value,
            })
          : value
      }
    />
  );
}

export { AppMenu, AppMenuButton, CloudEditLockBanner, MenuAnchor, edr };
