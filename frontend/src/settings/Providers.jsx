import {
  $t,
  ArrowLeftIcon,
  Button,
  CheckIcon,
  ChevronDownIcon,
  ChevronRightIcon,
  ExternalLinkIcon,
  FormattedMessage,
  Input,
  IpcSingleton,
  LinkIcon,
  LoaderCircleIcon,
  LogOutIcon,
  PlusIcon,
  ProviderGlyph1,
  ProviderGlyph14,
  ProviderGlyph2,
  ProviderGlyph4,
  RadioGroup,
  RadioGroupItem,
  React,
  RefreshCwIcon,
  ServerIcon,
  Tooltip,
  TriangleAlertIcon,
  classNames,
  defineMessages,
  jsxRuntime,
  pH,
  platform,
  useIntl,
  w$,
} from "../runtime.js";

function AgentProviderRow({ item, isActive, onClick }) {
  return (
    <button
      type="button"
      onClick={onClick}
      title={item.label}
      aria-label={item.label}
      aria-current={isActive ? `page` : void 0}
      className={classNames(
        `relative flex h-9 w-full shrink-0 items-center justify-center gap-2.5 rounded-[7px] text-left text-[13px] font-normal transition-colors sm:justify-start sm:px-3`,
        isActive
          ? `bg-foreground/[0.06] text-foreground`
          : `text-muted-foreground hover:bg-foreground/[0.06] hover:text-foreground`,
      )}
    >
      <item.icon className="size-3.5 shrink-0" />
      <span className="hidden min-w-0 flex-1 truncate sm:inline">{item.label}</span>
      {item.showBadge && (
        <span className="absolute top-1.5 right-1.5 flex size-2 shrink-0 sm:relative sm:top-auto sm:right-auto">
          <span className="absolute inline-flex h-full w-full animate-ping rounded-full bg-amber-400 opacity-75" />
          <span className="relative inline-flex size-2 rounded-full bg-gradient-to-br from-amber-400 to-orange-500" />
        </span>
      )}
    </button>
  );
}

