import type * as mediasoupClientTypes from "mediasoup-client/types";

export type RoomId = string;

export type ClientId = string;

/**
 * State of a room.
 *
 * @todo Add more fields.
 */
export type SerializedRoom = {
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
export type SerializedClient = {
  /**
   * Id of the client.
   */
  clientId: ClientId;
};

/**
 * Parameters of a mediasoup WebRtcTransport needed by the client to create its
 * local transport.
 */
export type WebRtcTransportParameters = {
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
export type DataConsumerParameters = {
  id: string;
  dataProducerId: string;
  sctpStreamParameters: mediasoupClientTypes.SctpStreamParameters;
  label?: string;
  protocol?: string;
};
