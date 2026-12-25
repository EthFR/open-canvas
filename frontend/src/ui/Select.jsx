import {
  CheckIcon,
  ChevronDownIcon,
  ChevronUpIcon,
  SelectGroupImpl,
  SelectIcon,
  SelectItemContent,
  SelectItemImpl,
  SelectItemIndicator,
  SelectList,
  SelectPopup,
  SelectPortal,
  SelectPositioner,
  SelectRoot,
  SelectScrollDown,
  SelectScrollUp,
  SelectSeparatorImpl,
  SelectTriggerImpl,
  SelectValueImpl,
  classNames,
  defineMessages,
  useDialogHost,
} from "../runtime.js";

var Select = SelectRoot;
function SelectGroup({ ...rest }) {
  return <SelectGroupImpl data-slot="select-group" {...rest} />;
}

function SelectValue({ ...rest }) {
  return <SelectValueImpl data-slot="select-value" {...rest} />;
}

function SelectTrigger({ className, size = `default`, noChevron = false, children, ...rest }) {
  return (
    <SelectTriggerImpl
      data-slot="select-trigger"
      data-size={size}
      className={classNames(
        `border-input data-[placeholder]:text-muted-foreground [&_svg:not([class*='text-'])]:text-muted-foreground focus-visible:border-ring focus-visible:ring-ring/50 flex items-center justify-between gap-2 rounded-sm border bg-select-trigger hover:bg-select-trigger-hover p-2 pr-1 text-xxs whitespace-nowrap shadow-xs transition-[color,box-shadow] outline-none focus-visible:ring-[3px] disabled:cursor-not-allowed disabled:opacity-50 data-[size=default]:h-9 data-[size=sm]:h-6 *:data-[slot=select-value]:line-clamp-1 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4 w-full`,
        className,
      )}
      {...rest}
    >
      {children}
      {noChevron ? null : (
        <SelectIcon>
          <ChevronDownIcon className="size-4 opacity-50" />
        </SelectIcon>
      )}
    </SelectTriggerImpl>
  );
}

function SelectPopupWrapper({ className, sideOffset = 4, ...rest }) {
  let dialogHost = useDialogHost();
  return (
    <SelectPortal container={dialogHost ?? void 0}>
      <SelectPositioner
        className={classNames(`pointer-events-auto z-50`, className)}
        sideOffset={sideOffset}
        {...rest}
      />
    </SelectPortal>
  );
}

function SelectContent({ className, children, ...rest }) {
  return (
    <SelectPopup
      data-slot="select-content"
      className={classNames(
        `bg-popover text-popover-foreground transition-[transform,scale,opacity] data-[starting-style]:opacity-0 data-[starting-style]:scale-95 data-[ending-style]:opacity-0 data-[ending-style]:scale-95 relative max-h-[var(--available-height)] max-w-[var(--available-width)] min-w-[max(8rem,var(--anchor-width))] origin-[var(--transform-origin)] overflow-hidden rounded-md border shadow-md outline-hidden`,
        className,
      )}
      {...rest}
    >
      <SelectScrollUpButton />
      <SelectList className="max-h-[var(--available-height)] overflow-y-auto p-1">{children}</SelectList>
      <SelectScrollDownButton />
    </SelectPopup>
  );
}

function SelectScrollUpButton({ className, ...rest }) {
  return (
    <SelectScrollDown
      data-slot="select-scroll-up-button"
      className={classNames(
        `bg-popover text-muted-foreground absolute inset-x-0 top-0 z-10 flex h-5 cursor-default items-center justify-center rounded-t-md`,
        className,
      )}
      {...rest}
    >
      <ChevronUpIcon className="size-4" />
    </SelectScrollDown>
  );
}

function SelectScrollDownButton({ className, ...rest }) {
  return (
    <SelectScrollUp
      data-slot="select-scroll-down-button"
      className={classNames(
        `bg-popover text-muted-foreground absolute inset-x-0 bottom-0 z-10 flex h-5 cursor-default items-center justify-center rounded-b-md`,
        className,
      )}
      {...rest}
    >
      <ChevronDownIcon className="size-4" />
    </SelectScrollUp>
  );
}

function SelectItem({ className, children, ...rest }) {
  return (
    <SelectItemImpl
      data-slot="select-item"
      className={classNames(
        `data-[highlighted]:bg-accent data-[highlighted]:text-accent-foreground [&_svg:not([class*='text-'])]:text-muted-foreground relative flex w-full cursor-default items-center gap-2 rounded-sm min-h-7 py-1 pr-8 pl-2 text-xxs outline-hidden select-none data-[disabled]:pointer-events-none data-[disabled]:opacity-50 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4`,
        className,
      )}
      {...rest}
    >
      <span className="absolute right-2 flex size-3.5 items-center justify-center text-xxs">
        <SelectItemIndicator>
          <CheckIcon className="size-4" />
        </SelectItemIndicator>
      </span>
      <SelectItemContent>{children}</SelectItemContent>
    </SelectItemImpl>
  );
}

function SelectSeparator({ className, ...rest }) {
  return (
    <SelectSeparatorImpl
      data-slot="select-separator"
      className={classNames(`bg-border pointer-events-none -mx-1 my-1 h-px`, className)}
      {...rest}
    />
  );
}

var tR = defineMessages({
  label: {
    id: `import.figma.destination`,
    defaultMessage: `Import into`,
  },
  newPages: {
    id: `import.figma.destination.asNewPages`,
    defaultMessage: `As new pages`,
  },
  activePage: {
    id: `import.figma.destination.ontoActivePage`,
    defaultMessage: `Onto this page`,
  },
});

export {
  Select,
  SelectContent,
  SelectGroup,
  SelectItem,
  SelectPopupWrapper,
  SelectSeparator,
  SelectTrigger,
  SelectValue,
  tR,
};
