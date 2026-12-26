import { PropertyButton as PromptAction, useSceneManager as usePromptManager } from "../runtime.js";
import {
  $Dn,
  $On,
  $wn,
  BFn,
  BH,
  Card,
  CardContent,
  CollapseContext,
  CommentsPanel,
  Ean,
  FindPanel,
  HTn,
  IH,
  JDn,
  MS,
  MTn,
  NPn,
  QPn,
  React,
  ScrollAreaRoot,
  ScrollAreaScrollbar,
  ScrollAreaThumb,
  ScrollAreaViewport,
  U2t,
  WPn,
  Wkn,
  aIn,
  aOn,
  bDn,
  bFn,
  bPn,
  cPn,
  cIn,
  ckn,
  classNames,
  dPn,
  defineMessages,
  eTn,
  eW,
  fOn,
  gFn,
  kPn,
  nOn,
  nPn,
  ok,
  platform,
  rFn,
  useSceneManager,
  wPn,
  xIn,
} from "../runtime.js";

function InspectorContent(value) {
  let result = Ean(),
    result2 = $wn(),
    result3 = MTn();
  if (value.vectorContentRef) {
    return (
      <InspectorLayout layout={0} className="svg-inspector">
        <CardContent className="px-0">
          <div ref={value.vectorContentRef} className="text-xxs" />
        </CardContent>
      </InspectorLayout>
    );
  }
  return result3 > 0 ? (
    <InspectorLayout layout={1} className={classNames(`w-70`, value.className)}>
      <FindPanel openRequest={result3} />
    </InspectorLayout>
  ) : result2 === `comment` && result != null ? (
    <InspectorLayout layout={0} className={classNames(`w-70 overflow-hidden`, value.className)}>
      <CommentsPanel />
    </InspectorLayout>
  ) : (
    <InspectorHeader {...value} />
  );
}

var Inspector = (0, React.memo)(InspectorContent);
function InspectorLayout({ layout, className, children }) {
  let sceneManager = useSceneManager(),
    ref = React.useRef(null),
    ref2 = React.useRef(null),
    [state, setState] = React.useState(true),
    value = platform.isVSCode ? ok + 28 + 8 : ok;
  React.useLayoutEffect(() => {
    let parentElement = ref.current?.parentElement,
      value3 = ref2.current;
    if (parentElement != null && value3 != null) {
      let handleAction = () => {
          let value5 = parentElement.clientHeight - value - value3.offsetHeight;
          setState(value5 >= 56);
        },
        value4 = new ResizeObserver(handleAction);
      value4.observe(parentElement);
      value4.observe(value3);
      handleAction();
      return () => {
        value4.disconnect();
      };
    }
  }, [value]);
  let value2;
  switch (layout) {
    case 0:
      value2 = false;
      break;
    case 1:
      value2 = state;
      break;
    default:
      throw Error(`Unhandled right panel layout: ${layout}`);
  }
  React.useLayoutEffect(() => {
    let value3 = ref.current,
      parentElement = value3?.parentElement;
    if (value3 == null || parentElement == null) return;
    let handleAction = () => {
        let value5 =
            value2 && value3.getClientRects().length > 0
              ? Math.max(
                  0,
                  parentElement.getBoundingClientRect().right - value3.getBoundingClientRect().left,
                )
              : 0,
          value6 = parentElement.getBoundingClientRect().width - 16 - value5 >= xIn ? value5 : 0;
        parentElement.style.setProperty(`--toast-right-inset`, `${value6}px`);
        sceneManager.setHostInset(U2t.Right, value5);
      },
      value4 = new ResizeObserver(handleAction);
    value4.observe(value3);
    value4.observe(parentElement);
    handleAction();
    return () => {
      value4.disconnect();
      parentElement.style.removeProperty(`--toast-right-inset`);
      sceneManager.setHostInset(U2t.Right, 0);
    };
  }, [sceneManager, value2]);
  return (
    <Card
      ref={ref}
      className={classNames(
        `relative overflow-hidden select-none shadow-none z-10 pt-0 pb-0 antialiased rounded-island island-shine border-0 bg-island pointer-events-auto`,
        value2 ? `absolute right-2 w-[221px]` : `w-[221px] min-h-0 flex-shrink-0 mr-2 mb-2`,
        className,
      )}
      style={
        value2
          ? {
              top: value,
            }
          : {
              marginTop: ok,
            }
      }
    >
      <ScrollAreaRoot className="min-h-0 flex-1">
        <ScrollAreaViewport className={`h-full w-full [&>div]:block!`}>
          <div ref={ref2}>{children}</div>
        </ScrollAreaViewport>
        <ScrollAreaScrollbar
          orientation="vertical"
          className="flex w-[var(--scrollbar-size)] touch-none select-none p-[var(--scrollbar-thumb-inset)] hover:bg-[var(--scrollbar-track-hover)]"
        >
          <ScrollAreaThumb className="relative flex-1 rounded-full bg-[var(--scrollbar-thumb)] hover:bg-[var(--scrollbar-thumb-active)]" />
        </ScrollAreaScrollbar>
      </ScrollAreaRoot>
    </Card>
  );
}

var TIn = [eW];
var EIn = [
  eW,
  nOn,
  fOn,
  aIn,
  rFn,
  aOn,
  HTn,
  kPn,
  dPn,
  bDn,
  Wkn,
  gFn,
  BFn,
  nPn,
  wPn,
  WPn,
  cPn,
  JDn,
  $On,
  bFn,
  bPn,
  $Dn,
  ckn,
];
var DIn = [eW, cIn, Wkn, gFn];
var OIn = [eW, QPn];
var kIn = [eW, nOn, rFn, aOn, NPn];
function InspectorSection({ section }) {
  return section.useAvailable() ? <section.Panel /> : null;
}

function InspectorHeader({ className, isCollapsed = false, setIsCollapsed, onToggleBrowserView }) {
  const promptManager = usePromptManager();
  let result = IH(),
    result2 = $wn(),
    result3 = eTn(),
    result4 = BH(),
    memo = React.useMemo(
      () => ({
        isCollapsed,
        setIsCollapsed,
        onToggleBrowserView,
      }),
      [isCollapsed, setIsCollapsed, onToggleBrowserView],
    ),
    number = 1;
  isCollapsed
    ? (number = 0)
    : result2 === `scale`
      ? (number = 4)
      : result instanceof MS
        ? (number = 2)
        : result3 != null && (number = 3);
  let value, value2;
  switch (number) {
    case 0:
      ((value = TIn), (value2 = 1));
      break;
    case 1:
      ((value = EIn), (value2 = 0));
      break;
    case 2:
      ((value = DIn), (value2 = 1));
      break;
    case 3:
      ((value = OIn), (value2 = 1));
      break;
    case 4:
      ((value = kIn), (value2 = 1));
      break;
    default:
      throw Error(`Unhandled properties panel mode: ${number}`);
  }
  if (result4 === 0) return null;
  let items = [];
  for (let value3 of value) items.push(<InspectorSection section={value3} key={value3.name} />);
  return (
    <InspectorLayout layout={value2} className={className}>
      <CardContent className="px-0">
        <CollapseContext value={memo}>
          <div className="text-xxs">{items}</div>
        </CollapseContext>
      </CardContent>
    </InspectorLayout>
  );
}

var MIn = defineMessages({
  edit: {
    id: `agent.promptQueue.edit`,
    defaultMessage: `Edit queued prompt`,
  },
});

export { Inspector, MIn };
