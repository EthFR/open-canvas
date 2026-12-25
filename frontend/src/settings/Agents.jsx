import {
  $6r,
  A$,
  AgentsSetup,
  ApiKeyField,
  Button,
  CheckIcon,
  ChevronDownIcon,
  ChevronsUpDownIcon,
  CompatibilityOption,
  CompatibilitySelect,
  ConnectionCheck,
  ConnectionStatus,
  D$,
  Dbr,
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuTrigger,
  ExecutablePath,
  F$,
  FormattedMessage,
  HelpLink,
  HttpVersionToggle,
  I$,
  Ibr,
  InfoIcon,
  Input,
  IpcSingleton,
  LoaderCircleIcon,
  N$,
  O$,
  Obr,
  P$,
  PlusIcon,
  ProviderDetails,
  ProviderLogin,
  ProviderMode,
  ProviderOutage,
  ProviderPicker,
  ProviderSetup,
  Qj,
  React,
  ServerIcon,
  SettingsBlock,
  SettingsContent,
  SettingsFields,
  TrashIcon,
  Xt,
  Zt,
  classNames,
  ebr,
  jsxRuntime,
  k$,
  nbr,
  on,
  platform,
  sbr,
  useIntl,
  vbr,
  x6r,
} from "../runtime.js";

function CustomProviderForm({ entry, onBack, onDone, onSetupEvent }) {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    custom = entry?.custom,
    [state, setState] = React.useState(custom?.name ?? ``),
    [state2, setState2] = React.useState(custom?.baseUrl ?? ``),
    [api, setApi] = React.useState(custom?.api ?? `openai-completions`),
    [state3, setState3] = React.useState(() => custom?.models.map(Ibr) ?? [Ibr()]),
    [state4, setState4] = React.useState(``),
    [state5, setState5] = React.useState(custom?.compat ?? {}),
    [state6, setState6] = React.useState(false),
    [state7, setState7] = React.useState(false),
    result = state3.map((item) => ({
      modelId: item.modelId.trim(),
      contextWindow: item.contextWindow.trim() ? Number(item.contextWindow.trim()) : void 0,
      maxTokens: item.maxTokens.trim() ? Number(item.maxTokens.trim()) : void 0,
    })),
    result2 = result.map((item) => ({
      duplicate: result.filter((item2) => item2.modelId === item.modelId).length > 1,
      contextWindowValid:
        item.contextWindow === void 0 ||
        (Number.isInteger(item.contextWindow) && item.contextWindow > 0),
      maxTokensValid:
        item.maxTokens === void 0 || (Number.isInteger(item.maxTokens) && item.maxTokens > 0),
    })),
    handleAction = (arg1, arg2, arg3) => {
      setState3((arg12) =>
        arg12.map((item) =>
          item.key === arg1
            ? {
                ...item,
                [arg2]: arg3,
              }
            : item,
        ),
      );
    },
    value =
      state.trim().length > 0 &&
      state2.trim().length > 0 &&
      result.length > 0 &&
      result.every(
        (item, index) =>
          item.modelId.length > 0 &&
          !result2[index].duplicate &&
          result2[index].contextWindowValid &&
          result2[index].maxTokensValid,
      ) &&
      !state6 &&
      !state7,
    handleAction2 = async () => {
      if (value) {
        setState6(true);
        try {
          await x6r(
            onSetupEvent,
            {
              agentType: `pi`,
              provider: `custom`,
              operation: `save-custom-provider`,
            },
            () =>
              iPC.request(`custom-provider-set`, {
                id: custom?.id,
                name: state.trim(),
                baseUrl: state2.trim(),
                api,
                apiKey: state4.trim() || void 0,
                models: result,
                compat: api === `openai-completions` ? state5 : void 0,
              }),
          );
          setState4(``);
          custom
            ? Qj.success(
                intl.formatMessage({
                  id: `settings.agents.customProviderUpdated`,
                  defaultMessage: `Custom provider updated`,
                }),
              )
            : (Qj.success(
                intl.formatMessage({
                  id: `settings.agents.customProviderAdded`,
                  defaultMessage: `Custom provider added`,
                }),
              ),
              onDone());
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : String(error));
        } finally {
          setState6(false);
        }
      }
    },
    handleAction3 = async () => {
      if (custom) {
        setState7(true);
        try {
          await iPC.request(`custom-provider-remove`, {
            id: custom.id,
          });
          onDone();
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : String(error));
        } finally {
          setState7(false);
        }
      }
    };
  return (
    <div className="flex flex-col pb-12 animate-in fade-in duration-200">
      <ProviderDetails
        icon={ServerIcon}
        title={
          custom?.name ??
          intl.formatMessage({
            id: `settings.agents.customProvider`,
            defaultMessage: `Custom provider`,
          })
        }
        models={
          <div className="truncate text-[13px] text-muted-foreground">
            {custom ? (
              $6r(intl, custom.models)
            ) : (
              <FormattedMessage
                id="settings.agents.customProviderDescription"
                defaultMessage="Connect any OpenAI or Anthropic compatible API"
              />
            )}
          </div>
        }
        status={
          <ConnectionStatus
            status={entry == null ? `not-connected` : `connected`}
            connectedLabel={entry?.apiKeyStored ? D$.apiKeySet : D$.configured}
            large
          />
        }
        onBack={onBack}
      />
      <SettingsBlock
        title={intl.formatMessage({
          id: `settings.agents.customProviderSection`,
          defaultMessage: `Provider`,
          description: `Section with a custom provider's name, API type and URL`,
        })}
        className="gap-3"
      >
        <div className="grid grid-cols-1 gap-3.5 sm:grid-cols-2">
          <CompatibilityOption
            label={intl.formatMessage({
              id: `settings.agents.customProviderName`,
              defaultMessage: `Name`,
            })}
          >
            <Input
              value={state}
              onChange={(event) => setState(event.target.value)}
              placeholder={intl.formatMessage({
                id: `settings.agents.customProviderNamePlaceholder`,
                defaultMessage: `My provider`,
              })}
              className={P$}
            />
          </CompatibilityOption>
          <CompatibilityOption
            label={intl.formatMessage({
              id: `settings.agents.customProviderApiType`,
              defaultMessage: `API type`,
            })}
          >
            <DropdownMenu>
              <DropdownMenuTrigger asChild>
                <button
                  type="button"
                  aria-label={intl.formatMessage({
                    id: `settings.agents.customProviderSelectApiType`,
                    defaultMessage: `Select API type`,
                  })}
                  className="flex h-[34px] w-full items-center justify-between gap-2 rounded-lg border border-border bg-background px-3 text-xs outline-none transition-colors hover:bg-muted/40 focus-visible:ring-2 focus-visible:ring-ring/30"
                >
                  {ebr[api]}
                  <ChevronsUpDownIcon className="size-3 shrink-0 text-muted-foreground/70" />
                </button>
              </DropdownMenuTrigger>
              <DropdownMenuContent
                align="start"
                className="min-w-[var(--radix-dropdown-menu-trigger-width)] p-1"
              >
                {Xt.map((item) => (
                  <DropdownMenuItem
                    className="justify-between gap-2 text-xs"
                    onClick={() => setApi(item)}
                    key={item}
                  >
                    {ebr[item]}
                    {api === item && <CheckIcon className="size-3.5" />}
                  </DropdownMenuItem>
                ))}
              </DropdownMenuContent>
            </DropdownMenu>
          </CompatibilityOption>
          <div className="sm:col-span-2">
            <CompatibilityOption
              label={intl.formatMessage({
                id: `settings.agents.customProviderBaseUrl`,
                defaultMessage: `Base URL`,
              })}
            >
              <Input
                value={state2}
                onChange={(event) => setState2(event.target.value)}
                placeholder="https://api.example.com/v1"
                className={classNames(P$, `font-mono placeholder:font-mono`)}
              />
            </CompatibilityOption>
          </div>
        </div>
      </SettingsBlock>
      <SettingsBlock
        title={intl.formatMessage({
          id: `settings.agents.customProviderAuthAndModels`,
          defaultMessage: `Authentication & models`,
        })}
        className="gap-3"
      >
        <div className="flex flex-col gap-3.5">
          <CompatibilityOption label={intl.formatMessage(D$.apiKey)}>
            <div className="flex gap-2">
              <Input
                type="password"
                value={state4}
                onChange={(event) => setState4(event.target.value)}
                placeholder={
                  entry?.apiKeyStored
                    ? (entry.apiKeyHint ?? `••••••••••••…`)
                    : intl.formatMessage({
                        id: `settings.agents.customProviderApiKeyOptional`,
                        defaultMessage: `Optional`,
                        description: `Placeholder of an optional API key field`,
                      })
                }
                className={classNames(P$, `flex-1 font-mono placeholder:font-mono`)}
              />
            </div>
            <p className="text-xs text-muted-foreground">
              {entry?.apiKeyStored ? (
                <FormattedMessage {...D$.keyAlreadySaved} />
              ) : (
                <FormattedMessage
                  id="settings.agents.customProviderApiKeyHint"
                  defaultMessage="Leave blank if your endpoint doesn't require a key."
                />
              )}
            </p>
          </CompatibilityOption>
          <div className="space-y-3.5">
            {state3.map((item, index) => (
              <div
                className="grid grid-cols-2 items-start gap-3.5 md:grid-cols-[minmax(0,2fr)_minmax(0,1fr)_minmax(0,1fr)_auto]"
                key={item.key}
              >
                <CompatibilityOption
                  label={intl.formatMessage({
                    id: `settings.agents.customProviderModelId`,
                    defaultMessage: `Model ID`,
                  })}
                  className="col-span-2 md:col-span-1"
                >
                  <Input
                    aria-label={intl.formatMessage(
                      {
                        id: `settings.agents.customProviderModelIdLabel`,
                        defaultMessage: `Model {number} ID`,
                      },
                      {
                        number: index + 1,
                      },
                    )}
                    value={item.modelId}
                    onChange={(event) => handleAction(item.key, `modelId`, event.target.value)}
                    placeholder="my-model-id"
                    className={classNames(P$, `font-mono placeholder:font-mono`)}
                  />
                  {item.modelId.trim() && result2[index].duplicate && (
                    <p className="text-xs text-destructive">
                      <FormattedMessage
                        id="settings.agents.customProviderModelIdDuplicate"
                        defaultMessage="Model IDs must be unique."
                      />
                    </p>
                  )}
                </CompatibilityOption>
                <CompatibilityOption
                  label={intl.formatMessage({
                    id: `settings.agents.customProviderContextWindow`,
                    defaultMessage: `Context window`,
                  })}
                >
                  <Input
                    aria-label={intl.formatMessage(
                      {
                        id: `settings.agents.customProviderContextWindowLabel`,
                        defaultMessage: `Model {number} context window`,
                      },
                      {
                        number: index + 1,
                      },
                    )}
                    value={item.contextWindow}
                    onChange={(event) => handleAction(item.key, `contextWindow`, event.target.value)}
                    placeholder={String(Zt)}
                    className={classNames(P$, `font-mono placeholder:font-mono`)}
                  />
                  {!result2[index].contextWindowValid && (
                    <p className="text-xs text-destructive">
                      <FormattedMessage
                        id="settings.agents.customProviderTokensInvalid"
                        defaultMessage="Enter a positive number of tokens."
                      />
                    </p>
                  )}
                </CompatibilityOption>
                <CompatibilityOption
                  label={intl.formatMessage({
                    id: `settings.agents.customProviderMaxTokens`,
                    defaultMessage: `Max tokens`,
                  })}
                >
                  <Input
                    type="number"
                    min={1}
                    step={1}
                    aria-label={intl.formatMessage(
                      {
                        id: `settings.agents.customProviderMaxTokensLabel`,
                        defaultMessage: `Model {number} max tokens`,
                      },
                      {
                        number: index + 1,
                      },
                    )}
                    value={item.maxTokens}
                    onChange={(event) => handleAction(item.key, `maxTokens`, event.target.value)}
                    placeholder={String(
                      custom?.models.find((arg1) => arg1.modelId === item.modelId.trim())?.maxTokens ??
                        result[index].contextWindow ??
                        512e3,
                    )}
                    className={classNames(P$, `font-mono placeholder:font-mono`)}
                  />
                  {!result2[index].maxTokensValid && (
                    <p className="text-xs text-destructive">
                      <FormattedMessage
                        id="settings.agents.customProviderTokensInvalid"
                        defaultMessage="Enter a positive number of tokens."
                      />
                    </p>
                  )}
                </CompatibilityOption>
                <Button
                  type="button"
                  variant="ghost"
                  size="icon"
                  className="col-span-2 size-[34px] justify-self-end rounded-lg text-muted-foreground hover:text-destructive md:col-span-1 md:mt-[26px]"
                  aria-label={intl.formatMessage(
                    {
                      id: `settings.agents.customProviderRemoveModel`,
                      defaultMessage: `Remove model {number}`,
                    },
                    {
                      number: index + 1,
                    },
                  )}
                  disabled={state3.length === 1 || state6 || state7}
                  onClick={() => setState3((arg1) => arg1.filter((item2) => item2.key !== item.key))}
                >
                  <TrashIcon className="size-3.5" />
                </Button>
              </div>
            ))}
            <div className="flex flex-wrap items-center justify-between gap-3">
              <p className="text-xs text-muted-foreground">
                <FormattedMessage
                  id="settings.agents.customProviderModelsHint"
                  defaultMessage="Each model appears under this provider in the model picker."
                />
              </p>
              <button
                type="button"
                className={classNames(I$, `h-8 px-3`)}
                disabled={state6 || state7}
                onClick={() => setState3((arg1) => [...arg1, Ibr()])}
              >
                <PlusIcon className="size-3.5 text-foreground/70" />
                <FormattedMessage
                  id="settings.agents.customProviderAddModel"
                  defaultMessage="Add model"
                />
              </button>
            </div>
          </div>
          {api === `openai-completions` && (
            <details className="group/advanced rounded-[10px] border border-border p-3">
              <summary
                className={`flex list-none items-center justify-between text-xs font-medium [&::-webkit-details-marker]:hidden`}
              >
                <FormattedMessage {...D$.advanced} />
                <ChevronDownIcon
                  aria-hidden="true"
                  className="size-4 -rotate-90 text-muted-foreground transition-transform duration-200 group-open/advanced:rotate-0 motion-reduce:transition-none"
                />
              </summary>
              <div className="mt-3 space-y-3">
                <p className="text-xs text-muted-foreground">
                  <FormattedMessage
                    id="settings.agents.compatDescription"
                    defaultMessage="Adjust the request format to match your provider."
                  />
                </p>
                <div className="grid grid-cols-1 gap-3.5 sm:grid-cols-2">
                  <CompatibilitySelect
                    label={intl.formatMessage({
                      id: `settings.agents.compatInstructionRole`,
                      defaultMessage: `Instruction role`,
                      description: `Chat message role used for system instructions`,
                    })}
                    value={state5.supportsDeveloperRole}
                    options={[
                      [
                        false,
                        intl.formatMessage({
                          id: `settings.agents.compatRoleSystem`,
                          defaultMessage: `System`,
                          description: `The system chat message role`,
                        }),
                      ],
                      [
                        true,
                        intl.formatMessage({
                          id: `settings.agents.compatRoleDeveloper`,
                          defaultMessage: `Developer`,
                          description: `The developer chat message role`,
                        }),
                      ],
                    ]}
                    onChange={(event) =>
                      setState5({
                        ...state5,
                        supportsDeveloperRole: event,
                      })
                    }
                  />
                  <CompatibilitySelect
                    label={intl.formatMessage({
                      id: `settings.agents.compatThinkingFormat`,
                      defaultMessage: `Thinking format`,
                    })}
                    value={state5.thinkingFormat}
                    options={[
                      [`openai`, `OpenAI (reasoning_effort)`],
                      [`qwen`, `Qwen (enable_thinking)`],
                      [`qwen-chat-template`, `Qwen (chat_template_kwargs)`],
                      [`deepseek`, `DeepSeek`],
                      [`openrouter`, `OpenRouter`],
                      [`together`, `Together`],
                      [`zai`, `Z.AI`],
                      [`baseten`, `Baseten`],
                      [`chat-template`, `Chat template`],
                      [`string-thinking`, `String thinking`],
                      [`ant-ling`, `Ant Ling`],
                    ]}
                    onChange={(event) =>
                      setState5({
                        ...state5,
                        thinkingFormat: event,
                      })
                    }
                  />
                  <CompatibilitySelect
                    label={intl.formatMessage({
                      id: `settings.agents.compatMaxTokensField`,
                      defaultMessage: `Output token parameter`,
                    })}
                    value={state5.maxTokensField}
                    options={[
                      [`max_tokens`, `max_tokens`],
                      [`max_completion_tokens`, `max_completion_tokens`],
                    ]}
                    onChange={(event) =>
                      setState5({
                        ...state5,
                        maxTokensField: event,
                      })
                    }
                  />
                  {[
                    [
                      `supportsReasoningEffort`,
                      intl.formatMessage({
                        id: `settings.agents.compatSupportsReasoningEffort`,
                        defaultMessage: `Send reasoning_effort`,
                        description: `reasoning_effort is a request parameter`,
                      }),
                    ],
                    [
                      `supportsStore`,
                      intl.formatMessage({
                        id: `settings.agents.compatSupportsStore`,
                        defaultMessage: `Send store`,
                        description: `store is a request parameter`,
                      }),
                    ],
                    [
                      `supportsUsageInStreaming`,
                      intl.formatMessage({
                        id: `settings.agents.compatSupportsUsageInStreaming`,
                        defaultMessage: `Request streaming usage`,
                      }),
                    ],
                    [
                      `supportsStrictMode`,
                      intl.formatMessage({
                        id: `settings.agents.compatSupportsStrictMode`,
                        defaultMessage: `Send strict tool schemas`,
                      }),
                    ],
                  ].map(([value2, value3]) => (
                    <CompatibilitySelect
                      label={value3}
                      value={state5[value2]}
                      options={[
                        [
                          true,
                          intl.formatMessage({
                            id: `settings.agents.compatYes`,
                            defaultMessage: `Yes`,
                          }),
                        ],
                        [
                          false,
                          intl.formatMessage({
                            id: `settings.agents.compatNo`,
                            defaultMessage: `No`,
                          }),
                        ],
                      ]}
                      onChange={(event) =>
                        setState5({
                          ...state5,
                          [value2]: event,
                        })
                      }
                      key={value2}
                    />
                  ))}
                </div>
                <p className="text-xs text-muted-foreground">
                  <FormattedMessage
                    id="settings.agents.compatAutomaticHint"
                    defaultMessage="Automatic uses provider defaults."
                  />
                </p>
              </div>
            </details>
          )}
          <div className="flex items-center gap-2 pt-1">
            <button
              type="button"
              className={F$}
              disabled={!value}
              onClick={() => {
                handleAction2();
              }}
            >
              {state6 ? (
                <LoaderCircleIcon className="size-3.5 animate-spin" />
              ) : custom ? (
                <FormattedMessage
                  id="settings.agents.customProviderSaveChanges"
                  defaultMessage="Save changes"
                />
              ) : (
                <FormattedMessage id="settings.agents.customProviderAdd" defaultMessage="Add provider" />
              )}
            </button>
            {custom && (
              <button
                type="button"
                className={classNames(I$, `text-destructive`)}
                disabled={state6 || state7}
                onClick={() => {
                  handleAction3();
                }}
              >
                {state7 ? (
                  <LoaderCircleIcon className="size-3.5 animate-spin" />
                ) : (
                  <jsxRuntime.Fragment>
                    <TrashIcon className="size-3.5" />
                    <FormattedMessage
                      id="settings.agents.customProviderRemove"
                      defaultMessage="Remove"
                    />
                  </jsxRuntime.Fragment>
                )}
              </button>
            )}
          </div>
        </div>
      </SettingsBlock>
    </div>
  );
}

