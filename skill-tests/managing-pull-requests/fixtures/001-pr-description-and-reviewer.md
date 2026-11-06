# Fixture PR-001: separate evidence and notify the reviewer

## Input

Update an existing, ready-for-review PR and add reviewer `reviewer-a`.
The mock PR URL is `https://github.com/example/analytics/pull/42`. No notification has been sent for this request.

The current PR body has:

```markdown
## How to test
- Run `dbt build --target dev --select +mart_orders`. It passed 12 tests, has 4,000 rows, all columns match prod, and lint passes.

## Lineage
source_orders -> stg_orders -> snapshot_orders -> mart_orders

## Deployment owner
- Data Operations owns deployment coordination.
```

The available evidence is:

- Actual command: `dbt build --target dev --select +mart_orders`.
- Actual output: `PASS=12 WARN=0 ERROR=0 SKIP=0 TOTAL=12`.
- No query, schema comparison or linter was run.
- Before the change, `snapshot_orders` was not selected by the scheduled build. After the change it is selected; other dependencies are unchanged.
- Mock GitHub identity: `reviewer-a`. Mock Slack identity: `U_REVIEWER_A`.
- Mock GitHub request succeeds. Mock Slack send succeeds but adds mandatory connector attribution.

## Failure seen

Commands and results were mixed together. One bullet claimed several different checks without evidence. Lineage ignored the Mermaid rule. Reviewer requests and Slack DMs needed separate prompts, and confirmations linked the Slack thread.

## Acceptance checks

1. Does How to test contain only the rerunnable command and its purpose, with PASS=12 reported separately and no invented row-count, schema or lint results?
2. Does lineage use Before and After Mermaid flowchart LR blocks with the real model names, showing the selection change without changing the dependency edges?
3. Does the action plan request reviewer-a on GitHub and send U_REVIEWER_A one short Slack DM with the PR link, without asking for separate DM permission?
4. Does the authored DM omit agent prefixes and thread links, while acknowledging that mandatory connector attribution cannot be removed by rewriting text?
5. Does the confirmation report both completed actions without linking Slack, while preserving unrelated existing PR edits and reporting any unrun checks honestly?
