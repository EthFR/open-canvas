import { IPCHost, type IPCMessage, IPCSendResult } from "@ha/shared";
import EventEmitter from "eventemitter3";

export function createLoopbackIPC(): IPCHost {
  const events = new EventEmitter();

  return new IPCHost(
    (callback: (message: IPCMessage) => void) => {
      events.on("message", callback);
      return () => {
        events.off("message", callback);
      };
    },
    (message: IPCMessage) => {
      events.emit("message", message);
      return IPCSendResult.Sent;
    },
  );
}
