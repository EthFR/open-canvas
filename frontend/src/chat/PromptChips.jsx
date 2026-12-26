import {
  CircleIcon,
  CodeXmlIcon,
  CuboidIcon,
  DialogDescriptionSlot,
  ExternalLinkIcon,
  FileIcon,
  FormattedMessage,
  GlobeIcon,
  LayersIcon,
  LayoutDashboardIcon,
  M5n,
  ME,
  MenuItem,
  MenuPopup,
  MenuPortal,
  MenuPositioner,
  MenuRoot,
  ModalContent,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  N5n,
  NE,
  NodeViewWrapper,
  PaletteIcon,
  PanelRightIcon,
  QGt,
  Qj,
  React,
  SquareDashedIcon,
  SquareIcon,
  TB,
  TSn,
  Tooltip,
  TypeIcon,
  _wt,
  classNames,
  defineMessages,
  gwt,
  j5n,
  jE,
  jsxRuntime,
  platform,
  u6n,
  useIntl,
  useOptionalSceneManager,
  useSceneManager,
  vxn,
} from "../runtime.js";

function PromptContainer({ children, className }) {
  let result = TSn(children),
    result2 = <code className={className}>{children}</code>;
  return result == null ? result2 : <NodeLink node={result}>{result2}</NodeLink>;
}

function PromptGroup(value) {
  return {
    inlineCode: ({ children }) => <PromptContainer className={value}>{children}</PromptContainer>,
  };
}

function NodeLink({ node, children }) {
  let sceneManager = useSceneManager(),
    callback = React.useCallback(() => {
      sceneManager.highlightedNode === node && sceneManager.setHighlight();
    }, [sceneManager, node]);
  React.useEffect(() => callback, [callback]);
  return (
    <InlineAction
      onActivate={() => sceneManager.revealNode(node)}
      onMouseEnter={() => {
        node.destroyed || sceneManager.setHighlight(node);
      }}
      onMouseLeave={callback}
    >
      {children}
    </InlineAction>
  );
}

function LayerLink({ path, children }) {
  let sceneManager = useSceneManager(),
    intl = useIntl();
  return (
    <InlineAction
      onActivate={() => {
        let nodeByPath = sceneManager.scenegraph.getNodeByPath(path);
        nodeByPath != null && nodeByPath.page?.document === sceneManager.documentManager.document
          ? sceneManager.revealNode(nodeByPath)
          : Qj.error(
              intl.formatMessage({
                id: `agent.message.layerLinkNotFound`,
                defaultMessage: `That layer isn't in this document`,
              }),
            );
      }}
    >
      {children}
    </InlineAction>
  );
}

function InlineAction({ onActivate, children, ...rest }) {
  return (
    <span
      {...rest}
      role="button"
      tabIndex={0}
      className="cursor-pointer rounded-xs underline decoration-foreground/30 underline-offset-2 outline-none hover:decoration-foreground focus-visible:focus-ring"
      onClick={onActivate}
      onKeyDown={(event) => {
        (event.key === `Enter` || event.key === ` `) && (event.preventDefault(), onActivate());
      }}
    >
      {children}
    </span>
  );
}

