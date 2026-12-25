import { afterEach, describe, expect, it, vi } from "vitest";
import {
  CompletionStreamScanner,
  computeInferenceCostMicroUsd,
  ESTIMATED_TOKENS_PER_IMAGE,
  estimatePromptTokens,
  estimateReservationMicroUsd,
  isPenInferenceRequestTooLargeError,
  PenFeedbackError,
  PenFeedbackRating,
  parseCompletionUsage,
  RESERVED_OUTPUT_TOKENS,
  resolvePenModelId,
  sendPenFeedback,
} from "./inference";

describe("isPenInferenceRequestTooLargeError", () => {
  it("matches Vercel's payload limit error as pi reports it", () => {
    expect(
      isPenInferenceRequestTooLargeError(
        "413 Request Entity Too Large\n\nFUNCTION_PAYLOAD_TOO_LARGE\n\nfra1::xxdr7-1793870817754-2d877d430633\n",
      ),
    ).toBe(true);
  });

  it("matches the proxy's own 413", () => {
    expect(
      isPenInferenceRequestTooLargeError(
        '413 {"error":{"message":"Request body is too large.","type":"pen_inference_error","code":"invalid_request"}}',
      ),
    ).toBe(true);
  });

  it("ignores other errors", () => {
    expect(isPenInferenceRequestTooLargeError(undefined)).toBe(false);
    expect(isPenInferenceRequestTooLargeError("429 Too Many Requests")).toBe(
      false,
    );
    expect(
      isPenInferenceRequestTooLargeError("Context window has 413 tokens left"),
    ).toBe(false);
  });
});

describe("resolvePenModelId", () => {
  it("resolves ids released clients bundled to catalog ids", () => {
    expect(
      resolvePenModelId("accounts/fireworks/models/deepseek-v4p1-flash"),
    ).toBe("deepseek-v4.1-flash");
    expect(resolvePenModelId("accounts/fireworks/models/qwen3p8-max")).toBe(
      "deepseek-v4.1-flash",
    );
    expect(
      resolvePenModelId("accounts/fireworks/models/minimax-m3p1-flash"),
    ).toBe("minimax-m3.1-flash");
    expect(resolvePenModelId("minimax-m3.1-flash")).toBe("minimax-m3.1-flash");
    expect(resolvePenModelId("glm-5.3-flash")).toBe("deepseek-v4.1-flash");
  });
});

describe("computeInferenceCostMicroUsd", () => {
  const pricing = { input: 0.3, output: 1.2, cacheRead: 0.059 };

  it("prices tokens per million as micro-dollars", () => {
    expect(
      computeInferenceCostMicroUsd(pricing, {
        promptTokens: 1_000_000,
        completionTokens: 0,
        cachedTokens: 0,
      }),
    ).toBe(300_000);
    expect(
      computeInferenceCostMicroUsd(pricing, {
        promptTokens: 0,
        completionTokens: 10_000,
        cachedTokens: 0,
      }),
    ).toBe(12_000);
  });

  it("charges cached prompt tokens at the cache rate", () => {
    const cost = computeInferenceCostMicroUsd(pricing, {
      promptTokens: 1_000,
      completionTokens: 0,
      cachedTokens: 400,
    });
    expect(cost).toBe(Math.round(600 * 0.3 + 400 * 0.059));
  });

  it("never lets cached tokens exceed prompt tokens", () => {
    const cost = computeInferenceCostMicroUsd(pricing, {
      promptTokens: 100,
      completionTokens: 0,
      cachedTokens: 500,
    });
    expect(cost).toBe(Math.round(100 * 0.059));
  });
});

describe("estimateReservationMicroUsd", () => {
  const pricing = { input: 1, output: 2, cacheRead: 0.5 };

  it("reserves the prompt plus the default output allowance", () => {
    expect(estimateReservationMicroUsd(pricing, 1000)).toBe(
      1000 * 1 + RESERVED_OUTPUT_TOKENS * 2,
    );
  });

  it("reserves less output when the request caps it lower", () => {
    expect(estimateReservationMicroUsd(pricing, 0, 500)).toBe(500 * 2);
    expect(
      estimateReservationMicroUsd(pricing, 0, 10 * RESERVED_OUTPUT_TOKENS),
    ).toBe(RESERVED_OUTPUT_TOKENS * 2);
  });
});

