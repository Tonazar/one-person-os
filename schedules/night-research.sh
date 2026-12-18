#!/bin/bash
# Night research on spare allowance. Run by cron/launchd; see README.md.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="${OUT_DIR:-$HOME/night-research}"; mkdir -p "$OUT"
bash "$HERE/spare-gate.sh" 2>>"$OUT/skipped.log" || { echo "$(date '+%F %R') $(tail -1 "$OUT/skipped.log")" >> "$OUT/runs.log"; exit 0; }
TOPICS=("new AI tools from the last 2 weeks that change how I work or earn"
        "small business ideas I can test alone in 2 weeks for under 100 USD"
        "remote roles in my field that pay clearly more than my current income")
week=$((10#$(date +%V))); day=$(date +%u)
topic="${TOPICS[$(( (week * 2 + (day == 4 ? 1 : 0)) % ${#TOPICS[@]} ))]}"
file="$OUT/$(date +%F)-items.md"
cd "$OUT" && claude -p --max-turns 25 --allowedTools "WebSearch,WebFetch,Write" "Topic: $topic.
About me: see ~/one-person-os/rules/CLAUDE.md 'Who I am' (read only those lines).
Write $file with AT MOST 3 items, best first; zero is fine ('No items this run' + the nearest miss).
Each item one line: what (max 25 words) | number: the deciding number | next: one free step under 1 hour that contacts nobody | source: a link you opened.
No generic advice, nothing you could not link to a dated source. Do not send, post or sign up for anything." >/dev/null 2>>"$OUT/errors.log"
echo "$(date '+%F %R') ran: $topic" >> "$OUT/runs.log"
