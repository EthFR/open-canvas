export enum ReferenceKind {
  Chat,
  Document,
}

export type ReferenceRequest =
  | { kind: ReferenceKind.Chat; conversationId: string }
  | { kind: ReferenceKind.Document; uri: string };

export interface FileReference {
  path: string;
  label: string;
}

function escapeAttribute(text: string): string {
  return text.replace(/[&<>"\u0080-￿]/g, (char) => `&#${char.charCodeAt(0)};`);
}

export function fileReferenceClipboard(reference: FileReference): {
  text: string;
  html: string;
} {
  const chip = JSON.stringify({
    type: "file",
    path: reference.path,
    label: reference.label,
  });
  return {
    text: reference.path,
    html: `<span data-type="selectionChip" data-reference="${escapeAttribute(chip)}">${escapeAttribute(reference.label)}</span>`,
  };
}
