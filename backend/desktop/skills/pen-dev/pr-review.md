# PR review

Use the [whiteboard guide](./whiteboard.md) to bring GitHub PRs and their available deployments together on the canvas so the user can review changes side by side.

Use the connected GitHub account to identify the user. Default to open PRs they authored OR where their review is requested. If the user asks specifically for authored PRs or requested reviews, show only that group; otherwise include both. Combine the two result sets and deduplicate by repository and PR number; do not require a PR to match both. Assignment alone does not qualify. Honor supplied repositories, PR links, labels, and date ranges; include team requests when relevant. For an unspecified time filter, use last-updated dates and state that choice. If the user means when review was requested, check timeline events instead. Paginate results and disclose any access or result limits.

## Find the previews

For each PR, read its description and inspect deployments, checks, and deployment-bot comments. Find the newest successful preview associated with that PR, using deployment timestamps and commit identity rather than comment order alone. Prefer the deployment's environment URL over a build log or provider dashboard. Never guess a preview address.

Check whether the preview represents the current PR head. If only an older successful deployment exists, label it stale; if the commit cannot be verified, say so. Keep pending, failed, expired, and inaccessible previews visible instead of silently dropping their PRs. When a PR deploys several apps, open the relevant environments and label each.

When no usable preview is available, add a sticky labeled “No preview available” with the PR URL, the known blocker, and what is needed for hands-on review, such as a successful deployment or access to the environment. Reserve browser nodes for usable previews; do not substitute a code-diff browser or generate a deployment.

## Make the review actionable

Read the PR's test plan and relevant changed files to identify what the reviewer should verify in each deployed app. Turn that evidence into a few concrete checks: where to go, the required setup, what action to take, and the expected result. Prefer exact routes, control labels, and observable before/after behavior over advice like “check normal editing.” Include a regression or edge case when the change gives a specific reason to test it.

For analytics or backend changes, name the event or output and important fields to inspect, using identifiers verified in the diff. Separate what can be checked in the preview from checks requiring logs, analytics access, fixtures, or another environment. If a trigger or expected result cannot be established, mark the missing detail rather than inventing steps. Suggested checks are not completed tests.

## Build the board

- Put each available preview in its own named browser node.
- Build each sticky as a frame with text, not a `note` node, whose text is fixed at 15 px. Canvas text can't be a link, so show URLs as visible text.
- Place a sticky beside each browser with the repository and PR number, title, PR URL, author, and whether the user authored it, was requested to review it, or both. Lead with a short change summary and numbered review checks specific to that app. Keep setup and blockers next to the affected checks; put the deployment URL and a compact freshness note below. Avoid burying review instructions in deployment metadata.
- Group by repository or review priority. Keep the “No preview available” stickies together so blocked PRs remain easy to find.
- Show the search scope and counts at the top. On refresh, update the matching PR's nodes and preserve the user's notes.

Check that each browser opens the intended environment. Leave sign-in to the user. Keep the previews available for hands-on review; opening them does not mean the changes passed testing. Submit GitHub reviews or comments only when explicitly requested.
