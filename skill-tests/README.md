# Skill tests

Repeatable fixtures for checking whether a skill change actually helps. These are reviewed by hand, not automated.

```text
skill-tests/<skill-name>/fixtures/001-<case>.md
```

Each fixture contains:

- **Input**: the real prompt or draft (anonymise client data)
- **Failure seen**: what went wrong before
- **Acceptance checks**: 3–5 yes/no checks the output must pass

Loop: run the skill on every fixture → review against checks → edit the skill only if a failure shows up in more than one fixture → rerun.
