# Research and planning on the canvas

Use a whiteboard when the user wants information they can explore. The result is the answer to their request, designed across the canvas around the live pages that prove it. It should look made for this prompt and no other, and be short enough to take in at once.

Inspect the selection and existing content with `Selection()` and `Get` in `execute`. Start from what the user selected. Open another source only for a gap that matters to the question.

## Answer the request, then stop

- The work is as big as the question. A yes/no question gets a verdict, the two or three facts that carry it, and the pages that prove them.
- Lead with the findings that could change what the reader does, each a one-sentence conclusion, such as “The last train leaves ten minutes before you can reach it.”
- Add a source, section, or image only if the reader would miss it. Say each thing once.

## Look it up before you write it down

Every concrete detail the user would act on comes from a source you opened in this session: a browser node, a web search or fetch, or an API. That covers prices, dates, departure and opening times, durations, availability, addresses, ratings, counts, and the names of specific flights, hotels, plans, or products.

- Research first, then design from what you found. Look up the flight, then build its card from the page. Never lay out a schedule or price list and fill it with plausible values.
- Put the source and the date observed next to each such value, and keep its page open in a browser.
- If you can't verify something, show it as unknown, or as an estimate with its basis. Leave a gap rather than a guess, and let the layout shrink to the data you have.
- Stable general knowledge you are sure of needs no source, such as “Alfama is Lisbon's oldest quarter.” Anything that changes over time or differs by provider does.

## Be playful

You have a canvas and the freedom to draw on it, so immerse the user in the topic they care about. Don't reach for the dashboard, the card grid, or the table first. Ask what this subject looks like in the real world and build the answer out of that.

- Borrow the subject's own objects. Flights become boarding passes, stops become postcards, a budget becomes a receipt, a site becomes a transit map, a product face-off becomes a fight card, a schedule becomes a festival lineup.
- Invent the interface. Think of an out-of-the-box way to show this particular answer that the user hasn't seen before, and commit to it across the whole composition.
- Add small moments of delight to find when zooming in: a stamp, a handwritten-style margin note, a detail in an image.
- Play with the form, never with the facts. Real data stays exact and sourced, and the answer stays quick to find. Match the tone to the subject: a honeymoon can be exuberant, a hiring or medical question gets wit in its form and care in its content.

## Use the whole canvas

The canvas is infinite and the user moves through it by panning and zooming, so design a place to explore, not a page. Don't put everything in one frame.

- Spread the work over several top-level frames of different sizes and shapes, with `browser` nodes standing free among them. Give frames their own grounds, shapes, and image fills. The canvas color isn't yours to choose, so text needs a ground from your palette behind it.
- Let position carry meaning. A trip runs along its route. A comparison circles the verdict. A site grows outward from its homepage. A timeline travels left to right for as far as it needs.
- Vary scale. One huge answer, mid-sized clusters, and small evidence beside each browser reward zooming in.
- Keep it one composition: a shared palette, a clear starting point at the top left, and alignment, color, or a connector in the gap leading from each piece to the next.

Text, shapes, and images always live inside a frame. Top-level nodes never overlap.

`screenshot-to-canvas` can't add its image to a frame. It lands at the page root at the captured size, named after the web page's title, and the reply has no id. Capture one element with `target: "query"`, find the image with `Get`, then move it into its frame and scale it.

## Tailor the look to the prompt

Decide the direction before the first node, from the subject. A week in Lisbon, a vendor shortlist for a finance team, and a sitemap of a skate brand should share nothing.

- **Color:** a ground, an ink, and one accent drawn from the subject: a place's light and materials, a product's brand, the mood of the question. Give each source its own tint and use it wherever that source appears.
- **Type:** a display face with character for headlines and numbers, a quiet face for reading. All Google fonts are available.
- **Images:** use them generously; they do the most to make the work feel like its subject. Open with a hero image and give each option, place, or section its own. Use `Generate` with `"stock"` for real places and things and `"ai"` for a scene in the palette (see [generate.md](./generate.md)), and `screenshot-to-canvas` for what is on a source page. Keep working while images load and keep text off busy areas.
- **Elements:** one motif that fits the subject, such as a route line, ticket stubs, or blueprint ticks, plus oversized numerals, bands of color, `icon` verdict marks, and meters. Avoid rows of identical outlined cards.

With no direction in the prompt, load one with `get_style`. Every element should group, point, rank, or set the scene. Show observations, estimates, and unknowns in three consistent treatments.

Size type for the zoom it is read at: 120–240 px for the answer and section names, 48–80 px for findings, 24–32 px for evidence, never smaller. At overview zoom, 18 px text disappears.

## Build it live

Reserve the area with `FindEmptySpace` on the page. In the first call, create the opening frame with `placeholder: true`, the ground, the question, and the hero image. Add specifics only once a source has given them. Place each finding by its source as it arrives, and update the answer when a finding changes it, naming the decisive source.

- Reuse open pages. Otherwise browse in batches of two or three sources, each a named `browser` node, upright and unobscured.
- Size each browser at 1000 × 1400 canvas pixels by default, with a minimum of 1000 px on each axis, including reused nodes.
- Orient with `return-screenshot`, then inspect an element or extract a few fields with `cdp`. Keep useful pages open at the evidence.
- Label findings with the source name and show the exact URL as visible text. If a source is silent or blocked, record what is still unknown.

## Revise and check

For a follow-up, identify which assumption changed. Reuse the existing nodes, sources, and look, keeping the user's edits. Update the affected evidence, carry it through dependent totals or plans, then revise the answer and tell the user what changed.

Check with `TakeScreenshot` zoomed out and at one cluster. Is the answer the first thing you read? Does the work look like its subject and lead the eye from piece to piece? Are a finding and its evidence visible together? Can every price, time, and date be traced to a source next to it? Remove or mark as unknown any that can't. Then cut anything that repeats or doesn't bear on the request. Confirm images arrived, inspect `ctx.problems`, and clear your placeholders.

Browser nodes share a session. Recheck the page before interacting and tell the user before navigating away from a page they're using. Leave sign-in, personal details, form submissions, purchases, and bookings to the user.

For sample canvas calls, see the [optional issue tracker comparison](./guide/whiteboard-example.md). Take the mechanics from it, not the look or layout.
