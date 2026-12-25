import { z } from "zod";

// A short-lived, single-use token an editor sends in its first socket message
// to mcp-http. Accepts a web session or device credentials.
export const mcpConnectTokenApi = {
  method: "POST" as const,
  path: "/api/mcp/connect-token",
  bodySchema: z.undefined().optional(),
  responseSchema: z.object({
    token: z.string().min(1),
    expiresAt: z.string(),
  }),
} as const;

export type McpConnectTokenResponse = z.infer<
  typeof mcpConnectTokenApi.responseSchema
>;
