#!/usr/bin/env bash
# Checks that the skills match across their copies.
# Usage: scripts/check-sync.sh [path to the Codex plugin repository]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
skills="$here/plugins/owlmastery/skills"
status=0

# Every skill's references/connect.md is the same file.
first=""
for f in "$skills"/*/references/connect.md; do
  if [ -z "$first" ]; then first="$f"; continue; fi
  if ! cmp -s "$first" "$f"; then
    echo "differs from $first: $f"
    status=1
  fi
done

# The Codex copy differs only in the allowed-tools and argument-hint lines.
codex="${1:-$here/../owlmastery_openai_plugin}"
if [ -d "$codex/plugins/owlmastery/skills" ]; then
  extra="$(diff -r "$skills" "$codex/plugins/owlmastery/skills" | grep -E '^([<>]|Only in|Binary files)' | grep -v -E '^< (allowed-tools|argument-hint):' || true)"
  if [ -n "$extra" ]; then
    echo "the Codex skills differ beyond the frontmatter:"
    diff -r "$skills" "$codex/plugins/owlmastery/skills" || true
    status=1
  fi
else
  echo "no Codex repository at $codex; skipped that check"
fi

[ "$status" -eq 0 ] && echo "skills in sync"
exit "$status"
