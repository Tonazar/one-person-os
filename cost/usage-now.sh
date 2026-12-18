#!/bin/bash
# Prints the last saved plan usage (written by statusline-usage.sh). Run it before big jobs.
JQ=$(command -v jq) || { echo "NO DATA: install jq"; exit 0; }
f="${USAGE_FILE:-$HOME/.claude/usage-now.json}"
[ -s "$f" ] || { echo "NO DATA: no usage reading saved yet (open a Claude Code session once)"; exit 0; }
$JQ -r --argjson now "$(date +%s)" '
  def win(u; r):
    if u == null then "unknown"
    elif (r != null and $now >= r) then "reset since the reading (was \(u | round)%)"
    else "\(u | round)%" + (if r != null then " (resets in \((((r - $now) / 360) | floor) / 10) h)" else "" end)
    end;
  "5-hour: " + win(.five_hour_used_pct; .five_hour_resets_at)
  + " | weekly: " + win(.seven_day_used_pct; .seven_day_resets_at)
  + " | reading is \((($now - .written_at) / 60) | floor) min old"
  + (if ($now - .written_at) > 3600 then " (STALE: other sessions may have used more since)" else "" end)
' "$f" 2>/dev/null || echo "NO DATA: usage file unreadable"
