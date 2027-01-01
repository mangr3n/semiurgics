# Haskell as a Notation for Gripping Thought

*Working document — 2026-12-31. Drafted for HyLighter-style collaborative
work: each numbered statement below is an independently addressable
claim. Highlight, dispute, refine, or extend them individually; new
claims get new numbers.*

## Origin

Steward correction (2026-12-31): the Haskell in this repo had drifted
into a software frame — "a Haskell project to build," parked
`package.yaml`/`stack.yaml` scaffolding, directories named `extractor/`
and `tests/`. The intent is different: **Haskell is notation** — a medium
for expressing semiurgic content succinctly, formally, and effectively.
The scaffolding has been removed; `AGENTS.md` now declares the frame.

## S — Core mapping: statements as types, interpretations as terms

- **S1.** A statement can be expressed as a Haskell *type signature*.
  The signature bounds what the statement can mean.
- **S2.** An interpretation of a statement corresponds to a *term* that
  inhabits its type.
- **S3.** A thought *grips* iff an inhabitant can be constructed — if you
  can actually write the term, the interpretation exists.
- **S4.** The act of attempting the inhabitant is itself the grip-check.
  Failure to write the term is the signal, whether or not a compiler is
  present to confirm it.
- **S5.** A well-gripped thought has a signature that says exactly the
  claim — quantifying over no more (vagueness) and no less
  (over-specification / obfuscation).

## F — Failure modes as type phenomena

- **F1. Contradiction = uninhabited type.** If a frame's combined
  constraints admit no term, the frame is contradictory. In rich cases
  this needs a human (or a solver) to see it; in simple cases —
  e.g. demanding `a -> b` over unrelated abstract types, or a required
  inhabitant of `Void` — it is mechanically visible.
- **F2. Circularity = occurs-check failure.** "Cannot construct the
  infinite type `a ~ [a]`." A self-referential definition fails
  mechanically — the same circularity `src/Economics/Austrian/Types.hs`
  flags by hand in a comment.
- **F3. Presupposition = constraints and free variables.** Whatever must
  be in scope for the term to typecheck is what the statement
  presupposes. Type inference run backward is mechanical presupposition
  probing.
- **F4. The unknown = a typed hole.** Write `_` where the thought is
  unsure; the compiler reports what *type* the missing piece must have.
  "What must be true for this to work?" becomes a query.
- **F5. Obfuscation = dead structure.** A premise bound but never used is
  `-Wunused-matches`. Parameters that don't appear in the result,
  quantification that adds no constraint, wrapping that adds no meaning —
  all are detectable noise.
- **F6. Vagueness = excess parametricity.** `forall a. a -> a` asserts
  almost nothing (only identity inhabits it — the free theorem). The more
  polymorphic the signature, the weaker the claim. Assertion strength is
  inversely proportional to polymorphism.
- **F7. Frame incompleteness = non-exhaustive match.**
  `-Wincomplete-patterns` over a category sum says "your decomposition
  missed a case."
- **F8. Domain bleed = boundary crossing without a witness.**
  Domain-indexed types (or per-domain newtypes) force a fact from
  `Economics` used inside a `PoliticalTheory` claim to name its crossing
  — an explicit conversion — or fail to typecheck. Bleed becomes a
  *named* relation, matching `RelationType.Bleeds` in
  `semiurgic_memory/types/SemiurgicMemoryTypes.hs`.
- **F9. Partiality = a claim that secretly doesn't hold where it says it
  does.** `undefined`, non-exhaustive matches, unhandled cases — the
  signature promises totality the term doesn't deliver.
- **F10. Reframing/analogy = structure-preserving map.** "The same
  argument holds in another domain" is the claim that an isomorphism (or
  natural transformation) exists. Finding it validates the analogy;
  failing to find it is informative too.

## L — The grip loop

Applying the mapping to a statement or frame:

1. **Write the claim as a signature.** Decide what it ranges over and
   what it produces.
2. **Read what it presupposes.** Constraints, free variables, required
   context — the demands the signature makes.
3. **Attempt the inhabitant.** Construct the interpretation. This is
   where grip is tested.
4. **Read the warnings.** Dead premises, non-exhaustive cases,
   circularity, unused quantification — the clarity/obfuscation audit.
5. **Sharpen the signature.** Adjust until it says exactly the claim —
   then the loop is done or the next distinction surfaces.

## Q — Open questions

- **Q1. Unit of grip.** Do these models take as their atom (a) single
  statements — the claim tuple, grip = inhabitability; (b) frame
  constellations — claim-sets linked by presuppose/contradict/bleed
  edges, grip = whole-graph consistency and coverage; or (c)
  arguments/derivations — premises as terms, conclusion as a term to be
  *built* from them, grip = derivability?
- **Q2. Notation-only vs. compiler-checked.** The practice works on
  paper/screen without a toolchain — writing the term is the discipline.
  When GHC is present, `-fno-code` plus warnings makes F2, F5, F7, and
  simple cases of F1 mechanical. Is the compiler an optional instrument
  only, or do we want a standing `ghci` workflow for grip sessions?
- **Q3. Relation to `semiurgic_memory`.** The existing types already
  encode the claim tuple `(P, R, V, T, A, E)`, `RingLevel`, `Membership`,
  and `RelationType` (`Presupposes`, `Enables`, `Contradicts`, `Bleeds`).
  Is this mapping the *semantics* of those types — what it means for a
  `Memory` to grip — or a parallel notation that should converge with
  them?
- **Q4. Limits of the correspondence.** Inhabitation is undecidable in
  general (it *is* theorem proving). The mapping earns its keep where
  construction attempts are human-feasible — small types, honest
  signatures. Where does it break down? Refinements (Liquid Haskell),
  explicit `Contradiction` witnesses, or restraint in ambition?
- **Q5. HyLighter fit.** If this document renders in HyLighter, its
  statements become anchors for highlights and conversation — the S/F/L/Q
  items are already statement-shaped. Does the claim-numbering discipline
  (stable IDs per statement) map onto HyLighter's `StatementSequence`
  model, or should HyLighter's own decomposition be authoritative?

## Working notes

- Nothing here requires the Haskell to run. The notation's value is in
  what it forces you to decide: quantification, constraints, what counts
  as a case, where the boundaries between domains are.
- The compiler, when present, is a rigor instrument — a cheap
  proof-checker for the easy failures — never the deliverable.
- Related: `Semiurgics_Document.md` (five-step method — this mapping is a
  candidate *notation* for steps 1–4), `docs/dev/plan.md` ("modeling
  language" stage — this is a concrete candidate for that language).