var D$ = defineMessages({
  anthropicApiKeyInstruction: {
    id: `settings.agents.anthropicApiKeyInstruction`,
    defaultMessage: `Sign in to the Anthropic Console and create a key under Settings → API Keys.`,
  },
  openaiApiKeyInstruction: {
    id: `settings.agents.openaiApiKeyInstruction`,
    defaultMessage: `Sign in to the OpenAI platform and create a key on the API Keys page.`,
  },
  googleApiKeyInstruction: {
    id: `settings.agents.googleApiKeyInstruction`,
    defaultMessage: `Sign in to Google AI Studio and create a key on the API Keys page.`,
  },
  moonshotaiApiKeyInstruction: {
    id: `settings.agents.moonshotaiApiKeyInstruction`,
    defaultMessage: `Sign in to the Moonshot AI platform and create a key in the API Keys console.`,
  },
  kimiCodingApiKeyInstruction: {
    id: `settings.agents.kimiCodingApiKeyInstruction`,
    defaultMessage: `Sign in to kimi.com with a Kimi For Coding subscription and copy the API key from the coding page.`,
  },
  kimiCodingOAuthLabel: {
    id: `settings.agents.kimiCodingOAuthLabel`,
    defaultMessage: `Sign in with Kimi Code (subscription)`,
  },
  kimiCodingOAuthInstruction: {
    id: `settings.agents.kimiCodingOAuthInstruction`,
    defaultMessage: `Sign in with your Kimi account to use your Kimi Code subscription. Your browser will open — enter the code shown here to authorize {productName}.`,
  },
  deepseekApiKeyInstruction: {
    id: `settings.agents.deepseekApiKeyInstruction`,
    defaultMessage: `Sign in to the DeepSeek platform and create a key on the API Keys page.`,
  },
  openrouterApiKeyInstruction: {
    id: `settings.agents.openrouterApiKeyInstruction`,
    defaultMessage: `Sign in to OpenRouter and create a key under Settings → Keys.`,
  },
  openrouterOAuthLabel: {
    id: `settings.agents.openrouterOAuthLabel`,
    defaultMessage: `Sign in with OpenRouter`,
  },
  openrouterOAuthInstruction: {
    id: `settings.agents.openrouterOAuthInstruction`,
    defaultMessage: `Sign in to OpenRouter in your browser to connect your account to {productName}. Usage is billed to your OpenRouter credits.`,
  },
  subqApiKeyInstruction: {
    id: `settings.agents.subqApiKeyInstruction`,
    defaultMessage: `Sign in to the SubQ console and create an API key. SubQ Savant is in early access and has to be enabled for your organization.`,
  },
  fireworksApiKeyInstruction: {
    id: `settings.agents.fireworksApiKeyInstruction`,
    defaultMessage: `Sign in to the Fireworks AI dashboard and create a key under Settings → API Keys.`,
  },
  togetherApiKeyInstruction: {
    id: `settings.agents.togetherApiKeyInstruction`,
    defaultMessage: `Sign in to Together AI and create a key under Settings → API Keys.`,
  },
  opencodeApiKeyInstruction: {
    id: `settings.agents.opencodeApiKeyInstruction`,
    defaultMessage: `Sign in to OpenCode Zen, add billing details, and copy your API key.`,
  },
  opencodeGoApiKeyInstruction: {
    id: `settings.agents.opencodeGoApiKeyInstruction`,
    defaultMessage: `Sign in to OpenCode Zen, subscribe to the Go plan, and copy your API key.`,
  },
  xaiApiKeyInstruction: {
    id: `settings.agents.xaiApiKeyInstruction`,
    defaultMessage: `Sign in to the xAI console and create an API key.`,
  },
  xaiOAuthLabel: {
    id: `settings.agents.xaiOAuthLabel`,
    defaultMessage: `Sign in with SuperGrok or X Premium`,
  },
  xaiOAuthInstruction: {
    id: `settings.agents.xaiOAuthInstruction`,
    defaultMessage: `Sign in with your xAI account to use your SuperGrok or X Premium subscription. Your browser will open — enter the code shown here to authorize {productName}.`,
  },
  zaiApiKeyInstruction: {
    id: `settings.agents.zaiApiKeyInstruction`,
    defaultMessage: `Sign in to Z.AI and create a key on the API Keys page.`,
  },
  githubCopilotOAuthInstruction: {
    id: `settings.agents.githubCopilotOAuthInstruction`,
    defaultMessage: `Sign in with your GitHub account to use your Copilot subscription. Your browser will open github.com — enter the code shown here to authorize {productName}.`,
  },
  githubEnterpriseLabel: {
    id: `settings.agents.githubEnterpriseLabel`,
    defaultMessage: `Use GitHub Enterprise (optional)`,
  },
  githubEnterpriseHint: {
    id: `settings.agents.githubEnterpriseHint`,
    defaultMessage: `Leave blank to use github.com.`,
  },
  metaApiKeyInstruction: {
    id: `settings.agents.metaApiKeyInstruction`,
    defaultMessage: `Sign in to the Meta Model API dashboard and create a key on the API Keys tab.`,
  },
  metaOAuthLabel: {
    id: `settings.agents.metaOAuthLabel`,
    defaultMessage: `Sign in with Meta (Muse subscription)`,
  },
  metaOAuthInstruction: {
    id: `settings.agents.metaOAuthInstruction`,
    defaultMessage: `Sign in with your Meta account to use your Muse subscription. Your browser will open — enter the code shown here to authorize {productName}.`,
  },
  modelsExample: {
    id: `settings.agents.modelsExample`,
    defaultMessage: `e.g. {models}`,
    description: `Example models of a provider; models is a list of names`,
  },
  multipleModels: {
    id: `settings.agents.multipleModels`,
    defaultMessage: `Multiple models, e.g. {models}`,
  },
  multipleModelsWithNote: {
    id: `settings.agents.multipleModelsWithNote`,
    defaultMessage: `Multiple models*, e.g. {models}`,
    description: `The asterisk refers to the footnote saying not every model of the provider is supported`,
  },
  andOtherModels: {
    id: `settings.agents.andOtherModels`,
    defaultMessage: `{models} and other models`,
  },
  apiKey: {
    id: `settings.agents.apiKey`,
    defaultMessage: `API key`,
  },
  recommended: {
    id: `settings.agents.recommended`,
    defaultMessage: `Recommended`,
    description: `Tag on the recommended sign-in method`,
  },
  claudeAuthSubscription: {
    id: `settings.agents.claudeAuthSubscription`,
    defaultMessage: `Current Claude Code settings`,
  },
  claudeAuthSubscriptionHint: {
    id: `settings.agents.claudeAuthSubscriptionHint`,
    defaultMessage: `e.g. your Claude subscription`,
  },
  claudeAuthOAuth: {
    id: `settings.agents.claudeAuthOAuth`,
    defaultMessage: `Sign in with Claude (Pro/Max) via OAuth`,
  },
  claudeAuthOAuthHint: {
    id: `settings.agents.claudeAuthOAuthHint`,
    defaultMessage: `Extra usage fees may apply`,
  },
  claudeAuthCustom: {
    id: `settings.agents.claudeAuthCustom`,
    defaultMessage: `Custom model`,
  },
  codexAuthSubscription: {
    id: `settings.agents.codexAuthSubscription`,
    defaultMessage: `Your Codex settings`,
  },
  codexAuthSubscriptionHint: {
    id: `settings.agents.codexAuthSubscriptionHint`,
    defaultMessage: `e.g. your ChatGPT subscription`,
  },
  codexAuthOAuth: {
    id: `settings.agents.codexAuthOAuth`,
    defaultMessage: `Sign in with ChatGPT Plus/Pro`,
  },
  codexAuthOAuthHint: {
    id: `settings.agents.codexAuthOAuthHint`,
    defaultMessage: `Codex subscription`,
  },
  connected: {
    id: `settings.agents.connected`,
    defaultMessage: `Connected`,
    description: `Status of an AI provider`,
  },
  notConnected: {
    id: `settings.agents.notConnected`,
    defaultMessage: `Not connected`,
    description: `Status of an AI provider`,
  },
  signedIn: {
    id: `settings.agents.signedIn`,
    defaultMessage: `Signed in`,
    description: `Status of an AI provider`,
  },
  apiKeySet: {
    id: `settings.agents.apiKeySet`,
    defaultMessage: `API key set`,
    description: `Status of an AI provider whose API key is saved`,
  },
  configured: {
    id: `settings.agents.configured`,
    defaultMessage: `Configured`,
    description: `Status of a custom AI provider without an API key`,
  },
  save: {
    id: `settings.agents.save`,
    defaultMessage: `Save`,
  },
  clear: {
    id: `settings.agents.clear`,
    defaultMessage: `Clear`,
    description: `Button that removes a saved value`,
  },
  keyAlreadySaved: {
    id: `settings.agents.keyAlreadySaved`,
    defaultMessage: `A key is already saved — enter a new one to replace it.`,
  },
  enterPositiveTokens: {
    id: `settings.agents.enterPositiveTokens`,
    defaultMessage: `Enter a positive number of tokens.`,
  },
  advanced: {
    id: `settings.agents.advanced`,
    defaultMessage: `Advanced`,
    description: `Marks advanced settings`,
  },
  agentSettings: {
    id: `settings.agents.agentSettings`,
    defaultMessage: `Agent settings`,
  },
});
function Z6r(arg1, arg2) {
  return typeof arg2 == `string` ? arg2 : arg1.formatMessage(arg2);
}

function Q6r(arg1) {
  return arg1 % 1e3 == 0 ? `${arg1 / 1e3}k` : String(arg1);
}

function $6r(arg1, arg2) {
  if (arg2.length === 1) {
    let value = arg2[0];
    return arg1.formatMessage(
      {
        id: `settings.agents.customProviderModelContext`,
        defaultMessage: `{modelId} · {contextWindow} context`,
        description: `contextWindow is a token count such as 128k`,
      },
      {
        modelId: value.modelId,
        contextWindow: Q6r(value.contextWindow ?? 512e3),
      },
    );
  }
  return arg2.map((item) => item.modelId).join(` · `);
}