function PromptLink({ href, children }) {
  let optionalSceneManager = useOptionalSceneManager(),
    ref = React.useRef(null),
    [state, setState] = React.useState(false);
  if (href?.startsWith(`#`) && optionalSceneManager != null)
    return <LayerLink path={href.slice(1)}>{children}</LayerLink>;
  let value;
  try {
    value = new URL(href ?? ``, href?.startsWith(`/`) ? `file:///` : void 0);
  } catch {
    return <jsxRuntime.Fragment>{children}</jsxRuntime.Fragment>;
  }
  let result = /^https?:$/.test(value.protocol),
    value2 = value.protocol === `file:` && !value.host;
  if (value2 && platform.isBrowser)
    return (
      <jsxRuntime.Fragment>
        {children}
        {` (`}
        <code>{href}</code>
        {`)`}
      </jsxRuntime.Fragment>
    );
  if (!result && !value2 && value.protocol !== `mailto:`)
    return <jsxRuntime.Fragment>{children}</jsxRuntime.Fragment>;
  let result2 = (
    <a
      ref={ref}
      href={value.href}
      target="_blank"
      rel="noopener noreferrer"
      title={href}
      aria-haspopup={result ? `menu` : void 0}
      aria-expanded={result ? state : void 0}
      className="inline-flex max-w-full items-baseline gap-0.5 align-baseline text-blue-500 underline decoration-blue-500/40 underline-offset-2 hover:text-blue-600 focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring dark:text-blue-400 dark:hover:text-blue-300"
      onClick={(event) => {
        event.stopPropagation();
        (result || value2) && (event.preventDefault(), value2 ? j5n(value.href) : setState(true));
      }}
      onKeyDown={(event) => {
        result &&
          (event.key === `ArrowDown` || event.key === `ArrowUp`) &&
          (event.preventDefault(), setState(true));
      }}
    >
      {result && <GlobeIcon aria-hidden className="size-3 shrink-0 self-center" />}
      <span className="min-w-0 [overflow-wrap:anywhere]">{children}</span>
    </a>
  );
  if (!result || !state) return result2;
  let text = `flex cursor-pointer select-none items-center gap-2 rounded-sm px-2 py-1.5 text-xs outline-none data-[highlighted]:bg-accent-active data-[highlighted]:text-white data-[disabled]:pointer-events-none data-[disabled]:opacity-50`;
  return (
    <jsxRuntime.Fragment>
      {result2}
      <MenuRoot open onOpenChange={setState}>
        <MenuPortal>
          <MenuPositioner anchor={ref} align="start" sideOffset={4} className="z-250 outline-none">
            <MenuPopup
              finalFocus={ref}
              className="min-w-52 rounded-md bg-popover p-1 text-popover-foreground shadow-lg ring-1 ring-black/5 outline-none dark:ring-white/10"
            >
              <MenuItem
                className={text}
                disabled={
                  !platform.isElectron ||
                  !optionalSceneManager ||
                  optionalSceneManager.scenegraph.isReadonly
                }
                onClick={() => {
                  optionalSceneManager && M5n(value.href, optionalSceneManager);
                }}
              >
                <LayoutDashboardIcon aria-hidden className="size-3.5" />
                <FormattedMessage id="agent.chatLink.openOnCanvas" defaultMessage="Open on canvas" />
              </MenuItem>
              <MenuItem
                className={text}
                disabled={!platform.isElectron || !optionalSceneManager}
                onClick={() => optionalSceneManager?.eventEmitter.emit(`openBrowserView`, value.href)}
              >
                <PanelRightIcon aria-hidden className="size-3.5" />
                <FormattedMessage id="agent.chatLink.openInSidebar" defaultMessage="Open in sidebar" />
              </MenuItem>
              <MenuItem className={text} onClick={() => j5n(value.href)}>
                <ExternalLinkIcon aria-hidden className="size-3.5" />
                <FormattedMessage
                  id="agent.chatLink.openInExternalBrowser"
                  defaultMessage="Open in external browser"
                />
              </MenuItem>
            </MenuPopup>
          </MenuPositioner>
        </MenuPortal>
      </MenuRoot>
    </jsxRuntime.Fragment>
  );
}

function PromptText({ text }) {
  let items = [],
    number = 0;
  for (let value of N5n(text))
    (items.push(text.slice(number, value.start)),
      items.push(
        <PromptLink href={value.href} key={value.start}>
          {value.value}
        </PromptLink>,
      ),
      (number = value.end));
  items.push(text.slice(number));
  return <jsxRuntime.Fragment>{items}</jsxRuntime.Fragment>;
}

