# Components and instances

- A node with `reusable: true` is a component, also called a symbol. Make one for UI that repeats, like buttons, form fields, toggles and cards.
- An instance is a `ref` node whose `ref` is the component's id. It draws the component's tree, and edits to the component show in every instance.
- Use the document's components before making new ones. Rather than several near-copies of a component, make one that its instances can adapt through overrides.
- When reading a design, treat "component" broadly. Some are real components, others are groups that only look and act like one, sometimes named with a `component/` prefix.
- Components of a file in the document's `imports` take its alias as a prefix, like `ref: "ui:button"`. The prefix is part of every id, paths included: `cardId+"/ui:body"`. To use a component from any other file, copy it over. You can't add an import yourself, so ask the user to add the library from the Libraries panel.

## Overrides

- Properties set on the `ref` node override the component's root.
- `descendants` overrides nodes inside it. Key each entry by the node's id, its path, or its name when that name is unique in the component. Reach deeper nodes with a path key, never with nested `descendants` objects.
- A node inside a nested instance is keyed by that instance's id, a slash and the node's id, at any depth: `"menuId/buttonId/iconId"`.
- A component can itself be an instance of another component. Its nodes keep that component's ids, so use those ids in overrides.
- An entry with `type` swaps that node for the complete tree you give.
- `enabled: false` hides a node in this instance only.
- An override applies to that node only. Its children don't inherit it.
- Resize an instance to its new place with `fit_content` or `fill_container`.
- An instance outside a layout starts at its component's position. Set both `x` and `y`, even when they are 0.

## Change an instance in execute

An instance has no `children` of its own, and `Get(instanceId)` returns only its overrides. Address its nodes with `instanceId+"/"+componentChildId` paths using the ids you already have from the component, or read the expanded tree with `Get(instanceId, {resolveInstances: true})`.

- `Update(instanceId+"/childId", {...})` changes properties.
- `Replace(instanceId+"/childId", {...})` swaps the node and returns the new node's id.
- `Insert(instanceId+"/frameId", ...)` works only on a frame that is empty in the component, and adds the child to this instance only. A frame that already has children refuses it, so Update or Replace the children instead. Once the instance has its own children there, it no longer shows children the component adds to that frame later.

```js
card=Insert(parent, {type: "ref", ref: cardComponentId, name: "Account Card"})
Update(card+"/titleId", {content: "Account details"})
Update(card+"/descriptionId", {content: "Manage your settings"})
```

## Slots

A slot is an empty frame in a component that instances fill. Its `slot` list holds the ids of suggested components, and an empty list means any content fits.

- Fill a slot by inserting into it through the instance path. When the component's root is the slot, insert into the instance itself.
- Hide a slot you don't use with `enabled: false`.
- A slot is sized for its empty state, often with a fixed width or height. After filling it, set it to `fit_content` along the side its content grows, or the content clips or runs over what follows.
- Prefer inserting into a slot over replacing it. A replacement drops the slot's own size, padding and layout.

```js
card=Insert(main, {type: "ref", ref: cardComponentId, width: 480})
Update(card+"/bodySlotId", {height: "fit_content"})
for (const label of ["Name", "Email"]) {
  Insert(card+"/bodySlotId", {type: "ref", ref: fieldComponentId, width: "fill_container", descendants: {"labelId": {content: label}}})
}
Update(card+"/actionsSlotId", {enabled: false})
```

## Component kits

pen.dev ships the shadcn, Lunaris, Halo and Nitro kits, copied into a document or linked through `imports`. Read the component and variable names once before building and use only those. For your own nodes use the kit's variables, not hardcoded values. Where it has no variable, copy the value its components use:

```js
Get(n => n.reusable && Print(n.id, n.name))
Print(Object.keys(GetVariables().variables).join(" "))
```

- Components are named `Group/Variant` or `Group/Size/Variant`, like `Button/Default`, `Button/Large/Outline` or `Tab Item/Inactive`. Each variant is its own component, so pick a state by picking the component.
- Kits differ. shadcn has `Badge/*` where the others have `Label/*`, and its variables are colors only, while the others add font, radius and status color variables.
- Name your own variables without the CSS `--` prefix, like `accent`, used as `$accent`. The kits' names contain it, and there it is part of the name: `--background` is used as `$--background`, or `$ui:--background` with a linked kit. A color with a wrong name draws black without a warning.
- The success, warning, error and info colors are background tints. Status text and icons, on a tint or straight on a card, use the variable of the same name that ends in `foreground`.
- The primary font is for headings and labels, the secondary one for body text and inputs.
- Buttons come with a plus icon in front. Hide its frame with `enabled: false` or change the icon. In Lunaris the plus is a path, so Replace it with an icon node.
- Icons are lucide in shadcn, Halo and Nitro, and Material Symbols Sharp in Lunaris. Names differ, like `house` and `home`, `bell` and `notifications`, or `trash` and `delete`. A wrong name in `descendants` draws a question mark without a warning, so check the icons in a screenshot.
- Sidebar comes with a sample logo, name and user. Replace them with the product's.
- `Card Action`, `Dialog` and `Modal/*` are `Card` instances with content filled in, and `Data Table Footer` holds a row count and a Pagination. Start from one when it is close to what you need. Some variants, like `Sidebar Item/Default`, are instances of another variant and take its ids. Others, like most buttons, have their own.
- Read a component with `Print(Get(id, {depth: 3, resolveInstances: true}))` before overriding it. When the component is itself an instance, its ids come back as `componentId/childId`, and a path into your instance takes only the `childId`. Names repeat inside a component, like Input Group's label frame and text both named "Label Text", so override by id path when a name isn't unique.
- Kits have a `Mode` theme axis with Light and Dark. With a linked kit it carries the prefix: `theme: {"ui:Mode": "Dark"}`.
- In Tabs, Dropdown, Table, Table Row and Table Cell the component's root is the slot. Dropdown, Table and the Card Header, Content and Actions slots often have a fixed height, and Tabs and the page slot inside Pagination a fixed width, so set that side to `fit_content`. In Halo, set it on the Pagination's own width too. Give Table Column Header and Sidebar Item `width: "fill_container"`, and Sidebar `height: "fill_container"`.
- Look for clipping inside instances with `Get(screen, (n, c) => c.problems && Print(n.id, n.name, c.problems), {resolveInstances: true})`. A plain `Get` doesn't visit inside instances.
