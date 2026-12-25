import type { ZodError, z } from "zod";
/**
 * Type helper to extract the request body type from an API definition
 */
export type ApiRequestBody<T extends { bodySchema: z.ZodTypeAny }> = z.infer<
  T["bodySchema"]
>;

/**
 * Type helper to extract the HTTP method from an API definition
 */
export type ApiMethod<T extends { method: string }> = T["method"];

/**
 * Type helper to extract the path from an API definition
 */
export type ApiPath<T extends { path: string }> = T["path"];

/**
 * Type helper to extract path parameters type from an API definition
 */
export type ApiPathParams<T> = T extends { pathParams: z.ZodTypeAny }
  ? z.infer<T["pathParams"]>
  : never;

/**
 * Type helper to extract headers type from an API definition
 */
export type ApiHeaders<T> = T extends { headers: Record<string, string> }
  ? T["headers"]
  : never;

/**
 * Type helper to extract query parameters type from an API definition
 */
export type ApiQueryParams<T> = T extends { queryParams: z.ZodTypeAny }
  ? z.infer<T["queryParams"]>
  : never;

/**
 * Configuration for making API requests
 */
export interface ApiRequestConfig {
  baseUrl?: string;
  authToken?: string;
  /** Set to 'manual' to receive redirect responses (e.g. 302) instead of following them */
  redirect?: RequestRedirect;
  signal?: AbortSignal;
  credentials?: RequestCredentials;
  extraHeaders?: Record<string, string>;
}

/**
 * Options for the apiRequest function
 */
export type ApiRequestOptions<
  T extends { method: string; path: string; bodySchema: z.ZodTypeAny },
> = {
  api: T;
  body: ApiRequestBody<T>;
  config?: ApiRequestConfig;
} & (T extends { pathParams: z.ZodTypeAny }
  ? { pathParams: ApiPathParams<T> }
  : { pathParams?: never }) &
  (T extends { queryParams: z.ZodTypeAny }
    ? { queryParams: ApiQueryParams<T> }
    : { queryParams?: never }) &
  (T extends { headers: Record<string, string> }
    ? { headers: ApiHeaders<T> }
    : { headers?: never });

/**
 * Type-safe API request function that validates request body against the schema
 * and ensures all required parameters are provided based on the API definition.
 *
 * @example
 * ```typescript
 * // API without path parameters (with config)
 * const response = await apiRequest({
 *   api: downloadSignerApi,
 *   body: {
 *     bucket: "pencil-desktop-releases",
 *     file: "file.zip",
 *     signedUrlTtl: 60000
 *   },
 *   config: {
 *     baseUrl: "https://api.example.com",
 *     authToken: "token123"
 *   }
 * });
 *
 * // API with path parameters (config is optional)
 * const response = await apiRequest({
 *   api: createDirectoryApi,
 *   pathParams: {
 *     workspaceId: "workspace-123"
 *   },
 *   body: {
 *     type: "directory",
 *     name: "New Folder",
 *     parentId: null
 *   },
 *   // config is optional - defaults to empty baseUrl and authToken
 * });
 *
 * // JSON body request (e.g. signed upload)
 * const response = await apiRequest({
 *   api: uploadFileBySignedUrlApi,
 *   pathParams: {
 *     workspaceId: "workspace-123"
 *   },
 *   body: {
 *     fileName: "design.pen",
 *     fileSize: 1024,
 *     fileType: "application/octet-stream",
 *     parentId: null,
 *   },
 * });
 * ```
 */
export async function apiRequest<
  T extends { method: string; path: string; bodySchema: z.ZodTypeAny },
