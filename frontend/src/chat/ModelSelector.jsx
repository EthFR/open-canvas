import {
  ChevronDownIcon,
  ChevronRightIcon,
  FormattedMessage,
  HintContent,
  HintRoot,
  HintTrigger,
  Hrn,
  ImageIcon,
  It,
  LoaderCircleIcon,
  Lt,
  PI,
  PenToolIcon,
  PlusIcon,
  ProviderGlyph1,
  ProviderGlyph2,
  ProviderGlyph4,
  ProviderLogo,
  Qa,
  React,
  SearchIcon,
  Tooltip,
  Vrn,
  Z9n,
  Za,
  aSn,
  cM,
  cSn,
  classNames,
  dF,
  dSn,
  eSn,
  eo,
  fSn,
  h7,
  hH,
  iSn,
  ik,
  jsxRuntime,
  ka,
  lSn,
  lo,
  mH,
  nSn,
  oSn,
  pSn,
  platform,
  pn,
  rSn,
  sSn,
  tSn,
  uSn,
  useIntl,
  useOptionalSceneManager,
} from "../runtime.js";

function ModelFlyout({ trigger, className, ...rest }) {
  return (
    <HintRoot open={rest.isOpen} onOpenChange={rest.onOpenChange} modal={false}>
      <HintTrigger openOnHover delay={nSn} render={trigger} />
      <HintContent
        side="right"
        align="start"
        sideOffset={2}
        collisionPadding={8}
        initialFocus={false}
        finalFocus={false}
        className={classNames(`p-1.5 text-[13px]/4 text-foreground`, className)}
      >
        <div className={cSn}>{rest.title}</div>
        <div role="listbox" aria-label={rest.title}>
          {rest.options.map((item, index) => (
            <div
              id={`${rest.idPrefix}-${index}`}
              role="option"
              tabIndex={-1}
              aria-selected={index === rest.highlightedIndex}
              className={classNames(
                `flex cursor-default select-none items-center rounded-sm px-2 py-1.5 outline-none`,
                index === rest.highlightedIndex && lSn,
                item.isActive && uSn,
                index === rest.highlightedIndex && rest.hasFocusRing && dSn,
                item.needsUpgrade && `text-foreground/40`,
              )}
              onPointerMove={(event) => rest.onHighlight(index, event)}
              onClick={item.onSelect}
              key={item.key}
            >
              <span className="flex-1">
                {item.label}
                {item.hint != null && <span className="ml-1.5 text-foreground/40">{item.hint}</span>}
              </span>
              {item.needsUpgrade && (
                <span className="ml-2 shrink-0 rounded-sm bg-amber-500/15 px-1.5 py-0.5 text-[13px]/4 font-medium text-amber-700 dark:text-amber-300">
                  <FormattedMessage {...mH.upgrade} />
                </span>
              )}
            </div>
          ))}
        </div>
      </HintContent>
    </HintRoot>
  );
}

