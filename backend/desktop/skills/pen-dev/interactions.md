# Pages, interactions and CSS classes

The app turns the active design page into a live HTML page preview. Every
element in the preview is a real HTML element with CSS classes and data
attributes. Agents can add interactions to canvas nodes through `metadata`.

## How the HTML page preview works

- The **Pages** preview builds one HTML page per top-level `frame` (or `group`
  with children) on the active document page. The frame name is the page
  title. If the active page has no such frames, the whole page is one HTML
  page named like the document page.
- Every visible node under a top frame becomes an absolutely positioned
  `<div class="oc-el">` with its position, size, fills, corner radius, text
  style and outline copied from the canvas node (`ellipse` gets
  `border-radius: 50%`, text gets its content).
- Each element carries these attributes:
  - `data-id`: the node id.
  - `data-type`: the node type, for example `frame`, `text`, `rectangle`.
  - `data-name`: the node name, when it has one.
  - `class`: `oc-el` plus the picked built-in class, when `metadata.class` is
    set.
  - `data-goto`: the target page name, when `metadata.goto` is set.
- A tab bar at the top right switches pages. The preview scales the page to
  fit the window.

## Add interactions with `metadata`

Any node can carry a `metadata` object. Use `Update` in `execute` (or set it
on a new node in `Insert`):

```js
Update(buttonId, {
  metadata: {
    type: "canvas-css",
    css: '[data-id="' + buttonId + '"]:hover { transform: scale(1.05); }',
    class: "oc-hover-lift",
    goto: "Contact",
  },
});
```

Keep `metadata.type` as `"canvas-css"`. The inspector **CSS & Animation**
section edits the same fields.

### `metadata.css` — custom CSS

`metadata.css` is added to the HTML page as written. Any valid CSS works:

- Select by name: `[data-name="Primary Button"]`. Select by id:
  `[data-id="abc123"]`. Select by type: `[data-type="text"]`.
- Use pseudo-classes: `:hover`, `:active`, `:focus`, `:focus-visible`.
- Use `transition`, `transform`, `opacity`, `filter`, `box-shadow`, `color`,
  `background`, `border`, and `@keyframes` animations.
- Scope a rule to one element with its id when two elements share a name.
- CSS strings from many nodes are joined into one `<style>` block. The same
  rule can be repeated safely.

Examples:

```js
// Lift a card on hover
Update(cardId, {
  metadata: {
    type: "canvas-css",
    css: `[data-id="${cardId}"] { transition: transform .25s ease, box-shadow .25s ease; }
          [data-id="${cardId}"]:hover { transform: translateY(-6px); box-shadow: 0 18px 40px rgba(0,0,0,.35); }`,
  },
});
```

```js
// Fade and slide a headline in when the page opens
Update(titleId, {
  metadata: {
    type: "canvas-css",
    css: `@keyframes hero-in { from { opacity: 0; transform: translateY(18px); } to { opacity: 1; transform: none; } }
          [data-id="${titleId}"] { animation: hero-in .7s ease both; }`,
  },
});
```

### `metadata.class` — built-in animation classes

Set `metadata.class` to one of these ids to get a ready-made effect without
writing CSS. Only one class per node. An unknown id is ignored.

| Class id | Effect |
| --- | --- |
| `oc-hover-lift` | Moves the element up 4px on hover. |
| `oc-hover-glow` | Adds a soft blue glow on hover. |
| `oc-press` | Shrinks the element slightly while pressed. |
| `oc-fade-in` | Fades in when the page opens. |
| `oc-slide-up` | Slides up and fades in when the page opens. |
| `oc-pop-in` | Scales in and fades in when the page opens. |
| `oc-pulse` | Gently pulses forever. |
| `oc-float` | Floats up and down forever. |
| `oc-spin` | Spins forever. |

```js
Update(badgeId, { metadata: { type: "canvas-css", class: "oc-pulse" } });
```

### `metadata.goto` — page links

Set `metadata.goto` to the name (or id) of a top-level frame on the active
page. Clicking the element, or any child of it, opens that frame's page in
the preview. The preview adds a pointer cursor to the element. Matching is
case-insensitive by page title.

```js
Update(ctaId, { metadata: { type: "canvas-css", goto: "Pricing" } });
```

Use `goto` for navigation, `css`/`class` for motion, and both on the same
node when needed:

```js
Update(ctaId, {
  metadata: { type: "canvas-css", class: "oc-hover-lift", goto: "Pricing" },
});
```

## Notes

- `metadata` is stored on the canvas node, so it is saved in the `.pen` file.
- CSS and classes only affect the HTML page preview, not the static canvas
  rendering. The canvas still shows the node as designed.
- Edit the node's canvas properties (`fills`, `fontSize`, and so on) for the
  base look. Use CSS for states and motion on top of it.
- Top-level frames are the pages. Put `goto` targets on frames that exist on
  the active page, and name frames as the page titles you want users to see.
- To check an interaction, open the Pages preview and move the pointer over
  the element or click a `goto` link.
