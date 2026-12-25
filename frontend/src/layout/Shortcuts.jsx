import {
  Fmr,
  FormattedMessage,
  Imr,
  ModalContent,
  ModalHeader,
  ModalTitle,
  React,
  ShortcutKeys,
  TabsContent,
  TabsContentSlot,
  TabsList,
  TabsTrigger,
  classNames,
  jsxRuntime,
  useIntl,
  useSceneManager,
} from "../runtime.js";

function ShortcutSections({ sections }) {
  let intl = useIntl(),
    sceneManager = useSceneManager();
  return (
    <div className="columns-2 @max-[520px]:columns-1 gap-8">
      {sections.map((item) => (
        <div
          className={classNames(`space-y-1.5 mb-4`, item.category != null && `break-inside-avoid`)}
          key={item.category?.id ?? `ungrouped`}
        >
          {item.category != null && (
            <div className="text-sm font-semibold text-foreground">
              <FormattedMessage {...item.category} />
            </div>
          )}
          {item.shortcuts.map((item2) => {
            if (
              (item2.requiresFlag != null && !sceneManager.isFeatureEnabled(item2.requiresFlag)) ||
              item2.hidden === true
            )
              return null;
            let icon = item2.icon,
              result = item2.keys.map((item3) => item3.map((item4) => Imr(intl, item4)));
            return (
              <div
                className="flex items-center gap-3"
                key={`${result.flat().join(`+`)} ${item2.description.id}`}
              >
                <div className="flex flex-1 min-w-0 items-center gap-2">
                  {icon != null &&
                    jsxRuntime.jsx(icon, {
                      className: `w-3.5 h-3.5 shrink-0 text-muted-foreground`,
                    })}
                  <span className="text-xs text-muted-foreground">
                    <FormattedMessage {...item2.description} />
                  </span>
                </div>
                <div className="flex shrink-0 items-center justify-end gap-1">
                  {result.map((item3, index) => (
                    <React.Fragment key={item3.join(`+`)}>
                      {index > 0 && (
                        <span className="px-0.5 text-xs text-muted-foreground">
                          <FormattedMessage
                            id="shortcuts.or"
                            defaultMessage="or"
                            description="Between two alternative key combinations"
                          />
                        </span>
                      )}
                      <ShortcutKeys keys={item3} />
                    </React.Fragment>
                  ))}
                </div>
              </div>
            );
          })}
        </div>
      ))}
    </div>
  );
}

function ShortcutsDialog() {
  return (
    <ModalContent
      className={`@container [-webkit-font-smoothing:antialiased] !max-w-[min(660px,calc(100vw-16px))] !w-[calc(100vw-16px)] h-[490px] max-h-[90vh] overflow-hidden p-0 gap-0 !duration-0 data-[state=open]:!animate-none data-[state=closed]:!animate-none data-[state=open]:!zoom-in-100 data-[state=closed]:!zoom-out-100 data-[state=open]:!translate-x-[-50%] data-[state=closed]:!translate-x-[-50%] data-[state=open]:!translate-y-[-50%] data-[state=closed]:!translate-y-[-50%] flex flex-col [&>button]:top-[18px] [&>button]:right-4`}
    >
      <TabsContentSlot defaultValue={Fmr[0].id} className="flex flex-1 min-h-0 flex-col">
        <ModalHeader className="flex shrink-0 flex-col space-y-0 px-4 py-2.5 pr-12 text-left">
          <ModalTitle className="truncate text-base leading-7 font-semibold">
            <FormattedMessage id="shortcuts.title" defaultMessage="Keyboard Shortcuts" />
          </ModalTitle>
        </ModalHeader>
        <div className="shrink-0 border-b border-border px-4 pb-2.5">
          <TabsList className="h-8 w-full gap-1 rounded-lg border p-1">
            {Fmr.map((item) => (
              <TabsTrigger
                value={item.id}
                className="h-6 min-w-0 flex-auto rounded-md px-3 @max-[560px]:px-2 py-0 text-[13px] font-medium text-muted-foreground"
                key={item.id}
              >
                <span className="truncate">
                  <FormattedMessage {...item.label} />
                </span>
              </TabsTrigger>
            ))}
          </TabsList>
        </div>
        {Fmr.map((item) => (
          <TabsContent
            value={item.id}
            className="mt-0 flex-1 min-h-0 overflow-y-auto px-4 py-4"
            key={item.id}
          >
            <ShortcutSections sections={item.sections} />
          </TabsContent>
        ))}
      </TabsContentSlot>
    </ModalContent>
  );
}

export { ShortcutsDialog };
