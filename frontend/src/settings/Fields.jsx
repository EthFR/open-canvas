import {
  ArrowUpRightIcon,
  CheckIcon,
  ChevronsUpDownIcon,
  D$,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  F$,
  FolderOpenIcon,
  FormattedMessage,
  I$,
  Input,
  IpcSingleton,
  LoaderCircleIcon,
  P$,
  Qj,
  React,
  SettingsRadio,
  Tooltip,
  cM,
  classNames,
  jsxRuntime,
  ro,
  useIntl,
} from "../runtime.js";

function SettingsBlock({ title, className, children }) {
  return (
    <section className={classNames(`flex flex-col gap-2 pt-8`, className)}>
      <h4 className="text-sm font-medium">{title}</h4>
      {children}
    </section>
  );
}

function SettingsContent({ children }) {
  return <p className="text-[13px] leading-[1.45] text-muted-foreground">{children}</p>;
}

function SettingsFields({ children }) {
  return <div className={`border-y border-border [&>*:last-child]:border-b-0`}>{children}</div>;
}

function SettingsField({ label, description, children }) {
  return (
    <div className="flex items-center gap-4 border-b border-border/60 py-4">
      <div className="flex min-w-0 flex-1 flex-col gap-[3px]">
        <span className="text-[13px] font-medium">{label}</span>
        <span className="text-xs leading-[1.4] text-muted-foreground">{description}</span>
      </div>
      {children}
    </div>
  );
}

function HelpLink({ href, children }) {
  return (
    <a
      href={href}
      target="_blank"
      rel="noopener noreferrer"
      className="mt-1.5 inline-flex items-center gap-1.5 self-start rounded-lg border border-border bg-background px-3 py-[7px] text-xs font-medium transition-colors hover:bg-muted/60"
    >
      {children}
      <ArrowUpRightIcon className="size-3 text-muted-foreground/70" />
    </a>
  );
}

function ApiKeyField({
  label,
  helpHref,
  helpLabel,
  placeholder,
  stored,
  keyHint,
  saving,
  value,
  onChange,
  onSave,
  onClear,
}) {
  let [state, setState] = React.useState(false),
    ref = React.useRef(false);
  React.useEffect(() => {
    !saving && ref.current && ((ref.current = false), setState(true));
  }, [saving]);
  React.useEffect(() => {
    stored || setState(false);
  }, [stored]);
  let handleClick = () => {
      value.trim() && !saving && ((ref.current = true), onSave());
    },
    handleClick2 = () => {
      setState(false);
      onClear();
    };
  return (
    <div className="flex flex-col gap-2">
      <div className="flex items-center justify-between gap-2">
        <span className="text-[13px] text-muted-foreground">
          {label}
          {helpHref && (
            <jsxRuntime.Fragment>
              {` · `}
              <a
                href={helpHref}
                target="_blank"
                rel="noopener noreferrer"
                className="underline underline-offset-2 hover:text-foreground"
              >
                {helpLabel}
              </a>
            </jsxRuntime.Fragment>
          )}
        </span>
        {state && (
          <span className="inline-flex items-center gap-1 text-xs font-medium text-green-600 dark:text-green-400 animate-in fade-in duration-200">
            <CheckIcon className="size-3" />
            <FormattedMessage id="settings.agents.keySaved" defaultMessage="Key saved" />
          </span>
        )}
      </div>
      <div className="flex flex-wrap items-center gap-2 pt-1.5">
        <Input
          type="password"
          placeholder={stored ? (keyHint ?? `••••••••••••…`) : placeholder}
          value={value}
          onChange={(event) => onChange(event.target.value)}
          onKeyDown={(event) => {
            event.key === `Enter` && handleClick();
          }}
          className={classNames(P$, `min-w-[180px] flex-1 font-mono placeholder:font-mono`)}
        />
        <button type="button" className={F$} disabled={!value.trim() || saving} onClick={handleClick}>
          {saving ? (
            <LoaderCircleIcon className="size-3.5 animate-spin" />
          ) : (
            <FormattedMessage {...D$.save} />
          )}
        </button>
        {stored && (
          <button type="button" className={I$} disabled={saving} onClick={handleClick2}>
            <FormattedMessage {...D$.clear} />
          </button>
        )}
      </div>
      {stored && (
        <p className="pt-1 text-xs text-muted-foreground">
          <FormattedMessage {...D$.keyAlreadySaved} />
        </p>
      )}
    </div>
  );
}

