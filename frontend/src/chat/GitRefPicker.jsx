import {
  $7n,
  ComboboxInput,
  ComboboxList,
  ComboboxPopup,
  ComboboxPortal,
  ComboboxPositioner,
  ComboboxStatus,
  ComboboxTrigger,
  ComboboxValues,
  ComboboxVirtualItem,
  FormattedMessage,
  IpcSingleton,
  J7n,
  LoaderCircleIcon,
  Mu,
  Oi,
  PlusIcon,
  Q7n,
  Qj,
  R5n,
  React,
  RotateCwIcon,
  SearchIcon,
  Tooltip,
  X7n,
  Y7n,
  Z7n,
  aKt,
  defineMessages,
  e9n,
  jsxRuntime,
  sKt,
  useDialogHost,
  useIntl,
} from "../runtime.js";

var $V;
function GitRefPicker({ workspaceKey, onCloseAutoFocus }) {
  let iPC = IpcSingleton.getIPC(),
    intl = useIntl(),
    dialogHost = useDialogHost(),
    [state, setState] = React.useState($V?.workspaceKey === workspaceKey ? $V.head : void 0),
    [open, setOpen] = React.useState(false),
    [query, setQuery] = React.useState(``),
    [state2, setState2] = React.useState(),
    [disabled, setDisabled] = React.useState(false),
    [state3, setState3] = React.useState(false),
    [state4, setState4] = React.useState(),
    ref = React.useRef(false),
    ref2 = React.useRef(0),
    ref3 = React.useRef(false),
    callback = React.useCallback(() => {
      iPC
        .request(`git-head`)
        .then((result2) => {
          $V = {
            workspaceKey,
            head: result2,
          };
          setState((arg1) =>
            arg1?.name === result2?.name && arg1?.detached === result2?.detached ? arg1 : result2,
          );
        })
        .catch((error) => {
          Mu(error);
        });
    }, [iPC, workspaceKey]);
  React.useEffect(
    () => (
      callback(),
      window.addEventListener(`focus`, callback),
      () => {
        window.removeEventListener(`focus`, callback);
      }
    ),
    [callback],
  );
  let callback2 = React.useCallback(
    (arg1, arg2) => {
      let value4 = ++ref2.current;
      ref3.current = false;
      iPC
        .request(`git-refs-search`, {
          query: arg1,
          cursor: 0,
          refresh: arg2,
        })
        .then((result2) => {
          value4 === ref2.current && (setState2(result2), setDisabled(false), setState3(false));
        })
        .catch((error) => {
          value4 === ref2.current && setState3(true);
          Mu(error);
        });
    },
    [iPC],
  );
  React.useEffect(() => {
    if (!open) return;
    let value4 = ref.current;
    ref.current = false;
    callback2(query, value4);
  }, [open, query, callback2]);
  let handleAction = () => {
      if (state2 == null || disabled || state2.refs.length >= state2.totalCount || ref3.current) return;
      let value4 = ref2.current;
      ref3.current = true;
      iPC
        .request(`git-refs-search`, {
          query,
          cursor: state2.refs.length,
          refresh: false,
        })
        .then((result2) => {
          value4 === ref2.current &&
            ((ref3.current = false),
            setState2({
              ...result2,
              refs: [...state2.refs, ...result2.refs],
            }));
        })
        .catch((error) => {
          value4 === ref2.current && (ref3.current = false);
          Mu(error);
        });
    },
    memo = React.useMemo(() => {
      if (state3) return [];
      let result2 = (state2?.refs ?? []).map((item) => ({
        kind: 0,
        ref: item,
      }));
      state2?.newBranchName != null &&
        result2.push({
          kind: 1,
          name: state2.newBranchName,
        });
      return result2;
    }, [state2, state3]),
    memo2 = React.useMemo(
      () =>
        state == null || state.detached
          ? null
          : {
              kind: 0,
              ref: {
                kind: Oi.Branch,
                name: state.name,
              },
            },
      [state],
    );
  if (state == null) return null;
  let result = intl.formatMessage({
      id: `agent.gitRef.switch`,
      defaultMessage: `Switch ref`,
      description: `Tooltip of the button that shows the checked out git ref and opens the list of branches and tags. A ref is a branch or a tag.`,
    }),
    handleAction2 = (arg1, arg2, arg3) => {
      setState4(arg1);
      arg2
        .then((result2) => {
          $V = {
            workspaceKey,
            head: result2.head,
          };
          setState(result2.head);
          result2.error != null &&
            Qj.error(
              intl.formatMessage(arg3, {
                ref: arg1,
              }),
              {
                description: result2.error,
                descriptionClassName: `whitespace-pre-line`,
              },
            );
        })
        .catch((error) => {
          Mu(error);
        })
        .finally(() => {
          setState4(void 0);
        });
    },
    handleAction3 = (arg1) => {
      switch (arg1.kind) {
        case 0:
          (memo2 != null && $7n(arg1, memo2)) ||
            handleAction2(
              arg1.ref.kind === Oi.RemoteBranch
                ? arg1.ref.name.slice(arg1.ref.name.indexOf(`/`) + 1)
                : arg1.ref.name,
              iPC.request(`git-switch-ref`, {
                kind: arg1.ref.kind,
                name: arg1.ref.name,
              }),
              Z7n.switch,
            );
          break;
        case 1:
          handleAction2(
            arg1.name,
            iPC.request(`git-create-branch`, {
              name: arg1.name,
            }),
            Z7n.create,
          );
          break;
        default:
          throw Error(`Unhandled picker item: ${JSON.stringify(arg1)}`);
      }
    },
    value = state4 != null,
    value2 = state4 ?? state.name,
    value3 = state.detached && !value ? sKt : aKt;
  return (
    <ComboboxValues
      items={memo}
      filter={null}
      value={memo2}
      isItemEqualToValue={$7n}
      itemToStringLabel={e9n}
      autoHighlight
      disabled={value}
      open={open}
      onOpenChange={(event) => {
        event && !open && ((ref.current = true), setDisabled(true), callback());
        setOpen(event);
      }}
      onOpenChangeComplete={(event) => {
        event || setQuery(``);
      }}
      inputValue={query}
      onInputValueChange={(event, arg2) => {
        arg2.reason !== `item-press` && event !== query && (setQuery(event), setDisabled(true));
      }}
      onValueChange={(event) => {
        event != null && handleAction3(event);
      }}
    >
      <Tooltip side="bottom" disabled={open} content={result}>
        <ComboboxTrigger
          aria-label={intl.formatMessage(
            {
              id: `agent.gitRef.switchFrom`,
              defaultMessage: `Switch ref, on {ref}`,
              description: `Accessible name of the button that shows the checked out git ref. {ref} is the branch name or commit hash.`,
            },
            {
              ref: value2,
            },
          )}
          className="flex h-7 shrink-0 items-center gap-1 rounded-xl px-2 text-[13px]/4 text-muted-foreground outline-none transition-[color,background-color,scale] duration-200 ease-spring hover:bg-black/5 focus-visible:focus-ring active:scale-[0.96] data-[disabled]:opacity-60 data-[popup-open]:bg-black/5 motion-reduce:transition-none dark:hover:bg-white/10 dark:data-[popup-open]:bg-white/10"
        >
          {value ? (
            <LoaderCircleIcon className="size-[15px] shrink-0 animate-spin motion-reduce:animate-none" />
          ) : (
            jsxRuntime.jsx(value3, {
              className: `size-[15px] shrink-0`,
            })
          )}
          <span className="max-w-40 truncate @max-md/input-toolbar:hidden">{value2}</span>
        </ComboboxTrigger>
      </Tooltip>
      <ComboboxPortal container={dialogHost ?? void 0}>
        <ComboboxPositioner
          side="top"
          align="start"
          sideOffset={4}
          collisionPadding={8}
          className="z-50 outline-none"
        >
          <ComboboxPopup
            aria-label={result}
            finalFocus={onCloseAutoFocus == null ? void 0 : R5n(onCloseAutoFocus)}
            className="pointer-events-auto flex h-80 max-h-(--available-height) w-72 max-w-(--available-width) origin-[var(--transform-origin)] flex-col overflow-hidden rounded-md border bg-popover text-[13px]/4 text-popover-foreground shadow-lg outline-none transition-[transform,scale,opacity] data-[ending-style]:scale-95 data-[ending-style]:opacity-0 data-[starting-style]:scale-95 data-[starting-style]:opacity-0"
          >
            <div className="flex shrink-0 items-center gap-2 border-b border-border px-3.5 dark:border-foreground/10">
              <SearchIcon className="size-3 shrink-0 text-foreground/40" />
              <ComboboxInput
                spellCheck={false}
                placeholder={intl.formatMessage({
                  id: `agent.gitRef.searchPlaceholder`,
                  defaultMessage: `Search refs…`,
                })}
                className="w-full bg-transparent py-2.5 text-foreground outline-none placeholder:text-foreground/40"
              />
            </div>
            {state3 && (
              <div role="alert" className="p-1.5">
                <div className="px-2 py-2 text-muted-foreground">
                  <FormattedMessage
                    id="agent.gitRef.loadFailed"
                    defaultMessage="Couldn't load refs"
                    description="Shown in place of the list of git branches and tags when reading them failed."
                  />
                </div>
                <button
                  type="button"
                  onClick={() => {
                    setState3(false);
                    callback2(query, true);
                  }}
                  className={`${Y7n} w-full hover:bg-accent hover:text-accent-foreground focus-visible:bg-accent focus-visible:text-accent-foreground`}
                >
                  <RotateCwIcon className="size-3 shrink-0 text-muted-foreground" />
                  <FormattedMessage id="agent.gitRef.retry" defaultMessage="Try again" />
                </button>
              </div>
            )}
            <ComboboxStatus>
              {state2 != null && !state3 && (
                <div className="px-3.5 py-3 text-muted-foreground">
                  <FormattedMessage id="agent.gitRef.empty" defaultMessage="No refs found" />
                </div>
              )}
            </ComboboxStatus>
            <ComboboxList
              onScroll={(event) => {
                let currentTarget = event.currentTarget;
                currentTarget.scrollHeight - currentTarget.scrollTop - currentTarget.clientHeight <
                  J7n && handleAction();
              }}
              className="min-h-0 flex-1 scroll-py-1.5 overflow-y-auto overscroll-contain p-1.5 outline-none empty:hidden"
            >
              {(arg1) => {
                switch (arg1.kind) {
                  case 0: {
                    let result2 = Q7n(arg1.ref);
                    return (
                      <ComboboxVirtualItem
                        value={arg1}
                        disabled={disabled}
                        className={X7n}
                        key={`${arg1.ref.kind}:${arg1.ref.name}`}
                      >
                        <span className="min-w-0 flex-1 truncate" title={arg1.ref.name}>
                          {arg1.ref.name}
                        </span>
                        {result2 != null && (
                          <span className="shrink-0 text-xxs text-muted-foreground">
                            {intl.formatMessage(result2)}
                          </span>
                        )}
                      </ComboboxVirtualItem>
                    );
                  }
                  case 1:
                    return (
                      <ComboboxVirtualItem
                        value={arg1}
                        disabled={disabled}
                        className={X7n}
                        key={`create`}
                      >
                        <PlusIcon className="size-3 shrink-0 text-muted-foreground" />
                        <span className="min-w-0 flex-1 truncate">
                          <FormattedMessage
                            id="agent.gitRef.create"
                            defaultMessage="Create branch “{name}”"
                            description="Menu item that creates a git branch from the checked out commit and switches to it. {name} is the branch name."
                            values={{
                              name: arg1.name,
                            }}
                          />
                        </span>
                      </ComboboxVirtualItem>
                    );
                  default:
                    throw Error(`Unhandled picker item: ${JSON.stringify(arg1)}`);
                }
              }}
            </ComboboxList>
          </ComboboxPopup>
        </ComboboxPositioner>
      </ComboboxPortal>
    </ComboboxValues>
  );
}

