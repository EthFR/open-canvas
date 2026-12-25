# multiplayer

Code shared by multiplayer SFU and client, imported as `@ha/shared/multiplayer/*`: types of the HTTP API and of the messages exchanged over DataChannels, errors, `EnhancedEventEmitter` and `SignalEndpoint` among others.

It must work both in Node and in browser.

## Messages over DataChannels

- `clientProtocolMessages.ts`: Internal messages between client and SFU, plus the `appNotification` and `appRequest` messages that wrap application messages.
- `appProtocolMessages.ts`: `AppProtocol`, the application messages in each direction.
