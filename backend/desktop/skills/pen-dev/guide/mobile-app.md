# Mobile app screens

Mobile screens should feel like one product with a point of view, and be easy to scan and to use with a thumb.

## The flow

- A mobile brief is a journey. Unless the request is for one screen, show its moments as four to six screens: where the user lands, the core action, the result, and the states the brief implies (a wrong answer, a locked item, an empty start, a change of level).
- Give the screens different skeletons. One immersive screen with a single dominant element does more than another stack of cards.
- Each screen has one focal object in its upper half (a person, the subject, a large figure, an illustration, a live control) and its actions within thumb reach. In a social or consumer app the people are photographs, not initials. Illustrations, characters and objects are generated as SVG drawings or images (see [generate.md](../generate.md)), not assembled from shapes.
- Give the current question a clear answer. A tuning screen can put the frequency above a ruled dial and update both together. A booking can read as a sentence with a tappable date and time. Make editable words visibly actionable, keep units legible and give fine controls a comfortable touch area.
- Carry the selected item through the flow. A bird can move from a field photo to an identification drawing to a saved observation, recognisably the same bird.
- Show feedback where the action happened. A saved preference can remain visibly selected. A failed payment needs a reason and a way to retry. Use a full-screen change when the whole task changes.
- Present the set as one device: screens side by side at the same size, in the order of the journey.
- The set is one design. Decide what every screen shares first (type, colour roles, the motif, the surface) and build them as components, so the fifth screen is as much this product as the first.
- On a small screen, let scale or material make the main interaction inviting. A drawing can become the control itself, changing as the user makes a choice. Keep its label legible and the action within reach.

## Layout structure

Start each screen with the status bar and the tab bar, then fill in the content.

1. **Status bar**: OS chrome (time, signal, battery). Height 62 px, content vertically centered, "Inter" font. Never place app UI behind it.
2. **Content wrapper**: all app content lives in one wrapper with consistent left/right padding (16–20 px) applied once. Use gaps to group related items (12–16 px) and separate sections (24–32 px).
3. **Tab bar** (optional): the last item in the screen's vertical stack, for 3–5 top-level destinations. Never absolutely positioned, unless the user asks for it to float over the content.

Build the status bar and the tab bar once as components.

Height:
- Compose every screen of a flow for the same fixed height (`height: 844`), with the content wrapper at `height: "fill_container"`. Give the available height above a pinned action to the part people use, such as the map, photo, chart or conversation. In a quiet confirmation state, use the open space to frame the result. Cut rows before shrinking type.
- A screen that really is a long list or feed uses `fit_content(844)` instead and grows with its content. Don't give its content wrapper `height: "fill_container"`, because a `fit_content` screen leaves it no space.

## Tab bar

Its look follows the design's direction. Without a reason to do otherwise, use a floating capsule:

- **Bar**: about 56 px tall, corner radius half the height, about 6 px inner padding, a soft shadow. Inset it from the screen edges with a full-width wrapper frame with `padding: [0, 16, 12, 16]`.
- **Items**: icon (about 22 px) above a label (10 px, sentence case), centered.
- **Selected**: accent-tinted icon and label on a soft capsule highlight. Inactive: muted neutral. Only `phosphor` has filled icons (`house` and `house-fill`), so use it when the selected item should switch to a filled icon.

## Rules

- One primary intent per screen. Everything else is subordinate.
- The first one or two elements answer "where am I" and "what can I do here".
- Keep recurring titles, labels and navigation at stable sizes and positions. Display type can change scale when the main task shifts, such as from browsing to reading a measurement.
- Keep key actions in the lower half for one-handed use, with comfortable touch targets.
- Let the wrapper handle horizontal padding; don't add per-section padding.
