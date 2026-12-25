import {
  ArrowRightIcon,
  ArrowUpRightIcon,
  CreditCardIcon,
  FormattedMessage,
  LoaderCircleIcon,
  Logger,
  Mu,
  React,
  RotateCcwIcon,
  TJt,
  ao,
  classNames,
  co,
  defineMessages,
  jsxRuntime,
  mD,
  oo,
  so,
  useIntl,
} from "../runtime.js";

var settingsDialogUsageLogger = new Logger(`editor:settings-dialog-usage`);
var Bbr = [so, ao, co];
var Vbr = defineMessages({
  invoices: {
    id: `settings.usage.invoices`,
    defaultMessage: `Invoices`,
  },
  paymentMethod: {
    id: `settings.usage.paymentMethod`,
    defaultMessage: `Payment method`,
  },
});
var Hbr = [
  {
    label: Vbr.invoices,
    icon: TJt,
  },
  {
    label: Vbr.paymentMethod,
    icon: CreditCardIcon,
  },
];
var Ubr = 864e5;
function UsageSettings({
  billingEnabled,
  plan,
  planLoading,
  onLoadUsageSummary,
  onUpgradePlan,
  onOpenBilling,
}) {
  let result = Kbr(billingEnabled ? onLoadUsageSummary : void 0),
    result2 = <FormattedMessage id="settings.usage.title" defaultMessage="Usage and billing" />;
  return billingEnabled ? (
    <div className="flex flex-col pb-12">
      <div className="flex flex-col items-start gap-4 border-b border-border pb-6">
        {plan ? (
          <h3 className="text-[22px] font-medium">
            <FormattedMessage
              id="settings.usage.planTitle"
              defaultMessage="{plan} plan"
              values={{
                plan: plan.name,
              }}
            />
          </h3>
        ) : planLoading ? (
          <LoaderCircleIcon className="size-5 animate-spin text-muted-foreground" />
        ) : (
          <h3 className="text-[22px] font-medium">{result2}</h3>
        )}
        {plan?.canUpgrade && plan.canManageBilling && onUpgradePlan && (
          <button
            type="button"
            onClick={onUpgradePlan}
            className="inline-flex shrink-0 items-center gap-1.5 rounded-lg bg-foreground px-3.5 py-[9px] text-xs font-medium text-background transition-colors hover:bg-foreground/90"
          >
            <FormattedMessage id="settings.usage.upgradePlan" defaultMessage="Upgrade plan" />
            <ArrowRightIcon className="size-3.5" />
          </button>
        )}
      </div>
      {plan?.paymentIssue && plan.canManageBilling && (
        <div className="flex flex-col items-start gap-3 border-b border-border py-5">
          <div className="flex flex-col gap-1">
            <p className="text-[13px] font-medium text-destructive">
              <FormattedMessage id="settings.usage.paymentIssueTitle" defaultMessage="Payment failed" />
            </p>
            <p className="text-xs text-muted-foreground">
              <FormattedMessage
                id="settings.usage.paymentIssueBody"
                defaultMessage="The last payment for this plan didn't go through. Update the payment method to keep the plan."
              />
            </p>
          </div>
          {onOpenBilling && (
            <button
              type="button"
              onClick={() => onOpenBilling(plan.billingUrl)}
              className="inline-flex items-center gap-1.5 text-[13px] font-medium transition-opacity hover:opacity-70"
            >
              <CreditCardIcon className="size-3.5 text-foreground/70" />
              <FormattedMessage
                id="settings.usage.updatePaymentMethod"
                defaultMessage="Update payment method"
              />
              <ArrowUpRightIcon className="size-3 text-muted-foreground/70" />
            </button>
          )}
        </div>
      )}
      {result && <UsageState state={result} />}
      {plan && !plan.canManageBilling && (
        <p className="py-5 text-xs text-muted-foreground">
          <FormattedMessage
            id="settings.usage.billingAdminsOnly"
            defaultMessage="Only owners and admins can manage billing for this workspace."
          />
        </p>
      )}
      {plan?.canManageBilling && onOpenBilling && (
        <div className="flex flex-wrap items-center gap-x-5 gap-y-3 border-b border-border py-4">
          {Hbr.map(({ label, icon }) => (
            <button
              type="button"
              onClick={() => onOpenBilling(plan.billingUrl)}
              className="inline-flex items-center gap-1.5 text-[13px] font-medium transition-opacity hover:opacity-70"
              key={label.id}
            >
              {jsxRuntime.jsx(icon, {
                className: `size-3.5 text-foreground/70`,
              })}
              <FormattedMessage {...label} />
              <ArrowUpRightIcon className="size-3 text-muted-foreground/70" />
            </button>
          ))}
        </div>
      )}
      {plan?.canManageBilling && onOpenBilling && (
        <CancelPlanButton plan={plan} onManage={() => onOpenBilling(plan.billingUrl)} />
      )}
    </div>
  ) : (
    <div className="flex flex-col gap-2 pb-12">
      <h3 className="text-[22px] font-medium">{result2}</h3>
      <p className="text-[13px] text-muted-foreground">
        <FormattedMessage
          id="settings.usage.billingDisabled"
          defaultMessage="Billing isn't enabled for your account."
        />
      </p>
    </div>
  );
}

