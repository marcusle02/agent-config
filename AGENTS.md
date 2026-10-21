# Repository instructions

Adapted from lelouvincx/agent-skills. These apply when working inside this repository. Global instructions for every session live in `global/AGENTS.md`. `CLAUDE.md` files in this repo are symlinks to the `AGENTS.md` beside them, so Claude Code and other agents read the same text.

## Authorship and delivery

- Use conventional branch names (`fix/…`, `feat/…`, `docs/…`) and conventional commits.
- Open pull requests from Marcus's `marcusle02` account. Marcus reviews and merges every PR; never merge one yourself.
- Do every change in a worktree on a branch from `origin/main`, never in the main checkout. The main checkout is live: `~/.claude`, `~/.config/amp`, `~/.codex` and `~/.agents/skills` link into it.
- Add a `CHANGELOG.md` line under `## [Unreleased]` for every pull request. CI fails without it.
- Check `CHANGELOG.md` before searching Git or pull-request history for a historical change.
- For complaints about agent output, follow the `fix-agent` skill.

## Source and installation

- This repository is the source of truth. `install.sh` links `global/AGENTS.md` into each agent's global instructions path, every skill into `~/.agents/skills`, `amp/settings.json` into `~/.config/amp/`, and every `bin/` script into `~/.local/bin`. Never edit the linked copies outside the repository.
- To change instructions for every session and every agent, edit `global/AGENTS.md`. Keep it tool-neutral; put tool-specific settings in that tool's folder, such as `amp/`. Keep this file for repository work only.
- After adding a skill or script, run `./install.sh --dry-run`, then `./install.sh`.
- Skill maintenance rules live in `skills/AGENTS.md`. Read it before adding, updating or removing a skill.

## Project registry

- `PROJECTS.md` is the project registry. Update it when Marcus clones, moves or retires a project under `~/Documents/Dev/`.
- Keep durable project roots. Omit generated directories, scratch folders and generic workspace parents.
- Resolve paths and remotes with `git -C <path> remote get-url origin` rather than guessing.

## Completion

- Run `scripts/check-skills.sh` after any skill change.
- For a skill behaviour change, rerun that skill's fixtures in `skill-tests/`.
- Confirm `git diff` contains only intentional changes before committing.
