import {
  IpcSingleton,
  Logger,
  Qe,
  React,
  VBt,
  clientType,
  fo,
  hx,
  platform,
  po,
  useAnalytics,
} from "../runtime.js";

var sessionManagerLogger = new Logger(`editor:session-manager`);
var rM = (function (arg1) {
  arg1[(arg1.Loading = 0)] = `Loading`;
  arg1[(arg1.SignedOut = 1)] = `SignedOut`;
  arg1[(arg1.SignedIn = 2)] = `SignedIn`;
  return arg1;
})({});
var HBt = class extends Qe.default {
  constructor(arg1, arg2, arg3) {
    super();
    this.state = {
      status: 0,
      session: void 0,
      billingEnabled: po(),
      profileCompletion: void 0,
    };
    this.subscribe = (arg12) => (
      this.on(`change`, arg12),
      () => {
        this.off(`change`, arg12);
      }
    );
    this.getState = () => this.state;
    this.ipc = arg1;
    this.apiHostName = arg2;
    this.analytics = arg3;
  }
  get session() {
    return this.state.session;
  }
  setState(arg1) {
    this.state = {
      ...this.state,
      ...arg1,
    };
    this.emit(`change`);
  }
  identify(arg1, arg2) {
    let result = VBt(arg1);
    this.analytics.identify(result, {
      email: result,
    });
    this.analytics.reloadFeatureFlags();
    this.analytics.capture(
      `session-start`,
      arg2 == null
        ? void 0
        : {
            authMethod: arg2,
          },
    );
  }
  async deviceId() {
    let { deviceId } = await this.ipc.request(`get-device-id`);
    return deviceId;
  }
  signIn(arg1) {
    let session = this.state.session;
    arg1.email &&
      arg1.sessionToken &&
      (session = {
        token: arg1.sessionToken,
        user: {
          email: arg1.email,
          realName: arg1.realName ?? ``,
          slug: arg1.slug ?? ``,
          profileUrl: arg1.profileUrl ?? ``,
        },
        needsProfileCompletion: arg1.skipped === true,
      });
    this.setState({
      status: 2,
      session,
    });
    this.emit(`online`);
    session?.token && this.refreshBillingEntitlement(session.token);
  }
  signOut() {
    this.applyBillingEnabled(false);
    this.setState({
      status: 1,
      session: void 0,
      profileCompletion: void 0,
    });
  }
  applyBillingEnabled(arg1) {
    fo(arg1);
    this.state.billingEnabled !== arg1 &&
      this.setState({
        billingEnabled: arg1,
      });
  }
  async refreshBillingEntitlement(arg1) {
    try {
      let value = await this.deviceId(),
        options = {
          Authorization: `Bearer ${arg1}`,
        };
      value && (options[`X-Device-Id`] = value);
      let value2 = await fetch(`${this.apiHostName}/auth/session-info`, {
        headers: options,
      });
      if (!value2.ok) return;
      let value3 = await value2.json();
      value3.userId != null && this.state.session?.token === arg1 && this.setUserId(value3.userId);
      this.applyBillingEnabled(value3.billingEnabled ?? false);
    } catch {}
  }
  setUserId(arg1) {
    let session = this.state.session;
    session &&
      this.setState({
        session: {
          ...session,
          user: {
            ...session.user,
            id: arg1,
          },
        },
      });
  }
  requestProfileCompletion() {
    let session = this.state.session;
    session &&
      this.setState({
        profileCompletion: {
          sessionToken: session.token,
          email: session.user.email,
          hasSetPassword: false,
          needsCompletion: true,
          slug: session.user.slug,
          status: `user_with_password`,
        },
      });
  }
  completeProfile(arg1) {
    let session = this.state.session;
    arg1.skipped || session == null
      ? this.setState({
          profileCompletion: void 0,
        })
      : this.setState({
          profileCompletion: void 0,
          session: {
            ...session,
            needsProfileCompletion: false,
            user: {
              ...session.user,
              realName: arg1.realName || session.user.realName,
              slug: arg1.slug || session.user.slug,
              profileUrl: arg1.profileUrl || session.user.profileUrl,
            },
          },
        });
  }
  async refreshAfterSignIn() {
    try {
      let value = await this.ipc.request(`get-session`),
        session = this.state.session;
      if (
        value?.email != null &&
        value.token != null &&
        value.token === session?.token &&
        value.token.includes(`.`)
      ) {
        await this.refreshSessionInfo(value.email, value.token);
        return;
      }
    } catch {}
    await this.load();
  }
  async load() {
    sessionManagerLogger.info(`Processing session...`);
    let value;
    try {
      value = await this.ipc.request(`get-session`);
    } catch (error) {
      sessionManagerLogger.error(`Error getting session`, error);
      this.signOut();
      return;
    }
    let email = value?.email,
      token = value?.token;
    !email || !token
      ? (sessionManagerLogger.info(`No session found, login needed`), this.signOut())
      : token.includes(`.`)
        ? await this.loadJwtSession(email, token)
        : await this.loadLegacySession(email, token);
  }
  async loadJwtSession(arg1, arg2) {
    sessionManagerLogger.info(`JWT token found for ${arg1}, using directly`);
    this.setState({
      status: 2,
      session: {
        token: arg2,
        user: {
          email: arg1,
          realName: ``,
          slug: ``,
          profileUrl: ``,
        },
        needsProfileCompletion: false,
      },
    });
    this.identify(arg1, `jwt`);
    await this.refreshSessionInfo(arg1, arg2);
  }
  isCurrentSession(arg1) {
    return this.state.status === 2 && this.state.session?.token === arg1;
  }
  async refreshSessionInfo(arg1, arg2) {
    try {
      let value = await this.deviceId(),
        options = {
          Authorization: `Bearer ${arg2}`,
        };
      value && (options[`X-Device-Id`] = value);
      let value2 = await fetch(`${this.apiHostName}/auth/session-info`, {
        headers: options,
      });
      if (!this.isCurrentSession(arg2)) return;
      if (value2.ok) {
        this.emit(`online`);
        let value3 = await value2.json();
        if (!this.isCurrentSession(arg2)) return;
        this.setState({
          session: {
            token: arg2,
            user: {
              id: value3.userId,
              email: arg1,
              realName: value3.realName ?? ``,
              slug: value3.slug ?? ``,
              profileUrl: value3.profileUrl ?? ``,
            },
            needsProfileCompletion: value3.needsCompletion,
          },
        });
        this.applyBillingEnabled(value3.billingEnabled ?? false);
      } else
        value2.status === 401 &&
          (sessionManagerLogger.warn(`Session revoked (401 from session-info)`),
          this.ipc.notify(`sign-out`));
    } catch {
      sessionManagerLogger.warn(`Failed to fetch session info`);
      this.emit(`offline`);
    }
  }
  async loadLegacySession(arg1, arg2) {
    (await this.migrateLegacySession(arg2)) ||
      (sessionManagerLogger.info(`Using session for ${arg1}`),
      this.setState({
        status: 2,
        session: {
          token: arg2,
          user: {
            email: arg1,
            realName: ``,
            slug: ``,
            profileUrl: ``,
          },
          needsProfileCompletion: false,
        },
      }),
      this.identify(arg1));
  }
  async migrateLegacySession(arg1) {
    sessionManagerLogger.info(`Migrating legacy license...`);
    this.analytics.capture(`auth-migration-silent-start`, {});
    try {
      let value = await this.deviceId(),
        value2 = await fetch(`${this.apiHostName}/auth/device-login`, {
          method: `POST`,
          headers: {
            "Content-Type": `application/json`,
          },
          body: JSON.stringify({
            method: `migrate`,
            licenseToken: arg1,
            deviceId: value || `unknown`,
            clientType,
            clientHost: platform.os,
            extensionHost: clientType === `extension` ? hx : void 0,
          }),
        });
      if (value2.status === 401)
        return (
          sessionManagerLogger.warn(`Legacy license rejected, login needed`),
          this.signOut(),
          true
        );
      if (!value2.ok)
        return (
          sessionManagerLogger.warn(`Silent migration failed, falling back to old token`),
          this.emit(`online`),
          this.analytics.capture(`auth-migration-silent-failed`, {
            error: `migration_request_failed`,
          }),
          false
        );
      let value3 = await value2.json();
      this.ipc.notify(`set-session`, {
        email: value3.email,
        token: value3.sessionToken,
      });
      sessionManagerLogger.info(`Silent migration successful for ${value3.email}`);
      this.analytics.capture(`auth-migration-silent-success`, {
        userCreated: value3.status === `migrated_new`,
      });
      this.setState({
        status: 2,
        session: {
          token: value3.sessionToken,
          user: {
            email: value3.email,
            realName: ``,
            slug: value3.slug ?? ``,
            profileUrl: value3.profileUrl ?? ``,
          },
          needsProfileCompletion: value3.needsCompletion,
        },
        profileCompletion: value3.needsCompletion ? value3 : void 0,
      });
      this.refreshBillingEntitlement(value3.sessionToken);
      this.analytics.setPersonProperties({
        authVersion: 2,
        clientType,
      });
      this.identify(value3.email, `silent_migration`);
      this.emit(`online`);
      return true;
    } catch (error) {
      sessionManagerLogger.warn(`Silent migration error, falling back to old token`, error);
      this.emit(`offline`);
      this.analytics.capture(`auth-migration-silent-failed`, {
        error: `migration_exception`,
      });
      return false;
    }
  }
};
var ApiHostContext = (0, React.createContext)(void 0);
function iM() {
  let context = React.useContext(ApiHostContext);
  if (!context) throw Error(`useSessionManager must be used within a SessionManagerContext`);
  return context;
}

