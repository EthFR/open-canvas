import {
  $8r,
  Button,
  CheckIcon,
  DialogDescriptionSlot,
  FormattedMessage,
  G8r,
  GiftIcon,
  J8r,
  K8r,
  LoaderCircleIcon,
  ModalContent,
  ModalDescription,
  ModalHeader,
  ModalTitle,
  React,
  W8r,
  X8r,
  XO,
  Y8r,
  classNames,
  exr,
  nxr,
  q8r,
  txr,
  useAnalytics,
  useIntl,
} from "../runtime.js";

function BillingInterval({ value, savings, onChange }) {
  let handleAction = (arg1) =>
    classNames(
      `flex items-center gap-[5px] rounded-[5px] border px-2.5 py-[3px] text-[11px] font-medium transition-colors`,
      arg1
        ? `border-border bg-background text-foreground`
        : `border-transparent text-muted-foreground hover:text-foreground`,
    );
  return (
    <div className="flex items-center rounded-[7px] bg-muted p-0.5">
      <button
        type="button"
        onClick={() => onChange(`month`)}
        className={handleAction(value === `month`)}
      >
        <FormattedMessage
          id="upgrade.interval.monthly"
          defaultMessage="Monthly"
          description="Billing interval toggle"
        />
      </button>
      <button type="button" onClick={() => onChange(`year`)} className={handleAction(value === `year`)}>
        <FormattedMessage
          id="upgrade.interval.annual"
          defaultMessage="Annual"
          description="Billing interval toggle"
        />
        {savings ? (
          <span className="text-[10px] text-green-600">
            <FormattedMessage
              id="upgrade.interval.savings"
              defaultMessage="−{savings, number, ::percent}"
              description="Discount for paying annually, like −20%"
              values={{
                savings: savings / 100,
              }}
            />
          </span>
        ) : null}
      </button>
    </div>
  );
}

function PlanCard({ plan, earlyBird, partnerOffer, billingInterval, onUpgrade }) {
  let intl = useIntl(),
    result = K8r(plan, billingInterval),
    result2 = txr(plan.name),
    value = result2 ? `text-zinc-600 dark:text-zinc-400` : `text-zinc-400 dark:text-zinc-600`,
    result3 = q8r(result),
    value2 = result?.currency ?? `usd`,
    value3 = (earlyBird && result?.interval === `year` ? earlyBird : void 0) ?? partnerOffer,
    value4 = value3 && result3 !== null ? Math.round(result3 * (1 - value3.percentOff / 100)) : void 0;
  return (
    <div
      className={classNames(
        `flex min-w-0 flex-col justify-between gap-8 border-t p-6 sm:p-8`,
        result2
          ? `border-zinc-200 bg-white text-zinc-900 dark:border-zinc-700 dark:bg-background dark:text-foreground`
          : `border-transparent bg-neutral-900 text-white dark:bg-zinc-50 dark:text-zinc-900`,
      )}
    >
      <div className="flex flex-col gap-6">
        <div className="flex items-center justify-between gap-3">
          <h3 className="text-[22px] font-medium">{plan.name}</h3>
          <div
            className={classNames(
              `flex size-9 shrink-0 items-center justify-center rounded-lg border`,
              result2
                ? `border-zinc-200 dark:border-zinc-700`
                : `border-neutral-700 bg-neutral-800 dark:border-zinc-200 dark:bg-white`,
            )}
          >
            <img src={`${XO()}images/plans/${nxr(plan.name)}`} alt="" className="h-6 w-5 object-cover" />
          </div>
        </div>
        <div className="flex items-baseline gap-1.5">
          {value4 !== void 0 && (
            <s className={classNames(`text-[32px] font-medium leading-none`, value)}>
              {W8r(intl, result3, value2)}
            </s>
          )}
          <span className="text-[32px] font-medium leading-none">
            {W8r(intl, value4 ?? result3, value2)}
          </span>
          <span className={classNames(`text-[13px]`, value)}>
            <FormattedMessage
              id="upgrade.price.perMonth"
              defaultMessage="/ month"
              description="Follows a monthly price, like $16 / month"
            />
          </span>
        </div>
        <ul className={classNames(`flex flex-col gap-1.5 pt-1`, value)}>
          {(result2 ? exr : $8r).map((item) => (
            <li className="flex gap-2.5 text-[13px] leading-[1.45]" key={item.id}>
              <span className="flex h-[19px] shrink-0 items-center">
                <CheckIcon className="size-3.5" />
              </span>
              {intl.formatMessage(item)}
            </li>
          ))}
        </ul>
      </div>
      <Button
        variant={result2 ? `outline` : `default`}
        className={classNames(
          `h-11 w-full rounded-[10px] text-sm font-medium`,
          !result2 &&
            `bg-white text-zinc-900 hover:bg-zinc-200 dark:bg-zinc-900 dark:text-white dark:hover:bg-zinc-800`,
        )}
        onClick={() => onUpgrade(result?.priceId)}
      >
        <FormattedMessage
          id="upgrade.button"
          defaultMessage="Upgrade to {plan}"
          values={{
            plan: plan.name,
          }}
        />
      </Button>
    </div>
  );
}