var ebr = {
  "openai-completions": `OpenAI Completions`,
  "openai-responses": `OpenAI Responses`,
  "anthropic-messages": `Anthropic Messages`,
};
var O$ = {
  anthropic: {
    ...pH.anthropic,
    apiKey: {
      url: `https://console.anthropic.com/settings/keys`,
      instruction: D$.anthropicApiKeyInstruction,
    },
  },
  openai: {
    ...pH.openai,
    apiKey: {
      url: `https://platform.openai.com/api-keys`,
      instruction: D$.openaiApiKeyInstruction,
    },
  },
  google: {
    ...pH.google,
    apiKey: {
      url: `https://aistudio.google.com/apikey`,
      instruction: D$.googleApiKeyInstruction,
    },
  },
  moonshotai: {
    ...pH.moonshotai,
    apiKey: {
      url: `https://platform.moonshot.ai/console/api-keys`,
      instruction: D$.moonshotaiApiKeyInstruction,
    },
  },
  "kimi-coding": {
    ...pH[`kimi-coding`],
    apiKey: {
      url: `https://www.kimi.com/coding`,
      instruction: D$.kimiCodingApiKeyInstruction,
    },
    oauth: {
      label: D$.kimiCodingOAuthLabel,
      instruction: D$.kimiCodingOAuthInstruction,
    },
  },
  deepseek: {
    ...pH.deepseek,
    apiKey: {
      url: `https://platform.deepseek.com/api_keys`,
      instruction: D$.deepseekApiKeyInstruction,
    },
  },
  openrouter: {
    ...pH.openrouter,
    modelsLink: `https://openrouter.ai/models`,
    apiKey: {
      url: `https://openrouter.ai/settings/keys`,
      instruction: D$.openrouterApiKeyInstruction,
    },
    oauth: {
      label: D$.openrouterOAuthLabel,
      instruction: D$.openrouterOAuthInstruction,
    },
  },
  fireworks: {
    ...pH.fireworks,
    modelsLink: `https://fireworks.ai/models`,
    apiKey: {
      url: `https://app.fireworks.ai/settings/users/api-keys`,
      instruction: D$.fireworksApiKeyInstruction,
    },
  },
  subq: {
    ...pH.subq,
    modelsLink: `https://docs.subq.ai/using-the-api/models/`,
    apiKey: {
      url: `https://console.subq.ai`,
      instruction: D$.subqApiKeyInstruction,
    },
  },
  together: {
    ...pH.together,
    modelsLink: `https://www.together.ai/models`,
    apiKey: {
      url: `https://api.together.ai/settings/api-keys`,
      instruction: D$.togetherApiKeyInstruction,
    },
  },
  opencode: {
    ...pH.opencode,
    modelsLink: `https://opencode.ai/zen`,
    apiKey: {
      url: `https://opencode.ai/zen`,
      instruction: D$.opencodeApiKeyInstruction,
    },
  },
  "opencode-go": {
    ...pH[`opencode-go`],
    modelsLink: `https://opencode.ai/docs/go/#how-it-works`,
    apiKey: {
      url: `https://opencode.ai/go`,
      instruction: D$.opencodeGoApiKeyInstruction,
    },
  },
  xai: {
    ...pH.xai,
    apiKey: {
      url: `https://console.x.ai`,
      instruction: D$.xaiApiKeyInstruction,
    },
    oauth: {
      label: D$.xaiOAuthLabel,
      instruction: D$.xaiOAuthInstruction,
    },
  },
  zai: {
    ...pH.zai,
    apiKey: {
      url: `https://z.ai/manage-apikey/apikey-list`,
      instruction: D$.zaiApiKeyInstruction,
    },
  },
  "github-copilot": {
    ...pH[`github-copilot`],
    modelsLink: `https://docs.github.com/en/copilot/reference/ai-models/supported-models`,
    oauth: {
      instruction: D$.githubCopilotOAuthInstruction,
      enterpriseDomainField: {
        label: D$.githubEnterpriseLabel,
        placeholder: `company.ghe.com`,
        hint: D$.githubEnterpriseHint,
      },
    },
  },
  meta: {
    ...pH.meta,
    apiKey: {
      url: `https://dev.meta.ai`,
      instruction: D$.metaApiKeyInstruction,
    },
    oauth: {
      label: D$.metaOAuthLabel,
      instruction: D$.metaOAuthInstruction,
    },
  },
};
var k$ = [
  {
    id: `codex`,
    title: `OpenAI ChatGPT`,
    models: `GPT 6.2 Astra · GPT 6.2 Sol · GPT 6.1 Terra · GPT 6 Luna`,
    icon: ProviderGlyph2,
  },
  {
    id: `claude`,
    title: `Anthropic Claude Code`,
    models: `Fable 5.2 · Opus 5.6 · Sonnet 5.6 · Haiku 5.5`,
    icon: ProviderGlyph1,
  },
  {
    id: `cursor`,
    title: `Cursor`,
    models: `Gemini 3.8 Flash · Grok 4.6 · Composer 2.5`,
    modelsFormat: D$.andOtherModels,
    icon: ProviderGlyph4,
  },
  {
    id: `pi`,
    provider: `xai`,
    title: O$.xai.title,
    models: `Grok 4.6 · Grok 4.5`,
    icon: O$.xai.icon,
  },
  {
    id: `pi`,
    provider: `google`,
    title: O$.google.title,
    models: `Gemini 3.7 Flash · Gemini 3.6 Flash · Gemini 3.1 Pro`,
    icon: O$.google.icon,
  },
  {
    id: `pi`,
    provider: `opencode-go`,
    title: O$[`opencode-go`].title,
    models: `DeepSeek V4 Pro · Kimi K2.7 Code`,
    modelsFormat: D$.multipleModelsWithNote,
    modelsLink: O$[`opencode-go`].modelsLink,
    icon: O$[`opencode-go`].icon,
  },
  {
    id: `pi`,
    provider: `openrouter`,
    title: O$.openrouter.title,
    models: `Claude Opus 5 · Claude Haiku 4.5 · GPT-5.5`,
    modelsFormat: D$.multipleModelsWithNote,
    modelsLink: O$.openrouter.modelsLink,
    icon: O$.openrouter.icon,
  },
  {
    id: `pi`,
    provider: `github-copilot`,
    title: O$[`github-copilot`].title,
    models: `Claude Opus 5`,
    modelsFormat: D$.multipleModelsWithNote,
    modelsLink: O$[`github-copilot`].modelsLink,
    icon: O$[`github-copilot`].icon,
  },
  {
    id: `pi`,
    provider: `meta`,
    title: O$.meta.title,
    models: `Muse Wonder · Muse Spark 1.3`,
    icon: O$.meta.icon,
  },
  {
    id: `pi`,
    provider: `moonshotai`,
    title: O$.moonshotai.title,
    models: `Kimi K2.5 · Kimi K2.6 · Kimi K2.7 Code`,
    modelsFormat: D$.modelsExample,
    icon: O$.moonshotai.icon,
  },
  {
    id: `pi`,
    provider: `kimi-coding`,
    title: O$[`kimi-coding`].title,
    models: `Kimi K3 · Kimi K2.7 Code`,
    modelsFormat: D$.modelsExample,
    icon: O$[`kimi-coding`].icon,
  },
  {
    id: `pi`,
    provider: `deepseek`,
    title: O$.deepseek.title,
    models: `DeepSeek V4 Flash · DeepSeek V4 Pro`,
    modelsFormat: D$.modelsExample,
    icon: O$.deepseek.icon,
  },
  {
    id: `pi`,
    provider: `together`,
    title: O$.together.title,
    models: `MiniMax-M3 · Qwen3 235B · Qwen3.5 397B`,
    modelsFormat: D$.modelsExample,
    modelsLink: O$.together.modelsLink,
    icon: O$.together.icon,
  },
  {
    id: `pi`,
    provider: `fireworks`,
    title: O$.fireworks.title,
    models: `Opus 4.8 · GPT-5.5 · DeepSeek V4 Pro · GLM 5.2 · GLM 5.1`,
    modelsFormat: D$.multipleModels,
    modelsLink: O$.fireworks.modelsLink,
    icon: O$.fireworks.icon,
  },
  {
    id: `pi`,
    provider: `subq`,
    title: O$.subq.title,
    models: `SubQ Savant 1.4`,
    modelsLink: O$.subq.modelsLink,
    icon: O$.subq.icon,
  },
  {
    id: `pi`,
    provider: `zai`,
    title: O$.zai.title,
    models: `GLM-5.3 Flash · GLM-5.3 · GLM-5.2`,
    modelsFormat: D$.modelsExample,
    icon: O$.zai.icon,
  },
  {
    id: `pi`,
    provider: `opencode`,
    title: O$.opencode.title,
    models: `Claude Opus 5.5 · Claude Sonnet 5.5 · Claude Haiku 5.5`,
    modelsFormat: D$.multipleModelsWithNote,
    modelsLink: O$.opencode.modelsLink,
    icon: O$.opencode.icon,
  },
];
var A$ = !platform.isElectron;
var tbr = [
  {
    id: `pi`,
    provider: `anthropic`,
    title: O$.anthropic.title,
    models: `Fable 5.2 · Opus 5.6 · Sonnet 5.6 · Haiku 5.5`,
    icon: O$.anthropic.icon,
  },
  {
    id: `pi`,
    provider: `openai`,
    title: O$.openai.title,
    models: `GPT 6 Sol · GPT 6 Luna · GPT 5.6 Terra · GPT-5.5`,
    icon: O$.openai.icon,
  },
];
var nbr = [
  ...tbr,
  ...k$.filter(
    (item) =>
      item.id === `pi` &&
      item.provider !== void 0 &&
      O$[item.provider]?.apiKey != null &&
      !$t.includes(item.provider),
  ),
];
function rbr(arg1) {
  switch (arg1) {
    case `connected`:
      return {
        dot: `bg-green-500`,
        text: `text-green-700 dark:text-green-300`,
        bg: `bg-green-50 dark:bg-green-500/10`,
        border: `border-green-200 dark:border-green-500/20`,
      };
    case `external-config`:
      return {
        dot: `bg-sky-500`,
        text: `text-sky-700 dark:text-sky-300`,
        bg: `bg-sky-50 dark:bg-sky-500/10`,
        border: `border-sky-200 dark:border-sky-500/20`,
      };
    case `checking`:
      return {
        dot: `bg-amber-500`,
        text: `text-amber-700 dark:text-amber-300`,
        bg: `bg-amber-50 dark:bg-amber-500/10`,
        border: `border-amber-200 dark:border-amber-500/20`,
      };
    case `not-connected`:
      return {
        dot: `bg-foreground/15`,
        text: `text-muted-foreground`,
        bg: `bg-background`,
        border: `border-border`,
      };
    default:
      return arg1;
  }
}

