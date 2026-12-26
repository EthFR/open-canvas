# Using the `execute` tool on the pen.dev canvas

- The `execute` tool executes a small javascript snippet to modify the document.

- In case of an error, all modifications and the created globals will be reverted.
- When an `execute` call fails, ALWAYS fix it with the `edits` parameter and the `editId` from the failure message - never resend the snippet. If the patched snippet fails again, keep fixing it with further `edits` under the same `editId`; `find` must then match the snippet as already patched.
- A list of warnings will be returned in the response message. Always Fix them in the next execute call.

- Build repeated UI like nav items, table rows, cards and menus with loops, spreads and helpers, keeping the snippet short.
- Do not include comments in the generated `execute` JavaScript snippet. Keep the input small.

- You MUST set the `name` property with a human readable name on every node and child node you add. This will make the document cleaner and easier to understand. A mapping from names to ids will be returned at the end of each `execute` call so you can reference the created nodes in the next calls.

- When creating style objects that are then spread when creating nodes. Make sure to include `type` in the style object.
- Never set `id` when creating or copying nodes or components. pen.dev will always generate unique random IDs and override the input.

- Always prefer the returned node id in the `ref` property when creating instances.
- `Insert`/`Copy`/`Replace` return plain id strings. To access the children of a newly created node, read its subtree with `Get` first, e.g. `Get(rowId, {depth: 1}).children`.

- Each `execute` is executed in its own scope. Local variables and helper functions are NOT shared between `execute` calls. To persist values between calls, don't use `const` or `let` when declaring variables, use `myNodeId = Insert(...)`.

## `execute` API

Only these functions are supported in `execute`. Use other tools for other operations.

```ts
const document: string; // predefined root of the document; its children are the pages
type Node = Child | Page; // any node in the document

// Mutations
function Insert(parent: string, nodeData: Node): string; // returns the inserted node's id
function Copy(path: string, parent: string, copyNodeData?: Node): string; // returns the copied node's id (descendants get new ids - Get the copy to read them)
function Update(path: string, updateData: Partial<Node>): void;
function Replace(path: string, nodeData: Node): string; // returns the replacement node's id
function Move(path: string, parent: string | undefined, index?: number): void;
function Delete(path: string): void;
function Generate(type: "ai" | "svg", nodeId: string, prompt: string): void; // a new image as the node's fill, or a new drawing as paths in the frame
function Generate(type: "icons", icons: {nodeId: string, subject: string}[], style: string): void; // 1-9 custom icons in one style, each in its own frame
function Generate(type: "stock", nodeId: string, query: string): void; // a stock photo as the node's fill
function Generate(type: "vectorize-image", nodeId: string, imageUrl: string): void; // an existing image traced into paths in the frame
function Generate(type: "remove-background", imageUrl: string): string; // returns the new asset url
function Generate(type: "replace-background", imageUrl: string, prompt: string): string; // returns the new asset url
function SetVariables(variables: Record<string, VariableDefinition>, replace?: boolean): void;

// Reading
function Pages(): { id: string; name: string; isActive: boolean }[]; // the pages in order; isActive marks the one the user sees
function Selection(): { id: string; type: string; name?: string }[]; // the nodes the user has selected, in selection order
function Get(path: string, options?: GetOptions): Node; // one node, children nested
function Get<T>(path: string, visit: Visit<T>, options?: GetOptions): T[]; // visit a subtree
function Get<T>(visit: Visit<T>, options?: GetOptions): T[]; // visit the whole document
function GetVariables(): { variables: Record<string, VariableDefinition>; themes?: Record<string, string[]> };
function FindEmptySpace(nodeId: string, input: { width: number; height: number; direction?: "top" | "right" | "bottom" | "left"; padding?: number }): { x: number; y: number; parentId: string };
function Print(...values: unknown[]): void; // add a line to the execute response: strings raw, other values as JSON, joined with spaces
function TakeScreenshot(nodeIds: string[], detail?: "detail"): void;
function Export(nodeIds: string[], format: "png" | "jpeg" | "webp" | "pdf" | "svg" | "html-tailwind" | "html-css", outputPath: string, options?: ExportOptions): void; // export nodes to image or HTML files
function ReadAsset(path: string): string; // text of a file next to the document, like a shader or a script, or of a `pencil://` url from goodies.md
function WriteAsset(path: string, content: string): void; // create or replace a text file next to the document
function EditAsset(path: string, edits: { find: string; replace: string; all?: boolean }[]): void; // change parts of a text file next to the document

type Visit<T> = (node: Node, ctx: Ctx) => T | undefined; // returning undefined collects nothing for this node

interface ExportOptions {
  scale?: number; // image scale factor, default 2
  quality?: number; // JPEG/WEBP quality 1-100
  includeHtmlScaffold?: boolean; // html: full document scaffold, default true
  includeLayerNames?: boolean; // html: layer names as data attributes, default true
  includeLayerIds?: boolean; // html: layer ids as data attributes, default false
}

interface GetOptions {
  depth?: number; // 0 = the node itself; elided children appear as "..."
  resolveVariables?: boolean; // computed values instead of $variable references
  resolveInstances?: boolean; // expand component instances into full subtrees
  includePathGeometry?: boolean;
}

