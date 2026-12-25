import { FormattedMessage, React, SettingsRadio, platform, useIntl } from "../runtime.js";

function ChatSettings() {
  let intl = useIntl(),
    [checked, setChecked] = React.useState(() => {
      try {
        return localStorage.getItem(`pencil-chat-notifications`) !== `false`;
      } catch {
        return true;
      }
    });
  return (
    <div className="flex flex-col gap-8 pb-12">
      <h3 className="text-[22px] font-medium">
        <FormattedMessage id="settings.chat.title" defaultMessage="Chat" />
      </h3>
      <IntegrationGroup
        title={intl.formatMessage({
          id: `settings.chat.notifications`,
          defaultMessage: `Notifications`,
        })}
      >
        <IntegrationToggle
          label={intl.formatMessage({
            id: `settings.chat.notifyWhenDone`,
            defaultMessage: `Notify when agents finish`,
          })}
          description={intl.formatMessage({
            id: `settings.chat.notifyWhenDoneDescription`,
            defaultMessage: `Notify when agents finish designing while the app is in the background.`,
          })}
          checked={checked}
          onCheckedChange={(event) => {
            setChecked(event);
            try {
              localStorage.setItem(`pencil-chat-notifications`, String(event));
            } catch {}
            event &&
              platform.hasNotificationAPI &&
              Notification.permission === "default" &&
              Notification.requestPermission();
          }}
        />
      </IntegrationGroup>
    </div>
  );
}

function IntegrationGroup({ title, children }) {
  return (
    <section>
      <h4 className="pb-4 text-sm font-medium">{title}</h4>
      {children}
    </section>
  );
}

function IntegrationToggle({ label, description, checked, onCheckedChange, children }) {
  let id2 = React.useId();
  return (
    <label htmlFor={id2} className="flex items-center gap-4 border-y border-border py-3.5">
      <span className="flex min-w-0 flex-1 flex-col gap-3">
        <span className="flex flex-col gap-1">
          <span className="text-[13px] font-medium">{label}</span>
          <span className="text-xs leading-[1.4] text-muted-foreground">{description}</span>
        </span>
        {children}
      </span>
      <SettingsRadio id={id2} checked={checked} onCheckedChange={onCheckedChange} />
    </label>
  );
}

export { ChatSettings };