function ApiHostProvider({ apiHostName: apiHostName2, children }) {
  let analytics = useAnalytics(),
    [state] = React.useState(() => new HBt(IpcSingleton.getIPC(), apiHostName2, analytics));
  return <ApiHostContext.Provider value={state}>{children}</ApiHostContext.Provider>;
}

function GBt(value = true) {
  let item = localStorage.getItem(`theme`);
  return (item ? item === `dark` : value) ? `dark` : `light`;
}

function applyTheme(value = true) {
  let result = GBt(value);
  document.documentElement.classList.remove(`dark`, `light`);
  document.documentElement.classList.add(result);
}

function subscribeTheme(arg1) {
  let handleAction = (arg12) => {
    arg12.key === `theme` &&
      (arg12.newValue === `dark` || arg12.newValue === `light`) &&
      arg1(arg12.newValue);
  };
  window.addEventListener(`storage`, handleAction);
  return () => window.removeEventListener(`storage`, handleAction);
}

function JBt() {
  let [colorScheme, setColorScheme] = React.useState(localStorage.getItem(`theme`) ?? `dark`),
    callback = React.useCallback((arg1) => {
      setColorScheme(arg1);
    }, []),
    callback2 = React.useCallback((arg1) => {
      localStorage.setItem(`theme`, arg1);
      setColorScheme(arg1);
    }, []);
  React.useEffect(() => subscribeTheme(setColorScheme), []);
  return {
    colorScheme,
    toggleTheme: React.useCallback(() => {
      callback2(colorScheme === `light` ? `dark` : `light`);
    }, [colorScheme, callback2]),
    setTheme: callback2,
    applyTheme: callback,
  };
}

export { ApiHostProvider, JBt, applyTheme, iM, rM, subscribeTheme };