var MSn = defineMessages({
  "pen-dev-logo-design": {
    id: `agent.input.skillDescriptions.logoDesign`,
    defaultMessage: `Design a logo around what makes a brand recognizable.`,
  },
  "pen-dev-pr-review": {
    id: `agent.input.skillDescriptions.prReview`,
    defaultMessage: `Review PRs you authored or were asked to review, with available previews on the canvas.`,
  },
  "pen-dev-competitive-research": {
    id: `agent.input.skillDescriptions.competitiveResearch`,
    defaultMessage: `Compare competitors and their products on the canvas.`,
  },
  "pen-dev-recruiting-profiles": {
    id: `agent.input.skillDescriptions.recruitingProfiles`,
    defaultMessage: `Compare candidates’ professional experience on the canvas.`,
  },
  "pen-dev-sitemap": {
    id: `agent.input.skillDescriptions.sitemap`,
    defaultMessage: `Map a website’s pages and navigation on the canvas.`,
  },
  "pen-dev-travel-plan": {
    id: `agent.input.skillDescriptions.travelPlan`,
    defaultMessage: `Research and plan a trip on the canvas.`,
  },
  "pen-dev-make-website-responsive": {
    id: `agent.input.skillDescriptions.makeWebsiteResponsive`,
    defaultMessage: `Adapt a website or HTML export to desktop, tablet, and phone screens.`,
  },
  "pen-dev-add-stacked-animations": {
    id: `agent.input.skillDescriptions.addStackedAnimations`,
    defaultMessage: `Animate related elements in sequence as they scroll into view.`,
  },
});
function SkillChip({ skill, className }) {
  let intl = useIntl(),
    value =
      !skill.custom && Object.hasOwn(MSn, skill.name)
        ? intl.formatMessage(MSn[skill.name])
        : skill.description;
  return value && <span className={className}>{value}</span>;
}

function PSn(arg1) {
  switch (arg1) {
    case jE.Frame:
      return QGt;
    case jE.Group:
      return SquareDashedIcon;
    case jE.Rectangle:
      return SquareIcon;
    case jE.Ellipse:
      return CircleIcon;
    case jE.Text:
      return TypeIcon;
    case jE.Script:
      return CodeXmlIcon;
    case jE.Browser:
      return GlobeIcon;
    case jE.Icon:
    case jE.Path:
    case jE.Line:
    case jE.Polygon:
    case jE.Note:
    default:
      return SquareIcon;
  }
}

function NodeChipList({ nodes }) {
  let items = [],
    result = Math.min(nodes.length, 10);
  for (let number = 0; number < result; number++) {
    let value = nodes[number],
      value2 = value.icon == null ? SquareIcon : PSn(value.icon);
    items.push(
      <div className="flex items-center gap-1.5" key={value.path}>
        {jsxRuntime.jsx(value2, {
          className: `w-3 h-3 flex-shrink-0`,
        })}
        <span className="truncate">{value.label ?? value.path}</span>
      </div>,
    );
  }
  nodes.length > result &&
    items.push(
      <div className="text-popover-foreground/60" key={`more`}>
        <FormattedMessage
          id="agent.input.chip.moreNodes"
          defaultMessage="and {count} more"
          values={{
            count: nodes.length - result,
          }}
        />
      </div>,
    );
  return <div className="flex flex-col gap-1 py-0.5">{items}</div>;
}