function CancelPlanButton({ plan, onManage }) {
  let intl = useIntl();
  if (!plan.hasSubscription || plan.cancellation === void 0) return null;
  let handleAction = (arg1) =>
      intl.formatDate(new Date(arg1), {
        dateStyle: `medium`,
      }),
    value,
    value2;
  switch (plan.cancellation) {
    case mD.Unknown:
      return null;
    case mD.NotScheduled:
      ((value = intl.formatMessage({
        id: `settings.usage.cancelPlan`,
        defaultMessage: `Cancel plan`,
      })),
        (value2 = plan.renewsAt
          ? intl.formatMessage(
              {
                id: `settings.usage.cancelKeepsUntilDate`,
                defaultMessage: `If you cancel, you'll keep {plan} until {date}, then move to the free plan. Your files stay safe.`,
              },
              {
                plan: plan.name,
                date: handleAction(plan.renewsAt),
              },
            )
          : intl.formatMessage(
              {
                id: `settings.usage.cancelKeepsUntilPeriodEnd`,
                defaultMessage: `If you cancel, you'll keep {plan} until the end of the billing period, then move to the free plan. Your files stay safe.`,
              },
              {
                plan: plan.name,
              },
            )));
      break;
    case mD.Scheduled:
      ((value = intl.formatMessage({
        id: `settings.usage.planCanceled`,
        defaultMessage: `Plan canceled`,
      })),
        (value2 = plan.cancelsAt
          ? intl.formatMessage(
              {
                id: `settings.usage.canceledKeepsUntilDate`,
                defaultMessage: `You'll keep {plan} until {date}, then move to the free plan. Your files stay safe.`,
              },
              {
                plan: plan.name,
                date: handleAction(plan.cancelsAt),
              },
            )
          : intl.formatMessage(
              {
                id: `settings.usage.canceledKeepsUntilPeriodEnd`,
                defaultMessage: `You'll keep {plan} until the end of the billing period, then move to the free plan. Your files stay safe.`,
              },
              {
                plan: plan.name,
              },
            )));
      break;
    default:
      return plan.cancellation;
  }
  return (
    <section className="flex flex-col gap-1.5 pt-6">
      <h4 className="text-[13px] font-normal">{value}</h4>
      <div className="flex flex-col items-start gap-3">
        <p className="text-xs text-muted-foreground">{value2}</p>
        <button
          type="button"
          onClick={onManage}
          className="inline-flex items-center gap-[3px] text-xs font-normal transition-opacity hover:opacity-70"
        >
          <FormattedMessage
            id="settings.usage.manageSubscription"
            defaultMessage="Manage subscription"
          />
          <ArrowUpRightIcon className="size-3 text-muted-foreground" />
        </button>
      </div>
    </section>
  );
}

