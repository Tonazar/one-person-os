# The weekly workflow

The idea in one line: **Claude does the legwork in sessions that remember nothing, so the memory lives in files you can read.** Three kinds of file carry everything: the rules file (how to work), status files (where each area stands), and a short "now" page (what matters this week).

## The shape of a week
| When | You | Claude |
|---|---|---|
| Sunday, 20 min | Read the week plan, accept or change it. Answer the research items yes / no / maybe. | Drafts the week from open tasks and deadlines; lists last week's night-job results. |
| Each morning, 2 min | Read one short brief. | Writes the brief: today's 1-3 things, anything waiting for your yes. |
| Work blocks | Talk to ONE session (your "supervisor"). | The supervisor passes work to the area sessions and brings results back. |
| Evenings, optional | Approve or reject what is waiting. | Prepares drafts, never sends them. |
| Nights (Tue, Thu) | Nothing. | Night jobs run only if usage is under the caps (`schedules/`). |
| Friday | Light day by rule. | No new work is proposed. |

## The five rules that make it work
1. **One door.** You talk to one session. It routes work to the areas and reports back. You never have to remember which session knows what.
2. **Write it down as it happens.** Every decision, number and date goes into the status file of its area in the same session, not at the end. A crash or a new session loses nothing.
3. **Claude prepares, you approve.** Anything that leaves your machine (an email, a post, a payment, a deploy, an order) waits for your explicit yes. See `approvals/`.
4. **Small answers by default.** Short, plain answers unless you ask for detail. Long answers cost tokens and attention.
5. **Budget before work.** Before a big job (research with helpers, a long build) Claude reads the usage and says what it will cost. See `cost/`.

## A normal day, concretely
- 08:00 brief: "Today: invoice client B (draft ready, tap Send). Study 30 min (chapter 4). Waiting for you: 1 proposal."
- 12:30 you, in the supervisor session: "find out if the client's new deadline still works with my study plan."
- The supervisor asks the work area, reads the study area's status file, answers in 4 lines, and writes the decision into both status files.
- 21:00 one approval tap. Done.

## What to keep small
- The "now" page: under one screen. If it grows, move old parts to an archive file.
- Status files: five sections only (Now / Waiting on me / Next / Inbox / Log). Newest first.
- Night jobs: two a week at most, until you have measured what one costs.
