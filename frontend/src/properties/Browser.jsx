import {
  $I,
  $_,
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
  Agt,
  AlignmentAction,
  AlignmentButton,
  BH,
  BlocksIcon,
  Button,
  DU,
  DialogDescriptionSlot,
  DiamondMinusIcon,
  DiamondPlusIcon,
  FI,
  FieldLabel,
  FocusIcon,
  FormattedMessage,
  GDn,
  J,
  JWe,
  KDn,
  LH,
  Maximize2Icon,
  Mgt,
  ModalContent,
  ModalDescription,
  ModalFooter,
  ModalHeader,
  ModalTitle,
  Ngt,
  On,
  PickedElements,
  Popover,
  PopoverTrigger,
  PropertyButton,
  PropertyCheckbox,
  PropertyGroup,
  PropertyInput,
  PropertyPopover,
  PropertyRow,
  PropertySelect,
  QS,
  React,
  S_t,
  SettingsIcon,
  Sn,
  SquareDashedIcon,
  StyleStrip,
  Tgt,
  Tooltip,
  ZS,
  bTn,
  cEn,
  cM,
  classNames,
  defineMessages,
  e1,
  eC,
  iC,
  iEn,
  jsxRuntime,
  l5,
  platform,
  q4,
  rw,
  sEn,
  sU,
  useIntl,
  useProperty,
  useSceneManager,
  x_t,
  yTn,
  zH,
} from "../runtime.js";

