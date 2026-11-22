---
name: no-comments
description: Removes needless comments and bug-hiding suppressions from a diff, then fixes the code they excused. Use every time after writing or changing code, before reporting it done, without being asked; also when Marcus says "no comments" or "/no-comments".
---

# No comments

Leaves the scoped diff with only keep-list comments, and fixes or reports every smell those comments excused.

## Scope

Use the files or diff Marcus names. Otherwise use the current diff against the base branch (default `main`), including the working tree. Never touch comments outside the scope.

## Steps

1. Spawn one subagent with the scope and the brief in `references/comment-sicko.md`, word for word. It deletes comments and flags `MUST KILL` symbols; it never writes application code.
2. Check its diff and report. Reject edits to application code, edits outside the scope, deleted keep-list comments and flags with false reasons. Before accepting a kill or keep of an `IMPORTANT` or `do not remove` comment, trace the symbol it names. Delete keeps that stay ambiguous. On a bad report, revert and rerun once with the failure named; on a second, stop and report it open.
3. Fix trivial flags directly: delete the dead path, drop the parameter, or use the real API.
4. For flags that need a redesign, sketch and implement the smallest root-cause fix inside the scope. If the root cause is outside the scope, fix the in-scope part and report the rest open. Never add symptom guards.
5. For constraint comments on our code ("do not remove", "do not change wording", "talk to X before changing"), offer the cheapest type, runtime check, test or CI lint that encodes it and wait for approval. If approved, encode it then delete the comment; otherwise delete it and report the constraint open.
6. Report the deletion count, restored comments, reruns, fixes, encoding offers, open constraints and other open work.

## Done when

- Every remaining comment in the scope fits the keep list.
- Every `MUST KILL` flag is fixed or reported open.
- The repo's tests and linters pass on the changed files.