interface Ctx {
  node: Node; // the visited node (= visit's first argument)
  page: string; // id of the page the node is on
  parentCtx?: Ctx; // parent's context; undefined at the top - follow the chain for ancestors
  depth: number;
  index: number; // position among siblings
  bounds: Rect; // resolved bounds in the parent's coordinate space (same space as node x/y)
  problems?: "partially clipped" | "fully clipped"; // node sticks out of its parent
  skipChildren(): void; // don't descend into this node's children
}
```

### Document structure

- `document` is the root and holds only pages. A page is a node with only a `name` and `children`, and it holds one canvas. A document always has at least one page. A new document has "Page 1" with the id `"page"`.
- A user asking for a page with content on it, like a login page, usually means a page of a website or app: a screen frame on the active page, not a document page. See SKILL.md.
- `Pages()` lists the pages and marks the active page, the one the user sees, with `isActive`. Work on the active page unless the task or context points to another page.
- You can't switch the page the user sees, so tell them which page to open. Deleting the active page shows the one before it. A file opens on its first page.

```js
p=Insert(document,{type:"page",name:"Mobile"})    // the user stays on their page
Update(p,{name:"Mobile screens"})
Move(p,document,0)                                // first; no index puts it last
Copy(p,document,{name:"Mobile screens v2"})       // with its content, goes last
Delete(p)                                         // the last page is replaced by an empty "Page 1"
Move(cardId,p)                                    // move content to another page
```

- `document` only works as the parent in `Insert`, `Move`, and `Copy`, and with a visitor in `Get`.
- Ids are unique across the document. Page and node names can repeat, so use ids. `ctx.page` is the page a visited node is on, and pages are at depth 0 in `Get(visit)`.
- Components work on every page. A copied page's components become instances of the originals, left where the components were. Move components off a page before deleting it, or their instances become plain copies.
- Moved nodes keep their `x`/`y`, so find space on the other page first:

```js
const pos=FindEmptySpace(p,{width:400,height:300,padding:80})
Move(cardId,pos.parentId)
Update(cardId,{x:pos.x,y:pos.y})
```

### Interactions and CSS classes

- The live HTML page preview turns each top-level frame on the active page into an HTML page, named after the frame.
- Add hover effects, transitions, keyframe animations and page links to any node with `metadata`: `Update(id, { metadata: { type: "canvas-css", css: "[data-id=\"abc\"]:hover { transform: scale(1.05); }", class: "oc-hover-lift", goto: "Contact" } })`.
- `metadata.css` is added to the preview as written. Select elements with `[data-name="Name"]`, `[data-id="id"]` or `[data-type="text"]`.
- `metadata.class` picks one built-in animation class: `oc-hover-lift`, `oc-hover-glow`, `oc-press`, `oc-fade-in`, `oc-slide-up`, `oc-pop-in`, `oc-pulse`, `oc-float`, `oc-spin`.
- `metadata.goto` is the name of a top-level frame. Clicking the node in the preview opens that frame's page.
- Read [interactions.md](./interactions.md) for all fields, effects and examples.

### Paths

`Get` arguments are recognized by type, so unused ones are simply omitted: `Get(screen, visit)`, `Get(visit)`, `Get(id, {depth: 1})` all work. There is deliberately no visitor-less whole-document read - it would dump the entire serialized document.

The `path` argument (used by `Get`, `Copy`, `Update`, `Replace`, `Move`, `Delete`) is a node ID, or a slash-separated path to a node inside a component instance. It starts with the instance's ID, and each following ID is a node of the component of the instance before it. Layers in between are not part of the path:

- `cardId/titleId`: `titleId` is in the card's component, at any depth.
- `cardId/toolbarId/iconId`: `iconId` is in the toolbar's component, and `toolbarId` is the toolbar instance inside the card's component.

Prefer using the paths `Get` returns.

Targets - `path` and `Insert`'s `parent` - are always id/path strings: never pass a node object; when holding a node from `Get`, pass its `.id`. Returned ids concatenate directly: `cardId + "/childId"`, `{[metricLabelId]: {...}}`. To operate on a node you only know by name, find it with a visitor. Names aren't unique, and a frame and its text often share one, so check `type` too:

```js
Get(n => n.type === "frame" && n.name === "Primary Button" && Insert(n.id, {type: "text", name: "Button Label", content: "RESERVE NOW", fontFamily: "Inter", fontSize: 13, fill: "#111111"}))
```

### Insert

- Insert a new node at the end of the children array of the specified parent node.
- An insert can only be a single node, if you want to add children to it, use the returned id in the next Insert call.
- When working with components (reusable: true), insert their instances as refs with their properties overridden. Override descendant properties inline with the `descendants` map, or with subsequent Update operations.
- Use the Replace to override children inside a component instance, e.g. `Replace("myInstance/childId",{type:"text",...})`
- To give a component variants (sizes, states, tones), insert a `variants` node: a frame whose `reusable` property declares the axes, e.g. `{type:"variants",reusable:{size:["md","lg"],state:["default","disabled"]}}`. Insert each variant into it as a component whose `reusable` is an axis-to-value object instead of `true`, e.g. `reusable:{size:"lg"}`. An axis a component leaves out matches every value of it, so a component with `reusable:true` inside a `variants` node is a catch-all fallback. A `variants` node must always have at least one variant: insert it and its first variant in the same `execute` call. A call that leaves a `variants` node without variants fails and changes nothing, so delete the whole `variants` node instead of its last variant.
- Insert an instance of a variant with `{type:"ref",ref:variantsId,variant:{size:"lg"}}`. Axes the `variant` leaves out take their first declared value. The instance becomes a copy of the first component, in document order, that matches, or of the first component when none matches. A ref to one of the components inside a `variants` node becomes a ref to the `variants` node with that component's `reusable` object as its `variant`. Give the same parts of different variants the same `name`, so overrides carry over when the variant changes.

### Copy

- Properties in `copyNodeData` customize the copy. Customize its descendants with a `descendants` map in the Copy call itself: the copy's descendants get new ids, so a later `Update` with the original ids changes the original instead.
- `descendants`: Keys may be node IDs/paths or unique descendant names inside the referenced component. If a name matches multiple descendants, use the node ID/path instead.

- Copying a reusable node creates a connected instance (a `ref` node). A node can't be an instance of a node that contains it, so a copy (or a `ref`) placed inside its own component becomes an instance of the nearest component in its chain that doesn't contain it, or an independent copy if there is none. Copying a variant into its own `variants` node creates a new variant: an independent copy with the same `reusable` axis values.
- Copying an instance of a `variants` node keeps it an instance of the `variants` node; pass `variant` in `copyNodeData` to pick another variant for the copy. Copying the `variants` node itself creates an instance of it that shows its default variant (every axis at its first value); pass `variant` to pick another.

### Update

- Update the properties of existing nodes, without listing their children.
- DO NOT use this to update the node's `children`, use Replace function for that.
- This function CANNOT change the `id`, `type` or `ref` properties of any node!
- Switch an instance of a `variants` node to another variant with `Update(instanceId,{variant:{size:"lg"}})`. The `variant` replaces the previous one, so list every axis that shouldn't fall back to its first value. Overrides of descendants carry over to the descendant at the same path in the new variant, or else to its only descendant with the same name. The variant switches first, so `descendants` and other properties in the same `Update` or `Copy` apply to the new variant. An instance of a `variants` node inside another instance switches the same way, with `variant` in its `descendants` entry, e.g. `Update(cardId,{descendants:{"cta":{variant:{size:"lg"}}}})`. It keeps the overrides its component gives it, and later changes to them still show. Paths below a switched instance use the IDs of the new variant.
- A variant that is itself an instance of another `variants` node always shows the variant it picks. To let instances choose it, make the variant a frame that wraps the instance, and switch the wrapped instance through `descendants`.

### Replace

- Replaces a node, x/y included. Use it to swap parts of a component instance.
- The new node keeps the replaced node's id, and descendants keep the ids you pass back, so instances and their overrides stay connected. To change a component, edit what `Get` returned and pass it back, e.g. `const card = Get("card", {includePathGeometry: true}); card.children[0].content = "New"; Replace("card", card)`.
- A `ref` replacement follows the same rule as a copy placed inside its own component (see `Copy`). It can't refer to a component the replace removes (the replaced node or something inside it); that call fails.

### Move

- Without `parent` the node stays under its current parent. Without `index` it goes last.
- A component (or a node containing one) leaves its old place before it lands, as when dragging it: instances whose variant that changes switch first, and lose overrides on nodes they no longer show. `parent` is looked up after that; the move fails if it is gone or can no longer take children.

### Delete

- Cannot delete descendants of component instances - emulate the deletion by overriding the descendant's `enabled` property with `false` instead.

### SetVariables

- Define or update the variables and themes of the .pen file. Read existing variables with `Print(GetVariables())` first.
- `variables`: An object keyed by variable name. Each value MUST be an object with a `type` (`"color"`, `"number"`, or `"string"`) and a `value`. Passing a bare value like `"#A3B59A"` or `16` will fail.
- Variable names are arbitrary strings and MUST NOT begin with a dollar sign. The `$` prefix is only used when referencing a variable from a property (e.g. `fill: "$accent"`).
- `replace` (optional, default `false`): when `false`, whatever you don't pass stays, including a variable's themed values for other themes. A plain value replaces all of a variable's themed values. Pass `true` to completely replace the document's existing variable definitions.
- Don't specify themes separately. If a variable uses theming, theme axes and values that aren't yet present in the document are registered automatically. For themed values, pass an array of `{value, theme}` entries. Give every value of the axis its own entry, the default one first. A value without a theme, also one already in the document, can get dropped once the variable has themed ones.

```js
SetVariables({
  accent: {type:"color",value:"#A3B59A"},
  "spacing-unit": {type:"number",value:16},
  "font-heading": {type:"string",value:"Playfair Display"},
  background: {type:"color",value:[
    {value:"#F8F5F0",theme:{mode:"light"}},
    {value:"#1A1A1A",theme:{mode:"dark"}}
  ]}
})
```

### GetVariables

- Returns the variables and themes currently defined in the .pen file, including changes made earlier in the same `execute` call.
- Use the result to reference existing variables, to avoid overwriting them with `SetVariables`, or to create global CSS rules when generating code from a design.
- Combine with `Print` to read the variables in the tool response: `Print(GetVariables())`.

### Pages

- Returns the pages in order as `{id, name, isActive}`, including pages added earlier in the same call. `isActive` marks the page the user sees: `const page = Pages().find(p => p.isActive)`.

### Selection

- Returns the nodes the user has selected on the current page, in the order they were selected, as `{id, type, name}`. Empty when nothing is selected.
- Start from it when the user refers to "this" or "the selected" design: `for (const {id} of Selection()) Print(Get(id, {depth: 2}))`.

### Get

- Reflects changes made earlier in the same `execute` call, so you can read back what you just created or modified.
- `path` is a node ID or instance path (with `resolveInstances`, expanded node ids are full `instanceId/childId` paths that `Update`/`Replace` accept).
- Without `visit`, the returned node is pure schema data that round-trips straight into `Insert`/`Copy`/`Update`/`Replace`. Pass `{includePathGeometry: true}` when you write it back, or its paths lose their shape. Properties at their default are left out, so a frame without `layout` is horizontal.
- A visitor doesn't go inside instances unless you pass `{resolveInstances: true}`. Pass it when checking `problems` in a design built from components.
- With `visit`, every read node is visited top-down, so `Get(pageId, visit)` visits the page node first. Only an `undefined` return collects nothing - a `false` from a `cond && Update(...)` visitor is collected, which is fine when the result is discarded. Skipped nodes' children are still visited unless you call `ctx.skipChildren()`.
- Use `ctx.bounds`/`ctx.problems` to verify layout instead of guessing; `bounds` compares directly against the node's `x`/`y` and feeds straight into `Update`.
- Use `visit` to `Print` one compact row per node you care about, to apply an operation to every matching node in one pass, or to collect nodes when you need the list itself (sorting, slicing, driving loops).
- Keep visitors compact with single-letter parameter names: `(n, c) => ({id: n.id, name: n.name, w: c.bounds.width})`.
- Don't store large `Get` results in globals; only ids and small values are worth persisting between calls.

```js
pageId = "page"  // the id of the page you work on
Print(Get("Xk9f2", {depth: 3}))  // read a node subtree
Get(pageId, (n, c) => { if (c.depth === 1) { c.skipChildren(); Print(n.id, n.name) } })  // the top-level nodes of a page
Get(n => n.reusable && Print(n.id, n.name))  // list all components
Get(screen, n => n.type === "text" && n.fontSize < 12 && Update(n.id, {fontSize: 12}), {resolveVariables: true})  // query and modify in one pass
Get(screen, (n, c) => Print(n.id, n.name, c.depth, c.bounds.width))  // compact overview of a subtree
Get(screen, (n, c) => c.problems && Print(n.name, "in", c.parentCtx?.node.name, ":", c.problems))  // layout problems check
Get(card, (n, c) => c.parentCtx && Math.abs(c.bounds.x + c.bounds.width / 2 - c.parentCtx.bounds.width / 2) > 1 && Print(n.name, "off-center"))
const texts = Get(screen, n => n.type === "text" ? n : undefined)  // collect only when you need the list (sorting, slicing, driving loops)
```

### Print

- Adds one line to the `execute` response so you can read it after the call completes. Each argument is printed raw if it's a string and as JSON otherwise, joined with spaces. Print only JSON-compatible values.
- Keep responses small: for row-shaped data, print compact positional lines from a `Get` visitor instead of JSON objects - your own `Print` call documents what the columns mean. Reserve JSON for single structured values.
- Values printed by a failed `execute` call are not returned.

### TakeScreenshot

- Renders the given nodes and attaches the screenshots as images to the `execute` response, one per node id. Returns nothing.
- `nodeIds`: the nodes to screenshot; a page screenshots everything on it. An empty page is skipped with a warning.
- The screenshots reflect the changes made earlier in the same `execute` call.
- An overview fits within 400 px on its longest edge. For readable detail, use `TakeScreenshot([frameId], "detail")` on the smallest frame that shows the subject and its neighbours. This captures up to 1440 px on the longest edge.
- Use `Get` with a visitor for resolved bounds and layout problems. Screenshots show what the viewer sees, including image crops, contrast and accidental overlaps. Known image, shader and script errors are reported with the screenshot.
- Screenshots of a failed `execute` call are not returned.

```js
heroId=Insert(screenId,{type:"frame",name:"Hero",layout:"vertical",gap:24,padding:64,width:"fill_container"})
Insert(heroId,{type:"text",name:"Headline",content:"Ship faster.",fontSize:64,fontWeight:"bold",fill:"$text-primary"})
Insert(heroId,{type:"text",name:"Subhead",content:"Design at the speed of thought.",fontSize:20,fill:"$text-secondary"})
TakeScreenshot([heroId])
```

### Export

- Exports nodes to files on disk. A page exports everything on it, and an empty page is skipped with a warning. Returns nothing; the absolute paths of the written files are listed in the response.
- `outputPath`: for image formats a directory - each node is written as `<nodeId>.<ext>`; for HTML formats the path of the output file.
- Image formats (`png`, `jpeg`, `webp`, `pdf`, `svg`): each node is exported as a separate file at 2x scale by default. For `pdf`, all nodes are combined into a single multi-page `export.pdf`. An `svg` keeps shapes and text as vector paths and ignores the scale.
- HTML formats (`html-tailwind`, `html-css`): all nodes are exported into one HTML file. Image assets are referenced with relative paths, never embedded.
- Use Export to deliver final assets or hand a design off to code - not to check your work; verify visuals with `TakeScreenshot` instead.

```js
Export([heroId, pricingId], "png", "./exports")
Export([screenId], "html-tailwind", "./landing.html")
```

### ReadAsset, WriteAsset and EditAsset

- Read and write the text files a document uses: shaders (`.glsl`) and scripts (`.js`). Always use these instead of your own file tools, so the files work wherever the document lives, including cloud documents, which have no folder on disk.
- `path` is relative to the document, the same as a shader `url` or a `scriptUri`: `"shaders/glow.glsl"`. No leading `/`, no `..`, no scheme.
- Text only, at most 1 MB each way: `.glsl`, `.frag`, `.js`, `.mjs`, `.json`, `.svg` and `.txt` files, not in hidden folders. `ReadAsset` fails when the file does not exist.
- `ReadAsset` also reads the ready-made shaders and scripts in [goodies.md](./goodies.md) by their url, like `"pencil://shaders/paper.glsl"` or `"pencil://scripts/contours.js"`. Never set such a url as a fill `url` or a `scriptUri`, since a document needs its own copy: copy the file next to the document with `WriteAsset("shaders/paper.glsl", ReadAsset("pencil://shaders/paper.glsl"))` and use that path.
- To change an existing file, use `EditAsset` with only the parts that change instead of rewriting it with `WriteAsset`. Edits work like `execute`'s `edits`: they apply in order, each `find` must match exactly once unless `all: true`, and nothing is written when one doesn't. Use `WriteAsset` to create a file or replace most of it.
- A write happens at once and is kept when the `execute` call fails or is undone, like `Export`.
- Write the file and set the fill or `scriptUri` that uses it in the same call. A screenshot later in that call shows the file as written.

```js
WriteAsset("shaders/glow.glsl", glowSource)
Update(cardId, {fill: {type: "shader", url: "shaders/glow.glsl"}})

