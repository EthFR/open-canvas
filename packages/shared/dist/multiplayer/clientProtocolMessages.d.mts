import { MessageEmptyDataType, Notification, NotificationType, NotificationTypeMap, RequestType, RequestTypeMap, t as protocol_d_exports } from "./protocol.mjs";
import { a as SerializedRoom, i as SerializedClient, t as ClientId } from "../types-BXNIQkgE.mjs";
//#region src/multiplayer/clientProtocolMessages.d.ts
type AppProtocolMaps = {
  notificationFromClientToSfu: NotificationTypeMap;
  requestFromClientToSfu: RequestTypeMap;
  notificationFromSfuToClient: NotificationTypeMap;
  requestFromSfuToClient: RequestTypeMap;
};
/**
 * Definition of the messages of the application. They are opaque for this
 * library and travel wrapped in 'appNotification' and 'appRequest' messages.
 */
export type AppProtocolDefinition<T extends AppProtocolMaps = AppProtocolMaps> = T;
/**
 * Name and data of an application message.
 */
type AppMessage<T extends NotificationTypeMap> = Notification<T>;
/**
 * Notifications from SFU to client.
 */
export type NotificationFromSfuToClient<TAppProtocol extends AppProtocolDefinition = AppProtocolDefinition> =
/**
 * Sent to a client to inform it that the SFU has closed it.
 */
NotificationType<"closed", MessageEmptyDataType> |
/**
 * Sent to every joined client (except the new one) when a client joins the
 * room.
 */
NotificationType<"newClient", {
  /**
   * Client that has just joined the room.
   */
  serializedClient: SerializedClient;
}> |
/**
 * Sent to every joined client when another joined client is closed.
 */
NotificationType<"clientClosed", {
  /**
   * Id of the closed client.
   */
  clientId: ClientId;
}> |
/**
 * Application notification.
 */
NotificationType<"appNotification", AppMessage<TAppProtocol["notificationFromSfuToClient"]>>;
/**
 * Requests from SFU to client.
 */
export type RequestFromSfuToClient<TAppProtocol extends AppProtocolDefinition = AppProtocolDefinition> =
/**
 * Application request.
 */
RequestType<"appRequest", AppMessage<TAppProtocol["requestFromSfuToClient"]>, TAppProtocol["requestFromSfuToClient"]["returnData"]>;
/**
 * Notifications from client to SFU.
 */
export type NotificationFromClientToSfu<TAppProtocol extends AppProtocolDefinition = AppProtocolDefinition> =
/**
 * Application notification.
 */
NotificationType<"appNotification", AppMessage<TAppProtocol["notificationFromClientToSfu"]>>;
/**
 * Requests from client to SFU.
 */
export type RequestFromClientToSfu<TAppProtocol extends AppProtocolDefinition = AppProtocolDefinition> =
/**
 * Sent by the client to join the room once its DataChannels are open.
 */
RequestType<"join", MessageEmptyDataType, {
  /**
   * Current state of the room (excluding the client itself).
   */
  serializedRoom: SerializedRoom;
}> |
/**
 * Application request.
 */
RequestType<"appRequest", AppMessage<TAppProtocol["requestFromClientToSfu"]>, TAppProtocol["requestFromClientToSfu"]["returnData"]>;
//#endregion
//# sourceMappingURL=clientProtocolMessages.d.mts.map