function ibr(arg1, arg2, arg3) {
  switch (arg2) {
    case `checking`:
      return arg1.formatMessage({
        id: `settings.agents.statusChecking`,
        defaultMessage: `Checking status…`,
      });
    case `connected`:
      return arg3 === `claude` || arg3 === `codex`
        ? arg1.formatMessage({
            id: `settings.agents.statusConnectedAutomatically`,
            defaultMessage: `Connected automatically`,
          })
        : arg1.formatMessage(D$.connected);
    case `not-connected`:
      return arg1.formatMessage(D$.notConnected);
    case `external-config`:
      return arg1.formatMessage({
        id: `settings.agents.statusExternalConfig`,
        defaultMessage: `External config`,
        description: `Status of an agent configured outside the app, e.g. AWS Bedrock`,
      });
    default:
      return arg2;
  }
}

var abr = `inline-flex shrink-0 items-center gap-1.5 rounded-full border px-2.5 py-1 text-xs font-medium`;
var obr = `inline-flex shrink-0 items-center gap-[7px] rounded-full border px-[11px] py-1 text-[13px] font-medium`;
function ConnectionStatus({ status, agentType, connectedLabel, large = false }) {
  let intl = useIntl(),
    result = rbr(status),
    value =
      status === `connected` && connectedLabel != null
        ? intl.formatMessage(connectedLabel)
        : ibr(intl, status, agentType);
  return (
    <span className={classNames(large ? obr : abr, result.bg, result.border, result.text)}>
      <span
        className={classNames(
          `rounded-full`,
          large ? `size-[7px]` : `size-1.5`,
          result.dot,
          status === `checking` && `animate-pulse`,
        )}
      />
      {value}
    </span>
  );
}

function sbr(arg1) {
  let value = arg1 ? O$[arg1] : void 0;
  return value?.oauth == null ? D$.apiKeySet : value.apiKey == null ? D$.signedIn : D$.connected;
}

function cbr(arg1, arg2) {
  return arg1.formatDate(arg2, {
    dateStyle: `medium`,
    timeStyle: `short`,
  });
}

function LastChecked({ timestamp }) {
  let intl = useIntl();
  return <span className="whitespace-nowrap text-muted-foreground/80">{cbr(intl, timestamp)}</span>;
}

function ConnectionCheck({ status, checkedAt, onRefresh, isProbeBacked }) {
  let intl = useIntl(),
    result = intl.formatMessage({
      id: `settings.agents.recheckConnection`,
      defaultMessage: `Re-check connection`,
    }),
    value = status === `checking`;
  return (
    <div className="flex shrink-0 items-center gap-3">
      {status !== void 0 && <ConnectionStatus status={status} large />}
      <Tooltip
        className="text-center"
        content={
          <jsxRuntime.Fragment>
            <div>{result}</div>
            {checkedAt !== void 0 && (
              <div className="text-[10px] opacity-70 mt-0.5">
                <FormattedMessage
                  id="settings.agents.lastChecked"
                  defaultMessage="Last checked {date}"
                  values={{
                    date: cbr(intl, checkedAt),
                  }}
                />
              </div>
            )}
          </jsxRuntime.Fragment>
        }
      >
        <button
          type="button"
          className="flex size-7 shrink-0 items-center justify-center rounded-lg text-foreground/70 transition-colors hover:bg-foreground/[0.05] hover:text-foreground disabled:pointer-events-none disabled:opacity-40"
          aria-label={result}
          disabled={value || !isProbeBacked}
          onClick={onRefresh}
        >
          <RefreshCwIcon className={classNames(`size-[15px]`, value && `animate-spin`)} />
        </button>
      </Tooltip>
    </div>
  );
}

