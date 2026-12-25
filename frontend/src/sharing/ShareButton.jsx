import {
  Button,
  FormattedMessage,
  FormattedNumber,
  Gpn,
  LF,
  LoaderCircleIcon,
  ShareIcon,
  classNames,
  cmn,
} from "../runtime.js";

function ShareButton({ className, variant = `outline` }) {
  let { shareUploadTask, openShareDialog, isCloudSharingEnabled, autoPublishShares } = cmn(),
    result = LF(shareUploadTask),
    result2 = Gpn(shareUploadTask.progress ?? 0);
  return !isCloudSharingEnabled || autoPublishShares ? null : (
    <Button
      variant={variant}
      size="default"
      className={classNames(
        `z-100 h-7 px-3 no-drag gap-0.5`,
        variant === `ghost` && `gap-1.5 px-[7px] font-normal has-[>svg]:px-[7px]`,
        className,
      )}
      onClick={openShareDialog}
      tabIndex={-1}
    >
      {result ? (
        <LoaderCircleIcon className="h-3.5 w-3.5 animate-spin" />
      ) : (
        variant === `ghost` && <ShareIcon className="h-3.5 w-3.5" />
      )}
      {result ? (
        <span className="text-xs tabular-nums">
          <FormattedMessage
            id="share.button.uploading"
            defaultMessage="Uploading {percent}"
            values={{
              percent: (
                <span className="inline-block w-[4ch] text-right">
                  <FormattedNumber
                    value={Math.max(0, Math.min(100, Math.round(result2))) / 100}
                    style="percent"
                  />
                </span>
              ),
            }}
          />
        </span>
      ) : (
        <span className={variant === `ghost` ? `text-[13px]` : `text-xs`}>
          {shareUploadTask.errorMessage ? (
            <FormattedMessage id="share.button.uploadFailed" defaultMessage="Share Upload Failed" />
          ) : (
            <FormattedMessage
              id="share.button.share"
              defaultMessage="Share"
              description="Toolbar button that opens the share dialog"
            />
          )}
        </span>
      )}
    </Button>
  );
}

export { ShareButton };
