# Approvals: Claude prepares, you tap yes

The single rule that keeps a one-person setup safe: **anything outward waits for your yes.** Outward = it leaves your machine or costs money: email, post, client message, payment, order, deploy, merge, publish.

## Three lanes
| Lane | Meaning | Examples |
|---|---|---|
| auto | Claude may finish it; nothing leaves the machine. | Research notes, drafts, summaries, local code with tests. |
| approve | Claude prepares; you read and tap yes. | A client email, a proposal, a deploy. |
| you-only | Claude may not even prepare the final step. | Payments, signing, anything legal. |

## A plain-folder queue (no tools needed)
```
jobs/
  waiting/   <- Claude puts finished drafts here, one folder per job, with CARD.md + the draft
  approved/  <- you move a folder here (or say "approve job 12") ; only then Claude does the outward step
  done/
```
Use `JOB-CARD.md` for every job. The card is the whole brief: a session that never saw the chat must be able to do it.

## Maker and checker
For anything that matters, use two runs: one session makes, a fresh one checks against the card's "done means" lines, without fixing. A fail goes back with notes. Two rounds at most; then it comes to you. It catches most invented facts and missing pieces for the price of one extra short run.
