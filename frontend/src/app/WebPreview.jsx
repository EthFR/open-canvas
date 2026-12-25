import {
  Button,
  DownloadIcon,
  FileDownIcon,
  FormattedMessage,
  LogInIcon,
  M3r,
  N3r,
  P3r,
  PencilOffIcon,
  React,
  classNames,
  g3r,
  jsxRuntime,
  k3r,
  useAnalytics,
  useIntl,
} from "../runtime.js";

function CookieConsent({ externalStore }) {
  let analytics = useAnalytics(),
    [state, setState] = React.useState(() => (externalStore == null ? M3r() : externalStore.answer)),
    [state2] = React.useState(() => externalStore == null && g3r());
  React.useEffect(() => {
    P3r(state, state2) ? analytics.restoreOptIn() : analytics.optOut();
  }, [analytics, state, state2]);
  let handleAction = (arg1) => {
    externalStore == null ? N3r(arg1) : externalStore.save(arg1);
    setState(arg1);
  };
  return state != null || state2 ? null : (
    <div className="pointer-events-auto flex w-max max-w-[calc(100%-1rem)] select-none items-center gap-3 rounded-xl border bg-card py-2 pl-4 pr-2 shadow-md animate-in fade-in slide-in-from-bottom-4 duration-300">
      <p className="text-xs text-muted-foreground">
        <FormattedMessage
          id="web.cookieConsent.message"
          defaultMessage="We use cookies to understand how the web editor is used."
        />
      </p>
      <div className="flex items-center gap-1">
        <Button
          variant="ghost"
          onClick={() => {
            handleAction(k3r.Declined);
            analytics.optOut();
          }}
          className="h-7 px-2.5 text-xs font-medium text-muted-foreground"
          tabIndex={-1}
        >
          <FormattedMessage
            id="web.cookieConsent.decline"
            defaultMessage="Decline"
            description="Button that declines analytics cookies"
          />
        </Button>
        <Button
          variant="ghost"
          onClick={() => {
            handleAction(k3r.Accepted);
            analytics.optIn();
          }}
          className="h-7 shrink-0 rounded-md bg-zinc-800 px-2.5 text-xs font-medium text-white shadow-none hover:bg-zinc-700 hover:text-white dark:bg-white dark:text-black dark:hover:bg-white/90 dark:hover:text-black"
          tabIndex={-1}
        >
          <FormattedMessage
            id="web.cookieConsent.accept"
            defaultMessage="Accept"
            description="Button that accepts analytics cookies"
          />
        </Button>
      </div>
    </div>
  );
}

var I3r = 300;
var L3r = 5e3;
function EditRejectedDialog({ pencilHost, shareToken, onSignInToEdit, onDismiss }) {
  let intl = useIntl(),
    [state, setState] = React.useState(false);
  React.useEffect(() => {
    if (!state) return;
    let result = setTimeout(onDismiss, I3r);
    return () => clearTimeout(result);
  }, [state, onDismiss]);
  React.useEffect(() => {
    let result = setTimeout(() => setState(true), L3r);
    return () => clearTimeout(result);
  }, []);
  React.useEffect(() => {
    let handleAction = (arg1) => {
      arg1.key === `Escape` && (arg1.preventDefault(), arg1.stopPropagation(), setState(true));
    };
    window.addEventListener(`keydown`, handleAction, true);
    return () => window.removeEventListener(`keydown`, handleAction, true);
  }, []);
  return (
    <div className="absolute inset-0 z-50 select-none">
      <button
        type="button"
        aria-label={intl.formatMessage({
          id: `web.editRejected.dismiss`,
          defaultMessage: `Dismiss`,
        })}
        onClick={() => setState(true)}
        className={classNames(
          `absolute inset-0 h-full w-full cursor-default bg-gradient-to-b from-transparent via-black/50 to-black/90 duration-300`,
          state ? `animate-out fade-out fill-mode-forwards` : `animate-in fade-in`,
        )}
        tabIndex={-1}
      />
      <div
        className={classNames(
          `pointer-events-none absolute inset-x-0 bottom-0 flex flex-col items-center pb-12 text-center duration-300`,
          state
            ? `animate-out fade-out slide-out-to-bottom-8 fill-mode-forwards`
            : `animate-in fade-in slide-in-from-bottom-8`,
        )}
      >
        <div className="flex h-14 w-14 items-center justify-center rounded-full bg-zinc-800">
          <PencilOffIcon className="h-6 w-6 text-white" />
        </div>
        {onSignInToEdit ? (
          <SignInToEdit onSignIn={onSignInToEdit} />
        ) : (
          <DownloadToEdit pencilHost={pencilHost} shareToken={shareToken} />
        )}
      </div>
    </div>
  );
}