function Kbr(arg1) {
  let [state, setState] = React.useState();
  React.useEffect(() => {
    if (!arg1) {
      setState(void 0);
      return;
    }
    let value = false;
    setState({
      status: `loading`,
    });
    arg1()
      .then((result) => {
        value ||
          setState({
            status: `loaded`,
            summary: result,
          });
      })
      .catch((error) => {
        value ||
          (settingsDialogUsageLogger.error(`Failed to load usage summary:`, error),
          Mu(error),
          setState({
            status: `error`,
          }));
      });
    return () => {
      value = true;
    };
  }, [arg1]);
  return state;
}

function UsageState({ state }) {
  if (state.status === `loading`)
    return (
      <div className="flex justify-center border-b border-border py-8">
        <LoaderCircleIcon className="size-4 animate-spin text-muted-foreground" />
      </div>
    );
  if (state.status === `error`)
    return (
      <p className="border-b border-border py-8 text-[13px] text-muted-foreground">
        <FormattedMessage
          id="settings.usage.loadFailed"
          defaultMessage="Couldn't load your usage. Try again later."
        />
      </p>
    );
  let { features, resetsAt } = state.summary,
    result = features.filter((item) => !item.binary).sort((left, right) => Jbr(left) - Jbr(right));
  return result.length === 0 ? null : (
    <section className="flex flex-col border-b border-border pt-6 pb-4">
      <div className="flex flex-wrap items-center justify-between gap-3 pb-4">
        <h4 className="text-sm font-medium">
          <FormattedMessage id="settings.usage.thisPeriod" defaultMessage="Usage this period" />
        </h4>
        {resetsAt && <UsageReset resetsAt={resetsAt} />}
      </div>
      <div className={`flex flex-col [&>*:last-child]:border-b-0`}>
        {result.map((item) => (
          <UsageFeature feature={item} key={item.key} />
        ))}
      </div>
    </section>
  );
}

function Jbr(arg1) {
  let result = Bbr.indexOf(arg1.key);
  return result === -1 ? Bbr.length : result;
}

function UsageReset({ resetsAt }) {
  let intl = useIntl(),
    value = new Date(resetsAt),
    result = Math.max(0, Math.ceil((value.getTime() - Date.now()) / Ubr));
  return (
    <span className="flex items-center gap-1.5 text-[13px] text-foreground">
      <RotateCcwIcon className="size-3" />
      <FormattedMessage
        id="settings.usage.resetsOn"
        defaultMessage="Resets {date} ·"
        values={{
          date: intl.formatDate(value, {
            month: `short`,
            day: `numeric`,
          }),
        }}
      />
      <span className="text-muted-foreground">
        <FormattedMessage
          id="settings.usage.resetsIn"
          defaultMessage="{days, plural, =0 {today} one {in # day} other {in # days}}"
          values={{
            days: result,
          }}
        />
      </span>
    </span>
  );
}

function UsageFeature({ feature }) {
  let intl = useIntl(),
    value = !$br(feature) && feature.limit !== `unlimited`,
    value2 = value && typeof feature.limit == `number` && feature.used >= feature.limit;
  return (
    <div className="flex items-center gap-3 border-b border-border py-2.5">
      <span className="flex min-w-0 flex-1 items-center gap-2">
        <span className="min-w-0 truncate text-[13px] font-normal" title={feature.description ?? void 0}>
          {feature.name}
        </span>
        {feature.pooled && (
          <span
            className="shrink-0 rounded-full bg-muted px-[7px] py-0.5 text-[11px] font-medium text-foreground/70"
            title={intl.formatMessage({
              id: `settings.usage.sharedTooltip`,
              defaultMessage: `Shared by all seats in this workspace`,
            })}
          >
            <FormattedMessage
              id="settings.usage.shared"
              defaultMessage="Shared"
              description="Badge on a usage limit pooled across the workspace"
            />
          </span>
        )}
      </span>
      <div className="w-1/3 shrink-0">
        {value && typeof feature.limit == `number` && (
          <UsageMeter used={feature.used} limit={feature.limit} className="h-1" />
        )}
      </div>
      <span
        className={classNames(
          `w-36 shrink-0 truncate text-right text-[13px]`,
          value2 ? `font-medium text-orange-500 dark:text-orange-400` : `text-foreground/70`,
        )}
      >
        {Qbr(intl, feature)}
      </span>
    </div>
  );
}

