{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE RecordWildCards #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE KindSignatures #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE StandaloneDeriving #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE TypeSynonymInstances #-}

module SemiurgicMemoryTypes where

import GHC.Generics (Generic)
import Data.Text (Text)
import Data.Time (UTCTime)
import Data.Map.Strict (Map)
import Data.Set (Set)
import qualified Data.Text as T

-- =============================================================================
-- CORE DOMAIN TYPES (from austrian_economics.md + Semiurgics_Document.md)
-- =============================================================================

-- | A point in time. Discrete for now; could be extended to dense time.
type Time = Int

-- | Unique identifier for a human agent
newtype HumanId = HumanId Int
  deriving (Show, Eq, Ord, Generic)

-- | Unique identifier for a memory entry
newtype MemoryId = MemoryId Int
  deriving (Show, Eq, Ord, Generic)

-- | Domain of discourse (e.g., Economics, Physics, Law, AI_Design)
data Domain
  = Economics
  | Physics
  | Law
  | AI_Design
  | Semiurgics
  | PoliticalTheory
  | Epistemology
  | CustomDomain Text
  deriving (Show, Eq, Ord, Generic)

-- | Conditions under which a claim holds
data Condition
  = Condition Text
  deriving (Show, Eq, Ord, Generic)

-- | Decision horizon for reliability targets
data Horizon
  = Horizon { horizonLength :: Int, horizonUnit :: TimeUnit }
  deriving (Show, Eq, Ord, Generic)

data TimeUnit = Seconds | Minutes | Hours | Days | Months | Years
  deriving (Show, Eq, Ord, Generic)

-- | Quantification scope for claims
data Quantifier
  = Exists      -- ∃
  | Usually     -- "most cases"
  | Always      -- ∀
  | Never       -- ¬∃
  | Probabilistic Double  -- P ≥ p
  deriving (Show, Eq, Ord, Generic)

-- | Scope signature: the minimal tuple to evaluate truth/action
data ScopeSig = ScopeSig
  { scopeDomain       :: Domain
  , scopeConditions   :: [Condition]
  , scopeHorizon      :: Horizon
  , scopeQuantifier   :: Quantifier
  }
  deriving (Show, Eq, Generic)

-- | Ring levels in the archery target model (nested constraint regions)
data RingLevel
  = R0  -- Outermost: broad possibility space
  | R1  -- Detectable / conceivable
  | R2  -- Discriminable / categorized
  | R3  -- Actionable / calibrated
  | Bullseye  -- Regulative ideal (never exhaustively captured)
  deriving (Show, Eq, Ord, Enum, Bounded, Generic)

-- | Three-valued membership at a ring boundary
data Membership
  = Outside   -- Precluded by current constraints (P = 0)
  | Boundary  -- Ambiguous / indeterminate (measurement cannot decide)
  | Inside    -- Admissible (P > 0), with action threshold for inevitability
  deriving (Show, Eq, Ord, Generic)

-- | Truth value systems (from general_framework.md)
data TruthValue
  = BinaryBool Bool
  | Probabilistic Double          -- [0, 1]
  | Fuzzy Double                  -- [0, 1] with membership function
  | ModalModal Bool Bool          -- (necessity, possibility)
  | Temporal [(Time, TruthValue)] -- time-dependent
  deriving (Show, Eq, Generic)

-- | Relation types between claims (from general_framework.md)
data RelationType
  = Causal      -- X → Y (X causes Y)
  | Correlational  -- X ~ Y
  | Compositional  -- X ⊂ Y (part of)
  | Equivalence    -- X ≡ Y
  | Ordering       -- X > Y
  | Presupposes    -- X presupposes Y
  | Enables        -- X enables Y
  | Contradicts    -- X contradicts Y
  | Bleeds         -- Domain bleed: assumption from domain A used in B
  deriving (Show, Eq, Ord, Generic)

-- | A claim tuple: (P, R, V, T, A, E) from general_framework.md
data Claim = Claim
  { claimPremises     :: Set Text           -- P: entities involved
  , claimRelation     :: RelationType       -- R: relation type
  , claimTruthValue   :: TruthValue         -- V: truth value assignment
  , claimTemporal     :: (Time, Time)       -- T: temporal scope (start, end)
  , claimActor        :: HumanId            -- A_c: actor making the claim
  , claimEvidence     :: Set EvidenceId     -- E_c: evidence supporting the claim
  }
  deriving (Show, Eq, Generic)

-- | Evidence identifier
newtype EvidenceId = EvidenceId Int
  deriving (Show, Eq, Ord, Generic)

-- | Calibration event: history of boundary-shrinking, center-shifting
data CalibrationEvent = CalibrationEvent
  { calTime        :: UTCTime
  , calRing        :: RingLevel
  , calOldTau      :: Rational      -- previous boundary thickness
  , calNewTau      :: Rational      -- new boundary thickness
  , calOldCenter   :: Maybe Text    -- previous center estimate (ĉ)
  , calNewCenter   :: Maybe Text    -- new center estimate (ĉ)
  , calMethod      :: Text          -- calibration method (Brier, log-score, etc.)
  , calEvidence    :: Set EvidenceId
  }
  deriving (Show, Eq, Generic)

-- =============================================================================
-- SEMIURGIC MEMORY ENTRY (the core type)
-- =============================================================================

data Memory = Memory
  { memId           :: MemoryId
  , memContent      :: Claim
  , memScope        :: ScopeSig
  , memRing         :: RingLevel
  , memBoundaryTau  :: Rational          -- boundary thickness τₖ at this ring
  , memMembership   :: Membership
  , memPresupposes  :: Set MemoryId      -- DAG: this memory presupposes these
  , memEnables      :: Set MemoryId      -- DAG: this memory enables these
  , memContradicts  :: Set MemoryId      -- DAG: this memory contradicts these
  , memBleedsFrom   :: Set (Domain, MemoryId)  -- discipline bleed tracking
  , memCalibrated   :: [CalibrationEvent]      -- history of τ-shrinking, ĉ-shifting
  , memCreated      :: UTCTime
  , memUpdated      :: UTCTime
  }
  deriving (Show, Eq, Generic)

-- =============================================================================
-- QUERY / RETRIEVAL TYPES
-- =============================================================================

-- | Retrieval respects scope + ring + membership
data RetrievalQuery = RetrievalQuery
  { qScope       :: ScopeSig
  , qRing        :: RingLevel
  , qMembership  :: Membership
  , qMaxResults  :: Int
  }
  deriving (Show, Eq, Generic)

-- | Policy-conditional inevitability check
data InevitabilityCheck = InevitabilityCheck
  { icMemory     :: MemoryId
  , icEpsilon    :: Rational      -- policy-level tolerance εₖ
  , icHorizon    :: Horizon
  }
  deriving (Show, Eq, Generic)

-- | Result of inevitability check
data InevitabilityResult
  = Inevitable   -- act as if true: P(H | data, model) ≥ 1 − εₖ
  | Admissible   -- inside ring but below threshold
  | Deferred     -- in boundary zone (μ = ½)
  | Outside      -- precluded
  deriving (Show, Eq, Generic)

-- =============================================================================
-- PRESupposition PROBING TYPES (Step 1 of methodology)
-- =============================================================================

data Presupposition = Presupposition
  { presuppText     :: Text
  , presuppCategory :: Category
  , presuppDomain   :: Domain
  , presuppConfidence :: Double
  }
  deriving (Show, Eq, Generic)

data Category = Category
  { catName        :: Text
  , catProperties  :: Set Property
  , catInstances   :: Set Text
  }
  deriving (Show, Eq, Generic)

data Property
  = Observable Text      -- directly perceivable (color, mass)
  | Implicate Text       -- required by behaviors/relations, not directly seen (agency)
  | Causal Text          -- expresses how change happens
  deriving (Show, Eq, Ord, Generic)

-- =============================================================================
-- SEMANTIC FRAME DECOMPOSITION (Step 2)
-- =============================================================================

data SemanticFrame = SemanticFrame
  { sfAgent     :: Text
  , sfAction    :: Text
  , sfPatient   :: Text
  , sfGoal      :: Text
  , sfInstrument :: Text
  , sfContext   :: Text
  }
  deriving (Show, Eq, Generic)

-- =============================================================================
-- CAUSAL ROLE LABELING (Step 3)
-- =============================================================================

data CausalLink = CausalLink
  { clSource      :: MemoryId
  , clTarget      :: MemoryId
  , clType        :: CausalType
  , clStrength    :: Double
  }
  deriving (Show, Eq, Generic)

data CausalType
  = Causes
  | Enables
  | Prevents
  | CorrelatesWith
  deriving (Show, Eq, Ord, Generic)

-- =============================================================================
-- DOMAIN-SOURCE ANNOTATION (Step 4)
-- =============================================================================

data DomainAnnotation = DomainAnnotation
  { daMemoryId   :: MemoryId
  , daDomain     :: Domain
  , daAssumption :: Text
  }
  deriving (Show, Eq, Generic)

-- =============================================================================
-- GRAPH ASSEMBLY (Step 5)
-- =============================================================================

-- | The full semiurgic graph: nodes = memories, edges = causal/logical/typological deps
data SemiurgicGraph = SemiurgicGraph
  { sgNodes :: Map MemoryId Memory
  , sgEdges :: Set CausalLink
  }
  deriving (Show, Generic)

-- =============================================================================
-- TYPECLASS INSTANCES FOR SERIALIZATION
-- =============================================================================

instance ToJSON Domain where
  toJSON (CustomDomain t) = String t
  toJSON d = String (T.pack (show d))

instance FromJSON Domain where
  parseJSON (String "Economics") = pure Economics
  parseJSON (String "Physics") = pure Physics
  parseJSON (String "Law") = pure Law
  parseJSON (String "AI_Design") = pure AI_Design
  parseJSON (String "Semiurgics") = pure Semiurgics
  parseJSON (String "PoliticalTheory") = pure PoliticalTheory
  parseJSON (String "Epistemology") = pure Epistemology
  parseJSON (String t) = pure (CustomDomain t)
  parseJSON _ = fail "Invalid Domain"

-- Derive JSON for all types (using generic-aeson would be better in production)
-- For now, manual instances for key types:

instance ToJSON MemoryId where
  toJSON (MemoryId i) = toJSON i

instance FromJSON MemoryId where
  parseJSON v = MemoryId <$> parseJSON v

instance ToJSON HumanId where
  toJSON (HumanId i) = toJSON i

instance FromJSON HumanId where
  parseJSON v = HumanId <$> parseJSON v

instance ToJSON EvidenceId where
  toJSON (EvidenceId i) = toJSON i

instance FromJSON EvidenceId where
  parseJSON v = EvidenceId <$> parseJSON v

-- Helper for generic derivation (would use DeriveGeneric + generic-aeson in real code)
-- Placeholder: actual instances would be derived via TemplateHaskell or generic-aeson