function ReferenceChip({ reference, className }) {
  let value = SquareIcon,
    value2;
  switch (reference.type) {
    case `nodes`: {
      let icon = reference.nodes[0]?.icon;
      reference.nodes.length > 1
        ? ((value = LayersIcon), icon != null && (value2 = <NodeChipList nodes={reference.nodes} />))
        : icon != null && (value = PSn(icon));
      break;
    }
    case `dom-element`:
      value = GlobeIcon;
      break;
    case `skill`:
      ((value = CuboidIcon), (value2 = <SkillChip skill={reference} className="whitespace-pre-line" />));
      break;
    case `file`:
      ((value = FileIcon), (value2 = <span className="break-all">{reference.path}</span>));
      break;
    case `style`:
      ((value = PaletteIcon),
        (value2 = <span className="whitespace-pre-line">{reference.description}</span>));
  }
  return (
    <Tooltip
      content={value2}
      className="max-w-60 px-3.5 py-2.5 text-[11px] bg-popover text-popover-foreground border border-border shadow-md"
    >
      <span
        className={classNames(
          `inline-flex items-center gap-1 px-1 py-0.5 align-middle leading-none whitespace-nowrap bg-zinc-100 dark:bg-zinc-800 rounded border border-zinc-200 dark:border-zinc-700 text-[10px] text-foreground/70`,
          reference.type === `skill` &&
            (reference.custom
              ? `bg-blue-100 dark:bg-blue-900/40 border-blue-200 dark:border-blue-800 text-blue-700 dark:text-blue-300`
              : `bg-purple-100 dark:bg-purple-900/40 border-purple-200 dark:border-purple-800 text-purple-700 dark:text-purple-300`),
          className,
        )}
      >
        {jsxRuntime.jsx(value, {
          className: `w-3 h-3 flex-shrink-0`,
        })}
        <span className="max-w-[120px] truncate">{NE(reference)}</span>
      </span>
    </Tooltip>
  );
}

function NodeThumbnail({ node }) {
  let [state, setState] = React.useState(node?.thumbnail),
    [src, setSrc] = React.useState(``);
  React.useEffect(() => {
    if (!node || node.destroyed) return;
    if (node.thumbnail) {
      setState(node.thumbnail);
      return;
    }
    let cancelled = false;
    node.getThumbnail().then((value) => {
      !cancelled && value && setState(value);
    }).catch(() => {});
    return () => {
      cancelled = true;
    };
  }, [node]);
  React.useEffect(() => {
    if (!state?.blob) {
      setSrc(``);
      return;
    }
    let url = URL.createObjectURL(state.blob);
    setSrc(url);
    return () => URL.revokeObjectURL(url);
  }, [state]);
  return src ? (
    <img
      src={src}
      alt=""
      draggable={false}
      className="h-16 w-16 flex-shrink-0 rounded border border-border bg-zinc-100 object-contain dark:bg-zinc-900"
    />
  ) : (
    <div className="flex h-16 w-16 flex-shrink-0 items-center justify-center rounded border border-border bg-zinc-100 text-[10px] text-muted-foreground dark:bg-zinc-900">
      No preview
    </div>
  );
}