var M$ = `pencil-last-agent-probe`;
var dbr = 864e5;
function fbr(arg1) {
  return (
    arg1 === `aws-bedrock` ||
    arg1 === `google-vertex` ||
    arg1 === `microsoft-foundry` ||
    arg1 === `custom`
  );
}

function pbr(arg1, arg2) {
  return arg1 === `api-key` ? `${arg1}:${arg2}` : arg1;
}

function mbr(arg1, arg2) {
  if (!arg1) return `not-connected`;
  if (fbr(arg1)) return `external-config`;
  if (arg1 === `api-key` && !arg2) return `not-connected`;
  if (arg1 === `oauth`) return arg2 ? `connected` : `not-connected`;
}

function hbr() {
  try {
    let item = localStorage.getItem(M$);
    if (!item) return {};
    let result = JSON.parse(item);
    if (typeof result != `object` || !result) return {};
    let options = {};
    for (let [value, value2] of Object.entries(result))
      if (
        typeof value2 == `object` &&
        value2 &&
        typeof value2.checkedAt == `number` &&
        typeof value2.status == `string`
      ) {
        let value3 = value2.status === `logged-out` ? `not-connected` : value2.status;
        options[value] = {
          ...value2,
          status: value3,
        };
      }
    return options;
  } catch {
    return {};
  }
}

function gbr(arg1, arg2) {
  let result = Date.now();
  try {
    let result2 = hbr();
    result2[arg1] = {
      ...arg2,
      checkedAt: result,
    };
    localStorage.setItem(M$, JSON.stringify(result2));
  } catch {}
  return result;
}

function N$(arg1) {
  try {
    let result = hbr();
    delete result[arg1];
    Object.keys(result).length === 0
      ? localStorage.removeItem(M$)
      : localStorage.setItem(M$, JSON.stringify(result));
  } catch {}
}

function _br(arg1, arg2) {
  let value = hbr()[arg1];
  return value?.configKey === arg2 && Date.now() - value.checkedAt < dbr ? value : void 0;
}

function vbr(arg1, arg2, arg3, arg4, arg5) {
  let iPC = IpcSingleton.getIPC(),
    result = pbr(arg2, arg3),
    value = result && arg5 ? `${result}:${arg5}` : result,
    result2 = mbr(arg2, arg3),
    [state, setState] = React.useState(() => (result2 === void 0 && value ? _br(arg1, value) : void 0)),
    [result3, setResult] = React.useState(() =>
      result2 === void 0
        ? state
          ? {
              status: state.status,
            }
          : void 0
        : {
            status: result2,
          },
    ),
    [checkedAt, setCheckedAt] = React.useState(() => (result2 === void 0 ? state?.checkedAt : void 0)),
    ref = React.useRef(0),
    [state2, setState2] = React.useState(0);
  React.useEffect(() => {
    let value2 = ++ref.current;
    if (result2 !== void 0) {
      setResult({
        status: result2,
      });
      setCheckedAt(void 0);
      return;
    }
    let value3 = value
      ? state?.configKey === value && Date.now() - state.checkedAt < dbr
        ? state
        : _br(arg1, value)
      : void 0;
    if (value3) {
      value3 !== state && setState(value3);
      setResult({
        status: value3.status,
      });
      setCheckedAt(value3.checkedAt);
      return;
    }
    let value4 = false;
    setResult({
      status: `checking`,
    });
    arg2 !== void 0 &&
      iPC
        .request(`agent-probe`, {
          agentType: arg1,
        })
        .then((result4) => {
          if (value4 || value2 !== ref.current) return;
          arg4?.(w$.AgentProbeFinished, {
            agentType: arg1,
            loginType: arg2,
            status: result4.status,
            requestError: false,
          });
          let result5 = gbr(arg1, {
            status: result4.status,
            configKey: value,
          });
          setState({
            status: result4.status,
            checkedAt: result5,
            configKey: value,
          });
          setResult(result4);
          setCheckedAt(result5);
        })
        .catch(() => {
          if (value4 || value2 !== ref.current) return;
          arg4?.(w$.AgentProbeFinished, {
            agentType: arg1,
            loginType: arg2,
            requestError: true,
          });
          let result4 = gbr(arg1, {
            status: `not-connected`,
            configKey: value,
          });
          setState({
            status: `not-connected`,
            checkedAt: result4,
            configKey: value,
          });
          setResult({
            status: `not-connected`,
          });
          setCheckedAt(result4);
        });
    return () => {
      value4 = true;
    };
  }, [iPC, arg1, value, result2, state, state2, arg2, arg4]);
  return {
    result: result3,
    checkedAt,
    refresh: React.useCallback(() => {
      ref.current += 1;
      N$(arg1);
      setState(void 0);
      setResult(void 0);
      setCheckedAt(void 0);
      setState2((arg12) => arg12 + 1);
    }, [arg1]),
    isProbeBacked: result2 === void 0,
  };
}

function ProviderOutage({ snapshot, statusPageUrl, onRefresh }) {
  let intl = useIntl();
  if (!snapshot || snapshot.status === `operational`) return null;
  let result = intl.formatMessage({
      id: `settings.agents.checkStatus`,
      defaultMessage: `Check status`,
    }),
    checkedAt = snapshot.checkedAt;
  return (
    <div
      className={classNames(
        `mt-6 flex items-center gap-2.5 rounded-xl border px-3.5 py-2.5 animate-in fade-in slide-in-from-top-1 duration-300`,
        snapshot.status === `outage`
          ? `border-orange-500/25 bg-orange-500/[0.07]`
          : `border-amber-500/25 bg-amber-500/[0.07]`,
      )}
    >
      <TriangleAlertIcon
        className={classNames(
          `w-3.5 h-3.5 shrink-0`,
          snapshot.status === `outage` ? `text-orange-500` : `text-amber-500`,
        )}
      />
      <span className="min-w-0 flex-1 truncate text-foreground/85 text-xs">
        {snapshot.status === `outage` ? (
          <FormattedMessage
            id="settings.agents.serviceOutage"
            defaultMessage="Outage"
            description="Provider service status"
          />
        ) : (
          <FormattedMessage
            id="settings.agents.serviceDegraded"
            defaultMessage="Degraded"
            description="Provider service status"
          />
        )}
        {` `}
        {`· `}
        {snapshot.description}
        {` `}
        <a
          href={snapshot.incidentUrl ?? statusPageUrl}
          target="_blank"
          rel="noopener noreferrer"
          className="underline underline-offset-2"
        >
          <FormattedMessage
            id="settings.agents.serviceStatusDetails"
            defaultMessage="Details"
            description="Link to the provider's incident page"
          />
        </a>
      </span>
      {checkedAt !== void 0 && <LastChecked timestamp={checkedAt} />}
      <Tooltip content={result}>
        <Button
          type="button"
          variant="ghost"
          size="icon"
          className="size-6 shrink-0 rounded-md"
          aria-label={result}
          onClick={onRefresh}
        >
          <RefreshCwIcon className="size-3" />
        </Button>
      </Tooltip>
    </div>
  );
}

