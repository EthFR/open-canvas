import * as mediasoupClientTypes from "mediasoup-client/types";
//#region src/multiplayer/types.d.ts
type RoomId = string;
type ClientId = string;
/**
 * State of a room.
 *
 * @todo Add more fields.
 */
type SerializedRoom = {
  /**
   * Id of the room.
   */
  roomId: RoomId;
  /**
   * Fully connected clients, excluding the client to which the room state is
   * sent.
   */
  clients: SerializedClient[];
};
/**
 * State of a client in a room.
 *
 * @todo Add more fields.
 */
type SerializedClient = {
  /**
   * Id of the client.
   */
  clientId: ClientId;
};
/**
 * Parameters of a mediasoup WebRtcTransport needed by the client to create its
 * local transport.
 */
type WebRtcTransportParameters = {
  id: string;
  iceParameters: mediasoupClientTypes.IceParameters;
  iceCandidates: mediasoupClientTypes.IceCandidate[];
  dtlsParameters: mediasoupClientTypes.DtlsParameters;
  sctpParameters: mediasoupClientTypes.SctpParameters;
};
/**
 * Parameters of a mediasoup DataConsumer needed by the client to create its
 * local DataConsumer.
 */
type DataConsumerParameters = {
  id: string;
  dataProducerId: string;
  sctpStreamParameters: mediasoupClientTypes.SctpStreamParameters;
  label?: string;
  protocol?: string;
};
//#endregion
export { SerializedRoom as a, SerializedClient as i, DataConsumerParameters as n, WebRtcTransportParameters as o, RoomId as r, ClientId as t };
//# sourceMappingURL=types-BXNIQkgE.d.mts.map