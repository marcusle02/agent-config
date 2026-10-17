#!/usr/bin/env bash
# Link this repo's CLAUDE.md and skills into Claude Code. Never overwrites existing files.
# Usage: ./install.sh [--dry-run]
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
# ~/.claude/skills may be a symlink to ~/.agents/skills (npx skills); resolve it so links land in the real dir.
SKILLS_DIR="$(cd "$CLAUDE_DIR/skills" 2>/dev/null && pwd -P || echo "$CLAUDE_DIR/skills")"
DRY_RUN=false
[ "${1:-}" = "--dry-run" ] && DRY_RUN=true

link() {
	local src="$1" dest="$2"
	if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
		echo "ok:      $dest"
	elif [ -e "$dest" ] || [ -L "$dest" ]; then
		echo "skip:    $dest exists and is not ours"
	elif $DRY_RUN; then
		echo "would link: $dest -> $src"
	else
		ln -s "$src" "$dest"
		echo "linked:  $dest -> $src"
	fi
}

$DRY_RUN || mkdir -p "$SKILLS_DIR"
link "$REPO_DIR/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"

for skill in "$REPO_DIR"/skills/*/; do
	name="$(basename "$skill")"
	[[ "$name" == _* ]] && continue
	link "${skill%/}" "$SKILLS_DIR/$name"
done
