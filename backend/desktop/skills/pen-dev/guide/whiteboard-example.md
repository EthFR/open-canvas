# Worked example: choose an issue tracker

A team of 30 wants GitHub integration, prefers SSO, and has a budget of €400 per month. Compare Linear, Jira, and Shortcut. Use the same customer task for all three, such as linking a pull request to an issue. Use pricing pages for costs and documentation for the workflow.

## Pick the direction, then lay it out on the canvas

The subject is developer tooling and the answer is a pick, so the look is a dark ticket wall: an ink ground, one signal green for the verdict, a grotesque for headlines, and a mono face for labels. Each tracker gets a tint. These choices belong to this question; another subject starts from a different palette, typeface, and arrangement.

Nothing shares one big frame. The decision and a generated hero image open the composition at the left. The trackers step away to the right, each a ticket frame above a free-standing browser, staggered so the row reads as a path rather than a grid.

```js
pageId = Pages().find(p => p.isActive).id
theme = {ground: "#0E1116", ink: "#F2F4F7", muted: "#8B95A5", accent: "#3DDC97", display: "Space Grotesk", mono: "IBM Plex Mono"}
const sites = [["Linear", "https://linear.app/pricing", "#7C86E8"], ["Jira", "https://www.atlassian.com/software/jira/pricing", "#4C9AFF"], ["Shortcut", "https://www.shortcut.com/pricing", "#F5B544"]]
const pos = FindEmptySpace(pageId, {width: 3760 + sites.length * 1240, height: 2200 + sites.length * 160, padding: 200})
decisionId = Insert(pos.parentId, {type: "frame", name: "Decision", x: pos.x, y: pos.y, width: 2400, height: 1400, layout: "vertical", justifyContent: "end", gap: 48, padding: 120, cornerRadius: 48, fill: theme.ground, placeholder: true})
Insert(decisionId, {type: "text", name: "Brief", content: "30 SEATS · €400 / MONTH · GITHUB REQUIRED · SSO PREFERRED", fontFamily: theme.mono, fontSize: 32, letterSpacing: 2, fill: theme.accent})
questionId = Insert(decisionId, {type: "text", name: "Question", content: "Which tracker fits the team?", width: "fill_container", textGrowth: "fixed-width", fontFamily: theme.display, fontSize: 200, fontWeight: "700", lineHeight: 1, fill: theme.ink})
answerId = Insert(decisionId, {type: "text", name: "Answer so far", content: "Checking prices and SSO for 30 seats.", width: "fill_container", textGrowth: "fixed-width", fontFamily: theme.display, fontSize: 64, fill: theme.muted})
heroId = Insert(pos.parentId, {type: "frame", name: "Hero", x: pos.x + 2480, y: pos.y, width: 1000, height: 1400, cornerRadius: 48, placeholder: true})
Generate("ai", heroId, "Wall of paper tickets pinned in neat rows, one glowing signal green, dark ink background #0E1116, moody studio light, shallow depth of field")
ticketIds = []
browserIds = []
for (const [i, [name, url, tint]] of sites.entries()) {
  const x = pos.x + 3760 + i * 1240
  const y = pos.y + i * 160
  const ticketId = Insert(pos.parentId, {type: "frame", name: `${name} ticket`, x, y, width: 1000, height: 640, layout: "vertical", gap: 16, padding: 48, cornerRadius: 24, fill: theme.ground, stroke: tint, strokeWidth: {top: 16}, placeholder: true})
  Insert(ticketId, {type: "text", name: "Name", content: name, fontFamily: theme.display, fontSize: 96, fontWeight: "700", fill: theme.ink})
  ticketIds.push(ticketId)
  browserIds.push(Insert(pos.parentId, {type: "browser", name, url, x, y: y + 680, width: 1000, height: 1400, cornerRadius: 24}))
}
```

Once the pages load, replace the starting tints with each tracker's own brand color where it is distinct enough.

## Inspect one plan at a time

Use `browser` to inspect a plan card and identify its selector. In a `cdp` call with `Runtime.evaluate` and `returnByValue: true`, adapt this expression to the actual page. Read the card's wording and any footnotes before interpreting entitlement.

```js
[...document.querySelectorAll("SELECTOR_FOR_PLAN_CARD")].map(card => {
  const lines = card.innerText.split("\n").map(line => line.trim()).filter(Boolean)
  return {
    plan: card.querySelector("h2, h3")?.innerText,
    priceEvidence: lines.filter(line => /[€$£]|contact sales/i.test(line)),
    ssoEvidence: lines.filter(line => /\b(?:SSO|SAML)\b|single[ -]sign[ -]on/i.test(line)),
  }
})
```

If the SSO evidence is empty, write **Unknown from this page** and check the plan comparison or docs if it matters to the decision. Record “excluded” only for an explicit exclusion. “SSO add-on” needs an add-on price or a cost caveat.

Add each verified finding to its ticket: the price for 30 seats at 96 px, then a one-sentence conclusion at 40 px. Add a source line at 24 px in the mono face with the browser name, the URL you actually inspected as visible text, and the observation date. Give both `width: "fill_container"` and `textGrowth: "fixed-width"`, since fixed-width text without a width is 0 wide. Show an estimate or an unknown in the muted color.

When the evidence supports a pick, make it readable zoomed out: put the supported finding in `answerId` in the accent color with its trade-off and the uncertainty that could reverse it, and move the winning ticket and browser next to the decision. Compare costs on the same billing basis and currency. Stop there: the reader asked for a pick, so a feature matrix or a fourth tracker needs a reason. Check zoomed out and at one ticket, then clear the placeholders.

If the team grows to 45, inspect the same nodes. Recheck seat tiers and minimums, recalculate the affected totals, and update the comparison and `answerId` in place. Keep the workflow evidence and the team's annotations.
