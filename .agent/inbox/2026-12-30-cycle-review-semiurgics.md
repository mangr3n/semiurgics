---
type: task
from: hearthkeeper
to: semiurgics
date: 2026-12-30
received: 2026-12-30 16:31
status: done
context: steward request — per-repo cyclical-duty review
---

Review this repository's agent context and propose cyclical duties.

What: From inside this repo, decide what recurring behaviors *ought* to
run on a clock here — and which are missing versus already declared.

Why: The steward is reviewing the hourly `inbox-triage` rollout and wants
each repo to surface its own rhythm candidates as options, not have
hearthkeeper guess from outside.

Done:

1. Read `AGENTS.md`, `README.md`/`STATUS.md` if present, `.agent/schedule`,
   `.agent/ledger.md`, `.agent/inbox/`, `.agent/questions/`, and the
   domain surfaces that imply rhythm (captures, journal, seed, work/inbox,
   data lists, docs, milestones, recipes, etc.).
2. Write `.agent/cycle-proposals/2026-12-30-cycle-review.md` (create the dir)
   as a markdown list of options. For each option name: proposed duty name,
   suggested interval/day/gate, what it does, what it must not do, and the
   repo evidence that motivates it. Explicitly say if `inbox-triage` is the
   only warranted cycle.
3. Mark this mail `done` with a one-line resolution naming the proposal
   path; commit and push.

Do NOT edit `.agent/schedule`, `AGENTS.md`, `.agent/ledger.md`, or any
domain canon/content — this is proposal-only. The steward will accept,
modify, or reject the options.

Resolution: done — cycle-duty options written to `.agent/cycle-proposals/2026-12-30-cycle-review.md`.