function bbr(arg1, arg2, arg3) {
  let iPC = IpcSingleton.getIPC(),
    [loginState, setLoginState] = React.useState({
      phase: `idle`,
    }),
    ref = React.useRef(false);
  React.useEffect(() => {
    let handleAction = (arg12) => {
      arg12.provider === arg1 &&
        (arg12.status !== `pending` &&
          ref.current &&
          ((ref.current = false),
          arg3?.(w$.AgentSetupFinished, {
            agentType: arg2,
            provider: arg1,
            loginType: `oauth`,
            operation: `oauth-login`,
            outcome: arg12.status,
          })),
        arg12.status === `pending`
          ? setLoginState({
              phase: `waiting`,
              url: arg12.url,
              userCode: arg12.userCode,
            })
          : arg12.status === `success`
            ? setLoginState({
                phase: `success`,
              })
            : setLoginState({
                phase: `error`,
                message: arg12.message,
              }));
    };
    iPC.on(`agent-oauth-login-update`, handleAction);
    return () => iPC.off(`agent-oauth-login-update`, handleAction);
  }, [iPC, arg1, arg2, arg3]);
  let callback = React.useCallback(
      (arg12) => {
        ref.current = true;
        arg3?.(w$.AgentSetupStarted, {
          agentType: arg2,
          provider: arg1,
          loginType: `oauth`,
          operation: `oauth-login`,
        });
        setLoginState({
          phase: `waiting`,
        });
        iPC.notify(`agent-oauth-login`, {
          provider: arg1,
          enterpriseDomain: arg12?.enterpriseDomain,
        });
      },
      [iPC, arg1, arg2, arg3],
    ),
    callback2 = React.useCallback(() => {
      setLoginState({
        phase: `idle`,
      });
      iPC.notify(`agent-oauth-logout`, {
        provider: arg1,
      });
    }, [iPC, arg1]);
  return {
    loginState,
    isWaiting: loginState.phase === `waiting`,
    startLogin: callback,
    signOut: callback2,
  };
}

function OAuthCode({ loginState }) {
  return loginState.phase === `waiting` ? (
    loginState.userCode ? (
      <div className="space-y-2.5 rounded-xl border border-border bg-muted/40 p-4 animate-in fade-in slide-in-from-top-1 duration-300">
        <p className="text-xs text-muted-foreground">
          <FormattedMessage
            id="settings.agents.oauthEnterCode"
            defaultMessage="Enter this code in your browser to authorize:"
          />
        </p>
        <div className="flex flex-wrap items-center gap-3">
          <span className="rounded-lg border border-border bg-background px-3.5 py-2 font-mono text-[15px] font-semibold tracking-[0.3em]">
            {loginState.userCode}
          </span>
          {loginState.url && (
            <a
              href={loginState.url}
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1 text-xs text-muted-foreground underline underline-offset-2 transition-colors hover:text-foreground"
            >
              <FormattedMessage
                id="settings.agents.oauthOpenPage"
                defaultMessage="Open authorization page"
              />
              <ExternalLinkIcon className="size-3" />
            </a>
          )}
        </div>
        <p className="flex items-center gap-1.5 text-[11px] text-muted-foreground/60">
          <LoaderCircleIcon className="size-3 animate-spin" />
          <FormattedMessage
            id="settings.agents.oauthWaiting"
            defaultMessage="Waiting for authorization…"
          />
        </p>
      </div>
    ) : (
      <p className="flex items-center gap-1.5 text-xs text-muted-foreground/60 animate-in fade-in duration-200">
        <LoaderCircleIcon className="size-3 animate-spin" />
        <FormattedMessage
          id="settings.agents.oauthOpeningBrowser"
          defaultMessage="Opening your browser…"
        />
      </p>
    )
  ) : loginState.phase === `error` ? (
    <p className="text-xs text-destructive animate-in fade-in duration-200">{loginState.message}</p>
  ) : null;
}

function ProviderLogin({
  provider,
  agentType,
  onSetupEvent,
  connected,
  signInLabel,
  connectedText,
  autoStart = false,
  enterpriseDomainField,
}) {
  let { loginState, isWaiting, startLogin, signOut } = bbr(provider, agentType, onSetupEvent),
    ref = React.useRef(false),
    [state, setState] = React.useState(false),
    [state2, setState2] = React.useState(``);
  React.useEffect(() => {
    !autoStart || connected || ref.current || ((ref.current = true), startLogin());
  }, [autoStart, connected, startLogin]);
  return connected ? (
    <div className="flex flex-wrap items-center gap-3 rounded-xl border border-green-200 bg-green-50 px-4 py-3 animate-in fade-in zoom-in-[0.98] duration-300 dark:border-green-500/20 dark:bg-green-500/10">
      <span className="flex size-8 shrink-0 items-center justify-center rounded-full bg-green-500/15">
        <CheckIcon className="size-4 text-green-600 dark:text-green-400" />
      </span>
      <div className="min-w-[140px] flex-1">
        <p className="text-[13px] font-medium leading-tight">{connectedText}</p>
        <p className="mt-0.5 text-xs text-muted-foreground">
          <FormattedMessage
            id="settings.agents.oauthConnectedModels"
            defaultMessage="Its models are available in the model picker."
          />
        </p>
      </div>
      <button type="button" className={classNames(I$, `h-8 px-3`)} onClick={signOut}>
        <LogOutIcon className="size-3.5 text-foreground/70" />
        <FormattedMessage id="settings.agents.signOut" defaultMessage="Sign out" />
      </button>
    </div>
  ) : (
    <div className="flex flex-col items-start gap-3">
      <button
        type="button"
        className={F$}
        disabled={isWaiting}
        onClick={() =>
          startLogin({
            enterpriseDomain: state2.trim() || void 0,
          })
        }
      >
        {isWaiting ? (
          <jsxRuntime.Fragment>
            <LoaderCircleIcon className="size-3.5 animate-spin" />
            <FormattedMessage id="settings.agents.signingIn" defaultMessage="Signing in…" />
          </jsxRuntime.Fragment>
        ) : (
          signInLabel
        )}
      </button>
      {enterpriseDomainField && !isWaiting && (
        <div className="flex w-full flex-col gap-1.5">
          <button
            type="button"
            onClick={() => setState((arg1) => !arg1)}
            className="flex items-center gap-1 text-xs text-muted-foreground transition-colors hover:text-foreground"
          >
            <ChevronDownIcon
              className={classNames(`size-3 transition-transform`, !state && `-rotate-90`)}
            />
            <FormattedMessage {...enterpriseDomainField.label} />
          </button>
          {state && (
            <div className="space-y-1 animate-in fade-in slide-in-from-top-1 duration-200">
              <Input
                value={state2}
                onChange={(event) => setState2(event.target.value)}
                placeholder={enterpriseDomainField.placeholder}
                className={classNames(P$, `max-w-xs`)}
              />
              <p className="text-xs text-muted-foreground">
                <FormattedMessage {...enterpriseDomainField.hint} />
              </p>
            </div>
          )}
        </div>
      )}
      <OAuthCode loginState={loginState} />
    </div>
  );
}