describe("parseCompletionUsage", () => {
  it("reads OpenAI-style usage with cached token details", () => {
    expect(
      parseCompletionUsage({
        prompt_tokens: 120,
        completion_tokens: 30,
        total_tokens: 150,
        prompt_tokens_details: { cached_tokens: 100 },
      }),
    ).toEqual({ promptTokens: 120, completionTokens: 30, cachedTokens: 100 });
  });

  it("ignores missing or malformed usage", () => {
    expect(parseCompletionUsage(undefined)).toBeUndefined();
    expect(parseCompletionUsage(null)).toBeUndefined();
    expect(parseCompletionUsage({ total_tokens: 5 })).toBeUndefined();
    expect(parseCompletionUsage({ prompt_tokens: "12" })).toBeUndefined();
  });
});

describe("estimatePromptTokens", () => {
  it("counts text and charges images as a fixed block", () => {
    const tokens = estimatePromptTokens([
      { role: "system", content: "x".repeat(300) },
      {
        role: "user",
        content: [
          { type: "text", text: "y".repeat(30) },
          {
            type: "image_url",
            image_url: { url: `data:image/png;base64,${"A".repeat(50_000)}` },
          },
        ],
      },
      {
        role: "assistant",
        tool_calls: [{ function: { name: "f", arguments: "z".repeat(60) } }],
      },
    ]);
    expect(tokens).toBe(130 + ESTIMATED_TOKENS_PER_IMAGE);
  });

  it("returns zero for a non-array", () => {
    expect(estimatePromptTokens(undefined)).toBe(0);
  });
});

describe("CompletionStreamScanner", () => {
  const chunk = (payload: unknown) => `data: ${JSON.stringify(payload)}\n\n`;

  it("counts reasoning streamed as delta.reasoning", () => {
    const scanner = new CompletionStreamScanner();
    scanner.feed(chunk({ choices: [{ delta: { reasoning: "think" } }] }));
    expect(scanner.outputChars).toBe(5);
  });

  it("captures the final usage chunk and counts streamed output", () => {
    const scanner = new CompletionStreamScanner();
    scanner.feed(
      chunk({ choices: [{ delta: { reasoning_content: "think" } }] }),
    );
    scanner.feed(chunk({ choices: [{ delta: { content: "Hello" } }] }));
    scanner.feed(
      chunk({
        choices: [
          { delta: { tool_calls: [{ function: { arguments: '{"a":1}' } }] } },
        ],
      }),
    );
    scanner.feed(
      chunk({
        choices: [],
        usage: { prompt_tokens: 40, completion_tokens: 7 },
      }),
    );
    scanner.feed("data: [DONE]\n\n");
    scanner.end();

    expect(scanner.usage).toEqual({
      promptTokens: 40,
      completionTokens: 7,
      cachedTokens: 0,
    });
    expect(scanner.outputChars).toBe("think".length + "Hello".length + 7);
  });

  it("handles SSE lines split across chunks", () => {
    const scanner = new CompletionStreamScanner();
    const line = chunk({
      choices: [{ delta: { content: "split" } }],
      usage: { prompt_tokens: 1, completion_tokens: 2 },
    });
    scanner.feed(line.slice(0, 20));
    scanner.feed(line.slice(20));

    expect(scanner.usage).toEqual({
      promptTokens: 1,
      completionTokens: 2,
      cachedTokens: 0,
    });
    expect(scanner.outputChars).toBe("split".length);
  });

  it("skips comments and malformed data lines", () => {
    const scanner = new CompletionStreamScanner();
    scanner.feed(": keep-alive\n\n");
    scanner.feed("data: not json\n");
    scanner.feed("event: ping\n\n");
    scanner.end();

    expect(scanner.usage).toBeUndefined();
    expect(scanner.outputChars).toBe(0);
  });
});

describe("sendPenFeedback", () => {
  afterEach(() => {
    vi.unstubAllGlobals();
  });

  const request = {
    conversationId: "chatcmpl-1",
    turnIndexes: [0, 1],
    rating: PenFeedbackRating.Good,
  };

  it("keeps the annotations a failed request left behind", async () => {
    vi.stubGlobal(
      "fetch",
      vi.fn(async () =>
        Response.json(
          { error: { message: "failed", annotationIds: ["a1", 2] } },
          { status: 502 },
        ),
      ),
    );
    const error = await sendPenFeedback("http://x", "t", request).catch(
      (e: unknown) => e,
    );
    expect(error).toBeInstanceOf(PenFeedbackError);
    expect((error as PenFeedbackError).annotationIds).toEqual(["a1"]);
  });

  it("fails without annotations when the body isn't JSON", async () => {
    vi.stubGlobal(
      "fetch",
      vi.fn(async () => new Response("bad gateway", { status: 502 })),
    );
    await expect(
      sendPenFeedback("http://x", "t", request),
    ).rejects.toMatchObject({ status: 502, annotationIds: [] });
  });
});
