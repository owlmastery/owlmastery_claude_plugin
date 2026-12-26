#!/usr/bin/env bash
# Tests the story page of the report skill: scripts/story.sh with every awk on this computer, story.ps1 when
# PowerShell is there, and what the page draws when node is. It writes only into a scratch folder.
# Usage: scripts/test-story.sh
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
report="$here/plugins/owlmastery/skills/report"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
status=0
checks=0

# Two made-up stories of different kinds: one stock, and two indexes with a < in a text.
cat > "$scratch/stock.json" <<'JSON'
{"v":1,"example":true,"title":"NVDA: price and level crossed","lead":"NVDA closed below its HVL. It took both: the price slipped and the HVL went up.","date":"2026-11-27","parts":[{"type":"numbers","title":"The day in numbers","items":[{"label":"Close","value":"$178.62"},{"label":"Change","value":"-1.53%","tone":"down","note":"from $181.40 on Nov 25"},{"label":"Volume","value":"98.2M","note":"20-day average: 187.7M"},{"label":"Net gamma exposure","value":"-$412.4M","note":"per $1 move"}]},{"type":"text","title":"What happened","text":"The market was closed on Thursday for Thanksgiving, and Friday was a short day. NVDA slipped $2.78 on about half its usual volume.\n\nThe price stayed well inside its two outer levels: put support at $170 and call resistance at $190."},{"type":"levels","title":"The levels, before and after","date":"2026-11-27","close":178.62,"putSupport":170,"hvl":180,"callResistance":190,"before":{"date":"2026-11-25","close":181.4,"putSupport":170,"hvl":175,"callResistance":190}},{"type":"text","title":"What changed","text":"- The HVL rose from $175 to $180. That put it above the close.\n- Friday's close is still above the old HVL of $175, so the price did not break it.\n- Put support and call resistance did not move.\n\nA close below the HVL can come with larger moves. It does not say in which direction."},{"type":"graph","title":"See it by strike","about":"The gamma graph shows which strikes hold the exposure behind these levels.","url":"https://owlmastery.com/ticker?symbol=NVDA&view=ticker&gamma=1b&graph=gamma"}]}
JSON
cat > "$scratch/indexes.json" <<'JSON'
{"v":1,"example":true,"title":"Two indexes above their HVL","lead":"SPX and NDX both closed higher on Wednesday. Each sits \u003c 1% above its HVL.","date":"2026-12-23","parts":[{"type":"text","title":"In short","text":"- SPX gained 0.40% and NDX 0.60%.\n- Both have call resistance above and put support below.\n- For both, the HVL is the nearest of the three levels."},{"type":"levels","title":"SPX","text":"The HVL is $40.12 under the close.","close":6890.12,"putSupport":6800,"hvl":6850,"callResistance":7000},{"type":"graph","about":"SPX with its price, levels and gamma on one page.","url":"https://owlmastery.com/ticker?symbol=SPX&view=ticker&graph=levels"},{"type":"levels","title":"NDX","text":"In percent, NDX has more room on both sides.","close":25410.5,"putSupport":25000,"hvl":25200,"callResistance":26000},{"type":"numbers","title":"Side by side","items":[{"label":"SPX to its HVL","value":"0.58%","note":"below the close"},{"label":"NDX to its HVL","value":"0.83%","note":"below the close"},{"label":"SPX net gamma","value":"+$1.25B","note":"per $1 move"}]}]}
JSON
# A list and a market, on several lines, with every field that can be left out left out or null.
cat > "$scratch/market.json" <<'JSON'
{
  "v": 1, "example": true, "title": "Semis and the market", "date": "2026-12-23",
  "parts": [
    {"type": "numbers", "title": "My Semis list", "items": [
      {"label": "NVDA", "value": "$190.10", "note": "+1.20%, above its HVL", "tone": "up"},
      {"label": "AMD", "value": "$221.40", "note": "-0.80%, below its HVL", "tone": "down"},
      {"label": "IV rank of MU", "value": null}]},
    {"type": "text", "text": "Of the market, 61% closed above its HVL."},
    {"type": "levels", "title": "RUT", "close": 2510.4, "putSupport": 2450, "hvl": null, "callResistance": 2600},
    {"type": "graph", "url": "https:\/\/owlmastery.com/lists"}
  ]
}
JSON

story() { # name, with the JSON in $scratch/in; sets out and code
  code=0
  if [ "$runner" = pwsh ]; then
    out="$(cd "$folder" && NAME="$1" IN="$scratch/in" SCRIPT="$report/scripts/story.ps1" pwsh -NoProfile -Command \
      '[IO.File]::ReadAllText($env:IN) | & $env:SCRIPT $env:NAME; exit $LASTEXITCODE' 2>&1)" || code=$?
  else
    out="$(cd "$folder" && PATH="$scratch/$runner:$PATH" bash "$report/scripts/story.sh" "$1" < "$scratch/in" 2>&1)" || code=$?
  fi
}
wrong() { echo "$runner: $1: $out"; status=1; }

