# Cycle review — semiurgics (2026-12-30)

## Verdict

`inbox-triage` is **not** the only warranted cycle here. It is necessary for
agent-mail flow, but the repo's own center of gravity is slow digestion of
frames arriving in `work/inbox/`. The strongest missing rhythm is a bounded,
weekly semiurgic digestion pass. A monthly formalization pass is a plausible
second rhythm. A corpus-status pulse should remain optional unless the
steward wants a local oversight surface beyond hearthkeeper's registry.

## Already declared

- `inbox-triage hourly 00:00` — declared in `.agent/schedule` and described in
  `AGENTS.md`. This should stay. It covers `.agent/inbox/` only and does not
  digest domain feedstock in `work/inbox/`.

## Proposed options

### 1. `digest-work-inbox` — recommended

- **Suggested interval/day/gate:** `weekly 5 18:00` (Friday evening).
- **What it does:** inspect `work/inbox/` for undigested frames; choose the
  oldest or smallest frame; perform one bounded semiurgic digestion pass —
  presupposition probe, frame decomposition, causal-role labels, and a
  domain-bleed map; write the extraction artifact under `work/`; add or
  record the `digested:` linkage required by `AGENTS.md`. If the frame is too
  large, produce only a first-pass extraction and note the remaining work in
  the artifact. If no frames are present, receipt "nothing new".
- **What it must not do:** must not edit the raw frame in `work/inbox/`
  (it is evidence); must not revise `Semiurgics_Document.md`,
  `docs/dev/` canon, or the steward's `logos_love_and_trueing_*` voice; must
  not mass-process the inbox for velocity; must not promote material into
  `docs/dev/` unless the digestion artifact makes the promotion case and the
  steward has directed that promotion authority.
- **Repo evidence:** `AGENTS.md` defines frame digestion as the Semiurgist's
  core work and says a good session may produce one sharpened distinction,
  not a feature. `work/inbox/` currently holds two undigested frames:
  `2026-12-13-corrigibility-grip-and-promotion.md` and
  `2026-12-15-cogex-refactoring-meditation.md`. A search found no
  `digested:` markers or extraction artifacts for them. Without a clock,
  the central intake surface can remain feedstock rather than becoming
  semiurgic knowledge.

### 2. `memory-formalization-pass` — plausible second cycle

- **Suggested interval/day/gate:** `monthly 1 10:00` (first day of month,
  late morning).
- **What it does:** compare the newest digestion artifacts with
  `semiurgic_memory/types/SemiurgicMemoryTypes.hs`; identify one small
  formalization gap; advance exactly one of `schema/`, `extractor/`, or
  `tests/` by a small, reviewable increment; record what remains unmodeled.
  The pass should prefer precision over volume and may legitimately receipt
  "no increment warranted".
- **What it must not do:** must not rewrite the memory type core wholesale;
  must not treat the parked Haskell package as a software-delivery treadmill;
  must not force pseudo-formalism ahead of the underlying semiurgic
  distinctions; must not edit domain canon while formalizing it.
- **Repo evidence:** `AGENTS.md` says `semiurgic_memory/` is the scaffold for
  the memory system, with `types/SemiurgicMemoryTypes.hs` as the current
  formal core and `schema/`, `extractor/`, and `tests/` empty.
  `docs/dev/plan.md` explicitly calls for iterative movement between
  semiurgic analysis and refinement of the semiurgic tools/language. This is
  a genuine rhythm candidate, but it depends on digestion artifacts existing;
  it should probably be adopted only after `digest-work-inbox` has produced
  enough material to formalize.

### 3. `corpus-coherence-pulse` — optional, defer unless oversight needs it

- **Suggested interval/day/gate:** `monthly last 17:00`.
- **What it does:** write a short dated pulse under `.agent/` summarizing:
  open `.agent/questions/`, undigested `work/inbox/` frames, recently created
  digestion artifacts, active manuscript surfaces, and the next single
  distinction worth sharpening. This would be a status *proposal artifact*,
  not a standing `STATUS.md` contract.
- **What it must not do:** must not create or imply a `STATUS.md` obligation;
  must not duplicate hearthkeeper's registry; must not rank, score, or
  accelerate the steward's slow-corpus metaphysical work; must not edit the
  corpus itself.
- **Repo evidence:** there is no `README.md` or `STATUS.md` at repo root, and
  `AGENTS.md` explicitly says no `STATUS.md` contract exists yet while also
  permitting a status habit to be proposed rather than invented silently.
  The repo now has several active surfaces (`.agent/inbox/`,
  `.agent/questions/`, `work/inbox/`, `docs/dev/`, `semiurgic_memory/`), so a
  monthly coherence pulse may help cross-device continuity. Recommendation:
  defer unless the steward wants local visibility independent of
  hearthkeeper.

### 4. `repo-hygiene-audit` — optional, low priority

- **Suggested interval/day/gate:** `monthly 15 09:00`.
- **What it does:** inspect for stale generated clutter and report cleanup
  candidates only: macOS noise files, abandoned worktree branches, empty
  scaffold directories, or orphaned analysis artifacts. Output a list with
  proposed dispositions.
- **What it must not do:** must not delete files, branches, worktrees, or
  artifacts; must not rewrite history; must not treat exploratory manuscripts
  or parked scaffolds as clutter merely because they are old.
- **Repo evidence:** the repo carries several old `cascade/*` worktree
  branches and currently has a `docs/.DS_Store` noise file. This is real
  hygiene signal, but it is peripheral to semiurgics. Recommendation: do not
  adopt unless the steward wants a cross-repo hygiene pattern everywhere.

## Not recommended

- **Daily digestion:** too fast for the repo's explicit slow-corpus boundary
  and likely to reward throughput over precision.
- **Automatic promotion into `docs/dev/`:** promotion is a corpus judgment;
  the cycle may recommend, but should not canonize by default.
- **Inbox-only operation:** insufficient. `inbox-triage` keeps agent traffic
  moving, but does not perform the repo's defining work on `work/inbox/`.

## Suggested adoption order

1. Keep `inbox-triage hourly 00:00`.
2. Adopt `digest-work-inbox weekly 5 18:00` first.
3. Add `memory-formalization-pass monthly 1 10:00` after at least one or two
   digestion artifacts exist.
4. Defer `corpus-coherence-pulse` and `repo-hygiene-audit` unless the steward
   explicitly wants those oversight/hygiene surfaces.