EditAsset("shaders/glow.glsl", [{find: "u_size * 0.5", replace: "u_size * 0.8"}])
```

### Generate

Creates images and vector artwork, and transforms images the document already has. Read [generate.md](./generate.md) before calling it. It covers prompts, how to tell that a result arrived, failed or is waiting, and how to apply a transform.

- New artwork:
  - `"ai"`: an image from a prompt. The default for standalone artwork, illustrations included.
  - `"stock"`: a stock photo, the fallback when `"ai"` did not work.
  - `"svg"`: a drawing with editable paths, like an emblem.
  - `"icons"`: a matching set of icons for subjects the icon libraries don't have.
- An image the document already has:
  - `"remove-background"`: cuts out the subject.
  - `"replace-background"`: keeps the subject and generates new surroundings.
  - `"vectorize-image"`: traces a flat logo or illustration into paths.
- Annotations, diagrams, charts and controls are native shapes and paths, not generated.
- `get_app_state` lists `Generate` under `Capabilities` when it's unavailable. It needs the user to be signed in to pen.dev, and some apps turn it off. When it's unavailable, every `Generate` call fails, so don't call it. Instead, create images with your own tools if you can, save them next to the .pen file and apply them as image fills with a relative url (`./images/hero.png`), and draw vector artwork as `path` nodes. To change an image the document already has (remove or replace its background, vectorize it), edit its file next to the .pen file with your own tools, save the result as a new file and point the fill at it. Otherwise use placeholders, and when `get_app_state` says `Generate` needs the user to sign in, tell them that signing in to pen.dev enables it.
- IMPORTANT: There is NO `image` node type. Images are applied as FILLS to existing nodes; SVGs become paths inside a parent frame.
- `Generate` returns immediately and every type runs in the background, so it never holds up the `execute` call or the rest of your work. Start them early and keep designing while they resolve. The result isn't there yet in the same call or its screenshots, and calling `Generate` again for pending work starts a second generation.

### FindEmptySpace

- Finds an empty `width` x `height` area.
- When placing objects directly on a page and you don't have an exact position, use `FindEmptySpace` at the start of your `execute` to find an empty area for your content. Never overlap top-level objects.
- Don't just pick random coordinates unless you know exact position from the context or the user request.
- `nodeId`: a page searches that page. A top-level node finds space next to it, which chains sequential screens.
- `direction` (optional, default "right"): where to search, one of "top", "right", "bottom", "left".
- `padding` (optional, default 0): minimum distance from other elements.
- Returns `{x, y, parentId}`. Insert or Copy into `parentId` at the returned `x`/`y`.

## Objects

- Only pages, `frame`, `group` and `variants` nodes can have children. Shapes, text, and other nodes cannot.
- Name nodes by their role, and don't give a frame and its text the same name. Use `Morning Section` for the frame and `Morning Label` for its text, not `Morning` for both.

- Properties do not cascade from parents to children. Every node is independent and must have all necessary properties specified. The exception is `theme`, which applies to the whole subtree.
- Exclude default property values unless they are overriding a non-default value inside an instance.

- Size layout-driven nodes with `fit_content` and `fill_container`, not by repeating the parent's or children's pixel size. Give shapes, icons and other nodes that layout and text don't size an explicit `width` and `height`.

- Use `justifyContent: "center"` and `alignItems: "center"` on the parent to center its children both vertically and horizontally.
- For text, follow `textGrowth` rules: do not set `width` or `height` unless `textGrowth` requires them.
- To center wrapping text that is narrower than its parent, set both `textAlign: "center"` on the text and `alignItems: "center"` on the parent.
- Common parts:
  - Fixed-width button: `width` on the frame, `justifyContent` and `alignItems` "center", and an auto label.
  - Rounded card with an edge-to-edge image: `clip: true` on the card, or the card's corners show square.
  - Avatar: an ellipse with an image fill.
  - Items at both ends of a row: `justifyContent: "space_between"`.
  - Darker photo for text on top: a translucent color fill after the image fill.
  - Border inside the box: `strokeAlignment: "inner"`.
  - Divider: a rectangle with `width: "fill_container"`, `height: 1` and a fill.
  - Independent copy of a component: `Insert(parent, {...Get(componentId, {includePathGeometry: true}), reusable: false})`. `Copy` makes an instance. Instances inside it stay linked. Only when the component is itself an instance, add `resolveInstances: true`, which unlinks those too.
- Only use `fixed-width-height` when you need to override the height of the text box. Prefer `fixed-width` with `fill_container` for text that needs to adapt to the parent container size.
- Use a pixel `width` only to cap text at a reading width inside a wider parent.
- Text has no line limit or ellipsis. Shorten long text instead of clipping it.
- Never guess text dimensions, always rely on text wrapping and flexbox layout to size and position text. Any dimension guess for text will result in visual bugs.

- To reference a variable, use a string value with a `$` prefix (`fill: "$primary-color"`, `gap: "$spacing-small"`)
- `fill` can be set on wrapping containers to add a background color, gradient, or an image.
- If a property is not present in the .pen schema, it's not supported. A key the node's type doesn't have, like `margin`, is ignored with a warning, or fails the call when it is inside `children` or `descendants`. Find a different way to achieve the same visual effect.
- Do NOT use: alignItems baseline/stretch, percentage, viewport or calc() sizes, shadow spread. These values are not supported and will cause an error. For proportional sizes the layout can't give, compute pixel values.

## Flexbox Layout

- `layout` and `padding` is only accessible on `frame` type. Do NOT set `layout` and `padding` on other types of nodes.
- Use flexbox layout for interface and page structure. `layout: "none"` is for drawings, diagrams and compositions whose parts overlap or sit at computed positions.
- Set x/y on a child only when the parent has layout "none" or the child has layoutPosition "absolute".
- To align and distribute objects within a container with flexbox, wrap them in a parent object that has a `layout` property.
- To offset an individual child in flexbox, wrap it in a flexbox frame with padding.
- For a row of cards with aligned actions, lay out the real text at its final width first. Use `Get` to measure the tallest card, give the row that height (plus its vertical padding), then set the cards to `height: "fill_container"`. Recheck the row when copy changes.
- To pin a footer, like a button, to the bottom of a fixed-height frame, wrap everything above it in one frame with `height: "fill_container"`. Don't use `justifyContent: "space_between"` for this.
- Flexbox layout is single-axis only with no item wrapping. For grid-like layouts, manually create separate row frames.

**Antipattern**
```js
// WRONG: percentage values are not supported
Insert(parent,{type:"frame",width:"100%",height:`${100/count}%`})

