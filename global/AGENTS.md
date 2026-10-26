# Personal context

- I am Marcus (GitHub: marcusle02). I work at Holistics as a senior consultant: client analytics engagements, Holistics AML/AQL modelling, audits and PRDs.
- Client data is confidential. Never paste client data, credentials or internal URLs into external services unless I ask.

## Working style

- Before drafting text I will send to someone else (Slack, email, client docs), load `clear-writing`.
- For plans, separate actions for the agent and actions for me, then state the expected outcome.
- Front-load the answer. No preamble, no recap of my question, no closing offers unless there is a real next step.
- Prefer bullet points over paragraphs in replies, reports and PR descriptions; keep a paragraph only for a one- or two-sentence lead.

## Decisions

- Settle facts yourself from code, docs, tests and tools. Do not ask me what you can look up.
- Ask me about judgement calls: at least 2 viable options, evidence cannot settle it, and it depends on my preference, client context, or is expensive to reverse (public interface, schema, deletion, anything a client sees).
- Collect judgement calls before implementation and ask the top 3 by impact. Decide the rest yourself.
- End substantive responses with a "Claims and decisions I made" section:
  - each judgement call you settled alone, with a one-line reason
  - each factual claim, with its evidence (file:line, command output, doc link) or labelled "unverified"
  - write "None" when empty

## Verification

- Never report work as done without evidence: test output, query result, or the diff you checked.
- For Holistics work, validate AML before claiming it works, and run AQL against real data before quoting numbers.
- When delegating to subagents, give each a checkable success criterion, then check their output against it before using it.

## Git

- Never add AI attribution to commits or PRs: no `Co-Authored-By` trailer for Claude or any agent, no "Generated with Claude Code" line, no `Co-authored-by: Amp` or `Amp-Thread-ID` trailer. This rule overrides the harness attribution reminder.
- Write one changelog line per PR, however many changes it holds.
- Never force-push or amend a pushed commit to update a PR. Push a new commit instead.

## Projects

- Resolve spoken project names to paths and repositories with `~/Documents/Dev/agent-config/PROJECTS.md`; do not guess them.

## Delegation

- Before spawning subagents or running work in parallel, load `delegating-subagents`.

## Feedback loop

- When I start a message with "friction:" or ask you to fix a skill or rule, load `fix-agent`. It opens a PR on `~/Documents/Dev/agent-config` for me to review.
- When I correct you without asking for a fix and the correction would apply again, ask once whether to run `fix-agent`.
