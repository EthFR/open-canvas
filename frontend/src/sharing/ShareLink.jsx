import { Button, Input, JF, Tooltip, classNames, ha, iL, useIntl, useSceneManager } from "../runtime.js";

function ShareLinkField({ shareUrl, onCopy, copyLabel, copyDisabled = false }) {
  let intl = useIntl(),
    result = useSceneManager().nodeToLink(),
    result2 = ha(shareUrl, result.getPath());
  return (
    <div className="flex flex-col gap-2">
      {result.isPage ? null : (
        <p className="text-[13px] leading-snug text-muted-foreground break-words">
          {intl.formatMessage(
            {
              id: `share.linkField.linkToLayer`,
              defaultMessage: `Links to the selected layer “{name}”`,
            },
            {
              name: iL(result, intl),
            },
          )}
        </p>
      )}
      <div className="flex items-center gap-2">
        <Tooltip content={result2} className="max-w-md break-all">
          <Input
            readOnly
            value={result2}
            tabIndex={-1}
            className={classNames(
              JF,
              `min-w-0 flex-1 rounded-lg border border-foreground/10 bg-transparent px-3.5 text-[13px] font-medium text-foreground shadow-none focus-visible:ring-0 dark:bg-transparent`,
            )}
          />
        </Tooltip>
        <Button
          variant="outline"
          className={classNames(
            JF,
            `w-auto shrink-0 px-3.5 text-[13px] font-medium dark:bg-transparent`,
          )}
          onClick={() => onCopy(result2)}
          disabled={copyDisabled}
          tabIndex={-1}
        >
          {copyLabel}
        </Button>
      </div>
    </div>
  );
}

export { ShareLinkField };