function AgentStatus({ agent, probes, piProviderApiKeyStored, agentOAuthConnected }) {
  let value = probes[agent.id] ?? `checking`,
    provider = agent.provider;
  return agent.id === `pi` && provider ? (
    <ConnectionStatus
      status={piProviderApiKeyStored[provider] ? `connected` : `not-connected`}
      connectedLabel={sbr(provider)}
    />
  ) : agentOAuthConnected[agent.id] === void 0 ? (
    <ConnectionStatus status={value} agentType={agent.id} />
  ) : (
    <ConnectionStatus
      status={agentOAuthConnected[agent.id] ? `connected` : `not-connected`}
      connectedLabel={D$.signedIn}
    />
  );
}

function ModelList({ models, modelsFormat, modelsLink, className = `text-xs` }) {
  let intl = useIntl(),
    result = intl.formatMessage({
      id: `settings.agents.modelsInfo`,
      defaultMessage: `Models/Provider info`,
    });
  return (
    <div className="flex min-w-0 items-center gap-1.5">
      {modelsLink && (
        <Tooltip content={result}>
          <a
            href={modelsLink}
            target="_blank"
            rel="noopener noreferrer"
            aria-label={result}
            onClick={(event) => event.stopPropagation()}
            className="inline-flex shrink-0 items-center justify-center rounded-md p-0.5 text-muted-foreground transition-colors hover:text-foreground"
          >
            <LinkIcon className="size-3" />
          </a>
        </Tooltip>
      )}
      <div className={classNames(`truncate text-muted-foreground`, className)}>
        {modelsFormat
          ? intl.formatMessage(modelsFormat, {
              models,
            })
          : models}
      </div>
    </div>
  );
}

function ProviderPicker({
  probes,
  piProviderApiKeyStored,
  agentOAuthConnected,
  customProviders,
  onSetup,
  onSetupCustom,
  onSignInWithChatGPT,
  onSignInWithCopilot,
}) {
  let intl = useIntl();
  return (
    <div className="flex flex-col pb-12">
      <div className="flex flex-col gap-2 pb-8">
        <h3 className="text-[22px] font-medium">
          <FormattedMessage id="settings.agents.pickerTitle" defaultMessage="Connect your AI provider" />
        </h3>
        <p className="max-w-[509px] text-sm leading-[1.4] text-muted-foreground">
          {A$ ? (
            <FormattedMessage
              id="settings.agents.pickerDescriptionWeb"
              defaultMessage="Bring an API key from one of the providers below. Requests go directly from your browser to the provider."
            />
          ) : (
            <FormattedMessage
              id="settings.agents.pickerDescription"
              defaultMessage="Use tokens from your existing subscriptions. OpenCanvas automatically connects to Claude Code and Codex on your system."
            />
          )}
        </p>
      </div>
      {!A$ && (
        <div className="flex flex-wrap gap-3">
          <button
            type="button"
            onClick={onSignInWithChatGPT}
            className="flex h-10 items-center justify-center gap-2 rounded-[10px] bg-foreground px-3 text-[13px] font-medium text-background transition-colors hover:bg-foreground/90 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-foreground/20"
          >
            <ProviderGlyph2 className="size-4 shrink-0" />
            <FormattedMessage
              id="settings.agents.signInWithChatGPT"
              defaultMessage="Sign in with ChatGPT"
            />
          </button>
          <button
            type="button"
            onClick={onSignInWithCopilot}
            className="flex h-10 items-center justify-center gap-2 rounded-[10px] border border-border bg-transparent px-3 text-[13px] font-medium text-foreground transition-colors hover:bg-muted/60 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-foreground/20"
          >
            <ProviderGlyph14 className="size-4 shrink-0" />
            <FormattedMessage
              id="settings.agents.signInWithCopilot"
              defaultMessage="Sign in with GitHub Copilot"
            />
          </button>
        </div>
      )}
      <h4 className="pt-8 pb-4 text-sm font-semibold">
        <FormattedMessage id="settings.agents.setupProviders" defaultMessage="Setup providers" />
      </h4>
      <div className="flex flex-col gap-2">
        {(A$ ? nbr : k$).map((item) => (
          <ProviderCard
            icon={item.icon}
            title={item.title}
            models={
              <ModelList
                models={item.models}
                modelsFormat={item.modelsFormat}
                modelsLink={item.modelsLink}
              />
            }
            status={
              <AgentStatus
                agent={item}
                probes={probes}
                piProviderApiKeyStored={piProviderApiKeyStored}
                agentOAuthConnected={agentOAuthConnected}
              />
            }
            onClick={() => onSetup(item.id, item.provider)}
            key={`${item.id}:${item.provider ?? ``}`}
          />
        ))}
        {customProviders.map((item) => {
          let custom = item.custom;
          return custom ? (
            <ProviderCard
              icon={ServerIcon}
              title={custom.name}
              models={<ModelList models={$6r(intl, custom.models)} />}
              status={
                <ConnectionStatus
                  status="connected"
                  connectedLabel={item.apiKeyStored ? D$.apiKeySet : D$.configured}
                />
              }
              onClick={() => onSetupCustom(custom.id)}
              key={`custom:${custom.id}`}
            />
          ) : null;
        })}
        {platform.isElectron && (
          <ProviderCard
            icon={PlusIcon}
            title={intl.formatMessage({
              id: `settings.agents.addCustomProvider`,
              defaultMessage: `Add custom provider`,
            })}
            onClick={() => onSetupCustom()}
          />
        )}
      </div>
      <p className="pt-4 text-[11px] leading-relaxed text-muted-foreground/70">
        <FormattedMessage
          id="settings.agents.modelsFootnote"
          defaultMessage="*Not all models from each provider are supported by {productName}, we are working on validating and adding more models as they fit."
          values={{
            productName: platform.productName,
          }}
        />
      </p>
    </div>
  );
}

