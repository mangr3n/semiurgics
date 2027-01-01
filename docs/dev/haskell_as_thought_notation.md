# Haskell as a Notation for Gripping Thought

*Working document — 2026-12-31. Drafted org-mode-style: each numbered
statement is an independently addressable claim, and the `haskell` block
beneath it carries the types that make it formally legible. Highlight,
dispute, refine, or extend statements individually; the blocks are
seed drafts — rework them freely.*

## Origin

Steward correction (2026-12-31): the Haskell in this repo had drifted
into a software frame — "a Haskell project to build," parked
`package.yaml`/`stack.yaml` scaffolding, directories named `extractor/`
and `tests/`. The intent is different: **Haskell is notation** — a medium
for expressing semiurgic content succinctly, formally, and effectively.
The scaffolding has been removed; `AGENTS.md` now declares the frame.

## S — Core mapping: statements as types, interpretations as terms

**S1.** A statement can be expressed as a Haskell *type signature*.
The signature bounds what the statement can mean.

```haskell
-- A signature is a type read as a claim: it names what it ranges over,
-- what it requires of its context, and what it yields.
data Signature = Signature
  { rangesOver :: [TyVar]       -- quantification: what it speaks of
  , requires   :: [Constraint]  -- what must hold for it to be meaningful
  , yields     :: Type          -- what it produces
  }

-- S1 itself, self-referentially: the claim "every statement has a
-- signature" IS a signature.
s1 :: Statement -> Signature

-- What a statement can mean is bounded by the terms its type admits.
meaningOf :: Signature -> Set Term
meaningOf = inhabitants . yields
```

**S2.** An interpretation of a statement corresponds to a *term* that
inhabits its type.

```haskell
-- An interpretation pairs a signature with a term of its type.
data Interpretation = Interpretation
  { claim   :: Signature
  , witness :: Term   -- invariant: typeOf witness ~ yields claim
  }

inhabits :: Term -> Signature -> Bool
inhabits t s = typeOf t == yields s
```

**S3.** A thought *grips* iff an inhabitant can be constructed — if you
can actually write the term, the interpretation exists.

```haskell
-- Grip is witnessed inhabitation: the term exists and is exhibited.
data Grip = Grip
  { ofClaim        :: Signature
  , demonstratedBy :: Term
  }
```

**S4.** The act of attempting the inhabitant is itself the grip-check.
Failure to write the term is the signal, whether or not a compiler is
present to confirm it.

```haskell
-- The grip-check is a construction attempt, not a verdict.
data Attempt
  = Constructed Term          -- the interpretation exists
  | Obstructed  Obstruction   -- where the construction failed, and why
  | Undecidable               -- the attempt cannot conclude
```

**S5.** A well-gripped thought has a signature that says exactly the
claim — quantifying over no more (vagueness) and no less
(over-specification / obfuscation).

```haskell
-- Fit measures whether the signature says the claim — exactly.
data Fit
  = Vague         -- ranges over more than the claim needs   (see F6)
  | OverSpecified -- constrains more than the claim asserts (see F5)
  | Exact         -- the signature IS the claim

fitOf :: Signature -> Fit
```

## F — Failure modes as type phenomena

**F1. Contradiction = uninhabited type.** If a frame's combined
constraints admit no term, the frame is contradictory. In rich cases
this needs a human (or a solver) to see it; in simple cases —
e.g. demanding `a -> b` over unrelated abstract types, or a required
inhabitant of `Void` — it is mechanically visible.

```haskell
-- A contradictory frame is a signature with no inhabitants.
data Contradiction = Contradiction
  { frame        :: Signature
  , uninhabited  :: NoTermOfType (yields frame)
  }

-- the atomic case: nothing honest produces a Void
absurd :: Demands Void -> Contradiction
```

**F2. Circularity = occurs-check failure.** "Cannot construct the
infinite type `a ~ [a]`." A self-referential definition fails
mechanically — the same circularity `src/Economics/Austrian/Types.hs`
flags by hand in a comment.

