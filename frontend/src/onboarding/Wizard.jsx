import {
  AgentSettings,
  AgentSetupCard,
  ArrowLeftIcon,
  ArrowRightIcon,
  BracesIcon,
  Button,
  CheckIcon,
  ComponentIcon,
  CopyIcon,
  CuboidIcon,
  DZ,
  Dialog,
  DialogCloseSlot,
  DialogDescriptionSlot,
  DialogPortalSlot,
  DialogTitleSlot,
  DownloadIcon,
  EditorToaster,
  FormattedMessage,
  GaugeIcon,
  Gmr,
  IpcSingleton,
  Kmr,
  LayersIcon,
  Logger,
  MaximizeIcon,
  ModalDescription,
  ModalTitle,
  Mu,
  OZ,
  PaletteIcon,
  PenLogo,
  PenToolIcon,
  PresentationIcon,
  Qj,
  RJt,
  React,
  SparklesIcon,
  SquareDashedIcon,
  TerminalIcon,
  TooltipPopup,
  TooltipPortal,
  TooltipPositioner,
  TooltipRoot,
  TooltipTrigger,
  Urn,
  VKt,
  Wmr,
  Wqt,
  XIcon,
  XO,
  b6r,
  bxr,
  cM,
  cYt,
  classNames,
  cpr,
  defineMessages,
  eWt,
  fKt,
  jsxRuntime,
  mYt,
  mqt,
  oYt,
  platform,
  qKt,
  qP,
  qmr,
  uWt,
  useAnalytics,
  useAppShell,
  useIntl,
  vxr,
  w$,
  xxr,
  yxr,
} from "../runtime.js";

function OnboardingIntro() {
  let intl = useIntl(),
    result = XO(),
    items = [
      {
        ...qP.x,
        icon: (
          <img src={`${result}images/onboarding/community-x.webp`} alt="" className="object-contain" />
        ),
      },
      {
        ...qP.discord,
        icon: (
          <img
            src={`${result}images/onboarding/community-discord.webp`}
            alt=""
            className="object-contain"
          />
        ),
      },
    ];
  return (
    <nav
      aria-label={intl.formatMessage({
        id: `onboarding.community.nav`,
        defaultMessage: `Connect with OpenCanvas`,
      })}
      className="grid grid-cols-3 gap-[clamp(8px,3vw,40px)] w-full max-w-[880px] mx-auto my-auto py-10"
    >
      {items.map(({ label, url, icon }) => (
        <a
          href={url}
          target="_blank"
          rel="noopener noreferrer"
          className={yxr}
          onClick={(event) => {
            event.preventDefault();
            IpcSingleton.getIPC().notify(`open-external-url`, {
              url,
            });
          }}
          key={url}
        >
          <span className={bxr}>{icon}</span>
          <span className={xxr}>{intl.formatMessage(label)}</span>
        </a>
      ))}
      <TooltipRoot disableHoverablePopup>
        <TooltipTrigger
          render={
            <button
              type="button"
              className={yxr}
              onClick={async () => {
                try {
                  await navigator.clipboard.writeText(vxr);
                  Qj.success(
                    intl.formatMessage({
                      id: `onboarding.community.emailCopied`,
                      defaultMessage: `Email address copied`,
                    }),
                  );
                } catch (error) {
                  Mu(error);
                  Qj.error(
                    intl.formatMessage({
                      id: `onboarding.community.emailCopyFailed`,
                      defaultMessage: `Couldn’t copy email address`,
                    }),
                  );
                }
              }}
            >
              <span className={bxr}>
                <img
                  src={`${result}images/onboarding/community-email.webp`}
                  alt=""
                  className="object-contain"
                />
              </span>
              <span className={xxr}>
                <FormattedMessage
                  id="onboarding.community.emailUs"
                  defaultMessage="Email us: {email}"
                  values={{
                    email: vxr,
                  }}
                />
              </span>
            </button>
          }
        />
        <TooltipPortal>
          <TooltipPositioner className="z-[301]" side="top" sideOffset={6}>
            <TooltipPopup className="rounded-md bg-primary px-3 py-1.5 text-xs text-primary-foreground shadow-md">
              <FormattedMessage
                id="onboarding.community.clickToCopy"
                defaultMessage="Click to copy email address"
              />
            </TooltipPopup>
          </TooltipPositioner>
        </TooltipPortal>
      </TooltipRoot>
    </nav>
  );
}

var onboardingMcpLogger = new Logger(`editor:onboarding-mcp`);
var wxr = {
  claudeCodeCLI: `claude`,
  claudeDesktop: `claude`,
  codexCLI: `codex`,
  geminiCLI: `gemini`,
  antigravity: `antigravity`,
  antigravityIDE: `antigravity`,
  openCodeCLI: `opencode`,
  kiroCLI: `kiro`,
  copilotIDE: `github-copilot`,
};
function Txr(arg1) {
  try {
    return JSON.stringify(JSON.parse(arg1), null, 2);
  } catch {
    return arg1;
  }
}