function ModelOption({
  id: id2,
  model,
  isActive,
  isHighlighted,
  hasFocusRing,
  effortLabel,
  flyout,
  onHighlight,
  onSelect,
}) {
  let intl = useIntl(),
    value = model.upgradeRequired === true,
    value2 = model.disabled === true && !value,
    value3;
  value3 = value ? (
    <Tooltip
      content={intl.formatMessage({
        id: `agent.modelSelector.upgradeTooltip`,
        defaultMessage: `Upgrade your plan to use OpenCanvas models`,
      })}
    >
      <button
        type="button"
        tabIndex={-1}
        onClick={onSelect}
        className="mr-1 shrink-0 rounded-sm bg-amber-500/15 px-1.5 py-0.5 text-[13px]/4 font-medium text-amber-700 outline-none dark:text-amber-300"
      >
        <FormattedMessage {...mH.upgrade} />
      </button>
    </Tooltip>
  ) : value2 || effortLabel === void 0 ? (
    <span className="flex items-center justify-center px-1.5 py-1 opacity-0" aria-hidden="true">
      <ChevronRightIcon className="w-3 h-3" />
    </span>
  ) : (
    <ModelFlyout
      {...flyout}
      className="min-w-[120px]"
      trigger={
        <button
          type="button"
          tabIndex={-1}
          aria-label={intl.formatMessage(
            {
              id: `agent.modelSelector.reasoningEffortLevel`,
              defaultMessage: `Reasoning effort: {level}`,
            },
            {
              level: effortLabel,
            },
          )}
          className="mr-1 flex h-5 shrink-0 items-center gap-0.5 rounded-xl pr-1 pl-2 text-xxs outline-none transition-colors hover:bg-zinc-200/60 data-[popup-open]:bg-zinc-200/60 dark:hover:bg-zinc-700/50 dark:data-[popup-open]:bg-zinc-700/50"
        >
          <span className="text-foreground/40">{effortLabel}</span>
          <ChevronRightIcon className="size-2.5 opacity-60" />
        </button>
      }
    />
  );
  return (
    <div
      id={id2}
      role="option"
      tabIndex={-1}
      aria-selected={isHighlighted}
      aria-disabled={value2 || void 0}
      className={classNames(
        `group/model flex items-center rounded-sm cursor-default select-none text-[13px]/4 outline-none`,
        isHighlighted && !value2 && lSn,
        isActive && uSn,
        isHighlighted && hasFocusRing && dSn,
        value2 && `text-foreground/35`,
        value && `text-foreground/40`,
      )}
      onPointerMove={onHighlight}
    >
      <button
        type="button"
        tabIndex={-1}
        disabled={value2}
        className="min-w-0 flex-1 cursor-default truncate px-2 py-1.5 text-left outline-none"
        onClick={onSelect}
      >
        {model.displayName}
      </button>
      {value3}
    </div>
  );
}

function ModelSectionHeader({
  id: id2,
  icon,
  label,
  providerLabel,
  isHighlighted,
  hasFocusRing,
  className,
  flyout,
  onHighlight,
}) {
  return (
    <ModelFlyout
      {...flyout}
      className="min-w-[160px]"
      trigger={
        <button
          type="button"
          id={id2}
          tabIndex={-1}
          onPointerMove={onHighlight}
          className={classNames(
            `flex w-full shrink-0 cursor-default select-none items-center gap-1.5 border-t border-border dark:border-foreground/10 px-3.5 py-2.5 text-[13px]/4 text-foreground/70 outline-none transition-colors data-[popup-open]:bg-zinc-100 dark:data-[popup-open]:bg-zinc-700/30`,
            isHighlighted && `bg-zinc-100 text-foreground dark:bg-zinc-700/30`,
            isHighlighted && hasFocusRing && dSn,
            className,
          )}
        >
          {jsxRuntime.jsx(icon, {
            className: `w-3 h-3 shrink-0 text-foreground/40`,
          })}
          <span className="shrink-0 text-left">{label}</span>
          <span className="min-w-0 flex-1 truncate text-right text-foreground">{providerLabel}</span>
          <ChevronRightIcon className="w-3 h-3 shrink-0 opacity-60" />
        </button>
      }
    />
  );
}

var _Sn = [hH, `claude`, `pi-anthropic`, `codex`, `pi-openai`, `cursor`];
function vSn(arg1) {
  let result = _Sn.indexOf(arg1);
  return result === -1 ? _Sn.length : result;
}

function ySn(arg1, arg2, arg3, arg4) {
  let items = [];
  arg1.length > 0 &&
    items.push({
      key: `claude`,
      label: `Anthropic`,
      agentType: `claude`,
      icon: ProviderGlyph1,
      models: arg1,
    });
  arg2.length > 0 &&
    items.push({
      key: `codex`,
      label: `OpenAI`,
      agentType: `codex`,
      icon: ProviderGlyph2,
      models: arg2,
    });
  arg3 &&
    arg3.length > 0 &&
    items.push({
      key: `cursor`,
      label: `Cursor`,
      agentType: `cursor`,
      icon: ProviderGlyph4,
      models: arg3,
    });
  for (let [value, value2] of arg4)
    if (value2.length > 0) {
      if (value === `pen.dev`) {
        items.push({
          key: hH,
          label: oSn,
          agentType: `pi`,
          models: value2,
        });
        continue;
      }
      let result = Z9n(value);
      items.push({
        key: `pi-${value}`,
        label: result?.title ?? value,
        agentType: `pi`,
        icon: result?.icon,
        models: value2,
      });
    }
  items.sort((left, right) => {
    let result = vSn(left.key),
      result2 = vSn(right.key);
    return result === result2
      ? left.label.localeCompare(right.label, void 0, {
          sensitivity: `base`,
        })
      : result - result2;
  });
  return items;
}

