# Worked example: one week of "Sam" (invented)
Sam is invented. The numbers are realistic, not real. Sam is a freelance product designer with two clients, studies part-time, and has about 10 free hours a week. Sam uses Claude Code on a Pro-level plan.

## Setup (Sunday evening, 35 minutes)
- `CLAUDE.md` filled in (see `CLAUDE.md` in this folder).
- Four areas: `life` (supervisor), `clients`, `study`, `money`. Status files in `areas/`.
- Status line installed. First reading: 5-hour 4%, weekly 9%.

## The week
| Day | What happened | Usage after (weekly) |
|---|---|---|
| Sun | Week plan drafted from open tasks: 6 items, Friday kept free. Sam moved one item to next week. | 11% |
| Mon | Client A asked for a 3-screen change. `clients` drafted the reply and a task list; Sam approved the reply (lane: approve). | 17% |
| Tue | 02:00 night job skipped: "reading is 14 h old" (no session open since Monday). Correct behaviour; nothing lost. | 17% |
| Wed | `study` made a 20-minute plan for chapter 4 from the syllabus PDF; it read only the 2 pages it needed. | 21% |
| Thu | Big day: research for a new client pitch with 3 helpers (cheaper model for search, best model for the final page). Claude said the cost before starting: "about 12-15% of the week". It used 14%. | 38% |
| Thu night | Night job ran (weekly 38%, under the 50% cap): 2 items, 1 useful (a design-tool release that removes one manual export step). | 41% |
| Fri | Light day by rule. One approval tap: invoice to client B. | 41% |
| Sat | `money` filled the month's spending from a CSV export; flagged one subscription not used for 3 months. Sam cancelled it himself. | 45% |

## What went wrong, and the fix
1. **Mon: a long answer.** Sam asked "what do you think of this brief?" and got 900 words. Fix: rules file line "Default to SHORT answers" moved to the top. Answers dropped to 5-10 lines.
2. **Wed: the study session read the whole 200-page PDF first** (5-hour jumped to 26%). Fix: "Do not read long files whole" added to the session-start list in `CLAUDE.md`.
3. **Thu: the pitch draft quoted a competitor price without a link.** The checker run failed it; the second round had the link. That is the maker/checker rule working.

## The cost log row Sam wrote on Sunday
```
week_ending,weekly_used_pct,peak_5h_pct,biggest_user,night_jobs_run,one_change_next_week
2027-01-10,45,31,"Thu pitch research (3 helpers, 14%)",1,"read PDFs by section only"
```

## After four weeks (Sam's numbers)
- Normal week: 35-45% weekly. One research run with helpers: 12-15%. One night job: 2-3%.
- That leaves room for two night jobs a week and one big research day, without ever hitting the limit on a Thursday again.