function OnboardingIntegrations({ integrations, mcpConfig, onToggleIntegration }) {
  let intl = useIntl(),
    [open, setOpen] = React.useState(false),
    [state, setState] = React.useState(`idle`),
    ref = React.useRef(null),
    value = mcpConfig.trim() ? Txr(mcpConfig) : ``;
  React.useEffect(() => {
    if (state !== `copied`) return;
    let result = setTimeout(() => setState(`idle`), 2500);
    return () => clearTimeout(result);
  }, [state]);
  let handleOpenChange = (arg1) => {
      setOpen(arg1);
      arg1 || setState(`idle`);
    },
    handleAction = async () => {
      try {
        await navigator.clipboard.writeText(value);
        setState(`copied`);
      } catch (error) {
        onboardingMcpLogger.error(`Failed to copy the MCP configuration`, error);
        setState(`error`);
      }
    };
  return (
    <div className="w-full max-w-[760px] mx-auto mt-3 overflow-x-clip">
      <div className="grid grid-cols-4 gap-x-6 gap-y-7 [@media(max-width:560px)]:grid-cols-2">
        {integrations.supported.map((item) => {
          let result = integrations.active.includes(item);
          return (
            <div
              className="flex flex-col gap-3.5 items-center py-3 text-center text-sm leading-normal"
              key={item}
            >
              <AgentSetupCard name={wxr[item] ?? item} icon={TerminalIcon} />
              <span>{Urn[item]}</span>
              <button
                type="button"
                role="switch"
                className="group w-[34px] h-5 p-[3px] rounded-[10px] bg-[#aeb8c1] cursor-pointer transition-colors duration-150 ease-[ease] aria-checked:bg-[#77cc66]"
                aria-label={intl.formatMessage(
                  {
                    id: `onboarding.mcp.enableIntegration`,
                    defaultMessage: `Enable {name}`,
                  },
                  {
                    name: Urn[item],
                  },
                )}
                aria-checked={result}
                onClick={() => onToggleIntegration(item, !result)}
              >
                <span className="block size-3.5 bg-white rounded-full transition-transform duration-150 ease-[ease] group-aria-checked:translate-x-3.5" />
              </button>
            </div>
          );
        })}
      </div>
      <p className="text-[var(--onboarding-muted)] text-xs leading-[1.6] mt-5">
        {integrations.supported.length > 0 ? (
          <FormattedMessage
            id="onboarding.mcp.automaticSetup"
            defaultMessage="OpenCanvas automatically sets up MCP in enabled tools when it starts."
          />
        ) : (
          <FormattedMessage
            id="onboarding.mcp.noIntegrations"
            defaultMessage="No automatic integrations are available. You can connect another tool with the configuration below."
          />
        )}
      </p>
      <div className="border-t border-[var(--onboarding-line)] pt-[22px] mt-[26px]">
        <div className="flex items-center justify-between gap-4 [@media(max-width:560px)]:items-start [@media(max-width:560px)]:flex-col">
          <h2 className="flex items-center gap-2 text-sm font-medium leading-normal">
            <TerminalIcon size={16} />
            <FormattedMessage
              id="onboarding.mcp.otherClient"
              defaultMessage="Connect another MCP client"
            />
          </h2>
          <button
            ref={ref}
            type="button"
            className="inline-flex items-center justify-center gap-1.5 min-h-7 border border-[var(--onboarding-line)] bg-[#ffffff30] rounded-[6px] px-3 py-[5px] text-[var(--onboarding-text)] text-[11px] leading-[1.4] cursor-pointer hover:bg-[#80808018] disabled:opacity-50 disabled:cursor-default"
            disabled={!value}
            onClick={() => setOpen(true)}
          >
            <FormattedMessage id="onboarding.mcp.showConfig" defaultMessage="Show MCP config" />
          </button>
        </div>
        <p className="text-xs leading-[1.6] text-[var(--onboarding-muted)] mt-3">
          <FormattedMessage
            id="onboarding.mcp.pasteConfig"
            defaultMessage="Paste the configuration into your tool’s MCP server settings to connect it to OpenCanvas."
          />
        </p>
        {!value && (
          <output className="text-xs leading-[1.6] text-[var(--onboarding-muted)] mt-3">
            <FormattedMessage
              id="onboarding.mcp.configUnavailable"
              defaultMessage="The MCP configuration is not available yet."
            />
          </output>
        )}
      </div>
      <DialogDescriptionSlot open={open} onOpenChange={handleOpenChange}>
        <DialogCloseSlot>
          <Dialog className="fixed inset-0 z-[400] bg-black/40" />
          <DialogPortalSlot
            className="fixed left-1/2 top-1/2 z-[401] w-[min(560px,calc(100%_-_3rem))] -translate-x-1/2 -translate-y-1/2 rounded-[12px] border border-[var(--onboarding-line)] bg-[#f7f7f8] dark:bg-[#1f2328] text-[var(--onboarding-text)] p-5 shadow-[0_16px_40px_rgb(0_0_0/18%)]"
            onCloseAutoFocus={(event) => {
              event.preventDefault();
              ref.current?.focus({
                preventScroll: true,
              });
            }}
            onEscapeKeyDown={(event) => {
              event.preventDefault();
              handleOpenChange(false);
            }}
          >
            <div className="flex items-center gap-2.5">
              <ModalTitle className="text-[15px] font-medium tracking-tight">
                <FormattedMessage id="onboarding.mcp.configTitle" defaultMessage="MCP configuration" />
              </ModalTitle>
              <button
                type="button"
                className="ml-auto inline-flex items-center justify-center gap-1.5 min-h-7 border border-[var(--onboarding-line)] bg-[#ffffff30] rounded-[6px] px-3 py-[5px] text-[var(--onboarding-text)] text-[11px] leading-[1.4] cursor-pointer hover:bg-[#80808018] disabled:opacity-50 disabled:cursor-default"
                onClick={() => void handleAction()}
              >
                {state === `copied` ? <CheckIcon size={14} /> : <CopyIcon size={14} />}
                {state === `copied` ? (
                  <FormattedMessage id="onboarding.mcp.copied" defaultMessage="Copied" />
                ) : (
                  <FormattedMessage id="onboarding.mcp.copy" defaultMessage="Copy" />
                )}
              </button>
              <DialogTitleSlot
                className="grid place-items-center justify-self-end size-[30px] rounded-[6px] text-[var(--onboarding-muted)] cursor-pointer hover:bg-[#80808018] hover:text-[var(--onboarding-text)]"
                aria-label={intl.formatMessage({
                  id: `onboarding.mcp.closeConfig`,
                  defaultMessage: `Close MCP configuration`,
                })}
              >
                <XIcon size={16} />
              </DialogTitleSlot>
            </div>
            <ModalDescription className="mt-2.5 text-xs leading-[1.6] text-[var(--onboarding-muted)]">
              <FormattedMessage
                id="onboarding.mcp.pasteThis"
                defaultMessage="Paste this into your tool’s MCP server settings to connect it to OpenCanvas."
              />
            </ModalDescription>
            <pre className="mt-3.5 px-3.5 py-3 rounded-[8px] bg-[var(--onboarding-card)] overflow-auto max-h-[min(50vh,320px)]">
              <code className="[font-family:ui-monospace,SFMono-Regular,Menlo,Consolas,monospace] text-[11px] leading-[1.55]">
                {value}
              </code>
            </pre>
            {state === `error` && (
              <p
                role="alert"
                className="mt-2.5 text-xs leading-[1.6] text-[#b42318] dark:text-[#fda29b]"
              >
                <FormattedMessage
                  id="onboarding.mcp.copyFailed"
                  defaultMessage="Couldn’t copy the configuration. Try copying again."
                />
              </p>
            )}
            <output className="sr-only">
              {state === `copied` ? (
                <FormattedMessage
                  id="onboarding.mcp.copiedAnnouncement"
                  defaultMessage="MCP configuration copied to clipboard."
                />
              ) : null}
            </output>
          </DialogPortalSlot>
        </DialogCloseSlot>
      </DialogDescriptionSlot>
    </div>
  );
}

