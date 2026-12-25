import {
  ArrowLeftIcon,
  AtSignIcon,
  Avatar,
  BasePopoverHandle,
  BasePopoverPopup,
  BasePopoverPortal,
  BasePopoverPositioner,
  BasePopoverTrigger,
  BuildingComplexIcon,
  CheckIcon,
  ChevronDownIcon,
  ChevronRightIcon,
  Con,
  FormattedMessage,
  GlobeIcon,
  JF,
  LayersIcon,
  React,
  Son,
  Ton,
  VF,
  XIcon,
  _on,
  classNames,
  csn,
  defineMessages,
  gon,
  iM,
  jsxRuntime,
  nsn,
  rsn,
  useDialogHost,
  useIntl,
  vXt,
  xon,
} from "../runtime.js";

function InviteAvatar(value) {
  return (
    <Avatar name={value.email} className="size-6 bg-muted text-[10px] font-medium text-foreground/70" />
  );
}

function InviteLabel(value) {
  return (
    <span className="flex size-6 shrink-0 items-center justify-center rounded-full bg-muted text-muted-foreground">
      {value.children}
    </span>
  );
}

function InviteButton(value) {
  return (
    <button
      type="button"
      disabled={value.disabled}
      onClick={value.onClick}
      className={classNames(
        `flex w-full items-center gap-2.5 rounded-md px-2 py-1.5 text-left outline-none transition-colors`,
        `hover:bg-muted/40 disabled:pointer-events-none disabled:opacity-50`,
      )}
    >
      {value.leading}
      <span className="min-w-0 flex-1 truncate text-[13px] text-foreground">{value.label}</span>
      {value.trailing}
    </button>
  );
}

function InviteAdded() {
  return (
    <span className="flex items-center gap-1 text-[11px] text-muted-foreground">
      <CheckIcon className="size-3" />
      <FormattedMessage
        id="share.invite.added"
        defaultMessage="Added"
        description="Badge on an organization or workspace already given access"
      />
    </span>
  );
}

function InviteStatusIcon(value) {
  let icon = value.icon;
  return (
    <p className="mb-1.5 flex items-center gap-1.5 px-2 pt-1.5 text-[11px] font-medium uppercase tracking-wide text-muted-foreground">
      {icon
        ? jsxRuntime.jsx(icon, {
            className: `size-3 shrink-0`,
            strokeWidth: 2,
          })
        : null}
      {value.children}
    </p>
  );
}

