import {
  Button,
  DialogDescriptionSlot,
  FormattedMessage,
  Input,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  React,
  defineMessages,
  ma,
  platform,
  useIntl,
} from "../runtime.js";

function ConfirmationDialog({ open, title, description, confirmLabel, onAnswer }) {
  return (
    <DialogDescriptionSlot
      open={open}
      onOpenChange={(event) => {
        event || onAnswer(false);
      }}
    >
      {open && (
        <ModalContent className="!max-w-[min(400px,calc(100vw-16px))] gap-3 p-4">
          <ModalHeader className="text-left">
            <ModalTitle className="text-base">{title}</ModalTitle>
            {description && <ModalDescription className="text-xs">{description}</ModalDescription>}
          </ModalHeader>
          <ModalFooter className="flex-row justify-end gap-2">
            <Button
              type="button"
              variant="outline"
              className="h-8 text-xs"
              onClick={() => onAnswer(false)}
            >
              <FormattedMessage id="dialog.confirm.cancel" defaultMessage="Cancel" />
            </Button>
            <Button
              type="button"
              variant="destructive"
              className="h-8 text-xs"
              autoFocus
              onClick={() => onAnswer(true)}
            >
              {confirmLabel}
            </Button>
          </ModalFooter>
        </ModalContent>
      )}
    </DialogDescriptionSlot>
  );
}

var $dr = `.pen`;
function efr(arg1) {
  let result = arg1.trim();
  if (ma(result, platform.isElectronWindows)) return `${result.slice(0, -4)}${$dr}`;
}

var tZ = defineMessages({
  diskAndReload: {
    id: `renameDialog.description.diskAndReload`,
    defaultMessage: `This also renames the file on your disk and reloads the editor window.`,
  },
  disk: {
    id: `renameDialog.description.disk`,
    defaultMessage: `This also renames the file on your disk.`,
  },
  reload: {
    id: `renameDialog.description.reload`,
    defaultMessage: `This reloads the editor.`,
  },
  cloudAndReload: {
    id: `renameDialog.description.cloudAndReload`,
    defaultMessage: `This renames the document for everyone who can open it and reloads the editor window.`,
  },
  cloud: {
    id: `renameDialog.description.cloud`,
    defaultMessage: `This renames the document for everyone who can open it.`,
  },
});
function tfr(arg1, arg2) {
  return arg2
    ? arg1
      ? tZ.cloudAndReload
      : tZ.cloud
    : platform.isElectron
      ? arg1
        ? tZ.diskAndReload
        : tZ.disk
      : arg1
        ? tZ.reload
        : void 0;
}

function RenameDocument({ open, name, willReload, cloud, pending, onOpenChange, onRename }) {
  return (
    <DialogDescriptionSlot
      open={open}
      onOpenChange={(event) => {
        pending || onOpenChange(event);
      }}
    >
      {open && (
        <RenameDocumentDialog
          name={name}
          willReload={willReload}
          cloud={cloud}
          pending={pending}
          onCancel={() => onOpenChange(false)}
          onRename={onRename}
        />
      )}
    </DialogDescriptionSlot>
  );
}

function RenameDocumentDialog({ name, willReload, cloud, pending, onCancel, onRename }) {
  let intl = useIntl(),
    [state, setState] = React.useState(name),
    result = tfr(willReload ?? false, cloud ?? false),
    result2 = efr(state),
    value = result2 != null && result2 !== name && !pending,
    handleAction = () => {
      value && onRename(result2);
    };
  return (
    <ModalContent className="!max-w-[min(400px,calc(100vw-16px))] gap-3 p-4">
      <ModalHeader className="text-left">
        <ModalTitle className="text-base">
          <FormattedMessage id="renameDialog.title" defaultMessage="Rename document" />
        </ModalTitle>
        {result && (
          <ModalDescription className="text-xs">
            <FormattedMessage {...result} />
          </ModalDescription>
        )}
      </ModalHeader>
      <form
        className="flex flex-col gap-3"
        onSubmit={(event) => {
          event.preventDefault();
          handleAction();
        }}
      >
        <Input
          autoFocus
          value={state}
          spellCheck={false}
          autoComplete="off"
          aria-label={intl.formatMessage({
            id: `renameDialog.fileName`,
            defaultMessage: `File name`,
          })}
          aria-invalid={result2 == null}
          readOnly={pending}
          className="h-8 text-sm md:text-sm"
          onFocus={(event) => {
            let currentTarget = event.currentTarget;
            currentTarget.setSelectionRange(
              0,
              currentTarget.value.length - (/\.pen$/i.test(currentTarget.value) ? 4 : 0),
            );
          }}
          onChange={(event) => setState(event.target.value)}
        />
        <ModalFooter className="flex-row justify-end gap-2">
          <Button
            type="button"
            variant="outline"
            className="h-8 text-xs"
            disabled={pending}
            onClick={onCancel}
          >
            <FormattedMessage id="renameDialog.cancel" defaultMessage="Cancel" />
          </Button>
          <Button type="submit" className="h-8 text-xs" disabled={!value}>
            <FormattedMessage id="renameDialog.save" defaultMessage="Save" />
          </Button>
        </ModalFooter>
      </form>
    </ModalContent>
  );
}

export { ConfirmationDialog, RenameDocument };