var K$ = defineMessages({
  createEveryDetailTitle: {
    id: `onboarding.features.createEveryDetailTitle`,
    defaultMessage: `Create every detail`,
  },
  penToolTitle: {
    id: `onboarding.features.penToolTitle`,
    defaultMessage: `Pen tool`,
  },
  penToolText: {
    id: `onboarding.features.penToolText`,
    defaultMessage: `Draw paths, edit curves, paste SVG.`,
  },
  gradientsTitle: {
    id: `onboarding.features.gradientsTitle`,
    defaultMessage: `Gradients`,
  },
  gradientsText: {
    id: `onboarding.features.gradientsText`,
    defaultMessage: `Linear, radial, angular and mesh.`,
  },
  shadersTitle: {
    id: `onboarding.features.shadersTitle`,
    defaultMessage: `Shaders`,
  },
  shadersText: {
    id: `onboarding.features.shadersText`,
    defaultMessage: `Real-time textures and visual effects.`,
  },
  effectsTitle: {
    id: `onboarding.features.effectsTitle`,
    defaultMessage: `Effects`,
  },
  effectsText: {
    id: `onboarding.features.effectsText`,
    defaultMessage: `Stack shadows and blurs your way.`,
  },
  scaleTitle: {
    id: `onboarding.features.scaleTitle`,
    defaultMessage: `Scale`,
  },
  scaleText: {
    id: `onboarding.features.scaleText`,
    defaultMessage: `Resize text, strokes and effects together.`,
  },
  pixelGridTitle: {
    id: `onboarding.features.pixelGridTitle`,
    defaultMessage: `Pixel grid`,
  },
  pixelGridText: {
    id: `onboarding.features.pixelGridText`,
    defaultMessage: `Snap to pixels and half-pixels.`,
  },
  snappingTitle: {
    id: `onboarding.features.snappingTitle`,
    defaultMessage: `Snapping`,
  },
  snappingText: {
    id: `onboarding.features.snappingText`,
    defaultMessage: `Align edges, centers and spacing.`,
  },
  buildWithStructureTitle: {
    id: `onboarding.features.buildWithStructureTitle`,
    defaultMessage: `Build with structure`,
  },
  flexLayoutTitle: {
    id: `onboarding.features.flexLayoutTitle`,
    defaultMessage: `Flex layout`,
  },
  flexLayoutText: {
    id: `onboarding.features.flexLayoutText`,
    defaultMessage: `Fill, hug, align and position freely.`,
  },
  componentsTitle: {
    id: `onboarding.features.componentsTitle`,
    defaultMessage: `Components`,
  },
  componentsText: {
    id: `onboarding.features.componentsText`,
    defaultMessage: `Reusable symbols with overrides.`,
  },
  componentSlotsTitle: {
    id: `onboarding.features.componentSlotsTitle`,
    defaultMessage: `Component slots`,
  },
  componentSlotsText: {
    id: `onboarding.features.componentSlotsText`,
    defaultMessage: `Flexible content in every instance.`,
  },
  uiLibrariesTitle: {
    id: `onboarding.features.uiLibrariesTitle`,
    defaultMessage: `UI libraries`,
  },
  uiLibrariesText: {
    id: `onboarding.features.uiLibrariesText`,
    defaultMessage: `Share component sets across files.`,
  },
  variablesTitle: {
    id: `onboarding.features.variablesTitle`,
    defaultMessage: `Variables`,
  },
  variablesText: {
    id: `onboarding.features.variablesText`,
    defaultMessage: `Reuse colors, spacing and type.`,
  },
  layersPanelTitle: {
    id: `onboarding.features.layersPanelTitle`,
    defaultMessage: `Layers panel`,
  },
  layersPanelText: {
    id: `onboarding.features.layersPanelText`,
    defaultMessage: `Group, rename, reorder and hide.`,
  },
  builtInDesignSkillsTitle: {
    id: `onboarding.features.builtInDesignSkillsTitle`,
    defaultMessage: `Built-in design skills`,
  },
  builtInDesignSkillsText: {
    id: `onboarding.features.builtInDesignSkillsText`,
    defaultMessage: `Built-in guidance for better design.`,
  },
  feelRightAtHomeTitle: {
    id: `onboarding.features.feelRightAtHomeTitle`,
    defaultMessage: `Feel right at home`,
  },
  smoothPerformanceTitle: {
    id: `onboarding.features.smoothPerformanceTitle`,
    defaultMessage: `Smooth performance`,
  },
  smoothPerformanceText: {
    id: `onboarding.features.smoothPerformanceText`,
    defaultMessage: `Pan, zoom and edit thousands of layers.`,
  },
  familiarShortcutsTitle: {
    id: `onboarding.features.familiarShortcutsTitle`,
    defaultMessage: `Familiar shortcuts`,
  },
  familiarShortcutsText: {
    id: `onboarding.features.familiarShortcutsText`,
    defaultMessage: `The keys you know from Figma & Sketch.`,
  },
  measurementsTitle: {
    id: `onboarding.features.measurementsTitle`,
    defaultMessage: `Measurements`,
  },
  measurementsText: {
    id: `onboarding.features.measurementsText`,
    defaultMessage: `Exact distances, just a hover away.`,
  },
  openDesignFormatTitle: {
    id: `onboarding.features.openDesignFormatTitle`,
    defaultMessage: `Open design format (.pen)`,
  },
  openDesignFormatText: {
    id: `onboarding.features.openDesignFormatText`,
    defaultMessage: `An open format agents can work with.`,
  },
  exportAtAnySizeTitle: {
    id: `onboarding.features.exportAtAnySizeTitle`,
    defaultMessage: `Export at any size`,
  },
  exportAtAnySizeText: {
    id: `onboarding.features.exportAtAnySizeText`,
    defaultMessage: `PDF, PNG, JPEG and WEBP.`,
  },
  slidesPresentationsTitle: {
    id: `onboarding.features.slidesPresentationsTitle`,
    defaultMessage: `Slides & presentations`,
  },
  slidesPresentationsText: {
    id: `onboarding.features.slidesPresentationsText`,
    defaultMessage: `Build decks, organize and present.`,
  },
  shareYourWorkTitle: {
    id: `onboarding.features.shareYourWorkTitle`,
    defaultMessage: `Share your work`,
  },
  shareYourWorkText: {
    id: `onboarding.features.shareYourWorkText`,
    defaultMessage: `Share the latest version with a link.`,
  },
});
var q$ = defineMessages({
  usingTheBuiltInBrowserTitle: {
    id: `onboarding.tour.usingTheBuiltInBrowserTitle`,
    defaultMessage: `Using the built-in browser`,
  },
  usingTheBuiltInBrowserText: {
    id: `onboarding.tour.usingTheBuiltInBrowserText`,
    defaultMessage: `Import any webpage seamlessly.`,
  },
  usingTheBuiltInBrowserHint: {
    id: `onboarding.tour.usingTheBuiltInBrowserHint`,
    defaultMessage: `Open Browser → Import to canvas`,
  },
  usingChromeExtensionTitle: {
    id: `onboarding.tour.usingChromeExtensionTitle`,
    defaultMessage: `Using Chrome extension`,
  },
  usingChromeExtensionText: {
    id: `onboarding.tour.usingChromeExtensionText`,
    defaultMessage: `Open a website in Chrome and bring it onto your canvas.`,
  },
  usingChromeExtensionHint: {
    id: `onboarding.tour.usingChromeExtensionHint`,
    defaultMessage: `Use the OpenCanvas Chrome extension`,
  },
  usingFigmaImportTitle: {
    id: `onboarding.tour.usingFigmaImportTitle`,
    defaultMessage: `Using Figma import`,
  },
  usingFigmaImportText: {
    id: `onboarding.tour.usingFigmaImportText`,
    defaultMessage: `Drop .fig files onto the canvas, or copy and paste from Figma.`,
  },
  usingFigmaImportHint: {
    id: `onboarding.tour.usingFigmaImportHint`,
    defaultMessage: `Your existing designs, ready to edit`,
  },
  workInYourRepositoryTitle: {
    id: `onboarding.tour.workInYourRepositoryTitle`,
    defaultMessage: `Work in your repository`,
  },
  workInYourRepositoryText: {
    id: `onboarding.tour.workInYourRepositoryText`,
    defaultMessage: `Set a local workspace so your agent can build in your existing project.`,
  },
  workInYourRepositoryHint: {
    id: `onboarding.tour.workInYourRepositoryHint`,
    defaultMessage: `Set workspace → Choose your repo folder`,
  },
  importHtmlViaBrowserTitle: {
    id: `onboarding.tour.importHtmlViaBrowserTitle`,
    defaultMessage: `Import HTML via browser`,
  },
  importHtmlViaBrowserText: {
    id: `onboarding.tour.importHtmlViaBrowserText`,
    defaultMessage: `Open a local HTML file in the built-in browser and import it as editable layers.`,
  },
  importHtmlViaBrowserHint: {
    id: `onboarding.tour.importHtmlViaBrowserHint`,
    defaultMessage: `Open Browser → Import to canvas`,
  },
  exportHtmlInstantlyTitle: {
    id: `onboarding.tour.exportHtmlInstantlyTitle`,
    defaultMessage: `Export HTML instantly`,
  },
  exportHtmlInstantlyText: {
    id: `onboarding.tour.exportHtmlInstantlyText`,
    defaultMessage: `Turn any frame into ready-to-use HTML with CSS or Tailwind.`,
  },
  exportHtmlInstantlyHint: {
    id: `onboarding.tour.exportHtmlInstantlyHint`,
    defaultMessage: `Select a frame → Export → HTML`,
  },
});
var Dxr = [
  {
    title: K$.createEveryDetailTitle,
    image: `images/onboarding/features-detail.png`,
    features: [
      {
        icon: PenToolIcon,
        title: K$.penToolTitle,
        text: K$.penToolText,
      },
      {
        icon: PaletteIcon,
        title: K$.gradientsTitle,
        text: K$.gradientsText,
      },
      {
        icon: SparklesIcon,
        title: K$.shadersTitle,
        text: K$.shadersText,
      },
      {
        icon: eWt,
        title: K$.effectsTitle,
        text: K$.effectsText,
      },
      {
        icon: MaximizeIcon,
        title: K$.scaleTitle,
        text: K$.scaleText,
      },
      {
        icon: fKt,
        title: K$.pixelGridTitle,
        text: K$.pixelGridText,
      },
      {
        icon: mqt,
        title: K$.snappingTitle,
        text: K$.snappingText,
      },
    ],
  },
  {
    title: K$.buildWithStructureTitle,
    image: `images/onboarding/features-structure.png`,
    darkImage: `images/onboarding/features-structure-dark.png`,
    features: [
      {
        icon: qKt,
        title: K$.flexLayoutTitle,
        text: K$.flexLayoutText,
      },
      {
        icon: ComponentIcon,
        title: K$.componentsTitle,
        text: K$.componentsText,
      },
      {
        icon: SquareDashedIcon,
        title: K$.componentSlotsTitle,
        text: K$.componentSlotsText,
      },
      {
        icon: oYt,
        title: K$.uiLibrariesTitle,
        text: K$.uiLibrariesText,
      },
      {
        icon: mYt,
        title: K$.variablesTitle,
        text: K$.variablesText,
      },
      {
        icon: LayersIcon,
        title: K$.layersPanelTitle,
        text: K$.layersPanelText,
      },
      {
        icon: CuboidIcon,
        title: K$.builtInDesignSkillsTitle,
        text: K$.builtInDesignSkillsText,
      },
    ],
  },
  {
    title: K$.feelRightAtHomeTitle,
    image: `images/onboarding/features-performance.png`,
    darkImage: `images/onboarding/features-performance-dark.png`,
    features: [
      {
        icon: GaugeIcon,
        title: K$.smoothPerformanceTitle,
        text: K$.smoothPerformanceText,
      },
      {
        icon: VKt,
        title: K$.familiarShortcutsTitle,
        text: K$.familiarShortcutsText,
      },
      {
        icon: RJt,
        title: K$.measurementsTitle,
        text: K$.measurementsText,
      },
      {
        icon: BracesIcon,
        title: K$.openDesignFormatTitle,
        text: K$.openDesignFormatText,
      },
      {
        icon: DownloadIcon,
        title: K$.exportAtAnySizeTitle,
        text: K$.exportAtAnySizeText,
      },
      {
        icon: PresentationIcon,
        title: K$.slidesPresentationsTitle,
        text: K$.slidesPresentationsText,
      },
      {
        icon: cYt,
        title: K$.shareYourWorkTitle,
        text: K$.shareYourWorkText,
      },
    ],
  },
];
var Oxr = {
  import: [
    {
      title: q$.usingTheBuiltInBrowserTitle,
      image: `images/onboarding/import-browser.png`,
      darkImage: `images/onboarding/import-browser-dark.png`,
      text: q$.usingTheBuiltInBrowserText,
      hint: q$.usingTheBuiltInBrowserHint,
      icon: Wqt,
    },
    {
      title: q$.usingChromeExtensionTitle,
      image: `images/onboarding/import-chrome.png`,
      darkImage: `images/onboarding/import-chrome-dark.png`,
      text: q$.usingChromeExtensionText,
      hint: q$.usingChromeExtensionHint,
      icon: uWt,
    },
    {
      title: q$.usingFigmaImportTitle,
      image: `images/onboarding/import-figma.png`,
      text: q$.usingFigmaImportText,
      hint: q$.usingFigmaImportHint,
      icon: LayersIcon,
    },
  ],
  code: [
    {
      title: q$.workInYourRepositoryTitle,
      image: `images/onboarding/repository.png`,
      text: q$.workInYourRepositoryText,
      hint: q$.workInYourRepositoryHint,
      icon: uWt,
    },
    {
      title: q$.importHtmlViaBrowserTitle,
      image: `images/onboarding/html.png`,
      text: q$.importHtmlViaBrowserText,
      hint: q$.importHtmlViaBrowserHint,
      icon: BracesIcon,
    },
    {
      title: q$.exportHtmlInstantlyTitle,
      image: `images/onboarding/export.png`,
      darkImage: `images/onboarding/export-dark.png`,
      text: q$.exportHtmlInstantlyText,
      hint: q$.exportHtmlInstantlyHint,
      icon: DownloadIcon,
    },
  ],
};
function OnboardingPreview({ step }) {
  let intl = useIntl(),
    result = XO();
  return step === `features` ? (
    <jsxRuntime.Fragment>
      <div className="grid grid-cols-3 gap-7 [@media(max-width:1100px)]:gap-5 [@media(max-width:850px)]:grid-cols-1 [@media(max-width:850px)]:max-w-[520px] [@media(max-width:850px)]:w-full [@media(max-width:850px)]:mx-auto [@media(max-width:850px)]:gap-10">
        {Dxr.map((item) => (
          <section key={item.title.id}>
            <div className="onboarding-feature-preview">
              <img
                className={classNames(`onboarding-feature-image`, item.darkImage && `dark:hidden`)}
                src={`${result}${item.image}`}
                alt=""
                draggable={false}
              />
              {item.darkImage && (
                <img
                  className="onboarding-feature-image onboarding-feature-image-themed hidden dark:block"
                  src={`${result}${item.darkImage}`}
                  alt=""
                  draggable={false}
                />
              )}
              {item.image === `images/onboarding/features-performance.png` && (
                <span className="onboarding-fps-label hidden dark:flex" aria-hidden="true">
                  <span>{`120`}</span>
                  <small>{`FPS`}</small>
                </span>
              )}
            </div>
            <h2 className="text-[15px] font-medium my-[18px]">{intl.formatMessage(item.title)}</h2>
            <ul className="flex flex-col gap-4 p-0 list-none">
              {item.features.map(({ icon, title, text }) => (
                <li className="flex items-start gap-2.5" key={title.id}>
                  {jsxRuntime.jsx(icon, {
                    className: `shrink-0 mt-[3px]`,
                    size: 16,
                    "aria-hidden": `true`,
                  })}
                  <div>
                    <h3 className="text-sm font-medium leading-normal">{intl.formatMessage(title)}</h3>
                    <p className="text-xs leading-normal text-[var(--onboarding-muted)] mt-0.5">
                      {intl.formatMessage(text)}
                    </p>
                  </div>
                </li>
              ))}
            </ul>
          </section>
        ))}
      </div>
      <p className="text-xs text-[var(--onboarding-muted)] text-center mt-[26px] leading-normal">
        <FormattedMessage
          id="onboarding.features.more"
          defaultMessage="And there’s more to discover on your canvas."
        />
      </p>
    </jsxRuntime.Fragment>
  ) : (
    <div
      className="onboarding-tour-grid grid grid-cols-3 gap-7 [@media(max-width:1100px)]:gap-5 [@media(max-width:850px)]:grid-cols-1 [@media(max-width:850px)]:max-w-[520px] [@media(max-width:850px)]:w-full [@media(max-width:850px)]:mx-auto my-auto py-9 [@media(max-width:850px)]:py-3"
      data-tour={step}
    >
      {Oxr[step].map((item) => {
        let { title, image, text, hint, icon } = item,
          value = `darkImage` in item ? item.darkImage : void 0;
        return (
          <section
            className="onboarding-tour-card bg-[var(--onboarding-card)] border border-[color-mix(in_srgb,var(--onboarding-line)_40%,transparent)] rounded-[14px] flex items-center flex-col text-center overflow-hidden pt-[26px] pb-[22px] dark:[--onboarding-muted:#b4b4bc] dark:bg-[#27272a] dark:border-[#ffffff14] dark:shadow-[0_1px_0_#ffffff05_inset,0_12px_32px_#00000012]"
            key={title.id}
          >
            <h2 className="text-[clamp(16px,1.5vw,20px)] font-medium tracking-[-0.025em] px-5">
              {intl.formatMessage(title)}
            </h2>
            <div
              className={classNames(
                `onboarding-tour-art`,
                image === `images/onboarding/import-figma.png` && `onboarding-tour-art-overflow`,
              )}
            >
              <img
                className={value ? `dark:hidden` : void 0}
                src={`${result}${image}`}
                alt=""
                draggable={false}
              />
              {value && (
                <img className="hidden dark:block" src={`${result}${value}`} alt="" draggable={false} />
              )}
            </div>
            <p className="text-sm leading-[1.65] px-6 text-[var(--onboarding-muted)] text-balance">
              {intl.formatMessage(text)}
            </p>
            <span
              className={`onboarding-tour-hint flex justify-center items-center gap-[7px] pt-5 px-4 text-[11px] text-[var(--onboarding-muted)] mt-auto dark:text-[#a1a1aa] [&_svg]:shrink-0`}
            >
              {jsxRuntime.jsx(icon, {
                size: 13,
                "aria-hidden": `true`,
              })}
              {intl.formatMessage(hint)}
            </span>
          </section>
        );
      })}
    </div>
  );
}

