---
name: fix-agent
description: Turns Marcus's complaint about agent output into a pull request on the agent-config repo that fixes the cause. Use when Marcus starts a message with "friction:" or "/fix-agent", or says an output was not what Marcus wanted and asks for the skill, CLAUDE.md or rules fixed.
---

# Fix agent

Turn one complaint into one small, reviewed change in `~/Documents/Dev/agent-config`. Marcus reviews and merges every PR; never merge it yourself.

## 1. Pin down the complaint

From the thread, write down:

- **what happened**: quote the output that caused the complaint, shortened to the relevant part
- **what Marcus wanted instead**
- **failure tag**: one of `buried answer`, `filler`, `unverified claim`, `asked too much`, `asked too little`, `wrong skill`, `ignored rule`, `too long`, `wrong tone`, or a new short tag

If what Marcus wanted is unclear, ask one question. Otherwise proceed.

Completion criterion: you can state the complaint in one sentence that names the behaviour, not the topic.

## 2. Find the cause

Decide which file should own the fix:

| Cause | Fix in |
| --- | --- |
| A skill handled its task badly | `skills/<name>/SKILL.md` or its reference files |
| Behaviour across all tasks | `global/CLAUDE.md` |
| The wrong skill loaded, or the right one did not | the `description` of the skills involved |
| Specific to one client or project | that project's own `CLAUDE.md`, not this repo; tell Marcus and stop |
| One-off wording preference | `FRICTION.md` only, no rule change |

Before adding a rule, search the target file for an existing rule covering it. If one exists, the fix is to sharpen or move that rule, not to add another.

Completion criterion: one target file and one sentence on why that file owns the behaviour.

## 3. Make the change on a branch

Work in a separate worktree so the live, symlinked files stay unchanged until Marcus merges:

```bash
cd ~/Documents/Dev/agent-config
git fetch -q origin main
slug=<short-kebab-description>
git worktree add -q -b "fix/$slug" "../agent-config-$slug" origin/main
cd "../agent-config-$slug"
```

Then, in the worktree:

1. Make the smallest edit that would have prevented the failure. Prefer changing or deleting a rule over adding one.
2. For a skill change, add a fixture under `skill-tests/<skill>/fixtures/NNN-<case>.md` with the input, the failure seen and 3 to 5 yes/no acceptance checks. Remove client names and data.
3. Add one row to `FRICTION.md` with today's date, the complaint, the failure tag and `this PR` in the "Fixed by" column.
4. Add one line under `## [Unreleased]` in `CHANGELOG.md` that says what changed and why.
5. Run `scripts/check-skills.sh`.

Completion criterion: the check passes and `git diff` shows only the intended files.

## 4. Check the fix

For a skill change, run the changed skill against the new fixture and every existing fixture for that skill, using a subagent that reads the edited `SKILL.md` from the worktree. Record pass or fail for each acceptance check.

If an existing fixture now fails, revise the change. If you cannot make all fixtures pass, open the PR as a draft and say which check fails.

## 5. Open the PR

```bash
git add -A
git commit -q -m "fix(<target>): <what changed>"
git push -q -u origin "fix/$slug"
gh pr create --title "fix(<target>): <what changed>" --body-file <body-file>
cd ~/Documents/Dev/agent-config && git worktree remove "../agent-config-$slug"
```

Fill the body from `.github/PULL_REQUEST_TEMPLATE.md`. End the commit message and PR body with the attribution lines the session requires.

## 6. Report

Reply to Marcus with:

- the PR link
- the complaint in one sentence and the failure tag
- the rule that changed, quoted before and after
- fixture results

After Marcus merges, run `git -C ~/Documents/Dev/agent-config pull -q` so the live files update.