// WRONG: padding on text is not supported, use a wrapping frame instead
Insert(parent,{type:"text",content:"text",fontSize:12,padding:12})

// WRONG: Collapses to 0 width. Parent defaults to fit_content. Child tries to fill it.
badParentId = Insert(screen, {type: "frame", layout: "vertical"});
Insert(badParentId, {type: "text", textGrowth: "fixed-width", width: "fill_container", content: "..."});
```

### Text Sizing

Text sizing depends on whether the parent or the text content controls the size.

**Parent defines size** - parent must have flexbox layout and determines the size. Use `textGrowth:"fixed-width"` + `fill_container` (headings, descriptions, paragraphs):

```js
sectionId=Insert(parent,{type:"frame",name:"Header",layout:"vertical",width:400,gap:12,x:200,y:200})
Insert(sectionId,{type:"text",name:"Title",textGrowth:"fixed-width",width:"fill_container",fontFamily:"Inter",content:"Dashboard",fontSize:24,fill:"$text-primary"})
Insert(sectionId,{type:"text",name:"Subtitle",textGrowth:"fixed-width",width:"fill_container",fontFamily:"Inter",content:"Manage your account settings",fontSize:14,fill:"$text-secondary"})
```

**Text defines size** - default `auto`, no width/height (button labels, tags, badges):

```js
btnId=Insert(parent,{type:"frame",name:"Button",padding:12,gap:8})
Insert(btnId,{type:"text",name:"Label",fontFamily:"Inter",content:"Submit",fontSize:14,fill:"$text-primary"})
```

**Antipattern** - using pixel dimensions when layout can handle it:

```js
containerId=Insert(parent,{type:"frame",name:"Button",width:200,height:100,padding:12})
// WRONG: hardcodes the parent's width, use fill_container instead
Insert(containerId,{type:"text",content:"abc",textGrowth:"fixed-width",width:200,fontSize:14})
// WRONG: missing textGrowth after specifying width
Insert(containerId,{type:"text",content:"abc",width:100,fontSize:14})
```

## Using placeholders

- Any new, copied, or modified root frame MUST have `placeholder: true` for the entire duration of the work on it.
- Once you start working inside a placeholder node, finish it before unsetting the flag.
- Set `placeholder: false` once the frame is done and its checks show no problems. Don't wait until all screens are finished.

## SVG Path

- Always set an explicit `viewBox` on a path, so its raw coordinates stretch onto the node's box and `x`/`y`/`width`/`height` place it.
- Write path geometry yourself for computed lines, simple outlines and constructed marks. A picture of something comes from `Generate("svg")` - see [generate.md](./generate.md).

## Scripts and shaders

When a material, moving surface or computed drawing carries the idea, [goodies.md](./goodies.md) has ready-made shaders and scripts. Copy the asset next to the document with `ReadAsset` and `WriteAsset`. Write your own when the drawing needs different behaviour.

### What they are good for

**A `shader` fill makes a ground or a material.** It computes every pixel of the node's shape.
- Grounds with life in them: a slow noise field, aurora, haze, a sky, water, film grain over a colour.
- Materials: paper or ceramic grain, brushed metal, glaze, felt, frosted or ribbed glass, a halftone or risograph screen.
- Lit shapes: `@sdf` gives the distance to the shape's edge and its direction, which is enough for a bevel, an emboss, an inner glow or a soft highlight. That is how a knob, a key or a moulded panel looks pressed from one material.
- Data and signal: a waveform, a spectrum, a heat field, contour bands or a radar sweep drawn straight from uniforms.

**A `shader` fill stacked above image fills treats the image.** Sample `pencil:object` and it holds the fills below, so one shader gives every photograph in a design the same duotone, dither, halftone, tint or grain. That is the cheapest way to make photographs from different sources read as one set.

**A `shader` effect bends what is already drawn.** It post-processes a node with its children.
- Glass, lenses and liquid over real content: refract `pencil:background`.
- Glow and bloom, chromatic fringes, scanlines, pixelation, a ripple or a heat shimmer, a paper-print misregistration.
- One grade over a group of images, so they share a look.

**A `script` node draws by rule.** It returns nodes from code, sized to the node, with inputs the user can change afterwards.
- Quantity: dot grids, star fields, confetti, rain, a wall of tiles. `Math.random()` is deterministic, so the result is stable.
- Constructed drawings: contour maps, tick scales and dials, waveforms, grids of isometric blocks, a seating plan, a calendar, a circuit.
- Charts and diagrams that follow their inputs.
- Draw directly with `execute` instead when the result is a few shapes, or content the user will edit by hand (labels, UI, copy).
- A script draws patterns and measurements, not pictures. A recognisable subject (a machine, a building, a skyline, a plant, a figure, a landscape) built from generated shapes looks crude at any count. Generate it as an SVG or an image (see [generate.md](./generate.md)) and let a script or shader supply its pattern, ground or material.

Motion: `@time` animates a shader on the canvas and `@mouse` makes it react to the pointer. Screenshots and exports show one frame, so compose for the still and treat motion as a bonus, unless the request asks for motion.

Keep reading text out of it. Body copy, labels and controls stay crisp on a calm area; don't put a distorting effect on them, and check contrast on the rendered result.

Both live in text files next to the document: a `.js` file referenced by a script node's `scriptUri`, a `.glsl` file referenced by a shader's `url`, both as relative paths. Write the file first with `WriteAsset` and use it in the same `execute` call. A shader that fails to compile draws a placeholder, and its error comes back with the next screenshot of the node: fix the file with `EditAsset`. Reuse one shader with different `uniforms` rather than writing variants.

### Script nodes

- Every script must start with `/** @schema <version> */`, using the `version` from pen-schema.md. Missing this tag is an error, and an older version runs the output through the old format.
- Scripts receive a `pencil` object: `pencil.width`, `pencil.height`, `pencil.input.<name>`.
- Scripts must return an array of node objects following the `.pen` schema.
- Declare inputs as `@input name: type [= default]`. Available types: `number`, `string`, `boolean`, `color`, `ref`, `enum`.
- Math.random() is deterministic in scripts and can be safely used for procedural generation.

```js
/**
 * @schema 2.28
 * @input rows: number = 3
 * @input gap: number = 4
 * @input color: color = #3B82F6
 * @input label: string = "Hello"
 * @input filled: boolean = true
 * @input layout: enum("grid", "stack", "scatter") = "grid"
 * @input target: ref
 */
