# Table

Use these rules only when the document or design system has no Table component or table frame.

- A table is Table (frame) → Row (frame) → Cell (frame) → content. The content is text, a label, a button or a component instance. Never put it straight in the row:

```js
// WRONG: no cell frame around the content
tableRowId=Insert("kdl58",{type:"frame",layout:"horizontal"})
Insert(tableRowId,{type:"text",content:"John Doe"})
Insert(tableRowId,{type:"text",content:"joe.doe@example.com"})
```

- When converting a wide multi-column table to mobile, use cards instead of a table unless the user asks otherwise.

## Table Hierarchy
```
Table (frame, vertical layout)
├── Header Row (frame, horizontal, width: fill_container, height: fixed)
│   ├── Cell (frame, width: fixed, height: fill_container, alignItems: center)
│   │   └── Text (text, bold, textGrowth: fixed-width, width: fill_container)
│   └── ...
├── Data Row (frame, horizontal, width: fill_container, height: fixed)
│   ├── Cell (frame, width: fixed, height: fill_container, alignItems: center)
│   │   └── Text (text, textGrowth: fixed-width, width: fill_container)
│   └── ...
└── ...
```

- Give every row a pixel `height`. Its cells use `fill_container`, so a `fit_content` row collapses.
- A `fixed-width` text without `width: "fill_container"` is 0 px wide. Without `alignItems: "center"` on the cell, the text sits at the top of the row.
- To right-align a numeric column, set `justifyContent: "end"` on its cells and keep their text `auto` width.
- If the user does not specify data, generate **dummy placeholder values** for each cell.
