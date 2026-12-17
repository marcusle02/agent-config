---
name: delegating-subagents
description: "Routes delegated work in Claude Code and verifies its outcome. Use before spawning subagents, running work in parallel, or consulting another agent, and for p, parallel, /s, /subagent, |subagent, btw or |btw requests."
---

# Delegating subagents

Delegate when it helps: independent pieces that can run in parallel, or a bounded unit whose intermediate detail would crowd the parent context. Do not hand a step to a subagent when the parent will need the same lookups itself, because both then do the work. Choose the smallest mechanism that fits each delegated piece. Keep synthesis, integration and final verification in the parent.

## Route the request

Honor explicit triggers first:

| Request | Route |
| --- | --- |
| "Spawn a subagent", `/s`, `/subagent` or `\|subagent` | `Agent` with the remaining request as the brief |
| `p`, `parallel` or "run this in parallel" | several `Agent` calls in one message |
| `btw` or `\|btw` | delegate the side question to a background `Agent` without displacing the parent task |
| "Use a workflow" or "fan out agents" | `Workflow`, only on this explicit opt-in |

Generic agent wording does not select a model. Override `model` only when Marcus names one.

Otherwise route by the work:

1. Keep simple reads, exact searches, localized edits, overlapping work and unresolved product decisions in the parent.
2. Use `Explore` for broad read-only code discovery across many files when only the conclusion matters.
3. Use `Plan` when one specific, high-impact design judgement remains after direct investigation.
4. Use `general-purpose` for independent concurrent work, with all calls in one message, or a bounded unit whose intermediate detail would crowd the parent context.
5. Use `fork` when the child needs the parent's full conversation context.
6. Use `isolation: "worktree"` when parallel children write code, so their changes cannot collide.
7. To continue a child later, use `SendMessage` with its ID; a new `Agent` call starts fresh.

## Brief and verify

1. Define the outcome, why it matters, bounded scope and starting evidence. Include constraints, non-goals, checkable success criteria and validation to run. Parallel write targets must be disjoint and independent of each other's uncommitted changes.
2. Require either a done report with evidence or a blocked report naming the smallest missing input. Tell the child to surface uncertainty; ask Marcus when only Marcus can provide the answer.
3. Inspect the returned evidence or diff against every success criterion. Integrate the result and run combined validation. Resolve gaps directly or with a focused follow-up before reporting completion.

Never present a child's report as verified until the parent has checked it. The user does not see the child's report; relay what matters.

When Marcus asks how a tool or workflow works (for example how subagents or `/s` run), answer that question too, not only the delegated task.
