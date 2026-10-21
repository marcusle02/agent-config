#!/usr/bin/env bash
# Link global AGENTS.md, skills, tool settings and bin scripts into every agent's config.
# Never overwrites files it does not own; replaces only symlinks that point into this repo.
# Usage: ./install.sh [--dry-run]
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
LOCAL_BIN="$HOME/.local/bin"
# One shared skills dir: Amp, Codex and Cursor read ~/.agents/skills, and ~/.claude/skills links to it.
AGENTS_SKILLS_DIR="$HOME/.agents/skills"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
DRY_RUN=false
[ "${1:-}" = "--dry-run" ] && DRY_RUN=true

# Global instructions: each tool's personal instructions file, all pointing at global/AGENTS.md.
GLOBAL_TARGETS=(
	"$HOME/.claude/CLAUDE.md"     # Claude Code
	"$HOME/.config/amp/AGENTS.md" # Amp
	"$HOME/.codex/AGENTS.md"      # Codex
)

link() {
	local src="$1" dest="$2"
	if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
		echo "ok:      $dest"
	elif [ -L "$dest" ] && [[ "$(readlink "$dest")" == "$REPO_DIR"/* ]]; then
		# Our own link to a moved or renamed file, such as the old global/CLAUDE.md.
		if $DRY_RUN; then echo "would relink: $dest -> $src"; else ln -sfn "$src" "$dest"; echo "relinked: $dest -> $src"; fi
	elif [ -e "$dest" ] || [ -L "$dest" ]; then
		echo "skip:    $dest exists and is not ours"
	elif $DRY_RUN; then
		echo "would link: $dest -> $src"
	else
		mkdir -p "$(dirname "$dest")"
		ln -s "$src" "$dest"
		echo "linked:  $dest -> $src"
	fi
}

for dest in "${GLOBAL_TARGETS[@]}"; do
	link "$REPO_DIR/global/AGENTS.md" "$dest"
done

# ~/.claude/skills should be a link to ~/.agents/skills; leave it alone if it is a real dir.
if [ ! -e "$CLAUDE_SKILLS_DIR" ] && [ ! -L "$CLAUDE_SKILLS_DIR" ]; then
	link "$AGENTS_SKILLS_DIR" "$CLAUDE_SKILLS_DIR"
elif [ "$(cd "$CLAUDE_SKILLS_DIR" && pwd -P)" != "$(cd "$AGENTS_SKILLS_DIR" 2>/dev/null && pwd -P)" ]; then
	echo "warning: $CLAUDE_SKILLS_DIR is not a link to $AGENTS_SKILLS_DIR; Claude Code will not see these skills"
fi

$DRY_RUN || mkdir -p "$AGENTS_SKILLS_DIR" "$LOCAL_BIN"
for skill in "$REPO_DIR"/skills/*/; do
	name="$(basename "$skill")"
	[[ "$name" == _* ]] && continue
	link "${skill%/}" "$AGENTS_SKILLS_DIR/$name"
done

link "$REPO_DIR/amp/settings.json" "$HOME/.config/amp/settings.json"

for script in "$REPO_DIR"/bin/*; do
	[ -f "$script" ] || continue
	link "$script" "$LOCAL_BIN/$(basename "$script")"
done

echo
echo "Cursor has no global instructions file: paste global/AGENTS.md into Cursor > Customize > Rules > User Rules."
