# Logo design

Start with the name, the people who need to recognize it, and where they will see it. Look in the brief, the document and any supplied brand assets. Reuse the existing logo for an established identity unless the brief asks to change it. For a logo refresh, identify which feature its audience would miss if it disappeared.

## Find the idea

Pick a fact another brand in the category could hardly claim. A bookbinder might expose the sewn folds that other binders hide under a cover. Sketch what that fact could do to the silhouette, the space inside it, or one letter in the name. Compare that idea with the name set on its own. A distinctive name with a well-drawn wordmark can carry the whole identity.

Judge the sketches without their explanations. Which detail would someone remember well enough to draw tomorrow? Could a competitor use the mark just by swapping the name? Keep the feature that answers those questions and take away a detail to see whether the idea gets clearer.

## Choose the drawing method

**Construct editable geometry** when a simple rule expresses the idea. A constructed mark builds a family from one primitive, one operation and a few related dimensions. Choose the operation for its meaning. A radial repeat at angles of `360 / count` can describe parts working around a hub. An echo stack can show successive folds. For a furniture maker that reuses its offcuts, cut a corner off a solid and move the exact piece across a gap. The fit between the two pieces tells the story. An open counter should show whatever ground the mark sits on.

For the bookbinder, this example draws the exposed edges of folded sections. In `execute`, let `markId` be a 100 × 100 frame with `layout: "none"`. Each fold is one editable path.

```js
const folds = 3
const pitch = 24
for (let i = 0; i < folds; i++) {
  Insert(markId, {
    type: "path", name: "Fold " + (i + 1), x: 0, y: 12 + i * pitch,
    width: 100, height: 28, viewBox: [0, 0, 100, 28],
    geometry: "M10 0 L50 16 L90 0 L90 12 L50 28 L10 12 Z", fill: "#181818"
  })
}
```

Vary the pitch while holding the fold fixed. Compare the gap with the thickness of the paper shape at the final size. Use the same approach for other constructions, changing one meaningful parameter at a time.

**Generate a simple vector** when recognition depends on the contour of a subject or the character of a drawn gesture. Give `Generate("svg", frameId, prompt)` the identifying feature, silhouette and intended size. Ask for the symbol alone in one ink with deliberate openings. For a coastal bird observatory, a low-flying skimmer with its long lower bill touching the water gives the generator a more specific shape than “a modern bird logo.” Inspect the resulting paths and simplify detail that disappears at use size. Set the exact brand name separately as editable text. Read `generate.md` for the target frame and completion check.

**Generate a bitmap** for an expressive identity whose material is itself recognizable. A printmaker who signs each edition with an inky thumbprint might keep its broken edge at poster size. Use `Generate("ai", nodeId, prompt)` on an image-fill target and describe the isolated mark, the material and the feature that should survive reduction. Keep the lettering editable. If the brand also needs a stamp or a tiny avatar, derive a flat companion from the same outline. A Wild creativity brief leaves room to explore material and metaphor, and can still lead to a single surprising cut in a letter.

## Finish at the size of use

Set the exact name beside the mark if they appear together. Adjust letter pairs by eye, balance the symbol against the visible letter height, and leave clear space around the pair. Check the result in the intended placement, such as a masthead, a spine or a shop sign.

Inspect the silhouette in one ink, dark on light and reversed. For an icon, check an actual 16, 24 or 32 px rendering alongside the larger version. If an opening closes or strokes fuse, widen the gap, reduce the repeats or make a small-size cut. For a textured mark, also inspect the bitmap at its largest intended size. Keep the chosen mark or lockup in one named, reusable frame so its placements share the same artwork.
