# Goodies: ready-made shaders and scripts

Tested shaders and scripts that ship with pen.dev and give a design texture, light and material in a couple of lines. Use them in a new design where they mean something, and write your own (see Scripts and shaders in [execute.md](./execute.md)) only when none fits.

Use a copy next to the document, never the `pencil://` url itself. `goodie` copies one under its own name and returns that path:

```js
const goodie = (path) => (WriteAsset(path, ReadAsset("pencil://" + path)), path)

Update(heroId, {fill: {type: "shader", url: goodie("shaders/color-field.glsl"), uniforms: {u_colorA: "#1B1464", u_colorB: "#FF7A3D", u_colorC: "#F4D9C6"}}})
Update(cardId, {fill: {type: "shader", url: goodie("shaders/paper.glsl"), uniforms: {u_color: "#F3EEE3"}}})
Update(photoId, {fill: [{type: "image", url: photoUrl}, {type: "shader", url: goodie("shaders/duotone.glsl"), uniforms: {u_image: "pencil:object", u_dark: "#10243F", u_light: "#F4E9D8"}}]})
Update(panelId, {fill: [{type: "color", color: "#2F5D50"}, {type: "shader", url: goodie("shaders/linen.glsl"), blendMode: "softLight"}]})
Insert(heroId, {type: "script", name: "Contours", x: 0, y: 0, width: 1440, height: 800, scriptUri: goodie("scripts/contours.js"), inputs: {lines: 24, color: "#1B1B22"}})
```

Copy each one once. `WriteAsset` replaces the file, so copying it again discards changes made to the copy: in later calls use the path, like `"shaders/paper.glsl"`, without copying.

## Choosing

- Choose an effect for the material, light or data it describes. Check its strength at the size the viewer will see.
- Put a texture on the surface that is that material: paper on the sheet, linen on the cover, plaster on the wall, metal on the device. A texture on every section, or one filter over the whole design, flattens it instead of deepening it.
- Vary by meaning, not by habit. Grain is the easiest to reach for and the least specific: prefer the texture the subject is actually made of, and keep grain for a photograph or a colour field that should feel like film or print.
- Recolour every shader to the design's palette through its colour uniforms. The defaults are demos, and a shader left in its default colours reads as pasted in.
- Use the same uniforms wherever a shader repeats, so it reads as one material.
- A texture can sit over any other fill: add it as a later fill with `blendMode: "multiply"`, `"softLight"` or `"overlay"` and an `opacity`, and the colour or photograph below shows through it.
- Keep reading text off busy areas. A shader sits behind or beside copy, on display type or objects, or under a calm panel.
- The copy is an ordinary asset: `ReadAsset` shows every uniform or input, and `EditAsset` changes what it draws.

## Grounds: a `shader` fill on a section, a hero or a panel

| Name | Looks like | Colours and main controls |
| --- | --- | --- |
| `pencil://shaders/color-field.glsl` | Soft drifting fields of three colours with fine grain. The all-purpose living ground. | `u_colorA`, `u_colorB` (accents), `u_colorC` (the dominant ground), `u_scale`, `u_softness`, `u_grain` |
| `pencil://shaders/aurora.glsl` | Smoky folds of light flowing across a dark or light ground, grainy. | `u_color1`–`u_color4`, `u_gradientAngle`, `u_turbulence`, `u_detail` |
| `pencil://shaders/cobalt-glow.glsl` | One colour glowing out of a corner into darkness, grainy. | `u_blue` (the colour), `u_angle`, `u_reach`, `u_softness`, `u_grain` |
| `pencil://shaders/speed-streaks.glsl` | Diagonal streaks of light in blue, orange and white. Fast, loud, cinematic. | `u_angle`, `u_glow`, `u_spread`, `u_streaks`, `u_grain` |
| `pencil://shaders/thermal.glsl` | A dark sphere eclipsing a bright rim of light with spectral edges. | `u_key` (the light), `u_ballSize`, `u_ballX`, `u_ballY` |
| `pencil://shaders/earth.glsl` | A planet's horizon at dawn under a grainy sky. | `u_hour`, `u_sun`, `u_haze`, `u_horizon`, `u_curvature` |
| `pencil://shaders/geo-pattern.glsl` | A crisp repeating pattern of hexagons, circles or squares. | `u_background`, `u_shapeColor`, `u_shape`, `u_cellSize`, `u_gap`, `u_rotation` |
| `pencil://shaders/oval-stagger.glsl` | Rows of ovals swelling in a wave. Graphic, poster-like. | `u_oval`, `u_bg`, `u_columns`, `u_stretch`, `u_waveX`, `u_waveY` |
| `pencil://shaders/silk.glsl` | Four colours folding into each other like silk or a soft mesh, slowly morphing. The richest colour ground. | `u_color1`–`u_color4`, `u_patternDetail`, `u_patternSwirl`, `u_stripeWidth`, `u_grain` |
| `pencil://shaders/electric-aurora.glsl` | A burst of cold light filaments rising from a dark horizon with a reflection. Dramatic, for one hero. | `u_tint`, `u_size`, `u_horizon`, `u_energy`, `u_filaments` |
| `pencil://shaders/heated-shapes.glsl` | Glowing molten ribbons, lobes or lenses on a dark ground. | `u_color`, `u_shape`, `u_count`, `u_glowIntensity`, `u_scale`, `u_angle` |