var onboardingWizardLogger = new Logger(`editor:onboarding-wizard`);
var jxr = defineMessages({
  welcome: {
    id: `onboarding.steps.welcome`,
    defaultMessage: `Welcome`,
  },
  agents: {
    id: `onboarding.steps.agents`,
    defaultMessage: `Agent setup`,
  },
  mcp: {
    id: `onboarding.steps.mcp`,
    defaultMessage: `MCP connections`,
  },
  features: {
    id: `onboarding.steps.features`,
    defaultMessage: `Design features`,
  },
  import: {
    id: `onboarding.steps.import`,
    defaultMessage: `Import your project`,
  },
  code: {
    id: `onboarding.steps.code`,
    defaultMessage: `Code and canvas`,
  },
  community: {
    id: `onboarding.steps.community`,
    defaultMessage: `Stay connected`,
  },
});
var J$ = defineMessages({
  mcpTitle: {
    id: `onboarding.mcp.title`,
    defaultMessage: `Connect via MCP`,
  },
  mcpSubtitle: {
    id: `onboarding.mcp.subtitle`,
    defaultMessage: `Use OpenCanvas from your favorite coding tools. Choose where to enable MCP for your design-to-code workflow.`,
  },
  featuresTitle: {
    id: `onboarding.features.title`,
    defaultMessage: `Feel right at home.`,
  },
  featuresSubtitle: {
    id: `onboarding.features.subtitle`,
    defaultMessage: `The design features you expect.`,
  },
  importTitle: {
    id: `onboarding.import.title`,
    defaultMessage: `Import your existing project`,
  },
  importSubtitle: {
    id: `onboarding.import.subtitle`,
    defaultMessage: `Bring a website or Figma design onto your canvas.`,
  },
  codeTitle: {
    id: `onboarding.code.title`,
    defaultMessage: `Code → Canvas → Code`,
  },
  codeSubtitle: {
    id: `onboarding.code.subtitle`,
    defaultMessage: `Connect your local project, or export your design as ready-to-use HTML.`,
  },
  communityTitle: {
    id: `onboarding.community.title`,
    defaultMessage: `Stay connected`,
  },
  communitySubtitle: {
    id: `onboarding.community.subtitle`,
    defaultMessage: `Follow along, get support, or get in touch.`,
  },
});
var Mxr = {
  mcp: [J$.mcpTitle, J$.mcpSubtitle],
  features: [J$.featuresTitle, J$.featuresSubtitle],
  import: [J$.importTitle, J$.importSubtitle],
  code: [J$.codeTitle, J$.codeSubtitle],
  community: [J$.communityTitle, J$.communitySubtitle],
};
function OnboardingWizard({
  source,
  step,
  agentSettings,
  isFullscreen,
  onStepChange,
  onClose,
  onComplete,
  onAgentSet,
  onToggleIntegration,
  ...rest
}) {
  let intl = useIntl(),
    analytics = useAnalytics(),
    [state] = React.useState(() => ({
      onboardingRunId: crypto.randomUUID(),
      source,
    })),
    ref = React.useRef(true),
    ref2 = React.useRef(void 0),
    callback = React.useCallback(
      (arg1, arg2) => {
        ref.current && b6r(analytics, state, arg1, arg2);
      },
      [analytics, state],
    );
  React.useEffect(
    () => (
      (ref.current = true),
      () => {
        ref.current = false;
      }
    ),
    [],
  );
  React.useEffect(() => {
    ref2.current !== step &&
      (ref2.current ||
        callback(w$.Opened, {
          step,
        }),
      callback(w$.StepViewed, {
        step,
        previousStep: ref2.current,
      }),
      (ref2.current = step));
  }, [callback, step]);
  let [value] = cM(`animationsAndEffectsEnabled`),
    [state2, setState] = React.useState(false),
    [open, setOpen] = React.useState(false),
    [state3] = React.useState(() =>
      document.activeElement instanceof HTMLElement ? document.activeElement : void 0,
    ),
    [state4, setState2] = React.useState(null),
    ref3 = React.useRef(void 0),
    ref4 = React.useRef(null),
    ref5 = React.useRef(null),
    value2 = step === `welcome`,
    value3 = step === `agents` && state2,
    value4 = step === `agents` && !state2,
    value5 = !value2 && !value4,
    result = classNames(
      `mx-auto`,
      value4
        ? `w-4/5`
        : `w-[min(1200px,calc(100%_-_96px))] [@media(max-width:1100px)]:w-[calc(100%_-_64px)] [@media(max-width:560px)]:w-[calc(100%_-_40px)]`,
      value3 && `max-w-[1000px]`,
    ),
    value6 = platform.isElectronMac && !isFullscreen,
    result2 = DZ.indexOf(step),
    result3 = qmr(step, -1),
    result4 = qmr(step, 1);
  React.useLayoutEffect(
    () => (
      document.body.classList.add(`onboarding-open`),
      () => {
        document.body.classList.remove(`onboarding-open`);
      }
    ),
    [],
  );
  React.useEffect(() => {
    state4 &&
      state4.dataset.step === step &&
      (ref4.current?.scrollTo({
        top: 0,
      }),
      state4.classList.remove(`is-shown`),
      state4.offsetHeight,
      state4.classList.add(`is-shown`),
      state4
        .querySelector(
          value3 ? `.onboarding-setup-heading [data-onboarding-heading]` : `[data-onboarding-heading]`,
        )
        ?.focus({
          preventScroll: true,
        }));
  }, [state4, step, value3]);
  let handleAction = (arg1) => {
      arg1 === step ? value3 && ref3.current?.() : (setState(false), onStepChange(arg1));
    },
    handleClick = () => setOpen(true);
  return (
    <DialogDescriptionSlot
      open
      onOpenChange={(event) => {
        event || handleClick();
      }}
    >
      <DialogCloseSlot>
        <DialogPortalSlot
          className={classNames(
            `onboarding-wizard fixed inset-0 z-[300] flex flex-col text-[var(--onboarding-text)] [font-family:Inter,var(--font-sans)] outline-none overflow-hidden [&_button:focus-visible]:outline-2 [&_button:focus-visible]:outline-solid [&_button:focus-visible]:outline-[var(--onboarding-text)] [&_button:focus-visible]:outline-offset-4`,
            value2
              ? `bg-[#dadee3]`
              : `bg-[linear-gradient(180deg,#f4f4f5_0%,#e9e9eb_45%,#dcdcdf_100%)] dark:bg-[linear-gradient(180deg,#18181b_0%,#202023_45%,#29292d_100%)]`,
          )}
          data-step={step}
          data-motion={value ? `on` : `off`}
          onOpenAutoFocus={(event) => event.preventDefault()}
          onCloseAutoFocus={(event) => {
            event.preventDefault();
            state3?.isConnected &&
              state3.focus({
                preventScroll: true,
              });
          }}
          onEscapeKeyDown={(event) => {
            value3 && (event.preventDefault(), ref3.current?.());
          }}
          onInteractOutside={(event) => event.preventDefault()}
        >
          <ModalTitle className="sr-only">
            <FormattedMessage id="onboarding.wizard.title" defaultMessage="Set up OpenCanvas" />
          </ModalTitle>
          <ModalDescription className="sr-only">
            <FormattedMessage
              id="onboarding.wizard.description"
              defaultMessage="Connect your agents and discover your canvas. You can close setup and resume next time."
            />
          </ModalDescription>
          <header
            className={classNames(
              `grid grid-cols-[1fr_auto_1fr] items-center gap-5 h-[54px] px-4 pt-2 shrink-0 [@media(max-width:850px)]:gap-3 [@media(max-width:560px)]:h-auto [@media(max-width:560px)]:min-h-[54px] [@media(max-width:560px)]:grid-cols-[1fr_auto]`,
              value6 && `drag`,
            )}
          >
            <div className="flex items-center gap-3 min-w-0">
              {value6 && <div className="w-17 h-full shrink-0 no-drag" aria-hidden="true" />}
              {value2 ? (
                <img
                  src={`${XO()}images/pen-wordmark-light.png`}
                  alt="OpenCanvas"
                  width={400}
                  height={88}
                  className="h-[22px] w-auto shrink-0 translate-y-px"
                  draggable={false}
                />
              ) : (
                <PenLogo className={`[&_img]:h-[22px]`} />
              )}
            </div>
            <nav
              className="flex items-center gap-0.5 [@media(max-width:560px)]:row-start-2 [@media(max-width:560px)]:col-span-full [@media(max-width:560px)]:justify-center"
              aria-label={intl.formatMessage({
                id: `onboarding.wizard.progress`,
                defaultMessage: `Setup progress`,
              })}
            >
              {DZ.map((item, index) => (
                <button
                  type="button"
                  className="group no-drag grid place-items-center h-8 p-1 cursor-pointer rounded"
                  aria-label={intl.formatMessage(
                    {
                      id: `onboarding.wizard.stepLabel`,
                      defaultMessage: `Step {step} of {count}: {label}`,
                    },
                    {
                      step: index + 1,
                      count: DZ.length,
                      label: intl.formatMessage(jxr[item]),
                    },
                  )}
                  aria-current={item === step ? `step` : void 0}
                  onClick={() => handleAction(item)}
                  key={item}
                >
                  <span className="w-[7px] h-[7px] mx-[4.5px] rounded-[8px] bg-[var(--onboarding-muted)] opacity-45 transition-[width,margin,opacity] duration-200 ease-[ease] group-aria-[current=step]:w-8 group-aria-[current=step]:mx-0 group-aria-[current=step]:bg-[var(--onboarding-text)] group-aria-[current=step]:opacity-100" />
                </button>
              ))}
            </nav>
            <button
              type="button"
              className="grid place-items-center justify-self-end size-[30px] rounded-[6px] text-[var(--onboarding-muted)] cursor-pointer hover:bg-[#80808018] hover:text-[var(--onboarding-text)] no-drag"
              onClick={handleClick}
              aria-label={intl.formatMessage({
                id: `onboarding.wizard.close`,
                defaultMessage: `Close setup and resume next time`,
              })}
            >
              <XIcon size={18} />
            </button>
          </header>
          <div
            ref={setState2}
            className="flex-1 min-h-0 flex flex-col t-stagger is-shown"
            data-step={step}
            data-setup={value3}
            key={step}
          >
            <div
              className={classNames(
                `t-stagger-line`,
                value5 && classNames(result, `shrink-0 pt-[clamp(24px,5vh,64px)]`),
              )}
            >
              {value2 && (
                <h1 className="sr-only" tabIndex={-1} data-onboarding-heading>
                  <FormattedMessage id="onboarding.welcome.title" defaultMessage="Welcome to OpenCanvas" />
                </h1>
              )}
              {step !== `agents` && step !== `welcome` && (
                <header className="text-center mb-8">
                  <h1
                    className="text-[clamp(28px,3vw,40px)] font-medium tracking-[-0.04em] leading-[1.2] outline-none"
                    tabIndex={-1}
                    data-onboarding-heading
                  >
                    {intl.formatMessage(Mxr[step][0])}
                  </h1>
                  <p className="text-[var(--onboarding-muted)] text-base leading-[1.6] max-w-[720px] mt-3.5 mx-auto text-balance [@media(max-width:560px)]:text-sm">
                    {intl.formatMessage(Mxr[step][1])}
                  </p>
                </header>
              )}
              {value3 && (
                <header className="onboarding-setup-heading text-center mb-[26px]">
                  <h1
                    className="text-[clamp(28px,3vw,40px)] font-medium tracking-[-0.04em] leading-[1.2] outline-none"
                    tabIndex={-1}
                    data-onboarding-heading
                  >
                    <FormattedMessage
                      id="onboarding.agents.setupTitle"
                      defaultMessage="Connect your account"
                    />
                  </h1>
                  <p className="text-[var(--onboarding-muted)] text-base leading-[1.6] max-w-[720px] mt-3.5 mx-auto text-balance [@media(max-width:560px)]:text-sm">
                    <FormattedMessage
                      id="onboarding.agents.setupSubtitle"
                      defaultMessage="Your existing subscriptions and API keys work here."
                    />
                  </p>
                </header>
              )}
            </div>
            <div
              className="flex-1 min-h-0 overflow-auto overscroll-contain [scrollbar-gutter:stable_both-edges] t-stagger-line t-stagger-line--2"
              ref={ref4}
            >
              <div
                className={classNames(
                  `min-h-full flex flex-col min-w-0`,
                  value2 ? `h-full w-full p-6 items-center justify-center` : classNames(result, `pb-6`),
                  value4 &&
                    `h-full pt-[clamp(24px,5vh,64px)] [&>div]:flex [&>div]:min-w-0 [&>div]:max-w-full`,
                )}
              >
                {step === `welcome` ? (
                  <button
                    type="button"
                    className="h-[540px] max-h-full max-w-full cursor-pointer"
                    aria-label={intl.formatMessage({
                      id: `onboarding.welcome.replayVideo`,
                      defaultMessage: `Replay welcome video`,
                    })}
                    onClick={() => {
                      let value7 = ref5.current;
                      value7 &&
                        ((value7.currentTime = 0),
                        value7.play().catch((error) => {
                          onboardingWizardLogger.error(`Failed to replay the welcome video`, error);
                        }));
                    }}
                  >
                    <video
                      ref={ref5}
                      src={`${XO()}videos/onboarding-intro.mp4`}
                      className="h-full w-auto max-w-full object-contain"
                      autoPlay
                      playsInline
                      controls={false}
                      aria-label={intl.formatMessage({
                        id: `onboarding.welcome.title`,
                        defaultMessage: `Welcome to OpenCanvas`,
                      })}
                    />
                  </button>
                ) : step === `agents` ? (
                  <AgentSettings
                    agentSettings={agentSettings}
                    open
                    presentation="onboarding"
                    hideBack
                    onAgentSet={onAgentSet}
                    onSetupEvent={callback}
                    onInSetupViewChange={setState}
                    goBackToPickerRef={ref3}
                  />
                ) : step === `mcp` ? (
                  <OnboardingIntegrations
                    {...rest}
                    onToggleIntegration={async (event, arg2) => {
                      callback(w$.MCPConfigurationStarted, {
                        integration: event,
                        enabled: arg2,
                      });
                      let value7 = await onToggleIntegration(event, arg2);
                      callback(w$.MCPConfigurationFinished, {
                        integration: event,
                        enabled: arg2,
                        reportedEnabled: value7,
                        outcome: value7 === arg2 ? `success` : `error`,
                      });
                    }}
                  />
                ) : step === `community` ? (
                  <OnboardingIntro />
                ) : (
                  <OnboardingPreview step={step} />
                )}
              </div>
            </div>
          </div>
          <footer className="shrink-0 px-8 pt-4 pb-[30px] text-center [@media(max-width:560px)]:px-5">
            <span className="sr-only" aria-live="polite">
              {intl.formatMessage(
                {
                  id: `onboarding.wizard.stepLabel`,
                  defaultMessage: `Step {step} of {count}: {label}`,
                },
                {
                  step: result2 + 1,
                  count: DZ.length,
                  label: intl.formatMessage(jxr[step]),
                },
              )}
            </span>
            <div className="grid grid-flow-col auto-cols-fr w-fit mx-auto gap-2.5">
              {(value3 || result3) && (
                <button
                  type="button"
                  className={classNames(
                    `inline-flex items-center justify-center gap-3 min-h-[42px] px-[26px] py-2.5 rounded-[8px] bg-[var(--onboarding-button)] text-[var(--onboarding-button-text)] text-[13px] font-medium leading-[1.4] cursor-pointer transition-opacity duration-150 ease-[ease] hover:opacity-[0.86]`,
                    `justify-self-end border border-[var(--onboarding-line)] text-[var(--onboarding-text)] bg-transparent`,
                  )}
                  onClick={() => {
                    value3 ? ref3.current?.() : result3 && handleAction(result3);
                  }}
                >
                  <ArrowLeftIcon size={15} />
                  {value3 ? (
                    <FormattedMessage
                      id="onboarding.wizard.backToProviders"
                      defaultMessage="Back to providers"
                    />
                  ) : (
                    <FormattedMessage id="onboarding.wizard.back" defaultMessage="Back" />
                  )}
                </button>
              )}
              {!value3 && (
                <button
                  type="button"
                  className="justify-self-start inline-flex items-center justify-center gap-3 min-h-[42px] px-[26px] py-2.5 rounded-[8px] bg-[var(--onboarding-button)] text-[var(--onboarding-button-text)] text-[13px] font-medium leading-[1.4] cursor-pointer transition-opacity duration-150 ease-[ease] hover:opacity-[0.86]"
                  onClick={() => {
                    result4
                      ? handleAction(result4)
                      : (callback(w$.Completed, {
                          step,
                        }),
                        (ref.current = false),
                        onComplete());
                  }}
                >
                  {result4 ? (
                    <FormattedMessage id="onboarding.wizard.continue" defaultMessage="Continue" />
                  ) : (
                    <FormattedMessage
                      id="onboarding.wizard.startDesigning"
                      defaultMessage="Start designing"
                    />
                  )}
                  <ArrowRightIcon size={15} />
                </button>
              )}
            </div>
            {value3 && (
              <p className="min-h-[18px] mt-3 text-[var(--onboarding-muted)] text-xs leading-normal">
                <FormattedMessage
                  id="onboarding.agents.moreLater"
                  defaultMessage="You can connect more accounts anytime in Settings."
                />
              </p>
            )}
          </footer>
          <EditorToaster />
          <DialogDescriptionSlot open={open} onOpenChange={setOpen}>
            <DialogCloseSlot>
              <Dialog className="fixed inset-0 z-[400] bg-black/40" />
              <DialogPortalSlot
                role="alertdialog"
                className="fixed left-1/2 top-1/2 z-[401] w-[calc(100%-3rem)] max-w-sm -translate-x-1/2 -translate-y-1/2 rounded-xl border bg-popover p-6 text-popover-foreground shadow-xl"
                onInteractOutside={(event) => event.preventDefault()}
              >
                <ModalTitle className="text-base font-medium">
                  <FormattedMessage
                    id="onboarding.closeConfirm.title"
                    defaultMessage="Do you want to close the onboarding?"
                  />
                </ModalTitle>
                <ModalDescription className="mt-2 text-sm text-muted-foreground leading-normal">
                  <FormattedMessage
                    id="onboarding.closeConfirm.description"
                    defaultMessage="You can continue from this step the next time you open OpenCanvas."
                  />
                </ModalDescription>
                <div className="mt-6 flex justify-end gap-2">
                  <Button variant="outline" onClick={() => setOpen(false)}>
                    <FormattedMessage id="onboarding.closeConfirm.cancel" defaultMessage="Cancel" />
                  </Button>
                  <Button
                    onClick={() => {
                      callback(w$.Dismissed, {
                        step,
                      });
                      ref.current = false;
                      onClose();
                    }}
                  >
                    <FormattedMessage
                      id="onboarding.closeConfirm.continueLater"
                      defaultMessage="Continue Later"
                    />
                  </Button>
                </div>
              </DialogPortalSlot>
            </DialogCloseSlot>
          </DialogDescriptionSlot>
        </DialogPortalSlot>
      </DialogCloseSlot>
    </DialogDescriptionSlot>
  );
}