function BrowserProperty() {
  let intl = useIntl(),
    [value, value2] = useProperty(J.url),
    result = DU(value, ``),
    result2 = LH(J.deviceId),
    value3 = result2 === rw ? `responsive` : (result2.resolved ?? `responsive`),
    result3 = LH(J.pageZoom),
    value4 = result3 === rw ? 1 : (result3.resolved ?? 1),
    result4 = BH(),
    result5 = LH(sEn),
    value5;
  result4 === 1 && result5 !== rw && (value5 = result5);
  let sceneManager = useSceneManager(),
    result6 = sU(iC),
    result7 = LH(cEn),
    value6 = result7 === rw ? void 0 : result7,
    result8 = On(value3),
    items = [];
  for (let value7 of GDn)
    value7 >= result8 &&
      items.push({
        value: value7,
        label: intl.formatNumber(value7, {
          style: `percent`,
        }),
      });
  let result9 = Sn.map((item) => {
      let value7 = KDn[item.id];
      return {
        value: item.id,
        label: value7 ? intl.formatMessage(value7) : item.label,
      };
    }),
    result10 = intl.formatMessage({
      id: `properties.browser.openInSidebar`,
      defaultMessage: `Open in sidebar`,
    });
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.browser.title`,
          defaultMessage: `Browser`,
        })}
      >
        {result6 && value5 && (
          <Tooltip content={result10}>
            <Button
              variant="ghost"
              size="icon"
              className="size-6"
              aria-label={result10}
              onClick={() => sceneManager.eventEmitter.emit(`openBrowserNodePanel`, value5)}
            >
              <Maximize2Icon className="size-3.5" />
            </Button>
          </Tooltip>
        )}
      </PropertyRow>
      <div className="flex flex-col gap-1.5">
        <FieldLabel label="URL">
          <PropertyInput
            value={result === rw ? result : e1(result, false, sceneManager.documentManager.document.uri)}
            placeholder={intl.formatMessage({
              id: `properties.browser.urlPlaceholder`,
              defaultMessage: `Search or enter a URL`,
            })}
            onCommit={(event) => {
              let result11 = $_(
                event.trim(),
                sceneManager.documentManager.document.uri,
                sceneManager.config.data.browserSearchEngine,
              );
              result11 !== result && (result11 !== `` || result !== rw) && value2(result11);
            }}
          />
        </FieldLabel>
        {value5 != null && (
          <jsxRuntime.Fragment>
            <FieldLabel
              label={intl.formatMessage({
                id: `properties.browser.device`,
                defaultMessage: `Device`,
              })}
            >
              <PropertySelect
                aria-label={intl.formatMessage({
                  id: `properties.browser.deviceLabel`,
                  defaultMessage: `Browser device`,
                })}
                value={value3}
                options={result9}
                onChange={(event) => {
                  FI(sceneManager, (arg1) => {
                    value5.setDevice(arg1, event);
                  });
                }}
              />
            </FieldLabel>
            <FieldLabel
              label={intl.formatMessage({
                id: `properties.browser.zoom`,
                defaultMessage: `Zoom`,
              })}
            >
              <PropertySelect
                aria-label={intl.formatMessage({
                  id: `properties.browser.zoomLabel`,
                  defaultMessage: `Browser zoom`,
                })}
                value={value4}
                options={items}
                onChange={(event) => {
                  FI(sceneManager, (arg1) => {
                    value5.setPageZoom(arg1, event);
                  });
                }}
              />
            </FieldLabel>
          </jsxRuntime.Fragment>
        )}
      </div>
      {value5 != null && value6 != null && (
        <div className="grid min-w-0 gap-1.5">
          <div className="flex min-w-0 items-center rounded-sm border border-input p-1">
            <PickedElements
              pick={value6}
              onSelect={(event) => {
                sceneManager.eventEmitter.emit(`selectBrowserNodePickerPath`, value5, event);
              }}
            />
          </div>
          <div
            className={`flex min-w-0 items-center overflow-hidden rounded-sm border border-input p-1 [&>div]:p-0`}
          >
            <StyleStrip picked={value6.element} />
          </div>
        </div>
      )}
    </PropertyGroup>
  );
}

var JDn = {
  name: `Browser`,
  useAvailable() {
    return zH(J.url);
  },
  Panel: BrowserProperty,
};
var CollapseContext = (0, React.createContext)({
  isCollapsed: false,
});
function XDn() {
  return React.useContext(CollapseContext);
}

var ZDn = l5.map((item) => ({
  value: item.id,
  label: item.label,
}));
function CodeSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    result = BH(),
    { onToggleBrowserView } = XDn(),
    [value, value2] = cM(`codeExportFormatter`),
    [value3, value4] = cM(`codeExportIncludeHtmlScaffold`),
    [value5, value6] = cM(`codeExportCenterHtmlBodyContents`),
    [value7, value8] = cM(`codeExportAskUserWhereToExport`),
    [value9, value10] = cM(`codeExportOpenInBrowserAfterExport`),
    [value11, value12] = cM(`codeExportIncludeLayerNames`),
    [value13, value14] = cM(`codeExportIncludeLayerIds`),
    [value15, value16] = cM(`codeExportAssetMode`),
    [open, setOpen] = React.useState(false),
    result2 = JWe.map((item) => ({
      value: item.id,
      label: intl.formatMessage(item.label),
    }));
  return (
    <PropertyGroup>
      <PropertyRow
        title={intl.formatMessage({
          id: `properties.code.title`,
          defaultMessage: `Code`,
        })}
      >
        <Popover>
          <PopoverTrigger asChild>
            <AlignmentButton
              icon={SettingsIcon}
              tooltip={intl.formatMessage({
                id: `properties.code.settings`,
                defaultMessage: `Code export settings`,
              })}
              aria-label={intl.formatMessage({
                id: `properties.code.settings`,
                defaultMessage: `Code export settings`,
              })}
            />
          </PopoverTrigger>
          <PropertyPopover className="w-[264px] p-3" align="end">
            <div className="space-y-2">
              <div className="text-xxs font-medium">
                <FormattedMessage id="properties.code.exportSettings" defaultMessage="Export Settings" />
              </div>
              <div className="space-y-1.5">
                <div className="space-y-1">
                  <div className="text-xxs text-muted-foreground">
                    <FormattedMessage id="properties.code.assets" defaultMessage="Assets" />
                  </div>
                  <PropertySelect
                    aria-label={intl.formatMessage({
                      id: `properties.code.assetModeLabel`,
                      defaultMessage: `Select asset export mode`,
                    })}
                    value={value15}
                    options={result2}
                    onChange={value16}
                  />
                </div>
                <PropertyCheckbox
                  id="include-html-scaffold"
                  label={intl.formatMessage({
                    id: `properties.code.includeHtmlScaffold`,
                    defaultMessage: `Include HTML scaffold`,
                  })}
                  checked={value3}
                  onChange={value4}
                />
                <PropertyCheckbox
                  id="center-html-body-contents"
                  label={intl.formatMessage(
                    {
                      id: `properties.code.centerBodyContents`,
                      defaultMessage: `Center {tag} contents`,
                    },
                    {
                      tag: `<body>`,
                    },
                  )}
                  checked={value5}
                  onChange={value6}
                />
                <PropertyCheckbox
                  id="ask-user-where-to-export"
                  label={intl.formatMessage({
                    id: `properties.code.askWhereToExport`,
                    defaultMessage: `Ask user where to export the file`,
                  })}
                  checked={value7}
                  onChange={value8}
                />
                <PropertyCheckbox
                  id="open-in-browser-after-export"
                  label={intl.formatMessage({
                    id: `properties.code.openInBrowserAfterExport`,
                    defaultMessage: `Open in Browser after Export`,
                  })}
                  checked={value9}
                  onChange={value10}
                />
                <PropertyCheckbox
                  id="include-layer-names"
                  label={intl.formatMessage({
                    id: `properties.code.includeLayerNames`,
                    defaultMessage: `Include layer names`,
                  })}
                  checked={value11}
                  onChange={value12}
                />
                <PropertyCheckbox
                  id="include-layer-ids"
                  label={intl.formatMessage({
                    id: `properties.code.includeLayerIds`,
                    defaultMessage: `Include layer IDs`,
                  })}
                  checked={value13}
                  onChange={value14}
                />
              </div>
            </div>
          </PropertyPopover>
        </Popover>
      </PropertyRow>
      <div className="space-y-1.5">
        <div className="flex w-full flex-col gap-1.5">
          <PropertySelect
            aria-label={intl.formatMessage({
              id: `properties.code.formatLabel`,
              defaultMessage: `Select code export format`,
            })}
            value={value}
            options={ZDn}
            onChange={value2}
          />
          <div className="flex w-full gap-1.5">
            <Tooltip
              content={intl.formatMessage({
                id: `properties.code.copyHtml`,
                defaultMessage: `Copy HTML`,
              })}
              shortcut={$I(x_t)}
            >
              <PropertyButton
                disabled={result === 0}
                onClick={() => sceneManager.actions.run(x_t)}
                className="flex-1"
              >
                <FormattedMessage id="properties.code.copyHtml" defaultMessage="Copy HTML" />
              </PropertyButton>
            </Tooltip>
            <PropertyButton
              disabled={result === 0}
              onClick={() => sceneManager.actions.run(S_t)}
              className="flex-1"
            >
              <FormattedMessage id="properties.code.exportHtml" defaultMessage="Export HTML" />
            </PropertyButton>
          </div>
          <PropertyButton
            onClick={() => {
              platform.isElectron && !platform.isVSCode ? onToggleBrowserView?.() : setOpen(true);
            }}
            className="w-full"
          >
            <FormattedMessage
              id="properties.code.importViaBrowser"
              defaultMessage="Import Web via Browser"
            />
          </PropertyButton>
        </div>
      </div>
      <DialogDescriptionSlot open={open} onOpenChange={setOpen}>
        <ModalContent className="max-w-sm">
          <ModalHeader className="text-left">
            <ModalTitle className="text-base">
              <FormattedMessage
                id="properties.code.importFromBrowserTitle"
                defaultMessage="Import from Browser"
              />
            </ModalTitle>
            <ModalDescription className="text-xs">
              <FormattedMessage
                id="properties.code.importFromBrowserDescription"
                defaultMessage="This feature is available only in the desktop version, or you can also use OpenCanvas Chrome Extension to import from browser."
              />
            </ModalDescription>
          </ModalHeader>
          <ModalFooter className="mt-3 flex-row justify-end">
            <PropertyButton variant={yTn.Primary} size={bTn.Large} onClick={() => setOpen(false)}>
              <FormattedMessage id="properties.code.ok" defaultMessage="OK" />
            </PropertyButton>
          </ModalFooter>
        </ModalContent>
      </DialogDescriptionSlot>
    </PropertyGroup>
  );
}

var $Dn = {
  name: `Code`,
  useAvailable() {
    return LH(iEn) !== `browser`;
  },
  Panel: CodeSection,
};
function eOn() {
  let value = BH() === 1;
  return {
    isInstance: sU(eC) && value,
    isComponent: sU(QS) && value,
    canCreateComponent: sU(ZS) && value,
    canCreateVariants: sU(Tgt),
    canGoToComponent: sU(Agt),
    canMakeSlot: sU(Mgt) && value,
    canRemoveSlot: sU(Ngt) && value,
  };
}

function ComponentSection() {
  let intl = useIntl(),
    sceneManager = useSceneManager(),
    {
      isInstance,
      isComponent,
      canCreateComponent,
      canCreateVariants,
      canGoToComponent,
      canMakeSlot,
      canRemoveSlot,
    } = eOn();
  return (
    <div className="grid gap-2 pl-3 pr-3.5 pb-2 no-drag">
      {(canMakeSlot || canRemoveSlot || isInstance || isComponent || canCreateComponent) && (
        <div className="flex gap-2">
          {(canMakeSlot || canRemoveSlot) && (
            <AlignmentButton
              icon={SquareDashedIcon}
              tooltip={
                canRemoveSlot
                  ? intl.formatMessage({
                      id: `properties.component.removeSlot`,
                      defaultMessage: `Remove slot`,
                    })
                  : intl.formatMessage({
                      id: `properties.component.makeSlot`,
                      defaultMessage: `Make slot`,
                    })
              }
              className={canRemoveSlot ? `bg-purple/[0.12] text-purple dark:bg-purple/[0.2]` : void 0}
              onClick={() => {
                canMakeSlot ? sceneManager.actions.run(Mgt) : sceneManager.actions.run(Ngt);
              }}
            />
          )}
          {isInstance && (
            <div className="flex items-center gap-2">
              {canGoToComponent && <AlignmentAction action={Agt} icon={FocusIcon} />}
              <AlignmentAction
                action={eC}
                icon={DiamondMinusIcon}
                tooltip={intl.formatMessage({
                  id: `properties.component.detachInstance`,
                  defaultMessage: `Detach instance`,
                })}
              />
            </div>
          )}
          {isComponent && (
            <PropertyButton className="flex-1" onClick={() => sceneManager.actions.run(QS)}>
              <DiamondMinusIcon className="size-3.5" />
              {` `}
              <FormattedMessage
                id="properties.component.detachComponent"
                defaultMessage="Detach Component"
              />
            </PropertyButton>
          )}
          {canCreateComponent && (
            <PropertyButton className="flex-1" onClick={() => sceneManager.actions.run(ZS)}>
              <DiamondPlusIcon className="size-3.5" />
              {` `}
              <FormattedMessage
                id="properties.component.createComponent"
                defaultMessage="Create Component"
              />
            </PropertyButton>
          )}
        </div>
      )}
      {canCreateVariants && (
        <PropertyButton onClick={() => sceneManager.actions.run(Tgt)}>
          <BlocksIcon className="size-3.5" />
          {` `}
          <FormattedMessage id="properties.component.createVariants" defaultMessage="Create Variants" />
        </PropertyButton>
      )}
    </div>
  );
}

var nOn = {
  name: `Component`,
  useAvailable() {
    let result = eOn();
    return (
      result.isInstance ||
      result.isComponent ||
      result.canCreateComponent ||
      result.canCreateVariants ||
      result.canMakeSlot ||
      result.canRemoveSlot
    );
  },
  Panel: ComponentSection,
};
function TextArea({ className, ...rest }) {
  return (
    <textarea
      data-slot="textarea"
      className={classNames(
        `border-input placeholder:text-muted-foreground focus-visible:border-ring focus-visible:ring-ring/50 aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive dark:bg-input/30 flex field-sizing-content min-h-16 w-full rounded-md border bg-transparent px-3 py-2 text-base shadow-xs transition-[color,box-shadow] outline-none focus-visible:ring-[3px] disabled:cursor-not-allowed disabled:opacity-50 md:text-sm`,
        className,
      )}
      {...rest}
    />
  );
}

function ContextSection() {
  let intl = useIntl(),
    [value, value2] = useProperty(J.context),
    value3 = value === rw ? void 0 : value.value;
  return (
    <Accordion
      className="pl-4 pr-3.5 pt-2 pb-2 has-[[data-slot=accordion-item][data-state=open]]:pb-[15px] border-t border-foreground/[0.06] no-drag"
      type="single"
      defaultValue={(value3?.length ?? 0) === 0 ? void 0 : `context`}
      collapsible
      key={value3}
    >
      <AccordionItem value="context">
        <AccordionTrigger
          className={`!text-secondary-foreground dark:!text-foreground text-xxs font-medium p-0 pr-1 h-[22px] items-center [&>svg]:translate-y-0 rounded-sm focus-visible:ring-0 focus-visible:focus-ring`}
        >
          <FormattedMessage id="properties.context.title" defaultMessage="Context" />
        </AccordionTrigger>
        <AccordionContent className="p-0 pt-1.5">
          <TextArea
            className="!text-xxs !leading-4 rounded-sm px-2 py-[3px] field-sizing-content min-h-14 max-h-20 focus-visible:ring-0 focus-visible:border-light-blue"
            onBlur={(event) => {
              value2(event.target.value);
            }}
            defaultValue={value3}
            placeholder={intl.formatMessage({
              id: `properties.context.placeholder`,
              defaultMessage: `Context information`,
            })}
          />
        </AccordionContent>
      </AccordionItem>
    </Accordion>
  );
}

var aOn = {
  name: `Context`,
  useAvailable() {
    return BH() === 1;
  },
  Panel: ContextSection,
};
var RU = defineMessages({
  generateImage: {
    id: `properties.deferredGeneration.operationGenerateImage`,
    defaultMessage: `Generate image`,
  },
  generateSvg: {
    id: `properties.deferredGeneration.operationGenerateSvg`,
    defaultMessage: `Generate SVG`,
  },
  generateIcon: {
    id: `properties.deferredGeneration.operationGenerateIcon`,
    defaultMessage: `Generate icon`,
  },
  removeBackground: {
    id: `properties.deferredGeneration.operationRemoveBackground`,
    defaultMessage: `Remove background`,
  },
  replaceBackground: {
    id: `properties.deferredGeneration.operationReplaceBackground`,
    defaultMessage: `Replace background`,
  },
  vectorizeImage: {
    id: `properties.deferredGeneration.operationVectorizeImage`,
    defaultMessage: `Vectorize image`,
  },
});
function oOn(arg1) {
  switch (arg1) {
    case q4.GenerateImage:
      return RU.generateImage;
    case q4.GenerateSvg:
      return RU.generateSvg;
    case q4.GenerateIcon:
      return RU.generateIcon;
    case q4.RemoveBackground:
      return RU.removeBackground;
    case q4.ReplaceBackground:
      return RU.replaceBackground;
    case q4.VectorizeImage:
      return RU.vectorizeImage;
    default:
      throw Error(`Unhandled generation operation ${arg1}`);
  }
}

export { $Dn, CollapseContext, JDn, TextArea, XDn, aOn, nOn, oOn };