function ExecutablePath({ executablePath }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    [value, value2] = cM(`claudeAutoPermissionMode`),
    [state, setState] = React.useState(executablePath ?? ``),
    [disabled, setDisabled] = React.useState(false);
  React.useEffect(() => {
    setState(executablePath ?? ``);
  }, [executablePath]);
  let handleAction = async (arg1) => {
      if ((arg1 ?? ``) !== (executablePath ?? ``)) {
        setDisabled(true);
        try {
          await iPC.request(`agent-set-executable-path`, {
            agentType: `claude`,
            path: arg1,
          });
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : String(error));
        } finally {
          setDisabled(false);
        }
      }
    },
    handleAction2 = async () => {
      setDisabled(true);
      try {
        let value4 = await iPC.request(`agent-browse-executable-path`, {
          agentType: `claude`,
        });
        value4 && setState(value4);
      } catch (error) {
        Qj.error(error instanceof Error ? error.message : String(error));
      } finally {
        setDisabled(false);
      }
    },
    value3 = executablePath && (!state.trim() || state.trim() === executablePath);
  return (
    <jsxRuntime.Fragment>
      <SettingsField
        label={intl.formatMessage({
          id: `settings.agents.claudeAutoPermissionMode`,
          defaultMessage: `Auto permission mode`,
        })}
        description={intl.formatMessage({
          id: `settings.agents.claudeAutoPermissionModeDescription`,
          defaultMessage: `Let Claude keep designing without asking for permission on each step.`,
        })}
      >
        <SettingsRadio checked={value} onCheckedChange={value2} />
      </SettingsField>
      <div className="flex flex-col gap-2.5 border-b border-border/60 py-4">
        <div className="flex items-center gap-2">
          <span className="text-[13px] font-medium">
            <FormattedMessage id="settings.agents.claudeExecutable" defaultMessage="Claude executable" />
          </span>
          <span className="rounded-full border border-border px-[7px] py-0.5 text-[11px] font-medium text-muted-foreground">
            <FormattedMessage {...D$.advanced} />
          </span>
        </div>
        <p className="text-xs text-muted-foreground">
          <FormattedMessage
            id="settings.agents.claudeExecutableDescription"
            defaultMessage="Use your own {command} executable instead of the bundled one."
            description="command is the claude command name"
            values={{
              command: <code className="font-mono">{`claude`}</code>,
            }}
          />
        </p>
        <div className="flex flex-wrap items-center gap-2">
          <Tooltip
            content={intl.formatMessage({
              id: `settings.agents.browse`,
              defaultMessage: `Browse…`,
            })}
          >
            <button
              type="button"
              className={classNames(I$, `w-[34px] px-0`)}
              aria-label={intl.formatMessage({
                id: `settings.agents.browseClaudeExecutable`,
                defaultMessage: `Browse for the claude executable`,
              })}
              disabled={disabled}
              onClick={() => {
                handleAction2();
              }}
            >
              <FolderOpenIcon className="size-3.5 text-foreground/70" />
            </button>
          </Tooltip>
          <Input
            value={state}
            onChange={(event) => setState(event.target.value)}
            onKeyDown={(event) => {
              event.key === `Enter` && handleAction(state.trim() || void 0);
            }}
            placeholder="/usr/local/bin/claude"
            disabled={disabled}
            className={classNames(P$, `min-w-[140px] flex-1 font-mono placeholder:font-mono`)}
          />
          {value3 ? (
            <button
              type="button"
              className={I$}
              disabled={disabled}
              onClick={() => {
                setState(``);
                handleAction(void 0);
              }}
            >
              <FormattedMessage {...D$.clear} />
            </button>
          ) : (
            <button
              type="button"
              className={F$}
              disabled={disabled || !state.trim() || state.trim() === executablePath}
              onClick={() => {
                handleAction(state.trim());
              }}
            >
              <FormattedMessage {...D$.save} />
            </button>
          )}
        </div>
      </div>
    </jsxRuntime.Fragment>
  );
}