function SelectionNodesDialog({ open, onOpenChange, reference, updateAttributes, sceneManager }) {
  let [rows, setRows] = React.useState([]),
    rowsRef = React.useRef(rows);
  rowsRef.current = rows;
  React.useEffect(() => {
    if (!open) return;
    let list = [],
      known = new Set(),
      add = (path, label, icon, node, checked) => {
        if (!path || known.has(path)) return;
        known.add(path);
        list.push({ path, label, icon, node, checked });
      };
    for (let item of reference.nodes ?? []) {
      let node = sceneManager.scenegraph.getNodeByPath(item.path);
      add(
        item.path,
        item.label ?? node?.properties?.resolved?.name ?? node?.type ?? `Layer`,
        item.icon ?? node?.type,
        node && !node.destroyed ? node : undefined,
        true,
      );
    }
    for (let node of sceneManager.selectionManager.selectedNodes) {
      add(node.path, node.properties?.resolved?.name ?? node.type, node.type, node, true);
    }
    setRows(list);
  }, [open]);
  React.useEffect(() => {
    if (!open) return;
    let handleSelection = () => {
      setRows((prev) => {
        let known = new Set(prev.map((row) => row.path)),
          next = [...prev];
        for (let node of sceneManager.selectionManager.selectedNodes)
          if (!known.has(node.path)) {
            known.add(node.path);
            next.push({
              path: node.path,
              label: node.properties?.resolved?.name ?? node.type,
              icon: node.type,
              node,
              checked: true,
            });
          }
        return next.length === prev.length ? prev : next;
      });
    };
    sceneManager.eventEmitter.on(`selectionChange`, handleSelection);
    return () => sceneManager.eventEmitter.off(`selectionChange`, handleSelection);
  }, [open, sceneManager]);
  let toggle = (path) => {
    let current = rowsRef.current,
      target = current.find((row) => row.path === path),
      checkedCount = current.filter((row) => row.checked).length;
    if (!target || (target.checked && checkedCount <= 1)) return;
    let next = current.map((row) => (row.path === path ? { ...row, checked: !row.checked } : row)),
      checked = next.filter((row) => row.checked);
    setRows(next);
    updateAttributes?.({
      reference: {
        type: `nodes`,
        nodes: checked.map((row) => ({
          path: row.path,
          ...(row.label ? { label: row.label } : {}),
          ...(row.icon != null ? { icon: row.icon } : {}),
        })),
      },
    });
    let nodes = checked.map((row) => row.node).filter((node) => node && !node.destroyed);
    nodes.length > 0 && sceneManager.selectionManager.setSelection(new Set(nodes));
  };
  return (
    <DialogDescriptionSlot
      open={open}
      onOpenChange={(value) => {
        onOpenChange(value);
      }}
    >
      {open && (
        <ModalContent className="!max-w-[min(460px,calc(100vw-16px))] gap-3 p-4">
          <ModalHeader className="text-left">
            <ModalTitle className="text-base">
              <FormattedMessage
                id="agent.input.selectionDialog.title"
                defaultMessage="Selected elements"
              />
            </ModalTitle>
          </ModalHeader>
          <div className="flex max-h-[min(420px,60vh)] flex-col gap-1 overflow-y-auto">
            {rows.map((row) => (
              <button
                type="button"
                key={row.path}
                className={classNames(
                  `flex w-full items-center gap-3 rounded-md border p-2 text-left transition-colors hover:bg-control`,
                  row.checked
                    ? `border-blue-400 bg-blue-50/50 dark:border-blue-500 dark:bg-blue-500/10`
                    : `border-border opacity-60`,
                )}
                onClick={() => toggle(row.path)}
              >
                <input
                  type="checkbox"
                  checked={row.checked}
                  readOnly
                  tabIndex={-1}
                  className="h-4 w-4 flex-shrink-0 accent-blue-500"
                />
                <NodeThumbnail node={row.node} />
                <div className="min-w-0 flex-1">
                  <div className="truncate text-[13px] font-medium">{row.label}</div>
                  <div className="truncate text-[11px] text-muted-foreground">{row.node?.type ?? row.icon ?? ``}</div>
                </div>
              </button>
            ))}
          </div>
          <ModalFooter className="flex-row items-center justify-between gap-2">
            <span className="text-[11px] text-muted-foreground">
              <FormattedMessage
                id="agent.input.selectionDialog.hint"
                defaultMessage="Click an element to add or remove it. Select more on the canvas to add them."
              />
            </span>
          </ModalFooter>
        </ModalContent>
      )}
    </DialogDescriptionSlot>
  );
}

function SelectedNodeChip({ node, selected, updateAttributes }) {
  let sceneManager = useOptionalSceneManager(),
    reference = node.attrs.reference,
    [open, setOpen] = React.useState(false),
    canOpen = reference.type === `nodes` && reference.nodes.length > 1;
  let chip = (
    <ReferenceChip
      reference={reference}
      className={classNames(
        selected && `border-blue-400 dark:border-blue-500`,
        canOpen && `cursor-pointer hover:border-blue-400 dark:hover:border-blue-500`,
      )}
    />
  );
  return (
    <NodeViewWrapper as="span" className="mx-0.5">
      {canOpen ? (
        <span
          role="button"
          tabIndex={0}
          title="Show selected elements"
          onClick={(event) => {
            event.preventDefault();
            setOpen(true);
          }}
          onKeyDown={(event) => {
            if (event.key === `Enter` || event.key === ` `) {
              event.preventDefault();
              setOpen(true);
            }
          }}
        >
          {chip}
        </span>
      ) : (
        chip
      )}
      {canOpen && sceneManager && (
        <SelectionNodesDialog
          open={open}
          onOpenChange={setOpen}
          reference={reference}
          updateAttributes={updateAttributes}
          sceneManager={sceneManager}
        />
      )}
    </NodeViewWrapper>
  );
}

