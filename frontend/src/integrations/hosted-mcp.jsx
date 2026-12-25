import { BEt, Bgn, Grn, Lgn, Logger, Qe, Rgn, defineMessages, iR, tD } from "../runtime.js";

var hostedMcpManagerLogger = new Logger(`editor:hosted-mcp-manager`);
var Vgn = -32602;
var Hgn = 3e4;
var Ugn = 1e3;
var Wgn = 6e4;
var Ggn = new Set([iR.InvalidMessage, iR.Unauthorized, iR.ProtocolOutdated]);
var Kgn = class extends Error {
  constructor(arg1) {
    super(`Connect token request failed with status ${arg1}`);
    this.status = arg1;
  }
};
var qgn = class extends Qe.default {
  constructor({ ipc, sessionManager, apiHostName: apiHostName2, socketUrl, document: document2 }) {
    super();
    this.editorId = crypto.randomUUID();
    this.nextRequestId = 1;
    this.listenerAbort = new AbortController();
    this.lastFocusedAt = window.document.hasFocus() ? Date.now() : 0;
    this.isDisposed = false;
    this.reconnectAttempt = 0;
    this._status = {
      state: `disconnected`,
      willReconnect: false,
    };
    this.reportFocus = () => {
      this.lastFocusedAt = Date.now();
      this._status.state === `connected` &&
        this.send({
          jsonrpc: `2.0`,
          method: `notifications/editor/presence`,
          params: {
            documents: [this.document],
            focusedAt: this.lastFocusedAt,
          },
        });
    };
    this.handleVisibilityChange = () => {
      window.document.visibilityState === `visible` && this.reportFocus();
    };
    this.ipc = ipc;
    this.sessionManager = sessionManager;
    this.apiHostName = apiHostName2;
    this.socketUrl = socketUrl;
    this.document = document2;
    let { signal } = this.listenerAbort;
    window.addEventListener(`focus`, this.reportFocus, {
      signal,
    });
    window.document.addEventListener(`visibilitychange`, this.handleVisibilityChange, {
      signal,
    });
  }
  get status() {
    return this._status;
  }
  async connect() {
    this.setStatus({
      state: `connecting`,
    });
    let value;
    try {
      value = await this.fetchConnectToken();
    } catch (error) {
      hostedMcpManagerLogger.warn(`[hosted-mcp] failed to get a connect token`, error);
      let value3 = !(error instanceof Kgn && (error.status === 401 || error.status === 403));
      this.setStatus({
        state: `disconnected`,
        reason: String(error),
        willReconnect: value3,
      });
      value3 && this.scheduleReconnect();
      return;
    }
    if (this.isDisposed) return;
    let value2 = new WebSocket(this.socketUrl, [Lgn, value]);
    this.socket = value2;
    value2.addEventListener(`open`, () => {
      this.initializeRequestId = this.nextRequestId++;
      this.send({
        jsonrpc: `2.0`,
        id: this.initializeRequestId,
        method: `initialize`,
        params: {
          protocolVersion: 1,
          editorId: this.editorId,
          documents: [this.document],
          focusedAt: this.lastFocusedAt,
        },
      });
    });
    value2.addEventListener(`message`, (arg1) => {
      this.handleMessage({
        socket: value2,
        data: arg1.data,
      });
    });
    value2.addEventListener(`close`, (arg1) => {
      this.handleSocketClosed({
        socket: value2,
        closeCode: arg1.code,
        reason: arg1.reason,
      });
    });
  }
  dispose() {
    this.isDisposed = true;
    this.listenerAbort.abort();
    this.stopPing();
    clearTimeout(this.reconnectTimeout);
    this.socket?.close(1e3, `Editor closed`);
    this.socket = void 0;
  }
  handleSocketClosed({ socket, closeCode, reason }) {
    if (this.socket !== socket) return;
    this.socket = void 0;
    this.stopPing();
    let value = !this.isDisposed && (closeCode == null || !Ggn.has(closeCode));
    this.setStatus({
      state: `disconnected`,
      closeCode,
      reason,
      willReconnect: value,
    });
    value && this.scheduleReconnect();
  }
  scheduleReconnect() {
    if (this.isDisposed) return;
    let value = Math.min(Ugn * 2 ** this.reconnectAttempt, Wgn) * (0.5 + Math.random() / 2);
    this.reconnectAttempt++;
    this.reconnectTimeout = setTimeout(() => {
      this.reconnectTimeout = void 0;
      this.connect();
    }, value);
  }
  startPing(arg1) {
    this.pingInterval = setInterval(() => {
      this.pendingPingId == null
        ? ((this.pendingPingId = this.nextRequestId++),
          this.send({
            jsonrpc: `2.0`,
            id: this.pendingPingId,
            method: `ping`,
          }))
        : (hostedMcpManagerLogger.warn(`[hosted-mcp] the server stopped answering pings`),
          this.handleSocketClosed({
            socket: arg1,
            reason: `Server stopped answering`,
          }),
          arg1.close());
    }, Hgn);
  }
  stopPing() {
    clearInterval(this.pingInterval);
    this.pingInterval = void 0;
    this.pendingPingId = void 0;
  }
  async fetchConnectToken() {
    let session = this.sessionManager.session;
    if (session == null) throw Error(`Not signed in to OpenCanvas`);
    let value = await tD({
      api: BEt,
      body: void 0,
      config: {
        baseUrl: this.apiHostName,
        authToken: session.token,
      },
    });
    if (!value.ok) throw new Kgn(value.status);
    let { token } = BEt.responseSchema.parse(await value.json());
    return token;
  }
  handleMessage({ socket, data }) {
    let value;
    try {
      value = JSON.parse(String(data));
    } catch {
      hostedMcpManagerLogger.warn(`[hosted-mcp] ignored a message that isn't JSON`);
      return;
    }
    value.method === `tools/call` && value.id != null
      ? this.handleToolCall({
          socket,
          id: value.id,
          name: value.params?.name,
          args: value.params?.arguments ?? {},
          clientName: value.params?.clientName,
        })
      : value.id != null && value.id === this.pendingPingId
        ? (this.pendingPingId = void 0)
        : value.id != null &&
          value.id === this.initializeRequestId &&
          (value.error == null
            ? (hostedMcpManagerLogger.info(`[hosted-mcp] connected`),
              (this.reconnectAttempt = 0),
              this.setStatus({
                state: `connected`,
              }),
              this.socket != null && this.startPing(this.socket))
            : hostedMcpManagerLogger.warn(`[hosted-mcp] initialize was refused`, value.error));
  }
  async handleToolCall({ socket, id: id2, name, args, clientName }) {
    if (!Bgn(name)) {
      this.send({
        jsonrpc: `2.0`,
        id: id2,
        error: {
          code: Vgn,
          message: `Unknown tool ${name}`,
        },
      });
      return;
    }
    let value = await Grn(this.ipc, name, {
      id: crypto.randomUUID(),
      ...args,
      ...(typeof clientName == `string` && {
        clientName,
      }),
    });
    socket === this.socket &&
      (this.send({
        jsonrpc: `2.0`,
        id: id2,
        result: value,
      }) ||
        this.send({
          jsonrpc: `2.0`,
          id: id2,
          result: {
            isError: true,
            content: [
              {
                type: `text`,
                text: `The ${name} result is larger than ${Rgn / 1024 / 1024} MiB, the most the editor can send. Ask for a smaller screenshot or fewer nodes, or split the work into smaller calls.`,
              },
            ],
          },
        }));
  }
  send(arg1) {
    let result = JSON.stringify(arg1);
    return !Jgn(result) && (this.socket?.send(result), true);
  }
  setStatus(arg1) {
    this._status = arg1;
    this.emit(`status-change`, arg1);
  }
};
function Jgn(arg1) {
  return arg1.length > 33554432
    ? true
    : arg1.length * 3 <= 33554432
      ? false
      : new TextEncoder().encode(arg1).byteLength > Rgn;
}

