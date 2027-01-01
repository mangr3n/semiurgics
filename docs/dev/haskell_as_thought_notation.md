# Haskell as a Notation for Gripping Thought

*Working document — 2026-12-31. Drafted org-mode-style: each numbered
statement is an independently addressable claim, the first `haskell`
block beneath it carries the types that make it formally legible, and
the second block carries an exemplar — a concrete instance small
enough to feel. Highlight, dispute, refine, or extend statements
individually; the blocks are seed drafts — rework them freely.*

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

```haskell
-- exemplar: meaning-bounds made countable.
-- (types written here as their own signatures)

meaningOf (Bool -> Bool)
  = { id, not, const True, const False }     -- exactly 4 inhabitants

meaningOf (forall a. a -> a)
  = { id }                                   -- exactly 1 inhabitant

-- The bound is literal: the second signature permits one meaning; the
-- first permits four. Tightening the type shrinks what it can mean.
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

```haskell
-- exemplar: the claim "a list of integers can be put in order"
sort :: [Int] -> [Int]

-- two different interpretations of the same signature:
interp1 = Interpretation ([Int] -> [Int]) mergeSort
interp2 = Interpretation ([Int] -> [Int]) insertionSort

-- the signature is one; the witnesses differ. Interpretations are
-- plural under a single claim.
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

```haskell
-- exemplar, positive: "every integer has a successor"
succ' :: Int -> Int
succ' = (+1)                      -- Grip (Int -> Int) (+1)  -- grips

-- exemplar, negative: "from any integer, produce any type at all"
impossible :: forall a. Int -> a
impossible n = _                  -- no honest term can be written
                                  -- the claim does not grip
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

```haskell
-- exemplar: attempt (forall a. a -> a)
ident a = a                        -- Constructed id

-- exemplar: attempt (forall a. Int -> a)
impossible n = _                   -- hole demands `a`, context gives Int
                                   -- Obstructed: cannot produce an
                                   -- arbitrary type from an Int.
                                   -- The obstruction IS the finding.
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

```haskell
-- exemplar: the claim "reverse a list"
vague    :: a -> a               -- says only "returns its input kind"
                                 -- Vague: could be id, not reverse
overSpec :: Ord a => [a] -> [a]  -- OverSpecified: demands ordering
                                 -- that reversing never uses
exact    :: [a] -> [a]           -- Exact: lists in, lists out;
                                 -- nothing demanded that isn't needed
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

```haskell
-- exemplar: "produce a value of every type, from nothing"
omnificent :: forall a. () -> a
omnificent () = _            -- uninhabited: Contradiction

-- exemplar in a frame: "safe and guaranteed and high-yield"
data Investment = Investment
  { principalGuaranteed :: Guarantee
  , highYield           :: Return    -- under guarantee, constrained low
  }
-- constructing both fields at once is where the contradiction bites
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

```haskell
-- exemplar:
selflist = [selflist]     -- rejected: cannot construct infinite type
                          --   a ~ [a]

-- the same shape in prose: "Time is a function of Time" without a base.
-- the occurs check is the detector for definitional self-swallowing.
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

```haskell
-- exemplar: the claim "a list can be sorted"
sort :: Ord a => [a] -> [a]
-- presupposedBy: requires = [Ord a]  — sorting presupposes ORDERABILITY.
-- the constraint is the presupposition, written out by the signature.

-- exemplar at scale: "the market clears at the equilibrium price"
clears :: Market -> Price
-- presupposes: Market and Price must be meaningful (free vars) —
-- markets exist, prices form, supply/demand are the relevant structure.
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

```haskell
-- exemplar: "the economy reaches equilibrium — somehow"
equilibrium :: Economy -> Equilibrium
equilibrium e = _mechanism   -- GHC reports:
  -- hole '_mechanism' :: Economy -> Equilibrium
  -- the shape of the missing piece is now explicit: whatever
  -- adjustment process turns an Economy into an Equilibrium.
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

```haskell
-- exemplar: "higher taxes reduce investment" — argued with dressing:
argument :: TaxRate -> Weather -> FiscalYear -> Investment
argument tax weather year = baseInvestment / tax
-- weather and year are bound but never used:
-- -Wunused-matches flags both as dead premises.
-- the signature ADVERTISES them as relevant; the term exposes that
-- they do no work.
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

```haskell
-- exemplar: the weakening ladder
claim4 :: Int -> Bool        -- "integers have parity" — concrete, says much
claim3 :: [a] -> Int         -- "lists have length" — says something
claim2 :: a -> b -> a        -- "first of two" — says little
claim1 :: a -> a             -- "returns what it got" — says nearly nothing
-- strength: 4 > 3 > 2 > 1   as polymorphism: 1 > 2 > 3 > 4
```

