import {
  Ein,
  FormattedMessage,
  IH,
  LoaderCircleIcon,
  MS,
  PropertyGroup,
  PropertyRow,
  PropertySpacer,
  React,
  ToggleGroup,
  ToolbarToggle,
  _D,
  _Dt,
  classNames,
  defineMessages,
  ean,
  hD,
  mDt,
  pDt,
  uDt,
  useIntl,
  useSceneManager,
  vDt,
  yDt,
} from "../runtime.js";

function VectorControls() {
  let result = IH();
  return result instanceof MS ? <VectorSection state={result} /> : null;
}

function VectorSection({ state }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    callback = React.useCallback(
      (arg1) => (
        sceneManager.eventEmitter.on(`pathEditingChange`, arg1),
        () => {
          sceneManager.eventEmitter.off(`pathEditingChange`, arg1);
        }
      ),
      [sceneManager],
    ),
    syncExternalStore = React.useSyncExternalStore(
      callback,
      () => state.primaryModel.hasExplicitViewBox,
    ),
    syncExternalStore2 = React.useSyncExternalStore(callback, () => state.primaryModel.fillRule);
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.vector.title`,
          defaultMessage: `Vector`,
        })}
      />
      <div>
        <PropertySpacer
          text={intl.formatMessage({
            id: `properties.vector.viewbox`,
            defaultMessage: `Viewbox`,
          })}
        />
        <ToggleGroup>
          <ToolbarToggle active={!syncExternalStore} onClick={() => state.setViewBoxExplicit(false)}>
            <FormattedMessage
              id="properties.vector.viewboxAuto"
              defaultMessage="Auto"
              description="The vector's viewbox follows its points"
            />
          </ToolbarToggle>
          <ToolbarToggle active={syncExternalStore} onClick={() => state.setViewBoxExplicit(true)}>
            <FormattedMessage
              id="properties.vector.viewboxFixed"
              defaultMessage="Fixed"
              description="The vector keeps an explicit viewbox"
            />
          </ToolbarToggle>
        </ToggleGroup>
      </div>
      <div>
        <PropertySpacer
          text={intl.formatMessage({
            id: `properties.vector.winding`,
            defaultMessage: `Winding`,
            description: `Fill rule of a vector path`,
          })}
        />
        <ToggleGroup>
          <ToolbarToggle
            active={syncExternalStore2 === `nonzero`}
            onClick={() => state.setFillRule(`nonzero`)}
          >
            <FormattedMessage
              id="properties.vector.nonzero"
              defaultMessage="Nonzero"
              description="Nonzero fill rule"
            />
          </ToolbarToggle>
          <ToolbarToggle
            active={syncExternalStore2 === `evenodd`}
            onClick={() => state.setFillRule(`evenodd`)}
          >
            <FormattedMessage
              id="properties.vector.evenOdd"
              defaultMessage="Even-odd"
              description="Even-odd fill rule"
            />
          </ToolbarToggle>
        </ToggleGroup>
      </div>
    </PropertyGroup>
  );
}

var cIn = {
  name: `Vector`,
  useAvailable() {
    return IH() instanceof MS;
  },
  Panel: VectorControls,
};
function Separator({ className, ...rest }) {
  return (
    <div
      data-slot="skeleton"
      className={classNames(`bg-accent animate-pulse rounded-md`, className)}
      {...rest}
    />
  );
}

var FG = (function (arg1) {
  arg1[(arg1.Direct = 0)] = `Direct`;
  arg1[(arg1.Copies = 1)] = `Copies`;
  return arg1;
})({});
function lIn(arg1, arg2) {
  let value = arg1.length === 1 ? `` : ` There are ${arg1.length} threads; handle each one.`,
    value2;
  switch (arg2) {
    case 0:
      value2 = `Apply this review feedback to the design.${value}`;
      break;
    case 1:
      value2 = [
        `Apply this review feedback to the design by working on copies of the targeted node parent screens so the originals stay for side-by-side comparison.${value}`,
        ``,
        `For each thread that targets a node:`,
        `1. Duplicate that parent screen (leave the original untouched).`,
        `2. Place the copy so both versions are clearly visible side by side (offset as needed).`,
        `3. Apply the feedback only to the copy.`,
        ``,
        `For threads on empty canvas, treat the feedback as page-level guidance without duplicating nodes.`,
      ].join(`
`);
  }
  let items = [],
    items2 = [];
  for (let number = 0; number < arg1.length; number++) {
    let value3 = arg1[number],
      target = value3.thread.target,
      value4 = _D(value3.thread)[0],
      items4 = [],
      { title, details } = mDt(target, value3),
      value5 = value3.thread.id ? ` (thread id \`${value3.thread.id}\`)` : ``;
    items4.push(`## Thread ${number + 1}${value5} — ${title}`);
    items4.push(...details);
    items4.push(``);
    let number2 = 0;
    for (let value6 of value3.comments) {
      let items5 = [];
      for (let value7 of value6.references) {
        let value8 = number2++;
        if (items.length >= hD) {
          items5.push(yDt(value8 < hD ? value3.thread.id : void 0));
          continue;
        }
        let value9 = items.length + 1;
        items.push({
          attachment: value7,
          name: vDt(value7, value9),
        });
        items5.push(`[image ${value9}]`);
      }
      items4.push(_Dt(value6, value6.id !== value4?.id, items5));
    }
    items2.push(
      items4
        .join(
          `
`,
        )
        .trimEnd(),
    );
  }
  let items3 = [value2, ``, uDt, ``];
  items.length > 0 &&
    items3.push(
      `Reference images are attached to this message. Each comment marks them as "[image N]" in the same order as the attachments, at most ${hD}. Use the attached images directly — do not look for them on disk.`,
      ``,
    );
  items3.push(
    items2.join(`

`),
  );
  return {
    prompt: items3.join(`
`),
    attachments: items,
  };
}

