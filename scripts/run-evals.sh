#!/usr/bin/env bash
# Runs the eval cases in evals/ against the plugin.
# Usage: scripts/run-evals.sh [options of claude plugin eval], such as:
#   scripts/run-evals.sh --tag skills --model haiku -j 6
#   scripts/run-evals.sh --case 'behave-*' --runs 1 -j 4
# claude plugin eval reads cases only from a folder below the plugin, and the package leaves them out.
# So this copies both to a scratch folder and runs there. It starts no real server: the cases use mocks.
# The results go to evals/results/.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

cp -R "$here/plugins/owlmastery" "$scratch/owlmastery"
mkdir "$scratch/owlmastery/evals"
for case in "$here"/evals/*/; do
  [ "$(basename "$case")" = results ] || cp -R "${case%/}" "$scratch/owlmastery/evals/"
done

out="$here/evals/results/$(date -u +%Y-%m-%dT%H-%M-%SZ)"
mkdir -p "$out"
cd "$scratch/owlmastery"
status=0
claude plugin eval . --ablation none --no-publish --trust-plugin --output-dir "$out" "$@" || status=$?
echo "results: $out"
exit "$status"