var n9n = [
  {
    name: `Aerial Gravitas - Carbon Frost`,
    style: `Aerial Gravitas`,
    thumbnailWeb: `images/styles/web/aerial-gravitas-carbon-frost-web.webp`,
    thumbnailWebApp: `images/styles/web-app/aerial-gravitas-carbon-frost-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/aerial-gravitas-carbon-frost-mobile.webp`,
    params: {
      headings: `Dela Gothic One`,
      body: `Hanken Grotesk`,
      captions: `Instrument Serif`,
      data: `Fragment Mono`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Aerial Photography`,
    },
  },
  {
    name: `Aerial Gravitas - Warm Concrete`,
    style: `Aerial Gravitas`,
    thumbnailWeb: `images/styles/web/aerial-gravitas-warm-concrete-web.webp`,
    thumbnailWebApp: `images/styles/web-app/aerial-gravitas-warm-concrete-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/aerial-gravitas-warm-concrete-mobile.webp`,
    params: {
      headings: `Anton`,
      body: `Instrument Sans`,
      captions: `Instrument Serif`,
      data: `IBM Plex Mono`,
      colorPalette: `Warm Concrete`,
      roundness: `Basic Roundness`,
      elevation: `Sharp Depth`,
      decorativeImagery: `Cartographic Grid Overlay`,
    },
  },
  {
    name: `Artisan Editorial - Heritage Warmth`,
    style: `Artisan Editorial`,
    thumbnailWeb: `images/styles/web/artisan-editorial-heritage-warmth-web.webp`,
    thumbnailWebApp: `images/styles/web-app/artisan-editorial-heritage-warmth-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/artisan-editorial-heritage-warmth-mobile.webp`,
    params: {
      headings: `Fraunces`,
      body: `Karla`,
      captions: `Instrument Sans`,
      colorPalette: `Heritage Warmth`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Lifestyle Workspace Photography`,
    },
  },
  {
    name: `Artisan Editorial - Parchment Gold`,
    style: `Artisan Editorial`,
    thumbnailWeb: `images/styles/web/artisan-editorial-parchment-gold-web.webp`,
    thumbnailWebApp: `images/styles/web-app/artisan-editorial-parchment-gold-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/artisan-editorial-parchment-gold-mobile.webp`,
    params: {
      headings: `Cormorant Infant`,
      body: `Newsreader`,
      captions: `Instrument Sans`,
      colorPalette: `Parchment Gold`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Architectural Hand Illustrations`,
    },
  },
  {
    name: `Cinematic Alternating - Deep Space Neon`,
    style: `Cinematic Alternating`,
    thumbnailWeb: `images/styles/web/cinematic-alternating-deep-space-neon-web.webp`,
    thumbnailWebApp: `images/styles/web-app/cinematic-alternating-deep-space-neon-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/cinematic-alternating-deep-space-neon-mobile.webp`,
    params: {
      headings: `Oswald`,
      body: `Hanken Grotesk`,
      captions: `Fragment Mono`,
      colorPalette: `Deep Space Neon`,
      roundness: `Basic Roundness`,
      elevation: `Sharp Depth`,
      decorativeImagery: `Atmospheric Landscape Photography`,
    },
  },
  {
    name: `Cinematic Alternating - Forest Sage`,
    style: `Cinematic Alternating`,
    thumbnailWeb: `images/styles/web/cinematic-alternating-forest-sage-web.webp`,
    thumbnailWebApp: `images/styles/web-app/cinematic-alternating-forest-sage-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/cinematic-alternating-forest-sage-mobile.webp`,
    params: {
      headings: `Instrument Serif`,
      body: `Manrope`,
      captions: `Fragment Mono`,
      colorPalette: `Forest Sage`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
      decorativeImagery: `Atmospheric Landscape Photography`,
    },
  },
  {
    name: `Editorial Scientific - Carbon Frost`,
    style: `Editorial Scientific`,
    thumbnailWeb: `images/styles/web/editorial-scientific-carbon-frost-web.webp`,
    thumbnailWebApp: `images/styles/web-app/editorial-scientific-carbon-frost-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/editorial-scientific-carbon-frost-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `Newsreader`,
      captions: `IBM Plex Mono`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
      decorativeImagery: `Technical Construction Overlay`,
    },
  },
  {
    name: `Editorial Scientific - Fern Journal`,
    style: `Editorial Scientific`,
    thumbnailWeb: `images/styles/web/editorial-scientific-fern-journal-web.webp`,
    thumbnailWebApp: `images/styles/web-app/editorial-scientific-fern-journal-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/editorial-scientific-fern-journal-mobile.webp`,
    params: {
      headings: `Manrope`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Fern Journal`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Landscape Photography`,
    },
  },
  {
    name: `Illustrated Warm - Warm Linen`,
    style: `Illustrated Warm`,
    thumbnailWeb: `images/styles/web/illustrated-warm-warm-linen-web.webp`,
    thumbnailWebApp: `images/styles/web-app/illustrated-warm-warm-linen-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/illustrated-warm-warm-linen-mobile.webp`,
    params: {
      headings: `Fraunces`,
      body: `Karla`,
      captions: `Instrument Sans`,
      colorPalette: `Warm Linen`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
      decorativeImagery: `Storybook Character Illustrations`,
    },
  },
  {
    name: `Illustrated Warm - Tangerine Orbit`,
    style: `Illustrated Warm`,
    thumbnailWeb: `images/styles/web/illustrated-warm-tangerine-orbit-web.webp`,
    thumbnailWebApp: `images/styles/web-app/illustrated-warm-tangerine-orbit-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/illustrated-warm-tangerine-orbit-mobile.webp`,
    params: {
      headings: `Bricolage Grotesque`,
      body: `DM Sans`,
      captions: `Caveat`,
      colorPalette: `Tangerine Orbit`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Confetti Sparkle Marks`,
    },
  },
  {
    name: `Inline Friendly - Forest Sage`,
    style: `Inline Friendly`,
    thumbnailWeb: `images/styles/web/inline-friendly-forest-sage-web.webp`,
    thumbnailWebApp: `images/styles/web-app/inline-friendly-forest-sage-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/inline-friendly-forest-sage-mobile.webp`,
    params: {
      headings: `Dela Gothic One`,
      body: `Karla`,
      captions: `Caveat`,
      colorPalette: `Forest Sage`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
    },
  },
  {
    name: `Inline Friendly - Warm Linen`,
    style: `Inline Friendly`,
    thumbnailWeb: `images/styles/web/inline-friendly-warm-linen-web.webp`,
    thumbnailWebApp: `images/styles/web-app/inline-friendly-warm-linen-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/inline-friendly-warm-linen-mobile.webp`,
    params: {
      headings: `Fraunces`,
      body: `Instrument Sans`,
      captions: `Gwendolyn`,
      colorPalette: `Warm Linen`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
    },
  },
  {
    name: `Monumental Editorial - Warm Concrete`,
    style: `Monumental Editorial`,
    thumbnailWeb: `images/styles/web/monumental-editorial-warm-concrete-web.webp`,
    thumbnailWebApp: `images/styles/web-app/monumental-editorial-warm-concrete-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/monumental-editorial-warm-concrete-mobile.webp`,
    params: {
      headings: `Big Shoulders`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Warm Concrete`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Hospitality Interior Photography`,
    },
  },
  {
    name: `Monumental Editorial - Parchment Gold`,
    style: `Monumental Editorial`,
    thumbnailWeb: `images/styles/web/monumental-editorial-parchment-gold-web.webp`,
    thumbnailWebApp: `images/styles/web-app/monumental-editorial-parchment-gold-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/monumental-editorial-parchment-gold-mobile.webp`,
    params: {
      headings: `Bodoni Moda`,
      body: `Newsreader`,
      captions: `Karla`,
      colorPalette: `Parchment Gold`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Hospitality Interior Photography`,
    },
  },
  {
    name: `Product Demo - Deep Space Neon`,
    style: `Product Demo`,
    thumbnailWeb: `images/styles/web/product-demo-deep-space-neon-web.webp`,
    thumbnailWebApp: `images/styles/web-app/product-demo-deep-space-neon-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/product-demo-deep-space-neon-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `Manrope`,
      captions: `Instrument Sans`,
      data: `IBM Plex Mono`,
      colorPalette: `Deep Space Neon`,
      roundness: `Basic Roundness`,
      elevation: `Sharp Depth`,
    },
  },
  {
    name: `Product Demo - Tangerine Orbit`,
    style: `Product Demo`,
    thumbnailWeb: `images/styles/web/product-demo-tangerine-orbit-web.webp`,
    thumbnailWebApp: `images/styles/web-app/product-demo-tangerine-orbit-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/product-demo-tangerine-orbit-mobile.webp`,
    params: {
      headings: `Syne`,
      body: `Instrument Sans`,
      captions: `Manrope`,
      data: `Fragment Mono`,
      colorPalette: `Tangerine Orbit`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Soft Bento - Fern Journal`,
    style: `Soft Bento`,
    thumbnailWeb: `images/styles/web/soft-bento-fern-journal-web.webp`,
    thumbnailWebApp: `images/styles/web-app/soft-bento-fern-journal-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/soft-bento-fern-journal-mobile.webp`,
    params: {
      headings: `Bricolage Grotesque`,
      body: `DM Sans`,
      captions: `Instrument Sans`,
      data: `IBM Plex Mono`,
      colorPalette: `Fern Journal`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
    },
  },
  {
    name: `Soft Bento - Carbon Frost`,
    style: `Soft Bento`,
    thumbnailWeb: `images/styles/web/soft-bento-carbon-frost-web.webp`,
    thumbnailWebApp: `images/styles/web-app/soft-bento-carbon-frost-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/soft-bento-carbon-frost-mobile.webp`,
    params: {
      headings: `Manrope`,
      body: `Karla`,
      captions: `Instrument Sans`,
      data: `Fragment Mono`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
    },
  },
  {
    name: `Spatial Plus - Terminal Green`,
    style: `Spatial Plus`,
    thumbnailWeb: `images/styles/web/spatial-plus-terminal-green-web.webp`,
    thumbnailWebApp: `images/styles/web-app/spatial-plus-terminal-green-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/spatial-plus-terminal-green-mobile.webp`,
    params: {
      headings: `Dela Gothic One`,
      body: `Karla`,
      captions: `Instrument Sans`,
      colorPalette: `Terminal Green`,
      roundness: `Basic Roundness`,
      elevation: `Sharp Depth`,
      decorativeImagery: `Editorial Portrait Photography`,
    },
  },
  {
    name: `Spatial Plus - Heritage Warmth`,
    style: `Spatial Plus`,
    thumbnailWeb: `images/styles/web/spatial-plus-heritage-warmth-web.webp`,
    thumbnailWebApp: `images/styles/web-app/spatial-plus-heritage-warmth-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/spatial-plus-heritage-warmth-mobile.webp`,
    params: {
      headings: `Syne`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Heritage Warmth`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
      decorativeImagery: `Landscape Photography`,
    },
  },
  {
    name: `Centered Serif List - Prismatic White`,
    style: `Centered Serif List`,
    thumbnailWeb: `images/styles/web/centered-serif-list-prismatic-white-web.webp`,
    thumbnailWebApp: `images/styles/web-app/centered-serif-list-prismatic-white-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/centered-serif-list-prismatic-white-mobile.webp`,
    params: {
      headings: `Cormorant Infant`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Prismatic White`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Prismatic Cell Overlay`,
    },
  },
  {
    name: `Centered Serif List - Parchment Gold`,
    style: `Centered Serif List`,
    thumbnailWeb: `images/styles/web/centered-serif-list-parchment-gold-web.webp`,
    thumbnailWebApp: `images/styles/web-app/centered-serif-list-parchment-gold-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/centered-serif-list-parchment-gold-mobile.webp`,
    params: {
      headings: `Bodoni Moda`,
      body: `Karla`,
      captions: `Instrument Sans`,
      colorPalette: `Parchment Gold`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Prismatic Cell Overlay`,
    },
  },
  {
    name: `Dark Centered Platform - Violet Void`,
    style: `Dark Centered Platform`,
    thumbnailWeb: `images/styles/web/dark-centered-platform-violet-void-web.webp`,
    thumbnailWebApp: `images/styles/web-app/dark-centered-platform-violet-void-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/dark-centered-platform-violet-void-mobile.webp`,
    params: {
      headings: `Chakra Petch`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Violet Void`,
      roundness: `Basic Roundness`,
      elevation: `Sharp Depth`,
      decorativeImagery: `Neon Streak Overlay`,
    },
  },
  {
    name: `Dark Centered Platform - Deep Space Neon`,
    style: `Dark Centered Platform`,
    thumbnailWeb: `images/styles/web/dark-centered-platform-deep-space-neon-web.webp`,
    thumbnailWebApp: `images/styles/web-app/dark-centered-platform-deep-space-neon-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/dark-centered-platform-deep-space-neon-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `Manrope`,
      captions: `Instrument Sans`,
      colorPalette: `Deep Space Neon`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
      decorativeImagery: `Neon Streak Overlay`,
    },
  },
  {
    name: `Saturated Code Bridge - Electric Cobalt`,
    style: `Saturated Code Bridge`,
    thumbnailWeb: `images/styles/web/saturated-code-bridge-electric-cobalt-web.webp`,
    thumbnailWebApp: `images/styles/web-app/saturated-code-bridge-electric-cobalt-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/saturated-code-bridge-electric-cobalt-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `IBM Plex Mono`,
      captions: `Instrument Sans`,
      data: `Fragment Mono`,
      colorPalette: `Electric Cobalt`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Pixel Grid Illustration`,
    },
  },
  {
    name: `Saturated Code Bridge - Terminal Green`,
    style: `Saturated Code Bridge`,
    thumbnailWeb: `images/styles/web/saturated-code-bridge-terminal-green-web.webp`,
    thumbnailWebApp: `images/styles/web-app/saturated-code-bridge-terminal-green-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/saturated-code-bridge-terminal-green-mobile.webp`,
    params: {
      headings: `Silkscreen`,
      body: `Instrument Sans`,
      captions: `IBM Plex Mono`,
      data: `Fragment Mono`,
      colorPalette: `Terminal Green`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
      decorativeImagery: `Pixel Grid Illustration`,
    },
  },
  {
    name: `Modular Bento Showcase - Onyx Peach`,
    style: `Modular Bento Showcase`,
    thumbnailWeb: `images/styles/web/modular-bento-showcase-onyx-peach-web.webp`,
    thumbnailWebApp: `images/styles/web-app/modular-bento-showcase-onyx-peach-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/modular-bento-showcase-onyx-peach-mobile.webp`,
    params: {
      headings: `Fraunces`,
      body: `Instrument Sans`,
      captions: `Karla`,
      colorPalette: `Onyx Peach`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
      decorativeImagery: `Cinematic Grain Photography`,
    },
  },
  {
    name: `Modular Bento Showcase - Carbon Frost`,
    style: `Modular Bento Showcase`,
    thumbnailWeb: `images/styles/web/modular-bento-showcase-carbon-frost-web.webp`,
    thumbnailWebApp: `images/styles/web-app/modular-bento-showcase-carbon-frost-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/modular-bento-showcase-carbon-frost-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `Manrope`,
      captions: `Instrument Sans`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Cinematic Grain Photography`,
    },
  },
  {
    name: `Gradient Prompt Stack - Solar Warmth`,
    style: `Gradient Prompt Stack`,
    thumbnailWeb: `images/styles/web/gradient-prompt-stack-solar-warmth-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-prompt-stack-solar-warmth-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-prompt-stack-solar-warmth-mobile.webp`,
    params: {
      headings: `Syne`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      data: `IBM Plex Mono`,
      colorPalette: `Solar Warmth`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
    },
  },
  {
    name: `Gradient Prompt Stack - Carbon Frost`,
    style: `Gradient Prompt Stack`,
    thumbnailWeb: `images/styles/web/gradient-prompt-stack-carbon-frost-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-prompt-stack-carbon-frost-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-prompt-stack-carbon-frost-mobile.webp`,
    params: {
      headings: `Bricolage Grotesque`,
      body: `DM Sans`,
      captions: `Instrument Sans`,
      data: `Geist Mono`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
    },
  },
  {
    name: `Editorial Landscape Stack - Alpine Terracotta`,
    style: `Editorial Landscape Stack`,
    thumbnailWeb: `images/styles/web/editorial-landscape-stack-alpine-terracotta-web.webp`,
    thumbnailWebApp: `images/styles/web-app/editorial-landscape-stack-alpine-terracotta-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/editorial-landscape-stack-alpine-terracotta-mobile.webp`,
    params: {
      headings: `Instrument Serif`,
      body: `Hanken Grotesk`,
      captions: `Fragment Mono`,
      data: `Geist`,
      colorPalette: `Alpine Terracotta`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Landscape Photography`,
    },
  },
  {
    name: `Editorial Landscape Stack - Heritage Warmth`,
    style: `Editorial Landscape Stack`,
    thumbnailWeb: `images/styles/web/editorial-landscape-stack-heritage-warmth-web.webp`,
    thumbnailWebApp: `images/styles/web-app/editorial-landscape-stack-heritage-warmth-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/editorial-landscape-stack-heritage-warmth-mobile.webp`,
    params: {
      headings: `Fraunces`,
      body: `Karla`,
      captions: `IBM Plex Mono`,
      data: `Inter`,
      colorPalette: `Heritage Warmth`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Landscape Photography`,
    },
  },
  {
    name: `Color Block Stack - Bold Tangerine`,
    style: `Color Block Stack`,
    thumbnailWeb: `images/styles/web/color-block-stack-bold-tangerine-web.webp`,
    thumbnailWebApp: `images/styles/web-app/color-block-stack-bold-tangerine-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/color-block-stack-bold-tangerine-mobile.webp`,
    params: {
      headings: `Archivo Black`,
      body: `DM Sans`,
      captions: `Instrument Sans`,
      data: `IBM Plex Mono`,
      colorPalette: `Bold Tangerine`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Color Block Stack - Warm Concrete`,
    style: `Color Block Stack`,
    thumbnailWeb: `images/styles/web/color-block-stack-warm-concrete-web.webp`,
    thumbnailWebApp: `images/styles/web-app/color-block-stack-warm-concrete-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/color-block-stack-warm-concrete-mobile.webp`,
    params: {
      headings: `Dela Gothic One`,
      body: `Karla`,
      captions: `Instrument Sans`,
      data: `Fragment Mono`,
      colorPalette: `Warm Concrete`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Blueprint Technical - Rose Charcoal`,
    style: `Blueprint Technical`,
    thumbnailWeb: `images/styles/web/blueprint-technical-rose-charcoal-web.webp`,
    thumbnailWebApp: `images/styles/web-app/blueprint-technical-rose-charcoal-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/blueprint-technical-rose-charcoal-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      data: `IBM Plex Mono`,
      colorPalette: `Rose Charcoal`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Technical Construction Overlay`,
    },
  },
  {
    name: `Blueprint Technical - Fern Journal`,
    style: `Blueprint Technical`,
    thumbnailWeb: `images/styles/web/blueprint-technical-fern-journal-web.webp`,
    thumbnailWebApp: `images/styles/web-app/blueprint-technical-fern-journal-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/blueprint-technical-fern-journal-mobile.webp`,
    params: {
      headings: `Barlow Condensed`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      data: `IBM Plex Mono`,
      colorPalette: `Fern Journal`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Technical Construction Overlay`,
    },
  },
  {
    name: `Narrative Illustrated - Twilight Garden`,
    style: `Narrative Illustrated`,
    thumbnailWeb: `images/styles/web/narrative-illustrated-twilight-garden-web.webp`,
    thumbnailWebApp: `images/styles/web-app/narrative-illustrated-twilight-garden-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/narrative-illustrated-twilight-garden-mobile.webp`,
    params: {
      headings: `Fraunces`,
      body: `Karla`,
      colorPalette: `Twilight Garden`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
      decorativeImagery: `Painterly Scene Illustration`,
    },
  },
  {
    name: `Narrative Illustrated - Warm Linen`,
    style: `Narrative Illustrated`,
    thumbnailWeb: `images/styles/web/narrative-illustrated-warm-linen-web.webp`,
    thumbnailWebApp: `images/styles/web-app/narrative-illustrated-warm-linen-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/narrative-illustrated-warm-linen-mobile.webp`,
    params: {
      headings: `Cormorant Infant`,
      body: `Instrument Sans`,
      colorPalette: `Warm Linen`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Pixel Art Accent`,
    },
  },
  {
    name: `Cinematic Device Column - Lavender Mist`,
    style: `Cinematic Device Column`,
    thumbnailWeb: `images/styles/web/cinematic-device-column-lavender-mist-web.webp`,
    thumbnailWebApp: `images/styles/web-app/cinematic-device-column-lavender-mist-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/cinematic-device-column-lavender-mist-mobile.webp`,
    params: {
      headings: `Barlow Condensed`,
      body: `Manrope`,
      colorPalette: `Lavender Mist`,
      roundness: `Basic Roundness`,
      elevation: `Sharp Depth`,
      decorativeImagery: `Atmospheric Landscape Photography`,
    },
  },
  {
    name: `Cinematic Device Column - Forest Sage`,
    style: `Cinematic Device Column`,
    thumbnailWeb: `images/styles/web/cinematic-device-column-forest-sage-web.webp`,
    thumbnailWebApp: `images/styles/web-app/cinematic-device-column-forest-sage-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/cinematic-device-column-forest-sage-mobile.webp`,
    params: {
      headings: `Fahkwang`,
      body: `Instrument Sans`,
      colorPalette: `Forest Sage`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
      decorativeImagery: `Atmospheric Landscape Photography`,
    },
  },
  {
    name: `Split Inverse Showcase - Warm Parchment`,
    style: `Split Inverse Showcase`,
    thumbnailWeb: `images/styles/web/split-inverse-showcase-warm-parchment-web.webp`,
    thumbnailWebApp: `images/styles/web-app/split-inverse-showcase-warm-parchment-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/split-inverse-showcase-warm-parchment-mobile.webp`,
    params: {
      headings: `Space Grotesk`,
      body: `Manrope`,
      captions: `Instrument Sans`,
      colorPalette: `Warm Parchment`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
    },
  },
  {
    name: `Split Inverse Showcase - Tangerine Orbit`,
    style: `Split Inverse Showcase`,
    thumbnailWeb: `images/styles/web/split-inverse-showcase-tangerine-orbit-web.webp`,
    thumbnailWebApp: `images/styles/web-app/split-inverse-showcase-tangerine-orbit-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/split-inverse-showcase-tangerine-orbit-mobile.webp`,
    params: {
      headings: `Barlow Condensed`,
      body: `Instrument Sans`,
      captions: `Manrope`,
      colorPalette: `Tangerine Orbit`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
    },
  },
  {
    name: `Illustrated Ribbon Stack - Spring Meadow`,
    style: `Illustrated Ribbon Stack`,
    thumbnailWeb: `images/styles/web/illustrated-ribbon-stack-spring-meadow-web.webp`,
    thumbnailWebApp: `images/styles/web-app/illustrated-ribbon-stack-spring-meadow-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/illustrated-ribbon-stack-spring-meadow-mobile.webp`,
    params: {
      headings: `Bricolage Grotesque`,
      body: `Outfit`,
      colorPalette: `Spring Meadow`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Storybook Character Illustrations`,
    },
  },
  {
    name: `Illustrated Ribbon Stack - Warm Linen`,
    style: `Illustrated Ribbon Stack`,
    thumbnailWeb: `images/styles/web/illustrated-ribbon-stack-warm-linen-web.webp`,
    thumbnailWebApp: `images/styles/web-app/illustrated-ribbon-stack-warm-linen-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/illustrated-ribbon-stack-warm-linen-mobile.webp`,
    params: {
      headings: `Dela Gothic One`,
      body: `Karla`,
      colorPalette: `Warm Linen`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Candid Lifestyle Photography`,
    },
  },
  {
    name: `Centered Device Cascade - Minimal Ink`,
    style: `Centered Device Cascade`,
    thumbnailWeb: `images/styles/web/centered-device-cascade-minimal-ink-web.webp`,
    thumbnailWebApp: `images/styles/web-app/centered-device-cascade-minimal-ink-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/centered-device-cascade-minimal-ink-mobile.webp`,
    params: {
      headings: `Manrope`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Centered Device Cascade - Carbon Frost`,
    style: `Centered Device Cascade`,
    thumbnailWeb: `images/styles/web/centered-device-cascade-carbon-frost-web.webp`,
    thumbnailWebApp: `images/styles/web-app/centered-device-cascade-carbon-frost-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/centered-device-cascade-carbon-frost-mobile.webp`,
    params: {
      headings: `Bricolage Grotesque`,
      body: `DM Sans`,
      captions: `Instrument Sans`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
    },
  },
  {
    name: `Anchored Ribbon Grid - Lavender Cream`,
    style: `Anchored Ribbon Grid`,
    thumbnailWeb: `images/styles/web/anchored-ribbon-grid-lavender-cream-web.webp`,
    thumbnailWebApp: `images/styles/web-app/anchored-ribbon-grid-lavender-cream-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/anchored-ribbon-grid-lavender-cream-mobile.webp`,
    params: {
      headings: `Syne`,
      body: `Manrope`,
      captions: `Instrument Sans`,
      colorPalette: `Lavender Cream`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Fluid Ribbon Gradients`,
    },
  },
  {
    name: `Anchored Ribbon Grid - Tangerine Orbit`,
    style: `Anchored Ribbon Grid`,
    thumbnailWeb: `images/styles/web/anchored-ribbon-grid-tangerine-orbit-web.webp`,
    thumbnailWebApp: `images/styles/web-app/anchored-ribbon-grid-tangerine-orbit-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/anchored-ribbon-grid-tangerine-orbit-mobile.webp`,
    params: {
      headings: `Unbounded`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Tangerine Orbit`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
      decorativeImagery: `Fluid Ribbon Gradients`,
    },
  },
  {
    name: `Product Data Grid - Amber Night`,
    style: `Product Data Grid`,
    thumbnailWeb: `images/styles/web/product-data-grid-amber-night-web.webp`,
    thumbnailWebApp: `images/styles/web-app/product-data-grid-amber-night-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/product-data-grid-amber-night-mobile.webp`,
    params: {
      headings: `Barlow Condensed`,
      body: `Hanken Grotesk`,
      captions: `Instrument Sans`,
      data: `IBM Plex Mono`,
      colorPalette: `Amber Night`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Product Still Photography`,
    },
  },
  {
    name: `Product Data Grid - Warm Concrete`,
    style: `Product Data Grid`,
    thumbnailWeb: `images/styles/web/product-data-grid-warm-concrete-web.webp`,
    thumbnailWebApp: `images/styles/web-app/product-data-grid-warm-concrete-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/product-data-grid-warm-concrete-mobile.webp`,
    params: {
      headings: `Big Shoulders`,
      body: `Instrument Sans`,
      captions: `Hanken Grotesk`,
      data: `Fragment Mono`,
      colorPalette: `Warm Concrete`,
      roundness: `Basic Roundness`,
      decorativeImagery: `Product Still Photography`,
    },
  },
  {
    name: `Zigzag Bold Split - Violet Bloom`,
    style: `Zigzag Bold Split`,
    thumbnailWeb: `images/styles/web/zigzag-bold-split-violet-bloom-web.webp`,
    thumbnailWebApp: `images/styles/web-app/zigzag-bold-split-violet-bloom-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/zigzag-bold-split-violet-bloom-mobile.webp`,
    params: {
      headings: `Big Shoulders`,
      body: `Instrument Sans`,
      captions: `Fragment Mono`,
      colorPalette: `Violet Bloom`,
      roundness: `Basic Roundness`,
      elevation: `Soft Lift`,
      decorativeImagery: `Candid Lifestyle Photography`,
    },
  },
  {
    name: `Zigzag Bold Split - Forest Sage`,
    style: `Zigzag Bold Split`,
    thumbnailWeb: `images/styles/web/zigzag-bold-split-forest-sage-web.webp`,
    thumbnailWebApp: `images/styles/web-app/zigzag-bold-split-forest-sage-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/zigzag-bold-split-forest-sage-mobile.webp`,
    params: {
      headings: `Oswald`,
      body: `Hanken Grotesk`,
      captions: `Instrument Sans`,
      colorPalette: `Forest Sage`,
      roundness: `Basic Roundness`,
      elevation: `Gentle Lift`,
      decorativeImagery: `Candid Lifestyle Photography`,
    },
  },
  {
    name: `Swiss Type Atlas`,
    style: `Swiss Type Atlas`,
    thumbnailWeb: `images/styles/web/swiss-type-atlas-web.webp`,
    thumbnailWebApp: `images/styles/web-app/swiss-type-atlas-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/swiss-type-atlas-mobile.webp`,
    params: {
      headings: `Schibsted Grotesk`,
      body: `Public Sans`,
      data: `Martian Mono`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Annotated Lookbook`,
    style: `Annotated Lookbook`,
    thumbnailWeb: `images/styles/web/annotated-lookbook-web.webp`,
    thumbnailWebApp: `images/styles/web-app/annotated-lookbook-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/annotated-lookbook-mobile.webp`,
    params: {
      headings: `Big Shoulders`,
      body: `Instrument Sans`,
      captions: `Caveat`,
      colorPalette: `Warm Parchment`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Ceramic Console`,
    style: `Ceramic Console`,
    thumbnailWeb: `images/styles/web/ceramic-console-web.webp`,
    thumbnailWebApp: `images/styles/web-app/ceramic-console-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/ceramic-console-mobile.webp`,
    params: {
      headings: `Familjen Grotesk`,
      body: `Familjen Grotesk`,
      data: `Martian Mono`,
      colorPalette: `Warm Concrete`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Optical Glass`,
    style: `Optical Glass`,
    thumbnailWeb: `images/styles/web/optical-glass-web.webp`,
    thumbnailWebApp: `images/styles/web-app/optical-glass-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/optical-glass-mobile.webp`,
    params: {
      headings: `Red Hat Display`,
      body: `Instrument Sans`,
      colorPalette: `Prismatic White`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Playful`,
    style: `Playful`,
    thumbnailWeb: `images/styles/web/y2k-playground-web.webp`,
    thumbnailWebApp: `images/styles/web-app/y2k-playground-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/y2k-playground-mobile.webp`,
    params: {
      headings: `Unbounded`,
      body: `Outfit`,
      captions: `Silkscreen`,
      colorPalette: `Lavender Cream`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Post Internet Archive`,
    style: `Post Internet Archive`,
    thumbnailWeb: `images/styles/web/post-internet-archive-web.webp`,
    thumbnailWebApp: `images/styles/web-app/post-internet-archive-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/post-internet-archive-mobile.webp`,
    params: {
      headings: `Anton`,
      body: `Public Sans`,
      captions: `VT323`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Calligraphic Atelier`,
    style: `Calligraphic Atelier`,
    thumbnailWeb: `images/styles/web/calligraphic-atelier-web.webp`,
    thumbnailWebApp: `images/styles/web-app/calligraphic-atelier-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/calligraphic-atelier-mobile.webp`,
    params: {
      headings: `Italiana`,
      body: `Archivo`,
      captions: `Ballet`,
      colorPalette: `Parchment Gold`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Prismatic Cinema`,
    style: `Prismatic Cinema`,
    thumbnailWeb: `images/styles/web/prismatic-cinema-web.webp`,
    thumbnailWebApp: `images/styles/web-app/prismatic-cinema-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/prismatic-cinema-mobile.webp`,
    params: {
      headings: `Cormorant Garamond`,
      body: `Instrument Sans`,
      colorPalette: `Forest Sage`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Brutalist Console 3`,
    style: `Brutalist Console 3`,
    thumbnailWeb: `images/styles/web/brutalist-console-3-web.webp`,
    thumbnailWebApp: `images/styles/web-app/brutalist-console-3-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/brutalist-console-3-mobile.webp`,
    params: {
      headings: `Big Shoulders`,
      body: `Chivo`,
      captions: `Sometype Mono`,
      data: `Big Shoulders`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Brutalist Editorial 1`,
    style: `Brutalist Editorial 1`,
    thumbnailWeb: `images/styles/web/brutalist-editorial-1-web.webp`,
    thumbnailWebApp: `images/styles/web-app/brutalist-editorial-1-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/brutalist-editorial-1-mobile.webp`,
    params: {
      headings: `Archivo Black`,
      body: `Chivo`,
      captions: `Space Mono`,
      data: `Archivo Black`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Brutalist Lattice 5`,
    style: `Brutalist Lattice 5`,
    thumbnailWeb: `images/styles/web/brutalist-lattice-5-web.webp`,
    thumbnailWebApp: `images/styles/web-app/brutalist-lattice-5-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/brutalist-lattice-5-mobile.webp`,
    params: {
      headings: `Bungee`,
      body: `Archivo`,
      captions: `Martian Mono`,
      data: `Bungee`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Brutalist Poster 4`,
    style: `Brutalist Poster 4`,
    thumbnailWeb: `images/styles/web/brutalist-poster-4-web.webp`,
    thumbnailWebApp: `images/styles/web-app/brutalist-poster-4-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/brutalist-poster-4-mobile.webp`,
    params: {
      headings: `Rubik Mono One`,
      body: `IBM Plex Sans`,
      captions: `Azeret Mono`,
      data: `Rubik Mono One`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Brutalist Spine 2`,
    style: `Brutalist Spine 2`,
    thumbnailWeb: `images/styles/web/brutalist-spine-2-web.webp`,
    thumbnailWebApp: `images/styles/web-app/brutalist-spine-2-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/brutalist-spine-2-mobile.webp`,
    params: {
      headings: `Zilla Slab`,
      body: `Karla`,
      captions: `Inconsolata`,
      data: `Zilla Slab`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Elegant Bento 2`,
    style: `Elegant Bento 2`,
    thumbnailWeb: `images/styles/web/elegant-bento-2-web.webp`,
    thumbnailWebApp: `images/styles/web-app/elegant-bento-2-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/elegant-bento-2-mobile.webp`,
    params: {
      headings: `Caprasimo`,
      body: `Urbanist`,
      captions: `Urbanist`,
      data: `Urbanist`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Elegant Couture 4`,
    style: `Elegant Couture 4`,
    thumbnailWeb: `images/styles/web/elegant-couture-4-web.webp`,
    thumbnailWebApp: `images/styles/web-app/elegant-couture-4-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/elegant-couture-4-mobile.webp`,
    params: {
      headings: `Bodoni Moda SC`,
      body: `Archivo`,
      captions: `Archivo`,
      data: `Bodoni Moda SC`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Elegant Editorial 1`,
    style: `Elegant Editorial 1`,
    thumbnailWeb: `images/styles/web/elegant-editorial-1-web.webp`,
    thumbnailWebApp: `images/styles/web-app/elegant-editorial-1-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/elegant-editorial-1-mobile.webp`,
    params: {
      headings: `Petrona`,
      body: `Alata`,
      captions: `Alata`,
      data: `Petrona`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Elegant Serene 3`,
    style: `Elegant Serene 3`,
    thumbnailWeb: `images/styles/web/elegant-serene-3-web.webp`,
    thumbnailWebApp: `images/styles/web-app/elegant-serene-3-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/elegant-serene-3-mobile.webp`,
    params: {
      headings: `Berkshire Swash`,
      body: `Tenor Sans`,
      captions: `Tenor Sans`,
      data: `Tenor Sans`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Gradient Aurora 1`,
    style: `Gradient Aurora 1`,
    thumbnailWeb: `images/styles/web/gradient-aurora-1-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-aurora-1-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-aurora-1-mobile.webp`,
    params: {
      headings: `Darker Grotesque`,
      body: `Darker Grotesque`,
      captions: `Darker Grotesque`,
      data: `Darker Grotesque`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Gradient Bubble 2`,
    style: `Gradient Bubble 2`,
    thumbnailWeb: `images/styles/web/gradient-bubble-2-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-bubble-2-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-bubble-2-mobile.webp`,
    params: {
      headings: `Outfit`,
      body: `Manrope`,
      captions: `Manrope`,
      data: `Outfit`,
      colorPalette: `Prismatic White`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Gradient Editorial 5`,
    style: `Gradient Editorial 5`,
    thumbnailWeb: `images/styles/web/gradient-editorial-5-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-editorial-5-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-editorial-5-mobile.webp`,
    params: {
      headings: `Bricolage Grotesque`,
      body: `Wix Madefor Text`,
      captions: `Wix Madefor Text`,
      data: `Bricolage Grotesque`,
      expression: `Bodoni Moda`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Gradient Halftone 3`,
    style: `Gradient Halftone 3`,
    thumbnailWeb: `images/styles/web/gradient-halftone-3-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-halftone-3-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-halftone-3-mobile.webp`,
    params: {
      headings: `Mona Sans`,
      body: `Mona Sans`,
      captions: `Mona Sans`,
      data: `Mona Sans`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Gradient Haze 4`,
    style: `Gradient Haze 4`,
    thumbnailWeb: `images/styles/web/gradient-haze-4-web.webp`,
    thumbnailWebApp: `images/styles/web-app/gradient-haze-4-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/gradient-haze-4-mobile.webp`,
    params: {
      headings: `Red Hat Display`,
      body: `Red Hat Display`,
      captions: `Red Hat Display`,
      data: `Red Hat Display`,
      colorPalette: `Prismatic White`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Minimalistic Atrium 5`,
    style: `Minimalistic Atrium 5`,
    thumbnailWeb: `images/styles/web/minimalistic-atrium-5-web.webp`,
    thumbnailWebApp: `images/styles/web-app/minimalistic-atrium-5-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/minimalistic-atrium-5-mobile.webp`,
    params: {
      headings: `Saira`,
      body: `Golos Text`,
      captions: `Golos Text`,
      data: `Saira`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Minimalistic Hairline 3`,
    style: `Minimalistic Hairline 3`,
    thumbnailWeb: `images/styles/web/minimalistic-hairline-3-web.webp`,
    thumbnailWebApp: `images/styles/web-app/minimalistic-hairline-3-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/minimalistic-hairline-3-mobile.webp`,
    params: {
      headings: `Geologica`,
      body: `Geologica`,
      captions: `Geologica`,
      data: `Geologica`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Minimalistic Monolith 6`,
    style: `Minimalistic Monolith 6`,
    thumbnailWeb: `images/styles/web/minimalistic-monolith-6-web.webp`,
    thumbnailWebApp: `images/styles/web-app/minimalistic-monolith-6-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/minimalistic-monolith-6-mobile.webp`,
    params: {
      headings: `Chivo`,
      body: `Chivo`,
      captions: `Martian Mono`,
      data: `Chivo`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Minimalistic Mosaic 4`,
    style: `Minimalistic Mosaic 4`,
    thumbnailWeb: `images/styles/web/minimalistic-mosaic-4-web.webp`,
    thumbnailWebApp: `images/styles/web-app/minimalistic-mosaic-4-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/minimalistic-mosaic-4-mobile.webp`,
    params: {
      headings: `Hubot Sans`,
      body: `Instrument Sans`,
      captions: `Instrument Sans`,
      data: `Hubot Sans`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Minimalistic Panel 2`,
    style: `Minimalistic Panel 2`,
    thumbnailWeb: `images/styles/web/minimalistic-panel-2-web.webp`,
    thumbnailWebApp: `images/styles/web-app/minimalistic-panel-2-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/minimalistic-panel-2-mobile.webp`,
    params: {
      headings: `Familjen Grotesk`,
      body: `Familjen Grotesk`,
      captions: `Azeret Mono`,
      data: `Familjen Grotesk`,
      colorPalette: `Prismatic White`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Minimalistic Swiss 7`,
    style: `Minimalistic Swiss 7`,
    thumbnailWeb: `images/styles/web/minimalistic-swiss-7-web.webp`,
    thumbnailWebApp: `images/styles/web-app/minimalistic-swiss-7-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/minimalistic-swiss-7-mobile.webp`,
    params: {
      headings: `Schibsted Grotesk`,
      body: `Public Sans`,
      captions: `Public Sans`,
      data: `Schibsted Grotesk`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Technical Blueprint 2`,
    style: `Technical Blueprint 2`,
    thumbnailWeb: `images/styles/web/technical-blueprint-2-web.webp`,
    thumbnailWebApp: `images/styles/web-app/technical-blueprint-2-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/technical-blueprint-2-mobile.webp`,
    params: {
      headings: `Rajdhani`,
      body: `Rajdhani`,
      captions: `Share Tech Mono`,
      data: `Rajdhani`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Technical Console 1`,
    style: `Technical Console 1`,
    thumbnailWeb: `images/styles/web/technical-console-1-web.webp`,
    thumbnailWebApp: `images/styles/web-app/technical-console-1-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/technical-console-1-mobile.webp`,
    params: {
      headings: `Titillium Web`,
      body: `Titillium Web`,
      captions: `IBM Plex Mono`,
      data: `Titillium Web`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Technical Dispatch 3`,
    style: `Technical Dispatch 3`,
    thumbnailWeb: `images/styles/web/technical-dispatch-3-web.webp`,
    thumbnailWebApp: `images/styles/web-app/technical-dispatch-3-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/technical-dispatch-3-mobile.webp`,
    params: {
      headings: `Martian Mono`,
      body: `Martian Mono`,
      captions: `Martian Mono`,
      data: `Martian Mono`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Technical Phosphor 4`,
    style: `Technical Phosphor 4`,
    thumbnailWeb: `images/styles/web/technical-phosphor-4-web.webp`,
    thumbnailWebApp: `images/styles/web-app/technical-phosphor-4-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/technical-phosphor-4-mobile.webp`,
    params: {
      headings: `Orbitron`,
      body: `Fragment Mono`,
      captions: `Fragment Mono`,
      data: `Orbitron`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Technical Terminal 5`,
    style: `Technical Terminal 5`,
    thumbnailWeb: `images/styles/web/technical-terminal-5-web.webp`,
    thumbnailWebApp: `images/styles/web-app/technical-terminal-5-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/technical-terminal-5-mobile.webp`,
    params: {
      headings: `Goldman`,
      body: `IBM Plex Sans`,
      captions: `Azeret Mono`,
      data: `Goldman`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Visual Cinematic 1`,
    style: `Visual Cinematic 1`,
    thumbnailWeb: `images/styles/web/visual-cinematic-1-web.webp`,
    thumbnailWebApp: `images/styles/web-app/visual-cinematic-1-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/visual-cinematic-1-mobile.webp`,
    params: {
      headings: `Sofia Sans`,
      body: `Sofia Sans`,
      captions: `Sofia Sans`,
      data: `Sofia Sans`,
      colorPalette: `Carbon Frost`,
      roundness: `Basic Roundness`,
    },
  },
  {
    name: `Visual Editorial 2`,
    style: `Visual Editorial 2`,
    thumbnailWeb: `images/styles/web/visual-editorial-2-web.webp`,
    thumbnailWebApp: `images/styles/web-app/visual-editorial-2-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/visual-editorial-2-mobile.webp`,
    params: {
      headings: `Cormorant Infant`,
      body: `Karla`,
      captions: `Karla`,
      data: `Karla`,
      colorPalette: `Minimal Ink`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
  {
    name: `Visual Soft 3`,
    style: `Visual Soft 3`,
    thumbnailWeb: `images/styles/web/visual-soft-3-web.webp`,
    thumbnailWebApp: `images/styles/web-app/visual-soft-3-web-app.webp`,
    thumbnailMobile: `images/styles/mobile/visual-soft-3-mobile.webp`,
    params: {
      headings: `Winky Sans`,
      body: `Winky Sans`,
      captions: `Winky Sans`,
      data: `Winky Sans`,
      colorPalette: `Prismatic White`,
      roundness: `Basic Roundness`,
      elevation: `Soft Cloud`,
    },
  },
];
var eH = defineMessages({
  featured: {
    id: `goodies.section.featured`,
    defaultMessage: `Featured`,
  },
  styles: {
    id: `goodies.section.styles`,
    defaultMessage: `Styles`,
  },
  designSystems: {
    id: `goodies.section.designSystems`,
    defaultMessage: `Design Systems`,
  },
  scripts: {
    id: `goodies.section.scripts`,
    defaultMessage: `Scripts`,
  },
  shaders: {
    id: `goodies.section.shaders`,
    defaultMessage: `Shaders`,
  },
});
var r9n = [
  {
    id: `featured`,
    label: eH.featured,
  },
  {
    id: `styles`,
    label: eH.styles,
  },
  {
    id: `design-systems`,
    label: eH.designSystems,
  },
  {
    id: `scripts`,
    label: eH.scripts,
  },
  {
    id: `shaders`,
    label: eH.shaders,
  },
];
var tH = (function (arg1) {
  arg1[(arg1.Fill = 0)] = `Fill`;
  arg1[(arg1.Effect = 1)] = `Effect`;
  return arg1;
})({});
var i9n = [
  {
    kind: `design-system`,
    id: `new`,
    name: `New .pen file`,
    thumbnail: `images/design-kit-new.png`,
  },
  {
    kind: `design-system`,
    id: `shadcn`,
    name: `Shadcn UI`,
    thumbnail: `images/design-kit-shadcn.png`,
  },
  {
    kind: `design-system`,
    id: `lunaris`,
    name: `Lunaris`,
    thumbnail: `images/design-kit-lunaris.png`,
  },
  {
    kind: `design-system`,
    id: `halo`,
    name: `Halo`,
    thumbnail: `images/design-kit-halo.png`,
  },
  {
    kind: `design-system`,
    id: `nitro`,
    name: `Nitro`,
    thumbnail: `images/design-kit-nitro.png`,
  },
  {
    kind: `design-system`,
    id: `demo`,
    name: `Demo File`,
    thumbnail: `images/design-kit-demo.png`,
  },
  {
    kind: `design-system`,
    id: `heroui`,
    name: `Hero UI`,
    thumbnail: `images/design-kit-heroui.png`,
  },
];
i9n.sort((left, right) => left.name.localeCompare(right.name, `en`));
var nH = [
  {
    kind: `script`,
    id: `clock`,
    name: `Clock`,
    scriptFile: `goodies/scripts/clock.js`,
    thumbnail: `goodies/images/scripts/clock.png`,
    width: 300,
    height: 300,
    inputs: {
      Seconds: 36.4,
      Minutes: 29.4,
    },
  },
  {
    kind: `script`,
    id: `radar`,
    name: `Radar`,
    scriptFile: `goodies/scripts/radar.js`,
    thumbnail: `goodies/images/scripts/radar.png`,
    width: 300,
    height: 300,
  },
  {
    kind: `script`,
    id: `gauge`,
    name: `Gauge`,
    scriptFile: `goodies/scripts/gauge.js`,
    thumbnail: `goodies/images/scripts/gauge.png`,
    width: 300,
    height: 300,
  },
  {
    kind: `script`,
    id: `chart`,
    name: `Chart`,
    scriptFile: `goodies/scripts/chart.js`,
    thumbnail: `goodies/images/scripts/chart.png`,
    width: 660,
    height: 336,
    clip: true,
  },
  {
    kind: `script`,
    id: `digital-spectrum`,
    name: `Digital Spectrum`,
    scriptFile: `goodies/scripts/digital-spectrum.js`,
    thumbnail: `goodies/images/scripts/digital-spectrum.png`,
    width: 589,
    height: 336,
    clip: true,
  },
  {
    kind: `script`,
    id: `circle-text`,
    name: `Circle Text`,
    scriptFile: `goodies/scripts/circle-text.js`,
    thumbnail: `goodies/images/scripts/circle-text.png`,
    width: 407,
    height: 420,
    clip: true,
    inputs: {
      showCircle: false,
      filled: false,
    },
  },
  {
    kind: `script`,
    id: `lines`,
    name: `Lines`,
    scriptFile: `goodies/scripts/lines.js`,
    thumbnail: `goodies/images/scripts/lines.png`,
    width: 407,
    height: 420,
    clip: true,
    inputs: {
      lines: 33,
    },
  },
  {
    kind: `script`,
    id: `circular-visualizer`,
    name: `Circular Visualizer`,
    scriptFile: `goodies/scripts/circular-visualizer.js`,
    thumbnail: `goodies/images/scripts/circular-visualizer.png`,
    width: 407,
    height: 420,
    clip: true,
    inputs: {
      colorStart: `#aa00ff`,
      colorEnd: `#a2ff00`,
    },
  },
  {
    kind: `script`,
    id: `digital-time`,
    name: `Digital Time`,
    scriptFile: `goodies/scripts/digital-time.js`,
    thumbnail: `goodies/images/scripts/digital-time.png`,
    width: 379,
    height: 300,
    clip: true,
  },
  {
    kind: `script`,
    id: `candlestick`,
    name: `Candlestick`,
    scriptFile: `goodies/scripts/candlestick.js`,
    thumbnail: `goodies/images/scripts/candlestick.png`,
    width: 540,
    height: 361,
    clip: true,
    inputs: {
      wickWidth: 2,
      bearColor: `#ef4444`,
      bullColor: `#22c55e`,
      candles: 50,
    },
  },
  {
    kind: `script`,
    id: `flow-field`,
    name: `Flow Field`,
    scriptFile: `goodies/scripts/flow-field.js`,
    thumbnail: `goodies/images/scripts/flow-field.png`,
    width: 650,
    height: 610,
    clip: true,
    inputs: {
      fadeTrails: true,
      particles: 1e3,
      steps: 20,
      noiseStrength: 5,
      lineWidth: 4,
      noiseScale: 0,
      stepSize: 3,
      timeScale: 0.2,
      color1: `#3939ff`,
      color2: `#6969ff`,
      color3: `#7777f8`,
      color4: `#b4b4fd`,
      bgColor: `#000000`,
    },
  },
];
nH.sort((left, right) => left.name.localeCompare(right.name, `en`));
var a9n = [...n9n]
  .sort((left, right) => left.name.localeCompare(right.name, `en`))
  .map((item) => ({
    kind: `style`,
    id: item.name,
    style: item,
  }));
function rH(arg1, arg2) {
  return /^https?:\/\//.test(arg1) ? arg1 : `${arg2}${arg1}`;
}

function o9n(arg1) {
  return (
    arg1.startsWith(`goodies/shader-library/assets/`) ||
    arg1.startsWith(
      `https://hctfc8iexhqk0x3o.public.blob.vercel-storage.com/goodies/shader-library/assets/`,
    )
  );
}

export { GitRefPicker, a9n, eH, i9n, nH, o9n, r9n, rH, tH };
