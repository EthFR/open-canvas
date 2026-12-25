export class URI {
  // https://datatracker.ietf.org/doc/html/rfc3986#appendix-B (slightly adjusted)
  private static uriRegex =
    /^([^:/?#]+:)?(\/\/[^/?#]*)?([^?#]*)(\?[^#]*)?(#.*)?$/;

  private constructor(
    readonly scheme: string | undefined,
    readonly authority: string | undefined,
    readonly path: string,
    readonly query: string | undefined,
    readonly fragment: string | undefined,
  ) {}

  static from(uri: string): URI | undefined {
    const matches = uri.match(URI.uriRegex);
    return matches
      ? new URI(matches[1], matches[2], matches[3], matches[4], matches[5])
      : undefined;
  }

  get isRelative(): boolean {
    return this.scheme === undefined;
  }

  get isAbsolute(): boolean {
    return !this.isRelative;
  }

  get decodedPath(): string {
    return decodeURIComponent(this.path);
  }

  // https://datatracker.ietf.org/doc/html/rfc3986#section-5.2.2
  withBase(base: URI): URI {
    if (base.isRelative) {
      throw new Error("Base URI must be absolute!");
    }

    let scheme: string | undefined;
    let authority: string | undefined;
    let path: string;
    let query: string | undefined;

    if (this.scheme !== undefined) {
      scheme = this.scheme;
      authority = this.authority;
      path = removeDotSegments(this.path);
      query = this.query;
    } else {
      if (this.authority !== undefined) {
        authority = this.authority;
        path = removeDotSegments(this.path);
        query = this.query;
      } else {
        if (this.path === "") {
          path = base.path;
          if (this.query !== undefined) {
            query = this.query;
          } else {
            query = base.query;
          }
        } else {
          if (this.path.startsWith("/")) {
            path = removeDotSegments(this.path);
          } else {
            path = mergePaths(this, base);
            path = removeDotSegments(path);
          }
          query = this.query;
        }
        authority = base.authority;
      }
      scheme = base.scheme;
    }

    return new URI(scheme, authority, path, query, this.fragment);
  }

  relativeTo(base: URI): URI {
    if (this.isRelative || base.isRelative) {
      throw new Error("Both URIs must be absolute!");
    }

    if (this.scheme !== base.scheme || this.authority !== base.authority) {
      return this;
    }

    if (this.path === base.path) {
      if (this.query === base.query) {
        return new URI(undefined, undefined, "", undefined, this.fragment);
      } else if (this.query === undefined) {
        if (this.path === "" || !canBeginRelativeURIWithPath(this.path)) {
          return new URI(
            undefined,
            this.authority,
            this.path,
            this.query,
            this.fragment,
          );
        } else {
          return new URI(
            undefined,
            undefined,
            this.path,
            this.query,
            this.fragment,
          );
        }
      } else {
        return new URI(undefined, undefined, "", this.query, this.fragment);
      }
    } else if (this.path === "") {
      return new URI(
        undefined,
        this.authority,
        this.path,
        this.query,
        this.fragment,
      );
    } else {
      const thisPathComponents = this.path.split("/");
      const basePathComponents = base.path.split("/");
      const relativePathComponents = [];
      let i = 0;
      while (
        i < thisPathComponents.length - 1 &&
        i < basePathComponents.length - 1 &&
        thisPathComponents[i] === basePathComponents[i]
      ) {
        i++;
      }
      for (let j = i; j < basePathComponents.length - 1; j++) {
        relativePathComponents.push("..");
      }
      while (i < thisPathComponents.length) {
        relativePathComponents.push(thisPathComponents[i]);
        i++;
      }

      let relativePath = relativePathComponents.join("/");
      if (relativePath === "" || !canBeginRelativeURIWithPath(relativePath)) {
        relativePath = `./${relativePath}`;
      }

      return new URI(
        undefined,
        undefined,
        relativePath,
        this.query,
        this.fragment,
      );
    }
  }

  toString(): string {
    return `${this.scheme ?? ""}${this.authority ?? ""}${this.path ?? ""}${this.query ?? ""}${this.fragment ?? ""}`;
  }
}

function canBeginRelativeURIWithPath(path: string): boolean {
  if (path.startsWith("//")) {
    return false;
  }
  const colon = path.indexOf(":");
  if (colon < 0) {
    return true;
  }
  const slash = path.indexOf("/");
  if (slash < 0) {
    return false;
  }
  return slash < colon;
}

// https://datatracker.ietf.org/doc/html/rfc3986#section-5.2.3
function mergePaths(uri: URI, base: URI): string {
  if (base.authority !== undefined && base.path === "") {
    return `/${uri.path}`;
  } else {
    const lastSlashIndex = base.path.lastIndexOf("/");
    return lastSlashIndex < 0
      ? uri.path
      : base.path.substring(0, lastSlashIndex + 1).concat(uri.path);
  }
}

// https://datatracker.ietf.org/doc/html/rfc3986#section-5.2.4
function removeDotSegments(path: string): string {
  let result = "";
  while (path.length !== 0) {
    if (path.startsWith("../")) {
      path = path.substring("../".length);
    } else if (path.startsWith("./")) {
      path = path.substring("./".length);
    } else if (path.startsWith("/./") || path === "/.") {
      path = path.substring("/.".length);
    } else if (path.startsWith("/../") || path === "/..") {
      path = path.substring("/..".length);
      const lastSlash = result.lastIndexOf("/");
      result = lastSlash < 0 ? "" : result.substring(0, lastSlash);
    } else if (path === "." || path === "..") {
      path = "";
    } else {
      const slash = path.indexOf("/", 1);
      if (slash === -1) {
        result += path;
        path = "";
      } else {
        result += path.substring(0, slash);
        path = path.substring(slash);
      }
    }
  }
  return result;
}

export function uriBasename(uri: URI): string {
  const pathComponents = uri.path.split("/");
  for (let i = pathComponents.length - 1; i >= 0; i--) {
    if (pathComponents[i] !== "") {
      return decodeURIComponent(pathComponents[i]);
    }
  }
  return "";
}

export function uriDisplayString(uri: URI, baseURI?: URI): string {
  if (uri.isAbsolute && baseURI?.isAbsolute) {
    uri = uri.relativeTo(baseURI);
  }
  return (uri.scheme ?? baseURI?.scheme) === "file:"
    ? uri.decodedPath
    : uri.toString();
}

export function uriStringDisplayString(
  uriString: string,
  baseURI?: URI,
): string {
  const uri = URI.from(uriString);
  if (!uri) {
    return uriString;
  }
  return uriDisplayString(uri, baseURI);
}

export function uriWithFilePath(path: string): URI {
  return URI.from(
    (path.startsWith("/") ? "file://" : "").concat(
      path.split("/").map(encodeURIComponent).join("/"),
    ),
  )!;
}
