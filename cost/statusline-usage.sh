#!/bin/bash
# Claude Code status line that also saves your plan usage to ~/.claude/usage-now.json.
# stdin: the status line JSON from Claude Code. stdout: one line of text.
JQ=$(command -v jq) || { echo "Claude (install jq)"; exit 0; }
input=$(cat)
out="${USAGE_FILE:-$HOME/.claude/usage-now.json}"
if printf '%s' "$input" | $JQ -e '(.rate_limits.five_hour.used_percentage // .rate_limits.seven_day.used_percentage) != null' >/dev/null 2>&1; then
  tmp="$out.$$"
  if printf '%s' "$input" | $JQ -c '{
      five_hour_used_pct: (.rate_limits.five_hour.used_percentage // null),
      five_hour_resets_at: (.rate_limits.five_hour.resets_at // null),
      seven_day_used_pct: (.rate_limits.seven_day.used_percentage // null),
      seven_day_resets_at: (.rate_limits.seven_day.resets_at // null),
      model: (.model.display_name // .model.id // null),
      written_at: (now | floor)
    }' > "$tmp" 2>/dev/null; then mv "$tmp" "$out"; else rm -f "$tmp"; fi
fi
line=$(printf '%s' "$input" | $JQ -r '
  [ (.model.display_name // "Claude"),
    (if .rate_limits.five_hour.used_percentage != null then "5h \(.rate_limits.five_hour.used_percentage | round)%" else empty end),
    (if .rate_limits.seven_day.used_percentage != null then "week \(.rate_limits.seven_day.used_percentage | round)%" else empty end)
  ] | join(" | ")' 2>/dev/null)
echo "${line:-Claude}"
exit 0
