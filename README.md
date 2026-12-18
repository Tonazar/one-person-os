# One-Person OS: run your work and life on Claude Code, on a budget
A free starter kit, not a course. Copy the files, change the names, and you have a working setup in about 30 minutes.

## What is inside
| Folder | What it gives you |
|---|---|
| `01-weekly-workflow.md` | The week, day by day: what runs when, what you do, what Claude does. |
| `rules/CLAUDE.md` | A rules file template: how Claude must work with you (short answers, ask before outward steps, keep docs updated). |
| `areas/` | Split your life into 3-5 "areas" (one Claude session each), with a status-file template so nothing is lost between sessions. |
| `approvals/` | The approval rule: Claude prepares, you tap yes. Job-card template and a simple queue in plain folders. |
| `cost/` | Read your plan usage from the status line, a cost log, and the caps that stop you running out mid-week. Two small scripts. |
| `schedules/` | Night jobs that use spare allowance only, with a gate script that skips the run when usage is high. |
| `example/` | One worked week of an invented freelancer ("Sam"): files, numbers, what went wrong, what changed. |

## Start here (30 minutes)
1. Copy `rules/CLAUDE.md` into your main project folder. Fill in the 6 lines marked `<fill>`.
2. Pick your areas (`areas/README.md`). Make one status file per area from `areas/STATUS-TEMPLATE.md`.
3. Install the status line (`cost/README.md`, 2 commands). From now on you can see your 5-hour and weekly usage.
4. Read `01-weekly-workflow.md` once. Run it for one week, then fill in `cost/cost-log.csv`.
5. Only then add a night job (`schedules/`).

## What you need
- Claude Code with a subscription plan (Pro or Max). Everything also works on the API, with dollars instead of percentages.
- macOS or Linux. `jq` for the two cost scripts.
- No other tools, no servers, no accounts.

## What this is not
Not a prompt collection and not an agent framework. It is a way of working: small rules, written state, approvals, and a usage budget. It is what one person found works after months of daily use.

## Licence
MIT: use it, change it, share it.

---
Want this set up for you? I do it as a fixed-price service: [Upwork Project Catalog](UPWORK_CATALOG_LINK)
