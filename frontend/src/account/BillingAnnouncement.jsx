import {
  Button,
  DialogDescriptionSlot,
  FormattedMessage,
  IpcSingleton,
  ModalContent,
  ModalDescription,
  ModalTitle,
  XO,
  qP,
} from "../runtime.js";

function BillingAnnouncementDialog({ open, onOpenChange, onClaimOffer }) {
  return (
    <DialogDescriptionSlot open={open} onOpenChange={onOpenChange}>
      {open && (
        <ModalContent className="!max-w-[min(544px,calc(100vw-16px))] max-h-[calc(100vh-64px)] overflow-y-auto rounded-3xl sm:rounded-3xl p-8 gap-6 flex flex-col">
          <div className="flex flex-col gap-2">
            <ModalTitle className="text-[22px] font-normal tracking-normal">
              <FormattedMessage
                id="billing.announcement.title"
                defaultMessage="Introducing free and paid plans"
              />
            </ModalTitle>
            <ModalDescription className="text-base">
              <FormattedMessage
                id="billing.announcement.description"
                defaultMessage="Free, Pro, Ultra, and Enterprise plans are now available in OpenCanvas"
              />
            </ModalDescription>
          </div>
          <img
            src={`${XO()}images/plans-announcement.png`}
            alt=""
            draggable={false}
            className="my-1 w-full shrink-0 rounded-lg bg-muted dark:hidden"
          />
          <img
            src={`${XO()}images/plans-announcement-dark.png`}
            alt=""
            draggable={false}
            className="my-1 hidden w-full shrink-0 rounded-lg bg-muted dark:block"
          />
          <p className="text-base text-muted-foreground">
            <FormattedMessage
              id="billing.announcement.offer"
              defaultMessage={`As a thank you for being here early, we're offering <strong>50% off your first year</strong> when you choose Pro or Ultra by October 31st. That's $8/month for Pro billed annually. Your discount will apply automatically at checkout.`}
              values={{
                strong: (arg1) => <strong className="font-medium text-foreground">{arg1}</strong>,
              }}
            />
          </p>
          <div className="mt-1 flex flex-col items-center gap-2">
            <Button
              size="lg"
              className="h-11 w-full"
              autoFocus
              onClick={() => {
                onClaimOffer();
                onOpenChange(false);
              }}
            >
              <FormattedMessage id="billing.announcement.claim" defaultMessage="Claim the offer" />
            </Button>
            <Button
              variant="ghost"
              size="lg"
              className="text-muted-foreground hover:bg-transparent hover:text-foreground dark:hover:bg-transparent dark:hover:text-foreground"
              onClick={() =>
                IpcSingleton.getIPC().notify(`open-external-url`, {
                  url: qP.pricing.url,
                })
              }
            >
              <FormattedMessage id="billing.announcement.learnMore" defaultMessage="Learn more" />
            </Button>
          </div>
        </ModalContent>
      )}
    </DialogDescriptionSlot>
  );
}

export { BillingAnnouncementDialog };
