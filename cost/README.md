# Cost: see your usage, log it, cap it

On a subscription you do not pay per token, you run out. The two limits that matter are the **5-hour window** and the **weekly limit**. Running out of the weekly limit on a Thursday is the real cost. This folder makes both numbers visible and gives you caps.

## 1. See it (status line, 2 minutes)
Claude Code can run a script for its status line and passes it a JSON with your plan usage (`rate_limits.five_hour` and `rate_limits.seven_day`, with `used_percentage` and `resets_at`, on plans that report them).
```
cp statusline-usage.sh usage-now.sh ~/.claude/ && chmod +x ~/.claude/*.sh
```
Then in `~/.claude/settings.json`:
```json
{ "statusLine": { "type": "command", "command": "~/.claude/statusline-usage.sh" } }
```
You now see `Opus | 5h 7% | week 12%` under the prompt, and the script saves the numbers to `~/.claude/usage-now.json`.
Any session, script or night job can read them: `bash ~/.claude/usage-now.sh` prints
`5-hour: 7% (resets in 2.1 h) | weekly: 12% (resets in 5.3 h) | reading is 3 min old`.
The reading only updates while a session is open. An old reading is still useful: usage only goes up between readings, so a low old number plus a margin is safe; an unknown number means "do not start".

## 2. Log it (5 minutes a week)
Fill one row of `cost-log.csv` every Sunday: weekly % at the end of the week, what used most, and one change for next week. After 4 weeks you know what a "normal" week costs and what one research run or one build costs. That is the number that lets you plan.

## 3. Cap it
| Weekly used | Rule |
|---|---|
| under 60% | Normal. Helpers allowed; say the cost first for big runs. |
| 60-80% | No helpers without asking. Legwork on the cheaper model. |
| over 80% | Only what you ask for. No night jobs. |
Night jobs have their own, stricter caps (`schedules/`).

## What actually saves usage (from a year of logs)
1. **Short answers by rule.** The rules file line "short answers unless asked" is the biggest single saving.
2. **Do not read long files whole.** Grep or read a section. Everything read stays in the context and is re-sent with every message.
3. **Delegate reading.** A helper reads 20 pages and returns 10 lines; your main session stays small.
4. **Cheaper model for legwork** (search, fetch, extract); the best model only for judgement and final answers.
5. **Start fresh sessions** for new topics instead of one endless session.
6. **Kill runaway loops**: give every helper and night job a turn and time limit.
7. **Never let tests or scripts call a paid model by accident.** Guard any script that calls a paid API (it once ran on every test run and nobody noticed for a week).
