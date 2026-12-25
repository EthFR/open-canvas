import {
  $9,
  Button,
  CheckIcon,
  FormattedMessage,
  MinusIcon,
  ModalContent,
  ModalHeader,
  ModalTitle,
  PenGlyph43,
  React,
  Select,
  SelectContent,
  SelectItem,
  SelectPopupWrapper,
  SelectTrigger,
  ToggleCheckbox,
  classNames,
  tR,
  useIntl,
  useModal,
  wL,
} from "../runtime.js";

function FigmaPagePicker(value) {
  return new Promise((arg1) => {
    wL.emit(`openModal`, <FigmaImportDialog pages={value} onImport={arg1} />, {
      onClose: () => arg1(void 0),
    });
  });
}

function FigmaImportDialog({ pages, onImport }) {
  let intl = useIntl(),
    { closeModal } = useModal(),
    [state, setState] = React.useState(() => {
      let items2 = [];
      for (let value3 of pages) items2.push(value3.layerCount > 0);
      return items2;
    }),
    [destination, setDestination] = React.useState($9.NewPages),
    items = [];
  for (let number = 0; number < state.length; number++) state[number] && items.push(number);
  let value;
  value = items.length === 0 ? 0 : items.length === pages.length ? 1 : 2;
  function handleAction(arg1) {
    let items2 = [...state];
    items2[arg1] = !state[arg1];
    setState(items2);
  }
  function handleAction2() {
    setState(Array(pages.length).fill(value !== 1));
  }
  function handleAction3(arg1) {
    arg1 != null && setDestination(arg1);
  }
  function handleAction4(arg1) {
    arg1.preventDefault();
    onImport({
      pages: items,
      destination,
    });
    closeModal();
  }
  let value2;
  switch (destination) {
    case $9.NewPages:
      value2 = intl.formatMessage(tR.newPages);
      break;
    case $9.ActivePage:
      value2 = intl.formatMessage(tR.activePage);
      break;
    default:
      throw Error(`Unhandled Figma import destination ${destination}`);
  }
  return (
    <ModalContent className="flex max-h-[min(640px,calc(100vh-16px))] max-w-[min(400px,calc(100vw-16px))] flex-col gap-4 p-4 !animate-none !duration-0">
      <ModalHeader className="flex-row items-center gap-2.5 space-y-0 text-left">
        <div className="flex size-8 shrink-0 items-center justify-center rounded-md bg-muted">
          <PenGlyph43 className="size-4" />
        </div>
        <ModalTitle className="text-sm">
          <FormattedMessage id="import.figma.title" defaultMessage="Import from Figma" />
        </ModalTitle>
      </ModalHeader>
      <form className="flex min-h-0 flex-col gap-4" onSubmit={handleAction4}>
        <div className="flex min-h-0 flex-col rounded-lg border border-border">
          <div className="border-b border-border p-1">
            <ImportCheckbox
              state={value}
              label={intl.formatMessage({
                id: `import.figma.allPages`,
                defaultMessage: `All pages`,
              })}
              onToggle={handleAction2}
            />
          </div>
          <div className="min-h-0 overflow-y-auto p-1">
            {pages.map((item, index) => (
              <FigmaPageOption
                index={index}
                name={item.name}
                checked={state[index]}
                onToggle={handleAction}
                key={index}
              />
            ))}
          </div>
        </div>
        <div className="flex items-center gap-2">
          <Select value={destination} onValueChange={handleAction3}>
            <SelectTrigger
              aria-label={intl.formatMessage(tR.label)}
              className="w-auto shrink-0 text-xs data-[size=default]:h-8"
            >
              {value2}
            </SelectTrigger>
            <SelectPopupWrapper align="start" alignItemWithTrigger={false}>
              <SelectContent>
                <SelectItem value={$9.NewPages}>{intl.formatMessage(tR.newPages)}</SelectItem>
                <SelectItem value={$9.ActivePage}>{intl.formatMessage(tR.activePage)}</SelectItem>
              </SelectContent>
            </SelectPopupWrapper>
          </Select>
          <Button type="button" variant="ghost" className="ml-auto h-8 text-xs" onClick={closeModal}>
            <FormattedMessage id="import.figma.cancel" defaultMessage="Cancel" />
          </Button>
          <Button type="submit" autoFocus className="h-8 text-xs" disabled={items.length === 0}>
            <FormattedMessage
              id="import.figma.import"
              defaultMessage="{count, plural, =0 {Import} one {Import # page} other {Import # pages}}"
              values={{
                count: items.length,
              }}
            />
          </Button>
        </div>
      </form>
    </ModalContent>
  );
}

function FigmaPageOption({ index, name, checked, onToggle }) {
  function handleAction() {
    onToggle(index);
  }
  return <ImportCheckbox state={+!!checked} label={name} onToggle={handleAction} />;
}

function ImportCheckbox({ state, label, onToggle }) {
  let value, value2, value3;
  switch (state) {
    case 0:
      ((value = false), (value2 = false), (value3 = void 0));
      break;
    case 1:
      ((value = true), (value2 = false), (value3 = <CheckIcon className="size-3" strokeWidth={3} />));
      break;
    case 2:
      ((value = false), (value2 = true), (value3 = <MinusIcon className="size-3" strokeWidth={3} />));
      break;
    default:
      throw Error(`Unhandled check state ${state}`);
  }
  return (
    <ToggleCheckbox
      checked={value}
      indeterminate={value2}
      title={label}
      className="flex h-7 w-full min-w-0 items-center gap-2 rounded-sm px-1 text-left text-xs outline-none select-none hover:bg-muted focus-visible:focus-ring"
      onCheckedChange={onToggle}
    >
      <span
        className={classNames(
          `flex size-3.5 shrink-0 items-center justify-center rounded-[3px] border`,
          state === 0 ? `border-foreground/35` : `border-primary bg-primary text-primary-foreground`,
        )}
      >
        {value3}
      </span>
      <span className="min-w-0 flex-1 truncate">{label}</span>
    </ToggleCheckbox>
  );
}

export { FigmaPagePicker };
