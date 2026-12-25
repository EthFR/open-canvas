import type * as mediasoupClientTypes from "mediasoup-client/types";

import type {
  ClientId,
  DataConsumerParameters,
  RoomId,
  WebRtcTransportParameters,
} from "./types";

/**
 * Requests sent from client to SFU using the HTTP API.
 *
 * `handler` tells which class processes the request in the SFU.
 */
export type ApiRequestDefinition =
  | {
      name: "createClient";
      handler: "Room";
      method: "POST";
      path: ["rooms", { roomId: RoomId }, "clients"];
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
    }
  | {
      name: "connectClient";
      handler: "Client";
      method: "POST";
      path: [
        "rooms",
        { roomId: RoomId },
        "clients",
        { clientId: ClientId },
        "connect",
      ];
      data: {
        sendTransportDtlsParameters: mediasoupClientTypes.DtlsParameters;
        recvTransportDtlsParameters: mediasoupClientTypes.DtlsParameters;
        dataProducer: {
          // NOTE: `streamId` is optional in mediasoup-client but mandatory in
          // mediasoup. The 'producedata' event of mediasoup-client Transport
          // always provides it.
          sctpStreamParameters: Omit<
            mediasoupClientTypes.SctpStreamParameters,
            "streamId"
          > & { streamId: number };
          label?: string;
          protocol?: string;
        };
      };
    };
