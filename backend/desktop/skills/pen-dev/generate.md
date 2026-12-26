# Generate: images and vector artwork

The `Generate` section of [execute.md](./execute.md) lists the types, their signatures and what to do when `Generate` is unavailable. This file has the details of using them.

## Generate it or build it

- Default to `"ai"` for standalone artwork: a product, mascot, spot illustration or hero graphic. Describe the medium in the prompt, from cut paper or ink to studio photography. If the subject should sit directly on the canvas background, [remove the background](#remove-background) once its image fill resolves, unless the image already came back transparent. Keep the surroundings when they belong to the scene.
- Use native shapes and paths when their geometry conveys information or supports interaction: annotations, diagrams, charts and controls. On a generated shoe cutout, a translucent highlight can mark the heel cushion and a leader line can connect it to an editable label.
- Choose `"svg"` when the artwork needs editable vector paths, such as a one-ink emblem. For a constructed mark, see the [logo guide](./guide/logo.md).

## Generations run in the background

- The image or drawing lands later, on its own, with no further call from you.
- Screenshots taken right away will not show the result. Never re-generate it, draw the result by hand, or add children to a frame you generated into.
- Check arrival with a small read in a later `execute` call:
  - frame types (`"svg"`, `"icons"`, `"vectorize-image"`): Insert the frame with `placeholder: true`; the generator clears that flag when it finishes. `Print(Get(logoFrameId, {depth: 0}).placeholder)`
  - fill types (`"ai"`, `"stock"`, and both background transforms): the url is a `pencil:pending-image-...` placeholder until the image arrives, then rewritten in place to the real asset path. `"ai"` and `"stock"` also clear the node's `placeholder` flag when they finish. `Print(Get(heroId, {depth: 0}).fill)`
- Generations are slow - SVGs take minutes. Keep designing while one is pending and re-check occasionally, e.g. after finishing a section, not after every call. Never call Generate again for pending work. Only when no other work is left, poll with that tiny read, generously spaced - never back to back.
- Failures are silent: a `placeholder` flag cleared on an `"svg"` or `"icons"` frame that still has no children, a `"vectorize-image"` frame that is gone, or a fill whose `url` has disappeared. That is the one case where calling Generate again for the same result is correct. When an `"ai"` image fails a second time, fall back to `"stock"` for that node. A failed `"stock"` fill usually means that no photo matched, so change the query.
- A `pencil://deferred-generation/...` url means the generation hit the image generation limit and is waiting. Nothing runs on its own: the user starts it from the canvas or the fill panel once their plan allows. `"ai"` writes it as the fill, `"svg"` and `"vectorize-image"` add it as a fill on the frame, `"icons"` adds one to each icon's frame, and the background transforms return it. Apply a returned one only as an image fill or stroke (`fill` or `stroke`, not a shader input), and never write or edit one yourself. Never call Generate again just to retry it - that only adds another waiting request. When the user asks for a different image or artwork for that node, or asks to run the waiting generations, call Generate as usual; it replaces the waiting one. To repeat the original request, read it from the url: `prompt` and `source` are form-encoded query params (`+` is a space), and a transform takes the waiting url itself as `imageUrl`. Nodes with the same url are copies of one request - generate it once, on the component when they are its instances.
- Once the result arrives, screenshot its containing frame. Check the subject against its caption, the crop against nearby type, and the light against neighbouring images. Replace a mismatched result or use an accurate asset.

## `"ai"`: a new image, with `"stock"` as its fallback

- Every new image starts as `"ai"`: heroes, backgrounds, product shots, portraits and avatars, textures, places. A generated image is art-directed to this design: its subject, crop, light and palette come from your prompt, and a set shares one look. A stock photo is whatever happens to match a keyword.
- Use `"stock"` for an image only after its `"ai"` generation did not work: the fill's `url` disappeared and one more `"ai"` call with a revised prompt failed too, or the result still misses the subject after a second prompt. Then call `"stock"` on the same node, and put the design's image treatment over it so it sits with the generated ones.
- A `pencil://deferred-generation/...` fill has not failed. It is waiting for the user, so leave it and never put a stock photo in its place.
- Never choose `"stock"` first to save time, cost or effort, or because the subject is ordinary. The one exception is a research board about real, named places or things ([whiteboard.md](./whiteboard.md)), where an actual photograph is the point.

- Never guess or invent an image url. It comes from `Generate`, a file saved next to the document, or the actual asset address of a source you inspected.
- Insert the frame or rectangle first, then `Generate` applies the image as its fill. Both types replace the node's whole fill list with the image, so add other fills, like a shader treatment, after the call: `Update(id, {fill: [Get(id, {depth: 0}).fill, treatment].flat()})`.
- `"ai"` takes a detailed descriptive prompt. `"stock"` takes a 1-3 keyword Unsplash query: simple, concrete, no use-case or abstract terms, like `Generate("stock", heroId, "fern frond")`.
- The generator sees only the prompt, not the node's shape or the image it already has. Specify the subject, framing, light and palette. Ask for a clean area for any lettering you will set on the canvas. Reuse the resolved fill URL for another crop of the same subject.
- Use actual assets for identifiable people and products. For a series of distinct images, choose a consistent viewpoint and lighting.

```js
const pos = FindEmptySpace(pageId, {width: 1440, height: 800, padding: 80})
heroId = Insert(pos.parentId, {type: "frame", name: "Section", x: pos.x, y: pos.y, width: 1440, height: 800, placeholder: true})
Generate("ai", heroId, "Tropical jungle canopy, dense green foliage, sunlight filtering through trees, cinematic aerial view, vibrant greens, moody atmospheric lighting, nature photography")
```

## `"svg"`: new vector artwork

- Start custom vector artwork first. SVG generation runs in the background and can take minutes.
- Choose SVG when the vector paths themselves matter, such as a brand emblem that needs an adjustable contour or a motif the user wants to recolor path by path. For brand marks, see [Logo design](./guide/logo.md).
- These have a tool that fits them better:
  - icons, arrows, chevrons, checkmarks, UI glyphs -> an `icon` node, or `"icons"` for a custom set no library has
  - standalone illustrations, mascots, photos, textures, rendered objects and product shots -> `"ai"`
  - badges, tags, pills, buttons, cards, dividers -> frames, shapes, strokes, and layout
  - annotations, diagrams, charts and timelines -> native shapes, paths and editable labels, computed from data when appropriate
  - glows, grain, atmospheric and gradient backgrounds, abstract patterns, materials -> gradient or `shader` fills, or a `script` node
  - artwork already in the document -> `Copy` it or instance it
- Drawings in one design are a set. Repeat the same outline weight, fill style, level of detail and palette hex values in every prompt. When the same subject returns, reuse the drawing as a component at another size instead of generating it again.
- Insert a frame with the desired width and height and `placeholder: true` first (no other node type is allowed) and pass its id as `nodeId`; the resulting paths are scaled to the frame's bounding box and inserted as its children.
- The generator sees nothing of the document, so the prompt must state the subject, its view or pose, the composition, the line and fill style, the level of detail and the colors. A specific, detailed prompt gives a rich drawing, and a short one gives a generic one. One generation per prompt - don't ask for a set of variants.
- The drawing is made in a coordinate space only the generator knows, then scaled to the frame, so give line weight in words (thin, bold), never in px. The same goes for `"icons"`.

```js
const pos = FindEmptySpace(pageId, {width: 400, height: 400, padding: 80})
logoFrameId = Insert(pos.parentId, {type: "frame", name: "Logo", x: pos.x, y: pos.y, width: 400, height: 400, placeholder: true})
Generate("svg", logoFrameId, "Symbol for a coastal bird observatory. A skimmer in low side profile, wings swept back, its long lower bill just grazing a short waterline. One solid ink silhouette with an open gap between wing and tail that reads at 24 px. Symbol alone, no lettering or scenery.")
```

## `"icons"`: a set of custom icons

- Standard UI glyphs - arrows, chevrons, close, menu, search, settings - come from an `icon` node. Generate icons when the design needs subjects those libraries lack, such as the categories of a bike shop or the features of one product, or when the user asks for custom icons.
- One call draws up to 9 icons in one shared style, one per subject. Insert a square frame per icon with `placeholder: true` first (no other node type is allowed) and pair each frame's id with its subject; every icon is scaled to its frame.
- A subject is a short noun phrase, and each one in a call is different: `"bicycle"`, `"bike lock"`, `"water bottle"`. Everything about the look goes in `style`.
- `style` is what makes the icons a set: outline or solid, stroke weight in words, line ends and corners, level of detail, and the hex color. Always name the color - without one the generator picks its own. For more than 9 icons, or icons added later, call again with the exact same `style` text.

```js
const style = "Minimal outline icons, thin even lines, rounded ends and corners, no fill, stroke #1F2937"
const icons = ["bicycle", "helmet", "water bottle"].map((subject) => ({
  nodeId: Insert(rowId, {type: "frame", name: subject, width: 48, height: 48, placeholder: true}),
  subject,
}))
Generate("icons", icons, style)
```

## Transforming an image the document already has

- `"vectorize-image"` draws into a frame you insert first, so that frame's `nodeId` follows the type, and it returns nothing. `"remove-background"` and `"replace-background"` write nothing and target no node: they produce a new asset and RETURN its url - nothing in the document moves until you apply it.
- Read the source URL from the intended image fill with `Get`. A node's `fill` may be a list drawn in list order, so the visible image is usually the last image fill.

- The source must have ARRIVED: a url still starting with `pencil:pending-image-` fails, so a generated image or an earlier transform's output has to resolve in a previous `execute` call before you can transform it.
- Apply a returned url with `Update` on the node's `fill` (it holds one fill or a list), in the SAME execute call - no `TakeScreenshot`, `Export`, or further `Generate` in between. Those hand control back to the editor, and once the transform resolves the url you are still holding stops referring to anything. Never carry it into a later call through a global.

- The returned url is a pending placeholder like any other generated image, rewritten in place once the transform resolves. Until then the node renders the SOURCE image, so an early screenshot looks like the transform did nothing - check the url instead.
- The transform leaves the source asset intact. Updating a node's `fill` replaces its fill stack. Use a dedicated image layer when text, a backdrop or other fills need to remain independent.

### `"remove-background"`

Use a cutout when the outline of the subject does useful work in the composition. For example, to thread a title through a portrait, keep the original photograph, put editable type above it, then place the cutout above the type with the same size, position and crop. Only the subject hides the letters. For a product floating on a colour field, the field and cutout alone are enough.

1. Start with an existing image fill, or generate one on a dedicated subject layer. Ask for a clear silhouette, separation from the backdrop and enough room around important edges. For example:

   ```js
   Generate("ai", subjectId, "Side view of a road bicycle, entire wheels in frame, crisp spokes, soft side light, plain contrasting studio backdrop")
   ```

2. In a later `execute` call, once the source image has arrived, read its fill. Apply the transform result immediately to the foreground layer. Here `cutoutId` can be the subject layer itself or an aligned copy if the original scene should remain visible.

   ```js
   const source = [Get(subjectId, {depth: 0}).fill].flat().findLast(f => f?.type === "image")
   Update(cutoutId, {fill: {...source, url: Generate("remove-background", source.url)}})
   ```

3. Once the cutout resolves, screenshot the composition on its intended ground. Check the silhouette, gaps inside the object and readability where it crosses type. Reuse the resolved fill for other crops or scales.

### `"replace-background"`

- Keeps the subject and generates a new background around it, returning the composed image. The one transform type that takes a prompt.
- Use it when the subject is right but its surroundings are not: a product in a styled scene, a portrait on a different backdrop, or stock photos across a design made to share one setting.
- The prompt describes the background, not the subject: state the setting, surface, lighting, and colors, consistent with the design's palette.
- Reach for `"remove-background"` instead when the design itself should show through behind the subject. The result here is a normal opaque image and needs no backdrop of its own.

### `"vectorize-image"`

- Traces the image into vector paths. Insert a frame with the desired width and height and `placeholder: true` FIRST (no other node type is allowed) and pass its id as `nodeId`; the traced paths are scaled to its bounding box and inserted as its children, exactly like `"svg"`.
- Use it to turn an existing raster logo, mark, or flat illustration into clean, resolution-independent artwork. For artwork that does not exist yet, generate an SVG directly - never generate an image just to vectorize it.
- Works on flat, high-contrast artwork; photographs trace into a mess of paths.

```js
const imageUrl = n => [Get(n, {depth: 0}).fill].flat().filter(f => f?.type === "image").pop()?.url
const pos = FindEmptySpace(logoId, {width: 400, height: 400, padding: 80})
tracedLogoId = Insert(pos.parentId, {type:"frame",name:"Logo",x:pos.x,y:pos.y,width:400,height:400,placeholder:true})
Generate("vectorize-image",tracedLogoId,imageUrl(logoId))

const bottleUrl = Generate("replace-background",imageUrl(bottleId),"On a wet slate slab, soft morning light from the left, muted sage background, shallow depth of field")
for (const id of [bottleHeroId, bottleThumbId]) {
  Update(id,{fill:{type:"image",url:bottleUrl}})
}
```