## Textures: a `shader` fill on the surface that is that material

Quiet and still. Use at the surface's own colour, or over another fill with a blend mode.

| Name | Looks like | Colours and main controls |
| --- | --- | --- |
| `pencil://shaders/paper.glsl` | Uncoated paper with fibres and a soft mottle. For sheets, cards, tickets, labels, letters. | `u_color`, `u_fibres`, `u_mottle`, `u_scale` |
| `pencil://shaders/linen.glsl` | Woven cloth with uneven threads. For covers, book cloth, upholstery, a warm panel. | `u_color`, `u_thread`, `u_contrast`, `u_irregular` |
| `pencil://shaders/plaster.glsl` | A matte mineral wall with soft relief: plaster, stone, clay, concrete. | `u_color`, `u_shade`, `u_scale`, `u_depth`, `u_speckle` |
| `pencil://shaders/brushed-metal.glsl` | Brushed aluminium or steel with a band of light. For devices, plates, hardware. | `u_color`, `u_brush`, `u_shine`, `u_shinePos`, `u_vertical` |
| `pencil://shaders/print-dots.glsl` | A halftone screen of one ink fading across paper, like an offset or risograph print. | `u_paper`, `u_ink`, `u_spacing`, `u_angle`, `u_fadeAngle`, `u_coverage` |
| `pencil://shaders/fine-grid.glsl` | A fine drafting grid or dot grid that fades away from a focus point. For technical and instrument surfaces. | `u_ground`, `u_line`, `u_cell`, `u_major`, `u_strength`, `u_dots`, `u_fade` |

## Image treatments: a `shader` fill after an image fill, with `u_image: "pencil:object"`

They make photographs from different sources read as one set. Put the same one, with the same colours, on every image in the design. Add it after `Generate`, which replaces the node's fills.

| Name | Looks like | Colours and main controls |
| --- | --- | --- |
| `pencil://shaders/duotone.glsl` | Two-ink photograph with light grain. | `u_dark`, `u_light`, `u_contrast`, `u_grain` |
| `pencil://shaders/halftone.glsl` | Print halftone dots on paper. | `u_paperColor`, `u_dotSize`, `u_brightness`, `u_contrast`, `u_colorOffset` |
| `pencil://shaders/dither.glsl` | One-bit dithered image, like an early screen or a photocopy. | `u_darkColor`, `u_lightColor`, `u_cellSize`, `u_style`, `u_shades`, `u_keepColor` |
| `pencil://shaders/film-leak-image.glsl` | An analogue photograph with light leaks, grain, dust and scratches. | `u_leakColor1`, `u_leakColor2`, `u_leakIntensity`, `u_grain`, `u_dust`, `u_scratches` |
| `pencil://shaders/fluted-glass.glsl` | The image seen through fluted glass. | `u_ribWidth`, `u_distortion`, `u_frost`, `u_colorSplit` |

## Glass and overlays: a `shader` fill on a shape that sits over content