>(options: ApiRequestOptions<T>): Promise<Response> {
  const { api, body, config } = options;
  const credentials = config?.credentials;
  const pathParams = "pathParams" in options ? options.pathParams : undefined;
  const queryParams =
    "queryParams" in options ? options.queryParams : undefined;
  const apiHeaders = "headers" in options ? options.headers : undefined;

  // Validate request body against schema
  const validationResult = api.bodySchema.safeParse(body);

  if (!validationResult.success) {
    throw new Error(
      `Invalid request body: ${validationResult.error.issues
        .map((err) => `${err.path.join(".")}: ${err.message}`)
        .join(", ")}`,
    );
  }

  // Handle path parameters if schema is provided
  let resolvedPath = api.path;
  if ("pathParams" in api && api.pathParams) {
    const pathParamsSchema = api.pathParams as z.ZodTypeAny;
    if (!pathParams) {
      throw new Error("Path parameters are required but not provided");
    }

    const pathParamsValidation = pathParamsSchema.safeParse(pathParams);
    if (!pathParamsValidation.success) {
      throw new Error(
        `Invalid path parameters: ${pathParamsValidation.error.issues
          .map((err) => `${err.path.map(String).join(".")}: ${err.message}`)
          .join(", ")}`,
      );
    }

    // Substitute path parameters into the path
    const validatedParams = pathParamsValidation.data as Record<
      string,
      string | number | boolean
    >;
    for (const [key, value] of Object.entries(validatedParams)) {
      resolvedPath = resolvedPath.replace(`:${key}`, String(value));
    }

    // Check if all path parameters were substituted
    const remainingParams = resolvedPath.match(/:[a-zA-Z0-9_]+/g);
    if (remainingParams && remainingParams.length > 0) {
      throw new Error(`Missing path parameters: ${remainingParams.join(", ")}`);
    }
  }

  // Use default config values if not provided
  const baseUrl = config?.baseUrl ?? "";
  const authToken = config?.authToken ?? "";
  const redirect = config?.redirect;
  const signal = config?.signal;
  const extraHeaders = config?.extraHeaders;

  const isApiBaseUrl = (() => {
    if (!baseUrl.startsWith("http://") && !baseUrl.startsWith("https://")) {
      return false;
    }
    try {
      const url = new URL(baseUrl);
      return url.hostname.startsWith("api.") || url.pathname.endsWith("/api");
    } catch {
      return false;
    }
  })();

  // If caller targets an API subdomain, that server typically serves routes without the `/api` prefix.
  // This lets us standardize schemas as `/api/...` while still supporting `https://api.*` baseUrls.
  // A baseUrl ending in `/api` (e.g. a Vercel preview without an api subdomain) already has the prefix.
  const resolvedPathForHost =
    isApiBaseUrl && resolvedPath.startsWith("/api")
      ? resolvedPath === "/api"
        ? "/"
        : resolvedPath.replace(/^\/api(\/|$)/, "/")
      : resolvedPath;

  // Handle query parameters if schema is provided
  let queryString = "";
  if ("queryParams" in api && api.queryParams) {
    const queryParamsSchema = api.queryParams as z.ZodTypeAny;
    if (!queryParams) {
      throw new Error("Query parameters are required but not provided");
    }
    const queryParamsValidation = queryParamsSchema.safeParse(queryParams);
    if (!queryParamsValidation.success) {
      throw new Error(
        `Invalid query parameters: ${queryParamsValidation.error.issues
          .map((err) => `${err.path.map(String).join(".")}: ${err.message}`)
          .join(", ")}`,
      );
    }

    const validatedQuery = queryParamsValidation.data as Record<
      string,
      string | number | boolean | undefined
    >;
    const searchParams = new URLSearchParams();
    for (const [key, value] of Object.entries(validatedQuery)) {
      if (value === undefined) {
        continue;
      }
      searchParams.set(key, String(value));
    }
    const query = searchParams.toString();
    queryString = query.length > 0 ? `?${query}` : "";
  }

  // Build URL using the resolved path
  const url = `${baseUrl}${resolvedPathForHost}${queryString}`;

  const apiDefinedHeaders =
    "headers" in api && apiHeaders
      ? (apiHeaders as Record<string, string>)
      : {};

  const headers: Record<string, string> = {
    Accept: "application/json",
    ...(!("headers" in api) && { "Content-Type": "application/json" }),
    ...apiDefinedHeaders,
    ...(extraHeaders ?? {}),
    ...(authToken && { Authorization: `Bearer ${authToken}` }),
  };

  const response = await fetch(url, {
    method: api.method,
    headers,
    body: JSON.stringify(validationResult.data),
    ...(redirect !== undefined && { redirect }),
    ...(signal !== undefined && { signal }),
    ...(credentials !== undefined && { credentials }),
  });

  return response;
}

export type ApiStreamRequestOptions<
  T extends { method: string; path: string; bodySchema: z.ZodTypeAny },
> = {
  api: T;
  body: ApiRequestBody<T>;
  config?: ApiRequestConfig;
};

/**
 * Type-safe streaming API request. Returns the raw Response so callers can
 * passthrough SSE bodies without parsing.
 */
export async function apiStreamRequest<
  T extends { method: string; path: string; bodySchema: z.ZodTypeAny },
>(options: ApiStreamRequestOptions<T>): Promise<Response> {
  const { api, body, config } = options;

  const validationResult = api.bodySchema.safeParse(body);
  if (!validationResult.success) {
    throw new Error(
      `Invalid request body: ${validationResult.error.issues
        .map((err) => `${err.path.join(".")}: ${err.message}`)
        .join(", ")}`,
    );
  }

  const baseUrl = config?.baseUrl ?? "";
  const authToken = config?.authToken ?? "";
  const signal = config?.signal;
  const extraHeaders = config?.extraHeaders;

  const apiDefinedHeaders =
    "headers" in api
      ? ((api.headers as Record<string, string> | undefined) ?? {})
      : {};

  const headers: Record<string, string> = {
    "Content-Type": "application/json",
    ...apiDefinedHeaders,
    ...(extraHeaders ?? {}),
    ...(authToken && { Authorization: `Bearer ${authToken}` }),
  };

  const url = `${baseUrl}${api.path}`;

  return fetch(url, {
    method: api.method,
    headers,
    body: JSON.stringify(validationResult.data),
    ...(signal !== undefined && { signal }),
  });
}

export function getValidationErrors(validationResult: {
  success: false;
  error: ZodError;
}): string {
  const { issues } = validationResult.error;

  // Single-issue responses are often shown directly to users (toasts, etc.).
  if (issues.length === 1) {
    return issues[0].message;
  }

  return issues
    .map((issue) => {
      const path = issue.path.join(".");
      return path.length > 0 ? `[${path}]: ${issue.message}` : issue.message;
    })
    .join("\n");
}

/** A non-2xx response, with the server's message when it sent one. */
export class ApiResponseError extends Error {
  constructor(
    message: string,
    readonly status: number,
  ) {
    super(message);
  }
}

type ResponseSchema<T> = {
  safeParse: (
    data: unknown,
  ) =>
    | { success: true; data: T }
    | { success: false; error: { issues: { message: string }[] } };
};

/**
 * Parses a response from `apiRequest`, which doesn't throw on an error
 * status: throws ApiResponseError with the server's message instead.
 */
export async function readJson<T>(
  response: Response,
  schema: ResponseSchema<T>,
): Promise<T> {
  const json: unknown = await response.json().catch(() => undefined);

  if (!response.ok) {
    const message =
      json && typeof json === "object" && "message" in json
        ? String(json.message)
        : `Request failed (${response.status})`;
    throw new ApiResponseError(message, response.status);
  }

  const parsed = schema.safeParse(json);
  if (!parsed.success) {
    const issues = parsed.error.issues.map((issue) => issue.message).join(", ");
    throw new Error(`Invalid response: ${issues}`);
  }

  return parsed.data;
}
