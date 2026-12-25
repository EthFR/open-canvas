declare namespace protocol_d_exports {
  export { ErrorResponse, IncomingRequest, MessageDataType, MessageEmptyDataType, Notification, NotificationName, NotificationType, NotificationTypeMap, OutgoingRequest, OutgoingRequestByName, RequestName, RequestReturnType, RequestType, RequestTypeMap, SuccessResponse, WireErrorResponse, WireNotification, WireRequest, WireSuccessResponse };
}
/**
 * Types defining the syntax of requests, responses and notifications exchanged
 * between clients and SFU via the SignalEndpoint interface.
 */
/**
 * The type of `data` field in any message, including request, notification,
 * success response and error response.
 */
export type MessageDataType = Record<string, unknown>;
/**
 * Conventient type to express empty `data` object.
 */
export type MessageEmptyDataType = Record<string, never>;
/**
 * Definition of a notification.
 */
export type NotificationType<Name extends string, Data extends MessageDataType> = {
  name: Name;
  data: Data;
};
/**
 * Map with notification definitions.
 */
export type NotificationTypeMap = {
  name: string;
  data: MessageDataType;
};
/**
 * @remarks
 * - For future use.
 */
export type NotificationName<T extends NotificationTypeMap> = T["name"];
/**
 * Definition of a request.
 */
export type RequestType<Name extends string, Data extends MessageDataType, ReturnData extends MessageDataType> = {
  name: Name;
  data: Data;
  returnData: ReturnData;
};
/**
 * Map with request definitions.
 */
export type RequestTypeMap = {
  name: string;
  data: MessageDataType;
  returnData: MessageDataType;
};
export type RequestName<T extends RequestTypeMap> = T["name"];
export type RequestReturnType<T extends RequestTypeMap, N extends RequestName<T>> = T extends RequestTypeMap ? Extract<T, {
  name: N;
  returnData: MessageDataType;
}>["returnData"] : never;
/**
 * Wire content of a notification.
 */
export type WireNotification<T extends NotificationTypeMap> = { [N in T["name"]]: {
  type: "Notification";
  name: N;
  data: Extract<T, {
    name: N;
  }>["data"];
}; }[T["name"]];
/**
 * Notification for public usage.
 */
export type Notification<T extends NotificationTypeMap> = { [N in T["name"]]: {
  name: N;
  data: Extract<T, {
    name: N;
  }>["data"];
}; }[T["name"]];
/**
 * Wire content of a request.
 */
export type WireRequest<T extends RequestTypeMap> = { [N in T["name"]]: {
  type: "Request";
  name: N;
  data: Extract<T, {
    name: N;
  }>["data"];
  timeoutMs: number;
  id: number;
}; }[T["name"]];
/**
 * Outgoing request for public usage.
 */
export type OutgoingRequest<T extends RequestTypeMap> = { [N in T["name"]]: {
  name: N;
  data: Extract<T, {
    name: N;
  }>["data"];
  timeoutMs?: number;
}; }[T["name"]];
/**
 * Outgoing request with the given name.
 */
export type OutgoingRequestByName<T extends RequestTypeMap, N extends RequestName<T>> = Extract<OutgoingRequest<T>, {
  name: N;
}>;
/**
 * Incoming request for public usage.
 */
export type IncomingRequest<T extends RequestTypeMap> = { [N in T["name"]]: {
  name: N;
  data: Extract<T, {
    name: N;
  }>["data"];
  timeoutMs: number;
  ok: (data: RequestReturnType<T, N>) => void;
  error: (error: Error, errorData?: MessageDataType) => void;
}; }[T["name"]];
/**
 * Wire content of a success response.
 */
export type WireSuccessResponse<T extends RequestTypeMap, N extends RequestName<T>> = {
  type: "Ok";
  id: number;
  data: RequestReturnType<T, N>;
};
/**
 * Success content of a response for public usage.
 */
export type SuccessResponse<T extends RequestTypeMap, N extends RequestName<T>> = {
  data: RequestReturnType<T, N>;
};
/**
 * Wire content of an error response.
 */
export type WireErrorResponse = {
  type: "Error";
  id: number;
  error: string;
  message: string;
  data: MessageDataType;
};
/**
 * Error response for public usage.
 */
export type ErrorResponse = Pick<WireErrorResponse, "error" | "message" | "data">;
//#endregion
export { protocol_d_exports as t };
//# sourceMappingURL=protocol.d.mts.map