function HttpVersionToggle({ useHttp1 }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    [checked, setChecked] = React.useState(useHttp1);
  React.useEffect(() => {
    setChecked(useHttp1);
  }, [useHttp1]);
  let handleAction = async (arg1) => {
    setChecked(arg1);
    try {
      await iPC.request(`agent-set-use-http1`, {
        agentType: `cursor`,
        useHttp1: arg1,
      });
    } catch (error) {
      setChecked(!arg1);
      Qj.error(error instanceof Error ? error.message : String(error));
    }
  };
  return (
    <SettingsField
      label={intl.formatMessage({
        id: `settings.agents.cursorUseHttp1`,
        defaultMessage: `Use HTTP/1.1`,
      })}
      description={intl.formatMessage({
        id: `settings.agents.cursorUseHttp1Description`,
        defaultMessage: `Turn on if your network or proxy blocks HTTP/2 and Cursor runs hang or fail to connect.`,
      })}
    >
      <SettingsRadio
        checked={checked}
        onCheckedChange={(event) => {
          handleAction(event);
        }}
      />
    </SettingsField>
  );
}

function CompatibilityOption({ label, className, children }) {
  return (
    <div className={classNames(`flex flex-col gap-1.5`, className)}>
      <span className="text-[13px] text-muted-foreground">{label}</span>
      {children}
    </div>
  );
}

function CompatibilitySelect({ label, value, options, onChange }) {
  let result = useIntl().formatMessage({
    id: `settings.agents.compatAutomatic`,
    defaultMessage: `Automatic`,
    description: `Option that uses the provider's default request format`,
  });
  return (
    <CompatibilityOption label={label}>
      <DropdownMenu>
        <DropdownMenuTrigger asChild>
          <button
            type="button"
            aria-label={label}
            className="flex h-[34px] w-full items-center justify-between gap-2 rounded-lg border border-border bg-background px-3 text-xs outline-none transition-colors hover:bg-muted/40 focus-visible:ring-2 focus-visible:ring-ring/30"
          >
            {options.find(([value2]) => value2 === value)?.[1] ?? result}
            <ChevronsUpDownIcon className="size-3 shrink-0 text-muted-foreground/70" />
          </button>
        </DropdownMenuTrigger>
        <DropdownMenuContent align="start">
          <DropdownMenuItem onClick={() => onChange(void 0)}>{result}</DropdownMenuItem>
          {options.map(([value2, value3]) => (
            <DropdownMenuItem onClick={() => onChange(value2)} key={String(value2)}>
              {value3}
            </DropdownMenuItem>
          ))}
        </DropdownMenuContent>
      </DropdownMenu>
    </CompatibilityOption>
  );
}

function Ibr(arg1) {
  return {
    key: ro(),
    modelId: arg1?.modelId ?? ``,
    contextWindow: arg1?.contextWindow === void 0 ? `` : String(arg1.contextWindow),
    maxTokens: arg1?.maxTokens === void 0 ? `` : String(arg1.maxTokens),
  };
}

export {
  ApiKeyField,
  CompatibilityOption,
  CompatibilitySelect,
  ExecutablePath,
  HelpLink,
  HttpVersionToggle,
  Ibr,
  SettingsBlock,
  SettingsContent,
  SettingsFields,
};