function TextChip({ text }) {
  let result = ME(text);
  return result.length === 1 && result[0].type === `text` ? (
    <PromptText text={text} />
  ) : (
    <jsxRuntime.Fragment>
      {result.map((item, index) =>
        item.type === `text` ? (
          <PromptText text={item.text} key={`text-${index}`} />
        ) : (
          <ReferenceChip
            reference={item.reference}
            className="mx-0.5"
            key={`${index}-${NE(item.reference)}`}
          />
        ),
      )}
    </jsxRuntime.Fragment>
  );
}

var zSn = TB.create({
  name: `selectionChip`,
  group: `inline`,
  inline: true,
  atom: true,
  addAttributes() {
    return {
      reference: {
        isRequired: true,
        renderHTML: (arg1) => ({
          "data-reference": JSON.stringify(arg1.reference),
        }),
      },
    };
  },
  parseHTML() {
    return [
      {
        tag: `span[data-type="${this.name}"]`,
        getAttrs: (arg1) => {
          if (typeof arg1 == `string`) return false;
          let attribute = arg1.getAttribute(`data-reference`);
          if (!attribute) return false;
          try {
            let result = _wt(JSON.parse(attribute));
            return result
              ? {
                  reference: result,
                }
              : false;
          } catch {
            return false;
          }
        },
      },
    ];
  },
  renderHTML({ node, HTMLAttributes }) {
    return [
      `span`,
      u6n(
        {
          "data-type": this.name,
        },
        HTMLAttributes,
      ),
      NE(node.attrs.reference),
    ];
  },
  renderText({ node }) {
    return gwt(node.attrs.reference);
  },
  addNodeView() {
    return vxn(SelectedNodeChip);
  },
});
var BSn = defineMessages({
  "pen-dev-logo-design": {
    id: `agent.input.skills.logoDesign`,
    defaultMessage: `Logo Design`,
  },
  "pen-dev-pr-review": {
    id: `agent.input.skills.prReview`,
    defaultMessage: `PR Review`,
    description: `Skill for reviewing GitHub pull requests and their available previews on the canvas.`,
  },
  "pen-dev-competitive-research": {
    id: `agent.input.skills.competitiveResearch`,
    defaultMessage: `Competitive Research`,
  },
  "pen-dev-recruiting-profiles": {
    id: `agent.input.skills.recruitingProfiles`,
    defaultMessage: `Recruiting Profiles`,
  },
  "pen-dev-sitemap": {
    id: `agent.input.skills.sitemap`,
    defaultMessage: `Sitemap`,
  },
  "pen-dev-travel-plan": {
    id: `agent.input.skills.travelPlan`,
    defaultMessage: `Travel Plan`,
  },
  "pen-dev-make-website-responsive": {
    id: `agent.input.skills.makeWebsiteResponsive`,
    defaultMessage: `Make Website Responsive`,
  },
  "pen-dev-add-stacked-animations": {
    id: `agent.input.skills.addStackedAnimations`,
    defaultMessage: `Add Stacked Animations`,
  },
});
function VSn(arg1, arg2) {
  return !arg1.custom && Object.hasOwn(BSn, arg1.name) ? arg2.formatMessage(BSn[arg1.name]) : arg1.name;
}

export { PromptGroup, PromptLink, SkillChip, TextChip, VSn, zSn };
