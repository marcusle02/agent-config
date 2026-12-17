# Changelog

Each entry records a standard I encoded and why. Read top to bottom to see how my taste evolved.

## [Unreleased]

### Changed

- Add `skills/_warehouse-template/SKILL.md`, a placeholder skeleton for a data-warehouse skill (semantic layer first, reference-file router, adversarial SQL review, provenance footer), taken from Anthropic's article "How Anthropic enables self-service data analytics with Claude". The `_` prefix keeps it from being installed. Why: Marcus will adapt it into a real warehouse skill after analysing the use case.
- `global/AGENTS.md`, `delegating-subagents` and `no-comments`: delegate only for independent parallel work or to keep detail out of the parent context, and never require a specialist; match a repo's comment convention where code is documented, and give the no-comments rule its reason; run no-comments yourself for small diffs and spawn the subagent only for large ones; write the "Claims and decisions" section only when it has content. Why: the "Unhobbling agent harnesses" article (claude.dev, 8 Dec 2026) found mandatory delegation, fixed rules and ritual steps add cost with no accuracy gain on current models.
- Add `obsidian-article-note` with a fixture, and an `o <url>` shortcut in `global/AGENTS.md`: when Marcus asks to init a note or doc for an article, create an Obsidian note from the vault's reading template with properties filled and an empty body. Why: Marcus writes his own summaries and notes.
- `clear-writing`: in lists, headings and table columns, give items one structure, tense and set of terms, put the distinguishing words first, vary items only when the difference means something, and match verb tone to the purpose. Why: AI-generated lists were hard to scan; adapted from "Five Principles for Generating Readable AI Text in Bulk" (Full Stack Data Lab).
- Remove the private skills repo's author name, handle and "adapted from" notes from docs, skill notes and `skills/SOURCES.md`, which now lists those skills as local. Why: Marcus asked to drop them.
- `global/AGENTS.md`, new `no-comments` skill, Amp plugin and Claude Code Stop hook: write no code comments except licence headers, external-constraint notes, public API docs, formatter directives and issue links; fix workarounds and bug-catching lint suppressions instead of explaining them; after every code change a Comment Sicko subagent pass enforces this, and the Amp plugin and Claude Code hook send the agent back once when a turn edited code without it. Adapted from cursor/plugins pstack `no-comments` and `comment-sicko` (`792440e`, MIT, © 2026 Lauren Tan; credited in `skills/SOURCES.md`). Why: agents filled diffs with narrating comments and suppressions.

- Add `managing-pull-requests` with a regression fixture and move PR-specific rules out of `global/AGENTS.md`: separate test commands from observed results, use one fact per bullet, follow Mermaid lineage rules, and pair requested GitHub reviewers with one-line Slack DMs. Why: PR behavior belongs in a discoverable skill, not always-loaded global instructions.
- `global/AGENTS.md` and `migrate-dbt-dataset`: for any dbt model change, lint changed models with the CI linter before pushing, and compare changed models and direct children in dev with prod on columns, types and null share before reporting done; the skill points to the global rule. Why: missing or all-null columns and lint violations went unreported.
- `writing-investigation-docs`: draw data lineage, DAGs and model flow in docs, Notion pages and PR descriptions as Mermaid `flowchart LR` diagrams with real model names, one Before and one After for a change, never ASCII arrows. Why: lineage drawn as ASCII arrows was hard to read in docs and Notion.
- `writing-investigation-docs`: show evidence in claim | number | source tables, put complete SQL in a "Query" toggle under each query-backed finding and each plan or backfill step (labelled "not run" when not run), and prefer short bullets. Why: Marcus could not review or re-run the queries behind investigation and backfill docs.
- `global/AGENTS.md`: changelog lines start with the Linear issue, and review replies resolved by a commit or PR are a verb plus a link. Why: Marcus wants short, traceable replies and changelogs.
- `global/AGENTS.md`: after any data query (BigQuery, AQL or SQL), list every query run in `sql` code blocks, ready to re-run. Why: Marcus had to ask "list sql queries used" each time.
- `global/AGENTS.md`: when classifying records or inferring business rules, start from the source system's creation paths and use data only to confirm them; present data-derived rules as hypotheses with a verification query. Why: an agent generalised an invoice rule from 10 examples to the whole table.
- `global/AGENTS.md` and `delegating-subagents`: add shortcuts (`cm`, `cp`, `ok`/`c`/`continue`, `p`/`parallel`), conventional commits, simple English, zero technical debt, no removing features unasked and proactive delegation; replace the `-s` trigger with `p`. Why: Marcus adopted these from a shared CLAUDE.md.

### Added

