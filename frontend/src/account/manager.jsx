import { Bt, Logger, Mu, Qe, ao, iDt, nDt, rM } from "../runtime.js";

var accountManagerLogger = new Logger(`editor:account-manager`);
var sVt = 36e5;
var cVt = 1e4;
var lVt = class extends Qe.default {
  constructor(arg1, arg2, arg3, arg4, arg5) {
    super();
    this.ipc = arg1;
    this.apiHostName = arg2;
    this.sessionManager = arg3;
    this.analytics = arg4;
    this.agentSettings = arg5;
    this.state = {
      currentWorkspace: void 0,
      planInfo: void 0,
      upgradeOptions: void 0,
      planLoading: false,
      usageSummary: void 0,
      limitReached: false,
    };
    this.isOffline = false;
    this.planRequest = 0;
    this.usageSummaryRequest = 0;
    this.penModelCatalogRequest = 0;
    this.billingVisitUntil = 0;
    this.subscribe = (arg12) => (
      this.on(`change`, arg12),
      () => {
        this.off(`change`, arg12);
      }
    );
    this.getState = () => this.state;
    this.setCurrentWorkspace = (arg12) => {
      this.update({
        currentWorkspace: arg12,
      });
      this.sync();
    };
    this.loadWorkspaces = async () => {
      let value = await fetch(`${this.apiHostName}/user/workspaces`, {
        headers: await this.headers(),
      });
      if (!value.ok) throw Error(`Failed to load workspaces: ${value.status}`);
      let value2 = await value.json();
      value2.userId && this.sessionManager.setUserId(value2.userId);
      return value2.organizations;
    };
    this.fetchUsageStatus = async (arg12, arg22) => {
      let value = await fetch(`${this.apiHostName}/public/usage-status`, {
        method: `POST`,
        headers: await this.headers({
          "Content-Type": `application/json`,
        }),
        body: JSON.stringify({
          organizationId: arg22,
          featureKey: arg12,
          timeZone: Intl.DateTimeFormat().resolvedOptions().timeZone,
        }),
      });
      if (!value.ok) throw Error(`Failed to load usage status: ${value.status}`);
      let value2 = await value.json();
      typeof value2.billingEnabled == `boolean` &&
        this.sessionManager.applyBillingEnabled(value2.billingEnabled);
      return value2;
    };
    this.loadUsage = (arg12) => this.fetchUsageStatus(ao, arg12);
    this.loadUpgradeOptions = async (arg12) => {
      let value = await fetch(`${this.apiHostName}/public/upgrade-options`, {
        method: `POST`,
        headers: await this.headers({
          "Content-Type": `application/json`,
        }),
        body: JSON.stringify(
          nDt.bodySchema.parse({
            organizationId: arg12,
          }),
        ),
      });
      if (!value.ok) throw Error(`Failed to load upgrade options: ${value.status}`);
      return nDt.responseSchema.parse(await value.json());
    };
    this.loadUsageSummary = async () => {
      let value = new URLSearchParams(),
        organizationId = this.organizationId;
      organizationId && value.set(`organizationId`, organizationId);
      let value2 = await fetch(`${this.apiHostName}/usage/summary?${value}`, {
        headers: await this.headers(),
      });
      if (!value2.ok) throw Error(`Failed to load usage summary: ${value2.status}`);
      return iDt.responseSchema.parse(await value2.json());
    };
    this.refreshBilling = () => {
      this.refreshPlanInfo();
      this.refreshUsageSummary();
    };
    this.openUpgradeUrl = async (arg12) => {
      this.billingVisitUntil = Date.now() + sVt;
      try {
        let value;
        try {
          let value3 = new URL(arg12);
          value = `${value3.pathname}${value3.search}`;
        } catch {
          value = void 0;
        }
        let value2 = await fetch(`${this.apiHostName}/public/web-handoff-token`, {
          method: `POST`,
          headers: await this.headers({
            "Content-Type": `application/json`,
          }),
          body: JSON.stringify(
            value
              ? {
                  next: value,
                }
              : {},
          ),
        });
        if (value2.ok) {
          let value3 = await value2.json();
          if (value3.url) {
            this.ipc.notify(`open-external-url`, {
              url: value3.url,
            });
            return;
          }
        }
      } catch {}
      this.ipc.notify(`open-external-url`, {
        url: arg12,
      });
    };
  }
  start() {
    let handleAction = () => {
        Date.now() < this.billingVisitUntil && this.refreshBilling();
        this.lastPenModelCatalogKey === void 0 && this.sync();
      },
      handleAction2 = () => this.sync();
    window.addEventListener(`focus`, handleAction);
    let result = this.sessionManager.subscribe(handleAction2);
    this.ipc.on(`current-workspace-changed`, this.setCurrentWorkspace);
    this.loadCurrentWorkspace();
    this.sync();
    return () => {
      window.removeEventListener(`focus`, handleAction);
      result();
      this.ipc.off(`current-workspace-changed`, this.setCurrentWorkspace);
      this.lastSyncKey = void 0;
      this.lastPenModelCatalogKey = void 0;
    };
  }
  setOffline(arg1) {
    this.isOffline = arg1;
    arg1 &&
      ((this.lastSyncKey = void 0),
      this.agentSettings?.penModelCatalog || (this.lastPenModelCatalogKey = void 0));
    this.sync();
  }
  async loadCurrentWorkspace() {
    try {
      let value = await this.ipc.request(`get-current-workspace`);
      value && this.setCurrentWorkspace(value);
    } catch (error) {
      accountManagerLogger.error(`Failed to load the current workspace`, error);
      Mu(error);
    }
  }
  get organizationId() {
    return this.state.currentWorkspace?.organizationId;
  }
  get token() {
    return this.sessionManager.getState().session?.token ?? ``;
  }
  get billingEnabled() {
    return this.sessionManager.getState().billingEnabled;
  }
  async headers(arg1) {
    let options = {
        ...arg1,
        Authorization: `Bearer ${this.token}`,
      },
      { deviceId } = await this.ipc.request(`get-device-id`);
    deviceId && (options[`X-Device-Id`] = deviceId);
    return options;
  }
  sync() {
    if (this.isOffline || !this.token) {
      let value = !this.isOffline && this.sessionManager.getState().status === rM.Loading;
      this.agentSettings?.setPenModelCatalogLoading(value);
    }
    if (this.isOffline) return;
    let result = [this.token, this.organizationId].join(`
`);
    result !== this.lastPenModelCatalogKey &&
      ((this.lastPenModelCatalogKey = result),
      this.agentSettings?.setPenModelCatalog(void 0),
      this.refreshPenModelCatalog());
    let result2 = [this.billingEnabled, this.token, this.organizationId].join(`
`);
    result2 !== this.lastSyncKey &&
      ((this.lastSyncKey = result2),
      this.untrackPlan(),
      this.update({
        planInfo: void 0,
        upgradeOptions: void 0,
        usageSummary: void 0,
      }),
      !this.billingEnabled || !this.token
        ? (this.planRequest++,
          this.update({
            planLoading: false,
          }))
        : (this.update({
            planLoading: true,
          }),
          this.refreshBilling()));
  }
  refreshPlanInfo() {
    if (this.isOffline || !this.billingEnabled || !this.token) return;
    let value = ++this.planRequest;
    this.loadUpgradeOptions(this.organizationId)
      .then((result) => {
        value === this.planRequest &&
          (this.update({
            upgradeOptions: result,
            planInfo: result.billingEnabled
              ? {
                  name: result.planName,
                  canUpgrade: result.upgradeOptions.length > 0,
                  canManageBilling: result.canManageBilling,
                  billingUrl: result.upgradeUrl,
                  hasSubscription: result.hasSubscription,
                  cancellation: result.cancellation,
                  renewsAt: result.renewsAt,
                  cancelsAt: result.cancelsAt,
                  paymentIssue: result.paymentIssue,
                  earlyBird: result.earlyBird ?? void 0,
                }
              : void 0,
          }),
          result.billingEnabled && this.trackPlan(result.planName));
      })
      .catch((error) => {
        value === this.planRequest &&
          (accountManagerLogger.error(`Failed to load plan name:`, error), Mu(error));
      })
      .finally(() => {
        value === this.planRequest &&
          this.update({
            planLoading: false,
          });
      });
  }
  trackPlan(arg1) {
    let organizationId = this.organizationId;
    this.analytics.register({
      plan: arg1,
      ...(organizationId
        ? {
            organizationId,
          }
        : {}),
    });
    this.analytics.setPersonProperties({
      plan: arg1,
    });
  }
  untrackPlan() {
    this.analytics.unregister(`plan`);
    this.analytics.unregister(`organizationId`);
  }
  async refreshPenModelCatalog() {
    let value = ++this.penModelCatalogRequest;
    if (this.agentSettings && this.token) {
      this.agentSettings.setPenModelCatalogLoading(true);
      try {
        let value2 = await Bt(
          `${this.apiHostName}/inference/v1`,
          this.token,
          this.organizationId,
          AbortSignal.timeout(cVt),
        );
        value === this.penModelCatalogRequest && this.agentSettings.setPenModelCatalog(value2);
      } catch (error) {
        if (value !== this.penModelCatalogRequest) return;
        accountManagerLogger.warn(`Failed to load OpenCanvas models:`, error);
        this.lastPenModelCatalogKey = void 0;
        this.agentSettings.setPenModelCatalog(void 0);
      } finally {
        value === this.penModelCatalogRequest && this.agentSettings.setPenModelCatalogLoading(false);
      }
    }
  }
  refreshUsageSummary() {
    if (this.isOffline || !this.billingEnabled || !this.token) return;
    let value = ++this.usageSummaryRequest;
    this.loadUsageSummary()
      .then((result) => {
        value === this.usageSummaryRequest &&
          this.update({
            usageSummary: result,
          });
      })
      .catch((error) => {
        value === this.usageSummaryRequest &&
          (accountManagerLogger.error(`Failed to load usage summary:`, error), Mu(error));
      });
  }
  update(arg1) {
    let options = {
      ...this.state,
      ...arg1,
    };
    options.limitReached = !!options.usageSummary?.features.some(
      (arg12) =>
        !arg12.binary &&
        arg12.key !== `parallel_agents` &&
        typeof arg12.limit == `number` &&
        arg12.limit > 0 &&
        arg12.used >= arg12.limit,
    );
    this.state = options;
    this.emit(`change`);
  }
};

export { lVt };
