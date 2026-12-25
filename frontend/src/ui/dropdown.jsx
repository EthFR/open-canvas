import {
  ChevronRightIcon,
  CircleIcon,
  DropdownContentSlot,
  DropdownIndicatorSlot,
  DropdownItemSlot,
  DropdownLabelSlot,
  DropdownPortalSlot,
  DropdownRadioGroupSlot,
  DropdownRadioItemSlot,
  DropdownRootSlot,
  DropdownSeparatorSlot,
  DropdownSubContentSlot,
  DropdownSubSlot,
  DropdownSubTriggerSlot,
  DropdownTriggerSlot,
  classNames,
} from "../runtime.js";

function DropdownMenu({ ...rest }) {
  return <DropdownRootSlot data-slot="dropdown-menu" {...rest} />;
}

function DropdownMenuPortal({ ...rest }) {
  return <DropdownPortalSlot data-slot="dropdown-menu-portal" {...rest} />;
}

function DropdownMenuTrigger({ ...rest }) {
  return <DropdownTriggerSlot data-slot="dropdown-menu-trigger" {...rest} />;
}

function DropdownMenuContent({ className, sideOffset = 4, ...rest }) {
  return (
    <DropdownPortalSlot>
      <DropdownContentSlot
        data-slot="dropdown-menu-content"
        sideOffset={sideOffset}
        className={classNames(
          `bg-popover text-popover-foreground data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 z-50 max-h-(--radix-dropdown-menu-content-available-height) min-w-[8rem] origin-(--radix-dropdown-menu-content-transform-origin) overflow-x-hidden overflow-y-auto rounded-md border p-1 shadow-lg`,
          className,
        )}
        {...rest}
      />
    </DropdownPortalSlot>
  );
}

function DropdownMenuItem({ className, inset, variant = `default`, ...rest }) {
  return (
    <DropdownItemSlot
      data-slot="dropdown-menu-item"
      data-inset={inset}
      data-variant={variant}
      className={classNames(
        `focus:bg-accent focus:text-accent-foreground data-[variant=destructive]:text-destructive data-[variant=destructive]:focus:bg-destructive/10 dark:data-[variant=destructive]:focus:bg-destructive/20 data-[variant=destructive]:focus:text-destructive data-[variant=destructive]:*:[svg]:!text-destructive [&_svg:not([class*='text-'])]:text-muted-foreground relative flex cursor-default items-center gap-2 rounded-sm px-2 py-1.5 text-sm outline-hidden select-none data-[disabled]:pointer-events-none data-[disabled]:opacity-50 data-[inset]:pl-8 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4`,
        className,
      )}
      {...rest}
    />
  );
}

function DropdownMenuRadioGroup({ ...rest }) {
  return <DropdownRadioGroupSlot data-slot="dropdown-menu-radio-group" {...rest} />;
}

function DropdownMenuRadioItem({ className, children, ...rest }) {
  return (
    <DropdownRadioItemSlot
      data-slot="dropdown-menu-radio-item"
      className={classNames(
        `focus:bg-accent focus:text-accent-foreground relative flex cursor-default items-center gap-2 rounded-sm py-1.5 pr-2 pl-8 text-sm outline-hidden select-none data-[disabled]:pointer-events-none data-[disabled]:opacity-50 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4`,
        className,
      )}
      {...rest}
    >
      <span className="pointer-events-none absolute left-2 flex size-3.5 items-center justify-center">
        <DropdownIndicatorSlot>
          <CircleIcon className="size-2 fill-current" />
        </DropdownIndicatorSlot>
      </span>
      {children}
    </DropdownRadioItemSlot>
  );
}

function DropdownMenuLabel({ className, inset, ...rest }) {
  return (
    <DropdownLabelSlot
      data-slot="dropdown-menu-label"
      data-inset={inset}
      className={classNames(`px-2 py-1.5 text-sm font-medium data-[inset]:pl-8`, className)}
      {...rest}
    />
  );
}

function DropdownMenuSeparator({ className, ...rest }) {
  return (
    <DropdownSeparatorSlot
      data-slot="dropdown-menu-separator"
      className={classNames(`bg-border -mx-1 my-1 h-px`, className)}
      {...rest}
    />
  );
}

function DropdownMenuSub({ ...rest }) {
  return <DropdownSubSlot data-slot="dropdown-menu-sub" {...rest} />;
}

function DropdownMenuSubTrigger({ className, inset, children, ...rest }) {
  return (
    <DropdownSubTriggerSlot
      data-slot="dropdown-menu-sub-trigger"
      data-inset={inset}
      className={classNames(
        `focus:bg-accent focus:text-accent-foreground data-[state=open]:bg-accent data-[state=open]:text-accent-foreground [&_svg:not([class*='text-'])]:text-muted-foreground flex cursor-default items-center gap-2 rounded-sm px-2 py-1.5 text-sm outline-hidden select-none data-[inset]:pl-8 [&_svg]:pointer-events-none [&_svg]:shrink-0 [&_svg:not([class*='size-'])]:size-4`,
        className,
      )}
      {...rest}
    >
      {children}
      <ChevronRightIcon className="ml-auto size-4" />
    </DropdownSubTriggerSlot>
  );
}

function DropdownMenuSubContent({ className, ...rest }) {
  return (
    <DropdownSubContentSlot
      data-slot="dropdown-menu-sub-content"
      className={classNames(
        `bg-popover text-popover-foreground data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2 z-50 min-w-[8rem] origin-(--radix-dropdown-menu-content-transform-origin) overflow-hidden rounded-md border p-1 shadow-lg`,
        className,
      )}
      {...rest}
    />
  );
}

export {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuPortal,
  DropdownMenuRadioGroup,
  DropdownMenuRadioItem,
  DropdownMenuSeparator,
  DropdownMenuSub,
  DropdownMenuSubContent,
  DropdownMenuSubTrigger,
  DropdownMenuTrigger,
};
