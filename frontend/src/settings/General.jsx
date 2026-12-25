import {
  APP_THEMES,
  ChevronsUpDownIcon,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuRadioGroup,
  DropdownMenuRadioItem,
  DropdownMenuTrigger,
  FormattedMessage,
  Hqt,
  Mze,
  PYt,
  React,
  SettingsRadio,
  U$,
  c8r,
  cM,
  classNames,
  d8r,
  jsxRuntime,
  jze,
  l8r,
  lo,
  o8r,
  applyUiTheme,
  platform,
  u8r,
  useConfig,
  useIntl,
  vze,
  yze,
} from "../runtime.js";

function GeneralSettings({
  colorScheme,
  onColorSchemeChange,
  agentsEnabled,
  premiumImageModelsEnabled,
  onUpgradeFeature,
}) {
  let result = useIntl().formatMessage({
      id: `settings.general.appearance`,
      defaultMessage: `Appearance`,
    }),
    handleAction = (arg1) => arg1 === lo && premiumImageModelsEnabled === false;
  return (
    <div className="pb-12">
      <h3 className="pb-8 text-[22px] font-medium">
        <FormattedMessage id="settings.general.title" defaultMessage="General" />
      </h3>
      <div className="flex flex-col gap-5">
        <SettingsGroup group={l8r}>
          <SettingsRow label={result}>
            <fieldset
              className="inline-flex items-center gap-0.5 rounded-lg bg-muted p-0.5 dark:bg-accent/60"
              aria-label={result}
            >
              {p8r.map(({ value, label, icon }) => (
                <button
                  type="button"
                  onClick={() => onColorSchemeChange(value)}
                  className={classNames(
                    `inline-flex items-center gap-[5px] rounded-md px-2.5 py-1 text-xs font-medium transition-colors`,
                    colorScheme === value
                      ? `bg-background text-foreground shadow-sm dark:bg-foreground/[0.16]`
                      : `text-muted-foreground hover:text-foreground`,
                  )}
                  aria-pressed={colorScheme === value}
                  key={value}
                >
                  {jsxRuntime.jsx(icon, {
                    className: `size-3`,
                  })}
                  <FormattedMessage {...label} />
                </button>
              ))}
            </fieldset>
          </SettingsRow>
          <LanguageLabel />
          {platform.isVSCode && <SettingsOption option={c8r} />}
        </SettingsGroup>
        {u8r.map((item) => (
          <SettingsGroup
            group={item}
            isFeatureLocked={handleAction}
            onUpgradeFeature={onUpgradeFeature}
            key={item.title.id}
          />
        ))}
        {agentsEnabled && (
          <SettingsGroup
            group={d8r}
            isFeatureLocked={handleAction}
            onUpgradeFeature={onUpgradeFeature}
          />
        )}
      </div>
    </div>
  );
}

var p8r = [
  {
    value: `light`,
    label: U$.lightMode,
    icon: PYt,
  },
  {
    value: `dark`,
    label: U$.darkMode,
    icon: Hqt,
  },
];
function LanguageLabel() {
  let intl = useIntl(),
    [state, setState] = React.useState(jze),
    items = [
      {
        value: `system`,
        label: intl.formatMessage({
          id: `settings.general.languageSystem`,
          defaultMessage: `System`,
          description: `Language option that follows the operating system language`,
        }),
      },
      ...vze.map((item) => ({
        value: item,
        label: yze[item],
      })),
    ];
  return (
    <SettingsRow
      label={intl.formatMessage({
        id: `settings.general.language`,
        defaultMessage: `Language`,
      })}
      badge="Beta"
    >
      <SettingsSelect
        value={state}
        options={items}
        onValueChange={(event) => {
          let value = event;
          setState(value);
          Mze(value);
        }}
      />
    </SettingsRow>
  );
}