# A story that is written: the template, the same JSON with \u003c for <, and the end of the block.
writes() { # what is tested, name, file it becomes, JSON
  checks=$((checks + 1))
  printf '%s\n' "$4" > "$scratch/in"
  story "$2"
  if [ "$code" -ne 0 ] || [ ! -f "$folder/$3" ]; then wrong "$1"; return; fi
  { cat "$report/assets/story.html"; printf '%s\n' "$4" | sed 's/</\\u003c/g'; echo '</script>'; } > "$scratch/want"
  cmp -s "$scratch/want" "$folder/$3" || wrong "$1: another page than expected"
  case "$out" in "Wrote "*"/$3"*) ;; *) wrong "$1: does not name the file" ;; esac
}
# A story that is refused, with a message that names the fault, and no file.
refuses() { # what is tested, name, words of the message, JSON
  checks=$((checks + 1))
  printf '%s\n' "$4" > "$scratch/in"
  before="$(ls -A "$scratch" "$folder")"
  story "$2"
  [ "$code" -eq 1 ] || wrong "$1: ended with $code"
  case "$out" in "No page was written."*"$3"*) ;; *) wrong "$1: does not say '$3'" ;; esac
  [ "$before" = "$(ls -A "$scratch" "$folder")" ] || wrong "$1: left a file"
}
with() { printf '{"v":1,"title":"T","date":"2026-11-27","parts":[%s]}' "$1"; }
text() { with "{\"type\":\"text\",\"text\":\"$1\"}"; }
levels='"type":"levels","close":100,"putSupport":90,"hvl":95'

all() {
  folder="$scratch/pages of $runner"
  mkdir "$folder"
  writes 'a stock' nvda-story nvda-story.html "$(cat "$scratch/stock.json")"
  writes 'two indexes' indexes indexes.html "$(cat "$scratch/indexes.json")"
  writes 'a list and the market' market market.html "$(cat "$scratch/market.json")"

  writes 'code in a text' code code.html "$(text '</script><script>window.pwned=1</script><!--<img src=x onerror=\"window.pwned=2\">')"
  checks=$((checks + 1))
  [ "$(grep -c '</script>' "$folder/code.html")" = "$(($(grep -c '</script>' "$report/assets/story.html") + 1))" ] || wrong 'a text ended the data block'
  writes 'quotes, an emoji and Cyrillic' letters letters.html "$(text "It's \\\"high\\\" \\\\ 🦉 Ниво изнад цене \\ud83e\\udd89")"
  checks=$((checks + 1))
  printf '\357\273\277%s\r\n' "$(text a)" > "$scratch/in"
  story mark
  { cat "$report/assets/story.html"; text a; printf '\n</script>\n'; } | cmp -s - "$folder/mark.html" || wrong 'a byte order mark and a Windows line end'
  writes 'an escaped field name' escaped escaped.html "$(with '{"t\u0079pe":"text","text":"a"}')"

  writes 'a name with spaces' 'my NVDA story' 'my NVDA story.html' "$(text a)"
  writes 'a name in Cyrillic' 'моја прича' 'моја прича.html' "$(text a)"
  writes 'a name with .html' page.html page.html "$(text a)"
  cp "$folder/page.html" "$scratch/kept"
  writes 'a taken name' page page-2.html "$(text b)"
  case "$out" in *'page.html was there already and is unchanged'*) ;; *) wrong 'does not say that the name was taken' ;; esac
  writes 'a name taken twice' page page-3.html "$(text c)"
  cmp -s "$scratch/kept" "$folder/page.html" || wrong 'the first page was changed'
  ln -s "$scratch/nowhere" "$folder/link.html"
  writes 'a name that is a link to nowhere' link link-2.html "$(text a)"
  [ ! -e "$scratch/nowhere" ] || wrong 'wrote through a link'

  for name in ../page a/b 'a\b' /tmp/page .. .hidden -n '' 'a ' 'a:b' $'a\nb'; do
    refuses "the name '$name'" "$name" 'name' "$(text a)"
  done

  refuses 'nothing' x 'broken in line 1: a value belongs here' ''
  refuses 'a cut story' x 'broken in line 1' '{"v":1,"title":"T"'
  refuses 'a comma too many' x 'a field name in double quotes' '{"v":1,}'
  refuses 'a bare quote in a text' x 'a quote inside a text' "$(text 'the "high" one')"
  refuses 'a line break in a text' x 'the end of its line' "$(text $'a\nb')"
  refuses 'a wrong backslash' x 'backslash' "$(text 'a\x')"
  refuses 'single quotes' x 'a field name in double quotes' "{'v':1}"
  refuses 'words after the story' x 'ended before this' "$(text a) and more"
  refuses 'the line of a fault' x 'broken in line 3' $'{"v":1,\n"title":"T",\n"date" "2026-11-27"}'
  refuses 'a list as the story' x 'The story must be an object' '[1]'

  refuses 'no title' x 'The story has no "title".' '{"v":1,"date":"2026-11-27","parts":[{"type":"text","text":"a"}]}'
  refuses 'no parts' x '"parts" must be a list' '{"v":1,"title":"T","date":"2026-11-27","parts":[]}'
  refuses 'no level' x 'Part 1 (levels) has no "callResistance". Write null when there is none.' "$(with "{$levels}")"
  refuses 'no value' x 'Part 1 (numbers), item 1 has no "value".' "$(with '{"type":"numbers","items":[{"label":"a"}]}')"
  refuses 'an unknown field' x 'The story has the unknown field "html". It can have: v, title, date, parts, lead, example.' '{"v":1,"html":"<b>","title":"T","date":"2026-11-27","parts":[{"type":"text","text":"a"}]}'
  refuses 'an unknown field of a part' x 'Part 1 (levels) has the unknown field "Hvl".' "$(with "{$levels,\"callResistance\":110,\"Hvl\":95}")"
  refuses 'an unknown field of the prior levels' x 'Part 1 (levels), before has the unknown field "gammaWall".' "$(with "{$levels,\"callResistance\":110,\"before\":{\"date\":\"2026-11-25\",\"close\":1,\"putSupport\":1,\"hvl\":1,\"callResistance\":1,\"gammaWall\":1}}")"
  refuses 'an unknown part' x 'Part 1: "type" must be' "$(with '{"type":"chart"}')"
  refuses 'the name of another thing as a part' x 'Part 1: "type" must be' "$(with '{"type":"item","label":"a","value":"b"}')"
  refuses 'a field twice' x 'more than once: "title"' '{"v":1,"title":"T","title":"U","date":"2026-11-27","parts":[{"type":"text","text":"a"}]}'
  refuses 'an empty text' x '"text" must be a text' "$(text ' ')"
  refuses 'a price in quotes' x '"callResistance" must be a price' "$(with "{$levels,\"callResistance\":\"110\"}")"
  refuses 'a price of 0' x '"callResistance" must be a price' "$(with "{$levels,\"callResistance\":0}")"
  refuses 'a day that does not exist' x '"date" must be a date' '{"v":1,"title":"T","date":"2026-02-30","parts":[{"type":"text","text":"a"}]}'
  refuses 'a wrong tone' x '"tone" must be' "$(with '{"type":"numbers","items":[{"label":"a","value":"b","tone":"red"}]}')"
  for url in 'javascript:alert(1)' https://owlmastery.com.evil.example/ https://owlmastery.com@evil.example/ http://owlmastery.com/ticker; do
    refuses "the link $url" x '"url" must be a link that starts with https://owlmastery.com/' "$(with "{\"type\":\"graph\",\"url\":\"$url\"}")"
  done
  refuses 'three faults at once' x 'Part 2: "type"' '{"v":2,"date":"2026-11-27","parts":[{"type":"text","text":1},{}]}'
  case "$out" in *'"v" must be 1'*'no "title"'*'"text" must be a text'*) ;; *) wrong 'does not name every fault' ;; esac
}

