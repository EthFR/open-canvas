import type { AppProtocolDefinition } from "./clientProtocolMessages";
import type * as protocol from "./protocol";

/**
 * Application notifications from client to SFU.
 */
type AppNotificationFromClientToSfu =
  /**
   * @todo Remove. Example notification.
   */
  protocol.NotificationType<"move-cursor", { x: number; y: number }>;

/**
 * Application notifications from SFU to client.
 */
type AppNotificationFromSfuToClient =
  /**
   * @todo Remove. Example notification.
   */
  protocol.NotificationType<"cursor-moved", { x: number; y: number }>;

/**
 * Messages of the application.
 */
export type AppProtocol = AppProtocolDefinition<{
  notificationFromClientToSfu: AppNotificationFromClientToSfu;
  requestFromClientToSfu: never;
  notificationFromSfuToClient: AppNotificationFromSfuToClient;
  requestFromSfuToClient: never;
}>;
