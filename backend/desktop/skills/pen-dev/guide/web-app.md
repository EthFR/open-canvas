# Web and desktop app screens

For functional product UI of any kind: an editor, a dashboard, a marketplace, an admin panel, an AI tool. Not for marketing pages.

The look (direction, type, colour, material) follows the Style section of SKILL.md and the style loaded with `get_style`. This guide covers what makes a screen work as a product. Usable does not mean plain or generic.

## The domain's own object

Choose the thing the person came to inspect or change. Give it the dominant region and show it as they would recognise it. In a textile catalogue a large swatch lets a buyer judge the weave. In a sound editor a waveform lets a producer locate a transient. The useful representation depends on the decision. A photograph, a computed drawing, or a measured overlay on an image can each be a working surface.

- Show a quantity in the form that makes it useful. A distribution inside a filter shows where values cluster. Compute geometry from the data with paths or a `script` node (see [charts.md](./charts.md)). Label measurements at the scale of the feature they describe.
- Show the screen in use, with a selection made, an inspector open or a decision pending. Mark changes on the objects themselves. Keep supporting regions quiet enough to read the working surface first.
- Use a tick ruler when a person reads an interval or sets a position. Derive the spacing from the range, label the unit and mark the selected tick by shape as well as colour. For a queue, a sentence such as “Two proofs need approval by Friday” can carry more than a chart. Derive it from the visible records and put the relevant action beside them.
- Put controls where their effect can be seen. For example, the ends of a selected audio range can serve as its trim handles.
- When the brief asks for a new interaction, show which part of the work it makes easier. Keep familiar actions where people expect them.

## One product, with a surface

- Decide what every screen shares before building the first: the shell, the type scale, the colour roles, the one motif data is drawn in, and the surface. Then every screen and state is built from it, and the last screen is as considered as the first.
- Give the object people are working on the space and detail it needs. Keep supporting tools within reach.
- Name controls for what the person will do, such as “Send invoice”. Put a missing prerequisite beside the relevant field when it would be unclear. A hint earns its place by telling the person something the control itself cannot.

## Structure

- One screen answers one dominant question and supports one primary action. Goals that compete get separate surfaces.
- One region dominates, and visual weight follows importance. Avoid equal-weight layouts and competing focal points, unless the task is comparing two alternatives side by side. Prefer two structural zones before three.
- Don't assume a sidebar, a table, a dashboard or a canvas. The structure comes from what the user does here.
- Reveal complexity gradually: the essentials first, advanced controls in context, detail on demand.
- One primary action per screen or section. Secondary actions are quieter, destructive ones distinct, rare ones in overflow.
- Similar problems get similar solutions: stable navigation, consistent control placement, one spacing scale, one density (compact for data-heavy work, airy for simple flows).
- Show status where it changes a decision. “Draft” matters on an invoice about to be sent. A connection indicator matters in a monitoring console. Omit perpetual “Ready” badges on ordinary screens. Reserve animated indicators for activity actually in progress.
- In a flow, show the relevant loading, empty, error or locked state where the person encounters it. Make the outcome or recovery action clear.
- Use a consistent icon family for recognisable actions and navigation. Keep a text label when the symbol alone is ambiguous. Leave decorative emoji off routine controls unless they belong to the content or the brief.

## Finish

- Check that the selected object, editable controls and reading order are easy to distinguish at the screen's intended size.
- Inspect the space between the work and its controls. If a pinned control floats far from the content it acts on, bring them together or resize the panel. Preserve breathing room around the primary task.
- Fill it with enough real, specific content to be believed: real names, plausible numbers that add up, a history, more than three rows.
- When the request names a platform (a Mac app, a Windows app), draw its shell: the window, its controls, a native sidebar or toolbar, on a desktop ground, whatever the canvas width.
- Match the register to the user. "Consumer" asks for plain words, larger type and a calmer surface; a dense dark terminal is for people who ask for one.
- Mono type is for code, paths and numbers. Labels and metadata use the interface face, at sizes and contrast that stay readable.
- Hierarchy survives every size. On mobile, one dominant column, with secondary panels as sheets or stacked sections.
