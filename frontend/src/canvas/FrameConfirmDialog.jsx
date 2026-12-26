import {
  Button,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  React,
  useModal,
} from "../runtime.js";

function FrameConfirmDialog({ title, confirmLabel, onConfirm }) {
  let { closeModal } = useModal();
  return (
    <ModalContent
      className="!max-w-[420px] w-[calc(100vw-32px)]"
      onOpenAutoFocus={(event) => event.preventDefault()}
      onKeyDown={(event) => {
        if (event.key === `Enter`) {
          event.preventDefault();
          closeModal();
          onConfirm?.();
        }
      }}
    >
      <ModalHeader className="text-left">
        <ModalTitle className="text-lg">{title}</ModalTitle>
        <ModalDescription className="mt-2 text-base leading-relaxed text-foreground">
          This cannot be undone.
        </ModalDescription>
      </ModalHeader>
      <ModalFooter className="mt-4 flex-row justify-end gap-2">
        <Button variant="outline" className="h-9 px-4 text-base" onClick={closeModal}>
          Cancel
        </Button>
        <Button
          variant="destructive"
          className="h-9 px-4 text-base"
          onClick={() => {
            closeModal();
            onConfirm?.();
          }}
        >
          {confirmLabel}
        </Button>
      </ModalFooter>
    </ModalContent>
  );
}

export { FrameConfirmDialog };