var oR = defineMessages({
  roboticsFactory: {
    id: `agent.examplePrompts.prompt.roboticsFactory`,
    defaultMessage: `Design a control panel for a humanoid robotics factory floor`,
  },
  bugTriage: {
    id: `agent.examplePrompts.prompt.bugTriage`,
    defaultMessage: `Compare how Linear and Jira triage a bug, with the workflows side by side`,
  },
  coworkingBooking: {
    id: `agent.examplePrompts.prompt.coworkingBooking`,
    defaultMessage: `Design a warm, minimal booking site for a Lisbon coworking space`,
  },
  kyotoWeekend: {
    id: `agent.examplePrompts.prompt.kyotoWeekend`,
    defaultMessage: `Plan a car-free weekend in Kyoto for two, with a rainy-day option`,
  },
  matchaOrdering: {
    id: `agent.examplePrompts.prompt.matchaOrdering`,
    defaultMessage: `Design a playful ordering app for matcha cakes`,
  },
  penSitemap: {
    id: `agent.examplePrompts.prompt.penSitemap`,
    defaultMessage: `Draw a sitemap tree for OpenCanvas and trace the path to the desktop download`,
  },
  spaceTourism: {
    id: `agent.examplePrompts.prompt.spaceTourism`,
    defaultMessage: `Design a retro-futuristic landing page for a private space tourism company`,
  },
  pacificCoastTrip: {
    id: `agent.examplePrompts.prompt.pacificCoastTrip`,
    defaultMessage: `Plan a travel along the Pacific Coast Highway in California`,
  },
  fashionPortfolio: {
    id: `agent.examplePrompts.prompt.fashionPortfolio`,
    defaultMessage: `Design an editorial portfolio for an avant-garde fashion photographer`,
  },
  houseplants: {
    id: `agent.examplePrompts.prompt.houseplants`,
    defaultMessage: `Design a cozy mobile app for tracking houseplants and watering schedules`,
  },
  tradingTerminal: {
    id: `agent.examplePrompts.prompt.tradingTerminal`,
    defaultMessage: `Design a high-contrast realtime trading terminal`,
  },
  meditation: {
    id: `agent.examplePrompts.prompt.meditation`,
    defaultMessage: `Design a soft neumorphic meditation app inspired by Nordic winters`,
  },
  cinemaTicketing: {
    id: `agent.examplePrompts.prompt.cinemaTicketing`,
    defaultMessage: `Design a vintage ticketing site for an independent arthouse cinema`,
  },
  solarDashboard: {
    id: `agent.examplePrompts.prompt.solarDashboard`,
    defaultMessage: `Design a clean SaaS dashboard for a solar energy monitoring startup`,
  },
  sushiReservations: {
    id: `agent.examplePrompts.prompt.sushiReservations`,
    defaultMessage: `Design an elegant reservation app for a Michelin-star sushi omakase`,
  },
});
var Ygn = Object.values(oR);
var Xgn = [
  oR.solarDashboard,
  oR.roboticsFactory,
  oR.meditation,
  oR.coworkingBooking,
  oR.bugTriage,
  oR.penSitemap,
  oR.kyotoWeekend,
  oR.matchaOrdering,
  oR.fashionPortfolio,
];
var Zgn = [...Xgn, ...Ygn.filter((item) => !Xgn.includes(item))];
function Qgn(arg1, arg2) {
  if (arg2 >= arg1.length) return [...arg1];
  let items = [...arg1],
    items2 = [];
  for (; items2.length < arg2; ) {
    let result = Math.floor(Math.random() * items.length),
      [value] = items.splice(result, 1);
    value !== void 0 && items2.push(value);
  }
  return items2;
}

export { Qgn, Ygn, Zgn, qgn };
