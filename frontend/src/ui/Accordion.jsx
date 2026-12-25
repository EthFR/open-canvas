import {
  AccordionContentSlot,
  AccordionHeaderSlot,
  AccordionItemSlot,
  AccordionPrimitive,
  AccordionTriggerSlot,
  ChevronDownIcon,
  classNames,
} from "../runtime.js";

function Accordion({ ...rest }) {
  return <AccordionPrimitive data-slot="accordion" {...rest} />;
}

function AccordionItem({ className, ...rest }) {
  return (
    <AccordionItemSlot
      data-slot="accordion-item"
      className={classNames(`border-b last:border-b-0`, className)}
      {...rest}
    />
  );
}

function AccordionTrigger({ className, children, ...rest }) {
  return (
    <AccordionHeaderSlot className="flex">
      <AccordionTriggerSlot
        data-slot="accordion-trigger"
        className={classNames(
          `focus-visible:border-ring focus-visible:ring-ring/50 flex flex-1 items-start justify-between gap-4 rounded-md py-4 text-left text-sm font-medium transition-all outline-none hover:underline focus-visible:ring-[3px] disabled:pointer-events-none disabled:opacity-50 [&[data-state=open]>svg]:rotate-180`,
          className,
        )}
        {...rest}
      >
        {children}
        <ChevronDownIcon className="text-muted-foreground pointer-events-none size-4 shrink-0 translate-y-0.5 transition-transform duration-200" />
      </AccordionTriggerSlot>
    </AccordionHeaderSlot>
  );
}

function AccordionContent({ className, children, ...rest }) {
  return (
    <AccordionContentSlot
      data-slot="accordion-content"
      className="data-[state=closed]:animate-accordion-up data-[state=open]:animate-accordion-down overflow-hidden text-sm"
      {...rest}
    >
      <div className={classNames(`pt-0 pb-4`, className)}>{children}</div>
    </AccordionContentSlot>
  );
}

export { Accordion, AccordionContent, AccordionItem, AccordionTrigger };
