# Emotion as Goal-Conflict-Resolution Mechanism

*Conversation — 2027-01-01*

Dropped mid-session by the steward while working on
`docs/dev/haskell_as_thought_notation.md` (the Haskell-as-notation
working document). Filed for semiurgic digestion.

## The claim (as spoken)

> OK, I think I just realized that positive and negative emotion are
> essentially goal conflict resolution mechanisms.

## What surfaced in the exchange

Two readings of the claim, distinguished:

- **Emotion as signal** (weak): affect *reports* the state of
  goal-conflict resolution — negative = conflict detected, positive =
  conflict resolved. Emotion is the instrument panel; the cybernetic
  reading.
- **Emotion as mechanism** (strong, the steward's): affect *does* the
  resolving — it is the arbitration layer that decides which goal
  governs behavior when goals cannot all win.

The strong reading explains the valence asymmetry:

- **Negative emotions force resolution** — fear, anger, guilt each
  narrow the option space until one goal wins.
- **Positive emotions consolidate** — they mark "this resolution held;
  reinforce it," which is why joy feels like settling rather than
  deciding.
- **Grief as the vertical case** — conflict between a goal (the person
  is present) and reality (they are not), unresolvable by any action;
  the resolution must run vertically, revising the goal-set itself
  rather than picking within it. Directly parallel to
  horizontal/vertical distillation in the
  `2026-12-13-corrigibility-grip-and-promotion` frame.

Presupposition probe (seeded, incomplete):

1. The agent hosts multiple goals that can conflict — no conflict, no
   need for the mechanism.
2. Goals cannot arbitrate themselves; the arbiter operates below
   deliberation — fast, pre-rational.
3. The arbitration must be felt — the felt quality is how the
   mechanism recruits the whole organism (attention, posture, memory)
   behind the winning goal.

The claim mapped onto the notation document's `Attempt` type almost
literally:

```haskell
data Attempt
  = Constructed Term        -- positive emotion: resolution achieved
  | Obstructed  Obstruction -- negative emotion: conflict forcing resolution
  | Undecidable             -- anxiety: conflict with no available resolution
```

- Negative affect = `Obstructed` propagating its obstruction to attention.
- Positive affect = `Constructed` being reinforced.
- Anxiety / rumination = `Undecidable` looping.

Testable corollary offered: *an emotion that cannot be resolved by
picking among goals demands goal-revision* — chronic negative affect is
a stuck arbitration, not a wrong feeling.

## Corpus hooks

- `Semiurgics_Document.md` already defines **regret** as arising "when
  actual known effects are valued less than expected ones" — a post-hoc
  conflict verdict; canon-adjacent support.
- `2026-12-13-corrigibility-grip-and-promotion` frame: preference,
  teleology, horizontal vs vertical distillation — grief above is the
  vertical case.
- `2026-12-15-cogex-refactoring-meditation` frame: the "building vs
  mining" tension and ratchet-vs-flexibility are themselves describable
  as goal conflicts — candidate application domain.
- `docs/dev/models/` — action theory material (Mises: action is
  purposeful behavior; revealed preference) is the natural neighboring
  frame for goal-conflict arbitration.

## Notes for digestion

- Candidate falsifiers / edge cases worth probing: emotions with no
  obvious prior goal conflict — awe, nostalgia, curiosity, humor,
  contentment. Does the claim generalize (all affect is
  arbitration-shaped) or does it need scoping (some affect is
  arbitration, some is e.g. novelty/scope signaling)?
- Mechanism vs signal needs a sharper test: what observation
  distinguishes "emotion resolves the conflict" from "emotion reports a
  resolution performed elsewhere"? Possibly: whether suppressing the
  felt quality impairs the arbitration itself.
- If the claim grips, a natural formalization lives in the notation
  document as a goal/arbitration section — `Attempt` mapping above is
  the seed.