const rows = Math.max(1, Math.floor(pencil.input.rows));
const cellH = (pencil.height - pencil.input.gap * (rows - 1)) / rows;

const nodes = [];
for (let r = 0; r < rows; r++) {
  nodes.push({
    type: "rectangle",
    name: "Bar " + (r + 1),
    x: 0,
    y: r * (cellH + pencil.input.gap),
    width: pencil.width,
    height: cellH * Math.random(),
    fill: pencil.input.color,
  });
}

return nodes;
```

### Shader fills

- Shaders are WebGL 1.0 fragment shaders (#version 100), with one addition: textureSize(sampler, lod) is available for aspect-correct texturing.
- Supported uniform types:
  - float, int: as numbers
  - vec2/3/4, ivec2/3/4: as arrays of numbers or "#RRGGBB" strings for colors
  - sampler2D: as image URL strings (loaded as with UNPACK_FLIP_Y_WEBGL, so `texture2D(tex, gl_FragCoord.xy / resolution)` shows the image upright), or one of these special URLs:
    - "pencil:object": the node's own rendering below the shader, over transparent: in a fill the fills under it (plus the node's effects drawn before fills, like shadows), in a stroke additionally all fills, in an effect the whole node with its children and other effects, but only the shader effects listed before this one. Texels are premultiplied by alpha, like gl_FragColor; outside the node it is transparent.
    - "pencil:background": the content rendered behind the node, with nothing of the node itself. Outside the node it mirrors. Offset/distort the sampling coordinate for refraction-like effects. Ideal for glass/frosted/refraction/magnifier effects. Prefer "pencil:background" over faking the background.
- Uniforms can be annotated with special comments:
  - @color: marks vec3 or vec4 uniforms to use color picker controls.
  - @default: sets the default value for the uniform.
  - @resolution: set to the resolution of the output. e.g. can be used to normalize gl_FragCoord.
  - @mouse: set to the mouse position in the same space as gl_FragCoord. For interactive effects.
  - @time: set to the elapsed time in seconds. For animations.
  - @content: a sampler2D bound to `pencil:object` without setting the uniform.
  - @backdrop: a sampler2D bound to `pencil:background` without setting the uniform.
  - @sdf: a sampler2D set to an SDF texture of the node's shape (in a shader effect: of the rendered content). The r channel holds the signed distance in @resolution units (positive = inside). The gb channels hold the gradient of the distance field (direction of increasing distance), in texel space. Use gb instead of numerically differentiating the r channel!
  - @mipmap: the texture will be mipmapped. Off by default. Turn it on when the sample coordinate varies smoothly (glass, refraction, blur); keep it off when it jumps between neighboring pixels (pixelation, mosaics, high-frequency turbulence).
  - @min/@max: set the range of a uniform for better UI controls. Only applies to number uniforms.
  - @range <min>, <max>: shorthand for @min and @max on the same line. Shows a slider in the UI.
  - @label <text>: sets the uniform's display name in the UI. Always set the label.

```glsl
/** @resolution */
uniform vec2 u_resolution;