var z3r = `h-9 gap-2 rounded-lg bg-white px-4 text-sm font-medium text-black shadow-none hover:bg-white/90 hover:text-black dark:hover:bg-white/90 dark:hover:text-black`;
function SignInToEdit({ onSignIn }) {
  return (
    <jsxRuntime.Fragment>
      <h2 className="mt-7 text-2xl font-semibold text-white">
        <FormattedMessage id="web.editRejected.signInTitle" defaultMessage="Sign in to edit" />
      </h2>
      <p className="mt-2 text-sm text-zinc-400">
        <FormattedMessage
          id="web.editRejected.signInDescription"
          defaultMessage="You have edit access to this file. Sign in with your OpenCanvas account to make changes."
        />
      </p>
      <div className="pointer-events-auto mt-8">
        <Button variant="ghost" onClick={onSignIn} className={z3r}>
          <LogInIcon className="w-4 h-4" />
          <FormattedMessage id="web.editRejected.signIn" defaultMessage="Sign in with OpenCanvas" />
        </Button>
      </div>
    </jsxRuntime.Fragment>
  );
}

function DownloadToEdit({ pencilHost, shareToken }) {
  return (
    <jsxRuntime.Fragment>
      <h2 className="mt-7 text-2xl font-semibold text-white">
        <FormattedMessage id="web.editRejected.title" defaultMessage="Download the app to edit files" />
      </h2>
      <p className="mt-2 text-sm text-zinc-400">
        <FormattedMessage
          id="web.editRejected.description"
          defaultMessage="This is a read-only preview. Download the OpenCanvas app and this file to make changes."
        />
      </p>
      <div className="pointer-events-auto mt-8 flex items-center gap-3">
        <Button
          variant="ghost"
          onClick={() => {
            window.open(`${pencilHost}/download`, `_blank`, `noopener,noreferrer`);
          }}
          className={z3r}
        >
          <DownloadIcon className="w-4 h-4" />
          <FormattedMessage id="web.editRejected.downloadApp" defaultMessage="Download OpenCanvas" />
        </Button>
        <Button
          variant="ghost"
          onClick={() => {
            window.open(
              `${pencilHost}/s/${encodeURIComponent(shareToken)}/download`,
              `_blank`,
              `noopener,noreferrer`,
            );
          }}
          className="h-9 gap-2 rounded-lg border border-zinc-700 bg-zinc-800 px-4 text-sm font-medium text-white shadow-none hover:bg-zinc-700 hover:text-white dark:hover:bg-zinc-700 dark:hover:text-white"
        >
          <FileDownIcon className="w-4 h-4" />
          <FormattedMessage id="web.editRejected.downloadFile" defaultMessage="Download .pen file" />
        </Button>
      </div>
      <p className="mt-6 text-xs text-zinc-500">
        <FormattedMessage
          id="web.editRejected.platforms"
          defaultMessage="Free for macOS, Windows and Linux"
        />
      </p>
    </jsxRuntime.Fragment>
  );
}

export { CookieConsent, EditRejectedDialog };
