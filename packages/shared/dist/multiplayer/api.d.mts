import { n as DataConsumerParameters, o as WebRtcTransportParameters, r as RoomId, t as ClientId } from "../types-BXNIQkgE.mjs";
import * as mediasoupClientTypes from "mediasoup-client/types";
//#region src/multiplayer/apiMessages.d.ts
/**
 * Requests sent from client to SFU using the HTTP API.
 *
 * `handler` tells which class processes the request in the SFU.
 */
type ApiRequestDefinition = {
  name: "createClient";
  handler: "Room";
  method: "POST";
  path: ["rooms", {
    roomId: RoomId;
  }, "clients"];
  internalData: {
    remoteAddress: string;
  };
  responseData: {
    clientId: ClientId;
    routerRtpCapabilities: mediasoupClientTypes.RtpCapabilities;
    sendTransport: WebRtcTransportParameters;
    recvTransport: WebRtcTransportParameters;
    dataConsumer: DataConsumerParameters;
    dataProducerId: string;
  };
} | {
  name: "connectClient";
  handler: "Client";
  method: "POST";
  path: ["rooms", {
    roomId: RoomId;
  }, "clients", {
    clientId: ClientId;
  }, "connect"];
  data: {
    sendTransportDtlsParameters: mediasoupClientTypes.DtlsParameters;
    recvTransportDtlsParameters: mediasoupClientTypes.DtlsParameters;
    dataProducer: {
      sctpStreamParameters: Omit<mediasoupClientTypes.SctpStreamParameters, "streamId"> & {
        streamId: number;
      };
      label?: string;
      protocol?: string;
    };
  };
};
//#endregion
//#region src/multiplayer/api.d.ts
type ApiMethod = "GET" | "HEAD" | "POST" | "PUT" | "PATCH" | "DELETE" | "OPTIONS";
type ApiPath = (string | {
  [key: string]: string;
})[];
type RequestNameApiMethodMap<U extends {
  name: string;
  method: ApiMethod;
}> = { [K in U as K["name"]]: K["method"]; };
type RequestNameApiPathMap<U extends {
  name: string;
  path: ApiPath;
}> = { [K in U as K["name"]]: K["path"]; };
type RequestNameDataMap<U extends {
  name: string;
}> = { [K in U as K["name"]]: K extends {
  data: infer D;
} ? D : undefined; };
type RequestNameInternalDataMap<U extends {
  name: string;
}> = { [K in U as K["name"]]: K extends {
  internalData: infer D;
} ? D : undefined; };
type RequestNameResponseDataMap<U extends {
  name: string;
}> = { [K in U as K["name"]]: K extends {
  responseData: infer R;
} ? R : undefined; };
export type RequestName = ApiRequestDefinition["name"];
export type RequestNameForRoom = Extract<ApiRequestDefinition, {
  handler: "Room";
}>["name"];
export type RequestNameForClient = Extract<ApiRequestDefinition, {
  handler: "Client";
}>["name"];
export type RequestApiMethod<Name extends RequestName> = RequestNameApiMethodMap<ApiRequestDefinition>[Name];
export type RequestApiPath<Name extends RequestName> = RequestNameApiPathMap<ApiRequestDefinition>[Name];
export type RequestData<Name extends RequestName> = RequestNameDataMap<ApiRequestDefinition>[Name];
type RequestInternalData<Name extends RequestName> = RequestNameInternalDataMap<ApiRequestDefinition>[Name];
export type RequestResponseData<Name extends RequestName> = RequestNameResponseDataMap<ApiRequestDefinition>[Name];
/**
 * A request as given to processApiRequest() methods in the SFU. `data` and
 * `internalData` are mandatory or forbidden depending on whether the request
 * has them.
 */
export type ApiRequest<Name extends RequestName> = {
  name: Name;
  method: RequestApiMethod<Name>;
  path: RequestApiPath<Name>;
} & (RequestData<Name> extends undefined ? {
  data?: undefined;
} : {
  data: RequestData<Name>;
}) & (RequestInternalData<Name> extends undefined ? {
  internalData?: undefined;
} : {
  internalData: RequestInternalData<Name>;
});
export type TypedApiRequest<Name extends RequestName> = { [N in Name]: {
  name: N;
  method: RequestApiMethod<N>;
  path: RequestApiPath<N>;
  data: RequestData<N>;
  internalData: RequestInternalData<N>;
  accept: RequestResponseData<N> extends undefined ? (responseData?: undefined) => void : (responseData: RequestResponseData<N>) => void;
}; }[Name];
//#endregion
//# sourceMappingURL=api.d.mts.map