function OnboardingController({ active, agentSettings, isFullscreen }) {
  let appShell = useAppShell(),
    [step, setStep] = React.useState(),
    [state, setState] = React.useState(0),
    [source, setSource] = React.useState(`automatic`),
    ref = React.useRef(false),
    ref2 = React.useRef(false);
  React.useEffect(() => Wmr(localStorage), []);
  let value = active && agentSettings != null;
  React.useEffect(() => {
    if (!value || ref.current) return;
    ref.current = true;
    let result = Gmr(localStorage);
    result.completed || (setSource(`automatic`), OZ(localStorage, result.step), setStep(result.step));
  }, [value]);
  let effectEvent = React.useEffectEvent(() => {
    ref.current = true;
    appShell.setSettingsOpen(false);
    OZ(localStorage, `welcome`);
    setSource(`menu`);
    setStep(`welcome`);
    setState((arg1) => arg1 + 1);
  });
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC();
    iPC.on(`start-onboarding`, effectEvent);
    iPC.handle(`reset-first-run-state`, () => {
      Kmr(localStorage);
      ref.current = false;
      setStep(void 0);
    });
    return () => {
      iPC.off(`start-onboarding`, effectEvent);
      iPC.unhandle(`reset-first-run-state`);
    };
  }, []);
  let value2 = step != null && active && agentSettings != null;
  return {
    open: value2,
    wizard: value2 && agentSettings && (
      <OnboardingWizard
        source={source}
        step={step}
        agentSettings={agentSettings}
        isFullscreen={isFullscreen}
        integrations={appShell.integrations}
        mcpConfig={appShell.mcpConfig}
        onStepChange={(event) => {
          OZ(localStorage, event);
          setStep(event);
        }}
        onClose={() => setStep(void 0)}
        onComplete={() => {
          ref2.current ||
            ((ref2.current = true),
            OZ(localStorage, step, true),
            IpcSingleton.getIPC()
              .request(`home:new-chat`)
              .finally(() => {
                ref2.current = false;
                setStep(void 0);
              }));
        }}
        onToggleIntegration={appShell.toggleIntegration}
        onAgentSet={appShell.setAgent}
        key={state}
      />
    ),
  };
}