| Name | Looks like | Colours and main controls |
| --- | --- | --- |
| `pencil://shaders/liquid-glass.glsl` | Clear glass that bends and brightens what is behind it at its edges. For floating bars, cards and controls. | `u_tint` |
| `pencil://shaders/soft-cap-glass.glsl` | Frosted, softly domed glass with a lit rim. | `u_bevel`, `u_depth`, `u_frost`, `u_sheen`, `u_rim` |
| `pencil://shaders/ribbed-glass.glsl` | Fluted glass that breaks what is behind it into vertical or horizontal ribs. | `u_rib`, `u_refraction`, `u_tint`, `u_tintAmount`, `u_horizontal` |
| `pencil://shaders/frost.glsl` | Frozen, crystalline glass that blurs and refracts what is behind it. | `u_size`, `u_frost`, `u_blur`, `u_refract`, `u_edge` |
| `pencil://shaders/glass-lens.glsl` | A thick lens with refraction, a bright rim and colour fringes. | `u_ior`, `u_chromatic`, `u_edgeWidth`, `u_blur`, `u_frost` |
| `pencil://shaders/film-leak.glsl` | Whatever is behind it turned into drifting film stock with leaks and grain. | `u_leakColor1`, `u_leakColor2`, `u_leakIntensity`, `u_grain`, `u_dust` |
| `pencil://shaders/crt.glsl` | What is behind it shown on a phosphor-dot screen with glow. | `u_screen`, `u_cell`, `u_gap`, `u_glow`, `u_fringe` |
| `pencil://shaders/ripple.glsl` | Rippling water over what is behind it. | `u_amplitude`, `u_scale`, `u_depth`, `u_highlights`, `u_dispersion` |
| `pencil://shaders/streak-leak.glsl` | A streak of lens flare and bokeh crossing the content. | `u_angle`, `u_core`, `u_leak`, `u_reach`, `u_position`, `u_flare` |

## Materials: a `shader` fill on display type, a logo, a button or an object

They read the shape's own outline, so they work on text, icons, paths and rounded shapes. For headlines, numerals and objects, never for body copy.

| Name | Looks like | Colours and main controls |
| --- | --- | --- |
| `pencil://shaders/gummy.glsl` | Translucent soft gel with a glossy bead edge. | `u_topColor`, `u_bottomColor`, `u_thick`, `u_gloss` |
| `pencil://shaders/soft-shape.glsl` | A matte, softly lit inflated form. | `u_color`, `u_lightAngle`, `u_softness`, `u_noise` |
| `pencil://shaders/plastic-buttons.glsl` | A glossy moulded plastic key. Apply to a rounded rectangle. | `u_color`, `u_bevel`, `u_gloss`, `u_pressed` |
| `pencil://shaders/puffy-chrome.glsl` | Brushed, pillowy chrome. | `u_tint`, `u_puff`, `u_lightAngle`, `u_shine`, `u_grain` |
| `pencil://shaders/title-gold.glsl` | Bevelled metal title lettering. | `u_top`, `u_bottom`, `u_bevel`, `u_highlight`, `u_angle` |
| `pencil://shaders/ruby-gold.glsl` | A faceted gem set in a metal rim. | `u_goldLight`, `u_goldDark`, `u_rubyLight`, `u_rubyDark`, `u_rim`, `u_facets` |
| `pencil://shaders/mercury-shape.glsl` | Liquid metal flowing inside the shape. | `u_color1`–`u_color4`, `u_scale`, `u_reflection` |
| `pencil://shaders/auro-flow.glsl` | Glowing light pooling inside a dark, bevelled shape. | `u_amber`, `u_body`, `u_pool`, `u_coolColor`, `u_bevel` |
| `pencil://shaders/auro-flow-iridescent-folds.glsl` | Iridescent, pearly folds inside the shape. | `u_amber`, `u_body`, `u_pool`, `u_coolColor`, `u_bevel` |
| `pencil://shaders/auro-bevel.glsl` | A dark bevelled form lit from one side with a warm glow and grain. | `u_amber`, `u_bevel`, `u_depth`, `u_grain` |
| `pencil://shaders/grunge-concrete.glsl` | Cracked, painted concrete with grime and worn edges. | `u_paint`, `u_concrete`, `u_cracks`, `u_peel`, `u_grime`, `u_edge` |
| `pencil://shaders/gold-cloth.glsl` | Woven metallic cloth, worn at the edges. | `u_light`, `u_dark`, `u_scale`, `u_relief`, `u_shine`, `u_wear` |
| `pencil://shaders/extruded-metal.glsl` | The shape extruded into a solid block of chrome with a cast shadow. | `u_depth`, `u_bevel`, `u_objectYaw`, `u_objectPitch`, `u_shadow`, `u_roughness` |
| `pencil://shaders/rim-glass.glsl` | Dark glass with an iridescent lit rim. | `u_bevel`, `u_rim`, `u_colour`, `u_hue`, `u_glints` |
| `pencil://shaders/liquid-holo.glsl` | Dark holographic liquid with a spectral rim. | `u_puff`, `u_liquid`, `u_spectrum`, `u_hue`, `u_rim` |