function EarlyBirdOffer({ offer, planName }) {
  let intl = useIntl(),
    value = offer.percentOff / 100;
  return (
    <UpgradeFeature
      title={
        offer.endsAt === void 0
          ? intl.formatMessage(
              {
                id: `upgrade.earlyBird.title`,
                defaultMessage: `{percent, number, ::percent} off {plan} annual for existing users`,
              },
              {
                percent: value,
                plan: planName,
              },
            )
          : intl.formatMessage(
              {
                id: `upgrade.earlyBird.titleUntil`,
                defaultMessage: `{percent, number, ::percent} off {plan} annual for existing users until {date}`,
              },
              {
                percent: value,
                plan: planName,
                date: G8r(intl, offer.endsAt),
              },
            )
      }
      description={
        <FormattedMessage
          id="upgrade.earlyBird.description"
          defaultMessage="Our thank-you for being part of the journey so far. Discount is automatically applied during your checkout."
        />
      }
    />
  );
}

function PartnerOffer({ offer, planName, annual }) {
  let intl = useIntl(),
    options = {
      percent: offer.percentOff / 100,
      plan: planName,
      months: offer.durationInMonths,
    };
  return (
    <UpgradeFeature
      title={
        annual
          ? intl.formatMessage(
              {
                id: `upgrade.partnerOffer.titleAnnual`,
                defaultMessage: `{percent, number, ::percent} off your first year of {plan}`,
              },
              options,
            )
          : intl.formatMessage(
              {
                id: `upgrade.partnerOffer.title`,
                defaultMessage: `{percent, number, ::percent} off {plan} for your first {months, plural, one {month} other {# months}}`,
              },
              options,
            )
      }
      description={
        <FormattedMessage
          id="upgrade.partnerOffer.description"
          defaultMessage="Our welcome discount for new accounts. It is applied automatically during your checkout."
        />
      }
    />
  );
}

function UpgradeFeature({ title, description }) {
  return (
    <div className="flex items-start gap-4 rounded-xl border border-[#12a15033] bg-[#f0fdf4] p-4 text-[#14532d] dark:border-green-800 dark:bg-green-950 dark:text-green-200">
      <div className="flex min-w-0 flex-1 flex-col gap-1">
        <p className="text-sm font-medium">{title}</p>
        <p className="text-xs leading-relaxed text-[#3f6212] dark:text-green-300">{description}</p>
      </div>
      <span className="flex size-9 shrink-0 items-center justify-center rounded-lg bg-[#dcfce7] text-[#15803d] dark:bg-green-900 dark:text-green-300">
        <GiftIcon aria-hidden className="size-4" />
      </span>
    </div>
  );
}