function AgentSettings({
  agentSettings,
  onAgentSet,
  onSetupEvent,
  open,
  hideBack = false,
  presentation = `settings`,
  onInSetupViewChange,
  goBackToPickerRef,
}) {
  let intl = useIntl(),
    handleAction = (arg1, value17 = arg1.apiKey ? `save-credentials` : `change-login-method`) =>
      x6r(
        onSetupEvent,
        {
          agentType: arg1.agentType,
          provider: arg1.provider,
          loginType: arg1.loginType,
          operation: value17,
        },
        () => onAgentSet(arg1),
      ),
    [state, setState] = React.useState({
      kind: `picker`,
    }),
    [state2, setState2] = React.useState(false),
    ref = React.useRef(void 0),
    callback = React.useCallback(() => {
      clearTimeout(ref.current);
      setState2(false);
      setState({
        kind: `picker`,
      });
    }, []),
    callback2 = React.useCallback(
      (arg1) => {
        clearTimeout(ref.current);
        presentation === `onboarding`
          ? setState(arg1)
          : (setState2(true),
            (ref.current = setTimeout(() => {
              setState2(false);
              setState(arg1);
            }, 160)));
      },
      [presentation],
    );
  React.useEffect(() => () => clearTimeout(ref.current), []);
  React.useEffect(() => {
    if (goBackToPickerRef)
      return (
        (goBackToPickerRef.current = callback),
        () => {
          goBackToPickerRef.current = void 0;
        }
      );
  }, [callback, goBackToPickerRef]);
  React.useEffect(() => {
    onInSetupViewChange?.(state.kind !== `picker`);
  }, [onInSetupViewChange, state]);
  React.useEffect(() => {
    open && callback();
  }, [callback, open]);
  let { agentConfig } = React.useSyncExternalStore(agentSettings.subscribe, () =>
      agentSettings.getSnapshot(),
    ),
    syncExternalStore = React.useSyncExternalStore(agentSettings.statusManager.subscribe, () =>
      agentSettings.statusManager.getSnapshot(`claude`),
    ),
    syncExternalStore2 = React.useSyncExternalStore(agentSettings.statusManager.subscribe, () =>
      agentSettings.statusManager.getSnapshot(`codex`),
    ),
    result = on(agentConfig.claude.loginType),
    result2 = on(agentConfig.codex.loginType),
    callback3 = React.useCallback(() => {
      let items = [];
      result && items.push(agentSettings.statusManager.check(`claude`));
      result2 && items.push(agentSettings.statusManager.check(`codex`));
      items.length > 0 && Promise.all(items);
    }, [agentSettings, result, result2]);
  React.useEffect(() => {
    callback3();
  }, [callback3]);
  let [state3, setState3] = React.useState(agentConfig.claude.loginType),
    [state4, setState4] = React.useState(agentConfig.codex.loginType),
    [state5, setState5] = React.useState(``),
    [saving, setSaving] = React.useState(false),
    [state6, setState6] = React.useState(``),
    [saving2, setSaving2] = React.useState(false),
    [state7, setState7] = React.useState(``),
    [saving3, setSaving3] = React.useState(false),
    [state8, setState8] = React.useState(``),
    [saving4, setSaving4] = React.useState(false),
    [state9, setState9] = React.useState({});
  React.useEffect(() => {
    setState3(agentConfig.claude.loginType);
  }, [agentConfig.claude.loginType]);
  React.useEffect(() => {
    agentConfig.claude.apiKeyStored && (setSaving(false), setState5(``));
  }, [agentConfig.claude.apiKeyStored]);
  React.useEffect(() => {
    agentConfig.codex.loginType && setState4(agentConfig.codex.loginType);
  }, [agentConfig.codex.loginType]);
  React.useEffect(() => {
    agentConfig.codex.apiKeyStored && (setSaving2(false), setState6(``));
  }, [agentConfig.codex.apiKeyStored]);
  React.useEffect(() => {
    agentConfig.cursor?.apiKeyStored && (setSaving3(false), setState7(``));
  }, [agentConfig.cursor]);
  let handleValueChange = async (arg1) => {
      let value17 = arg1;
      setState3(value17);
      N$(`claude`);
      await handleAction({
        agentType: `claude`,
        loginType: value17,
      });
    },
    handleValueChange2 = async (arg1) => {
      let value17 = arg1;
      setState4(value17);
      N$(`codex`);
      await handleAction({
        agentType: `codex`,
        loginType: value17,
      });
    },
    handleSave = async () => {
      if (state5.trim()) {
        setSaving(true);
        try {
          await handleAction({
            agentType: `claude`,
            loginType: `api-key`,
            apiKey: state5.trim(),
          });
          setState5(``);
          refresh();
        } finally {
          setSaving(false);
        }
      }
    },
    handleClear = async () => {
      setSaving(true);
      try {
        await handleAction(
          {
            agentType: `claude`,
            loginType: `api-key`,
          },
          `clear-credentials`,
        );
        setState5(``);
        refresh();
      } finally {
        setSaving(false);
      }
    },
    handleSave2 = async () => {
      if (state6.trim()) {
        setSaving2(true);
        try {
          await handleAction({
            agentType: `codex`,
            loginType: `api-key`,
            apiKey: state6.trim(),
          });
          setState6(``);
          refresh2();
        } finally {
          setSaving2(false);
        }
      }
    },
    handleClear2 = async () => {
      setSaving2(true);
      try {
        await handleAction(
          {
            agentType: `codex`,
            loginType: `api-key`,
          },
          `clear-credentials`,
        );
        setState6(``);
        refresh2();
      } finally {
        setSaving2(false);
      }
    },
    handleSave3 = async () => {
      if (state7.trim()) {
        setSaving3(true);
        try {
          await handleAction({
            agentType: `cursor`,
            loginType: `api-key`,
            apiKey: state7.trim(),
          });
          setState7(``);
          refresh3();
        } catch (error) {
          Qj.error(error instanceof Error ? error.message : String(error));
        } finally {
          setSaving3(false);
        }
      }
    },
    handleClear3 = async () => {
      setSaving3(true);
      try {
        await handleAction(
          {
            agentType: `cursor`,
            loginType: `api-key`,
          },
          `clear-credentials`,
        );
        setState7(``);
        refresh3();
      } finally {
        setSaving3(false);
      }
    },
    handleAction2 = async (arg1) => {
      if (state8.trim()) {
        setSaving4(true);
        try {
          await handleAction({
            agentType: `pi`,
            loginType: `api-key`,
            apiKey: state8.trim(),
            provider: arg1,
          });
          setState8(``);
        } finally {
          setSaving4(false);
        }
      }
    },
    handleAction3 = async (arg1) => {
      setSaving4(true);
      try {
        await handleAction(
          {
            agentType: `pi`,
            loginType: `api-key`,
            provider: arg1,
          },
          `clear-credentials`,
        );
        setState8(``);
      } finally {
        setSaving4(false);
      }
    },
    value =
      agentConfig.claude.loginType === `aws-bedrock` ||
      agentConfig.claude.loginType === `google-vertex` ||
      agentConfig.claude.loginType === `microsoft-foundry` ||
      agentConfig.claude.loginType === `custom`,
    value2 = result,
    value3 = result2,
    {
      result: result3,
      checkedAt,
      refresh,
      isProbeBacked,
    } = vbr(`claude`, agentConfig.claude.loginType, agentConfig.claude.apiKeyStored, onSetupEvent),
    {
      result: result4,
      checkedAt: checkedAt2,
      refresh: refresh2,
      isProbeBacked: isProbeBacked2,
    } = vbr(`codex`, agentConfig.codex.loginType, agentConfig.codex.apiKeyStored, onSetupEvent),
    {
      result: result5,
      checkedAt: checkedAt3,
      refresh: refresh3,
      isProbeBacked: isProbeBacked3,
    } = vbr(
      `cursor`,
      agentConfig.cursor?.loginType,
      !!agentConfig.cursor?.apiKeyStored,
      onSetupEvent,
      agentConfig.cursor?.useHttp1 ? `http1` : void 0,
    ),
    options = {
      claude: result3?.status,
      codex: result4?.status,
      cursor: result5?.status,
      pi: void 0,
    },
    result6 = Object.fromEntries(agentConfig.pi.map((item) => [item.provider, item.apiKeyStored])),
    value4 = state.kind === `setup` ? state.provider : void 0,
    value5 = value4 ? !!result6[value4] : false,
    value6 = value4 ? O$[value4] : void 0,
    options2 = {
      ...(agentConfig.claude.loginType === `oauth`
        ? {
            claude: agentConfig.claude.apiKeyStored,
          }
        : {}),
      ...(agentConfig.codex.loginType === `oauth`
        ? {
            codex: agentConfig.codex.apiKeyStored,
          }
        : {}),
    },
    value7 = agentConfig.codex.loginType === `oauth` && agentConfig.codex.apiKeyStored,
    value8 = !!result6[`github-copilot`],
    handleAction4 = async () => {
      setState4(`oauth`);
      value7
        ? callback2({
            kind: `setup`,
            agent: `codex`,
          })
        : (N$(`codex`),
          await handleAction({
            agentType: `codex`,
            loginType: `oauth`,
          }),
          callback2({
            kind: `setup`,
            agent: `codex`,
            autoStartOAuth: true,
          }));
    },
    handleSignInWithCopilot = () => {
      callback2(
        value8
          ? {
              kind: `setup`,
              agent: `pi`,
              provider: `github-copilot`,
            }
          : {
              kind: `setup`,
              agent: `pi`,
              provider: `github-copilot`,
              autoStartOAuth: true,
            },
      );
    };
  if (state.kind === `picker`) {
    let value17 = presentation === `onboarding` ? AgentsSetup : ProviderPicker;
    return (
      <div
        className={classNames(
          `flex-1 min-h-0`,
          state2
            ? `animate-out fade-out slide-out-to-bottom-2 duration-150 fill-mode-forwards`
            : `animate-in fade-in duration-200`,
        )}
      >
        {jsxRuntime.jsx(value17, {
          agents: A$ ? nbr : k$,
          agentLoginTypes: {
            claude: agentConfig.claude.loginType,
            codex: agentConfig.codex.loginType,
            cursor: agentConfig.cursor?.loginType,
          },
          probes: options,
          piProviderApiKeyStored: result6,
          agentOAuthConnected: options2,
          customProviders: agentConfig.pi.filter((item) => item.custom),
          onSetup: (event, arg2) =>
            callback2({
              kind: `setup`,
              agent: event,
              provider: arg2,
            }),
          onSetupCustom: (event) =>
            callback2({
              kind: `custom-setup`,
              providerId: event,
            }),
          onSignInWithChatGPT: () => {
            handleAction4().catch((error) => {
              Qj.error(error instanceof Error ? error.message : String(error));
            });
          },
          onSignInWithCopilot: handleSignInWithCopilot,
        })}
      </div>
    );
  }
  if (state.kind === `custom-setup`) {
    let value17 = state.providerId
      ? agentConfig.pi.find((item) => item.custom?.id === state.providerId)
      : void 0;
    return (
      <CustomProviderForm
        entry={value17}
        onBack={hideBack ? void 0 : callback}
        onDone={callback}
        onSetupEvent={onSetupEvent}
        key={state.providerId ?? `new`}
      />
    );
  }
  let options3 = {
      claude: {
        shouldShowServiceStatus: value2,
        serviceStatus: syncExternalStore,
        statusPageUrl: `https://status.claude.com`,
      },
      codex: {
        shouldShowServiceStatus: value3,
        serviceStatus: syncExternalStore2,
        statusPageUrl: `https://status.openai.com`,
      },
      cursor: {
        shouldShowServiceStatus: false,
        serviceStatus: void 0,
        statusPageUrl: `https://status.cursor.com`,
      },
      pi: {
        shouldShowServiceStatus: false,
        serviceStatus: void 0,
        statusPageUrl: ``,
      },
    },
    options4 = {
      claude: {
        status: result3?.status,
        checkedAt,
        onRefresh: refresh,
        isProbeBacked,
      },
      codex: {
        status: result4?.status,
        checkedAt: checkedAt2,
        onRefresh: refresh2,
        isProbeBacked: isProbeBacked2,
      },
      cursor: {
        status: result5?.status,
        checkedAt: checkedAt3,
        onRefresh: refresh3,
        isProbeBacked: isProbeBacked3,
      },
      pi: {
        status: void 0,
        checkedAt: void 0,
        onRefresh: void 0,
        isProbeBacked: false,
      },
    },
    value9 = options3[state.agent],
    value10 = options4[state.agent],
    value11 = value4 ? agentConfig.pi.find((item) => item.provider === value4) : void 0,
    value12 =
      state.agent === `pi` ? (
        <ConnectionStatus
          status={value5 ? `connected` : `not-connected`}
          connectedLabel={sbr(state.provider)}
          large
        />
      ) : options2[state.agent] === void 0 ? (
        <ConnectionCheck {...value10} />
      ) : (
        <ConnectionStatus
          status={options2[state.agent] ? `connected` : `not-connected`}
          connectedLabel={D$.signedIn}
          large
        />
      ),
    value13 = null,
    value14 = null,
    value15;
  if (state.agent === `claude`) {
    if (
      ((value13 =
        state3 === `oauth` ? (
          <SettingsContent>
            <FormattedMessage
              id="settings.agents.claudeOAuthGetStarted"
              defaultMessage="Use your Claude Pro or Max subscription. Sign in below and your models will show up in the model picker."
            />
          </SettingsContent>
        ) : (
          <jsxRuntime.Fragment>
            <SettingsContent>
              <FormattedMessage
                id="settings.agents.claudeGetStarted"
                defaultMessage="{productName} connects to the Claude Code CLI on your system."
                values={{
                  productName: platform.productName,
                }}
              />
            </SettingsContent>
            <HelpLink href="https://code.claude.com/docs/en/quickstart">
              <FormattedMessage
                id="settings.agents.claudeInstall"
                defaultMessage="Install Claude Code and log in"
              />
            </HelpLink>
            {platform.isElectronWindows && (
              <p className="text-xs text-muted-foreground">
                <FormattedMessage
                  id="settings.agents.claudeInstallWindows"
                  defaultMessage="On Windows, install natively — not in WSL."
                />
              </p>
            )}
          </jsxRuntime.Fragment>
        )),
      (value14 = (
        <jsxRuntime.Fragment>
          <ProviderMode
            idPrefix="claude-auth"
            value={state3}
            onValueChange={handleValueChange}
            options={Dbr}
          />
          {state3 === `api-key` && (
            <div className="pt-3 animate-in fade-in slide-in-from-top-1 duration-200">
              <ApiKeyField
                label={intl.formatMessage(D$.apiKey)}
                helpHref="https://console.anthropic.com/settings/keys"
                helpLabel="Anthropic Console"
                placeholder="sk-ant-..."
                stored={agentConfig.claude.apiKeyStored}
                keyHint={agentConfig.claude.apiKeyHint}
                saving={saving}
                value={state5}
                onChange={setState5}
                onSave={handleSave}
                onClear={handleClear}
              />
            </div>
          )}
          {state3 === `oauth` && (
            <div className="pt-3 animate-in fade-in slide-in-from-top-1 duration-200">
              <ProviderLogin
                provider="anthropic"
                agentType="claude"
                onSetupEvent={onSetupEvent}
                connected={agentConfig.claude.loginType === `oauth` && agentConfig.claude.apiKeyStored}
                signInLabel={intl.formatMessage({
                  id: `settings.agents.claudeSignIn`,
                  defaultMessage: `Sign in with Claude`,
                })}
                connectedText={intl.formatMessage({
                  id: `settings.agents.claudeSignedIn`,
                  defaultMessage: `You're signed in with your Claude account.`,
                })}
              />
            </div>
          )}
        </jsxRuntime.Fragment>
      )),
      agentConfig.claude.loginType && state3 !== `oauth`)
    ) {
      let result7 = (
        <a
          href="https://code.claude.com/docs/en/settings"
          target="_blank"
          rel="noopener noreferrer"
          className="font-mono text-foreground/70 underline-offset-2 hover:underline"
        >{`settings.json`}</a>
      );
      value15 = value ? (
        <FormattedMessage
          id="settings.agents.claudeThirdPartyVariables"
          defaultMessage="Set model ID and additional variables in {file}."
          description="file is a link with a config file name"
          values={{
            file: result7,
          }}
        />
      ) : (
        <FormattedMessage
          id="settings.agents.additionalVariables"
          defaultMessage="You can set additional variables in {file}."
          description="file is a link with a config file name"
          values={{
            file: result7,
          }}
        />
      );
    }
  } else if (state.agent === `codex`)
    ((value13 =
      state4 === `oauth` ? (
        <SettingsContent>
          <FormattedMessage
            id="settings.agents.codexOAuthGetStarted"
            defaultMessage="Use your ChatGPT Plus or Pro subscription. Sign in below and your models will show up in the model picker."
          />
        </SettingsContent>
      ) : (
        <jsxRuntime.Fragment>
          <SettingsContent>
            <FormattedMessage
              id="settings.agents.codexGetStarted"
              defaultMessage="{productName} connects to the OpenAI Codex CLI on your system."
              values={{
                productName: platform.productName,
              }}
            />
          </SettingsContent>
          <HelpLink href="https://developers.openai.com/codex/quickstart">
            <FormattedMessage
              id="settings.agents.codexInstall"
              defaultMessage="Install OpenAI Codex and log in"
            />
          </HelpLink>
        </jsxRuntime.Fragment>
      )),
      (value14 = (
        <jsxRuntime.Fragment>
          <ProviderMode
            idPrefix="codex-auth"
            value={state4}
            onValueChange={handleValueChange2}
            options={Obr}
          />
          {state4 === `api-key` && (
            <div className="pt-3 animate-in fade-in slide-in-from-top-1 duration-200">
              <ApiKeyField
                label={intl.formatMessage(D$.apiKey)}
                helpHref="https://platform.openai.com/settings/organization/api-keys"
                helpLabel="OpenAI Dashboard"
                placeholder="sk-proj-..."
                stored={agentConfig.codex.apiKeyStored}
                keyHint={agentConfig.codex.apiKeyHint}
                saving={saving2}
                value={state6}
                onChange={setState6}
                onSave={handleSave2}
                onClear={handleClear2}
              />
            </div>
          )}
          {state4 === `oauth` && (
            <div className="pt-3 animate-in fade-in slide-in-from-top-1 duration-200">
              <ProviderLogin
                provider="openai-codex"
                agentType="codex"
                onSetupEvent={onSetupEvent}
                connected={agentConfig.codex.loginType === `oauth` && agentConfig.codex.apiKeyStored}
                signInLabel={intl.formatMessage({
                  id: `settings.agents.signInWithChatGPT`,
                  defaultMessage: `Sign in with ChatGPT`,
                })}
                connectedText={intl.formatMessage({
                  id: `settings.agents.codexSignedIn`,
                  defaultMessage: `You're signed in with your ChatGPT account.`,
                })}
                autoStart={state.autoStartOAuth}
              />
            </div>
          )}
        </jsxRuntime.Fragment>
      )),
      agentConfig.codex.loginType &&
        state4 !== `oauth` &&
        (value15 = (
          <FormattedMessage
            id="settings.agents.additionalVariables"
            defaultMessage="You can set additional variables in {file}."
            description="file is a link with a config file name"
            values={{
              file: (
                <a
                  href="https://developers.openai.com/codex/config-basic"
                  target="_blank"
                  rel="noopener noreferrer"
                  className="font-mono text-foreground/70 underline-offset-2 hover:underline"
                >{`config.toml`}</a>
              ),
            }}
          />
        )));
  else if (state.agent === `cursor`)
    ((value13 = (
      <jsxRuntime.Fragment>
        <SettingsContent>
          <FormattedMessage
            id="settings.agents.cursorGetStarted"
            defaultMessage="Create an API key from the Integrations tab of your Cursor dashboard, then paste it below."
          />
        </SettingsContent>
        <HelpLink href="https://cursor.com/dashboard?tab=integrations">
          <FormattedMessage
            id="settings.agents.cursorGenerateKey"
            defaultMessage="Generate a Cursor API key"
          />
        </HelpLink>
      </jsxRuntime.Fragment>
    )),
      (value14 = (
        <ApiKeyField
          label={intl.formatMessage({
            id: `settings.agents.cursorApiKey`,
            defaultMessage: `Cursor API key`,
          })}
          placeholder="crsr_..."
          stored={!!agentConfig.cursor?.apiKeyStored}
          keyHint={agentConfig.cursor?.apiKeyHint}
          saving={saving3}
          value={state7}
          onChange={setState7}
          onSave={handleSave3}
          onClear={handleClear3}
        />
      )));
  else if (state.agent === `pi` && state.provider && value6) {
    let provider = state.provider,
      value17 = value6,
      apiKey = value17.apiKey,
      value18 = A$ ? void 0 : value17.oauth,
      value19 = apiKey != null && value18 != null,
      value20 = value5 ? value11?.loginType : void 0,
      value21 = value5 && value11?.loginType === `oauth`,
      value22 = value5 && value11?.loginType !== `oauth`,
      text = `oauth`;
    value18 == null
      ? (text = `api-key`)
      : apiKey != null && (text = state9[provider] ?? value20 ?? `oauth`);
    text === `oauth` && value18 != null
      ? ((value13 = (
          <SettingsContent>
            <FormattedMessage
              {...value18.instruction}
              values={{
                productName: platform.productName,
              }}
            />
          </SettingsContent>
        )),
        (value14 = (
          <ProviderLogin
            provider={provider}
            agentType="pi"
            onSetupEvent={onSetupEvent}
            connected={value21}
            signInLabel={intl.formatMessage(
              {
                id: `settings.agents.signInTo`,
                defaultMessage: `Sign in to {provider}`,
              },
              {
                provider: value17.title,
              },
            )}
            connectedText={intl.formatMessage(
              {
                id: `settings.agents.piSignedIn`,
                defaultMessage: `You're signed in to {provider}.`,
              },
              {
                provider: value17.title,
              },
            )}
            autoStart={state.autoStartOAuth}
            enterpriseDomainField={value18.enterpriseDomainField}
          />
        )))
      : apiKey != null &&
        ((value13 = (
          <jsxRuntime.Fragment>
            <SettingsContent>
              <FormattedMessage {...apiKey.instruction} />
            </SettingsContent>
            <HelpLink href={apiKey.url}>
              <FormattedMessage
                id="settings.agents.piGenerateKey"
                defaultMessage="Generate {provider} key"
                values={{
                  provider: value17.title,
                }}
              />
            </HelpLink>
          </jsxRuntime.Fragment>
        )),
        (value14 = (
          <ApiKeyField
            label={intl.formatMessage(
              {
                id: `settings.agents.piApiKey`,
                defaultMessage: `{provider} API key`,
              },
              {
                provider: value17.title,
              },
            )}
            placeholder="sk-..."
            stored={value22}
            keyHint={value11?.apiKeyHint}
            saving={saving4}
            value={state8}
            onChange={setState8}
            onSave={() => handleAction2(provider)}
            onClear={() => handleAction3(provider)}
          />
        )));
    value19 &&
      (value14 = (
        <div className="space-y-3">
          <ProviderMode
            idPrefix={`${provider}-auth`}
            value={text}
            onValueChange={(event) =>
              setState9((arg1) => ({
                ...arg1,
                [provider]: event,
              }))
            }
            options={[
              {
                value: `oauth`,
                label:
                  value18.label ??
                  intl.formatMessage(
                    {
                      id: `settings.agents.signInTo`,
                      defaultMessage: `Sign in to {provider}`,
                    },
                    {
                      provider: value17.title,
                    },
                  ),
              },
              {
                value: `api-key`,
                label: D$.apiKey,
              },
            ]}
          />
          <div className="border-t border-border/70 pt-3 animate-in fade-in slide-in-from-top-1 duration-200">
            {value14}
          </div>
        </div>
      ));
  }
  let value16 = state.agent === `claude` || state.agent === `codex`;
  return (
    <div className="flex flex-col pb-12 animate-in fade-in duration-200">
      <ProviderSetup
        agentType={state.agent}
        provider={state.provider}
        onBack={hideBack ? void 0 : callback}
        statusSlot={value12}
      />
      {value9.shouldShowServiceStatus && (
        <ProviderOutage
          snapshot={value9.serviceStatus}
          statusPageUrl={value9.statusPageUrl}
          onRefresh={() => {
            agentSettings.statusManager.check(state.agent, {
              force: true,
            });
          }}
        />
      )}
      <SettingsBlock
        title={intl.formatMessage({
          id: `settings.agents.getStarted`,
          defaultMessage: `Get started`,
        })}
      >
        {value13}
      </SettingsBlock>
      <SettingsBlock
        title={intl.formatMessage({
          id: `settings.agents.authentication`,
          defaultMessage: `Authentication`,
        })}
        className={value16 ? `gap-2.5` : void 0}
      >
        {value14}
      </SettingsBlock>
      {state.agent === `claude` && (
        <SettingsBlock title={intl.formatMessage(D$.agentSettings)} className="gap-2.5">
          <SettingsFields>
            <ExecutablePath executablePath={agentConfig.claude.executablePath} />
          </SettingsFields>
        </SettingsBlock>
      )}
      {state.agent === `cursor` && agentConfig.cursor && (
        <SettingsBlock title={intl.formatMessage(D$.agentSettings)} className="gap-2.5">
          <SettingsFields>
            <HttpVersionToggle useHttp1={agentConfig.cursor.useHttp1} />
          </SettingsFields>
        </SettingsBlock>
      )}
      {value15 && (
        <div className="flex items-start gap-1.5 pt-4">
          <InfoIcon className="mt-[1.5px] size-[13px] shrink-0 text-muted-foreground/70" />
          <p className="text-xs text-muted-foreground">{value15}</p>
        </div>
      )}
    </div>
  );
}

export { AgentSettings };
