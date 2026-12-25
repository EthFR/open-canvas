import {
  Button,
  DiamondPlusIcon,
  FormattedMessage,
  Input,
  IpcSingleton,
  J2,
  M2,
  Nw,
  O2,
  Pw,
  React,
  SearchIcon,
  XIcon,
  ZS,
  classNames,
  platform,
  useIntl,
  useSceneManager,
  zi,
} from "../runtime.js";

function ComponentBrowser() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    documentManager = sceneManager.documentManager,
    [state, setState] = React.useState(() => LPn(documentManager));
  React.useEffect(() => {
    let handleAction = () => setState(LPn(documentManager)),
      handleAction2 = (arg1, arg2) => {
        (arg2 === `reusable` || arg2 === `variants`) && handleAction();
      };
    documentManager.addListener(handleAction);
    sceneManager.scenegraph
      .on(`nodeAdded`, handleAction)
      .on(`nodeRemoved`, handleAction)
      .on(`nodePropertyChange`, handleAction2);
    return () => {
      documentManager.removeListener(handleAction);
      sceneManager.scenegraph
        .off(`nodeAdded`, handleAction)
        .off(`nodeRemoved`, handleAction)
        .off(`nodePropertyChange`, handleAction2);
    };
  }, [sceneManager, documentManager]);
  let ref = React.useRef(new Map()),
    [state2, setState2] = React.useState(),
    callback = React.useCallback(
      (arg1, arg2) => {
        state2 && (ref.current.set(arg1, arg2), state2.observe(arg1));
      },
      [state2],
    ),
    callback2 = React.useCallback(
      (arg1) => {
        state2 && ref.current.delete(arg1);
      },
      [state2],
    ),
    callback3 = React.useCallback((arg1) => {
      let value = new IntersectionObserver(
        (arg12) => {
          for (let value2 of arg12) ref.current.get(value2.target)?.(value2.isIntersecting);
        },
        {
          root: arg1,
        },
      );
      for (let value2 of ref.current.keys()) value.observe(value2);
      setState2(value);
    }, []),
    [state3, setState3] = React.useState(() => sceneManager.selectionManager.getSingleSelectedNode());
  React.useEffect(() => {
    let handleAction = () => {
      setState3(sceneManager.selectionManager.getSingleSelectedNode());
    };
    sceneManager.eventEmitter.on(`selectionChange`, handleAction);
    return () => {
      sceneManager.eventEmitter.off(`selectionChange`, handleAction);
    };
  }, [sceneManager]);
  let [state4, setState4] = React.useState(state3 && BPn(state3));
  React.useEffect(() => {
    let handleAction = () => {
      setState4(state3 && BPn(state3));
    };
    handleAction();
    let handleAction2 = (arg1, arg2) => {
      arg1 === state3 && arg2 === `reusable` && handleAction();
    };
    sceneManager.scenegraph.on(`nodePropertyChange`, handleAction2);
    return () => {
      sceneManager.scenegraph.off(`nodePropertyChange`, handleAction2);
    };
  }, [state3, sceneManager]);
  let callback4 = React.useCallback(() => {
      sceneManager.actions.run(ZS);
    }, [sceneManager]),
    [state5, setState5] = React.useState(),
    callback5 = React.useCallback((arg1) => {
      setState5(arg1.target.value);
    }, []),
    callback6 = React.useCallback(() => setState5(void 0), []),
    memo = React.useMemo(() => {
      let value = state5?.toLocaleLowerCase().split(/\W+/);
      return value?.length
        ? state
            .map((item) => ({
              ...item,
              components: item.components.filter((item2) => {
                let result = (
                  item2.properties.name ?? intl.formatMessage(Nw(item2.type))
                ).toLocaleLowerCase();
                return value.every((item3) => result.includes(item3));
              }),
            }))
            .filter((item) => item.components.length !== 0)
        : state;
    }, [state, state5, intl]);
  return (
    <div className="flex flex-col w-full h-full mt-2">
      <div className="mx-3 my-2 flex flex-row items-center gap-1 min-h-8">
        <div className="relative flex flex-1 flex-row items-center">
          <SearchIcon className="size-3.5 absolute left-1.5" />
          <Input
            type="text"
            className="!text-[13px] h-8 w-full focus:!ring-0 focus:!ring-offset-0 px-6"
            placeholder={intl.formatMessage({
              id: `components.panel.searchPlaceholder`,
              defaultMessage: `Search components…`,
            })}
            value={state5 ?? ``}
            onChange={callback5}
          />
          {state5?.length ? (
            <button
              type="button"
              className="flex flex-row items-center justify-center absolute right-1 size-5 hover:text-accent-foreground"
              onClick={callback6}
            >
              <XIcon className="size-3.5" />
            </button>
          ) : (
            void 0
          )}
        </div>
      </div>
      <Button
        variant="default"
        className="h-8 mx-3 text-[13px] gap-1 w-auto"
        onClick={callback4}
        disabled={!state4}
      >
        <DiamondPlusIcon className="w-3.5 h-3.5" />
        {` `}
        <FormattedMessage id="components.panel.create" defaultMessage="Create Component" />
      </Button>
      {!state3 && (
        <div className="mx-3.5 mt-2 text-[13px] text-muted-foreground">
          <FormattedMessage
            id="components.panel.selectHint"
            defaultMessage="Select an element to create a component."
          />
        </div>
      )}
      {memo.length === 0 ? (
        <div className="flex flex-col gap-4 mx-3.5 mt-2 text-[13px] text-muted-foreground">
          <div>
            <p className="font-medium text-foreground mb-1">
              <FormattedMessage
                id="components.panel.emptyTitle"
                defaultMessage="No components created yet."
              />
            </p>
            <p className="font-medium text-foreground mb-1 mt-4">
              <FormattedMessage
                id="components.panel.tipWhyTitle"
                defaultMessage="Tip: Why Use Components"
              />
            </p>
            <p>
              <FormattedMessage
                id="components.panel.tipWhyConsistency"
                defaultMessage="Components let you maintain consistency across your designs. Edit the main component once and every instance updates automatically."
              />
            </p>
            <p className="mt-1">
              <FormattedMessage
                id="components.panel.tipWhyDesignSystems"
                defaultMessage="Components serve as the foundation for building design systems."
              />
            </p>
          </div>
          <div>
            <p className="font-medium text-foreground mb-1">
              <FormattedMessage
                id="components.panel.tipCreateTitle"
                defaultMessage="Creating Components"
              />
            </p>
            <p>
              <FormattedMessage
                id="components.panel.tipCreateDescription"
                defaultMessage="Any standard design element — a frame, shape, or text — can be converted into a reusable component."
              />
            </p>
            <ol className="list-decimal list-inside mt-1 space-y-0.5">
              <li>
                <FormattedMessage
                  id="components.panel.tipCreateStepSelect"
                  defaultMessage="Select the element"
                />
              </li>
              <li>
                <FormattedMessage
                  id="components.panel.tipCreateStepShortcut"
                  defaultMessage="Press {shortcut} or click “Create Component” above"
                  values={{
                    shortcut: (
                      <kbd className="px-1 py-0.5 rounded bg-sidebar text-[9px] font-mono">
                        {platform.cmdKey}
                        {` `}
                        {platform.altKey}
                        {` K`}
                      </kbd>
                    ),
                  }}
                />
              </li>
            </ol>
            <p className="mt-1">
              <FormattedMessage
                id="components.panel.tipCreateOrigin"
                defaultMessage="The element becomes your component origin, marked with a magenta bounding box. You can also create nested components for more complex structures."
              />
            </p>
          </div>
          <div>
            <p className="font-medium text-foreground mb-1">
              <FormattedMessage id="components.panel.tipUseTitle" defaultMessage="Using Components" />
            </p>
            <p>
              <FormattedMessage
                id="components.panel.tipUseDescription"
                defaultMessage="Copy the component origin on the canvas to create an instance. Instances are marked with a violet bounding box when selected."
              />
            </p>
          </div>
        </div>
      ) : (
        <div ref={callback3} className="w-full flex flex-col gap-4 p-3 overflow-y-auto">
          {memo.map(({ document: document2, components }) => (
            <div className="flex flex-col gap-2" key={document2.id ?? ``}>
              {document2.id !== void 0 && (
                <button
                  type="button"
                  className="text-[13px] font-bold text-left truncate hover:text-accent-foreground"
                  onClick={() =>
                    IpcSingleton.getIPC().notify(`load-file`, {
                      fileURI: document2.uri.toString(),
                    })
                  }
                >
                  {zi(document2.uri)}
                </button>
              )}
              <div className="grid grid-cols-2 gap-2 items-start">
                {components.map((item) => (
                  <ComponentPreview
                    observeVisibility={callback}
                    unobserveVisibility={callback2}
                    node={item}
                    key={item.localID}
                  />
                ))}
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

function ComponentPreview({ node, observeVisibility, unobserveVisibility }) {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    value = (O2(node) && J2(node, void 0)) || node,
    [state, setState] = React.useState(value.thumbnail),
    ref = React.useRef(void 0),
    [src, setSrc] = React.useState(ref.current),
    [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState();
  React.useEffect(
    () => (
      (ref.current = state && URL.createObjectURL(state.blob)),
      setSrc(ref.current),
      () => {
        ref.current &&= (URL.revokeObjectURL(ref.current), void 0);
      }
    ),
    [state],
  );
  React.useEffect(() => {
    if (state3) return (observeVisibility(state3, setState2), () => unobserveVisibility(state3));
  }, [state3, observeVisibility, unobserveVisibility]);
  React.useEffect(() => {
    !state2 || state || value.destroyed || value.getThumbnail().then(setState);
  }, [value, state2, state]);
  let ref2 = React.useRef(null),
    callback = React.useCallback(() => {
      ref2.current?.parentElement?.removeChild(ref2.current);
      ref2.current = null;
    }, []);
  React.useEffect(() => () => callback(), [callback]);
  let callback2 = React.useCallback(
      (arg1) => {
        callback();
        let { width, height } = value.getVisualLocalBounds();
        ref2.current = document.createElement(`div`);
        ref2.current.style = `
      --image-blob-url: url("${src}");
      --width: ${width * sceneManager.camera.zoom}px;
      --height: ${height * sceneManager.camera.zoom}px;
    `;
        ref2.current.className = `
      bg-[image:var(--image-blob-url)]
      bg-contain
      bg-no-repeat
      w-[var(--width)]
      h-[var(--height)]
      absolute
      top-[calc(-1_*_var(--height))]
    `;
        document.body.appendChild(ref2.current);
        sceneManager.input.addDragDataForComponent(
          arg1.dataTransfer,
          node,
          ref2.current,
          sceneManager.camera.zoom * (value.localBounds().width / 2 - value.getVisualLocalBounds().x),
          sceneManager.camera.zoom * (value.localBounds().height / 2 - value.getVisualLocalBounds().y),
        );
      },
      [sceneManager, node, value, src, callback],
    ),
    callback3 = React.useCallback(() => {
      sceneManager.scenegraph.components.insertInstance(node, sceneManager.activePage);
    }, [sceneManager, node]),
    value2 = node.properties.name ?? intl.formatMessage(Nw(node.type));
  return (
    <div
      ref={setState3}
      className="flex flex-col gap-2 group"
      onDragStart={callback2}
      onDragEnd={callback}
      onClick={callback3}
    >
      <img
        className={classNames(
          `aspect-square object-contain p-2 rounded bg-sidebar transition-opacity duration-250 group-hover:bg-accent`,
          !src && `opacity-0`,
        )}
        src={src}
        alt={value2}
      />
      <span className="text-[13px] text-foreground group-hover:text-accent-foreground text-left truncate">
        {value2}
      </span>
    </div>
  );
}

function IPn(arg1) {
  let items = [];
  for (let value of arg1.documents.values()) for (let value2 of zPn(value)) items.push(value2);
  return items.sort(RPn);
}

function LPn(arg1) {
  let result = Array.from(arg1.documents.values())
    .filter((item) => item.id !== void 0)
    .sort((left, right) => zi(left.uri).localeCompare(zi(right.uri)));
  return [arg1.document, ...result]
    .map((item) => ({
      document: item,
      components: zPn(item).sort(RPn),
    }))
    .filter(({ components }) => components.length !== 0);
}

function RPn(arg1, arg2) {
  let value = arg1.properties.name ?? Pw(arg1.type),
    value2 = arg2.properties.name ?? Pw(arg2.type),
    result = value.localeCompare(value2);
  return result === 0 ? arg1.localID - arg2.localID : result;
}

function zPn(arg1) {
  let items = [],
    value = new Set(),
    handleAction = (arg12) => {
      if (O2(arg12)) {
        items.push(arg12);
        for (let value2 of M2(arg12)) value.add(value2);
      } else arg12.reusable && !value.has(arg12) && items.push(arg12);
      arg12.children.forEach(handleAction);
    };
  arg1.isValid() && handleAction(arg1.rootNode);
  return items;
}

function BPn(arg1) {
  return arg1.isUnique && !arg1.reusable;
}

export { ComponentBrowser, IPn };