## Effects: `effect: {type: "shader", url}` on a frame, over everything in it

| Name | Looks like | Colours and main controls |
| --- | --- | --- |
| `pencil://shaders/grain.glsl` | Film grain over the content, which stays sharp. For one photograph, one colour field or one poster-like panel that should feel like film or print. Keep reading text clear. | `u_amount`, `u_size`, `u_tint` |
| `pencil://shaders/scanlines.glsl` | Screen scanlines with a slight colour split. For one display, readout or headline that is meant to be on a screen. | `u_line`, `u_strength`, `u_glow`, `u_split` |
| `pencil://shaders/pencil-sketch.glsl` | Redraws the content as a hatched pencil drawing on paper. For illustrations and diagrams, not for copy. | `u_paper`, `u_pencil`, `u_tint`, `u_lineWidth`, `u_hatchSpacing` |
| `pencil://shaders/brush-impasto.glsl` | Repaints the content in thick oil paint on canvas. For an illustration or a poster, not for copy. | `u_impasto`, `u_dry`, `u_canvas`, `u_ragged`, `u_angle` |
| `pencil://shaders/submerged-type.glsl` | Sinks the content under a rippling waterline. For one headline or object. | `u_water`, `u_depth`, `u_waterline`, `u_refraction`, `u_ripples` |

## Scripts: a `script` node, sized by its `width` and `height`, set through `inputs`

| Name | Draws | Inputs |
| --- | --- | --- |
| `pencil://scripts/contours.js` | Flowing contour lines across the node, like a terrain map or a sound wave. | `lines`, `color`, `stroke`, `relief`, `detail`, `seed` |
| `pencil://scripts/dot-field.js` | A grid of dots that swell toward a focus point and fade away from it. | `spacing`, `maxSize`, `color`, `focusX`, `focusY`, `falloff`, `jitter` |
| `pencil://scripts/flow-field.js` | Hundreds of fine curves following a flow, like wind, hair or currents. | `particles`, `steps`, `noiseScale`, `lineWidth`, `color1`–`color4`, `bgColor` |
| `pencil://scripts/circle-text.js` | Text set around concentric rings, like a seal or a record label. | `text`, `fontFamily`, `fontSize`, `color`, `circles`, `ringGap` |
| `pencil://scripts/circular-visualizer.js` | A ring of radial bars, like an audio spectrum. | `bars`, `radius`, `maxHeight`, `colorStart`, `colorEnd`, `glow` |
| `pencil://scripts/digital-spectrum.js` | A segmented equaliser display. | `bands`, `intensity`, `peakHold` |
| `pencil://scripts/chart.js` | A two-series area chart with axes and a legend. | `series1`, `series2`, `label1`, `label2`, `xLabels`, `color1`, `color2` |
| `pencil://scripts/candlestick.js` | A candlestick price chart with volume and a crosshair. | `candles`, `bullColor`, `bearColor`, `showVolume`, `activeCandle` |

A script node's children are generated, so don't insert into it. Keep its lines clear of labels and reading text. Position it in a `layout: "none"` frame, or as a `layoutPosition: "absolute"` child.
