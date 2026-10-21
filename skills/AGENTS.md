# Skill maintenance instructions

Adapted from lelouvincx/agent-skills.

## Local skills

- Create `skills/<name>/SKILL.md` with YAML frontmatter whose `name` matches the directory, then run `./install.sh`.
- Start from `skills/_template/SKILL.md`. Directories starting with `_` are never installed.
- To remove a skill, delete its directory and remove its link from `~/.agents/skills/<name>`.

## Vendored skills

Some skills are copied from other repositories. `skills/SOURCES.md` lists each one with its upstream path, commit and licence.

- Keep Marcus's changes in a clearly marked section at the end of the skill (for example `## Local guidance` or `## Personal preferences`), so an upstream refresh can be reapplied by hand.
- To refresh a vendored skill, fetch the upstream files at a new commit, reapply the marked local section, update the commit in `skills/SOURCES.md`, and record the refresh in `CHANGELOG.md`.
- Keep upstream `LICENSE` files where the upstream skill ships them.
- Do not edit vendored upstream text outside the marked local section unless it is broken for the agents Marcus uses (Claude Code, Amp, Codex, Cursor); record any such change in `skills/SOURCES.md`.

## Quality

- Every skill change needs a reason in `CHANGELOG.md`.
- A behaviour change needs a fixture in `skill-tests/<name>/fixtures/`.
- Run `scripts/check-skills.sh` before committing.