function WorkspaceCover({ covered }) {
  let appShell = useAppShell();
  return cpr({
    disabled: appShell.needsActiveSession || appShell.profileCompletionPending,
    covered,
  });
}

var Ixr = `add-to-ide-dismissed`;
var Lxr = `bg-foreground/5 text-foreground ring-1 ring-border ring-inset dark:bg-foreground/10 dark:text-white dark:ring-input`;
var Rxr = `data-[open]:bg-foreground/5 dark:data-[open]:bg-foreground/10`;
var zxr = `transition-[background-color,color,box-shadow,opacity]`;
var Y$ = classNames(zxr, `hover:bg-foreground/5 dark:hover:bg-foreground/10`);
var X$ = `outline-none focus-visible:ring-2 focus-visible:ring-ring`;
var Bxr = `z-10 bg-[color-mix(in_srgb,var(--color-island),var(--color-foreground)_5%)] dark:bg-[color-mix(in_srgb,var(--color-island),var(--color-foreground)_10%)]`;
var Vxr = 4;
var Hxr = 150;
var Z$ = defineMessages({
  applicationMenu: {
    id: `tabBar.applicationMenu`,
    defaultMessage: `Application menu`,
  },
  penMenu: {
    id: `tabBar.penMenu`,
    defaultMessage: `OpenCanvas menu`,
  },
  cloudDocument: {
    id: `tabBar.cloudDocument`,
    defaultMessage: `Cloud document`,
  },
  home: {
    id: `tabBar.home`,
    defaultMessage: `Home`,
  },
  sidebar: {
    id: `editor.chrome.sidebar`,
    defaultMessage: `Sidebar`,
  },
  openDocuments: {
    id: `tabBar.openDocuments`,
    defaultMessage: `Open documents`,
  },
  new: {
    id: `tabBar.new`,
    defaultMessage: `New`,
  },
  closeTab: {
    id: `tabBar.closeTab`,
    defaultMessage: `Close Tab`,
  },
  closeWindow: {
    id: `tabBar.closeWindow`,
    defaultMessage: `Close Window`,
  },
  readOnly: {
    id: `tabBar.status.readOnly`,
    defaultMessage: `Read only`,
  },
  recovered: {
    id: `tabBar.status.recovered`,
    defaultMessage: `Recovered changes. Save to write them back to the file.`,
  },
  edited: {
    id: `tabBar.status.edited`,
    defaultMessage: `Edited`,
  },
  workspaceMenu: {
    id: `tabBar.workspaceMenu`,
    defaultMessage: `Workspace folder menu`,
  },
  setWorkspace: {
    id: `tabBar.setWorkspace`,
    defaultMessage: `Set Workspace Folder`,
  },
  settings: {
    id: `tabBar.settings`,
    defaultMessage: `Settings`,
  },
  accountMenu: {
    id: `tabBar.accountMenu`,
    defaultMessage: `Account menu`,
  },
  account: {
    id: `tabBar.account`,
    defaultMessage: `Account`,
  },
  dismiss: {
    id: `tabBar.dismiss`,
    defaultMessage: `Dismiss`,
  },
  offline: {
    id: `tabBar.offline`,
    defaultMessage: `Offline`,
  },
  offlineTooltip: {
    id: `tabBar.offlineTooltip`,
    defaultMessage: `You are offline or our servers are unreachable. Some features may be limited or unavailable.`,
  },
  signIn: {
    id: `tabBar.signIn`,
    defaultMessage: `Sign In`,
  },
  share: {
    id: `tabBar.share`,
    defaultMessage: `Share`,
  },
  shareFailed: {
    id: `tabBar.shareFailed`,
    defaultMessage: `Share Upload Failed`,
  },
  goodies: {
    id: `tabBar.goodies`,
    defaultMessage: `Goodies`,
    description: `Panel with ready-made styles and assets`,
  },
  present: {
    id: `tabBar.present`,
    defaultMessage: `Present`,
  },
  browserView: {
    id: `tabBar.browserView`,
    defaultMessage: `Open a webpage and reproduce it on the canvas`,
  },
});
function Q$(arg1) {
  let { x, y, width, height } = arg1.getBoundingClientRect();
  return {
    x,
    y,
    width,
    height,
  };
}

