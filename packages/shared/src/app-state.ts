// The get_app_state tool's text. Every host that answers the tool formats it
// here, so the answers read the same whichever host gives them.

export interface AppStateDocument {
  uri: string;
  name: string;
  // Epoch milliseconds of the user's last focus, when the host knows it.
  focusedAt?: number;
}

export interface AppState {
  documents: readonly AppStateDocument[];
  isSignedIn: boolean;
  shouldAgentMakeImages: boolean;
}

// A `##` section of the app state, one Markdown line per entry. Sections
// without lines are left out.
interface Section {
  title: string;
  lines: string[];
}

export function formatAppState(state: AppState): string {
  const headline = "# Current App State";

  const sections: Section[] = [
    { title: "Open Documents", lines: documentLines(state) },
    { title: "Capabilities", lines: capabilityLines(state) },
  ];

  return [
    headline,
    ...sections
      .filter((section) => section.lines.length > 0)
      .map((section) => [`## ${section.title}`, ...section.lines].join("\n")),
  ].join("\n\n");
}

function documentLines({ documents }: AppState): string[] {
  if (documents.length === 0) {
    return ["- No document is open."];
  }

  // Most recently focused first; documents never focused go last.
  const documentsByFocus = [...documents].sort(
    (a, b) => (b.focusedAt ?? 0) - (a.focusedAt ?? 0),
  );
  const [first] = documentsByFocus;
  const mostRecentlyFocused = first.focusedAt != null ? first : undefined;

  return documentsByFocus.map((document) => {
    const focus =
      document === mostRecentlyFocused ? " (most recently focused)" : "";
    return `- \`${document.uri}\`: ${document.name}${focus}`;
  });
}

function capabilityLines({
  isSignedIn,
  shouldAgentMakeImages,
}: AppState): string[] {
  if (shouldAgentMakeImages) {
    return [
      "- Generate: unavailable. Create images with your own tools instead.",
    ];
  }

  if (!isSignedIn) {
    return [
      "- Generate: unavailable until the user signs in to pen.dev. Create images with your own tools instead.",
    ];
  }

  return [];
}
