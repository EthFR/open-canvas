import { ModalContent, React, classNames } from "../runtime.js";

var ShareDialogContext = (0, React.createContext)(null);
function ShareDialogProvider({ value, children }) {
  return <ShareDialogContext.Provider value={value}>{children}</ShareDialogContext.Provider>;
}

function cI() {
  let context = React.useContext(ShareDialogContext);
  if (!context) throw Error(`useShareDialogContext must be used within ShareDialogProvider`);
  return context;
}

var Asn = 180;
var jsn = `left-[50%] !top-[15vh] z-50 !max-w-none w-[min(460px,calc(100vw-16px))] max-h-[calc(75vh)] !translate-x-[-50%] !translate-y-0 !rounded-3xl border bg-background p-8 text-foreground shadow-lg dark:[--background:#27272a] dark:[--foreground:#f4f4f5] dark:[--muted:#3f3f46] !gap-0 !duration-0 data-[state=open]:!animate-none data-[state=closed]:!animate-none data-[state=open]:!zoom-in-100 data-[state=closed]:!zoom-out-100 flex flex-col overflow-hidden outline-none`;
var Msn = `h-[min(450px,calc(100%-32px))]`;
var Nsn = `h-auto`;
var Psn = 64;
var Fsn = 12;
function Isn() {
  return Math.max(0, window.innerHeight * 0.75 - Psn);
}

function ShareScrollArea({ children }) {
  let ref = React.useRef(null),
    ref2 = React.useRef(null),
    [state, setState] = React.useState(),
    [state2, setState2] = React.useState(false),
    [state3, setState3] = React.useState(false);
  React.useLayoutEffect(() => {
    let value = ref2.current,
      value2 = ref.current;
    if (!value || !value2) return;
    let value3 = false,
      handleAction = () => {
        if (value3) return;
        value3 = true;
        let result2 = Isn(),
          scrollHeight = value.scrollHeight,
          value5 = scrollHeight > result2 + Fsn;
        setState(value5 ? result2 : scrollHeight);
        setState2(value5);
        value3 = false;
      };
    handleAction();
    let value4 = new ResizeObserver(handleAction);
    value4.observe(value);
    let handleAction2 = () => handleAction();
    window.addEventListener(`resize`, handleAction2);
    let result = requestAnimationFrame(() => {
      setState3(true);
    });
    return () => {
      value4.disconnect();
      window.removeEventListener(`resize`, handleAction2);
      cancelAnimationFrame(result);
    };
  }, []);
  return (
    <div
      ref={ref}
      className={classNames(`overflow-hidden`, state2 && `overflow-y-auto`, state3 && `ease-out`)}
      style={{
        height: state === void 0 ? void 0 : state,
        transitionProperty: state3 ? `height` : void 0,
        transitionDuration: state3 ? `${Asn}ms` : void 0,
      }}
    >
      <div ref={ref2} className="flex flex-col">
        {children}
      </div>
    </div>
  );
}

function SharePanel({ children }) {
  let { isCompactLayout } = cI();
  return <SharePanelContent isCompactLayout={isCompactLayout}>{children}</SharePanelContent>;
}

function SharePanelContent({ children, isCompactLayout = true }) {
  return (
    <ModalContent
      className={classNames(jsn, isCompactLayout ? Nsn : Msn)}
      onOpenAutoFocus={(event) => event.preventDefault()}
    >
      <ShareScrollArea>
        <div className="flex flex-col">{children}</div>
      </ShareScrollArea>
    </ModalContent>
  );
}

function SharePanelSection({ children, className }) {
  return (
    <div className={classNames(`mt-6 flex flex-col gap-5 overflow-hidden`, className)}>{children}</div>
  );
}

export { ShareDialogProvider, SharePanel, SharePanelContent, SharePanelSection, cI };