```haskell
-- Occurs check: a variable may not unify with a type containing itself.
--   t ~ [t]   -- rejected: would require an infinite type
data Circular = Circular
  { variable :: TyVar
  , inside   :: Type    -- the type in which `variable` occurs
  }
```

**F3. Presupposition = constraints and free variables.** Whatever must
be in scope for the term to typecheck is what the statement presupposes.
Type inference run backward is mechanical presupposition probing.

```haskell
-- The presuppositions of a statement are the demands its signature
-- makes on context.
presupposedBy :: Signature -> ([Constraint], [TyVar])
presupposedBy s = (requires s, freeVars (yields s))
```

**F4. The unknown = a typed hole.** Write `_` where the thought is
unsure; the compiler reports what *type* the missing piece must have.
"What must be true for this to work?" becomes a query.

```haskell
-- A hole is an explicit unknown carrying its own requirement.
data Hole = Hole
  { expected :: Type          -- what the missing piece must be
  , under    :: [Constraint]  -- in what context it must exist
  }
```

**F5. Obfuscation = dead structure.** A premise bound but never used is
`-Wunused-matches`. Parameters that don't appear in the result,
quantification that adds no constraint, wrapping that adds no meaning —
all are detectable noise.

```haskell
data DeadStructure
  = UnusedPremise   Binding  -- bound but never used: -Wunused-matches
  | VacuousVariable TyVar    -- quantified but never occurs
  | IdleWrapper     Type     -- adds packaging, adds no constraint

obfuscations :: Signature -> [DeadStructure]
```

**F6. Vagueness = excess parametricity.** `forall a. a -> a` asserts
almost nothing (only identity inhabits it — the free theorem). The more
polymorphic the signature, the weaker the claim. Assertion strength is
inversely proportional to polymorphism.

```haskell
-- The weakest possible claim: quantifies over everything, yields
-- nothing new.
weakest :: Signature  -- forall a. a -> a

strength :: Signature -> AssertionStrength
-- strength falls as length (rangesOver s) grows
```

**F7. Frame incompleteness = non-exhaustive match.**
`-Wincomplete-patterns` over a category sum says "your decomposition
missed a case."

```haskell
-- Coverage: every constructor of the category must be addressed.
uncovered :: Decomposition -> [Constructor]
-- a nonempty result = a case the frame does not account for
```

**F8. Domain bleed = boundary crossing without a witness.**
Domain-indexed types (or per-domain newtypes) force a fact from
`Economics` used inside a `PoliticalTheory` claim to name its crossing
— an explicit conversion — or fail to typecheck. Bleed becomes a
*named* relation, matching `RelationType.Bleeds` in
`semiurgic_memory/types/SemiurgicMemoryTypes.hs`.

```haskell
-- Facts carry their domain at the type level.
data Fact (d :: Domain) = Fact Content

-- A fact may only cross domains through a named bleed witness.
data BleedWitness (a :: Domain) (b :: Domain) = BleedWitness Justification

bleed :: Fact a -> BleedWitness a b -> Fact b
-- using a Fact Economics where a Fact PoliticalTheory is expected is a
-- type error unless a BleedWitness Economics PoliticalTheory exists.
```

**F9. Partiality = a claim that secretly doesn't hold where it says it
does.** `undefined`, non-exhaustive matches, unhandled cases — the
signature promises totality the term doesn't deliver.

```haskell
-- The signature promises; the partial term doesn't deliver everywhere.
data Partiality
  = Bottom                   -- `undefined`: a value promised, none given
  | UnhandledCase Constructor
```

**F10. Reframing/analogy = structure-preserving map.** "The same
argument holds in another domain" is the claim that an isomorphism (or
natural transformation) exists. Finding it validates the analogy;
failing to find it is informative too.

```haskell
-- An analogy claim is an isomorphism claim.
data Iso a b = Iso { to :: a -> b, from :: b -> a }

analogy :: Frame a -> Frame b -> Maybe (Iso (Frame a) (Frame b))
-- Nothing = the reframing does not preserve structure
```

