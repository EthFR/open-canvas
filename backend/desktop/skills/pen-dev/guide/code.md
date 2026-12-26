# Generating code from .pen files

- Use the project's framework, styling system, icon library and existing components, at their installed versions. When the project uses Tailwind, also read [tailwind.md](./tailwind.md).
- When what the design shows already exists in the code, update it without breaking its behavior instead of adding a new one.
- Use the design's copy, icons, fonts, radii and spacing exactly, and load its fonts in the project.
- A screen frame's size is the window it was designed for, not a fixed size. The root fills the window, and the layout adapts to narrower and wider ones without horizontal overflow. Its `clip` is only for the canvas: let the page scroll, and give a pane whose content can outgrow it `overflow: auto`.
- Output code only. Don't write Markdown files or other documentation of the changes.

## Reading the design

- Read the frame with `Print(Get(frameId, {depth: 4}))`, then the nodes whose `children` show as `"..."`, each component it uses with `Print(Get(componentId))`, and the tokens with `Print(GetVariables())`. `TakeScreenshot([frameId], "detail")` shows what the viewer sees.
- Variables become CSS custom properties with the same names (`$text-primary` becomes `--text-primary`). Themed values become theme selectors, like light and dark modes.
- Components become code components with the same names. Instance overrides become props. A descendant that any instance hides with `enabled: false` or replaces in `descendants` becomes optional. One that no instance changes is always rendered.
- Icon nodes use the package of the node's `library`. lucide `arrow-right` is `ArrowRight` in lucide-react. Material Symbols is a Google icon font, and the node's `weight` (default 200) sets its `wght` axis.
- Export logos, illustrations and other path artwork with `Export([id], "svg", dir)` and use the file. A path's `geometry` is in its own coordinates, stretched onto the node box, so it is not a drop-in `d` for a `0 0 width height` viewBox.
- Copy image fills into the project's assets. Their `url` is a web address or a path relative to the .pen file.

## .pen to CSS

| .pen | CSS |
| --- | --- |
| `layout` horizontal (the frame default) or vertical | `display: flex`, `flex-direction` row or column. Children never wrap. |
| `layout: "none"`, or a child with `layoutPosition: "absolute"` | Parent `position: relative`, child `position: absolute` at its `x`/`y` from the parent's top-left, ignoring padding. Siblings after it need `position: relative` too, or it paints over them. |
| `alignItems`, `justifyContent` | `align-items`, `justify-content`. `alignItems` defaults to start and CSS to stretch, so always set it. |
| `gap` | `gap`, but leave it out with `space_between` and `space_around`, which ignore it in pen.dev. A negative one is a negative margin on every child after the first. |
| Fixed `width` or `height` | That size, plus `flex-shrink: 0` on the parent's main axis. Children never shrink in pen.dev. |
| `fit_content` | Content size with `flex-shrink: 0`. |
| `fill_container` on the parent's main axis | `flex: 1 1 0` with `min-width: 0` or `min-height: 0`. |
| `fill_container` on the cross axis | `align-self: stretch`. `100%` collapses when the parent's height comes from its content. |
| `clip: true` | `overflow: hidden` |
| `stroke`, `strokeWidth` | Strokes take no layout space, but a border pushes the children in. For one width use `outline` with `outline-offset` of minus the width for `inner`, minus half for `center` (the default) and 0 for `outer`. For widths per side use a border and take the widths off the padding. On a side without padding a border moves the content, so use an inset `box-shadow` there. An `outline` replaces the browser's focus ring, so give buttons and inputs a `:focus-visible` style. |
| `shadow` effect | `box-shadow: x y blur color`, `inset` for `shadowType: "inner"`. On text, icons and paths `filter: drop-shadow(x y blur/2 color)`. |
| `blur` or `background_blur` effect with `radius` r | `filter: blur(r/2)` or `backdrop-filter: blur(r/2)`. |
| `rotation` r | `transform: rotate(-r deg)` with `transform-origin: top left`. A layout makes room for the rotated box and CSS doesn't, so wrap it in an element of the rotated size, which is its `ctx.bounds` in `Get`. |
| Text `lineHeight` | Unitless `line-height`. 0 is `normal`. |
| Text `letterSpacing` | px |
| `textGrowth` | `auto` is `white-space: pre`, so only `\n` breaks lines. `fixed-width` wraps at the width. |
| Text `fill` | `color`. A gradient fill is `background-clip: text`. |

For the exact CSS of a gradient, a shadow on a node without a fill, a blend mode or anything else not listed, export the node and read its styles: `Export([id], "html-css", "/tmp/ref.html", {includeHtmlScaffold: false})`. Write them in the project's styling. Never ship the export itself.

## Checking

- Compare a screenshot of the rendered code with `TakeScreenshot` of the frame at the design's width. For exact values compare `ctx.bounds` from `Get`, whose `x`/`y` are relative to the parent, with `getBoundingClientRect()`.
- Every instance in the design has its counterpart in the code with the same props.
- Typecheck, lint and build pass.
