# Friction log

One line per time an agent did something I didn't want. Review weekly; turn repeated items into a rule in `CLAUDE.md` or a skill, then mark them with the PR/commit that fixed them.

| Date | What happened | Category | Fixed by |
| --- | --- | --- | --- |
| 2026-10-21 | Agent wrote a 4-bullet changelog entry for one PR and force-pushed amended commits to update it; Marcus wants one changelog line per PR and new commits instead of force-pushes | tooling | this PR |
| 2026-10-17 | _example: summary padded with restated question_ | writing | |
| 2026-10-26 | Replies and PR descriptions used paragraphs where Marcus wanted bullet points | writing | this PR |
| 2026-10-24 | Migration PR description had an "expected data changes" section and lacked a reproducible test command, a screenshot of its result, a CI-status note and Notion links | writing | `feat/migrate-dbt-dataset-skill` |
| 2026-10-21 | Agent added `Co-Authored-By: Claude` and "Generated with Claude Code" to a dbt PR; Marcus never wants AI attribution in commits or PRs | tooling | this PR |
| 2026-10-20 | Notion draft kept external and doc links as hyperlinks on text; Marcus wants every link as a mention | writing | this PR |
| 2026-10-19 | Notion migration-page records were verbose (schedule, namespace, reason, selected-field counts per connection) and flat (no per-source parent toggle, tmp-table noise in summaries) | writing | this PR |
| 2026-10-18 | Investigation doc put related docs in an end "References" section and drafted goals Marcus wanted to write himself | writing | this PR |

Categories: writing, verification, asked-too-much, asked-too-little, hallucination, holistics, tooling.
