# Friction log

One line per time an agent did something I didn't want. Review weekly; turn repeated items into a rule in `CLAUDE.md` or a skill, then mark them with the PR/commit that fixed them.

| Date | What happened | Category | Fixed by |
| --- | --- | --- | --- |
| 2026-12-17 | Global rules and skills kept structure the "Unhobbling agent harnesses" article (claude.dev, 8 Dec 2026) calls anti-patterns: proactive delegation that repeated the parent's reads, a no-comments rule fixed in advance with a mandatory subagent pass on every diff, and a "Claims and decisions" section written even when empty | unhobble | this PR |
| 2026-11-06 | PR instructions mixed commands with bundled results and skipped Mermaid; reviewer requests needed GitHub plus a one-line Slack DM, and the first fix put PR-specific rules in AGENTS.md instead of a dedicated PR skill | wrong-scope | this PR |
| 2026-11-05 | dbt model changes were reported done without checking for missing or newly null columns versus the prior prod version, and without linting the changed models | verification | this PR |
| 2026-11-05 | Lineage and before/after model flow in a doc and a Notion page were drawn as ASCII arrows in a plain code block; Marcus wants Mermaid diagrams | writing | this PR |
| 2026-11-03 | Investigation and backfill-plan docs gave evidence as long sentences without the SQL behind each number or step; Marcus wants evidence tables, a "Query" toggle per query and short bullets | missing-evidence | this PR |
| 2026-10-27 | Changelog line lacked the Linear issue; drafted review replies explained the fix at length instead of linking the commit | writing | this PR |
| 2026-10-27 | After data queries, the agent's reply omitted the SQL it ran; Marcus had to ask "list sql queries used" every time | missing-evidence | this PR |
| 2026-10-27 | Agent derived a one-off-invoice rule from 10 labelled examples ("your examples gave 8 one-offs and 2 regular invoices") and applied it to the whole invoice table instead of starting from how the source system creates invoices | sample-generalisation | this PR |
| 2026-10-26 | HubSpot migration: agent edited several files before showing a plan, skipped open tasks from a linked thread, and restarted testing after Marcus said CI would test | asked-too-little | this PR |
| 2026-10-26 | HubSpot migration: agent kept re-arguing risks Marcus had already dismissed | asked-too-much | this PR |
| 2026-10-26 | HubSpot migration: How to Test used defer and state dirs and missed sources, flags were added without `dbt ls` evidence, lint differed from CI, CI was trusted on green without checking what it built, results were text only, and stale follow-ups were carried forward | verification | this PR |
| 2026-10-26 | HubSpot migration: PR body had per-source loader lists, data- and model-changes sections, no-impact items and no Linear ID in the title; changelog had one entry per source; a how-does-this-work question went unanswered | writing | this PR |
| 2026-10-26 | HubSpot migration: agent added unrequested `accepted_values` and non-staging tests, kept old and new sources side by side, edited a shared branch without pulling, and edited outside the thread's checkout | tooling | this PR |
| 2026-10-21 | Agent wrote a 4-bullet changelog entry for one PR and force-pushed amended commits to update it; Marcus wants one changelog line per PR and new commits instead of force-pushes | tooling | this PR |
| 2026-10-17 | _example: summary padded with restated question_ | writing | |
| 2026-10-26 | Replies and PR descriptions used paragraphs where Marcus wanted bullet points | writing | this PR |
| 2026-10-24 | Migration PR description had an "expected data changes" section and lacked a reproducible test command, a screenshot of its result, a CI-status note and Notion links | writing | `feat/migrate-dbt-dataset-skill` |
| 2026-10-21 | Agent added `Co-Authored-By: Claude` and "Generated with Claude Code" to a dbt PR; Marcus never wants AI attribution in commits or PRs | tooling | this PR |
| 2026-10-20 | Notion draft kept external and doc links as hyperlinks on text; Marcus wants every link as a mention | writing | this PR |
| 2026-10-19 | Notion migration-page records were verbose (schedule, namespace, reason, selected-field counts per connection) and flat (no per-source parent toggle, tmp-table noise in summaries) | writing | this PR |
| 2026-10-18 | Investigation doc put related docs in an end "References" section and drafted goals Marcus wanted to write himself | writing | this PR |

Categories: writing, verification, asked-too-much, asked-too-little, hallucination, holistics, tooling.