function UpgradeDialog({
  open,
  onOpenChange,
  featureKey,
  limitReached = false,
  organizationId,
  limit,
  upgradeUrl,
  preloadedOptions,
  onLoadUpgradeOptions,
  onOpenUpgrade,
}) {
  let intl = useIntl(),
    analytics = useAnalytics(),
    [state, setState] = React.useState(true),
    [state2, setState2] = React.useState(),
    endsAt = preloadedOptions?.earlyBird?.endsAt,
    value = endsAt !== void 0 && Date.now() >= new Date(endsAt).getTime() ? void 0 : preloadedOptions,
    value2 = (state2?.organizationId === organizationId ? state2?.data : void 0) ?? value,
    value3 = value2 === void 0 && state,
    [billingInterval, setBillingInterval] = React.useState(`year`);
  React.useEffect(() => {
    if (!open) {
      setState(true);
      setState2(void 0);
      return;
    }
    let value7 = false;
    setState(true);
    setState2(void 0);
    onLoadUpgradeOptions(organizationId)
      .then((result2) => {
        value7 ||
          setState2({
            organizationId,
            data: result2,
          });
      })
      .catch(() => {
        value7 || setState2(void 0);
      })
      .finally(() => {
        value7 || setState(false);
      });
    return () => {
      value7 = true;
    };
  }, [open, organizationId, onLoadUpgradeOptions]);
  let value4 = value2?.upgradeUrl ?? upgradeUrl,
    handleUpgrade = (arg1) => {
      value4 &&
        (analytics.capture(`billing-upgrade-clicked`, {
          organizationId,
          featureKey,
          limit,
          source: `upgrade-dialog`,
          priceId: arg1,
          billingInterval,
        }),
        onOpenUpgrade(Y8r(value4, billingInterval, arg1)));
      onOpenChange(false);
    },
    value5 = value2?.upgradeOptions ?? [],
    result = value5.filter((item) => K8r(item, billingInterval)?.interval === `year`),
    value6 = featureKey !== void 0 || limitReached;
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange}>
      <ModalContent
        instant
        aria-busy={value3}
        onOpenAutoFocus={() => {
          analytics.capture(`billing-upgrade-notice-shown`, {
            organizationId,
            featureKey,
            limit,
            source: `upgrade-dialog`,
          });
        }}
        className={classNames(
          `max-h-[calc(100%-2rem)] max-w-[min(calc(100%-2rem),486px)] gap-0 overflow-y-auto border-0 p-0 sm:rounded-3xl`,
          value5.length > 1 && `md:max-w-[min(calc(100%-2rem),680px)]`,
          value3 && `bg-transparent shadow-none`,
        )}
        closeButtonClassName="right-4 top-4"
      >
        {value3 && (
          <div className="pointer-events-none absolute inset-0 flex items-center justify-center">
            <LoaderCircleIcon aria-hidden className="size-5 animate-spin text-muted-foreground" />
          </div>
        )}
        <div className={classNames(`flex flex-col`, value3 && `invisible`)}>
          <div className="flex flex-col gap-6 p-6 sm:p-8">
            <ModalHeader className="space-y-1.5 pr-6 text-left">
              <div className="flex flex-wrap items-center justify-between gap-4">
                <ModalTitle className="text-[22px] font-medium leading-tight tracking-normal">
                  <FormattedMessage id="upgrade.title" defaultMessage="Upgrade plan" />
                </ModalTitle>
                {value5.some((item) => item.monthly && item.annual) && (
                  <BillingInterval
                    value={billingInterval}
                    savings={Math.max(...value5.map((item) => J8r(item) ?? 0))}
                    onChange={setBillingInterval}
                  />
                )}
              </div>
              {value6 ? (
                <ModalDescription className="text-[13px] leading-normal">
                  {X8r(intl, featureKey, limit, value2?.planName)}
                </ModalDescription>
              ) : (
                <ModalDescription className="sr-only">
                  <FormattedMessage
                    id="upgrade.description"
                    defaultMessage="Compare your upgrade options."
                  />
                </ModalDescription>
              )}
            </ModalHeader>
            {value2?.earlyBird && result.length > 0 ? (
              <EarlyBirdOffer
                offer={value2.earlyBird}
                planName={intl.formatList(result.map((item) => item.name))}
              />
            ) : (
              value2?.partnerOffer &&
              value5.length > 0 && (
                <PartnerOffer
                  offer={value2.partnerOffer}
                  planName={intl.formatList(value5.map((item) => item.name))}
                  annual={result.length === value5.length}
                />
              )
            )}
          </div>
          {value5.length > 0 ? (
            <div className={classNames(`grid`, value5.length > 1 && `md:grid-cols-2`)}>
              {value5.map((item) => (
                <PlanCard
                  plan={item}
                  earlyBird={value2?.earlyBird ?? null}
                  partnerOffer={value2?.partnerOffer}
                  billingInterval={billingInterval}
                  onUpgrade={handleUpgrade}
                  key={item.id}
                />
              ))}
            </div>
          ) : (
            <div className="px-6 pb-6 text-[13px] text-muted-foreground sm:px-8 sm:pb-8">
              <FormattedMessage
                id="upgrade.noOptions"
                defaultMessage="Visit your billing settings to review available plans and upgrade."
              />
            </div>
          )}
        </div>
      </ModalContent>
    </DialogDescriptionSlot>
  );
}

export { UpgradeDialog };
