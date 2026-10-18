# agent-config

My Claude Code standards, skills and feedback loop. Inspired by [lelouvincx/agent-skills](https://github.com/lelouvincx/agent-skills).

## Install

```bash
./install.sh --dry-run   # preview
./install.sh             # link global/CLAUDE.md, skills and bin/ scripts
```

The script only creates symlinks and never overwrites existing files. Edits in this repo take effect immediately.

## Layout

| Path | Purpose |
| --- | --- |
| `global/CLAUDE.md` | Global rules loaded into every Claude Code session |
| `CLAUDE.md` | Instructions for working inside this repo |
| `PROJECTS.md` | Project registry: spoken names to paths and repos |
| `FRICTION.md` | Log of agent behaviour I didn't want; the input for every change |
| `skills/` | My skills; `skills/CLAUDE.md` has maintenance rules, `skills/SOURCES.md` lists upstreams |
| `bin/` | CLI scripts linked into `~/.local/bin` (`readai`) |
| `skill-tests/` | Fixtures to check a skill change actually helps |
| `scripts/check-skills.sh` | Validates skill frontmatter |
| `artifacts/` | Diagrams and other generated visuals |
| `CHANGELOG.md` | Every standard I added, and why |

## The loop

1. Agent does something I dislike → say `friction: …` in the thread.
2. `fix-agent` finds the owning file (`global/CLAUDE.md` or a skill), edits it on a branch, adds a fixture, and opens a PR.
3. I review and merge, then `git pull` so the live links pick it up.
4. Unclear or one-off items stay in `FRICTION.md` until they repeat.

Add infrastructure only when a real limit forces it.