function useTabBarState() {
  let iPC = IpcSingleton.getIPC(),
    [state, setState] = React.useState();
  React.useEffect(() => {
    let value = false,
      value2 = false,
      handleAction = (arg1) => {
        value2 = true;
        setState(arg1);
      };
    iPC.on(`tabs:state`, handleAction);
    iPC.request(`tabs:load`).then((result) => {
      !value && !value2 && setState(result);
    });
    return () => {
      value = true;
      iPC.off(`tabs:state`, handleAction);
    };
  }, [iPC]);
  return state;
}

function Wxr(arg1) {
  let { rects, from, dx: dx2 } = arg1,
    value = rects[from].left + dx2,
    value2 = value + rects[from].width,
    number = 0;
  for (let number2 = 0; number2 < rects.length; number2++) {
    let value3 = rects[number2].left + rects[number2].width / 2;
    (number2 < from ? value3 < value : number2 > from && value3 <= value2) && number++;
  }
  return number;
}

function Gxr(arg1, arg2, arg3) {
  let items = [...arg1],
    [value] = items.splice(arg2, 1);
  items.splice(arg3, 0, value);
  return items;
}

function Kxr(arg1, arg2) {
  if (
    arg2 == null ||
    arg2.length !== arg1.length ||
    arg2.every((item, index) => arg1[index].id === item)
  )
    return;
  let value = new Map(arg1.map((item) => [item.id, item])),
    items = [];
  for (let value2 of arg2) {
    let result = value.get(value2);
    if (result == null) return;
    items.push(result);
  }
  return items;
}

