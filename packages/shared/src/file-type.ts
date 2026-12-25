export type FileType = {
  magic: Uint8Array;
  mask?: Uint8Array;
  mime: string;
  ext: string;
};

/**
 * ISO-BMFF signature: an `ftyp` box at offset 4 with the given brand at
 * offset 8. The first 4 bytes are the box size, masked out.
 */
function isoBmff(brand: string): Pick<FileType, "magic" | "mask"> {
  const text = `ftyp${brand}`;
  const magic = new Uint8Array(12);
  const mask = new Uint8Array(12);
  for (let i = 0; i < text.length; i++) {
    magic[i + 4] = text.charCodeAt(i);
    mask[i + 4] = 0xff;
  }
  return { magic, mask };
}

// https://en.wikipedia.org/wiki/List_of_file_signatures
const FILE_TYPES: FileType[] = [
  {
    magic: new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a]),
    mime: "image/png",
    ext: "png",
  },
  {
    magic: new Uint8Array([0x47, 0x49, 0x46, 0x38, 0x37, 0x61]),
    mime: "image/gif",
    ext: "gif",
  },
  {
    magic: new Uint8Array([0x47, 0x49, 0x46, 0x38, 0x39, 0x61]),
    mime: "image/gif",
    ext: "gif",
  },
  {
    magic: new Uint8Array([0xff, 0xd8, 0xff]),
    mime: "image/jpeg",
    ext: "jpg",
  },
  {
    magic: new Uint8Array([
      0x52, 0x49, 0x46, 0x46, 0x00, 0x00, 0x00, 0x00, 0x57, 0x45, 0x42, 0x50,
    ]),
    mask: new Uint8Array([
      0xff, 0xff, 0xff, 0xff, 0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xff,
    ]),
    mime: "image/webp",
    ext: "webp",
  },
  { ...isoBmff("avif"), mime: "image/avif", ext: "avif" },
  { ...isoBmff("avis"), mime: "image/avif", ext: "avif" },
  { ...isoBmff("heic"), mime: "image/heic", ext: "heic" },
  { ...isoBmff("heix"), mime: "image/heic", ext: "heic" },
  { ...isoBmff("hevc"), mime: "image/heic", ext: "heic" },
  { ...isoBmff("mif1"), mime: "image/heif", ext: "heif" },
  { ...isoBmff("msf1"), mime: "image/heif", ext: "heif" },
  {
    magic: new Uint8Array([0x00, 0x00, 0x01, 0x00]),
    mime: "image/x-icon",
    ext: "ico",
  },
  {
    magic: new Uint8Array([0x25, 0x50, 0x44, 0x46, 0x2d]),
    mime: "application/pdf",
    ext: "pdf",
  },
  // Weakest signature last: only two bytes.
  {
    magic: new Uint8Array([0x42, 0x4d]),
    mime: "image/bmp",
    ext: "bmp",
  },
];

function compareMagic(input: Uint8Array, magic: Uint8Array, mask?: Uint8Array) {
  if (input.length < magic.length) {
    return false;
  }

  for (let i = 0; i < magic.length; i++) {
    if (mask && mask[i] === 0) {
      continue;
    }

    if (magic[i] !== input[i]) {
      return false;
    }
  }
  return true;
}

export function detectFileType(input: Uint8Array): FileType | undefined {
  for (const item of FILE_TYPES) {
    if (compareMagic(input, item.magic, item.mask)) {
      return item;
    }
  }
}

export function fileTypeForMime(mime: string): FileType | undefined {
  const normalized = mime.trim().toLowerCase();

  for (const item of FILE_TYPES) {
    if (item.mime === normalized) {
      return item;
    }
  }
}

export function fileTypeForExtension(extension: string): FileType | undefined {
  let normalized = extension.trim().toLowerCase();
  if (normalized.startsWith(".")) {
    normalized = normalized.slice(1);
  }
  if (normalized === "jpeg") {
    normalized = "jpg";
  }

  for (const item of FILE_TYPES) {
    if (item.ext === normalized) {
      return item;
    }
  }
}