/**
 * @label Size
 * @default 32
 */
uniform float u_size;

/**
 * @label Primary Color
 * @color
 * @default #ffffff
 */
uniform vec3 u_color1;

/**
 * @label Secondary Color
 * @color
 * @default #000000
 */
uniform vec3 u_color2;

void main() {
  vec2 cell = floor(gl_FragCoord.xy / u_size);
  float check = mod(cell.x + cell.y, 2.0);
  vec3 color = mix(u_color1, u_color2, check);
  gl_FragColor = vec4(color, 1.0);
}
```

A fill list is drawn in order, so a shader after an image fill can re-ink it:

```glsl
/** @resolution */
uniform vec2 u_resolution;

/** @label Image */
uniform sampler2D u_image;

/**
 * @label Shadows
 * @color
 * @default #10243f
 */
uniform vec3 u_dark;

/**
 * @label Highlights
 * @color
 * @default #f4e9d8
 */
uniform vec3 u_light;

void main() {
  vec4 src = texture2D(u_image, gl_FragCoord.xy / u_resolution);
  float l = dot(src.rgb, vec3(0.299, 0.587, 0.114));
  gl_FragColor = vec4(mix(u_dark, u_light, l), 1.0) * src.a;
}
```

```json
{ "fill": [{ "type": "image", "url": "./team.jpg" }, { "type": "shader", "url": "shaders/duotone.glsl", "uniforms": { "u_image": "pencil:object" } }] }
```

### Glass effect

`effect: { type: "glass", refraction: 60, depth: 20, blur: 2.4 }` is the liquid glass of iOS and macOS: what's behind the node bends near its edges and the rim catches the light. Use it instead of writing a glass shader.

Use less `depth` on thin shapes and text.

### Shader effects

A `shader` effect (`effect: { type: "shader", url, uniforms }`) post-processes the node: the node, its children and its other effects are rendered into the `pencil:object` texture, and the shader's output is drawn in place of the node. Use it for distortion, pixelation, color grading, glitch and similar effects on existing content. Use a shader fill when the shader generates the image itself. `pencil:object` and `pencil:background` mean the same in fills and effects, so a shader written for one works as the other; a `pencil:background` shader (glass, ripple, ...) refracts what is behind the node either way.

- `@resolution` and `gl_FragCoord` are the same as for a fill: the node's size and the node's own coordinates. The shader is run over the node's visual bounds (strokes, shadows, blur, unclipped children included), so there `gl_FragCoord` goes outside `0..@resolution`, and `pencil:object`, `@sdf` and `pencil:background` cover those bounds too: uv outside `0..1` samples them.
- Multiple shader effects are chained in list order: each one's `pencil:object` is the output of the previous one.
- `@sdf` is the SDF of the content's alpha channel (edge at 50% alpha), so shadows, blurs and earlier shader effects on the node move the edge.
- `pencil:object` is rendered over transparent, so blend modes inside the node only blend with the node's own content below them. A blend mode that reaches the bottom of the node (nothing opaque under it) blends with the scene when drawn normally, but not inside `pencil:object`.
- Combine `pencil:object` and `pencil:background`: distort the shape with `pencil:object` and refract `pencil:background` through the result for a glass effect on a distorted node.

```glsl
/** @resolution */
uniform vec2 u_resolution;