async function uIn(arg1, arg2, arg3) {
  let items = [],
    value = new Set();
  for (let value2 of arg3.threads) {
    let result = _D(value2);
    if (result.length > 0) {
      let result2 = pDt(arg1, value2.target),
        node = result2.node;
      node && !node.isPage && arg1.isOnActivePage(node) && value.add(node);
      items.push({
        thread: value2,
        comments: result,
        ...result2,
      });
    }
  }
  let { prompt: prompt2, attachments } = lIn(items, arg3.mode),
    items2 = [];
  for (let { attachment, name } of attachments) {
    let value2;
    try {
      value2 = await ean({
        backend: arg2,
        attachment,
        fileName: name,
      });
    } catch (error) {
      let value4 = error instanceof Error ? error.message : String(error);
      throw Error(`Failed to download attachment image: ${value4}`);
    }
    let value3;
    try {
      value3 = await Ein(value2, name, true);
    } catch (error) {
      let value4 = error instanceof Error ? error.message : String(error);
      throw Error(`Failed to encode attachment image: ${value4}`);
    }
    items2.push(value3);
  }
  value.size > 0 && arg1.selectionManager.setSelection(value);
  arg1.eventEmitter.emit(`promptAgent`, {
    prompt: prompt2,
    files: items2,
  });
}

function Spinner(value) {
  return <LoaderCircleIcon {...value} className={classNames(value.className, `animate-spin`)} />;
}

var fIn = `size-7 hover:bg-foreground/5 dark:hover:bg-foreground/10 [&_svg]:size-4 [&_svg]:opacity-100`;
var IG = defineMessages({
  directLabel: {
    id: `comments.panel.applyMode.direct`,
    defaultMessage: `Apply with AI`,
  },
  directDescription: {
    id: `comments.panel.applyMode.directDescription`,
    defaultMessage: `Apply feedback to the targeted nodes`,
  },
  copiesLabel: {
    id: `comments.panel.applyMode.copies`,
    defaultMessage: `Apply with AI on copies`,
  },
  copiesDescription: {
    id: `comments.panel.applyMode.copiesDescription`,
    defaultMessage: `Duplicate target nodes first, then apply feedback so you can compare`,
  },
  noNodesToCopy: {
    id: `comments.panel.applyMode.noNodesToCopy`,
    defaultMessage: `No nodes to copy`,
  },
});
var pIn = [
  {
    mode: FG.Direct,
    label: IG.directLabel,
    description: IG.directDescription,
  },
  {
    mode: FG.Copies,
    label: IG.copiesLabel,
    description: IG.copiesDescription,
  },
];
var LG = defineMessages({
  checking: {
    id: `comments.panel.empty.checking`,
    defaultMessage: `Checking share status…`,
  },
  signInTitle: {
    id: `comments.panel.empty.signInTitle`,
    defaultMessage: `Sign in to comment`,
  },
  signInHint: {
    id: `comments.panel.empty.signInHint`,
    defaultMessage: `Comments are tied to your account.`,
  },
  noCommentsTitle: {
    id: `comments.panel.empty.noCommentsTitle`,
    defaultMessage: `No comments yet`,
  },
  noOpenTitle: {
    id: `comments.panel.empty.noOpenTitle`,
    defaultMessage: `No open comments`,
  },
  leaveOneHint: {
    id: `comments.panel.empty.leaveOneHint`,
    defaultMessage: `Click anywhere on the canvas to leave one.`,
  },
  nothingResolvedTitle: {
    id: `comments.panel.empty.nothingResolvedTitle`,
    defaultMessage: `Nothing resolved yet`,
  },
  nothingResolvedHint: {
    id: `comments.panel.empty.nothingResolvedHint`,
    defaultMessage: `Resolved comments are kept here.`,
  },
});
var mIn = defineMessages({
  sendToAgentFailed: {
    id: `comments.toast.sendToAgentFailed`,
    defaultMessage: `Failed to send feedback to the agent`,
  },
});

export { FG, IG, LG, Separator, Spinner, cIn, fIn, mIn, pIn, uIn };
