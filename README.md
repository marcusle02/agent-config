# agent-config

My agent standards, skills and feedback loop, shared by Claude Code, Amp, Codex and Cursor. Inspired by [lelouvincx/agent-skills](https://github.com/lelouvincx/agent-skills).

## Install

```bash
./install.sh --dry-run   # preview
./install.sh             # link global/AGENTS.md, skills, amp/settings.json and bin/ scripts
```

The script only creates symlinks and never overwrites existing files. Edits in this repo take effect immediately.

## Where each agent reads it

| Agent | Global instructions | Skills |
| --- | --- | --- |
| Claude Code | `~/.claude/CLAUDE.md` | `~/.claude/skills` (links to `~/.agents/skills`) |
| Amp | `~/.config/amp/AGENTS.md` | `~/.agents/skills` |
| Codex | `~/.codex/AGENTS.md` | `~/.agents/skills` |
| Cursor | User Rules in Cursor > Customize > Rules (no file; paste `global/AGENTS.md`) | `~/.agents/skills` |

`install.sh` creates every link in this table except Cursor's User Rules.

## Layout

| Path | Purpose |
| --- | --- |
| `global/AGENTS.md` | Global rules loaded into every agent session |
| `AGENTS.md` | Instructions for working inside this repo (`CLAUDE.md` links to it) |
| `amp/settings.json` | Amp CLI settings: no Amp commit trailers |
| `PROJECTS.md` | Project registry: spoken names to paths and repos |
| `FRICTION.md` | Log of agent behaviour I didn't want; the input for every change |
| `skills/` | My skills; `skills/AGENTS.md` has maintenance rules, `skills/SOURCES.md` lists upstreams |
| `bin/` | CLI scripts linked into `~/.local/bin` (`readai`) |
| `skill-tests/` | Fixtures to check a skill change actually helps |
| `scripts/check-skills.sh` | Validates skill frontmatter |
| `artifacts/` | Diagrams and other generated visuals |
| `CHANGELOG.md` | Every standard I added, and why |

## The loop

1. Agent does something I dislike → say `friction: …` in the thread.
2. `fix-agent` finds the owning file (`global/AGENTS.md` or a skill), edits it on a branch, adds a fixture, and opens a PR.
3. I review and merge, then `git pull` so the live links pick it up.
4. Unclear or one-off items stay in `FRICTION.md` until they repeat.

Add infrastructure only when a real limit forces it.
