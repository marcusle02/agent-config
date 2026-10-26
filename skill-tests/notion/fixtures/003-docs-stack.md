# NO-003: Docs Stack on a new project page

## Input

Create a Notion page for a data project investigating a metric anomaly. The work was triggered by a Slack thread. Related material: two earlier Notion investigation pages on the same metric, a Notion glossary page, two dbt models, and a Linear issue.

## Failure seen

- The Docs Stack mixed Notion pages with dbt model names, a Linear issue and the triggering Slack thread.
- It was not in the expected callout format, and the agent listed only the docs it already knew instead of searching Notion first.

## Acceptance checks

- [ ] The agent searched Notion for related docs before writing the Docs Stack
- [ ] The Docs Stack is the first block on the page: a synced block holding a callout with `color="blue_bg"`, a 📌 icon and a "Docs Stack" toggle
- [ ] Every entry is a Notion page mention
- [ ] No dbt models, Linear issues or other non-Notion references are in the Docs Stack
- [ ] The Slack thread is in the Trigger section, not the Docs Stack
