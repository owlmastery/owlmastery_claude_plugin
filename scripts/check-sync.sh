#!/usr/bin/env bash
# Checks that the skills match across their copies, and their descriptions, allowed tools and version.
# Usage: scripts/check-sync.sh [--same-version] [path to the Codex plugin repository] [path to the Owl Mastery repository]
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
plugin="$here/plugins/owlmastery"
skills="$plugin/skills"
status=0
same_version=""
if [ "${1:-}" = --same-version ]; then same_version=1; shift; fi
fail() { echo "$1"; status=1; }

# Some apps cut a description at about 410 characters, so what a skill is not for must be said by character 400.
not_for_in_time() { # name, description
  local before="${2%%Not for *}" sentence end
  [ "$before" != "$2" ] || return 0 # none, as in config
  sentence="${2#"$before"}"
  sentence="${sentence%%. *}"
  end=$((${#before} + ${#sentence}))
  [ "$end" -eq "${#2}" ] || end=$((end + 1)) # the full stop
  [ "$end" -le 400 ] || fail "the \"Not for\" sentence of $1 ends at character $end, after 400"
}

# Every skill's references/connect.md is the same file.
first=""
for f in "$skills"/*/references/connect.md; do
  if [ -z "$first" ]; then first="$f"; continue; fi
  if ! cmp -s "$first" "$f"; then
    echo "differs from $first: $f"
    status=1
  fi
done

# The Codex copy differs only in frontmatter lines, and in the agents/ folder a skill can have there. In config it
# stands in for disable-model-invocation. With --same-version, two repositories at different versions are not compared:
# a pull request in one comes before the other's.
version_of() { sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$1" | head -n 1; }
version="$(version_of "$plugin/.claude-plugin/plugin.json")"
codex="${1:-$here/../owlmastery_openai_plugin}"
codex_version=""
[ ! -d "$codex/plugins/owlmastery/skills" ] || codex_version="$(version_of "$codex/plugins/owlmastery/.codex-plugin/plugin.json")"
if [ -n "$codex_version" ] && [ -n "$same_version" ] && [ "$codex_version" != "$version" ]; then
  echo "the Codex plugin is at $codex_version, this one at $version; skipped that check"
elif [ -n "$codex_version" ]; then
  extra="$(diff -r "$skills" "$codex/plugins/owlmastery/skills" | grep -E '^([<>]|Only in|Binary files)' | grep -v -E '^< (allowed-tools|argument-hint|disable-model-invocation):|^Only in .*/skills/[a-z]+: agents$' || true)"
  if [ -n "$extra" ]; then
    echo "the Codex skills differ beyond the frontmatter:"
    diff -r "$skills" "$codex/plugins/owlmastery/skills" || true
    status=1
  fi
else
  echo "no Codex repository at $codex; skipped that check"
fi

# Each plugin sends its version to the server, which tells the user of an old one to update. The Claude plugin
# sends it through headersHelper: a changed "headers" value would sign every user out at each update.
sent_by() { sed -n 's/.*"X-OwlMastery-Plugin": *"\([^"]*\)".*/\1/p' "$1" | head -n 1; }
check_version() { # name, plugin.json, the file with the header
  local want="$1/$(version_of "$2")" sent
  sent="$(sent_by "$3")"
  if [ "$sent" != "$want" ]; then
    echo "$3 sends '$sent', not '$want'"
    status=1
  fi
}
check_version claude "$here/plugins/owlmastery/.claude-plugin/plugin.json" "$here/plugins/owlmastery/mcp-headers.json"
if [ -d "$codex/plugins/owlmastery/skills" ]; then
  check_version codex "$codex/plugins/owlmastery/.codex-plugin/plugin.json" "$codex/plugins/owlmastery/.mcp.json"
fi

# The version is the same everywhere.
top="$(sed -n 's/^## \([0-9][0-9.]*\).*/\1/p' "$here/CHANGELOG.md" | head -n 1)"
[ "$top" = "$version" ] || fail "CHANGELOG.md starts at '$top', not '$version'"
grep -q "the plugin, version $version;" "$skills/start/SKILL.md" || fail "skills/start/SKILL.md does not give version $version"
if [ -f "$plugin/plugin.json" ]; then
  [ "$(version_of "$plugin/plugin.json")" = "$version" ] || fail "plugin.json is not at $version"
fi
if [ -f "$plugin/mcp.json" ]; then
  [ "$(sent_by "$plugin/mcp.json")" = "copilot/$version" ] || fail "mcp.json does not send copilot/$version"
fi

# Every skill allows every read-only tool, so a question that leaves a skill's own ground is not stopped by a prompt.
reads="get_preferences browse_memory search_tickers get_ticker_levels get_gamma_exposure get_gamma_history get_greek_exposure get_greek_history get_contract_greeks get_greek_term get_open_interest get_volatility compare_volatility get_market_overview get_sectors get_market_gamma get_market_gamma_history list_watchlists screen_tickers screen_volatility show_market show_screen show_comparison show_watchlist show_price_chart show_gamma_chart show_volatility_chart show_probability show_greeks show_gex_explorer draft_support_ticket"

# Settings are saved without a prompt only by config, notes and files only by memory and report. A list is never saved,
# and a support ticket never sent, without one.
for f in "$skills"/*/SKILL.md; do
  name="$(basename "$(dirname "$f")")"
  allowed="$(sed -n '/^allowed-tools:/p' "$f")"
  for tool in $reads; do
    case "$allowed " in *"__$tool "*) ;; *) fail "$name does not allow the read-only tool $tool" ;; esac
  done
  case "$allowed" in *apply_watchlist_change*|*set_suggestions_for_everyone*|*send_support_ticket*) fail "$name must not allow a tool that saves or sends without a prompt" ;; esac
  if [ "$name" != config ]; then
    case "$allowed" in *update_preferences*) fail "$name must not allow update_preferences: only config does" ;; esac
  fi
  if [ "$name" != memory ] && [ "$name" != report ]; then
    case "$allowed" in *update_memory*) fail "$name must not allow update_memory: only memory and report do" ;; esac
  fi
  description="$(sed -n 's/^description: *"\(.*\)"$/\1/p' "$f" | sed 's/\\"/"/g')"
  length="$(printf '%s' "$description" | wc -m | tr -d ' ')"
  [ "$length" -gt 0 ] || fail "$name has no description in quotes"
  [ "$length" -le 1024 ] || fail "the description of $name has $length characters, more than 1,024"
  not_for_in_time "$name" "$description"
done

# The evals stay outside the package.
[ ! -e "$plugin/evals" ] || fail "plugins/owlmastery holds an evals folder, which would ship with the plugin"

# The learn skill's terms are generated from the site's glossary. This needs bun and the site's node_modules.
app="${2:-}"
if [ -n "$app" ]; then
  terms="$(mktemp)"
  trap 'rm -f "$terms"' EXIT
  if ! (cd "$app/frontend" && bun scripts/plugin-terms.ts) > "$terms"; then
    echo "could not generate the terms from $app"
    status=1
  elif ! cmp -s "$terms" "$skills/learn/references/terms.md"; then
    echo "skills/learn/references/terms.md is behind the site: generate it again with frontend/scripts/plugin-terms.ts"
    status=1
  fi
fi

[ "$status" -eq 0 ] && echo "skills in sync"
exit "$status"
