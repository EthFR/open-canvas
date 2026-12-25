export interface SSEMessage {
  event?: string;
  data: string;
}

function parseFrame(raw: string): SSEMessage | undefined {
  let event: string | undefined;
  const dataLines: string[] = [];

  for (const line of raw.split("\n")) {
    // Comments start with ":"
    if (!line || line.startsWith(":")) {
      continue;
    }

    const fieldValueSeparator = line.indexOf(":");
    const field =
      fieldValueSeparator === -1 ? line : line.slice(0, fieldValueSeparator);
    let value =
      fieldValueSeparator === -1 ? "" : line.slice(fieldValueSeparator + 1);

    if (value.startsWith(" ")) {
      value = value.slice(1);
    }

    if (field === "data") {
      dataLines.push(value);
    } else if (field === "event") {
      event = value;
    }
  }

  if (dataLines.length === 0) {
    return undefined;
  }

  return { event, data: dataLines.join("\n") };
}

export async function* parseSSEStream(
  body: ReadableStream<Uint8Array>,
): AsyncGenerator<SSEMessage> {
  const reader = body.getReader();
  const decoder = new TextDecoder();
  let buffer = "";

  try {
    while (true) {
      const { done, value } = await reader.read();

      if (done) {
        break;
      }

      buffer += decoder.decode(value, { stream: true }).replace(/\r\n/g, "\n");

      let frameBoundary = buffer.indexOf("\n\n");

      while (frameBoundary !== -1) {
        const frame = buffer.slice(0, frameBoundary);
        const message = parseFrame(frame);

        if (message) {
          yield message;
        }

        buffer = buffer.slice(frameBoundary + 2);
        frameBoundary = buffer.indexOf("\n\n");
      }
    }

    // Flush any trailing frame that was not terminated by a blank line.
    const message = parseFrame(buffer);
    if (message) {
      yield message;
    }
  } finally {
    await reader.cancel().catch(() => {});
  }
}
