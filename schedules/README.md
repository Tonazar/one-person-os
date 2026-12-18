# Night jobs on spare allowance

If you rarely use your full weekly limit, the unused part is wasted. A night job turns it into research you read on Sunday. The rule: **it runs only when you would not have used the allowance anyway, and never pushes you toward the limit.**

## The caps (skip the run if any is true)
- Weekly used 50% or more.
- 5-hour used 30% or more.
- The usage reading is older than 12 hours (unknown = skip).
- Outside the night window (default Mon-Thu, 01:00-05:59 local time). Fri-Sun is left free for your own heavy days.
`spare-gate.sh` checks all of these and exits 1 when the job must not run.

## One job, end to end
```
# crontab -e  (Tue and Thu at 02:00)
0 2 * * 2,4  bash ~/one-person-os/schedules/night-research.sh
```
`night-research.sh` runs the gate, picks this week's topic from a rotation, runs Claude Code headless with a turn limit and only file tools, and writes one dated file. Nothing is sent anywhere.
A Mac that sleeps at 02:00 skips the run; that is fine. (launchd with `StartCalendarInterval` runs it at wake instead.)

## Measure the first run
Note the weekly % before and after the first run (`usage-now.sh`), write it in `cost/cost-log.csv`, and keep two runs a week until you know the number.

## Make the output useful
The prompt in `night-research.sh` asks for at most 3 items, each with a source link, a deciding number and one next step under an hour. Zero items is allowed. Without that rule you get long generic lists that you stop reading in two weeks.