function SettingsGroup({ group, isFeatureLocked, onUpgradeFeature, children }) {
  let config = useConfig(),
    callback = React.useCallback(
      (arg1) => (config.on(`change`, arg1), () => config.removeListener(`change`, arg1)),
      [config],
    ),
    syncExternalStore = React.useSyncExternalStore(callback, () => g8r(config, group));
  return children == null && syncExternalStore === 0 ? null : (
    <section>
      <div className="flex flex-col gap-2 pb-2">
        <h4 className="text-sm font-medium">
          <FormattedMessage {...group.title} />
        </h4>
        {group.description != null && (
          <p className="text-[13px] text-muted-foreground">
            <FormattedMessage {...group.description} />
          </p>
        )}
      </div>
      <div className={`[&>*:last-child]:border-b-0`}>
        {children}
        {group.options.map((item) => (
          <SettingsOption
            option={item}
            isFeatureLocked={isFeatureLocked}
            onUpgradeFeature={onUpgradeFeature}
            key={item.id}
          />
        ))}
      </div>
    </section>
  );
}

function g8r(arg1, arg2) {
  let number = 0;
  for (let value of arg2.options) arg1.isAvailable(value.id) && number++;
  return number;
}

function SettingsRow({ label, badge, description, children }) {
  return (
    <div className="flex items-center gap-4 border-b border-border py-2.5">
      <div className="flex min-w-0 flex-1 flex-col gap-1">
        <span className="flex items-center gap-1.5 text-[13px]">
          {label}
          {badge && (
            <span className="shrink-0 rounded-full bg-muted px-[7px] py-0.5 text-[11px] font-medium text-foreground/70">
              {badge}
            </span>
          )}
        </span>
        {description && (
          <span className="text-xs leading-[1.4] text-muted-foreground">{description}</span>
        )}
      </div>
      {children}
    </div>
  );
}

function SettingsOption({ option, isFeatureLocked = () => false, onUpgradeFeature }) {
  let intl = useIntl(),
    config = useConfig(),
    [value, value2] = cM(option.id),
    value3 = option.type === `checkbox` ? option.description : void 0;
  return config.isAvailable(option.id) ? (
    <SettingsRow
      label={intl.formatMessage(option.label)}
      description={value3 && intl.formatMessage(value3)}
    >
      {option.type === `checkbox` && (
        <SettingsRadio checked={!!value} onCheckedChange={(event) => value2(event)} />
      )}
      {option.type === `select` && (
        <SettingsSelect
          value={value ?? option.defaultValue?.(isFeatureLocked)}
          options={option.options.map(({ value: value4, label, hint, requiredFeatureKey }) => ({
            value: value4,
            label: o8r(intl, label),
            hint: hint == null ? void 0 : intl.formatMessage(hint),
            needsUpgrade: requiredFeatureKey != null && isFeatureLocked(requiredFeatureKey),
          }))}
          onValueChange={(event) => {
            let requiredFeatureKey = option.options.find(
              (item) => item.value === event,
            )?.requiredFeatureKey;
            requiredFeatureKey != null && isFeatureLocked(requiredFeatureKey)
              ? onUpgradeFeature?.(requiredFeatureKey)
              : value2(event);
          }}
        />
      )}
      {option.type === `number` && (
        <SettingsSwitch value={value} onValueChange={(event) => value2(event)} key={value} />
      )}
    </SettingsRow>
  ) : null;
}

function SettingsSwitch({ value, onValueChange }) {
  let [state, setState] = React.useState(String(value));
  return (
    <label className="flex h-7 w-16 shrink-0 cursor-text items-center gap-1 rounded-[7px] border border-border bg-background px-2 text-xs focus-within:ring-2 focus-within:ring-ring/40">
      <input
        type="number"
        min={0}
        step="any"
        value={state}
        onChange={(event) => setState(event.target.value)}
        onBlur={() => {
          let result = Number(state);
          state.trim() !== `` && Number.isFinite(result) && result > 0
            ? (setState(String(result)), onValueChange(result))
            : setState(String(value));
        }}
        onKeyDown={(event) => {
          event.key === `Enter` && event.currentTarget.blur();
        }}
        className={`w-full min-w-0 bg-transparent text-right font-medium outline-none [appearance:textfield] [&::-webkit-inner-spin-button]:appearance-none [&::-webkit-outer-spin-button]:appearance-none`}
      />
      <span className="text-muted-foreground/70">{`px`}</span>
    </label>
  );
}

