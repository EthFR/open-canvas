export enum SpacingLabelKind {
  Padding = 0,
  Margin = 1,
  Gap = 2,
}

export interface SpacingLabel {
  x: number;
  y: number;
  value: number;
  kind: SpacingLabelKind;
}

export const SPACING_LABEL_ATTRIBUTE = "data-pencil-spacing-label";
export const MAX_SPACING_LABELS = 16;

export function spacingLabelBackground(kind: SpacingLabelKind): string {
  switch (kind) {
    case SpacingLabelKind.Padding:
      return "#45a327";
    case SpacingLabelKind.Margin:
      return "#e78918";
    case SpacingLabelKind.Gap:
      return "#b03ddb";
    default: {
      const missing: never = kind;
      throw new Error(`Unknown spacing label kind ${missing}`);
    }
  }
}
