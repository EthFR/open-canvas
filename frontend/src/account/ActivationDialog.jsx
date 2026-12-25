import {
  $O,
  Ar,
  Cnn,
  Dnn,
  Enn,
  FormattedMessage,
  GP,
  HP,
  IpcSingleton,
  Onn,
  Qj,
  React,
  Snn,
  Tnn,
  Ua,
  VBt,
  WP,
  XIcon,
  XO,
  apiHostName,
  bnn,
  clientType,
  createContextScope,
  defineMessages,
  io,
  jsxRuntime,
  kr,
  platform,
  pnn,
  useAnalytics,
  useIntl,
  vnn,
  wnn,
  xnn,
  zP,
} from "../runtime.js";

var ActivationDialog = ({ onActivation, initialLoginResponse, profileRequired, onDismiss }) => {
  let intl = useIntl(),
    iPC = IpcSingleton.getIPC(),
    analytics = useAnalytics(),
    result = XO();
  vnn(zP.SignIn);
  let [disabled, setDisabled] = React.useState(false),
    [state, setState] = React.useState(void 0),
    [state2, setState2] = React.useState(void 0),
    ref = React.useRef(null),
    [state3, setState3] = React.useState(``),
    [state4, setState4] = React.useState(``),
    [state5, setState5] = React.useState(false),
    [state6, setState6] = React.useState(``),
    [state7, setState7] = React.useState(false),
    value = profileRequired ?? initialLoginResponse?.status === `migrated_new`;
  React.useEffect(
    () => () => {
      ref.current && clearTimeout(ref.current);
    },
    [],
  );
  React.useEffect(() => {
    if (!onDismiss) return;
    let handleAction2 = (arg1) => {
      arg1.key === `Escape` && (arg1.stopPropagation(), onDismiss());
    };
    window.addEventListener(`keydown`, handleAction2, true);
    return () => window.removeEventListener(`keydown`, handleAction2, true);
  }, [onDismiss]);
  let callback = React.useCallback(async () => {
      try {
        let { deviceId } = await iPC.request(`get-device-id`);
        return deviceId || `unknown`;
      } catch {
        return `unknown`;
      }
    }, [iPC]),
    callback2 = React.useCallback(
      (arg1) => {
        iPC.notify(`set-session`, {
          email: arg1.email,
          token: arg1.sessionToken,
        });
        let result10 = VBt(arg1.email);
        analytics.identify(result10, {
          email: result10,
        });
        analytics.reloadFeatureFlags();
        analytics.setPersonProperties({
          authVersion: 2,
          hasSetPassword: arg1.hasSetPassword,
          client: Onn(),
        });
        analytics.capture(`auth-activation-completed`, {
          method: `web`,
        });
        analytics.capture(`session-start`, {
          authMethod: `web`,
        });
        onActivation({
          email: arg1.email,
          sessionToken: arg1.sessionToken,
          slug: arg1.slug,
          profileUrl: arg1.profileUrl,
        });
        Qj.success(intl.formatMessage(Snn), {
          richColors: true,
        });
      },
      [iPC, analytics, onActivation, intl],
    ),
    value2 = !initialLoginResponse,
    [disabled2, setDisabled2] = React.useState(false),
    [state8, setState8] = React.useState(`loopback`),
    [state9, setState9] = React.useState(true),
    [state10, setState10] = React.useState(),
    [state11, setState11] = React.useState(false),
    [state12, setState12] = React.useState(void 0),
    [state13, setState13] = React.useState(null),
    ref2 = React.useRef(null);
  React.useEffect(() => {
    if (!value2) return;
    let value3 = false,
      result10 = setTimeout(() => setState11(true), xnn);
    iPC
      .request(`prepare-sign-in-via-web`)
      .then(
        (result11) => {
          value3 || setState10(result11);
        },
        () => {},
      )
      .finally(() => {
        clearTimeout(result10);
        value3 || setState11(true);
      });
    (async () => {
      try {
        let value4 = await iPC.request(`supports-web-auth-loopback`);
        value3 || (setState9(value4.supported), value4.supported || setState8(`device_code`));
      } catch {}
    })();
    return () => {
      value3 = true;
      clearTimeout(result10);
    };
  }, [value2, iPC]);
  React.useEffect(() => {
    if (!value2) return;
    let handleAction2 = (arg1) => {
      setState12(arg1);
    };
    iPC.on(`sign-in-via-web-progress`, handleAction2);
    return () => {
      iPC.off(`sign-in-via-web-progress`, handleAction2);
    };
  }, [value2, iPC]);
  React.useEffect(
    () => () => {
      ref2.current && clearTimeout(ref2.current);
    },
    [],
  );
  let callback3 = React.useCallback(async (arg1, arg2) => {
      try {
        await pnn(arg1);
        setState13(arg2);
        ref2.current && clearTimeout(ref2.current);
        ref2.current = setTimeout(() => {
          setState13(null);
        }, 1500);
      } catch {}
    }, []),
    callback4 = React.useCallback(
      async (arg1, value3 = false) => {
        setState8(arg1);
        setDisabled2(true);
        setState(void 0);
        setState12(void 0);
        setState13(null);
        analytics.capture(`auth-web-sign-in-started`, {
          mode: arg1,
        });
        let value4 = arg1 === `device_code` ? Ar : kr;
        try {
          let value5 = await iPC.request(
            `sign-in-via-web`,
            {
              apiBaseUrl: apiHostName,
              webBaseUrl: $O,
              mode: arg1,
              switchAccount: value3,
            },
            value4,
          );
          callback2({
            sessionToken: value5.token,
            email: value5.email,
            hasSetPassword: true,
            needsCompletion: false,
            slug: value5.slug,
            profileUrl: value5.profileUrl,
            status: `user_with_password`,
          });
        } catch (error) {
          iPC.notify(`cancel-sign-in-via-web`);
          let value5 = error instanceof Ua && error.code === `WEB_AUTH_CANCELLED`,
            value6 =
              (error instanceof Ua && (error.code === `WEB_AUTH_TIMEOUT` || error.code === `TIMEOUT`)) ||
              (error instanceof Error && error.message.toLowerCase().includes(`timed out`));
          if (value5) return;
          if (value6) {
            setState(arg1 === `device_code` ? HP.deviceCodeTimeout : HP.browserTimeout);
            return;
          }
          setState(error instanceof Error && error.message ? error.message : HP.signInFailed);
        } finally {
          setDisabled2(false);
          setState12(void 0);
          setState10(void 0);
        }
      },
      [iPC, analytics, callback2],
    ),
    callback5 = React.useCallback(() => {
      iPC.notify(`cancel-sign-in-via-web`);
      setDisabled2(false);
      setState12(void 0);
    }, [iPC]);
  React.useEffect(
    () => () => {
      iPC.notify(`cancel-sign-in-via-web`);
    },
    [iPC],
  );
  let callback6 = React.useCallback(
      async (arg1) => {
        if ((arg1.preventDefault(), initialLoginResponse)) {
          if (!state6) setState(HP.newPasswordRequired);
          else if (!state4.trim()) setState(HP.usernameRequired);
          else if (!state3.trim()) setState(HP.displayNameRequired);
          else {
            setDisabled(true);
            setState(void 0);
            setState2(void 0);
            try {
              let options = {
                  "Content-Type": `application/json`,
                  Authorization: `Bearer ${initialLoginResponse.sessionToken}`,
                },
                value3 = await callback();
              value3 && (options[`X-Device-Id`] = value3);
              let options2 = {};
              state6 && (options2.password = state6);
              state3.trim() && (options2.realName = state3.trim());
              state4.trim() &&
                state4.trim() !== initialLoginResponse.slug &&
                (options2.userName = state4.trim());
              let value4 = await fetch(`${apiHostName}/user/profile`, {
                  method: `PATCH`,
                  headers: options,
                  body: JSON.stringify(options2),
                }),
                value5 = await value4.json();
              if (!value4.ok) {
                setState(value5.message || HP.saveProfileFailed);
                setDisabled(false);
                return;
              }
              let options3 = {
                email: initialLoginResponse.email,
                sessionToken: initialLoginResponse.sessionToken,
                realName: value5.alreadyCompleted ? (value5.realName ?? state3.trim()) : state3.trim(),
                slug: value5.alreadyCompleted
                  ? (value5.slug ?? initialLoginResponse.slug)
                  : state4.trim() || initialLoginResponse.slug,
                profileUrl: value5.profileUrl,
              };
              if (value5.alreadyCompleted) {
                analytics.capture(`auth-profile-already-completed`, {});
                setState2(Cnn);
                iPC.notify(`set-session`, {
                  email: initialLoginResponse.email,
                  token: initialLoginResponse.sessionToken,
                });
                ref.current = setTimeout(() => onActivation(options3), 5e3);
                return;
              }
              analytics.capture(`auth-profile-completed`, {
                setPassword: !!state6,
                changedName: !!state3.trim(),
                changedSlug: !!state4.trim() && state4.trim() !== initialLoginResponse.slug,
              });
              iPC.notify(`set-session`, {
                email: initialLoginResponse.email,
                token: initialLoginResponse.sessionToken,
              });
              onActivation(options3);
            } catch (error) {
              setState(error instanceof Error ? error.message : HP.saveProfileFailed);
              setDisabled(false);
            }
          }
        }
      },
      [initialLoginResponse, state6, state3, state4, iPC, analytics, callback, onActivation],
    ),
    callback7 = React.useCallback(() => {
      initialLoginResponse &&
        (iPC.notify(`set-session`, {
          email: initialLoginResponse.email,
          token: initialLoginResponse.sessionToken,
        }),
        analytics.capture(`auth-profile-skipped`, {}),
        onActivation({
          skipped: true,
          email: initialLoginResponse.email,
          sessionToken: initialLoginResponse.sessionToken,
        }));
    }, [initialLoginResponse, iPC, analytics, onActivation]),
    handleAction = (arg1) => (typeof arg1 == `string` ? arg1 : intl.formatMessage(arg1)),
    result2 = intl.formatMessage({
      id: `activation.headline.completeProfile`,
      defaultMessage: `Complete Your Profile`,
    }),
    result3 = intl.formatMessage({
      id: `activation.close`,
      defaultMessage: `Close sign-in`,
    }),
    result4 = intl.formatMessage(
      {
        id: `activation.logoAlt`,
        defaultMessage: `{productName} logo`,
      },
      {
        productName: platform.productName,
      },
    ),
    result5 = intl.formatMessage({
      id: `activation.password.show`,
      defaultMessage: `Show`,
      description: `Button that reveals the typed password`,
    }),
    result6 = intl.formatMessage({
      id: `activation.password.hide`,
      defaultMessage: `Hide`,
      description: `Button that hides the typed password`,
    }),
    result7 = intl.formatMessage({
      id: `activation.web.copied`,
      defaultMessage: `Copied!`,
    }),
    result8 = intl.formatMessage({
      id: `activation.web.clickToCopy`,
      defaultMessage: `Click to copy`,
    }),
    result9 = intl.formatMessage({
      id: `activation.field.password`,
      defaultMessage: `Password`,
    });
  if (!initialLoginResponse) {
    let value3 = state8 === `device_code` || !state9,
      value4 = clientType === `web` && !value3,
      value5 = value3 ? void 0 : state10,
      value6 =
        value5 &&
        intl.formatMessage(bnn.continueAs, {
          email: value5.email,
        }),
      value7 =
        state12?.mode === `device_code` ? new URL(state12.verificationUri, $O).toString() : void 0;
    return (
      <div
        role="alertdialog"
        className="fixed inset-0 z-50 flex items-center justify-center transition-all duration-200 opacity-100 backdrop-blur-sm bg-black/50"
        onMouseMove={(event) => event.stopPropagation()}
        onContextMenu={(event) => event.stopPropagation()}
      >
        <div
          className="relative bg-white w-[420px] mx-4 max-h-[90vh] flex flex-col transition-all duration-200 translate-y-0 opacity-100 overflow-y-auto"
          style={{
            cornerShape: platform.isElectron ? `squircle` : `round`,
            borderRadius: platform.isElectron ? `32px` : `16px`,
            boxShadow: `0 4px 24px -4px rgba(0, 0, 0, 0.07)`,
          }}
        >
          {onDismiss && (
            <button
              type="button"
              aria-label={result3}
              onClick={onDismiss}
              className="absolute right-4 top-4 rounded-md p-1.5 text-gray-400 transition-colors hover:bg-gray-100 hover:text-gray-600"
            >
              <XIcon className="h-5 w-5" />
            </button>
          )}
          <div className="flex flex-col items-center gap-7 pt-10 px-10 pb-8">
            <img src={`${result}images/512x512.png`} alt={result4} className="w-[128px] h-[128px]" />
            {state11 ? (
              <jsxRuntime.Fragment>
                <div className="flex flex-col items-center gap-1.5 w-full">
                  <h2 className="text-[22px] font-bold text-[#1D1D1F] leading-[1.2] font-sans text-center">
                    {value6 ?? (
                      <FormattedMessage
                        id="activation.headline.signInOrSignUp"
                        defaultMessage="Sign in or sign up"
                      />
                    )}
                  </h2>
                  <p className="text-[14px] text-[#86868B] text-center text-pretty font-sans leading-snug">
                    {value5
                      ? intl.formatMessage(bnn.signedInAs, {
                          email: value5.email,
                          b: (arg1) => <strong className="font-semibold text-[#1D1D1F]">{arg1}</strong>,
                        })
                      : intl.formatMessage(wnn(disabled2, state12 !== void 0, value3, value4))}
                  </p>
                </div>
                {state12?.mode === `device_code` && (
                  <jsxRuntime.Fragment>
                    <div className="w-full rounded-xl bg-[#F5F5F7] px-6 py-5 flex flex-col items-center gap-2">
                      <p className="text-[11px] font-semibold uppercase tracking-[0.15em] text-[#86868B] font-sans">
                        <FormattedMessage id="activation.web.deviceCode" defaultMessage="Device code" />
                      </p>
                      <div className="relative">
                        <button
                          type="button"
                          onClick={() => void callback3(state12.userCode, `code`)}
                          title={result8}
                          className="font-mono text-[28px] font-bold tracking-[0.125em] text-[#1D1D1F] hover:text-[#3C3C43] transition-colors cursor-pointer"
                        >
                          {state12.userCode}
                        </button>
                        <span
                          aria-live="polite"
                          className={`pointer-events-none absolute left-1/2 top-full mt-1 -translate-x-1/2 whitespace-nowrap text-[11px] font-sans text-green-600 transition-opacity duration-150 ${state13 === `code` ? `opacity-100` : `opacity-0`}`}
                        >
                          {result7}
                        </span>
                      </div>
                    </div>
                    <div className="w-full flex flex-col items-center gap-1">
                      <p className="text-[12px] text-[#86868B] text-center font-sans leading-snug">
                        <FormattedMessage
                          id="activation.web.openUrlHint"
                          defaultMessage="If no page loaded, open this URL in a browser and enter the code:"
                        />
                      </p>
                      <div className="relative max-w-full text-center">
                        <button
                          type="button"
                          onClick={() => value7 && void callback3(value7, `url`)}
                          title={result8}
                          className="font-mono text-[11px] text-[#6E6E73] break-all hover:text-[#1D1D1F] transition-colors cursor-pointer"
                        >
                          {value7}
                        </button>
                        <span
                          aria-live="polite"
                          className={`pointer-events-none absolute left-1/2 top-full mt-1 -translate-x-1/2 whitespace-nowrap text-[11px] font-sans text-green-600 transition-opacity duration-150 ${state13 === `url` ? `opacity-100` : `opacity-0`}`}
                        >
                          {result7}
                        </span>
                      </div>
                    </div>
                  </jsxRuntime.Fragment>
                )}
                {state && (
                  <div className="w-full p-3 rounded-xl bg-red-50 border border-red-100 text-red-600 text-[13px] leading-tight">
                    {handleAction(state)}
                  </div>
                )}
                <div className="w-full flex flex-col items-center gap-3">
                  <button
                    type="button"
                    onClick={() =>
                      void callback4(state9 && state8 !== `device_code` ? `loopback` : `device_code`)
                    }
                    disabled={disabled2}
                    className="w-full h-[46px] px-6 rounded-[10px] bg-[#1D1D1F] hover:bg-[#3C3C43] text-white font-medium text-[13px] transition-colors disabled:opacity-50 disabled:hover:bg-[#1D1D1F] disabled:cursor-not-allowed font-sans inline-flex items-center justify-center gap-2"
                  >
                    {disabled2 ? (
                      <jsxRuntime.Fragment>
                        <span className="h-4 w-4 border-2 border-white/40 border-t-white rounded-full animate-spin" />
                        <FormattedMessage
                          id="activation.web.waiting"
                          defaultMessage="Waiting for confirmation…"
                        />
                      </jsxRuntime.Fragment>
                    ) : value4 ? (
                      <FormattedMessage id="activation.web.continue" defaultMessage="Continue" />
                    ) : (
                      <FormattedMessage
                        id="activation.web.signIn"
                        defaultMessage="Sign in with OpenCanvas"
                      />
                    )}
                  </button>
                  {disabled2 && (
                    <button
                      type="button"
                      onClick={callback5}
                      className="text-[13px] text-[#86868B] font-sans hover:text-[#1D1D1F] transition-colors"
                    >
                      <FormattedMessage id="activation.web.cancel" defaultMessage="Cancel" />
                    </button>
                  )}
                  {!disabled2 && value5 && (
                    <button
                      type="button"
                      onClick={() => {
                        setState10(void 0);
                        setState(void 0);
                        callback4(`loopback`, true);
                      }}
                      className="text-[13px] text-[#86868B] font-sans hover:text-[#1D1D1F] transition-colors"
                    >
                      <FormattedMessage
                        id="activation.web.useDifferentAccount"
                        defaultMessage="Use a different account"
                      />
                    </button>
                  )}
                  {!disabled2 && !value5 && state9 && (
                    <button
                      type="button"
                      onClick={() => {
                        setState8(`device_code`);
                        setState(void 0);
                        callback4(`device_code`);
                      }}
                      className="text-[13px] text-[#86868B] font-sans hover:text-[#1D1D1F] transition-colors"
                    >
                      <FormattedMessage
                        id="activation.web.useCode"
                        defaultMessage="Having trouble? Sign in with a code"
                      />
                    </button>
                  )}
                </div>
              </jsxRuntime.Fragment>
            ) : (
              <div
                role="status"
                aria-label={intl.formatMessage({
                  id: `web.loading.label`,
                  defaultMessage: `Loading`,
                })}
                className="h-8 w-8 my-6 rounded-full border-2 border-[#D2D2D7] border-t-[#1D1D1F] animate-spin"
              />
            )}
          </div>
        </div>
      </div>
    );
  }
  return (
    <div
      role="alertdialog"
      className="fixed inset-0 z-50 flex items-center justify-center transition-all duration-200 opacity-100 backdrop-blur-sm bg-black/50"
      onMouseMove={(event) => event.stopPropagation()}
      onContextMenu={(event) => event.stopPropagation()}
    >
      <div
        className="relative bg-white shadow-2xl w-[480px] mx-4 max-h-[90vh] flex flex-col transition-all duration-200 translate-y-0 opacity-100 overflow-y-auto"
        style={{
          cornerShape: platform.isElectron ? `squircle` : `round`,
          borderRadius: platform.isElectron ? `48px` : `24px`,
        }}
      >
        {onDismiss && (
          <button
            type="button"
            aria-label={result3}
            onClick={onDismiss}
            className="absolute right-4 top-4 rounded-md p-1.5 text-gray-400 transition-colors hover:bg-gray-100 hover:text-gray-600"
          >
            <XIcon className="h-5 w-5" />
          </button>
        )}
        <form
          onSubmit={callback6}
          className="flex flex-col p-10 gap-4"
          autoComplete="off"
          data-1p-ignore
        >
          <div className="flex flex-col items-center gap-8">
            <img src={`${result}images/512x512.png`} alt={result4} className="w-[128px] h-[128px]" />
            <h2 className="text-[30px] font-semibold text-[#222222] leading-[1.2] font-sans">
              {result2}
            </h2>
            <p className="text-[14px] text-gray-600 text-center -mt-4">
              {value
                ? intl.formatMessage(
                    {
                      id: `activation.profile.required`,
                      defaultMessage: `Set up your account to get started with {productName}.`,
                    },
                    {
                      productName: platform.productName,
                    },
                  )
                : intl.formatMessage({
                    id: `activation.profile.optional`,
                    defaultMessage: `You can customize your profile now or do it later. Claiming your unique username now is a smart move, though!`,
                  })}
            </p>
          </div>
          <div
            className={`transition-all duration-200 overflow-hidden ${state || state2 ? `max-h-[200px] opacity-100` : `max-h-0 opacity-0`}`}
          >
            {state && (
              <div className="p-3 rounded-lg bg-red-50 border border-red-100 text-red-600 text-[13px] leading-tight">
                {handleAction(state)}
              </div>
            )}
            {state2 && (
              <div className="p-3 rounded-lg bg-blue-50 border border-blue-100 text-blue-700 text-[13px] leading-tight">
                {handleAction(state2)}
              </div>
            )}
          </div>
          <div className="flex flex-col gap-4">
            <div className="flex flex-col gap-3">
              <div className="flex flex-col gap-2">
                <label htmlFor="profile-name" className={GP}>
                  <FormattedMessage id="activation.field.displayName" defaultMessage="Display Name" />
                </label>
                <input
                  type="text"
                  id="profile-name"
                  value={state3}
                  onChange={(event) => {
                    let value3 = event.target.value;
                    setState3(value3);
                    state5 || setState4(io(value3.toLowerCase()));
                  }}
                  placeholder={intl.formatMessage({
                    id: `activation.field.displayNamePlaceholder`,
                    defaultMessage: `Your Name`,
                  })}
                  required
                  autoComplete="off"
                  data-1p-ignore
                  className={WP}
                />
              </div>
              <div className="flex flex-col gap-2">
                <label htmlFor="profile-slug" className={GP}>
                  <FormattedMessage id="activation.field.username" defaultMessage="Username" />
                </label>
                <input
                  type="text"
                  id="profile-slug"
                  value={state4}
                  onChange={(event) => {
                    setState4(
                      io(event.target.value.toLowerCase(), {
                        trimEdges: false,
                      }),
                    );
                    setState5(true);
                  }}
                  onBlur={() => setState4(io(state4))}
                  placeholder={intl.formatMessage({
                    id: `activation.field.usernamePlaceholder`,
                    defaultMessage: `Unique, URL-friendly username`,
                  })}
                  required
                  autoComplete="off"
                  data-1p-ignore
                  className={WP}
                />
              </div>
              <div className="flex flex-col gap-2">
                <label htmlFor="profile-email" className={GP}>
                  <FormattedMessage id="activation.field.email" defaultMessage="Email" />
                </label>
                <input
                  type="email"
                  id="profile-email"
                  value={initialLoginResponse.email}
                  disabled
                  className={`${WP} bg-gray-50 text-gray-500 cursor-not-allowed`}
                />
              </div>
              <div className="flex flex-col gap-2">
                <label htmlFor="profile-password" className={GP}>
                  {result9}
                </label>
                <div className="relative">
                  <input
                    type={state7 ? `text` : `password`}
                    id="profile-password"
                    value={state6}
                    onChange={(event) => setState6(event.target.value)}
                    placeholder={intl.formatMessage({
                      id: `activation.field.newPasswordPlaceholder`,
                      defaultMessage: `Create a password`,
                    })}
                    required={value}
                    autoComplete="off"
                    data-1p-ignore
                    className={`${WP} w-full pr-12`}
                  />
                  <button type="button" onClick={() => setState7(!state7)} className={Dnn}>
                    {state7 ? result6 : result5}
                  </button>
                </div>
              </div>
            </div>
            <button
              type="submit"
              className="h-[52px] px-6 py-3 rounded-lg bg-[#222222] hover:bg-[#666666] text-white font-medium text-[15px] tracking-wide transition-colors relative disabled:opacity-80 disabled:cursor-not-allowed font-sans leading-[1.5]"
              disabled={disabled}
              aria-busy={disabled}
            >
              <span className={disabled ? `opacity-0` : ``}>{intl.formatMessage(Tnn)}</span>
              {disabled && (
                <span className="absolute inset-0 flex items-center justify-center">
                  <span className="h-5 w-5 border-2 border-white/40 border-t-white rounded-full animate-spin" />
                </span>
              )}
            </button>
            {!value && (
              <div className="flex flex-col items-center">
                <button type="button" onClick={callback7} className={Enn}>
                  <FormattedMessage id="activation.profile.skip" defaultMessage="Skip for now" />
                </button>
              </div>
            )}
          </div>
        </form>
      </div>
    </div>
  );
};
var KP = defineMessages({
  x: {
    id: `penLinks.x`,
    defaultMessage: `Follow @pendev on X`,
  },
  discord: {
    id: `penLinks.discord`,
    defaultMessage: `Get support on Discord`,
  },
  youtube: {
    id: `penLinks.youtube`,
    defaultMessage: `Our YouTube Channel`,
  },
  website: {
    id: `penLinks.website`,
    defaultMessage: `Open OpenCanvas website`,
  },
});
var qP = {
  x: {
    label: KP.x,
    url: `https://x.com/pendev`,
  },
  discord: {
    label: KP.discord,
    url: `https://discord.gg/Azsk8cnnVp`,
  },
  youtube: {
    label: KP.youtube,
    url: `https://www.youtube.com/@pendotdev`,
  },
  website: {
    label: KP.website,
    url: `https://pen.dev`,
  },
  pricing: {
    url: `https://www.pen.dev/pricing`,
  },
};
var JP = `Dialog`;
var [Ann, jnn] = createContextScope(JP);
var [Mnn, YP] = Ann(JP);

export { ActivationDialog, Ann, JP, Mnn, YP, qP };