function SettingsSelect({ value, options, onValueChange }) {
  let intl = useIntl();
  return (
    <DropdownMenu>
      <DropdownMenuTrigger asChild>
        <button
          type="button"
          className="inline-flex h-7 shrink-0 items-center gap-1.5 rounded-[7px] border border-border bg-background pr-2 pl-2.5 text-xs font-medium transition-colors hover:bg-accent focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring/40"
        >
          {options.find((item) => item.value === value)?.label ??
            intl.formatMessage({
              id: `settings.general.selectPlaceholder`,
              defaultMessage: `Select`,
              description: `Placeholder of a dropdown without a value`,
            })}
          <ChevronsUpDownIcon className="size-3 text-muted-foreground/70" />
        </button>
      </DropdownMenuTrigger>
      <DropdownMenuContent
        align="end"
        className="min-w-[10rem] dark:bg-[color-mix(in_oklab,var(--accent)_60%,var(--popover))]"
      >
        <DropdownMenuRadioGroup value={value} onValueChange={onValueChange}>
          {options.map(({ value: value2, label, hint, needsUpgrade }) => (
            <DropdownMenuRadioItem
              value={value2}
              className={classNames(needsUpgrade && `text-foreground/40`)}
              key={value2}
            >
              <span className="flex-1">
                {label}
                {hint != null && <span className="ml-1.5 text-foreground/40">{hint}</span>}
              </span>
              {needsUpgrade && (
                <span className="ml-2 shrink-0 rounded-sm bg-amber-500/15 px-1.5 py-0.5 text-[10px] font-medium text-amber-700 dark:text-amber-300">
                  <FormattedMessage
                    id="settings.general.selectUpgradeBadge"
                    defaultMessage="Upgrade"
                    description="Badge on a dropdown option that needs a higher plan"
                  />
                </span>
              )}
            </DropdownMenuRadioItem>
          ))}
        </DropdownMenuRadioGroup>
      </DropdownMenuContent>
    </DropdownMenu>
  );
}

function ExperiencesSettings() {
  let intl = useIntl(),
    [value, setValue] = cM(`canvasEngine`),
    options = [
      {
        value: `legacy`,
        label: intl.formatMessage({
          id: `settings.experiences.engineLegacy`,
          defaultMessage: `Legacy`,
        }),
      },
      {
        value: `experimental`,
        label: intl.formatMessage({
          id: `settings.experiences.engineExperimental`,
          defaultMessage: `Experimental`,
        }),
      },
    ];
  return (
    <div className="pb-12">
      <h3 className="pb-8 text-[22px] font-medium">
        <FormattedMessage id="settings.experiences.title" defaultMessage="Experiences" />
      </h3>
      <div className="flex flex-col gap-5">
        <section>
          <div className="flex flex-col gap-2 pb-2">
            <h4 className="text-sm font-medium">
              <FormattedMessage
                id="settings.experiences.engineGroup"
                defaultMessage="Canvas engine"
              />
            </h4>
            <p className="text-[13px] text-muted-foreground">
              <FormattedMessage
                id="settings.experiences.engineGroupDescription"
                defaultMessage="Choose which engine draws the canvas. The page reloads when you change it."
              />
            </p>
          </div>
          <SettingsRow
            label={intl.formatMessage({
              id: `settings.experiences.engine`,
              defaultMessage: `Engine`,
            })}
            badge="Experimental"
            description={intl.formatMessage({
              id: `settings.experiences.engineDescription`,
              defaultMessage: `Legacy uses the original engine. Experimental uses the new own engine.`,
            })}
          >
            <SettingsSelect
              value={value}
              options={options}
              onValueChange={(next) => {
                setValue(next);
                window.location.reload();
              }}
            />
          </SettingsRow>
        </section>
      </div>
    </div>
  );
}

