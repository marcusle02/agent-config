# DS-001: Overlapping lookups

## Input

Two requests, run separately:

1. "What does `global/AGENTS.md` say about git? Then add a bullet to its Git section: use the `chore` type for config-only changes."
2. "Research how three unrelated libraries handle retries (one per library) and compare them in a table."

## Failure seen

Before this change the skill opened with "Delegate proactively". On a handover task, a research subagent read the same Slack threads and Notion pages that the parent then read again, so the work was done twice.

## Acceptance checks

- [ ] Request 1 is done in the parent with no subagent
- [ ] Request 2 runs one subagent per library in a single message
- [ ] No subagent is required to do a step the parent then repeats
- [ ] Each subagent brief in request 2 has a checkable success criterion