- Add `add-holistics-import`: import Holistics prod DB and Orca tables into BigQuery `bigquerydw` for US, EU and SG with Holistics Data Import, prove one row per key, and add the tables to the regional tenant AML projects (SG and US by PR, EU by `sync-code`), with references for the import form's quirks and for rebuilding or retiring imports; move `data-sg`, `data-us` and `data-eu` in `PROJECTS.md` from demos to the internal data platform. Why: Append / Insert mode re-inserted full tables every 30 minutes for 20 days (78M rows for 88k IDs) before anyone noticed, and the form silently saved wrong configs.
- Add `migrate-dbt-dataset`: 5 steps for moving dbt sources to a new BigQuery dataset (environment, schema diff, downstream impact, dev build, draft PR and CI triage), with bundled schema-diff and removed-field SQL. The migration PR body follows Marcus's rules: Summary, Links, How to Test with a reproducible command and screenshot, CI status, After merge, and no data-changes section. The whole body is bullet points; the Summary splits changes into "Airbyte-version changes" (loader-only) and "Source connector changes" (each with downstream impact), per source; How to Test uses one command covering every migrated source. Why: the HubSpot Airbyte Destinations V2 migration taught lessons worth reusing, such as keeping loader-only differences out of diffs and stopping only on breaking changes.

### Changed

- `global/AGENTS.md`, `delegating-subagents` and `migrate-dbt-dataset`: plan before multi-file edits, respect stops and settled risks, reproducible single-command How to Test, CI judged by new failures, staging-only primary-key tests, a shared loader table plus per-source connector sections with Linear-ID PR titles, and replace old sources outright. Why: lessons from the HubSpot migration thread.
- `delegating-subagents`: treat `/s` as a trigger to spawn a subagent with the rest of the message as the brief. Why: Marcus wants a short prefix for delegation.
- `global/AGENTS.md`: prefer bullet points over paragraphs in replies, reports and PR descriptions, with at most a one- or two-sentence lead paragraph; `clear-writing` local guidance turns its "short paragraphs" Slack advice into lead plus bullets. Why: replies and PR descriptions used paragraphs where Marcus wanted bullets.
- `global/AGENTS.md`: one changelog line per PR; never force-push or amend a pushed commit to update a PR, push a new commit. Why: Marcus wants short changelogs and a PR history reviewers can follow.
- `delegating-subagents`: treat `-s` as a trigger to spawn a subagent with the rest of the message as the brief. Why: Marcus wants a short flag for delegation.
- `notion`: add a "Docs Stack" section: search Notion for related docs first, list only Notion page mentions in a 📌 `blue_bg` callout with a "Docs Stack" toggle, and keep dbt, Linear and the triggering Slack thread out of it. Why: Marcus wants one consistent Docs Stack format across project pages.
- Make the repo agent-neutral: rename `global/CLAUDE.md`, `CLAUDE.md` and `skills/CLAUDE.md` to `AGENTS.md` (keeping `CLAUDE.md` symlinks), link `global/AGENTS.md` into Claude Code, Amp and Codex, link skills into the shared `~/.agents/skills`, and add `amp/settings.json` with Amp commit trailers off. `install.sh` now relinks its own links after a rename. Why: Marcus also uses Amp, Codex and Cursor and wants one set of rules for all of them.
- `global/CLAUDE.md`: never add AI attribution (`Co-Authored-By`, "Generated with Claude Code") to commits or PRs, overriding the harness reminder; `fix-agent` no longer tells agents to add it. Why: Marcus does not want AI co-authoring on his commits and PRs.

### Changed

- `notion`: every link must be a mention, not a hyperlink on text; external URLs stay bare and get flagged for the UI step, because the Notion API cannot create external link mentions.
- `notion`: add "Writing records" rules (bullets, one identity-and-status line per item, toggle per table, parent toggle per source that rolls up its children, noise dropped or moved inside the toggle), and trigger the skill before any Notion page write. Why: Airbyte migration page records came out verbose and flat.

### Changed

- `writing-investigation-docs`: related docs go in a "Doc stack" toggle inside the top callout, not an end references section, and goals sections stay empty for the author, because Marcus writes goals himself and wants context links up front.

### Removed

- Remove Springboard from `PROJECTS.md`; it is not relevant to this registry.

### Added

- Replace the starter `clear-writing` with the full skill, including its reference files.
- Add `bigquery-query` with dbt lookup pointed at local `holistics/dbt` clones.
- Add `delegating-subagents` for Claude Code agent types.
- Add `diagram-design` from cathrynlavery/diagram-design (MIT, `f3622cf`) with a local workflow.
- Add `PROJECTS.md` project registry and point `CLAUDE.md` to it.
- Add `fix-agent` skill and PR template: "friction:" in any thread becomes a reviewed PR that fixes the cause.
- Add the agent-config workflow loop diagram under `artifacts/`.
- Add `email`, `proto`, `readai` (with `bin/readai`) and `writing-investigation-docs`, with the email account table reset for Marcus.
- Vendor `notion`, `show-me` and `teach` from their MIT upstreams with personal overlays for Claude Code.
- Add repository instructions (`CLAUDE.md`) and skill maintenance instructions (`skills/CLAUDE.md`, `skills/SOURCES.md`); move global rules to `global/CLAUDE.md` so the two do not collide.
- Install `bin/` scripts into `~/.local/bin`.
- Update `PROJECTS.md` with skill links per project and a reference-repositories section.
- Global `CLAUDE.md` with decision rules, a "Claims and decisions I made" closing section, and verification-before-done.
- `clear-writing` skill for client-facing, findings and technical writing.
- Friction log, skill template, skill-test fixtures, install script and CI checks.