function InviteEditor(value) {
  let { editor } = value,
    intl = useIntl(),
    dialogHost = useDialogHost(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef(null),
    ref4 = React.useRef(false),
    [open, setOpen] = React.useState(false),
    [state, setState] = React.useState(``),
    [state2, setState2] = React.useState(`root`),
    [state3, setState3] = React.useState(nsn),
    [width, setWidth] = React.useState();
  React.useLayoutEffect(() => {
    let value3 = ref.current;
    if (!value3) return;
    let handleAction6 = () => setWidth(value3.getBoundingClientRect().width);
    handleAction6();
    let value4 = new ResizeObserver(handleAction6);
    value4.observe(value3);
    return () => value4.disconnect();
  }, []);
  React.useEffect(() => {
    if (ref4.current || editor.controlsDisabled) return;
    ref4.current = true;
    let result2 = requestAnimationFrame(() => {
      ref2.current?.focus({
        preventScroll: true,
      });
    });
    return () => cancelAnimationFrame(result2);
  }, [editor.controlsDisabled]);
  let callback = React.useCallback((arg1) => {
      if ((ref3.current?.(), (ref3.current = null), !arg1)) return;
      let handleAction6 = (arg12) => {
        arg12.stopPropagation();
        arg12.preventDefault();
        arg1.scrollTop += arg12.deltaY;
        arg1.scrollLeft += arg12.deltaX;
      };
      arg1.addEventListener(`wheel`, handleAction6, {
        passive: false,
      });
      ref3.current = () => {
        arg1.removeEventListener(`wheel`, handleAction6);
      };
    }, []),
    memo = React.useMemo(() => gon(editor.viewRules), [editor.viewRules]),
    result = state.trim().toLowerCase(),
    memo2 = React.useMemo(() => csn(state), [state]),
    memo3 = React.useMemo(() => _on(editor.memberships), [editor.memberships]),
    memo4 = React.useMemo(() => memo3.filter((item) => item.workspaces.length > 0), [memo3]),
    memo5 = React.useMemo(
      () => memo4.reduce((total, item) => total + item.workspaces.length, 0),
      [memo4],
    ),
    memo6 = React.useMemo(
      () => memo3.map((item) => item.organization).filter((item) => !!item),
      [memo3],
    ),
    memo7 = React.useMemo(
      () =>
        result
          ? memo6.filter(
              (item) =>
                item.name.toLowerCase().includes(result) ||
                item.slug?.toLowerCase().includes(result) === true,
            )
          : memo6,
      [memo6, result],
    ),
    memo8 = React.useMemo(
      () =>
        result
          ? memo4
              .map((item) => ({
                ...item,
                workspaces: item.workspaces.filter(
                  (item2) =>
                    item.organizationName.toLowerCase().includes(result) ||
                    item.ownerSlug?.toLowerCase().includes(result) ||
                    item2.workspaceName.toLowerCase().includes(result) ||
                    item2.name.toLowerCase().includes(result),
                ),
              }))
              .filter((item) => item.workspaces.length > 0)
          : memo4,
      [result, memo4],
    ),
    memo9 = React.useMemo(
      () =>
        state3.filter((item) => (memo.has(`email:${item}`) ? false : !result || item.includes(result))),
      [result, state3, memo],
    ),
    handleAction = () => {
      setOpen(false);
      setState2(`root`);
      setState(``);
    },
    handleAction2 = () => {
      handleAction();
      ref2.current?.focus({
        preventScroll: true,
      });
    },
    handleAction3 = (arg1) => arg1 instanceof Node && !!ref.current?.contains(arg1),
    handleOpenChange = (arg1, arg2) => {
      if (arg1) setOpen(true);
      else {
        let value3 =
          arg2.reason === `focus-out` && arg2.event instanceof FocusEvent
            ? arg2.event.relatedTarget
            : arg2.event.target;
        if (handleAction3(value3)) {
          arg2.cancel();
          return;
        }
        handleAction();
      }
    },
    handleAction4 = (arg1) => {
      editor.addTextRule(`view`, arg1) && setState3(rsn(arg1));
      handleAction2();
    },
    handleClick = () => {
      memo2 &&
        (editor.addTextRule(`view`, state) && memo2.ruleType === `email` && setState3(rsn(memo2.value)),
        handleAction2());
    },
    handleAction5 = (arg1) => {
      memo.has(VF(Ton(arg1))) || (editor.addMembership(`view`, arg1), handleAction2());
    },
    value2 =
      memo2 !== void 0 &&
      !memo.has(memo2.ruleType === `email` ? `email:${memo2.value}` : `domain:${memo2.value}`);
  return (
    <BasePopoverHandle open={open} onOpenChange={handleOpenChange} modal={false}>
      <div ref={ref} className="relative w-full">
        <input
          ref={ref2}
          className={classNames(
            JF,
            `w-full rounded-md border border-foreground/10 bg-transparent px-3 text-[13px] outline-none`,
            `placeholder:font-light focus:border-foreground disabled:opacity-50 dark:border-foreground/20 dark:focus:border-foreground`,
          )}
          placeholder={intl.formatMessage({
            id: `share.invite.placeholder`,
            defaultMessage: `Enter emails, organizations, or workspaces`,
          })}
          value={state}
          disabled={editor.controlsDisabled}
          onClick={() => setOpen(true)}
          onChange={(event) => {
            setState(event.target.value);
            setOpen(true);
            state2 !== `root` && event.target.value.trim() && setState2(`root`);
          }}
          onKeyDown={(event) => {
            event.key === `Enter` && (event.preventDefault(), handleClick());
            event.key === `Escape` && (handleAction(), ref2.current?.blur());
          }}
        />
      </div>
      <BasePopoverPortal container={dialogHost}>
        <BasePopoverPositioner
          anchor={ref}
          align="start"
          side="bottom"
          sideOffset={6}
          className="z-[60] outline-none"
        >
          <BasePopoverPopup
            initialFocus={false}
            finalFocus={false}
            style={
              width
                ? {
                    width,
                  }
                : void 0
            }
            className={classNames(
              `pointer-events-auto bg-popover text-popover-foreground overflow-hidden rounded-md border p-0 shadow-md outline-none`,
              `dark:[--border:#ffffff14] dark:[--foreground:#f4f4f5] dark:[--muted:#52525b] dark:[--popover:#333338]`,
              `origin-[var(--transform-origin)] transition-[transform,scale,opacity]`,
              `data-[starting-style]:scale-95 data-[starting-style]:opacity-0`,
              `data-[ending-style]:scale-95 data-[ending-style]:opacity-0`,
            )}
          >
            <div
              ref={callback}
              className="max-h-[min(22rem,50vh)] overflow-y-auto overscroll-contain p-1.5"
            >
              {state2 === `root` ? (
                <div className="flex flex-col gap-1 py-0.5">
                  {value2 ? (
                    <InviteButton
                      disabled={editor.controlsDisabled}
                      onClick={handleClick}
                      leading={
                        memo2.ruleType === `email` ? (
                          <InviteAvatar email={memo2.value} />
                        ) : (
                          <InviteLabel>
                            <BuildingComplexIcon className="size-3.5" />
                          </InviteLabel>
                        )
                      }
                      label={memo2.ruleType === `email` ? memo2.value : `*@${memo2.value}`}
                      trailing={
                        <span className="shrink-0 text-[11px] text-muted-foreground">
                          <FormattedMessage id="share.invite.add" defaultMessage="Add" />
                        </span>
                      }
                    />
                  ) : null}
                  {memo9.length > 0 ? (
                    <div className="mb-1">
                      <InviteStatusIcon>
                        <FormattedMessage
                          id="share.invite.recent"
                          defaultMessage="Recent"
                          description="Section of recently invited email addresses"
                        />
                      </InviteStatusIcon>
                      <div className="flex flex-col">
                        {memo9.map((item) => (
                          <InviteButton
                            disabled={editor.controlsDisabled}
                            onClick={() => handleAction4(item)}
                            leading={<InviteAvatar email={item} />}
                            label={item}
                            key={item}
                          />
                        ))}
                      </div>
                    </div>
                  ) : null}
                  {result ? (
                    <jsxRuntime.Fragment>
                      {memo7.length > 0 ? (
                        <div className="mb-1">
                          <InviteStatusIcon icon={BuildingComplexIcon}>
                            <FormattedMessage
                              id="share.invite.organizations"
                              defaultMessage="Organizations"
                            />
                          </InviteStatusIcon>
                          <div className="flex flex-col">
                            {memo7.map((item) => {
                              let text = `organization:${item.id}`,
                                result2 = memo.has(text);
                              return (
                                <InviteButton
                                  disabled={editor.controlsDisabled}
                                  onClick={() => handleAction5(item)}
                                  leading={
                                    <InviteLabel>
                                      <BuildingComplexIcon className="size-3.5" />
                                    </InviteLabel>
                                  }
                                  label={
                                    <jsxRuntime.Fragment>
                                      {item.name}
                                      {item.slug ? (
                                        <span className="text-muted-foreground">
                                          {` `}
                                          {`@`}
                                          {item.slug}
                                        </span>
                                      ) : null}
                                    </jsxRuntime.Fragment>
                                  }
                                  trailing={result2 ? <InviteAdded /> : void 0}
                                  key={text}
                                />
                              );
                            })}
                          </div>
                        </div>
                      ) : null}
                      {memo8.length > 0 ? (
                        <div className="mb-1">
                          <InviteStatusIcon icon={LayersIcon}>
                            <FormattedMessage id="share.invite.workspaces" defaultMessage="Workspaces" />
                          </InviteStatusIcon>
                          <div className="flex flex-col gap-1">
                            {memo8.map((item) => (
                              <div key={item.organizationId}>
                                <p className="px-2 py-1 text-[11px] text-muted-foreground">
                                  {item.organizationName}
                                  {item.ownerSlug ? ` (@${item.ownerSlug})` : ``}
                                </p>
                                {item.workspaces.map((item2) => {
                                  let result2 = VF({
                                      ruleType: `workspace`,
                                      id: item2.id,
                                    }),
                                    result3 = memo.has(result2);
                                  return (
                                    <InviteButton
                                      disabled={editor.controlsDisabled}
                                      onClick={() => handleAction5(item2)}
                                      leading={
                                        <InviteLabel>
                                          <LayersIcon className="size-3.5" />
                                        </InviteLabel>
                                      }
                                      label={item2.workspaceName}
                                      trailing={result3 ? <InviteAdded /> : void 0}
                                      key={result2}
                                    />
                                  );
                                })}
                              </div>
                            ))}
                          </div>
                        </div>
                      ) : null}
                      {!value2 && memo9.length === 0 && memo7.length === 0 && memo8.length === 0 ? (
                        <p className="px-2 py-2 text-[12px] text-muted-foreground">
                          <FormattedMessage
                            id="share.invite.noMatches"
                            defaultMessage="No matching people, organizations, or workspaces."
                          />
                        </p>
                      ) : null}
                    </jsxRuntime.Fragment>
                  ) : (
                    <jsxRuntime.Fragment>
                      {memo9.length > 0 ? <div className="mx-2 mb-1 h-px shrink-0 bg-border" /> : null}
                      <InviteButton
                        disabled={editor.controlsDisabled || memo6.length === 0}
                        onClick={() => setState2(`organizations`)}
                        leading={
                          <InviteLabel>
                            <BuildingComplexIcon className="size-3.5" />
                          </InviteLabel>
                        }
                        label={
                          <FormattedMessage
                            id="share.invite.organizations"
                            defaultMessage="Organizations"
                          />
                        }
                        trailing={
                          <jsxRuntime.Fragment>
                            <span className="shrink-0 text-[12px] text-muted-foreground">
                              {memo6.length}
                            </span>
                            <ChevronRightIcon className="size-3.5 shrink-0 text-muted-foreground" />
                          </jsxRuntime.Fragment>
                        }
                      />
                      <InviteButton
                        disabled={editor.controlsDisabled || memo4.length === 0}
                        onClick={() => setState2(`workspaces`)}
                        leading={
                          <InviteLabel>
                            <LayersIcon className="size-3.5" />
                          </InviteLabel>
                        }
                        label={
                          <FormattedMessage id="share.invite.workspaces" defaultMessage="Workspaces" />
                        }
                        trailing={
                          <jsxRuntime.Fragment>
                            <span className="shrink-0 text-[12px] text-muted-foreground">{memo5}</span>
                            <ChevronRightIcon className="size-3.5 shrink-0 text-muted-foreground" />
                          </jsxRuntime.Fragment>
                        }
                      />
                    </jsxRuntime.Fragment>
                  )}
                </div>
              ) : null}
              {state2 === `organizations` ? (
                <div className="flex flex-col gap-1 py-0.5">
                  <div className="mb-1 flex items-center gap-2 px-1.5 py-1">
                    <button
                      type="button"
                      aria-label={intl.formatMessage({
                        id: `share.invite.back`,
                        defaultMessage: `Back`,
                      })}
                      onClick={() => setState2(`root`)}
                      className="flex size-6 items-center justify-center rounded-md text-muted-foreground outline-none hover:bg-muted/40 hover:text-foreground"
                    >
                      <ArrowLeftIcon className="size-3.5" />
                    </button>
                    <p className="min-w-0 flex-1 truncate text-[13px] font-medium text-foreground">
                      <FormattedMessage id="share.invite.organizations" defaultMessage="Organizations" />
                    </p>
                    <span className="text-[12px] text-muted-foreground">{memo6.length}</span>
                  </div>
                  <div className="flex flex-col">
                    {memo6.map((item) => {
                      let text = `organization:${item.id}`,
                        result2 = memo.has(text);
                      return (
                        <InviteButton
                          disabled={editor.controlsDisabled}
                          onClick={() => handleAction5(item)}
                          leading={
                            <InviteLabel>
                              <BuildingComplexIcon className="size-3.5" />
                            </InviteLabel>
                          }
                          label={
                            <jsxRuntime.Fragment>
                              <span className="font-medium">{item.name}</span>
                              {item.slug ? (
                                <span className="text-muted-foreground">
                                  {` `}
                                  {`@`}
                                  {item.slug}
                                </span>
                              ) : null}
                            </jsxRuntime.Fragment>
                          }
                          trailing={result2 ? <InviteAdded /> : void 0}
                          key={text}
                        />
                      );
                    })}
                  </div>
                </div>
              ) : null}
              {state2 === `workspaces` ? (
                <div className="flex flex-col gap-1 py-0.5">
                  <div className="mb-1 flex items-center gap-2 px-1.5 py-1">
                    <button
                      type="button"
                      aria-label={intl.formatMessage({
                        id: `share.invite.back`,
                        defaultMessage: `Back`,
                      })}
                      onClick={() => setState2(`root`)}
                      className="flex size-6 items-center justify-center rounded-md text-muted-foreground outline-none hover:bg-muted/40 hover:text-foreground"
                    >
                      <ArrowLeftIcon className="size-3.5" />
                    </button>
                    <p className="min-w-0 flex-1 truncate text-[13px] font-medium text-foreground">
                      <FormattedMessage id="share.invite.workspaces" defaultMessage="Workspaces" />
                    </p>
                    <span className="text-[12px] text-muted-foreground">{memo5}</span>
                  </div>
                  <div className="flex flex-col gap-1">
                    {memo4.map((item) => (
                      <div key={item.organizationId}>
                        <p className="px-2 py-1 text-[11px] text-muted-foreground">
                          {item.organizationName}
                          {item.ownerSlug ? ` (@${item.ownerSlug})` : ``}
                        </p>
                        {item.workspaces.map((item2) => {
                          let result2 = VF({
                              ruleType: `workspace`,
                              id: item2.id,
                            }),
                            result3 = memo.has(result2);
                          return (
                            <InviteButton
                              disabled={editor.controlsDisabled}
                              onClick={() => handleAction5(item2)}
                              leading={
                                <InviteLabel>
                                  <LayersIcon className="size-3.5" />
                                </InviteLabel>
                              }
                              label={item2.workspaceName}
                              trailing={result3 ? <InviteAdded /> : void 0}
                              key={result2}
                            />
                          );
                        })}
                      </div>
                    ))}
                  </div>
                </div>
              ) : null}
            </div>
          </BasePopoverPopup>
        </BasePopoverPositioner>
      </BasePopoverPortal>
    </BasePopoverHandle>
  );
}

var oI = defineMessages({
  permissions: {
    id: `share.access.permissions`,
    defaultMessage: `Permissions`,
  },
  canComment: {
    id: `share.access.canComment`,
    defaultMessage: `Can comment`,
  },
  canDownload: {
    id: `share.access.canDownload`,
    defaultMessage: `Can download .pen file`,
  },
  canEdit: {
    id: `share.access.canEdit`,
    defaultMessage: `Can edit`,
  },
});
var sI = defineMessages({
  canView: {
    id: `share.access.summary.canView`,
    defaultMessage: `Can view`,
  },
  canCommentAndDownload: {
    id: `share.access.summary.canCommentAndDownload`,
    defaultMessage: `Can comment and download .pen file`,
  },
  canCommentAndEdit: {
    id: `share.access.summary.canCommentAndEdit`,
    defaultMessage: `Can comment and edit`,
  },
  canEditAndDownload: {
    id: `share.access.summary.canEditAndDownload`,
    defaultMessage: `Can edit and download .pen file`,
  },
  canCommentEditAndDownload: {
    id: `share.access.summary.canCommentEditAndDownload`,
    defaultMessage: `Can comment, edit and download .pen file`,
  },
});
function fsn(arg1) {
  return arg1.includeEdit && arg1.canEdit
    ? arg1.canComment && arg1.canDownload
      ? sI.canCommentEditAndDownload
      : arg1.canComment
        ? sI.canCommentAndEdit
        : arg1.canDownload
          ? sI.canEditAndDownload
          : oI.canEdit
    : arg1.canComment && arg1.canDownload
      ? sI.canCommentAndDownload
      : arg1.canComment
        ? oI.canComment
        : arg1.canDownload
          ? oI.canDownload
          : sI.canView;
}

function psn(arg1) {
  return arg1.trim().toLowerCase();
}

function msn(arg1, arg2) {
  if (arg1.ruleType === `organization`) {
    let result = Son(arg1, arg2);
    return {
      label: result.primary,
      titleSecondary: result.secondary,
    };
  }
  if (arg1.ruleType === `workspace`) {
    let result = Con(arg1, arg2);
    return {
      label: result.primary,
      titleSecondary: result.secondary,
    };
  }
  return {
    label: xon(arg1, arg2),
  };
}

function hsn(arg1) {
  let value = arg1.authorEmail ? psn(arg1.authorEmail) : void 0,
    items = [];
  value &&
    items.push({
      key: `author:${value}`,
      label: arg1.authorEmail,
      isAuthor: true,
      kind: `author`,
    });
  let items2 = [],
    items3 = [],
    items4 = [],
    items5 = [];
  for (let value2 of arg1.rules) {
    if (value && value2.ruleType === `email` && psn(value2.value) === value) continue;
    let result = msn(value2, arg1.memberships),
      options = {
        key: VF(value2),
        label: result.label,
        titleSecondary: result.titleSecondary,
        rule: value2,
        kind: value2.ruleType,
      };
    switch (value2.ruleType) {
      case `email`:
        items2.push(options);
        break;
      case `domain`:
        items3.push(options);
        break;
      case `organization`:
        items4.push(options);
        break;
      case `workspace`:
        items5.push(options);
    }
  }
  return [...items, ...items2, ...items3, ...items4, ...items5];
}

function InviteChip(value) {
  return value.kind === `email` || value.kind === `author` ? (
    <Avatar name={value.label} className="size-9 bg-muted text-[13px] font-medium text-foreground/70" />
  ) : value.kind === `domain` ? (
    <span className="flex size-9 shrink-0 items-center justify-center rounded-full bg-muted text-foreground/70">
      <AtSignIcon className="size-4" />
    </span>
  ) : (
    <span className="flex size-9 shrink-0 items-center justify-center rounded-full bg-muted text-foreground/70">
      <BuildingComplexIcon className="size-4" />
    </span>
  );
}

function InviteRoleMenu(value) {
  return (
    <button
      type="button"
      role="switch"
      aria-checked={value.checked}
      disabled={value.disabled}
      onClick={() => value.onCheckedChange(!value.checked)}
      className="group flex w-full cursor-pointer items-center gap-3 px-2 py-1.5 text-left outline-none disabled:pointer-events-none"
    >
      <span
        className={classNames(
          `min-w-0 flex-1 text-[13px] font-normal transition-colors`,
          value.checked ? `text-foreground` : `text-muted-foreground`,
        )}
      >
        {value.label}
      </span>
      <span
        className={classNames(
          `relative h-4 w-7 shrink-0 rounded-full transition-colors`,
          `group-disabled:opacity-50`,
          value.checked ? `bg-foreground` : `bg-foreground/20`,
        )}
      >
        <span
          className={classNames(
            `absolute top-0.5 left-0.5 size-3 rounded-full bg-background transition-transform`,
            value.checked && `translate-x-3`,
          )}
        />
      </span>
    </button>
  );
}

function AccessRuleEditor(value) {
  let { editor, rule } = value,
    intl = useIntl(),
    dialogHost = useDialogHost(),
    result = editor.recipientHasCapability(rule, `comment`),
    result2 = editor.recipientHasCapability(rule, `edit`),
    result3 = editor.recipientHasCapability(rule, `download`);
  return (
    <BasePopoverHandle>
      <BasePopoverTrigger
        disabled={value.disabled}
        className={classNames(
          `flex w-fit max-w-full items-center gap-0.5 rounded-sm text-left text-[12px] text-muted-foreground outline-none transition-colors`,
          `hover:text-foreground disabled:pointer-events-none disabled:opacity-50`,
        )}
      >
        <span className="truncate">{value.summary}</span>
        <ChevronDownIcon className="size-3 shrink-0 opacity-70" />
      </BasePopoverTrigger>
      <BasePopoverPortal container={dialogHost}>
        <BasePopoverPositioner align="start" sideOffset={4} className="z-50 outline-none">
          <BasePopoverPopup
            className={classNames(
              `pointer-events-auto bg-popover text-popover-foreground w-64 rounded-md border p-1.5 shadow-md outline-none`,
              `dark:[--border:#ffffff14] dark:[--foreground:#f4f4f5] dark:[--muted:#52525b] dark:[--popover:#333338]`,
              `origin-[var(--transform-origin)] transition-[transform,scale,opacity]`,
              `data-[starting-style]:scale-95 data-[starting-style]:opacity-0`,
              `data-[ending-style]:scale-95 data-[ending-style]:opacity-0`,
            )}
          >
            <p className="mb-1.5 px-2 pt-1.5 text-[12px] font-normal text-muted-foreground">
              <FormattedMessage {...oI.permissions} />
            </p>
            <InviteRoleMenu
              label={intl.formatMessage(oI.canComment)}
              checked={result}
              disabled={value.disabled}
              onCheckedChange={(event) => editor.setRecipientCapability(rule, `comment`, event)}
            />
            {editor.editSharingEnabled ? (
              <InviteRoleMenu
                label={intl.formatMessage(oI.canEdit)}
                checked={result2}
                disabled={value.disabled}
                onCheckedChange={(event) => editor.setRecipientCapability(rule, `edit`, event)}
              />
            ) : null}
            {editor.downloadSharingEnabled ? (
              <InviteRoleMenu
                label={intl.formatMessage(oI.canDownload)}
                checked={result3}
                disabled={value.disabled}
                onCheckedChange={(event) => editor.setRecipientCapability(rule, `download`, event)}
              />
            ) : null}
          </BasePopoverPopup>
        </BasePopoverPositioner>
      </BasePopoverPortal>
    </BasePopoverHandle>
  );
}

function ShareAccessRow(value) {
  let { item, editor } = value,
    intl = useIntl(),
    value2 = item.rule ? editor.recipientHasCapability(item.rule, `comment`) : false,
    value3 = item.rule ? editor.recipientHasCapability(item.rule, `edit`) : false,
    value4 =
      editor.downloadSharingEnabled && item.rule
        ? editor.recipientHasCapability(item.rule, `download`)
        : false,
    value5 = item.isAuthor
      ? intl.formatMessage({
          id: `share.access.owner`,
          defaultMessage: `Owner`,
          description: `Role shown under the file owner in the access list`,
        })
      : intl.formatMessage(
          fsn({
            canComment: value2,
            canEdit: value3,
            canDownload: value4,
            includeEdit: editor.editSharingEnabled,
          }),
        );
  return (
    <li className="group flex items-start gap-2.5 py-1.5">
      <InviteChip kind={item.kind} label={item.label} />
      <div className="flex min-w-0 flex-1 flex-col gap-0.5">
        <p className="truncate text-[13px] font-medium text-foreground">
          <span className="truncate">{item.label}</span>
          {item.titleSecondary ? (
            <span className="font-normal text-muted-foreground">
              {` `}
              {item.titleSecondary}
            </span>
          ) : null}
        </p>
        {item.isAuthor || !item.rule ? (
          <p className="truncate text-[12px] text-muted-foreground">{value5}</p>
        ) : (
          <AccessRuleEditor
            editor={editor}
            rule={item.rule}
            summary={value5}
            disabled={value.disabled}
          />
        )}
      </div>
      {!item.isAuthor && item.rule ? (
        <button
          type="button"
          disabled={value.disabled}
          aria-label={intl.formatMessage(
            {
              id: `share.access.removeRecipient`,
              defaultMessage: `Remove {name}`,
            },
            {
              name: item.label,
            },
          )}
          onClick={() => editor.removeViewRecipient(item.rule)}
          className={classNames(
            `mt-0.5 shrink-0 cursor-pointer rounded-sm p-1 text-muted-foreground outline-none transition-colors`,
            `hover:text-foreground`,
            `disabled:pointer-events-none disabled:opacity-50`,
          )}
        >
          <XIcon className="size-3.5" />
        </button>
      ) : null}
    </li>
  );
}

function bsn(arg1) {
  let result = iM(),
    email = React.useSyncExternalStore(result.subscribe, result.getState).session?.user.email;
  return React.useMemo(
    () =>
      hsn({
        rules: arg1.viewRules,
        memberships: arg1.memberships,
        authorEmail: email,
      }),
    [email, arg1.memberships, arg1.viewRules],
  );
}

var xsn = defineMessages({
  restricted: {
    id: `share.access.mode.restricted`,
    defaultMessage: `Only selected people`,
  },
  anyone: {
    id: `share.access.mode.anyone`,
    defaultMessage: `Anyone with a link`,
  },
});
var Ssn = `max-h-[calc(3.6*3.25rem)]`;
function AccessList(value) {
  let { editor } = value,
    result = bsn(editor),
    ref = React.useRef(null),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(false),
    callback = React.useCallback(() => {
      let value2 = ref.current;
      value2
        ? (setState(value2.scrollTop > 1),
          setState2(value2.scrollHeight - value2.scrollTop - value2.clientHeight > 1))
        : (setState(false), setState2(false));
    }, []);
  React.useLayoutEffect(callback, [result.length]);
  return (
    <div className="flex flex-col gap-5">
      <InviteEditor editor={editor} />
      {result.length > 0 ? (
        <div className="relative">
          <ul
            ref={ref}
            onScroll={callback}
            className={classNames(`flex flex-col overflow-y-auto overscroll-contain`, Ssn)}
          >
            {result.map((item) => (
              <ShareAccessRow
                item={item}
                editor={editor}
                disabled={editor.controlsDisabled}
                key={item.key}
              />
            ))}
          </ul>
          <div
            aria-hidden
            className={classNames(
              `pointer-events-none absolute inset-x-0 top-0 h-10 bg-gradient-to-b from-background to-transparent transition-opacity`,
              state ? `opacity-100` : `opacity-0`,
            )}
          />
          <div
            aria-hidden
            className={classNames(
              `pointer-events-none absolute inset-x-0 bottom-0 h-10 bg-gradient-to-t from-background to-transparent transition-opacity`,
              state2 ? `opacity-100` : `opacity-0`,
            )}
          />
        </div>
      ) : null}
    </div>
  );
}

function AccessIcon(value) {
  let intl = useIntl(),
    items = [
      {
        mode: `restricted`,
        label: xsn.restricted,
        icon: vXt,
      },
      {
        mode: `anyone`,
        label: xsn.anyone,
        icon: GlobeIcon,
      },
    ];
  return (
    <div className="flex gap-[3px] rounded-[12px] bg-foreground/[0.03] p-[5px] dark:bg-foreground/[0.06]">
      {items.map((item) => {
        let value2 = value.mode === item.mode,
          icon = item.icon,
          result = intl.formatMessage(item.label);
        return (
          <button
            type="button"
            title={result}
            disabled={value.disabled}
            onClick={() => value.onSelectMode(item.mode)}
            className={classNames(
              `flex h-8 min-w-0 flex-1 items-center justify-center gap-1.5 rounded-[7px] px-2 text-[12px] font-normal outline-none transition-colors sm:text-[13px]`,
              `disabled:pointer-events-none disabled:opacity-50`,
              value2
                ? `bg-background text-foreground shadow-sm ring-1 ring-foreground/10 dark:bg-accent dark:ring-white/12`
                : `text-muted-foreground hover:text-foreground/80`,
            )}
            key={item.mode}
          >
            {jsxRuntime.jsx(icon, {
              className: `size-3.5 shrink-0`,
            })}
            <span className="truncate">{result}</span>
          </button>
        );
      })}
    </div>
  );
}

function AccessLevelMenu(value) {
  return (
    <button
      type="button"
      role="switch"
      aria-checked={value.checked}
      disabled={value.disabled}
      onClick={() => value.onCheckedChange(!value.checked)}
      className="group flex w-full cursor-pointer items-center gap-3 py-2 text-left outline-none disabled:pointer-events-none"
    >
      <span
        className={classNames(
          `min-w-0 flex-1 text-[13px] font-normal transition-colors`,
          value.checked ? `text-foreground` : `text-muted-foreground`,
        )}
      >
        {value.label}
      </span>
      <span
        className={classNames(
          `relative h-5 w-9 shrink-0 rounded-full transition-colors`,
          `group-disabled:opacity-50`,
          value.checked ? `bg-foreground` : `bg-foreground/20`,
        )}
      >
        <span
          className={classNames(
            `absolute top-0.5 left-0.5 size-4 rounded-full bg-background transition-transform`,
            value.checked && `translate-x-4`,
          )}
        />
      </span>
    </button>
  );
}

function AccessSettings(value) {
  let { editor } = value,
    intl = useIntl();
  return (
    <section className="flex flex-col">
      <p className="mb-1.5 text-[13px] font-medium text-foreground/90">
        <FormattedMessage {...oI.permissions} />
      </p>
      <AccessLevelMenu
        label={intl.formatMessage(oI.canComment)}
        checked={editor.commentPolicyMode === `inherit`}
        disabled={editor.controlsDisabled}
        onCheckedChange={(event) => editor.onSelectCommentPolicy(event ? `inherit` : `explicit`)}
      />
      {editor.downloadSharingEnabled ? (
        <AccessLevelMenu
          label={intl.formatMessage(oI.canDownload)}
          checked={editor.downloadPolicyMode === `inherit`}
          disabled={editor.controlsDisabled}
          onCheckedChange={(event) => editor.onSelectDownloadPolicy(event ? `inherit` : `explicit`)}
        />
      ) : null}
    </section>
  );
}

function WhoCanAccess(value) {
  let { editor } = value;
  return (
    <div className="flex flex-col gap-6">
      <section className="flex flex-col gap-2">
        <p className="text-[13px] font-medium text-foreground/90">
          <FormattedMessage id="share.access.whoCanAccess" defaultMessage="Who can access?" />
        </p>
        <AccessIcon
          mode={editor.mode}
          disabled={editor.controlsDisabled}
          onSelectMode={editor.onSelectMode}
        />
        {editor.mode === `restricted` ? <AccessList editor={editor} /> : null}
      </section>
      {editor.mode === `anyone` ? <AccessSettings editor={editor} /> : null}
    </div>
  );
}

export { WhoCanAccess };
