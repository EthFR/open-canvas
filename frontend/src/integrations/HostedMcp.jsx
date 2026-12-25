import { FormattedMessage, defineMessages, iR, platform, u6r } from "../runtime.js";

function HostedMcpConnection({ manager }) {
  let result = u6r(manager);
  return (
    <span className="text-xs text-muted-foreground">
      <HostedMcpStatus status={result} />
    </span>
  );
}

function HostedMcpStatus({ status }) {
  switch (status.state) {
    case `connecting`:
      return <FormattedMessage id="hostedMCP.connecting" defaultMessage="Connecting…" />;
    case `connected`:
      return <FormattedMessage id="hostedMCP.connected" defaultMessage="Connected" />;
    case `disconnected`:
      return status.willReconnect ? (
        <FormattedMessage id="hostedMCP.reconnecting" defaultMessage="Reconnecting…" />
      ) : status.closeCode === iR.ProtocolOutdated ? (
        <FormattedMessage
          id="hostedMCP.reloadToReconnect"
          defaultMessage="Reload {productName} to reconnect"
          values={{
            productName: platform.productName,
          }}
        />
      ) : (
        <FormattedMessage id="hostedMCP.couldNotConnect" defaultMessage="Couldn't connect" />
      );
  }
}

var C$ = defineMessages({
  signedIn: {
    id: `onboarding.connection.signedIn`,
    defaultMessage: `Signed in`,
  },
  notConnected: {
    id: `onboarding.connection.notConnected`,
    defaultMessage: `Not connected`,
  },
  apiKeySet: {
    id: `onboarding.connection.apiKeySet`,
    defaultMessage: `API key set`,
  },
  apiKeyConnected: {
    id: `onboarding.connection.apiKeyConnected`,
    defaultMessage: `API key connected`,
  },
  automatic: {
    id: `onboarding.connection.automatic`,
    defaultMessage: `Automatically connected`,
  },
  externalConfig: {
    id: `onboarding.connection.externalConfig`,
    defaultMessage: `External configuration`,
  },
  checking: {
    id: `onboarding.connection.checking`,
    defaultMessage: `Checking connection…`,
  },
  notChecked: {
    id: `onboarding.connection.notChecked`,
    defaultMessage: `Not checked`,
  },
});
function p6r(arg1, arg2, arg3, arg4) {
  if (arg2 !== void 0)
    return {
      connected: arg2,
      label: arg2 ? C$.signedIn : C$.notConnected,
    };
  if (arg3 !== void 0)
    return {
      connected: arg3,
      label: arg3 ? C$.apiKeySet : C$.notConnected,
    };
  switch (arg1) {
    case `connected`:
      return {
        connected: true,
        label: arg4 === `api-key` ? C$.apiKeyConnected : C$.automatic,
      };
    case `external-config`:
      return {
        connected: false,
        label: C$.externalConfig,
      };
    case `not-connected`:
      return {
        connected: false,
        label: C$.notConnected,
      };
    case `checking`:
      return {
        connected: false,
        label: C$.checking,
      };
    case void 0:
      return {
        connected: false,
        label: C$.notChecked,
      };
  }
}

var m6r = {
  claude: {
    src: `images/onboarding/claude.png`,
    width: 275.4807692307692,
    height: 275,
    offset: 43.269230769230774,
  },
  codex: {
    src: `images/onboarding/chatgpt.png`,
    width: 275,
    height: 274.5192307692308,
    offset: 43.269230769230774,
  },
  google: {
    src: `images/onboarding/gemini.png`,
    width: 475,
    height: 475,
    offset: 86.53846153846155,
  },
  xai: {
    src: `images/onboarding/grok.png`,
    width: 481.7307692307692,
    height: 477.8846153846154,
    offset: 86.53846153846155,
  },
  "kimi-coding": {
    src: `images/onboarding/kimi.png`,
    width: 471.1538461538462,
    height: 468.2692307692308,
    offset: 86.53846153846155,
  },
  deepseek: {
    src: `images/onboarding/deepseek.png`,
    width: 481.7307692307692,
    height: 460.5769230769231,
    offset: 86.53846153846155,
  },
  "opencode-go": {
    src: `images/onboarding/opencode.png`,
    width: 477.8846153846154,
    height: 496.1538461538462,
    offset: 86.53846153846155,
  },
  openrouter: {
    src: `images/onboarding/openrouter.png`,
    width: 487.5,
    height: 463.4615384615385,
    offset: 86.53846153846155,
  },
  fireworks: {
    src: `images/onboarding/fireworks.png`,
    width: 503.8461538461538,
    height: 453.8461538461538,
    offset: 86.53846153846155,
  },
  "github-copilot": {
    src: `images/onboarding/copilot.png`,
    width: 480.7692307692308,
    height: 479.8076923076923,
    offset: 86.53846153846155,
  },
  antigravity: {
    src: `images/onboarding/antigravity.png`,
    width: 480.7692307692308,
    height: 475,
    offset: 86.53846153846155,
  },
  cursor: {
    src: `images/onboarding/cursor.png`,
    width: 475.96153846153845,
    height: 486.53846153846155,
    offset: 86.53846153846155,
  },
  opencode: {
    src: `images/onboarding/opencode-zen.png`,
    width: 456.7307692307692,
    height: 469.2307692307692,
    offset: 86.53846153846155,
  },
  together: {
    src: `images/onboarding/together.png`,
    width: 482.6923076923077,
    height: 476.9230769230769,
    offset: 86.53846153846155,
  },
  moonshotai: {
    src: `images/onboarding/moonshot.png`,
    width: 482.6923076923077,
    height: 482.6923076923077,
    offset: 86.53846153846155,
  },
  zai: {
    src: `images/onboarding/z.png`,
    width: 466.3461538461538,
    height: 456.7307692307692,
    offset: 86.53846153846155,
  },
  kiro: {
    src: `images/onboarding/kiro.png`,
    width: 100,
    height: 100,
    offset: 0,
  },
};

export { C$, HostedMcpConnection, m6r, p6r };
