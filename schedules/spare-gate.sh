#!/bin/bash
# Exit 0 = spare allowance is free, run the job. Exit 1 = skip (reason on stderr).
# Caps can be changed with env vars. Needs jq and ~/.claude/usage-now.json (see cost/).
WEEK_CAP=${WEEK_CAP:-50}; FIVE_CAP=${FIVE_CAP:-30}; MAX_AGE_H=${MAX_AGE_H:-12}
DAYS=${DAYS:-"1 2 3 4"}; FROM_H=${FROM_H:-1}; TO_H=${TO_H:-6}
f="${USAGE_FILE:-$HOME/.claude/usage-now.json}"
dow=$(date +%u); hour=$((10#$(date +%H)))
[[ " $DAYS " == *" $dow "* ]] && (( hour >= FROM_H && hour < TO_H )) || { echo "skip: outside the night window" >&2; exit 1; }
[ -s "$f" ] || { echo "skip: no usage reading" >&2; exit 1; }
read -r week five age <<<"$(jq -r --argjson now "$(date +%s)" '
  [ (if .seven_day_resets_at != null and $now >= .seven_day_resets_at then 0 else (.seven_day_used_pct // 999) end),
    (if .five_hour_resets_at != null and $now >= .five_hour_resets_at then 0 else (.five_hour_used_pct // 999) end),
    ((($now - (.written_at // 0)) / 3600) | floor) ] | @tsv' "$f")"
(( age > MAX_AGE_H )) && { echo "skip: reading is ${age} h old" >&2; exit 1; }
(( ${week%.*} >= WEEK_CAP )) && { echo "skip: weekly ${week}%" >&2; exit 1; }
(( ${five%.*} >= FIVE_CAP )) && { echo "skip: 5-hour ${five}%" >&2; exit 1; }
exit 0
