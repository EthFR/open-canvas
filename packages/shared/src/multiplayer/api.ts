/**
 * Types derived from the HTTP API requests defined in apiMessages.ts.
 */

import type { ApiRequestDefinition } from "./apiMessages";

type ApiMethod =
  | "GET"
  | "HEAD"
  | "POST"
  | "PUT"
  | "PATCH"
  | "DELETE"
  | "OPTIONS";

type ApiPath = (
  | string
  | {
      [key: string]: string;
    }
)[];

type RequestNameApiMethodMap<U extends { name: string; method: ApiMethod }> = {
  [K in U as K["name"]]: K["method"];
};

type RequestNameApiPathMap<U extends { name: string; path: ApiPath }> = {
  [K in U as K["name"]]: K["path"];
};

type RequestNameDataMap<U extends { name: string }> = {
  [K in U as K["name"]]: K extends { data: infer D } ? D : undefined;
};

type RequestNameInternalDataMap<U extends { name: string }> = {
  [K in U as K["name"]]: K extends { internalData: infer D } ? D : undefined;
};

type RequestNameResponseDataMap<U extends { name: string }> = {
  [K in U as K["name"]]: K extends { responseData: infer R } ? R : undefined;
};

export type RequestName = ApiRequestDefinition["name"];

export type RequestNameForRoom = Extract<
  ApiRequestDefinition,
  { handler: "Room" }
>["name"];

export type RequestNameForClient = Extract<
  ApiRequestDefinition,
  { handler: "Client" }
>["name"];

export type RequestApiMethod<Name extends RequestName> =
  RequestNameApiMethodMap<ApiRequestDefinition>[Name];

export type RequestApiPath<Name extends RequestName> =
  RequestNameApiPathMap<ApiRequestDefinition>[Name];

export type RequestData<Name extends RequestName> =
  RequestNameDataMap<ApiRequestDefinition>[Name];

type RequestInternalData<Name extends RequestName> =
  RequestNameInternalDataMap<ApiRequestDefinition>[Name];

export type RequestResponseData<Name extends RequestName> =
  RequestNameResponseDataMap<ApiRequestDefinition>[Name];

/**
 * A request as given to processApiRequest() methods in the SFU. `data` and
 * `internalData` are mandatory or forbidden depending on whether the request
 * has them.
 */
export type ApiRequest<Name extends RequestName> = {
  name: Name;
  method: RequestApiMethod<Name>;
  path: RequestApiPath<Name>;
} & (RequestData<Name> extends undefined
  ? { data?: undefined }
  : { data: RequestData<Name> }) &
  (RequestInternalData<Name> extends undefined
    ? { internalData?: undefined }
    : { internalData: RequestInternalData<Name> });

export type TypedApiRequest<Name extends RequestName> = {
  [N in Name]: {
    name: N;
    method: RequestApiMethod<N>;
    path: RequestApiPath<N>;
    data: RequestData<N>;
    internalData: RequestInternalData<N>;
    // NOTE: Optional `responseData` (always undefined) when the request has no
    // response data, so the resolve function of a Promise can be given as
    // `accept`.
    accept: RequestResponseData<N> extends undefined
      ? (responseData?: undefined) => void
      : (responseData: RequestResponseData<N>) => void;
  };
}[Name];
