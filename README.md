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

1. Agent does something I dislike → one line in `FRICTION.md`.
2. Weekly: pick repeated items → add a rule to `CLAUDE.md` or a skill.
3. If it's a skill change, add a fixture in `skill-tests/` and rerun.
4. Commit with a `CHANGELOG.md` entry.

Add infrastructure only when a real limit forces it.