# The same folder of commands, but for its awk.
runners=""
for name in awk gawk mawk original-awk busybox; do
  path="$(command -v "$name")" || continue
  if [ "$name" != awk ] && [ "$path" -ef "$(command -v awk)" ]; then continue; fi
  mkdir "$scratch/$name"
  if [ "$name" = busybox ]; then
    printf '#!/bin/sh\nexec "%s" awk "$@"\n' "$path" > "$scratch/$name/awk"
    chmod +x "$scratch/$name/awk"
  else
    ln -s "$path" "$scratch/$name/awk"
  fi
  runners="$runners $name"
done
if command -v pwsh > /dev/null; then runners="$runners pwsh"; else echo "no pwsh here: story.ps1 did not run"; fi
for runner in $runners; do all; done

# A folder that cannot be written to. Root can write anywhere.
if [ "$(id -u)" -ne 0 ]; then
  runner=awk folder="$scratch/closed"
  mkdir "$folder" && chmod 555 "$folder"
  refuses 'a closed folder' x 'cannot be written to' "$(text a)"
fi

if command -v node > /dev/null; then
  checks=$((checks + 1))
  node "$here/scripts/test-story-page.mjs" "$report/assets/story.html" || status=1
else echo "no node here: what the page draws was not tested"; fi

# Both scripts have the same fields.
fields() { sed -n '/story v=1 /,/^graph type=/p' "$1" | sed "s/^fields='//; s/'\$//"; }
checks=$((checks + 1))
[ -n "$(fields "$report/scripts/story.sh")" ] && [ "$(fields "$report/scripts/story.sh")" = "$(fields "$report/scripts/story.ps1")" ] ||
  { echo 'story.sh and story.ps1 know other fields'; status=1; }
checks=$((checks + 1))
! LC_ALL=C grep -q '[^ -~]' "$report/scripts/story.ps1" || { echo 'story.ps1 is not plain ASCII'; status=1; }

[ "$status" -eq 0 ] && echo "story page: $checks checks passed with$runners"
exit "$status"