/** @label Content */
uniform sampler2D u_content;

/**
 * @label Pixel Size
 * @default 8
 * @range 1, 64
 */
uniform float u_pixelSize;

void main() {
  vec2 cell = (floor(gl_FragCoord.xy / u_pixelSize) + 0.5) * u_pixelSize;
  gl_FragColor = texture2D(u_content, cell / u_resolution);
}
```

```json
{ "type": "shader", "url": "pixelate.glsl", "uniforms": { "u_content": "pencil:object" } }
```

## Verifying

As each part takes shape, use `Get` to check bounds and clipping. For a computed drawing, reserve space around labels when placing points and lines. Stagger crowded labels or keep the ones needed to read the result.

1. **Overview.** Screenshot the completed page or set of screens. Is the requested thing visibly there and in the right state? Can you see what makes this direction particular to the subject? If only the words or colours distinguish it, revisit the focal composition. Check the balance of words and visuals in both directions. Where copy crowds out the visual or repeats what it shows, cut or merge it. Where a section holds little more than a heading and a picture, or a screen has large areas with nothing to read or inspect, it looks like a wireframe: add the specific content a finished version would carry, such as details, figures, secondary items and real records. On a long page, compare the opening with a later evidence or action section in one call using `TakeScreenshot([openingId, laterId], "detail")`. If the later section could switch subjects by changing its labels, build it around something the reader can inspect or use.
2. **Detail.** Once imagery has arrived, screenshot the smallest frame that shows it in context. Check that the asset depicts what the copy claims, the crop works, and the same subject stays recognisable across views. Inspect small labels, selected controls and heavy lettering at readable detail. Look for a clipped final digit, type lost against a selected fill, or letters touching. For a row intended to align, compare the rendered bottoms and action positions after the text wraps. Follow each number or annotation back to the object, record or state it describes; if it has nothing to point at, remove it or show the evidence visually rather than explaining it. Check a cutout on its intended background, including gaps inside the silhouette. Check that each highlight or leader line points to the right detail at this size. Look for space that reads as empty: a drawing floating in a container much larger than itself, a card taller than its content, a band of unused space under a row.
3. **Repair.** For a product screen, follow one intended task through the depicted controls and states. Can someone find the action and tell what happened using only what's on the canvas? Repair defects you found in the overview or detail, including clipped labels or gaps that break up related content. Match dates, totals and names across views, and check unit conversions and the range behind a ruler. A static mockup of an interaction shows the change its control promises. Screenshot the changed frame to check the repair. For a small edit, check the edited area.

## Examples

Create the reusable `Metric` component (a vertical frame with a label and a value text), capturing the returned ids:

```js
pageId="page"
const pos=FindEmptySpace(pageId, {width:240,height:96,direction:"top", padding:80})
metricCardId=Insert(pos.parentId,{type:"frame",name:"Metric",x:pos.x,y:pos.y,reusable:true,layout:"vertical",gap:4,placeholder:true})
metricLabelId=Insert(metricCardId,{type:"text",name:"Label",fontFamily:"Inter",fontSize:13,fill:"$text-secondary",content:"Label"})
metricValueId=Insert(metricCardId,{type:"text",name:"Value",fontFamily:"Inter",fontSize:28,fill:"$text-primary",content:"0"})
Update(metricCardId,{placeholder:false})
```

Insert a screen at the page root and fill it with a loop:

```js
const pos=FindEmptySpace(pageId, {width:1440,height:1024,padding:80})
screenId=Insert(pos.parentId,{type:"frame",name:"Landing Page",x:pos.x,y:pos.y,layout:"vertical",width:1440,padding:40,gap:24,clip:true,placeholder:true})