## L — The grip loop

Applying the mapping to a statement or frame:

```haskell
-- 1. State the claim as a signature.
state     :: Claim -> Signature

-- 2. Read what it presupposes.
expose    :: Signature -> ([Constraint], [TyVar])

-- 3. Attempt the inhabitant — where grip is tested.
construct :: Signature -> Attempt

-- 4. Audit the warnings — the clarity/obfuscation check.
audit     :: Signature -> [DeadStructure]

-- 5. Sharpen until the signature says exactly the claim.
sharpen   :: Signature -> Signature

gripLoop  :: Claim -> Signature
-- iterate: state -> expose -> construct -> audit -> sharpen -> state
```

## Q — Open questions

**Q1. Unit of grip.** Do these models take as their atom (a) single
statements — the claim tuple, grip = inhabitability; (b) frame
constellations — claim-sets linked by presuppose/contradict/bleed
edges, grip = whole-graph consistency and coverage; or (c)
arguments/derivations — premises as terms, conclusion as a term to be
*built* from them, grip = derivability?

```haskell
data GripUnit
  = Atom         Signature                    -- single claim
  | Constellation (Graph Signature Relation)  -- linked claim-set
  | Derivation   [Signature] Signature        -- premises -> conclusion
```

**Q2. Notation-only vs. compiler-checked.** The practice works on
paper/screen without a toolchain — writing the term is the discipline.
When GHC is present, `-fno-code` plus warnings makes F2, F5, F7, and
simple cases of F1 mechanical. Is the compiler an optional instrument
only, or do we want a standing `ghci` workflow for grip sessions?

```haskell
data Mode
  = NotationOnly     -- the discipline is the writing
  | CompilerChecked  -- ghc -fno-code -Wall as rigor instrument
```

**Q3. Relation to `semiurgic_memory`.** The existing types already
encode the claim tuple `(P, R, V, T, A, E)`, `RingLevel`, `Membership`,
and `RelationType` (`Presupposes`, `Enables`, `Contradicts`, `Bleeds`).
Is this mapping the *semantics* of those types — what it means for a
`Memory` to grip — or a parallel notation that should converge with
them?

```haskell
-- Candidate: grip is the semantics of a Memory's claim.
--   grips :: Memory -> Attempt
-- or: the mapping is a distinct layer that Memory should converge toward.
```

**Q4. Limits of the correspondence.** Inhabitation is undecidable in
general (it *is* theorem proving). The mapping earns its keep where
construction attempts are human-feasible — small types, honest
signatures. Where does it break down? Refinements (Liquid Haskell),
explicit `Contradiction` witnesses, or restraint in ambition?

```haskell
-- The feasible band: where construction attempts are human-feasible.
feasible :: Signature -> Bool
-- beyond it: refinement types | explicit Contradiction | restraint
```

**Q5. HyLighter fit.** If this document renders in HyLighter, its
statements become anchors for highlights and conversation — the S/F/L/Q
items are already statement-shaped. Does the claim-numbering discipline
(stable IDs per statement) map onto HyLighter's `StatementSequence`
model, or should HyLighter's own decomposition be authoritative?

```haskell
-- A numbered statement as an anchorable unit.
data Anchor = Anchor
  { statementId :: StatementId   -- e.g. S1, F8, Q3
  , span        :: Span          -- the rendered text it covers
  }
```

## Working notes

- Nothing here requires the Haskell to run. The notation's value is in
  what it forces you to decide: quantification, constraints, what counts
  as a case, where the boundaries between domains are.
- The compiler, when present, is a rigor instrument — a cheap
  proof-checker for the easy failures — never the deliverable.
- Related: `Semiurgics_Document.md` (five-step method — this mapping is a
  candidate *notation* for steps 1–4), `docs/dev/plan.md` ("modeling
  language" stage — this is a concrete candidate for that language).