function qxr(arg1, arg2) {
  let iPC = IpcSingleton.getIPC(),
    ref = React.useRef(void 0),
    ref2 = React.useRef(void 0),
    [state, setState] = React.useState(),
    [state2, setState2] = React.useState(),
    result = Kxr(arg1, state2),
    value = result ?? arg1,
    ref3 = React.useRef(value);
  ref3.current = value;
  state2 != null && result == null && setState2(void 0);
  React.useEffect(() => () => clearTimeout(ref2.current), []);
  let handlePointerCancel = () => {
      ref.current = void 0;
      setState((arg12) => (arg12?.settling ? arg12 : void 0));
    },
    handleAction = (arg12) => {
      let result2 = Wxr(arg12),
        { from, rects, gap } = arg12,
        number = 0;
      for (let result3 = Math.min(from, result2); result3 <= Math.max(from, result2); result3++)
        result3 !== from && (number += (rects[result3].width + gap) * Math.sign(result2 - from));
      setState({
        id: arg12.id,
        from,
        target: result2,
        dx: number,
        width: rects[from].width + gap,
        settling: true,
      });
      ref2.current = setTimeout(() => {
        setState(void 0);
        let value2 = ref3.current;
        result2 !== from &&
          value2[from]?.id === arg12.id &&
          (setState2(Gxr(value2, from, result2).map((item) => item.id)),
          iPC.notify(`tabs:move`, {
            id: arg12.id,
            index: result2,
          }));
      }, Hxr);
    };
  return {
    tabs: value,
    getTabProps: (arg12, arg22) => {
      let handlePointerDown = (arg13) => {
          let value4 = arg2.current;
          if (arg13.button !== 0 || state != null || value4 == null) return;
          let result2 = [...value4.querySelectorAll(`[data-tab-id]`)].map((item) => {
            let boundingClientRect = item.getBoundingClientRect();
            return {
              left: boundingClientRect.left,
              width: boundingClientRect.width,
            };
          });
          ref.current = {
            id: arg12,
            from: arg22,
            startX: arg13.clientX,
            rects: result2,
            gap: result2.length > 1 ? result2[1].left - result2[0].left - result2[0].width : 0,
            dragging: false,
            dx: 0,
          };
        },
        handlePointerMove = (arg13) => {
          let value4 = ref.current;
          if (value4 == null) return;
          if (!(arg13.buttons & 1)) {
            handlePointerCancel();
            return;
          }
          let { rects, from } = value4,
            value5 = rects[rects.length - 1];
          if (
            ((value4.dx = Math.max(
              rects[0].left - rects[from].left,
              Math.min(
                arg13.clientX - value4.startX,
                value5.left + value5.width - rects[from].left - rects[from].width,
              ),
            )),
            !value4.dragging)
          ) {
            if (Math.abs(arg13.clientX - value4.startX) < Vxr) return;
            value4.dragging = true;
            arg13.currentTarget.setPointerCapture(arg13.pointerId);
          }
          setState({
            id: value4.id,
            from,
            target: Wxr(value4),
            dx: value4.dx,
            width: rects[from].width + value4.gap,
            settling: false,
          });
        },
        handlePointerUp = () => {
          let value4 = ref.current;
          ref.current = void 0;
          value4?.dragging && handleAction(value4);
        },
        number = 0;
      state != null &&
        (arg12 === state.id
          ? (number = state.dx)
          : arg22 > state.from && arg22 <= state.target
            ? (number = -state.width)
            : arg22 < state.from && arg22 >= state.target && (number = state.width));
      let value2 = state?.id === arg12,
        value3 = state != null && (!value2 || state.settling);
      return {
        "data-tab-id": arg12,
        dragged: value2,
        style:
          number === 0
            ? void 0
            : {
                transform: `translateX(${number}px)`,
              },
        className: classNames(`relative`, value3 && `transition-transform duration-150 ease-out`),
        onPointerDown: handlePointerDown,
        onPointerMove: handlePointerMove,
        onPointerUp: handlePointerUp,
        onPointerCancel: handlePointerCancel,
        onLostPointerCapture: () => {
          ref.current?.dragging && handlePointerCancel();
        },
      };
    },
    dragging: state != null,
  };
}

function Jxr() {
  let ref = React.useRef(null),
    ref2 = React.useRef({
      animate: false,
    });
  React.useEffect(() => {
    let iPC = IpcSingleton.getIPC(),
      handleAction = (arg1) => {
        ref2.current = arg1;
        ref.current && Yxr(ref.current, arg1);
      };
    iPC.on(`tabs:width`, handleAction);
    return () => iPC.off(`tabs:width`, handleAction);
  }, []);
  return React.useCallback((arg1) => {
    ref.current = arg1;
    arg1 &&
      Yxr(arg1, {
        ...ref2.current,
        animate: false,
      });
  }, []);
}

function Yxr(arg1, { width, animate }) {
  animate && !Xxr()
    ? ((arg1.style.transition = `none`),
      (arg1.style.width = `${arg1.getBoundingClientRect().width}px`),
      arg1.getBoundingClientRect(),
      (arg1.style.transition = `width 250ms ease-out`))
    : (arg1.style.transition = ``);
  arg1.style.width = width == null ? `` : `min(100%, ${width}px)`;
}

function Xxr() {
  return matchMedia(`(prefers-reduced-motion: reduce)`).matches;
}

var Zxr = 360;
function Qxr(arg1, arg2) {
  let ref = React.useRef(void 0),
    ref2 = React.useRef(void 0),
    ref3 = React.useRef([]);
  React.useEffect(
    () => () => {
      for (let value of ref3.current) value.cancel();
    },
    [],
  );
  React.useLayoutEffect(() => {
    let value = arg1.current;
    if (value == null) {
      ref.current = void 0;
      for (let value8 of ref3.current) value8.cancel();
      ref3.current = [];
      return;
    }
    let value2 = ref3.current.some((item) => item.playState === `running`) ? ref3.current : [],
      value3 = ref.current,
      value4 = value2.length ? value.getBoundingClientRect().width : value3,
      value5 = value2[0]?.currentTime ?? null;
    for (let value8 of value2) value8.cancel();
    let width = value.getBoundingClientRect().width,
      width2 = arg2.current?.getBoundingClientRect().width,
      width3 = value.parentElement?.getBoundingClientRect().width,
      value6 = width3 !== ref2.current,
      result = Xxr();
    if (
      ((ref.current = width),
      (ref2.current = width3),
      value2.length && value3 != null && !value6 && !result && Math.abs(width - value3) < 0.5)
    ) {
      for (let value8 of value2) ((value8.currentTime = value5), value8.play());
      return;
    }
    if (((ref3.current = []), value4 == null || value6 || Math.abs(value4 - width) < 0.5 || result))
      return;
    let options = {
      duration: Zxr,
      easing: `cubic-bezier(0.2, 0, 0, 1)`,
    };
    ref3.current.push(
      value.animate(
        [
          {
            width: `${value4}px`,
          },
          {
            width: `${width}px`,
          },
        ],
        options,
      ),
    );
    let value7 = arg2.current;
    if (value7 && width2 != null && value4 < width) {
      let text = `${width2}px`;
      ref3.current.push(
        value7.animate(
          [
            {
              minWidth: text,
            },
            {
              minWidth: text,
            },
          ],
          options,
        ),
      );
    }
  });
}

export {
  Bxr,
  Ixr,
  Jxr,
  Lxr,
  OnboardingController,
  Q$,
  Qxr,
  Rxr,
  WorkspaceCover,
  X$,
  Y$,
  Z$,
  qxr,
  useTabBarState,
  zxr,
};