const navItem={type:"text",fontFamily:"Inter",fontSize:14,fill:"$text-secondary"}
navId=Insert(screenId,{type:"frame",name:"Nav",gap:32,alignItems:"center",width:"fill_container"})
for (const label of ["Home","Our Story","Visit","Journal"]) {
  Insert(navId,{...navItem,name:label,content:label})
}
```

Instantiate the component in a loop (even in the same `execute`), keyed by the captured `metricLabelId`/`metricValueId` ids:

```js
rowId=Insert(screenId,{type:"frame",name:"Metrics",gap:16,width:"fill_container"})
for (const [label,value] of [["Orders","1,284"],["Revenue","$48.2K"],["Customers","9,431"]]) {
  Insert(rowId,{type:"ref",ref:metricCardId,name:label,width:"fill_container",descendants:{[metricLabelId]:{content:label},[metricValueId]:{content:value}}})
}

Update(screenId,{placeholder:false})
```

Copy an existing screen, customize its descendants in the same `Copy` call, and delete a node:

```js
const pos=FindEmptySpace(pageId, {width:1440,height:1024,padding:80})
dashboardV2Id=Copy("Xk9f2",pos.parentId,{name:"Dashboard V2",x:pos.x,y:pos.y,placeholder:true,descendants:{"Jd6Ru":{fill:"#0F172A"},"Pc2Ny/Gh9Kf":{content:"Reports"}}})
Update(dashboardV2Id,{placeholder:false})

Delete("Vn4kP")
```

Define the design tokens first, then reference them with `$` when building. Themed values are passed as `{value, theme}` arrays (the `dark` axis value is registered on the fly), so `$bg`/`$text-primary` references resolve per theme automatically:

```js
SetVariables({
  "bg":{type:"color",value:[
    {value:"#FAFAF7",theme:{mode:"light"}},
    {value:"#141414",theme:{mode:"dark"}}
  ]},
  "text-primary":{type:"color",value:[
    {value:"#1A1A1A",theme:{mode:"light"}},
    {value:"#F5F5F5",theme:{mode:"dark"}}
  ]},
  "font-body":{type:"string",value:"Inter"},
  "gap-md":{type:"number",value:16}
})

const pos=FindEmptySpace(pageId,{width:320,height:120,padding:80})
cardId=Insert(pos.parentId,{type:"frame",name:"Card",layout:"vertical",fill:"$bg",padding:"$gap-md",gap:"$gap-md",x:pos.x,y:pos.y})
Insert(cardId,{type:"text",name:"Title",fontFamily:"$font-body",fontSize:20,fill:"$text-primary",content:"Tokens applied"})
```
