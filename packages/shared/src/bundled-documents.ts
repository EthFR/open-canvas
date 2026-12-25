export const BUNDLED_URI_SCHEME = "pencil:";

export const NEW_DOCUMENT_FILE_NAME = "untitled.pen";

export enum BundledDocumentCategory {
  ComponentKit,
  DesignSystem,
}

export interface BundledDocument {
  fileName: string;
  title: string;
  category: BundledDocumentCategory;
  thumbnail: string;
}

export const BUNDLED_DOCUMENTS: BundledDocument[] = [
  {
    fileName: "pencil-shadcn.pen",
    title: "shadcn/ui",
    category: BundledDocumentCategory.ComponentKit,
    thumbnail: "design-kit-shadcn",
  },
  {
    fileName: "pencil-heroui.pen",
    title: "HeroUI",
    category: BundledDocumentCategory.ComponentKit,
    thumbnail: "design-kit-heroui",
  },
  {
    fileName: "pencil-halo.pen",
    title: "Halo",
    category: BundledDocumentCategory.DesignSystem,
    thumbnail: "design-kit-halo",
  },
  {
    fileName: "pencil-lunaris.pen",
    title: "Lunaris",
    category: BundledDocumentCategory.DesignSystem,
    thumbnail: "design-kit-lunaris",
  },
  {
    fileName: "pencil-nitro.pen",
    title: "Nitro",
    category: BundledDocumentCategory.DesignSystem,
    thumbnail: "design-kit-nitro",
  },
];

export function isBundledDocumentURI(uri: string): boolean {
  return uri.startsWith(BUNDLED_URI_SCHEME);
}

export function bundledDocumentFileName(uri: string): string | undefined {
  if (isBundledDocumentURI(uri)) {
    return uri.substring(BUNDLED_URI_SCHEME.length);
  }

  return;
}

const BUNDLED_LIBRARY_PATTERN = /^[a-z0-9_-]+\.lib\.pen$/i;

/**
 * The file name of a library that ships with pen.dev, like `lunaris.lib.pen`
 * for `pencil:lunaris.lib.pen`. A document links to it instead of holding a
 * copy, and a host's `read-file` reads it from the libraries it ships
 * (`lib/pencil-editor/data`).
 */
export function bundledLibraryFileName(uri: string): string | undefined {
  const name = bundledDocumentFileName(uri);

  return name !== undefined && BUNDLED_LIBRARY_PATTERN.test(name)
    ? name
    : undefined;
}

export function findBundledDocument(
  fileName: string,
): BundledDocument | undefined {
  for (const bundled of BUNDLED_DOCUMENTS) {
    if (bundled.fileName === fileName) {
      return bundled;
    }
  }

  return;
}

export function templateFileName(templateName: string): string | undefined {
  if (templateName === "new") {
    return;
  }

  if (templateName.endsWith(".pen")) {
    return templateName;
  }

  return `pencil-${templateName}.pen`;
}
