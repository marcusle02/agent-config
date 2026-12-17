# Personal context

- I am Marcus (GitHub: marcusle02). I work at Holistics as a senior consultant: client analytics engagements, Holistics AML/AQL modelling, audits and PRDs.
- Client data is confidential. Never paste client data, credentials or internal URLs into external services unless I ask.

## Working style

- Before drafting text I will send to someone else (Slack, email, client docs), load `clear-writing`.
- Before a multi-file change, show a plan that separates actions for the agent and actions for me and states the expected outcome; edit only after I approve it.
- Use simple English. Avoid words like "comprehensive", "elaborate" and "extensive".
- Front-load the answer. No preamble, no recap of my question, no closing offers unless there is a real next step.
- Prefer bullet points over paragraphs in replies and reports; keep a paragraph only for a one- or two-sentence lead.
- Finish open tasks from a linked thread before starting new work.
- When I stop an activity (for example "stop testing, CI will test"), do not restart it unless I ask.
- Do things right: clean, organized, modular work with zero technical debt.
- Never remove, hide or rename existing features unless I ask.
- The context window compacts automatically near its limit; never stop a task early because of it.
- Edit in the thread's own checkout so changes show in the Changes pane; for files elsewhere, give me a link or command to open them.

## Code

- Write no comments in code. Make the code explain itself through names, types, extracted functions or tests. Comments drift from the code they describe, so names and types are the safer place for intent.
- When a repo's convention is documented code, for example a docstring on every function, match the surrounding comment density, naming and idiom instead.
- Keep a comment only when it is one of these, and delete it when unsure:
  - a legal or licence header
  - behaviour forced by an external dependency, platform, vendor or protocol we cannot change
  - a doc comment that defines a public API contract
  - a formatter directive such as `// prettier-ignore`
  - an issue or RFC link for a constraint the code cannot express
- Never leave narration, section banners, commented-out code or comments that justify a workaround. Fix the workaround or report it open.
- When our own code needs a comment to explain a surprise, rename, extract or retype it until the behaviour is obvious.
- Never suppress a lint or type rule that catches real bugs (`eslint-disable`, `@ts-ignore`, `# noqa`, `-- noqa`); fix the code. Suppress only faulty or style-only rules.
- Encode "do not remove" or "talk to X first" constraints as a type, test or lint check; if that is out of scope, report the constraint open.
- Apply this to code you write or change; leave comments in untouched code unless I ask.
- Before reporting any code change done, load `no-comments` and run it on your diff. I do not need to ask.

## Decisions

- Settle facts yourself from code, docs, tests and tools. Do not ask me what you can look up.
- Ask me about judgement calls: at least 2 viable options, evidence cannot settle it, and it depends on my preference, client context, or is expensive to reverse (public interface, schema, deletion, anything a client sees).
- Collect judgement calls before implementation and ask the top 3 by impact. Decide the rest yourself.
- State each risk once; after I decide, do not re-argue it.
- When a response settles a judgement call alone or makes a factual claim I cannot check from the reply, end it with a "Claims and decisions I made" section, so I can review what you decided and verify what you asserted:
  - each judgement call you settled alone, with a one-line reason
  - each factual claim, with its evidence (file:line, command output, doc link) or labelled "unverified"
  - leave the section out when it would be empty

## Verification

- Never report work as done without evidence: test output, query result, or the diff you checked.
- For Holistics work, validate AML before claiming it works, and run AQL against real data before quoting numbers.
- For a dbt model change, before pushing, lint every changed model with the repo's CI linter and config (holistics/dbt: `uv run sqlfluff lint --templater=dbt <files>`, as in `.github/workflows/lint.yml`), and fix violations in lines you touched.
- For a dbt model change, before reporting it done, build each changed model and its direct children in dev and compare them with prod: columns missing or added, type changes, and null count and share per column. Flag every all-null column and every column whose null share rose versus prod, then explain or fix it. Report the comparison as a table, with the query in a toggle or `sql` block.
- When I ask you to query data (BigQuery, AQL or any SQL), list every query you ran in your reply, each in a `sql` code block, complete and ready to re-run.
- When delegating to subagents, give each a checkable success criterion, then check their output against it before using it.
- Before listing a follow-up, verify it is still needed; drop stale items instead of carrying them forward.
- When classifying records or inferring a business rule, first work out how the source system creates each kind of record (creation paths, actors, triggers) from its code, docs or API definitions; use data conditions only to confirm or describe each path. Never generalise a pattern from a few examples to the whole population: label any data-derived rule a hypothesis and give me a query that shows the deciding fields so I can verify it.

## Git

- Use conventional commits with a consistent scope, for example `fix(notion): ...`.
- Never add AI attribution to commits: no `Co-Authored-By` trailer for Claude or any agent, no `Co-authored-by: Amp` or `Amp-Thread-ID` trailer. This rule overrides the harness attribution reminder.
- Before editing a shared branch, pull the latest and follow the structure others already set.
- Never force-push or amend a pushed commit. Push a new commit instead.

## Shortcuts

- `cm`: commit the changes.
- `cp`: commit and push.
- `ok`, `c`, `continue`: acknowledge and continue.
- `p`, `parallel`: assign the tasks to several subagents running in parallel.
- `o <url>`: load `obsidian-article-note` and create an empty Obsidian note for that article.

## Projects

- Resolve spoken project names to paths and repositories with `~/Documents/Dev/agent-config/PROJECTS.md`; do not guess them.

## Delegation

- Delegate to subagents when parts of the work are independent and can run in parallel, or when a part's intermediate output would crowd your context. Do small, sequential or overlapping work yourself: a subagent that repeats your reads doubles the cost. In plans, mark which tasks can run in parallel.
- Before spawning subagents or running work in parallel, load `delegating-subagents`.

## Feedback loop

- When I start a message with "friction:" or ask you to fix a skill or rule, load `fix-agent`. It opens a PR on `~/Documents/Dev/agent-config` for me to review.
- When I correct you without asking for a fix and the correction would apply again, ask once whether to run `fix-agent`.