function ProviderCard({ icon, title, models, status, onClick }) {
  return (
    <div
      onClick={onClick}
      className="flex w-full items-center gap-3 rounded-xl border border-border bg-background p-3 text-left transition-colors hover:bg-muted/40 md:gap-4 md:p-4"
    >
      <div className="flex size-9 shrink-0 items-center justify-center rounded-[10px] bg-muted dark:bg-accent/60">
        {jsxRuntime.jsx(icon, {
          className: `size-[22px] text-foreground`,
        })}
      </div>
      <div className="flex min-w-0 flex-1 flex-col gap-2 md:flex-row md:items-center md:gap-4">
        <div className="flex min-w-0 flex-1 flex-col gap-1">
          <div className="truncate text-sm font-medium">{title}</div>
          {models}
        </div>
        {status && <div className="flex shrink-0">{status}</div>}
      </div>
      <ChevronRightIcon className="size-3.5 shrink-0 text-muted-foreground/70" />
    </div>
  );
}

var Dbr = [
  {
    value: `subscription`,
    label: D$.claudeAuthSubscription,
    hint: D$.claudeAuthSubscriptionHint,
    tag: D$.recommended,
  },
  {
    value: `api-key`,
    label: D$.apiKey,
  },
  {
    value: `oauth`,
    label: D$.claudeAuthOAuth,
    hint: D$.claudeAuthOAuthHint,
  },
  {
    value: `aws-bedrock`,
    label: `AWS Bedrock`,
  },
  {
    value: `google-vertex`,
    label: `Google Vertex`,
  },
  {
    value: `microsoft-foundry`,
    label: `Microsoft Foundry`,
  },
  {
    value: `custom`,
    label: D$.claudeAuthCustom,
  },
];
var Obr = [
  {
    value: `subscription`,
    label: D$.codexAuthSubscription,
    hint: D$.codexAuthSubscriptionHint,
    tag: D$.recommended,
  },
  {
    value: `api-key`,
    label: D$.apiKey,
  },
  {
    value: `oauth`,
    label: D$.codexAuthOAuth,
    hint: D$.codexAuthOAuthHint,
  },
];
function ProviderMode({ idPrefix, value, onValueChange, options }) {
  let intl = useIntl();
  return (
    <RadioGroup
      value={value}
      onValueChange={onValueChange}
      className="gap-0 overflow-hidden rounded-xl border border-border bg-background"
    >
      {options.map((item) => {
        let value2 = item.value === value;
        return (
          <label
            htmlFor={`${idPrefix}-${item.value}`}
            className={classNames(
              `flex cursor-default items-center gap-3 border-b border-border/60 px-4 py-[11px] transition-colors last:border-b-0`,
              value2 ? `bg-muted/40 dark:bg-accent/30` : `hover:bg-muted/20 dark:hover:bg-accent/15`,
            )}
            key={item.value}
          >
            <RadioGroupItem
              value={item.value}
              id={`${idPrefix}-${item.value}`}
              className={`size-3.5 border-foreground/20 bg-background shadow-none data-[state=checked]:border-foreground dark:bg-background [&_svg]:size-1.5 [&_svg]:fill-foreground [&_svg]:text-foreground`}
            />
            <span className="flex min-w-0 flex-1 flex-wrap items-center gap-x-2 gap-y-0.5">
              <span
                className={classNames(
                  `text-[13px]`,
                  value2 ? `font-medium text-foreground` : `text-foreground/70`,
                )}
              >
                {Z6r(intl, item.label)}
              </span>
              {item.hint && (
                <span className="text-xs text-muted-foreground">
                  <FormattedMessage {...item.hint} />
                </span>
              )}
              {item.tag && (
                <span className="rounded-full bg-muted px-[7px] py-0.5 text-[11px] font-medium text-foreground/70 dark:bg-accent/60">
                  <FormattedMessage {...item.tag} />
                </span>
              )}
            </span>
          </label>
        );
      })}
    </RadioGroup>
  );
}

var P$ = `h-[34px] rounded-lg border-border bg-background px-3 text-xs shadow-none md:text-xs dark:bg-background`;
var F$ = `inline-flex h-[34px] shrink-0 items-center justify-center gap-1.5 rounded-lg bg-foreground px-3.5 text-xs font-medium text-background transition-colors hover:bg-foreground/90 disabled:pointer-events-none disabled:opacity-40`;
var I$ = `inline-flex h-[34px] shrink-0 items-center justify-center gap-1.5 rounded-lg border border-border bg-background px-3.5 text-xs font-medium transition-colors hover:bg-muted/60 disabled:pointer-events-none disabled:opacity-50`;
function ProviderDetails({ icon, title, models, status, onBack }) {
  return (
    <div className="flex flex-col">
      {onBack && (
        <div className="flex pb-8">
          <button
            type="button"
            onClick={onBack}
            className="-mx-2 flex items-center gap-1.5 rounded-[7px] px-2 py-1.5 text-[13px] font-medium text-muted-foreground transition-colors hover:bg-foreground/[0.05] hover:text-foreground"
          >
            <ArrowLeftIcon className="size-3.5" />
            <FormattedMessage
              id="settings.agents.backToProviders"
              defaultMessage="AI providers"
              description="Back button to the list of AI providers"
            />
          </button>
        </div>
      )}
      <div className="flex items-center gap-3.5">
        <div className="flex size-14 shrink-0 items-center justify-center rounded-[14px] bg-muted dark:bg-accent/60">
          {jsxRuntime.jsx(icon, {
            className: `size-[30px] text-foreground`,
          })}
        </div>
        <div className="flex min-w-0 flex-1 flex-col gap-3 md:flex-row md:items-center md:gap-4">
          <div className="flex min-w-0 flex-1 flex-col gap-[7px]">
            <div className="text-[22px] font-medium leading-tight [overflow-wrap:anywhere]">{title}</div>
            {models}
          </div>
          <div className="flex shrink-0">{status}</div>
        </div>
      </div>
    </div>
  );
}

function ProviderSetup({ agentType, provider, onBack, statusSlot }) {
  let result = [...k$, ...tbr].find((item) =>
    agentType === `pi` ? item.provider === provider : item.id === agentType,
  );
  return result ? (
    <ProviderDetails
      icon={result.icon}
      title={result.title.replace(
        `
`,
        ` `,
      )}
      models={
        <ModelList
          models={result.models}
          modelsFormat={result.modelsFormat}
          modelsLink={result.modelsLink}
          className="text-[13px]"
        />
      }
      status={statusSlot}
      onBack={onBack}
    />
  ) : null;
}

export {
  $6r,
  A$,
  AgentProviderRow,
  ConnectionCheck,
  ConnectionStatus,
  D$,
  Dbr,
  F$,
  I$,
  N$,
  O$,
  Obr,
  P$,
  ProviderDetails,
  ProviderLogin,
  ProviderMode,
  ProviderOutage,
  ProviderPicker,
  ProviderSetup,
  ebr,
  k$,
  nbr,
  sbr,
  vbr,
};
