var designStyles = {
  "Aerial Gravitas": {
    content: `Aerial Gravitas\r
\r
# Identity\r
\r
A territory seen from above gives the design its scale. Broad photographic planes meet emphatic type and precise survey-like information.\r
\r
## Composition\r
\r
Use hard surface cuts, an asymmetric reading axis and generous margins around detailed ledgers. A fullscreen aerial hero is welcome when it tells the product story; an application can instead make the territory its working surface. Keep image and text placement deliberate rather than alternating a fixed sequence of slabs.\r
\r
## Typography\r
\r
Let a broad display statement or selected site dominate. Contrast it with a real serif italic phrase where useful, then quiet sans instructions and aligned monospace readings. Suggested pairing: Dela Gothic One or Anton with Instrument Serif, Hanken Grotesk and Fragment Mono.\r
\r
## Imagery\r
\r
Specify the coast, landscape or built territory, altitude, viewpoint, light and crop. Preserve geographic detail; construct boundaries, measurements and selected markers as editable elements. Place type in genuinely quiet terrain rather than covering the scene with a dark rectangle.\r
\r
## Creative range\r
\r
A field atlas emphasizes survey labels and ledgers; a coastal editorial direction gives atmospheric photography and an italic phrase more room.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.sm\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.md\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A territory seen from above gives the design its scale`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`, `accent.primary`, `accent.secondary`, `accent.tertiary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Aerial Photography`, `Landscape Photography`, `Cartographic Grid Overlay`]
      }
    }
  },
  "Anchored Ribbon Grid": {
    content: `Anchored Ribbon Grid\r
\r
# Identity\r
\r
A dimensional ribbon creates motion around firmly anchored typography. Flowing artwork and clear modular information have different jobs.\r
\r
## Composition\r
\r
Let the ribbon cross or leave the frame while text and actions keep stable alignments. Modules may vary in size with their content; do not wrap every fact in a gradient tile. Keep open space around the ribbon silhouette and the primary statement.\r
\r
## Typography\r
\r
Use a distinctive broad or angular heading with a quieter functional sans. Suggested pairing: Syne with Manrope, or Unbounded with Instrument Sans. Small labels support the dominant title rather than copying its display treatment.\r
\r
## Imagery\r
\r
Describe ribbon material, curvature, lighting and reflected environment. Gradients should explain volume or atmospheric depth; readable controls sit on stable surfaces.\r
\r
## Creative range\r
\r
A reflective ribbon can feel technical; a matte paper ribbon can feel playful. Choose one material story.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.sm\`, \`rounded.lg\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A dimensional ribbon creates motion around firmly anchored typography`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `accent.primary`, `accent.secondary`, `accent.tertiary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Fluid Ribbon Gradients`]
      }
    }
  },
  "Annotated Lookbook": {
    content: `Annotated Lookbook\r
\r
# Identity\r
\r
Authored photography meets monumental condensed type, handwritten art direction and selective collage.\r
\r
## Composition\r
\r
Decide what two views reveal together. Inputs converging on a finished shoot call for small source frames and a large result. A before-and-after crop needs equivalent scale and framing. Keep annotations beside the exact detail they explain and give source and result their own reading order.\r
\r
## Typography\r
\r
Suggested roles: Big Shoulders for tall, heavy declarations, Instrument Sans for functional copy and Caveat for brief annotations. Keep handwriting away from faces, product details and controls.\r
\r
## Imagery and material\r
\r
Specify pose, fabric, setting, viewpoint, light and a calm region for type. Contact-sheet crops should have a clear relationship to the selected image; invented variants must not masquerade as supplied alternatives.\r
\r
## Creative range\r
\r
A campaign direction gives one portrait and bold title the opening; an editorial desk makes crop proofs, captions and publishing tools the working structure.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An image sequence shows source, intervention and result`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Artisan Editorial": {
    content: `Artisan Editorial\r
\r
# Identity\r
\r
Authored photography, expressive serif type and hand-rendered detail communicate craft, place and human care.\r
\r
## Composition\r
\r
Compose image-led and text-led passages around the story, with deep gutters and comfortable prose measures. A sketch can annotate a photographic stage or become its own plate. Preserve tactile detail without forcing mirrored splits or ornamental transitions.\r
\r
## Typography\r
\r
Use substantial serif statements, true italics and a crisp working sans. Suggested pairing: Fraunces with Karla, or Cormorant Infant with Newsreader and Instrument Sans. Give inscriptions and annotations a separate, limited role.\r
\r
## Imagery\r
\r
Art-direct a specific workshop, maker or material. Set viewpoint, daylight and surface texture; let sketches describe something the photo cannot. Keep documentary evidence and illustrations consistent in place and process.\r
\r
## Creative range\r
\r
Architectural Palimpsest layers measured drawings with a calm physical scene; Textile Nomad emphasizes woven texture and an editorial travel story.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.none\`, \`rounded.sm\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Authored photography, expressive serif type and hand-rendered detail communicate craft, place and human care`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Lifestyle Workspace Photography`, `Architectural Hand Illustrations`, `Ornamental Brand Icon`]
      }
    }
  },
  "Blueprint Technical": {
    content: `Blueprint Technical\r
\r
# Identity\r
\r
Editable construction diagrams and boxed typographic emphasis make a technical idea understandable before decoration enters.\r
\r
## Composition\r
\r
Organize the main diagram, its controls and selected context around a real task. Use open margins around detailed mechanisms, clear connectors and aligned label groups. The composition may be a drawing table, inspection panel or diagram-led hero.\r
\r
## Typography\r
\r
Make the selected mechanism or key statement forceful; keep units, identifiers and explanations quieter. Suggested pairing: Space Grotesk with IBM Plex Mono, or Barlow Condensed with Instrument Sans and Fragment Mono. Box only the phrase that needs emphasis.\r
\r
## Imagery\r
\r
Build diagrams, axes, legends and labels natively from supplied facts. A physical detail photo can establish material context; a rendered interface image cannot replace the diagram.\r
\r
## Creative range\r
\r
A fieldbook direction combines construction lines with restrained documentary crops; an instrument direction emphasizes selected state and calibration controls.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Editable construction diagrams and boxed typographic emphasis make a technical idea understandable before decoration enters`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `border.primary`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`]
      },
      elevation: {
        source: `elevation`,
        keys: []
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Technical Construction Overlay`]
      }
    }
  },
  "Brutalist Console 3": {
    content: `Brutalist Console 3\r
\r
# Identity\r
\r
Condensed industrial signage, readable prose and precise mono labels create a flat printed console.\r
\r
## Composition\r
\r
Use open gutters, opposing labels and inverse working regions to establish a practical rhythm. Separate independent app regions with exposed substrate; let a website statement meet a documentary image. Keep the selected task prominent without turning every region into a headline.\r
\r
## Typography\r
\r
Suggested roles: Big Shoulders for headings; Chivo for body; Sometype Mono for captions; Big Shoulders for data. For this pairing, start with Big Shoulders at its real 900 display weight and Chivo at 400 for explanations and controls. Sometype Mono at 500 supplies short context; Big Shoulders at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Documentary photographs show real work, honest perspective and directional light with open shadows. A working app can use an isolated physical object on a plain studio ground. Keep labels and controls native, separate from the photograph.\r
\r
## Creative range\r
\r
A production ledger emphasizes indexed navigation and exact records; a cultural workshop uses tall announcements and process photography.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Condensed industrial signage, readable prose and precise mono labels create a flat printed console.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Brutalist Editorial 1": {
    content: `Brutalist Editorial 1\r
\r
# Identity\r
\r
An uninterrupted ruled sheet combines massive block lettering, flush imagery and sparse machine annotations.\r
\r
## Composition\r
\r
Shared hairlines join square regions without exterior card gutters. Make a broad word block the anchor, then give prose, records and controls their own readable register. In a working app, the line system organizes the actual task; it does not prescribe a marketing-page sequence.\r
\r
## Typography\r
\r
Suggested roles: Archivo Black for headings; Chivo for body; Space Mono for captions; Archivo Black for data. For this pairing, start with Archivo Black at its real 400 display weight and Chivo at 400 for explanations and controls. Space Mono at 400 supplies short context; Archivo Black at 400 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use an unembellished documentary crop or a plain studio object, flush with its region. Show real material and activity; preserve image detail instead of burying it under a dark wash.\r
\r
## Creative range\r
\r
A community publication uses a bold masthead and open stories; a records tool uses flush fields, strong row headings and a decisive selection region.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An uninterrupted ruled sheet combines massive block lettering, flush imagery and sparse machine annotations.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Brutalist Lattice 5": {
    content: `Brutalist Lattice 5\r
\r
# Identity\r
\r
Sign-painted block letters and a visible backing plane bind flat cells into an exposed lattice.\r
\r
## Composition\r
\r
Build separation from narrow substrate seams rather than doubled borders. Cell proportions and alignment may change with the content; keep calm interiors around the strong display face. Navigation and selected context can participate in the lattice without becoming decorative cells.\r
\r
## Typography\r
\r
Suggested roles: Bungee for headings; Archivo for body; Martian Mono for captions; Bungee for data. For this pairing, start with Bungee at its real 400 display weight and Archivo at 400 for explanations and controls. Martian Mono at 400 supplies short context; Bungee at 400 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Photographs occupy complete cells. Favor candid material detail or a plainly lit object. Graphics, labels and controls remain editable; avoid fake scan lines and terminal scenery.\r
\r
## Creative range\r
\r
A civic archive pairs forceful signs with documentary cells; a fabrication console organizes unequal work regions around the selected object.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Sign-painted block letters and a visible backing plane bind flat cells into an exposed lattice.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Brutalist Poster 4": {
    content: `Brutalist Poster 4\r
\r
# Identity\r
\r
Broad monospaced display letters give square poster-like panels unmistakable visual mass.\r
\r
## Composition\r
\r
Compose around a short complete statement, flat media plates and clear bottom anchors. Consistent exposed channels join the panels. A whole contrasting cell may carry the important action or selected state; keep supporting information comfortably sized and avoid flooding every cell.\r
\r
## Typography\r
\r
Suggested roles: Rubik Mono One for headings; IBM Plex Sans for body; Azeret Mono for captions; Rubik Mono One for data. For this pairing, start with Rubik Mono One at its real 400 display weight and IBM Plex Sans at 400 for explanations and controls. Azeret Mono at 500 supplies short context; Rubik Mono One at 400 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use literal documentary scenes or carefully lit product plates. Directional light may be dramatic, but retain midtone detail and softly diffused photographic shadows. Interface panels stay flat.\r
\r
## Creative range\r
\r
A festival identity uses dense word blocks and a striking portrait; a collection manager uses strong section signs and useful media plates.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Broad monospaced display letters give square poster-like panels unmistakable visual mass.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Brutalist Spine 2": {
    content: `Brutalist Spine 2\r
\r
# Identity\r
\r
A binding-like identity edge connects robust slab-serif statements, fine rules and calm reading text.\r
\r
## Composition\r
\r
Use a continuous spine as orientation: a leading vertical band can organize a wide canvas, while a horizontal identity band can ground a phone. Attach useful content to that edge and allow deep reading space. The spine carries identity, never essential sideways instructions.\r
\r
## Typography\r
\r
Suggested roles: Zilla Slab for headings; Karla for body; Inconsolata for captions; Zilla Slab for data. For this pairing, start with Zilla Slab at its real 700 display weight and Karla at 400 for explanations and controls. Inconsolata at 500 supplies short context; Zilla Slab at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use flush documentary photographs or plainly framed studio objects with visible material detail. No distressed paper wash or artificial book shadows on interface surfaces.\r
\r
## Creative range\r
\r
A publishing studio treats projects as bound chapters; a stock ledger uses a persistent identity edge and an inverse decision region.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A binding-like identity edge connects robust slab-serif statements, fine rules and calm reading text.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Calligraphic Atelier": {
    content: `Calligraphic Atelier\r
\r
# Identity\r
\r
Poised serif capitals and a sweeping calligraphic phrase create a luxurious typographic composition grounded in craft.\r
\r
## Composition\r
\r
Give swashes and crafted objects enough room, aligning phrases optically. Collision belongs to editorial display, while collections, prices, commission details and controls stay complete and readable. Luxury can live on a light or dark ground.\r
\r
## Typography\r
\r
Suggested roles: Italiana for upright display, Ballet for a few expressive words and Archivo for practical copy. Keep real swashes and a complete readable text equivalent. A Radical Type Salon can pair actual Bodoni Moda italics with Syne.\r
\r
## Imagery and material\r
\r
Art-direct a crafted object or quiet setting with precise tactile detail, restrained light and intentional crop. Photography can remain untreated; gold, dithering and a dark theme are optional.\r
\r
## Creative range\r
\r
An atelier direction emphasizes sweeping proportion and material care; a radical salon introduces a contrasting broad grotesque within a clear reading order.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Poised serif capitals and a sweeping calligraphic phrase create a luxurious typographic composition grounded in craft.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Centered Device Cascade": {
    content: `Centered Device Cascade\r
\r
# Identity\r
\r
A centered statement meets a composed cascade of product surfaces or objects. Overlap creates one focal mass, not a catalogue of equal cards.\r
\r
## Composition\r
\r
Use deliberate offsets and generous surrounding space. On websites, stage a large product visual and a complete statement on one continuous opening ground; let the visual extend beneath or behind the type rather than sit in a separate side column. In applications, use a clear selected surface with related context; decorative tilt must not interfere with controls or reading.\r
\r
## Typography\r
\r
Give the statement a confident silhouette and restrained supporting copy. Suggested pairing: Manrope with Instrument Sans, or Bricolage Grotesque with DM Sans. A small expressive word can add personality without making all text a display specimen.\r
\r
## Imagery\r
\r
Product screens remain editable and show a plausible task. For an object library, commission consistent still-life views and let their materials provide the visual variety.\r
\r
## Creative range\r
\r
Object Library replaces device hardware with carefully staged physical objects; Quiet Navigation uses fewer overlaps around a focused working surface.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.xl\`, \`rounded.sm\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A centered statement meets a composed cascade of product surfaces or objects`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.xl`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: []
      }
    }
  },
  "Centered Serif List": {
    content: `Centered Serif List\r
\r
# Identity\r
\r
An expressive serif statement and a precise ledger create a considered, literary identity.\r
\r
## Composition\r
\r
Use a calm central anchor with wide margins, then align names, attributes and actions along a readable list axis. Change alignment when the task needs it. Rich entries are welcome; spacing and hierarchy should organize their detail.\r
\r
## Typography\r
\r
Use real serif contrast and italic styles rather than a generic bold sans. Suggested pairing: Cormorant Infant with Instrument Sans, or Bodoni Moda with Karla. Keep list values and actions crisp, with one clearly dominant statement.\r
\r
## Imagery\r
\r
A carefully cropped object, portrait or translucent geometric study may support the story. Keep image treatment subordinate to the ledger and preserve a quiet reading field.\r
\r
## Creative range\r
\r
A literary index emphasizes reading and contributors; a collecting ledger pairs objects with provenance and clear selection.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An expressive serif statement and a precise ledger create a considered, literary identity`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`, `accent.primary`, `accent.secondary`, `accent.tertiary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: []
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Prismatic Cell Overlay`]
      }
    }
  },
  "Ceramic Console": {
    content: `Ceramic Console\r
\r
# Identity\r
\r
A tactile interface feels molded from one material. Raised controls, recessed channels and strong labels make the task tangible.\r
\r
## Composition\r
\r
Apply depth chiefly to manipulable controls: a dial, segmented selector or active channel. Surround detailed instruments with generous space and use clear separators for records. A product stage can explain a physical device; applications prioritize its actual controls.\r
\r
## Typography\r
\r
Suggested roles: Familjen Grotesk for confident headings and readable controls, Martian Mono for precise readings. Make the selected task or important value bold; low-contrast material is never a reason for faint labels.\r
\r
## Imagery and material\r
\r
Construct dials and indicators natively. An optional object photograph shares the interface lighting. Use one light direction, subtle opposing highlights and broad diffused shading; no heavy dark rims or hard cast edges.\r
\r
## Creative range\r
\r
A pale ceramic direction uses restrained raised controls; a graphite desk emphasizes inset instruments and clear luminous state marks. Active, focused and disabled states need cues beyond depth.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A tactile interface feels molded from one material. Raised controls, recessed channels and strong labels make the task tangible.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Cinematic Alternating": {
    content: `Cinematic Alternating\r
\r
# Identity\r
\r
Immersive photography recurs at different scales, connecting a scene with the product or experience inside it.\r
\r
## Composition\r
\r
Let the opening image carry an above-the-fold story, then vary image and information relationships with the content. Quiet intervals give detailed passages room. Applications prioritize their working surface while retaining a coherent environmental context.\r
\r
## Typography\r
\r
A decisive display statement contrasts with readable working text. Suggested pairing: Oswald with Hanken Grotesk, or Instrument Serif with Manrope. Preserve full words and strong contrast over the actual image.\r
\r
## Imagery\r
\r
Specify location, viewpoint, subject, weather and light. Reuse a coherent scene through intentional crops rather than unrelated scenic thumbnails. Film-inspired grading, noir or restrained grain can unify imagery without masking detail.\r
\r
## Creative range\r
\r
An expedition direction favors documentary atmosphere; a performance direction pairs a dramatic scene with precise instrument-like information.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.xl\`, \`rounded.lg\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Immersive photography recurs at different scales, connecting a scene with the product or experience inside it`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.muted`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.lg`, `rounded.xl`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Atmospheric Landscape Photography`]
      }
    }
  },
  "Cinematic Device Column": {
    content: `Cinematic Device Column\r
\r
# Identity\r
\r
A landscape and a grounded product surface connect immersion with a structured editorial reading layer.\r
\r
## Composition\r
\r
Place the product where image depth and clear information meet. Columns and image crops follow the story or task rather than a repeated recipe. Leave room around the focal surface while keeping controls and useful explanation close to it.\r
\r
## Typography\r
\r
Use strong display-to-body contrast and readable secondary text. Suggested pairing: Barlow Condensed with Manrope, or Fahkwang with Instrument Sans. Oversized background words are optional artwork; they never carry essential information at ghost-like opacity.\r
\r
## Imagery\r
\r
Create a specific landscape with layered distance and a quiet focal region. Use localized atmospheric transitions; product UI remains native, legible and materially distinct from the image.\r
\r
## Creative range\r
\r
An observatory direction pairs a distant scene with selected readings; an editorial journey uses generous text measures and an inset product stage.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.xl\`, \`rounded.sm\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A landscape and a grounded product surface connect immersion with a structured editorial reading layer`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.muted`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.xl`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Atmospheric Landscape Photography`]
      }
    }
  },
  "Color Block Stack": {
    content: `Color Block Stack\r
\r
# Identity\r
\r
Confident solid-color fields and emphatic typography carry the identity. Color changes mark meaningful content shifts.\r
\r
## Composition\r
\r
Compose broad fields around statements, actions and detailed groups. Use varied proportions and open intervals; do not turn every paragraph into another colored section. Applications use the same graphic authority to distinguish working areas and selection.\r
\r
## Typography\r
\r
Use an assertive display voice with quieter functional copy. Suggested pairing: Archivo Black with DM Sans, or Dela Gothic One with Karla. One title or key value dominates each group; supporting text stays comfortable to read.\r
\r
## Imagery\r
\r
Native diagrams or a carefully chosen object can occupy a field when the content needs them. Solid color remains the main spatial device rather than a backdrop for stock decoration.\r
\r
## Creative range\r
\r
A poster direction uses cropped display artwork around complete readable text; a civic direction gives schedules and controls a strong graphic structure.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.sm\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Confident solid-color fields and emphatic typography carry the identity`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.inverse`, `foreground.muted`, `border.subtle`, `accent.primary`, `accent.secondary`, `accent.tertiary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: []
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: []
      }
    }
  },
  "Dark Centered Platform": {
    content: `Dark Centered Platform\r
\r
# Identity\r
\r
A credible product workspace is the focal object on an atmospheric dark ground. Light and contrast locate the task.\r
\r
## Composition\r
\r
Make the actual working surface prominent, with navigation, controls and selected context clearly related. Surrounding content explains the task rather than competing with it. Use broad quiet regions around detailed instruments; avoid a dashboard of unrelated glowing cards.\r
\r
## Typography\r
\r
Give the selected object, result or important working value display-level emphasis. Suggested pairing: Chakra Petch with Instrument Sans and Fragment Mono, or Space Grotesk with Manrope. Labels and units remain readable, never simulated terminal noise.\r
\r
## Imagery\r
\r
Atmospheric light or a material study may support the workspace. Keep glow localized behind content, and construct all UI and analytical graphics natively.\r
\r
## Creative range\r
\r
Night Drive Telemetry uses phosphor-like signals and controlled optical atmosphere; Analog Observatory emphasizes precision instruments and selected context.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.sm\`, \`rounded.lg\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A credible product workspace is the focal object on an atmospheric dark ground`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.inverse`, `foreground.inverse`, `foreground.muted`, `border.subtle`, `accent.primary`, `accent.secondary`, `accent.tertiary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Neon Streak Overlay`]
      }
    }
  },
  "Editorial Landscape Stack": {
    content: `Editorial Landscape Stack\r
\r
# Identity\r
\r
A substantial landscape photograph and a three-voice typographic system balance place, story and precise information.\r
\r
## Composition\r
\r
Compose broad image plates, measured prose and aligned metadata with deep gutters. The scene can fill the opening viewport or sit inside an editorial sequence. Applications retain the same photographic specificity around an organized working layer.\r
\r
## Typography\r
\r
Pair an expressive serif with real italics, a clear working sans and a restrained mono for time or location. Suggested pairing: Instrument Serif, Hanken Grotesk and Fragment Mono. Scale the key phrase boldly while metadata stays quiet.\r
\r
## Imagery\r
\r
Describe a literal landscape, camera distance, horizon, light and the subject of the story. Give captions an evidential role. Grading is optional and should preserve natural material detail.\r
\r
## Creative range\r
\r
A travel journal emphasizes place and prose; a field report gives observations, maps and source notes more weight.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.sm\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A substantial landscape photograph and a three-voice typographic system balance place, story and precise information`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `foreground.primary`, `foreground.secondary`, `border.subtle`, `accent.primary`, `accent.secondary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`]
      },
      elevation: {
        source: `elevation`,
        keys: []
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Landscape Photography`]
      }
    }
  },
  "Editorial Scientific": {
    content: `Editorial Scientific\r
\r
# Identity\r
\r
An authored photograph or specimen meets precise annotation and restrained editorial structure.\r
\r
## Composition\r
\r
Arrange the image, explanation and selected evidence around the subject. Open margins surround dense observations; construction marks clarify real relationships rather than filling empty space. A hero, inspection surface or research ledger can all express this identity.\r
\r
## Typography\r
\r
Use a decisive scientific statement with quieter prose and aligned readings. Suggested pairing: Space Grotesk with Newsreader and IBM Plex Mono, or Manrope with Instrument Serif and Fragment Mono. Units and source labels stay complete.\r
\r
## Imagery\r
\r
Specify specimen, viewpoint, lighting and scale. Build labels, rulers and geometry natively and only from supplied evidence. Protect material detail from heavy overlays.\r
\r
## Creative range\r
\r
A specimen plate emphasizes close material study; a field observatory connects a wider environmental scene with precise notes.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.md\`, \`rounded.full\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An authored photograph or specimen meets precise annotation and restrained editorial structure`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `foreground.inverse`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.md`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Landscape Photography`, `Technical Construction Overlay`]
      }
    }
  },
  "Elegant Bento 2": {
    content: `Elegant Bento 2\r
\r
# Identity\r
\r
A substantial curved serif brings personality to rounded surfaces separated by quiet tonal steps.\r
\r
## Composition\r
\r
Choose nesting only when it clarifies containment. An organic showcase can suit a website; independent softly rounded work regions can suit an app. Radius, lightness and generous interior spacing distinguish the layers. Keep the active decision stronger than adjacent secondary tiles.\r
\r
## Typography\r
\r
Suggested roles: Caprasimo for headings; Urbanist for body; Urbanist for captions; Urbanist for data. For this pairing, start with Caprasimo at its real 400 display weight and Urbanist at 400 for explanations and controls. Urbanist at 600 supplies short context; Urbanist at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use sculptural product still lifes with matte texture and a soft directional key light. Objects may feel dimensional while interface depth comes from tone and spacing.\r
\r
## Creative range\r
\r
A ceramics collection uses a nested object showcase; a hospitality workspace pairs generous independent tiles with one clear reservation decision.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A substantial curved serif brings personality to rounded surfaces separated by quiet tonal steps.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Elegant Couture 4": {
    content: `Elegant Couture 4\r
\r
# Identity\r
\r
Monumental high-contrast small caps meet a continuous deep ground, fine rules and restrained supporting text.\r
\r
## Composition\r
\r
Let one complete typographic statement set the pace. Open space, exact baselines and thin boundaries organize practical content. Use authentic small-cap letterforms, real loaded styles and optical spacing; avoid ultra-light unreadable luxury text or repeated ornamental captions.\r
\r
## Typography\r
\r
Suggested roles: Bodoni Moda SC for headings; Archivo for body; Archivo for captions; Bodoni Moda SC for data. For this pairing, start with Bodoni Moda SC at its real 600 display weight and Archivo at 400 for explanations and controls. Archivo at 500 supplies short context; Bodoni Moda SC at 600 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
A website may use a finely ordered-dither photographic plate; working apps can keep natural studio photography untreated. Preserve silhouettes and material texture. Image grading belongs to the photograph, not an overall interface wash.\r
\r
## Creative range\r
\r
A couture commission site centers material and authored type; an atelier workspace turns the same restraint into clear records and selected commissions.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Monumental high-contrast small caps meet a continuous deep ground, fine rules and restrained supporting text.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Elegant Editorial 1": {
    content: `Elegant Editorial 1\r
\r
# Identity\r
\r
Expressive heavy serif headlines and a decisive masthead rule lend authority to a square editorial sheet.\r
\r
## Composition\r
\r
Use shared rules, aligned captions and open rows to connect information. Let the grid respond to editorial importance rather than equalizing every column. Prominent names or real figures set the hierarchy; the sans-serif middle register carries explanations and controls.\r
\r
## Typography\r
\r
Suggested roles: Petrona for headings; Alata for body; Alata for captions; Petrona for data. For this pairing, start with Petrona at its real 800 display weight and Alata at 400 for explanations and controls. Alata at 400 supplies short context; Petrona at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
A considered still life or documentary plate supplies material context. Use a deliberate crop and consistent light, with captions outside the image. Reading grounds are pure white, cool neutral or deliberately colored.\r
\r
## Creative range\r
\r
A collectible-object journal combines decisive headlines with a still life; a research library pairs editorial names with clear searchable records.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Expressive heavy serif headlines and a decisive masthead rule lend authority to a square editorial sheet.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Elegant Serene 3": {
    content: `Elegant Serene 3\r
\r
# Identity\r
\r
An authored swash serif and sculptural imagery create a ceremonial identity with calm practical text.\r
\r
## Composition\r
\r
Give expressive titles room to breathe and keep controls in the restrained sans-serif. Tonal steps and rounded planes clarify context without a raised card for every item. Wide applications may use a quiet rail; phones can remain largely open around the current object and next action.\r
\r
## Typography\r
\r
Suggested roles: Berkshire Swash for headings; Tenor Sans for body; Tenor Sans for captions; Tenor Sans for data. For this pairing, start with Berkshire Swash at its real 400 display weight and Tenor Sans at 400 for explanations and controls. Tenor Sans at 400 supplies short context; Tenor Sans at 400 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use matte sculptural objects, softly lit studio detail or a quiet architectural crop. Define the literal object, viewpoint and light; avoid a generic beige wellness backdrop.\r
\r
## Creative range\r
\r
A design residency uses sculptural still lifes and ceremonial invitations; a personal collection app uses a restrained object thumbnail and generous reading space.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An authored swash serif and sculptural imagery create a ceremonial identity with calm practical text.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Gradient Aurora 1": {
    content: `Gradient Aurora 1\r
\r
# Identity\r
\r
Dense grotesque declarations stand against a quiet deep field with concentrated aurora light.\r
\r
## Composition\r
\r
Keep atmospheric light near deliberate edges or selected visual stages. Reading and working regions remain calm and opaque where needed. A website can present a luminous product state; an app can use open ruled content with an edge aurora. Do not wash every panel in a gradient.\r
\r
## Typography\r
\r
Suggested roles: Darker Grotesque for headings; Darker Grotesque for body; Darker Grotesque for captions; Darker Grotesque for data. For this pairing, start with Darker Grotesque at its real 800 display weight and Darker Grotesque at 500 for explanations and controls. Darker Grotesque at 600 supplies short context; Darker Grotesque at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Compose aurora fields as light with a clear source, falloff and quiet region. Native product content stays legible above it. Use a shader when its light treatment serves the story, with a coherent static fallback.\r
\r
## Creative range\r
\r
A night-observatory service places light around a literal viewing story; a creative workflow uses a restrained edge aurora behind precise native work.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Dense grotesque declarations stand against a quiet deep field with concentrated aurora light.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Gradient Bubble 2": {
    content: `Gradient Bubble 2\r
\r
# Identity\r
\r
Rounded geometric display, opaque soft objects and a slow peripheral color wash create an approachable identity.\r
\r
## Composition\r
\r
Use generous rounded geometry and clear lightness changes to separate content from atmosphere. A deep contained product region can contrast with an airy website opening. In an app, controls remain opaque and explicit; localized glass may support navigation without blurring the work.\r
\r
## Typography\r
\r
Suggested roles: Outfit for headings; Manrope for body; Manrope for captions; Outfit for data. For this pairing, start with Outfit at its real 800 display weight and Manrope at 400 for explanations and controls. Manrope at 600 supplies short context; Outfit at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Color blooms belong to the surrounding field. Product photographs or native diagrams stay clear inside their own plane. Avoid indistinct blurred blobs as the entire story.\r
\r
## Creative range\r
\r
A playful service uses buoyant type and a returning edge bloom; a planning app uses the same circular voice around clear rounded working regions.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Depth is optional and uses only subtle or broad softly diffused elevation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Rounded geometric display, opaque soft objects and a slow peripheral color wash create an approachable identity.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Gradient Editorial 5": {
    content: `Gradient Editorial 5\r
\r
# Identity\r
\r
A weighty humanist grotesque and a dramatic true serif italic interrupt a calm ruled reading surface.\r
\r
## Composition\r
\r
Keep the editorial sheet flat and allow atmosphere in a purposeful contained stage. One complete expressive phrase can create a reading pause while the grotesque anchors the main statement. Controls and explanations stay clear; do not scatter italic fragments or gradients through every region.\r
\r
## Typography\r
\r
Suggested roles: Bricolage Grotesque for headings; Wix Madefor Text for body; Wix Madefor Text for captions; Bricolage Grotesque for data; Bodoni Moda for expression. For this pairing, start with Bricolage Grotesque at its real 750 display weight and Wix Madefor Text at 400 for explanations and controls. Wix Madefor Text at 600 supplies short context; Bricolage Grotesque at 650 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading. Use the expression face in its true italic for a complete editorial phrase, separate from practical captions.\r
\r
## Imagery and material\r
\r
A contained luminous panel can hold a native product scene or a carefully cropped object. Maintain local contrast and avoid a full-page tonal veil. Choose the light direction and color relationships for the actual subject.\r
\r
## Creative range\r
\r
A creative publication uses an italic editorial aside beside a luminous plate; a project workspace reserves the atmospheric panel for selected context.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A weighty humanist grotesque and a dramatic true serif italic interrupt a calm ruled reading surface.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      expression: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Gradient Halftone 3": {
    content: `Gradient Halftone 3\r
\r
# Identity\r
\r
Heavy grotesque statements contrast with crisp two-ink halftone fields and plain reading surfaces.\r
\r
## Composition\r
\r
Treat the printed field as a deliberate visual region, not background noise behind every label. Marbled density can form a story-rich website stage; opaque working surfaces protect an app task. Establish hierarchy through real type weight and clean contrast before adding the dot lattice.\r
\r
## Typography\r
\r
Suggested roles: Mona Sans for headings; Mona Sans for body; Mona Sans for captions; Mona Sans for data. For this pairing, start with Mona Sans at its real 900 display weight and Mona Sans at 400 for explanations and controls. Mona Sans at 600 supplies short context; Mona Sans at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use a regular dot lattice with deliberate density and scale. It may transform a literal photographic subject or form a graphic field. Preserve recognizable shapes and provide a crisp native or shader treatment at the intended output size.\r
\r
## Creative range\r
\r
A print festival uses marbled halftone plates; a media tool places an opaque editing surface over a restrained two-ink field.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Depth is optional and uses only subtle or broad softly diffused elevation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Heavy grotesque statements contrast with crisp two-ink halftone fields and plain reading surfaces.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Gradient Haze 4": {
    content: `Gradient Haze 4\r
\r
# Identity\r
\r
A forceful grotesque opening meets a luminous haze and a quiet opaque sheet with generous rounded top corners.\r
\r
## Composition\r
\r
Use the meeting of atmosphere and opaque content as the material signature. A website can let a large visual descend behind the sheet; an app can give the current task a calm grounded working plane. The sheet follows the content rather than forcing a fixed screen split.\r
\r
## Typography\r
\r
Suggested roles: Red Hat Display for headings; Red Hat Display for body; Red Hat Display for captions; Red Hat Display for data. For this pairing, start with Red Hat Display at its real 900 display weight and Red Hat Display at 400 for explanations and controls. Red Hat Display at 600 supplies short context; Red Hat Display at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Define distinct haze layers, their light source and quiet areas. A literal product visual supplies the story. Keep the working sheet clean and readable, without haze overlays on controls or data.\r
\r
## Creative range\r
\r
An audio experience uses a luminous opening around the object; a personal organizer grounds its current task beneath a restrained atmospheric header.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A forceful grotesque opening meets a luminous haze and a quiet opaque sheet with generous rounded top corners.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Gradient Prompt Stack": {
    content: `Gradient Prompt Stack\r
\r
# Identity\r
\r
A useful conversational or input surface gains focus from a carefully shaped atmospheric color field.\r
\r
## Composition\r
\r
Center the composition on an actual task: input, response, editing or a decision. Give the working surface enough room for real content, with visible state and a clear next action. Gradient atmosphere stays outside dense text and controls.\r
\r
## Typography\r
\r
Use a distinctive short statement and a calm input layer. Suggested pairing: Syne with Instrument Sans, or Bricolage Grotesque with DM Sans. User content and responses need a comfortable measure; the prompt is not the only large element.\r
\r
## Imagery\r
\r
Describe the direction and falloff of light or color rather than a generic multicolor mesh. An object study is optional when it explains the product; no rasterized chat UI.\r
\r
## Creative range\r
\r
A creative desk emphasizes open-ended input and result review; a focused assistant gives confirmation and editable follow-up clear hierarchy.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.sm\`, \`rounded.lg\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A useful conversational or input surface gains focus from a carefully shaped atmospheric color field`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `foreground.primary`, `foreground.secondary`, `border.subtle`, `accent.primary`, `accent.secondary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: []
      }
    }
  },
  "Illustrated Ribbon Stack": {
    content: `Illustrated Ribbon Stack\r
\r
# Identity\r
\r
Original character scenes and a dimensional ribbon create a playful world around a practical product.\r
\r
## Composition\r
\r
Let illustration establish a scene while text and controls occupy clear islands. A ribbon can connect passages or frame an object; it need not wrap every image. Alternate rich and quiet groups according to the story.\r
\r
## Typography\r
\r
Use elastic, emphatic display type with a clear functional sans. Suggested pairing: Bricolage Grotesque with Outfit, or Dela Gothic One with Karla. Keep labels and actions clean even when display words bend the composition.\r
\r
## Imagery\r
\r
Commission a coherent character language with specific poses, materials and scene logic. A photographic object may join the world when its lighting and crop are considered. Keep ribbon text editable and fully readable.\r
\r
## Creative range\r
\r
A paper-theatre direction favors cut shapes and matte texture; a gel-ribbon direction uses soft volume and clean illustrated silhouettes.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Original character scenes and a dimensional ribbon create a playful world around a practical product`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `accent.secondary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: []
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Storybook Character Illustrations`, `Candid Lifestyle Photography`]
      }
    }
  },
  "Illustrated Warm": {
    content: `Illustrated Warm\r
\r
# Identity\r
\r
Loose authored illustration and a credible product task share a warm, human scale.\r
\r
## Composition\r
\r
Give a character a verb before drawing it. A dog looking up at an apple makes the verdict readable. A frog changing expression can carry a mood check-in. Choose the crop around that gesture, repeat the character where its role changes, and let lists or forms be quiet when people need to act.\r
\r
## Typography\r
\r
Use an expressive but readable display voice and friendly functional copy. Suggested pairing: Fraunces with Karla, or Bricolage Grotesque with DM Sans. Short annotations can be handwritten; instructions and values cannot.\r
\r
## Imagery\r
\r
Specify characters, gestures, props, line quality and texture as one coherent drawing system. Keep native UI, controls and diagrams distinct from the illustrative asset.\r
\r
## Creative range\r
\r
A daily-ritual direction uses intimate scenes; a workshop direction pairs illustrated people with useful tools and records.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.xl\`, \`rounded.lg\`, \`rounded.md\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Illustrated gestures explain who is doing what and how the next state feels`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `border.subtle`, `accent.primary`, `accent.secondary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.md`, `rounded.lg`, `rounded.xl`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Storybook Character Illustrations`, `Confetti Sparkle Marks`]
      }
    }
  },
  "Inline Friendly": {
    content: `Inline Friendly\r
\r
# Identity\r
\r
An expressive handwritten word inside a confident sentence gives the design an unmistakably human voice.\r
\r
## Composition\r
\r
Compose the main phrase optically, with room for the handwritten gesture. Supporting content follows the task in clear groups rather than a mandatory centered column. Informal image offsets are welcome when reading and controls remain unobstructed.\r
\r
## Typography\r
\r
Keep most of the statement in a substantial display face; use the Captions voice for the short handwritten phrase. Suggested pairing: Dela Gothic One, Karla and Caveat, or Fraunces, Instrument Sans and Gwendolyn. Functional labels use the Body face when the expressive face would be hard to read.\r
\r
## Imagery\r
\r
A small object or documentary crop can add specificity. Drawn marks should refer to content, not become an all-over doodle pattern.\r
\r
## Creative range\r
\r
A workshop invitation emphasizes personal notes; a community product uses an expressive welcome above a focused task.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.xl\`, \`rounded.lg\`, \`rounded.md\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An expressive handwritten word inside a confident sentence gives the design an unmistakably human voice`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.md`, `rounded.lg`, `rounded.xl`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      }
    }
  },
  "Minimalistic Atrium 5": {
    content: `Minimalistic Atrium 5\r
\r
# Identity\r
\r
Architectural squared display, an open ruled ledger and a restrained dimensional object create spacious precision.\r
\r
## Composition\r
\r
Let a substantial statement or real answer establish the hierarchy, then organize details through alignment and a drawn rule. Give the image its own quiet plane; preserve useful complexity without multiplying raised containers. A ghost numeral is appropriate only when it refers to the same real value.\r
\r
## Typography\r
\r
Suggested roles: Saira for headings; Golos Text for body; Golos Text for captions; Saira for data. For this pairing, start with Saira at its real 800 display weight and Golos Text at 400 for explanations and controls. Golos Text at 600 supplies short context; Saira at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use a translucent dimensional object or a restrained frosted studio field with a literal narrative role. Define refraction, viewpoint, light and silhouette. Keep interface text and working regions flat and native.\r
\r
## Creative range\r
\r
An architecture studio uses an oversized opening and a dimensional material study; a capacity planner uses one real answer and an open ledger.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Depth is optional and uses only subtle or broad softly diffused elevation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Architectural squared display, an open ruled ledger and a restrained dimensional object create spacious precision.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Minimalistic Hairline 3": {
    content: `Minimalistic Hairline 3\r
\r
# Identity\r
\r
A monumental natural-width grotesque and continuous hairlines give a print-like surface exact, quiet character.\r
\r
## Composition\r
\r
Use tight display spacing, square geometry and precise ruled rows. A large answer can be quieter in weight than its labels, creating hierarchy through scale and contrast. Sparse composition must still include useful controls and explanations; avoid substituting tiny labels for readable working text.\r
\r
## Typography\r
\r
Suggested roles: Geologica for headings; Geologica for body; Geologica for captions; Geologica for data. For this pairing, start with Geologica at its real 500 display weight and Geologica at 400 for explanations and controls. Geologica at 700 supplies short context; Geologica at 500 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
For image-led contexts, use a deliberate square-cell ordered dither with a recognizable literal subject. An app can remain image-free when the task is numerical or textual. Keep text outside the dithered region.\r
\r
## Creative range\r
\r
A photographic archive combines monumental type with two-ink images; an expense tool uses precise rows and one square primary action.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A monumental natural-width grotesque and continuous hairlines give a print-like surface exact, quiet character.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Minimalistic Monolith 6": {
    content: `Minimalistic Monolith 6\r
\r
# Identity\r
\r
Dense human-readable type and a distinct machine annotation voice occupy one continuous drafting sheet.\r
\r
## Composition\r
\r
Use shared hairlines, square touching regions and coherent alignment. Whole-region inversion can promote the current decision or a complete statement. Let technical drawings and relevant content share the same logic; avoid decorative dashboard metrics or an oversized value merely to fill space.\r
\r
## Typography\r
\r
Suggested roles: Chivo for headings; Chivo for body; Martian Mono for captions; Chivo for data. For this pairing, start with Chivo at its real 900 display weight and Chivo at 400 for explanations and controls. Martian Mono at 500 supplies short context; Chivo at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Build isometric drawings from native geometry and actual supplied relationships. Documentary detail can support the diagram, but never replaces editable labels, units and controls.\r
\r
## Creative range\r
\r
An industrial catalog uses a dense statement and isometric apparatus; an operations tool promotes one decision within a continuous ruled working sheet.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Dense human-readable type and a distinct machine annotation voice occupy one continuous drafting sheet.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Minimalistic Mosaic 4": {
    content: `Minimalistic Mosaic 4\r
\r
# Identity\r
\r
Broad heavy geometric type sits in unequal calm tiles joined by a narrow continuous grout.\r
\r
## Composition\r
\r
Separate genuinely independent regions with a consistent seam and keep related information together inside a tile. Tonal contrast and proportions give the mosaic presence. Use generous padding around the strong display face; do not force every record or minor action into a separate tile.\r
\r
## Typography\r
\r
Suggested roles: Hubot Sans for headings; Instrument Sans for body; Instrument Sans for captions; Hubot Sans for data. For this pairing, start with Hubot Sans at its real 900 display weight and Instrument Sans at 400 for explanations and controls. Instrument Sans at 600 supplies short context; Hubot Sans at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Hazy distant photography can occupy a media tile, with a deliberate horizon and visible subject. Native charts and working content remain clear. No broad haze wash over text or decorative tile-wall imagery without a role.\r
\r
## Creative range\r
\r
A travel journal pairs broad titles with distant photographic tiles; a studio workspace uses unequal task regions with restrained tonal separation.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Broad heavy geometric type sits in unequal calm tiles joined by a narrow continuous grout.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Minimalistic Panel 2": {
    content: `Minimalistic Panel 2\r
\r
# Identity\r
\r
Heavy friendly grotesque, compact mono context and generous rounded planes create a clear panel hierarchy.\r
\r
## Composition\r
\r
Use a continuous outer gutter to connect independent panels. A photographic website opening and a working app surface can share the rounded material without sharing a fixed sequence. Clarify containment through fill and padding; a circular action is useful only when its label and meaning remain explicit.\r
\r
## Typography\r
\r
Suggested roles: Familjen Grotesk for headings; Familjen Grotesk for body; Azeret Mono for captions; Familjen Grotesk for data. For this pairing, start with Familjen Grotesk at its real 700 display weight and Familjen Grotesk at 400 for explanations and controls. Azeret Mono at 500 supplies short context; Familjen Grotesk at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use a tall atmospheric photograph with a literal subject and a quiet region for type. Inside applications, relevant object media stays subordinate to controls. Keep surface depth tonal rather than adding card shadows.\r
\r
## Creative range\r
\r
A retreat booking story uses an inset photographic opening; a personal workspace uses soft panels, precise group labels and a clear action anchor.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Heavy friendly grotesque, compact mono context and generous rounded planes create a clear panel hierarchy.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Minimalistic Swiss 7": {
    content: `Minimalistic Swiss 7\r
\r
# Identity\r
\r
Decisive grotesque statements, right angles and shared rules support generous intervals of open space.\r
\r
## Composition\r
\r
Compose compact meaningful groups along a strong alignment axis. A documentary image can counterbalance the website statement; an app can use a text-led rail and explicit square selection marker. A contextual chip may lift subtly, but flat structure carries the main hierarchy.\r
\r
## Typography\r
\r
Suggested roles: Schibsted Grotesk for headings; Public Sans for body; Public Sans for captions; Schibsted Grotesk for data. For this pairing, start with Schibsted Grotesk at its real 900 display weight and Public Sans at 400 for explanations and controls. Public Sans at 600 supplies short context; Schibsted Grotesk at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
A fine color-preserving print screen can unify documentary portraits without losing facial or material detail. Keep captions external. No generic graphic filler or paper tint to simulate restraint.\r
\r
## Creative range\r
\r
A civic portrait series uses a declarative statement and screened image; a scheduling tool uses tight records, a plain rail and one decisive square action.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Depth is optional and uses only subtle or broad softly diffused elevation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Decisive grotesque statements, right angles and shared rules support generous intervals of open space.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Modular Bento Showcase": {
    content: `Modular Bento Showcase\r
\r
# Identity\r
\r
A varied modular grid makes complex product capabilities tangible. Each module has a clear purpose and a distinct visual weight.\r
\r
## Composition\r
\r
Choose tile proportions from the content: a timeline needs width, an instrument needs focus, a record list needs reading room. Combine related controls and context; keep generous gaps around dense modules. Do not force an equal-card matrix.\r
\r
## Typography\r
\r
Give the main task or selected module stronger scale than its neighbours. Suggested pairing: Fraunces with Instrument Sans for an editorial giftbox, or Space Grotesk with Manrope and IBM Plex Mono for a mission mosaic. Data and units align clearly.\r
\r
## Imagery\r
\r
Native interfaces and diagrams demonstrate actual tasks. A tactile object or documentary photo can make a module specific; it should not substitute for the working controls.\r
\r
## Creative range\r
\r
Editorial Giftbox pairs crafted objects with literary headings; Mission Mosaic groups precise instruments and operational context.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.lg\`, \`rounded.sm\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A varied modular grid makes complex product capabilities tangible`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.tertiary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Cinematic Grain Photography`]
      }
    }
  },
  "Monumental Editorial": {
    content: `Monumental Editorial\r
\r
# Identity\r
\r
Display typography behaves like an architectural object, meeting a carefully art-directed photograph.\r
\r
## Composition\r
\r
Find a feature with a strong extent, such as the length of a beam or the height of a stack of mattresses. Set a line break against that feature. For a quieter identity, let the object occupy the interval between words. For an expressive one, let it interrupt a few strokes. At narrow widths move the break and retain the full reading. A typographic specimen can supply its own object.\r
\r
## Typography\r
\r
Use a forceful condensed face or a striking high-contrast serif. Suggested pairing: Big Shoulders with Instrument Sans, or Bodoni Moda with Newsreader and Karla. Optical spacing and deliberate line breaks matter more than making every heading oversized.\r
\r
## Imagery\r
\r
Specify subject, pose, material, viewpoint and light. A single strong image concept can carry the opening; further images need their own narrative role.\r
\r
## Creative range\r
\r
A graphic poster direction favors heavy condensed type; a material salon pairs monumental serif forms with a quiet crafted object.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Large lettering shares an edge, break or silhouette with the subject`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Hospitality Interior Photography`, `Product Still Photography`, `Editorial Portrait Photography`]
      }
    }
  },
  "Narrative Illustrated": {
    content: `Narrative Illustrated\r
\r
# Identity\r
\r
A painterly environment establishes a world, then the content unfolds through specific people, places and tasks.\r
\r
## Composition\r
\r
Use image-led openings, measured text and varied scene detail with generous surrounding space. Narrative rhythm follows the content rather than a required sequence of alternating sections. Applications draw useful navigation and actions from the same world.\r
\r
## Typography\r
\r
Give the main story or current task a distinct display voice. Suggested pairing: Fraunces with Karla, or Cormorant Infant with Instrument Sans. Long-form prose keeps a comfortable measure; annotations remain subordinate.\r
\r
## Imagery\r
\r
Define environment, characters, time of day, camera height, light and painting technique. Preserve consistency across images. Native maps, schedules and controls sit above or beside artwork, never inside generated text.\r
\r
## Creative range\r
\r
A storybook direction emphasizes people and ritual; a field-story direction uses place-based illustration with practical records.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.lg\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.md\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A painterly environment establishes a world, then the content unfolds through specific people, places and tasks`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Painterly Scene Illustration`, `Pixel Art Accent`]
      }
    }
  },
  "Optical Glass": {
    content: `Optical Glass\r
\r
# Identity\r
\r
Transparent optical depth frames a literal object or task while a stable reading layer keeps information clear.\r
\r
## Composition\r
\r
Give the object and its context room, with glass used selectively for secondary surfaces. Dense data, forms and committing actions can use opaque backplates. Keep layer order legible instead of making every fact a glass card; provide a solid fallback.\r
\r
## Typography\r
\r
Suggested roles: Red Hat Display for substantial statements and Instrument Sans for descriptions and controls. Preserve strong title-to-body hierarchy and check labels against the actual composited scene.\r
\r
## Imagery and material\r
\r
Specify the object, light, reflective environment and material behind the glass. Local blur, transmitted color and fine highlight edges have plausible sources; shallow shadows stay subtle and broad.\r
\r
## Creative range\r
\r
Optical Instrument emphasizes a specimen or lens; Frosted Habitat uses a real interior or environment around a calm working layer.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Transparent optical depth frames a literal object or task while a stable reading layer keeps information clear.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  Playful: {
    content: `Playful\r
\r
# Identity\r
\r
Inflated forms, reflective chrome, gel accents and elastic type create a playful internet club with a usable spine.\r
\r
## Composition\r
\r
Organize apparent disorder around a commanding statement and clear interaction islands. Give custom objects room to show their silhouettes. A grid, cursor motif or deliberate overlap can anchor the world; prices, choices and checkout remain clean.\r
\r
## Typography\r
\r
Suggested roles: Unbounded for broad short statements and Outfit for functional text. A Candy Clubhouse direction can use Bricolage Grotesque with short Silkscreen annotations. Reflective display artwork needs a complete readable text equivalent.\r
\r
## Imagery and material\r
\r
Commission a product-specific inflated object, chrome specimen or original sticker. Describe reflections, contact light and material. Use soft airbrush atmosphere with sharp object silhouettes, avoiding stock smiley confetti.\r
\r
## Creative range\r
\r
Chrome Playground favors reflective objects and gel; Candy Clubhouse favors paper titles, custom mascots and airbrushed atmosphere. Both use subtle or broad diffused shadows.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Inflated forms, reflective chrome, gel accents and elastic type create a playful internet club with a usable spine.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Post Internet Archive": {
    content: `Post Internet Archive\r
\r
# Identity\r
\r
Monumental type, original scans and mismatched digital artifacts form an authored cultural collage.\r
\r
## Composition\r
\r
Build a clear navigation spine through layered media, with quiet islands for programme, records and actions. Dense collage and generous surrounding space can coexist. Faux window chrome is visibly artwork; real interactive controls remain distinct and useful.\r
\r
## Typography\r
\r
Suggested roles: Anton for the dominant statement, Public Sans for reading and controls, VT323 for short artifact labels. Simulated corruption and compression never enter working text.\r
\r
## Imagery and material\r
\r
Create original scans, portraits, obsolete-format motifs or pixel artifacts related to the subject. Dithering, photocopy texture and compression each represent an intentional medium rather than random noise.\r
\r
## Creative range\r
\r
An archive direction layers cultural artifacts around readable records; Riso Collision uses overlapping inks, restrained registration drift and specific printed illustration.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Monumental type, original scans and mismatched digital artifacts form an authored cultural collage.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Prismatic Cinema": {
    content: `Prismatic Cinema\r
\r
# Identity\r
\r
A specific environmental story is seen through refractive material, with a clear focal passage and decisive editorial type.\r
\r
## Composition\r
\r
A fullscreen scene with protected type and action can carry the opening. In applications, keep the scene around a clear working surface rather than behind every label. Shape quiet intervals around optical complexity; atmosphere does not replace content.\r
\r
## Typography\r
\r
Suggested roles: Cormorant Garamond for a substantial expressive statement and Instrument Sans for controls. Real italic phrases are optional. A Mist Observatory direction can use expansive Fahkwang titles without weakening hierarchy.\r
\r
## Imagery and material\r
\r
Specify a natural or architectural threshold, subject, viewpoint, backlight and refractive foreground. Local spectral edges, film-inspired grading or an optical shader may refine the image while preserving recognizable detail and calm text regions.\r
\r
## Creative range\r
\r
Prismatic Threshold emphasizes a focal passage and controlled spectral detail; Mist Observatory emphasizes layered distance, transmitted light and tactile atmosphere.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A specific environmental story is seen through refractive material, with a clear focal passage and decisive editorial type.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Product Data Grid": {
    content: `Product Data Grid\r
\r
# Identity\r
\r
Sculptural product photography and emphatic measurements connect physical craft with a precise working ledger.\r
\r
## Composition\r
\r
Tie the most important measure to the part it describes. For material quality, crop closely enough to see the finish. For identity, show the whole specimen beside the assay. For comparison, align equivalent objects and keep units stationary. The same measured property can organize browsing and selection.\r
\r
## Typography\r
\r
Contrast a commanding heading or key figure with quiet explanations and stable units. Suggested pairing: Barlow Condensed with Hanken Grotesk and IBM Plex Mono, or Big Shoulders with Instrument Sans and Fragment Mono. Keep figures readable instead of applying a novelty font to every label.\r
\r
## Imagery\r
\r
Specify objects, arrangement, lens distance, directional studio light, material and crop. Avoid visible rectangular scrims over object details; reserve a genuinely calm region for copy within the visual stage. When the measurement is the story, let it lead and use the object to show where it was taken.\r
\r
## Creative range\r
\r
A studio ledger emphasizes process and batches; a specimen cabinet organizes objects with clear selected state and provenance.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An object and its evidence share a scale, axis or identifying mark`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.primary`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`]
      },
      elevation: {
        source: `elevation`,
        keys: []
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Product Still Photography`]
      }
    }
  },
  "Product Demo": {
    content: `Product Demo\r
\r
# Identity\r
\r
A credible native product workflow is the main argument. Its important task remains as bold as the surrounding proposition.\r
\r
## Composition\r
\r
Show one meaningful working surface with enough context to understand selection, action and result. Navigation, tools and the inspector follow the workflow. Supporting proof and explanations use varied, calm groups rather than a compulsory feature-card sequence.\r
\r
## Typography\r
\r
Make the key task, selected object or result visually decisive, then use a crisp sans and aligned mono for the working layer. Suggested pairing: Space Grotesk with Manrope and IBM Plex Mono, or Syne with Instrument Sans and Fragment Mono.\r
\r
## Imagery\r
\r
Build interfaces, charts and diagrams natively from supplied content. A real object or environment is optional context. Do not invent analytical series, partner claims or fake code to make the demo look busy.\r
\r
## Creative range\r
\r
An instrument desk favors controls and live context; an editorial demonstration uses a focused product stage with a clear explanatory story.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.lg\`, \`rounded.xl\`, \`rounded.3xl\`, \`rounded.full\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.lg\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A credible native product workflow is the main argument`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `foreground.inverse`, `border.subtle`, `accent.primary`, `accent.secondary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.lg`, `rounded.xl`, `rounded.3xl`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.lg`]
      }
    }
  },
  "Saturated Code Bridge": {
    content: `Saturated Code Bridge\r
\r
# Identity\r
\r
A concentrated color field and an overlapping technical surface create a bold transition between expression and useful work.\r
\r
## Composition\r
\r
Keep the bridge visually clear while its contents follow a real task. The selected object, controls and related values form coherent groups. Use open margins around pixel detail and dense records instead of repeated bordered cards.\r
\r
## Typography\r
\r
Use a confident display voice and precise working text. Suggested pairing: Space Grotesk with IBM Plex Mono; a pixel direction can use Silkscreen for short statements and Instrument Sans for controls. Keep pixel text brief and large enough to read.\r
\r
## Imagery\r
\r
A custom pixel creature, cartridge object or technical pattern can establish personality. Construct the actual interface, diagrams and labels natively; preserve sharp pixel edges without baking text into imagery.\r
\r
## Creative range\r
\r
Pixel Foundry pairs an authored pixel object with clear axis controls; Cartridge Cabinet treats selected items as physical modules with precise labels.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.lg\`, \`rounded.sm\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.md\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A concentrated color field and an overlapping technical surface create a bold transition between expression and useful work`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.lg`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Pixel Grid Illustration`]
      }
    }
  },
  "Soft Bento": {
    content: `Soft Bento\r
\r
# Identity\r
\r
Soft containers and a disciplined grid organize friendly, detailed information. The softness supports the task rather than replacing it.\r
\r
## Composition\r
\r
Vary tile size and density by purpose. Keep related content together, generous gaps around complex groups and comfortable padding inside controls. A timeline, record list or large selected tile is welcome when it improves the workflow.\r
\r
## Typography\r
\r
Give one task or important value stronger scale while surrounding labels stay quiet. Suggested pairing: Bricolage Grotesque with DM Sans and IBM Plex Mono, or Manrope with Karla and Fragment Mono.\r
\r
## Imagery\r
\r
Use native diagrams and realistic controls as primary content. A meaningful object photo or authored illustration may occupy a supporting tile; avoid generic decorative cards.\r
\r
## Creative range\r
\r
A ritual board uses soft editorial modules; a mission board organizes detailed instruments with clear selected and warning states.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.2xl\`, \`rounded.xl\`, \`rounded.full\`, \`rounded.lg\`, \`rounded.none\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Soft containers and a disciplined grid organize friendly, detailed information`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `foreground.inverse`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.lg`, `rounded.xl`, `rounded.2xl`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      }
    }
  },
  "Spatial Plus": {
    content: `Spatial Plus\r
\r
# Identity\r
\r
A small repeated glyph acts as a precise signature beside expressive typography and authored photography.\r
\r
## Composition\r
\r
Use the glyph to mark meaningful locations, transitions or selected context. Broad margins and clear alignments let dense groups breathe. The mark does not need to appear beside every label or dictate the page structure.\r
\r
## Typography\r
\r
Contrast a distinctive display face with practical sans copy. Suggested pairing: Syne with Instrument Sans, or Dela Gothic One with Karla. Keep the glyph small relative to the dominant statement; measurements and controls have a separate readable role.\r
\r
## Imagery\r
\r
Art-direct literal portraits or landscapes with a specific crop and light. The glyph and technical marks remain native; photo treatment is chosen for the subject rather than a mandatory tint.\r
\r
## Creative range\r
\r
A portrait index pairs strong people-led imagery with clear navigation; a field atlas gives location and selected evidence a precise rhythm.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.2xl\`, \`rounded.xl\`, \`rounded.none\`, \`rounded.full\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.md\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A small repeated glyph acts as a precise signature beside expressive typography and authored photography`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.muted`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.xl`, `rounded.2xl`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Editorial Portrait Photography`, `Landscape Photography`]
      }
    }
  },
  "Split Inverse Showcase": {
    content: `Split Inverse Showcase\r
\r
# Identity\r
\r
Contrasting surface regions give the proposition and the demonstrated product distinct responsibilities.\r
\r
## Composition\r
\r
Keep the relationship between statement and product clear without fixing an equal split. The working surface can expand for complex tasks; narrower layouts recompose vertically with the primary action close to its context. Use purposeful contrast and generous outer space.\r
\r
## Typography\r
\r
Let a forceful statement or selected value dominate one region, with a calm functional layer in the other. Suggested pairing: Space Grotesk with Manrope and Fragment Mono, or Barlow Condensed with Instrument Sans.\r
\r
## Imagery\r
\r
Product UI remains native and credible. A physical object or documentary scene can supply context when it explains the product; avoid unrelated image decoration.\r
\r
## Creative range\r
\r
A command desk emphasizes the working surface; a material showcase gives a crafted object equal narrative weight.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.full\`, \`rounded.lg\`, \`rounded.md\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Contrasting surface regions give the proposition and the demonstrated product distinct responsibilities`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.tertiary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `border.subtle`, `accent.primary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.md`, `rounded.lg`, `rounded.full`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: []
      }
    }
  },
  "Swiss Type Atlas": {
    content: `Swiss Type Atlas\r
\r
# Identity\r
\r
Disciplined alignments support oversized grotesque words, offset reading axes and precise civic information.\r
\r
## Composition\r
\r
Begin with the most revealing piece of language or data. A critical percentage can occupy the masthead, with the sample and period directly under it. A specimen may use one oversized glyph with enlarged curve details on the same axis. Keep the grid legible at the next scale down, where labels and values must still pair.\r
\r
## Typography\r
\r
Suggested roles: Schibsted Grotesk for forceful declarations, Public Sans for instructions and Martian Mono for time and identifiers. Optical spacing, weight contrast and clear reading order matter more than rigid equal columns.\r
\r
## Imagery and material\r
\r
Use architectural or documentary crops, native route diagrams or a type-led specimen. Keep information truthful and diagram colors consistently labeled.\r
\r
## Creative range\r
\r
Offset Type Atlas emphasizes stepped type and a contextual interruption; Transit Index emphasizes authoritative schedules and route-like relationships.\r
\r
## Token roles\r
\r
Surfaces distinguish scene, working layer and selected context. Foreground tokens preserve readable primary, supporting and inverse text; the accent marks meaningful actions and selection. Choose shape by material and affordance. Use only subtle or broad diffused elevation. Palette suggestions do not prescribe a hue.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Type and evidence share a grid with room for one optical exception`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Technical Blueprint 2": {
    content: `Technical Blueprint 2\r
\r
# Identity\r
\r
One continuous drafting sheet uses a single chromatic ink, precise mono annotations and shared rules. One oversized working figure breaks the otherwise disciplined type scale.\r
\r
## Composition\r
\r
For web apps, compose the real task as contiguous keyed regions on one full-width sheet. Regions share edges and one ground; thin continuous rules, aligned insets and a segmented title block establish structure. Give the primary supplied value one dominant figure region; other values stay at the utility text scale. Organize navigation, context and controls within the sheet rather than adding a dark sidebar, detached inspector or floating cards. Choose region sizes and content around the task without prescribing a fixed column count or layout.\r
\r
A website can explain the mechanism through a dominant image and integrated statement; a mobile app recomposes the keyed working regions for touch. Native diagrams belong only where the task needs a real relationship or mechanism, and use supplied facts. Do not add apparatus drawings, telemetry or technical decoration merely to fill space.\r
\r
## Typography\r
\r
Suggested families: Rajdhani for expressive display and the primary figure; Share Tech Mono for the utility voice. In web apps, the selected mono caption family supplies all navigation, section headings, body, labels, row values and controls at one readable working size, starting around 16px at a 1440px viewport. Establish supporting hierarchy through placement, rules, ink strength and whitespace. Reserve Rajdhani at its real 700 weight for one oversized supplied figure, starting around 128px; its label and unit remain mono and readable. This app-specific allocation takes precedence over the generic heading and body roles in the preset. Websites may use expressive Rajdhani prose hierarchy; mobile apps preserve the figure-to-utility contrast while recomposing for the smaller surface. Keep natural letter widths and complete words.\r
\r
## Imagery and material\r
\r
The web-app identity comes from native type, functional rules, keyed regions and selection states. No photograph or illustration is needed by default. A required technical relationship remains an editable native diagram; never generate the interface, diagram, labels or controls as an image. For websites, art-directed imagery can explain an actual subject without replacing the native identity.\r
\r
## Creative range\r
\r
A robotics supplier can use an image-led technical narrative; a calibration tool uses a continuous ruled sheet, one exact readout and a practical drawing-style title block. A farm-control workspace gives its current flow a dominant figure and keeps loop context and correction controls in adjacent keyed regions. Preserve the signature while varying the product, content and region proportions.\r
\r
## Token roles\r
\r
For web apps, choose a light ground and one saturated ink for text, rules and controls. Start with a clear blueprint blue; another ink hue should have a deliberate brand reason rather than merely matching the subject matter. Vary ink strength for supporting content, and use inverse ground-colored text on an ink-filled primary action. Only a real supplied alert can justify a separate status hue; keep its label explicit. Use pure white or cool light neutrals, never beige. Every structural and interactive corner is square; there are no shadows, gradients, blur or detached panel fills. Continuous boundaries, spacing and selection markers provide separation. Named palettes are suggestions; color freedom changes the hue while retaining the single-ink relationship.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `One continuous single-ink drafting sheet, uniform mono utility text and one oversized working figure.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Technical Console 1": {
    content: `Technical Console 1\r
\r
# Identity\r
\r
A substantial technical sans and mono annotation layer make an outlined drafting sheet operational.\r
\r
## Composition\r
\r
Choose a quantity the user can affect. Show its location on the object, the control that changes it, and the reading that follows. A pottery profile and its height marker need little chrome. A fleet course may need multiple instruments aligned to time. Spend the signal color on the selected relationship.\r
\r
## Typography\r
\r
Suggested roles: Titillium Web for headings; Titillium Web for body; IBM Plex Mono for captions; Titillium Web for data. For this pairing, start with Titillium Web at its real 700 display weight and Titillium Web at 400 for explanations and controls. IBM Plex Mono at 500 supplies short context; Titillium Web at 600 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Native diagrams, drawing title blocks and precise labels are the primary imagery. A supplied physical detail can support the mechanism. UI fills remain solid; no grain, scan lines or synthetic screen glow.\r
\r
## Creative range\r
\r
An instrumentation company explains a mechanism beside a key/value block; a lab console organizes actual measurements and editing controls within an outlined sheet.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A working measurement visibly responds to the selected object or control`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Technical Dispatch 3": {
    content: `Technical Dispatch 3\r
\r
# Identity\r
\r
A natural-width monospaced family links authoritative statements, documentary records and exact readouts.\r
\r
## Composition\r
\r
Carry a clear character and alignment rhythm through open rows and ruled bands. Scale and weight distinguish the main statement from functional prose. An inverse band can mark a real decision. Recompose narrow screens; never shrink the entire ledger or compress the font to preserve desktop columns.\r
\r
## Typography\r
\r
Suggested roles: Martian Mono for headings; Martian Mono for body; Martian Mono for captions; Martian Mono for data. For this pairing, start with Martian Mono at its real 700 display weight and Martian Mono at 400 for explanations and controls. Martian Mono at 500 supplies short context; Martian Mono at 600 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use documentary activity or a relevant native map when the story needs imagery. Keep literal coordinates, timestamps and measurements tied to supplied data; decorative pseudo-code has no place in the working interface.\r
\r
## Creative range\r
\r
A field-service publication uses documentary bands and dispatch records; a logistics tool uses a readable mono queue with precise selected context.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A natural-width monospaced family links authoritative statements, documentary records and exact readouts.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Technical Phosphor 4": {
    content: `Technical Phosphor 4\r
\r
# Identity\r
\r
Wide constructed display forms and a compact mono layer create a flat instrument surface with deliberate contrast.\r
\r
## Composition\r
\r
Keep the dominant task or readout separate from the smaller explanatory and control layer. Hairlines, an orientation rail and explicit selected context organize the work. A website can show a useful native mechanism at scale; an app remains a practical instrument rather than a decorative sci-fi dashboard.\r
\r
## Typography\r
\r
Suggested roles: Orbitron for headings; Fragment Mono for body; Fragment Mono for captions; Orbitron for data. For this pairing, start with Orbitron at its real 800 display weight and Fragment Mono at 400 for explanations and controls. Fragment Mono at 400 supplies short context; Orbitron at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use native instrument diagrams and matte modular object studies with soft directional light. Any luminous detail has a real signal role; avoid glowing text, ambient neon noise and fake analytical traces.\r
\r
## Creative range\r
\r
An audio-hardware story pairs a geometric statement with a useful instrument view; a mission-control tool uses exact readouts and restrained selection signals.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Wide constructed display forms and a compact mono layer create a flat instrument surface with deliberate contrast.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Technical Terminal 5": {
    content: `Technical Terminal 5\r
\r
# Identity\r
\r
Angular display, precise mono labels and opaque square slabs form a seam-defined engineering surface.\r
\r
## Composition\r
\r
Let a visible backing field separate real task regions. Internal fine rules organize related rows, and a contrasting whole region can identify the current decision. The geometry is square and flat; use content-sized channels rather than locking every product to a fixed pixel seam.\r
\r
## Typography\r
\r
Suggested roles: Goldman for headings; IBM Plex Sans for body; Azeret Mono for captions; Goldman for data. For this pairing, start with Goldman at its real 700 display weight and IBM Plex Sans at 400 for explanations and controls. Azeret Mono at 500 supplies short context; Goldman at 700 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Dotted schematics or native engineering figures provide the signature. Keep components, labels and values truthful and editable. A photographed object can establish the subject without becoming a simulated interface.\r
\r
## Creative range\r
\r
An engineering archive uses dotted figures and angular headings; an equipment console tiles actual controls, selected context and readouts onto a contrasting backing plane.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Angular display, precise mono labels and opaque square slabs form a seam-defined engineering surface.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Visual Cinematic 1": {
    content: `Visual Cinematic 1\r
\r
# Identity\r
\r
Environmental photography, broad heavy capitals and quiet tracked labels create an immersive continuous ground.\r
\r
## Composition\r
\r
Let a literal scene carry scale and story, with a deliberate quiet region for the main statement and action. Use a local photographic scrim only where contrast needs it. Working apps retain clear controls and native rows instead of disguising the workflow as a fullscreen poster.\r
\r
## Typography\r
\r
Suggested roles: Sofia Sans for headings; Sofia Sans for body; Sofia Sans for captions; Sofia Sans for data. For this pairing, start with Sofia Sans at its real 900 display weight and Sofia Sans at 400 for explanations and controls. Sofia Sans at 600 supplies short context; Sofia Sans at 800 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Define environment, viewpoint, time of day, light, materials and atmospheric depth. Film-inspired grading or a purposeful shader may unify the scene while preserving the subject and open shadows. Avoid unrelated stock landscapes and a uniform heavy dark overlay.\r
\r
## Creative range\r
\r
An expedition website anchors enormous type low in an environmental scene; a location app keeps the same photographic ground around clear unboxed task content.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Interface regions remain flat; tone, boundaries and spacing provide separation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Environmental photography, broad heavy capitals and quiet tracked labels create an immersive continuous ground.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      }
    }
  },
  "Visual Editorial 2": {
    content: `Visual Editorial 2\r
\r
# Identity\r
\r
Expressive serif statements and mounted photographic plates create an authored gallery with generous space.\r
\r
## Composition\r
\r
Let a dominant photograph and a complete statement establish the reading order. Align external captions and practical sans-serif controls with the mounts. Deep gutters and fine rules carry structure; a real italic phrase may add emphasis without making every title ornamental.\r
\r
## Typography\r
\r
Suggested roles: Cormorant Infant for headings; Karla for body; Karla for captions; Karla for data. For this pairing, start with Cormorant Infant at its real 700 display weight and Karla at 400 for explanations and controls. Karla at 600 supplies short context; Karla at 500 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Choose a literal editorial subject, precise crop and consistent photographic light. Square mounts use pure white or cool neutral mats, with flat separation or barely perceptible broad diffusion. Avoid beige paper simulation and visible frame shadows.\r
\r
## Creative range\r
\r
A photographic portfolio uses decisive serif statements and mounted plates; an archive app pairs relevant images with clear names, annotations and selection.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Square geometry and quiet shared rules support the material. Depth is optional and uses only subtle or broad softly diffused elevation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Expressive serif statements and mounted photographic plates create an authored gallery with generous space.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Visual Soft 3": {
    content: `Visual Soft 3\r
\r
# Identity\r
\r
An expressive friendly sans, inset photography and generous rounded controls create an inviting visual identity.\r
\r
## Composition\r
\r
Keep the photograph's middle open when placing context near its top and a statement or action near its bottom. Use detached navigation only when its relationship to the task remains clear. Rounded working regions separate through outlines and space, with localized glass limited to image overlays.\r
\r
## Typography\r
\r
Suggested roles: Winky Sans for headings; Winky Sans for body; Winky Sans for captions; Winky Sans for data. For this pairing, start with Winky Sans at its real 700 display weight and Winky Sans at 400 for explanations and controls. Winky Sans at 500 supplies short context; Winky Sans at 600 can promote an actual working answer. Keep natural letter widths and deliberate line breaks. Make the primary statement or working answer unmistakable; explanations and controls stay readable. Expressive or mono annotations remain short when they would slow reading.\r
\r
## Imagery and material\r
\r
Use a bright literal environment with soft natural light and clear material detail. Define quiet regions for native type and controls. Blur only the local glass backing; preserve the image and readable solid working surfaces.\r
\r
## Creative range\r
\r
A playful outdoor service uses a rounded photographic story; a wellbeing or plant-care app balances environmental imagery with explicit controls and readable task hierarchy.\r
\r
## Token roles\r
\r
Surfaces distinguish the ground, working region and selected context. Foreground roles keep primary, supporting and inverse text readable; action and status colors have distinct meanings. Choose final hues for the product; named palettes are optional suggestions. Soft rounded planes and controls support the material. Depth is optional and uses only subtle or broad softly diffused elevation.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `An expressive friendly sans, inset photography and generous rounded controls create an inviting visual identity.`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      data: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.inverse`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `border.subtle`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.none`, `rounded.sm`, `rounded.lg`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.md`]
      }
    }
  },
  "Warm Precision": {
    content: `Warm Precision\r
\r
# Identity\r
\r
Give a familiar subject enough attention for someone to notice a specific truth about it. Pair the exactness of a field note, a measurement or a well-kept record with a human detail visible in the work. Warmth might come from the thumb-worn edge of a tool, the voice of a maker, or a handwritten correction on a proof.\r
\r
## Composition\r
\r
Choose the form in which the evidence is easiest to read. For a repaired jacket, a close crop can make one darn large enough to see how the thread crosses the tear. Set the headline against the seam and attach the material note to the actual stitch. A full garment view further down can show where the repair sits. For a returns desk, the equivalent might be a claim ticket whose dated entries explain why a refund is pending. The document itself can fill the opening.\r
\r
## Typography\r
\r
Give one phrase, object or working value enough scale to lead. Test a large regular-weight face when its letter shapes can carry the headline. Use a heavier or more expressive face when the subject calls for its character. Give small instructions and captions their own readable contrast. Break the phrase where a reader would pause. A long object can sit in that pause or cross a few strokes while the important word stays legible.\r
\r
## Colour and material\r
\r
Sample a quiet ground from the subject, such as the cool grey of a workbench or the blue-black around a lit dial. Reserve the strongest contrast for the feature, state or action a person needs to find. A coloured thread can lead the eye straight to a repair. A puzzle made of coloured pieces can carry that colour across the whole composition. A cast shadow should reveal contact or clearance, and texture should remain visible on the material that produces it.\r
\r
## Interaction and range\r
\r
For a working instrument, align the control, its unit and the object it changes. A tuning mark and its frequency should agree at every shown position. For an inbox, a sentence naming the person waiting for a reply can lead straight to their message. For print, check the relationship on the assembled object. A drawing can cross a box fold while the product name and quantity stay legible on the shelf-facing panel.\r
\r
To improve an ordinary layout, first rewrite the vague line using an available fact and give its evidence space. Add a custom image if it reveals something the words cannot. Take the idea further by letting the trade’s own artifact organize the experience, down to how a visitor compares items or makes a choice.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `A checkable claim meets its subject up close, with tactile detail, readable measurements and a quiet ground`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `foreground.primary`, `foreground.secondary`, `accent.primary`, `border.subtle`]
      }
    }
  },
  "Zigzag Bold Split": {
    content: `Zigzag Bold Split\r
\r
# Identity\r
\r
Heavy condensed type and changing image-to-text relationships create an energetic editorial rhythm.\r
\r
## Composition\r
\r
Reverse emphasis when the story benefits from it, not at every section boundary. Rich diagrams, full-bleed images and detailed content can interrupt the rhythm. Generous gutters and quiet intervals keep the composition legible.\r
\r
## Typography\r
\r
Use a commanding condensed face with restrained working copy. Suggested pairing: Big Shoulders with Instrument Sans, or Oswald with Hanken Grotesk. Keep line breaks intentional and let supporting text retain its natural reading scale.\r
\r
## Imagery\r
\r
Commission specific people, settings and gestures with a consistent photographic language. A strong opening image can fill the viewport; native labels and controls occupy protected quiet areas.\r
\r
## Creative range\r
\r
A culture journal combines candid imagery with assertive declarations; a practical campaign retains detailed choices and a clearly organized action path.\r
\r
## Token roles\r
\r
Use surface tokens for ground and content planes; foreground tokens for readable primary, supporting and inverse text. Accent tokens identify deliberate actions or selected context, and boundaries separate meaningful groups. Named palettes are optional references; choose final colors for the product.\r
\r
Shape vocabulary: \`rounded.sm\`, \`rounded.md\`. Use these to distinguish containers and controls without forcing identical shapes on every element.\r
\r
Elevation vocabulary: \`shadow.sm\`. Use only subtle or broad, softly diffused separation; flat surfaces are welcome.

# Design quality\r
\r
The archetype defines visual identity, not a page template. Compose for the company, content, audience and task; there is no fixed section count, split ratio, card quota or mandatory component inventory. Keep recognizable type, imagery and material choices while inventing useful structures. Where the archetype's examples or suggested fonts don't suit the subject's register, the subject wins.\r
\r
## Editing\r
\r
Treat the archetype as a starting vocabulary. Bring in a second reference when it adds something specific, such as a field guide's way of labelling specimens in a photographic catalogue. Let the references meet in the layout, imagery or interaction. Keep the shared grid and type roles clear enough for the viewer to follow the combination.\r
\r
Keep text sparse and let the visual carry the idea. A claim is best supported by something shown: the object, the result, the working state. Where words are needed, put them right beside what they describe, like a unit beside a reading.\r
\r
Add the detail the viewer came for. A fare comparison needs the differences between tickets. A sign-in screen can be complete with a heading and the promised way in. Give supporting copy a job before making room for it.\r
\r
A flourish can make a brand recognisable or a game feel joyful. Give it room where the audience comes for that experience. On a frequently repeated task, keep the controls easy to find and the result immediately visible.\r
\r
## Hierarchy\r
\r
Make the key statement, selected object or important working value unmistakable through scale, weight, position and contrast. Give supporting copy a quieter readable role and associate labels with values and units. Use deliberate line breaks, optical spacing and actual loaded font styles. Expressive faces belong to display or short annotations; functional text stays clear. Preserve complete words and an unambiguous reading order through overlap and cropping.\r
\r
## Platform and task\r
\r
Choose the opening for the visitor's purpose. An illustrated campaign can give the subject the whole opening, with space for a statement in the composition. A reference site might open at its index. A working tool opens on the task. Carry that choice through the later content and keep navigation recognisable.\r
\r
Mobile apps recompose the real task with safe areas, touch-sized controls, explicit selection, confirmation and next-state feedback. Web apps organize navigation, working surface, controls and selected context around the workflow: a console, editor, map, queue or dashboard should work as that product.\r
\r
Facts the user supplies are fixed. Where the brief supplies none, write specific, plausible sample content that agrees with itself, and say in the summary what was invented. For a real organization with no sourced figure, show an observable capability or a documented process instead of inventing metrics. Build interface text, controls, diagrams and charts as editable native elements, not generated screenshots.\r
\r
## Art direction and materials\r
\r
For each image, define its narrative role, literal subject, viewpoint, light, materials, crop and quiet regions for type, and keep the set in one treatment. When the identity is tactile, lit, glassy or atmospheric, render that material instead of implying it with flat fills: gradients, soft shadows, blur, and \`shader\` fills and effects for grain, glass, glow, halftone and lit surfaces. Dithering, noir, selective color and film-inspired grading are image treatments with a specific purpose. Protect the subject and readable information; effects never stand in for art direction.\r
\r
## Color relationships\r
\r
Honor explicitly selected fonts, shape and elevation presets. Choose final colors for the company, content, imagery and task. Named color palettes and their hex values are optional references, including when supplied by a style preset; freely replace part or all of them for a stronger identity. Only colors directly required by the user or supplied brand guidelines are constraints.\r
\r
Define a dominant ground and distinguish working surfaces through lightness and contrast. Establish readable primary, supporting and inverse text; a recognizable action and selection color; quiet boundaries; and separate, consistently labeled status colors. Decide where chroma belongs and how much area it occupies. Keep these roles coherent across the interface and check contrast on the actual image, translucent surface or fill.\r
\r
Beige, cream, ivory, tan and warm off-white grounds are a reflex, and so is near-black with one bright accent. Use either only when the subject, the request or the brand calls for it, such as paper for a type specimen or a survey sheet; otherwise choose deliberate color, pure white or cool neutrals. Natural material colors in photography are unaffected.\r
\r
Try the ground against the actual subject. A blue-gray field can bring out the warmth in an oak sample, a green-black field can make a pale trace easy to follow, and white can keep unlike product finishes comparable. See how little saturated area the focal point needs while the action stays visible.\r
\r
Choose shadows for the light and material in the scene. Hard sunlight can tie a cutout to its ground. Diffuse light can give a floating control just enough separation to read. Keep shadows consistent with their light source and make interaction states legible.\r
\r
Inspect the actual render at its intended size: hierarchy, font loading, crop, contrast, spacing, clipping, useful actions and state clarity.`,
    description: `Heavy condensed type and changing image-to-text relationships create an energetic editorial rhythm`,
    parameters: {
      headings: {
        source: `fonts`
      },
      body: {
        source: `fonts`
      },
      captions: {
        source: `fonts`
      },
      colorPalette: {
        source: `colors`,
        keys: [`surface.primary`, `surface.secondary`, `surface.tertiary`, `foreground.primary`, `foreground.secondary`, `foreground.inverse`, `accent.primary`, `accent.secondary`]
      },
      roundness: {
        source: `roundness`,
        keys: [`rounded.sm`, `rounded.md`]
      },
      elevation: {
        source: `elevation`,
        keys: [`shadow.sm`]
      },
      decorativeImagery: {
        source: `imagery.decorative`,
        options: [`Candid Lifestyle Photography`]
      }
    }
  }
};

export { designStyles };
