#!/usr/bin/env bash
# Check every skill has frontmatter with a matching name and a description.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
status=0

for file in "$REPO_DIR"/skills/*/SKILL.md; do
	dir="$(basename "$(dirname "$file")")"
	[[ "$dir" == _* ]] && continue
	if [ "$(head -1 "$file")" != "---" ]; then
		echo "FAIL $dir: missing frontmatter"; status=1; continue
	fi
	name="$(sed -n '2,/^---$/p' "$file" | sed -n 's/^name: *//p')"
	desc="$(sed -n '2,/^---$/p' "$file" | sed -n 's/^description: *//p')"
	ok=true
	[ "$name" = "$dir" ] || { echo "FAIL $dir: name '$name' does not match directory"; ok=false; }
	[ -n "$desc" ] || { echo "FAIL $dir: missing description"; ok=false; }
	if $ok; then echo "ok   $dir"; else status=1; fi
done

exit "$status"