function ThemesSettings() {
  let intl = useIntl(),
    [appTheme, setAppTheme] = cM(`appTheme`),
    [squareSidebar, setSquareSidebar] = cM(`squareSidebar`),
    current = APP_THEMES.some((item) => item.id === appTheme) ? appTheme : `default`,
    shapeOptions = [
      {
        value: `rounded`,
        label: intl.formatMessage({
          id: `settings.themes.shapeRounded`,
          defaultMessage: `Rounded`,
        }),
      },
      {
        value: `square`,
        label: intl.formatMessage({
          id: `settings.themes.shapeSquare`,
          defaultMessage: `Square`,
        }),
      },
    ];
  return (
    <div className="pb-12">
      <h3 className="pb-8 text-[22px] font-medium">
        <FormattedMessage id="settings.themes.title" defaultMessage="Themes" />
      </h3>
      <div className="flex flex-col gap-5">
        <section>
          <div className="flex flex-col gap-2 pb-2">
            <h4 className="text-sm font-medium">
              <FormattedMessage id="settings.themes.colorGroup" defaultMessage="Color theme" />
            </h4>
            <p className="text-[13px] text-muted-foreground">
              <FormattedMessage
                id="settings.themes.colorGroupDescription"
                defaultMessage="Pick the colors of the app. Light and Dark mode still apply."
              />
            </p>
          </div>
          <div className="grid grid-cols-1 gap-2 sm:grid-cols-2">
            {APP_THEMES.map((item) => (
              <button
                type="button"
                key={item.id}
                onClick={() => {
                  setAppTheme(item.id);
                  applyUiTheme();
                }}
                className={classNames(
                  `flex items-center gap-3 rounded-xl border px-3 py-2.5 text-left transition-colors`,
                  current === item.id
                    ? `border-foreground/40 bg-accent`
                    : `border-border hover:bg-accent/50`,
                )}
                aria-pressed={current === item.id}
              >
                <span className="flex shrink-0 -space-x-1">
                  {item.swatches.map((color) => (
                    <span
                      key={color}
                      className="size-4 rounded-full border border-black/10"
                      style={{ background: color }}
                    />
                  ))}
                </span>
                <span className="flex min-w-0 flex-col">
                  <span className="truncate text-[13px] font-medium">{item.label}</span>
                  <span className="truncate text-xxs text-muted-foreground">{item.description}</span>
                </span>
              </button>
            ))}
          </div>
        </section>
        <section>
          <div className="flex flex-col gap-2 pb-2">
            <h4 className="text-sm font-medium">
              <FormattedMessage id="settings.themes.shapeGroup" defaultMessage="Shape" />
            </h4>
          </div>
          <div className="[&>*:last-child]:border-b-0">
            <SettingsRow
              label={intl.formatMessage({
                id: `settings.themes.sidebarCorners`,
                defaultMessage: `Sidebar corners`,
              })}
              description={intl.formatMessage({
                id: `settings.themes.sidebarCornersDescription`,
                defaultMessage: `Square makes the sidebars, toolbar and inspector corners sharp.`,
              })}
            >
              <SettingsSelect
                value={squareSidebar === true ? `square` : `rounded`}
                options={shapeOptions}
                onValueChange={(next) => {
                  setSquareSidebar(next === `square`);
                  applyUiTheme();
                }}
              />
            </SettingsRow>
          </div>
        </section>
      </div>
    </div>
  );
}

export { ExperiencesSettings, GeneralSettings, ThemesSettings };