**F7. Frame incompleteness = non-exhaustive match.**
`-Wincomplete-patterns` over a category sum says "your decomposition
missed a case."

```haskell
-- Coverage: every constructor of the category must be addressed.
uncovered :: Decomposition -> [Constructor]
-- a nonempty result = a case the frame does not account for
```

```haskell
-- exemplar: a sentiment frame
data Sentiment = Positive | Negative | Neutral

classify :: Text -> Sentiment
classify t | isHappy t = Positive
           | isSad   t = Negative
-- -Wincomplete-patterns: Neutral never handled.
-- the frame's blind spot is printed by the compiler.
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

```haskell
-- exemplar: "GDP shows the defendant's motive"
gdpGrowth :: Fact Economics
motive    :: Fact Law -> Argument

motive gdpGrowth              -- TYPE ERROR: economics is not law
motive (bleed gdpGrowth w)    -- permitted — but the crossing is named:
  where w = BleedWitness "macro condition bears on incentive"
-- the bleed is now a claim of its own, inspectable and disputable.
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

```haskell
-- exemplar: "every investment returns its principal"
principal :: Investment -> Money
principal inv = case riskClass inv of
  Safe -> amount inv
-- UnhandledCase Risky: the claim holds only where risk is low —
-- the signature never said so.

principal' :: Investment -> Money
principal' _ = undefined     -- Bottom: promises Money, delivers nothing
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

```haskell
-- exemplar: "a market is an ecosystem"
marketAsEcology :: Iso Firm Species
marketAsEcology = Iso
  { to   = \f -> Species (niche f) (preysOn f) (competesWith f)
  , from = \s -> Firm   (segment s) (supplies s) (rivals s)
  }
-- extinction ~ bankruptcy holds; but if no Species-counterpart exists
-- for a Firm's "intention", the `from` direction fails —
-- the iso's breaking point locates exactly where the analogy dies.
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

```haskell
-- exemplar: one pass over "every effect has a cause"

state     = causality :: Effect -> Cause
expose    = ([], [Effect, Cause])
            -- presupposes: effects, causes exist as categories;
            -- and that EACH effect maps to A cause — uniqueness assumed

construct = causeOf e = _which    -- Obstructed: which cause?
                                  -- the function demanded determinacy
                                  -- the claim didn't supply

audit     = [VacuousVariable]     -- nothing

sharpen   = causality' :: Effect -> World -> Cause
            -- the sharpened claim admits that which cause is found
            -- depends on the world-history — the hidden premise
            -- the obstruction surfaced.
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

```haskell
-- exemplar: the syllogism at each unit
unitA = Atom (Human -> Mortal)                    -- grips if inhabited

unitB = Constellation                             -- grips if consistent
  [ mortality  :: Human -> Mortal
  , socrates   :: () -> Human          -- Socrates is a human
  ]

unitC = Derivation                                -- grips if derivable
  [ Human -> Mortal , () -> Human ]   -- premises
  ( () -> Mortal )                    -- conclusion: Socrates is mortal
-- the inhabitant of the conclusion is COMPOSED from the premises:
socratesMortal = mortality . socrates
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

```haskell
-- exemplar of the difference:
-- NotationOnly:  "claim2 :: a -> b -> a says little"  (read, judged)
-- CompilerChecked:
--   ghci> :t (\x y -> x)
--   a -> b -> a            -- confirmed
--   ghci> :splice ... or: -Wunused-matches on `argument` prints
--   'weather', 'year'     -- obfuscation reported, not intuited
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

```haskell
-- exemplar: the Socrates memory
socratesMem :: Memory
socratesMem = Memory
  { memContent = Claim
      { premises   = {Socrates}
      , relation   = Presupposes        -- mortality presupposed via Human
      , truthValue = BinaryBool True
      , actor      = steward
      , evidence   = {dialogueText}
      }
  , memPresupposes = {humanMem, mortalityMem}   -- the DAG edges
  }
-- grips socratesMem = construct (() -> Mortal)  -- unit C of Q1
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

```haskell
-- exemplar of the boundary
easy     :: Bool -> Bool            -- grip check: instant
harder   :: (a -> r) -> r -> a      -- needs real thought: continuations
beyond   :: forall a. Eq a => [a] -> Proof (Sorted a)
-- ^ grips only with a proof discipline the notation alone can't supply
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

```haskell
-- exemplar
s1Anchor = Anchor "S1" (Span "A statement can be expressed as a Haskell
                              type signature...")
-- a highlight on the prose line resolves to statement S1;
-- a conversation on it is a conversation about the claim.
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