function UsageMeter({ used, limit, className }) {
  let value = used >= limit,
    value2 = limit > 0 ? Math.min(1, used / limit) : 1;
  return (
    <div
      className={classNames(
        `overflow-hidden rounded-full bg-foreground/10 dark:bg-foreground/15`,
        className,
      )}
    >
      <div
        className={classNames(
          `h-full rounded-full`,
          value ? `bg-orange-500 dark:bg-orange-400` : `bg-foreground`,
        )}
        style={{
          width: `${value2 * 100}%`,
        }}
      />
    </div>
  );
}

function Qbr(arg1, arg2) {
  if (arg2.limit === `unlimited`)
    return arg1.formatMessage({
      id: `settings.usage.unlimited`,
      defaultMessage: `Unlimited`,
    });
  if (arg2.percentage)
    return arg1.formatMessage(
      {
        id: `settings.usage.percentUsed`,
        defaultMessage: `{fraction, number, ::percent} used`,
      },
      {
        fraction: arg2.used / 100,
      },
    );
  if ($br(arg2))
    return arg1.formatMessage(
      {
        id: `settings.usage.upTo`,
        defaultMessage: `Up to {amount} {unit}`,
      },
      {
        amount: t8r(arg1, arg2, arg2.limit),
        unit: arg2.unit,
      },
    );
  let options = {
    used: t8r(arg1, arg2, arg2.used),
    limit: t8r(arg1, arg2, arg2.limit),
    unit: arg2.unit,
  };
  return e8r(arg2)
    ? arg1.formatMessage(
        {
          id: `settings.usage.amountOfLimit`,
          defaultMessage: `{used} / {limit}`,
        },
        options,
      )
    : arg1.formatMessage(
        {
          id: `settings.usage.amountOfLimitWithUnit`,
          defaultMessage: `{used} / {limit} {unit}`,
        },
        options,
      );
}

function $br(arg1) {
  return arg1.key === so;
}

function e8r(arg1) {
  return arg1.key === oo;
}

function t8r(arg1, arg2, arg3) {
  return e8r(arg2)
    ? arg1.formatNumber(arg3, {
        style: `currency`,
        currency: `USD`,
        maximumFractionDigits: 2,
      })
    : arg1.formatNumber(arg3);
}

function n8r(arg1) {
  let [state, setState] = React.useState(arg1.status);
  React.useEffect(() => {
    setState(arg1.status);
    let handleAction = (arg12) => setState(arg12);
    arg1.on(`status-change`, handleAction);
    return () => {
      arg1.off(`status-change`, handleAction);
    };
  }, [arg1]);
  return state;
}

function WebMcpStatus({ status }) {
  switch (status.state) {
    case `registering`:
      return (
        <span className="text-sm text-muted-foreground">
          <FormattedMessage id="webmcp.registering" defaultMessage="Registering tools…" />
        </span>
      );
    case `error`:
      return (
        <div className="flex flex-col gap-2">
          <span className="text-sm text-muted-foreground">
            <FormattedMessage
              id="webmcp.registrationFailed"
              defaultMessage="Tool registration failed:"
            />
          </span>
          {status.errors.map((item) => (
            <div
              className="rounded bg-red-500/10 px-2 py-1.5 text-sm break-words text-red-600 dark:text-red-400"
              key={item}
            >
              {item}
            </div>
          ))}
        </div>
      );
    case `active`:
      return (
        <div className="flex flex-col gap-1">
          {status.tools.map((item) => (
            <div className="px-2 py-1.5 rounded" key={item.name}>
              <div className="text-sm font-medium">{item.title}</div>
              <div className="text-xs text-muted-foreground">
                <span className="font-mono">{item.name}</span>
                <div className="mt-0.5 max-h-24 overflow-y-auto whitespace-pre-wrap">
                  {item.description.trim()}
                </div>
              </div>
            </div>
          ))}
        </div>
      );
  }
}

export { UsageSettings, WebMcpStatus, n8r };