function bSn(arg1) {
  let { agentType, provider } = pn(arg1);
  switch (agentType) {
    case `claude`:
      return {
        key: agentType,
        icon: ProviderGlyph1,
      };
    case `codex`:
      return {
        key: agentType,
        icon: ProviderGlyph2,
      };
    case `cursor`:
      return {
        key: agentType,
        icon: ProviderGlyph4,
      };
    case `pi`:
      return {
        key: `pi-${provider}`,
        icon: provider ? Z9n(provider)?.icon : void 0,
      };
  }
}

function ModelProviderIcon({ section, iconClassName, penClassName }) {
  if (section.key === hH) return <ProviderLogo className={penClassName} />;
  let icon = section.icon;
  return icon
    ? jsxRuntime.jsx(icon, {
        className: classNames(`shrink-0`, iconClassName),
      })
    : void 0;
}

function ModelSelectorMenu({
  effectiveModelID,
  onSelect,
  claudeModels,
  codexModels,
  cursorModels,
  piModelsByProvider,
  effortByModel,
  onSetEffort,
  onOpenAgentSettings,
  onUpgrade,
  premiumImageModelsEnabled = true,
  onClose,
  autoFocusSearch = true,
}) {
  let intl = useIntl(),
    [state, setState] = React.useState(``),
    [state2, setState2] = React.useState(),
    [value, value2] = cM(`imageGeneratorProvider`),
    [value3, value4] = cM(`svgGeneratorProvider`),
    value5 = value3 ?? Qa(premiumImageModelsEnabled),
    id2 = React.useId(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    ref3 = React.useRef({
      x: 0,
      y: 0,
    }),
    [disabled, setDisabled] = React.useState(false),
    [state3, setState3] = React.useState(false),
    [hasFocusRing, setHasFocusRing] = React.useState(
      () =>
        document.activeElement instanceof HTMLButtonElement &&
        document.activeElement.matches(`:focus-visible`),
    ),
    ref4 = React.useRef({
      x: 0,
      y: 0,
    }),
    ref5 = React.useRef(false),
    value6 = onUpgrade
      ? (arg1) => {
          onClose?.();
          onUpgrade(arg1);
        }
      : void 0,
    ref6 = React.useRef(null);
  React.useEffect(() => {
    if (!autoFocusSearch) return;
    let result3 = requestAnimationFrame(() => ref6.current?.focus());
    return () => cancelAnimationFrame(result3);
  }, [autoFocusSearch]);
  let { allSections, sections } = React.useMemo(() => {
      let result3 = ySn(claudeModels, codexModels, cursorModels, piModelsByProvider),
        result4 = state.trim().toLowerCase().split(/\s+/).filter(Boolean);
      if (result4.length === 0)
        return {
          allSections: result3,
          sections: result3,
        };
      let handleAction14 = (arg1) => {
        let result5 = arg1.toLowerCase();
        return result4.every((item) => result5.includes(item));
      };
      return {
        allSections: result3,
        sections: result3
          .map((item) =>
            handleAction14(item.label) || handleAction14(item.key)
              ? item
              : {
                  ...item,
                  models: item.models.filter((item2) => handleAction14(item2.displayName)),
                },
          )
          .filter((item) => item.models.length > 0),
      };
    }, [claudeModels, codexModels, cursorModels, piModelsByProvider, state]),
    value7 = state.trim() !== ``,
    value8 =
      allSections.find((item) => item.key === state2) ??
      allSections.find((item) => item.models.some((item2) => item2.id === effectiveModelID)) ??
      allSections.at(0),
    value9 = value7 ? void 0 : value8,
    value10 = value8 !== void 0;
  React.useLayoutEffect(() => {
    if (!value10) return;
    let value18 = ref2.current,
      value19 = value18?.querySelector(`button[aria-pressed="true"]`);
    value18 != null &&
      value19 != null &&
      (value18.scrollTop = value19.offsetTop - (value18.clientHeight - value19.offsetHeight) / 2);
  }, [value10]);
  let value11 = value8 ? allSections.indexOf(value8) : -1,
    memo = React.useMemo(
      () =>
        (value9 ? [value9] : sections).flatMap((item) =>
          item.models.map((item2, index) => ({
            key: `${item.key}-${item2.id}`,
            section: item,
            model: item2,
            isFirstInSection: index === 0,
          })),
        ),
      [value9, sections],
    ),
    result = PI({
      count: memo.length,
      getScrollElement: () => ref.current,
      estimateSize: (arg1) => (memo[arg1].isFirstInSection ? (arg1 === 0 ? 56 : 69) : rSn),
      getItemKey: (arg1) => memo[arg1].key,
      overscan: 8,
      paddingStart: 6,
    }),
    value12 = memo.length,
    value13 = value12 + 1,
    memo2 = React.useMemo(() => [...memo.map((item) => item.key), iSn, aSn], [memo]),
    [state4, setState4] = React.useState(),
    [state5, setState5] = React.useState(),
    [state6, setState6] = React.useState(),
    value14 = state4 == null ? -1 : memo2.indexOf(state4);
  if (value14 === -1) {
    let result3 = memo.findIndex((item) => item.model.id === effectiveModelID);
    value14 = state === `` ? Math.max(0, result3) : 0;
  }
  let value15 = state5 == null ? -1 : memo2.indexOf(state5),
    value16 = value15 === -1 ? void 0 : value15,
    value17 = hasFocusRing && !state3 && (value16 == null || state6 == null);
  React.useEffect(() => {
    ref5.current &&
      ((ref5.current = false),
      value14 < memo.length &&
        result.scrollToIndex(value14, {
          align: `auto`,
        }));
  }, [value14, memo.length, result]);
  let handleClick = () => {
      onClose?.();
      onOpenAgentSettings?.();
    },
    handleAction = (arg1) => {
      arg1.upgradeRequired === true
        ? value6?.()
        : arg1.disabled !== true && (onSelect(arg1.id), onClose?.());
    },
    handleAction2 = (arg1) => {
      !premiumImageModelsEnabled && ka(arg1) ? value6?.(lo) : (value2(arg1), setState5(void 0));
    },
    handleAction3 = (arg1) => {
      !premiumImageModelsEnabled && eo(arg1) ? value6?.(lo) : (value4(arg1), setState5(void 0));
    },
    handleAction4 = (arg1) => {
      if (arg1 === value12)
        return tSn.map((item) => {
          let value18 = Vrn[item];
          return {
            key: item,
            label: dF[item],
            hint: value18 == null ? void 0 : intl.formatMessage(value18),
            isActive: value === item,
            needsUpgrade: !premiumImageModelsEnabled && ka(item),
            onSelect: () => handleAction2(item),
          };
        });
      if (arg1 === value13)
        return Za.map((item) => ({
          key: item,
          label: Hrn[item],
          isActive: value5 === item,
          needsUpgrade: !premiumImageModelsEnabled && eo(item),
          onSelect: () => handleAction3(item),
        }));
      let model = memo[arg1]?.model;
      if (model == null || model.upgradeRequired === true || model.disabled === true || !It(model))
        return [];
      let result3 = Lt(model, effortByModel[model.id]);
      return (model.effortLevels ?? []).map((item) => ({
        key: item,
        label: intl.formatMessage(eSn[item]),
        isActive: result3 === item,
        needsUpgrade: false,
        onSelect: () => {
          onSetEffort(model.id, item);
          onSelect(model.id);
        },
      }));
    },
    handleAction5 = (arg1) => {
      let value18 = It(arg1) ? Lt(arg1, effortByModel[arg1.id]) : void 0;
      return value18 && intl.formatMessage(eSn[value18]);
    },
    handleAction6 = (arg1, arg2) => {
      setState5(memo2[arg1]);
      setState6(arg2);
    },
    handleAction7 = (arg1) => {
      let result3 = handleAction4(arg1);
      return (
        result3.length !== 0 &&
        (handleAction6(
          arg1,
          Math.max(
            0,
            result3.findIndex((item) => item.isActive),
          ),
        ),
        true)
      );
    },
    handleAction8 = (arg1, arg2) => {
      let value18 = memo2[arg1],
        value19 = value16 === arg1;
      return {
        idPrefix: `${id2}-${arg1}-flyout`,
        title: arg2,
        options: handleAction4(arg1),
        isOpen: value19,
        highlightedIndex: value19 ? state6 : void 0,
        hasFocusRing,
        onOpenChange: (event) => {
          event
            ? handleAction6(arg1, void 0)
            : setState5((arg12) => (arg12 === value18 ? void 0 : arg12));
        },
        onHighlight: (event, arg22) => {
          handleAction9(arg22) && (setHasFocusRing(false), setState6(event));
        },
      };
    },
    handleAction9 = (arg1) => {
      let value18 = ref4.current;
      return value18.x === arg1.clientX && value18.y === arg1.clientY
        ? false
        : ((value18.x = arg1.clientX), (value18.y = arg1.clientY), true);
    },
    handleAction10 = (arg1, arg2) => {
      handleAction9(arg2) && (setHasFocusRing(false), setState4(memo2[arg1]));
    },
    handleAction11 = (arg1) => {
      let model = memo[arg1]?.model;
      return model?.disabled !== true || model.upgradeRequired === true;
    },
    handlePointerMove = (arg1) => {
      let value18 = ref3.current;
      (value18.x !== arg1.clientX || value18.y !== arg1.clientY) &&
        ((value18.x = arg1.clientX), (value18.y = arg1.clientY), setDisabled(false));
    },
    handleAction12 = (arg1) => {
      setState2(arg1);
      setState(``);
      setState4(void 0);
      setState5(void 0);
      ref.current?.scrollTo({
        top: 0,
      });
    },
    handleAction13 = (arg1) => {
      setState(arg1);
      setState4(void 0);
      setState5(void 0);
    },
    handleKeyDown = (arg1) => {
      if (
        arg1.key === `Escape` ||
        (arg1.stopPropagation(), arg1.nativeEvent.isComposing || arg1.keyCode === h7.Process)
      )
        return;
      arg1.key.startsWith(`Arrow`) && setHasFocusRing(true);
      let value18 = ref6.current;
      if (arg1.target !== value18) {
        if (arg1.key === `Enter` || arg1.key === ` `) {
          arg1.target instanceof HTMLButtonElement && (arg1.preventDefault(), arg1.target.click());
          return;
        }
        if (arg1.key.length === 1 && !arg1.metaKey && !arg1.ctrlKey && !arg1.altKey) {
          arg1.preventDefault();
          value18?.focus();
          handleAction13(state + arg1.key);
          return;
        }
        if (!arg1.key.startsWith(`Arrow`)) return;
        let value21 = ref2.current;
        if (value21?.contains(arg1.target)) {
          if ((arg1.preventDefault(), arg1.key === `ArrowRight`)) value18?.focus();
          else if (arg1.key !== `ArrowLeft`) {
            let result3 = Array.from(value21.querySelectorAll(`button`)),
              value22 = arg1.key === `ArrowDown` ? 1 : -1,
              value23 =
                result3[(result3.indexOf(arg1.target) + value22 + result3.length) % result3.length];
            value23.focus();
            let { sectionKey } = value23.dataset;
            sectionKey && handleAction12(sectionKey);
          }
          return;
        }
        value18?.focus();
      }
      let value19 = value16 == null ? [] : handleAction4(value16),
        value20 = state6 != null && value19.length > 0;
      switch (arg1.key) {
        case `ArrowDown`:
        case `ArrowUp`: {
          arg1.preventDefault();
          let value21 = arg1.key === `ArrowDown` ? 1 : -1;
          if (value20) {
            setState6((state6 + value21 + value19.length) % value19.length);
            return;
          }
          let value22 = value14,
            value23 = memo2.length;
          for (
            let number = 0;
            number < value23 &&
            ((value22 = (value22 + value21 + value23) % value23), !handleAction11(value22));
            number++
          );
          setState5(void 0);
          ref5.current = true;
          setState4(memo2[value22]);
          return;
        }
        case `ArrowRight`:
          if (value18 == null || value18.selectionStart !== value18.value.length) return;
          handleAction7(value14) && arg1.preventDefault();
          return;
        case `ArrowLeft`: {
          if (value20) {
            arg1.preventDefault();
            setState5(void 0);
            return;
          }
          if (state !== ``) return;
          let value21 = ref2.current,
            value22 =
              value21?.querySelector(`button[aria-pressed="true"]`) ?? value21?.querySelector(`button`);
          if (value22 == null) return;
          arg1.preventDefault();
          setState5(void 0);
          value22.focus();
          return;
        }
        case `Enter`: {
          if ((arg1.preventDefault(), value20)) {
            value19[state6]?.onSelect();
            return;
          }
          if (value14 === value12 || value14 === value13) {
            handleAction7(value14);
            return;
          }
          let value21 = memo[value14];
          value21 != null && handleAction(value21.model);
          return;
        }
      }
    },
    handleMouseDown = (arg1) => {
      arg1.target !== ref6.current && arg1.preventDefault();
    },
    result2 = intl.formatMessage({
      id: `agent.modelSelector.addProviders`,
      defaultMessage: `Add more providers`,
    }),
    text = `${id2}-${value14}`;
  value16 != null && state6 != null && (text = `${id2}-${value16}-flyout-${state6}`);
  return (
    <div className="contents" onMouseDown={handleMouseDown} onKeyDown={handleKeyDown}>
      <div className="flex shrink-0 items-center gap-2 border-b border-border dark:border-foreground/10 px-3.5">
        <SearchIcon className="w-3 h-3 shrink-0 text-foreground/40" />
        <input
          ref={ref6}
          role="combobox"
          aria-expanded
          aria-controls={id2}
          aria-autocomplete="list"
          aria-activedescendant={text}
          autoComplete="off"
          spellCheck={false}
          value={state}
          onChange={(event) => handleAction13(event.target.value)}
          placeholder={intl.formatMessage({
            id: `agent.modelSelector.searchPlaceholder`,
            defaultMessage: `Search models…`,
          })}
          className="w-full bg-transparent py-2.5 text-[13px]/4 text-foreground placeholder:text-foreground/40 outline-none"
        />
      </div>
      <div className="flex min-h-0 flex-1">
        {(allSections.length > 0 || onOpenAgentSettings) && (
          <div
            ref={ref2}
            onScroll={() => setDisabled(true)}
            onPointerMove={handlePointerMove}
            onFocus={() => setState3(true)}
            onBlur={() => setState3(false)}
            className="relative flex shrink-0 flex-col gap-1 overflow-y-auto border-r border-border dark:border-foreground/10 p-1.5 [scrollbar-width:none]"
          >
            <div
              aria-hidden="true"
              className={classNames(
                `pointer-events-none absolute top-1.5 left-1.5 size-8 rounded-sm bg-zinc-100 transition-[translate,opacity] duration-200 ease-out motion-reduce:transition-none dark:bg-zinc-700/50`,
                value9 === void 0 && `opacity-0`,
              )}
              style={{
                translate: `0 ${Math.max(0, value11) * fSn}px`,
              }}
            />
            {allSections.map((item) => (
              <Tooltip content={item.label} side="left" disabled={disabled} key={item.key}>
                <button
                  type="button"
                  aria-label={item.label}
                  aria-pressed={item === value9}
                  tabIndex={item === value8 ? 0 : -1}
                  data-section-key={item.key}
                  onClick={() => handleAction12(item.key)}
                  className={classNames(pSn, item === value9 && `text-foreground`)}
                >
                  {item.icon || item.key === hH ? (
                    <ModelProviderIcon section={item} iconClassName="size-5" penClassName="h-4" />
                  ) : (
                    <span className="text-[13px]/4 font-medium uppercase" aria-hidden="true">
                      {item.label.charAt(0)}
                    </span>
                  )}
                </button>
              </Tooltip>
            ))}
            {onOpenAgentSettings && (
              <Tooltip content={result2} side="left" disabled={disabled}>
                <button
                  type="button"
                  aria-label={result2}
                  tabIndex={value8 ? -1 : 0}
                  onClick={handleClick}
                  className={pSn}
                >
                  <PlusIcon className="size-4" />
                </button>
              </Tooltip>
            )}
          </div>
        )}
        <div
          ref={ref}
          id={id2}
          role="listbox"
          aria-label={intl.formatMessage({
            id: `agent.modelSelector.models`,
            defaultMessage: `Models`,
          })}
          className="min-w-0 flex-1 overflow-y-auto px-1.5 pb-1.5 [scrollbar-width:none]"
        >
          {memo.length === 0 && (
            <div className="px-2 pt-3.5 pb-1.5 text-[13px]/4 text-foreground/40 select-none">
              <FormattedMessage id="agent.modelSelector.noModels" defaultMessage="No models found" />
            </div>
          )}
          <div
            className="relative"
            style={{
              height: result.getTotalSize(),
            }}
          >
            {result.getVirtualItems().map((item) => {
              let value18 = memo[item.index];
              return (
                <div
                  ref={result.measureElement}
                  data-index={item.index}
                  className="absolute inset-x-0 top-0"
                  style={{
                    transform: `translateY(${item.start}px)`,
                  }}
                  key={item.key}
                >
                  {value18.isFirstInSection && (
                    <jsxRuntime.Fragment>
                      {item.index > 0 && (
                        <div className="-mx-1.5 my-1.5 h-px bg-border dark:bg-foreground/10" />
                      )}
                      <div className={cSn}>{value18.section.label}</div>
                    </jsxRuntime.Fragment>
                  )}
                  <ModelOption
                    id={`${id2}-${item.index}`}
                    model={value18.model}
                    isActive={effectiveModelID === value18.model.id}
                    isHighlighted={value14 === item.index}
                    hasFocusRing={value17}
                    effortLabel={handleAction5(value18.model)}
                    flyout={handleAction8(item.index, intl.formatMessage(mH.effortTitle))}
                    onHighlight={(event) => handleAction10(item.index, event)}
                    onSelect={() => handleAction(value18.model)}
                  />
                </div>
              );
            })}
          </div>
        </div>
      </div>
      <ModelSectionHeader
        id={`${id2}-${value12}`}
        icon={ImageIcon}
        label={<FormattedMessage id="agent.modelSelector.imageModel" defaultMessage="Image model" />}
        providerLabel={dF[value]}
        isHighlighted={value14 === value12}
        hasFocusRing={value17}
        flyout={handleAction8(value12, intl.formatMessage(mH.imageGenerationTitle))}
        onHighlight={(event) => handleAction10(value12, event)}
      />
      <ModelSectionHeader
        id={`${id2}-${value13}`}
        icon={PenToolIcon}
        className="rounded-b-[calc(var(--radius-md)-1px)]"
        label={<FormattedMessage id="agent.modelSelector.svgModel" defaultMessage="SVG provider" />}
        providerLabel={Hrn[value5]}
        isHighlighted={value14 === value13}
        hasFocusRing={value17}
        flyout={handleAction8(value13, intl.formatMessage(mH.svgGenerationTitle))}
        onHighlight={(event) => handleAction10(value13, event)}
      />
    </div>
  );
}

function ModelSelector({
  disabled,
  loading,
  activeModelDisplayName,
  effectiveModelID,
  onModelChange,
  claudeModels,
  codexModels,
  cursorModels,
  piModelsByProvider,
  effortByModel,
  onSetEffort,
  onOpenAgentSettings,
  onUpgrade,
  premiumImageModelsEnabled,
  onOpen,
  onCloseAutoFocus,
  alignToRef,
}) {
  let [open, setOpen] = React.useState(false),
    ref = React.useRef(null),
    memo = React.useMemo(
      () =>
        alignToRef && {
          get contextElement() {
            return ref.current ?? void 0;
          },
          getBoundingClientRect() {
            let value = ref.current?.getBoundingClientRect(),
              value2 = alignToRef.current?.getBoundingClientRect();
            return value
              ? value2
                ? new DOMRect(value2.x, value.y, value2.width, value.height)
                : value
              : new DOMRect();
          },
        },
      [alignToRef],
    );
  return (
    <HintRoot
      open={open}
      onOpenChange={(event) => {
        setOpen(event);
        event && onOpen?.();
      }}
      modal={false}
    >
      <HintTrigger
        ref={ref}
        disabled={disabled || loading}
        className="group flex h-7 min-w-0 max-w-full items-center gap-1 overflow-hidden rounded-xl px-2 text-left text-[13px]/4 text-foreground/70 select-none cursor-pointer transition-[color,background-color,scale] duration-200 ease-spring enabled:hover:bg-black/5 hover:text-foreground/90 enabled:active:scale-[0.96] data-[popup-open]:bg-black/5 focus-visible:focus-ring motion-reduce:transition-none disabled:cursor-not-allowed disabled:opacity-50 dark:enabled:hover:bg-white/10 dark:data-[popup-open]:bg-white/10"
      >
        {loading ? (
          <LoaderCircleIcon className="w-3 h-3 shrink-0 animate-spin" />
        ) : (
          <jsxRuntime.Fragment>
            <span className="mr-1 flex shrink-0 empty:hidden">
              <ModelProviderIcon
                section={bSn(effectiveModelID)}
                iconClassName="size-4"
                penClassName="h-3.5"
              />
            </span>
            <span className="min-w-0 truncate text-[13px]/4">
              {activeModelDisplayName || (
                <FormattedMessage id="agent.modelSelector.selectModel" defaultMessage="Select model" />
              )}
            </span>
            <ChevronDownIcon className="w-3 h-3 shrink-0 opacity-50 transition-transform duration-200 ease-spring group-data-[popup-open]:rotate-180 motion-reduce:transition-none" />
          </jsxRuntime.Fragment>
        )}
      </HintTrigger>
      <HintContent
        align="end"
        side="top"
        collisionPadding={
          platform.isElectron
            ? {
                top: ik + 8,
                right: 8,
                bottom: 8,
                left: 8,
              }
            : void 0
        }
        anchor={memo}
        initialFocus={false}
        onCloseAutoFocus={onCloseAutoFocus}
        className={sSn}
      >
        <ModelSelectorMenu
          effectiveModelID={effectiveModelID}
          onSelect={onModelChange}
          claudeModels={claudeModels}
          codexModels={codexModels}
          cursorModels={cursorModels}
          piModelsByProvider={piModelsByProvider}
          effortByModel={effortByModel}
          onSetEffort={onSetEffort}
          onOpenAgentSettings={onOpenAgentSettings}
          onUpgrade={onUpgrade}
          premiumImageModelsEnabled={premiumImageModelsEnabled}
          onClose={() => setOpen(false)}
        />
      </HintContent>
    </HintRoot>
  );
}

function wSn() {
  return () => {};
}

function TSn(arg1) {
  let scenegraph = useOptionalSceneManager()?.scenegraph;
  return React.useSyncExternalStore(scenegraph?.subscribeToNames ?? wSn, () =>
    typeof arg1 == `string` ? scenegraph?.getNodeByUniqueName(arg1) : void 0,
  );
}

export { ModelSelector, ModelSelectorMenu, TSn };
