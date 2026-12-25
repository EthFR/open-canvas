import { NotificationType, t as protocol_d_exports } from "./protocol.mjs";
import { AppProtocolDefinition } from "./clientProtocolMessages.mjs";
//#region src/multiplayer/appProtocolMessages.d.ts
/**
 * Application notifications from client to SFU.
 */
type AppNotificationFromClientToSfu =
/**
 * @todo Remove. Example notification.
 */
NotificationType<"move-cursor", {
  x: number;
  y: number;
}>;
/**
 * Application notifications from SFU to client.
 */
type AppNotificationFromSfuToClient =
/**
 * @todo Remove. Example notification.
 */
NotificationType<"cursor-moved", {
  x: number;
  y: number;
}>;
/**
 * Messages of the application.
 */
export type AppProtocol = AppProtocolDefinition<{
  notificationFromClientToSfu: AppNotificationFromClientToSfu;
  requestFromClientToSfu: never;
  notificationFromSfuToClient: AppNotificationFromSfuToClient;
  requestFromSfuToClient: never;
}>;
//#endregion
//# sourceMappingURL=appProtocolMessages.d.mts.map