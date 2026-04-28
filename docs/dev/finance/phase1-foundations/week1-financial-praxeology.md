# Week 1: Financial Praxeology - Human Action in Markets

## Core Question
How does human action theory apply to financial markets and investment decisions?

## Learning Objectives
- Apply praxeological analysis to financial decision-making
- Understand subjective value in investment contexts
- Analyze time preference as the foundation of interest rates
- Recognize opportunity cost in financial choices

## Core Reading Materials

### Primary Texts
- **Mises, "Human Action"** - Chapters on Time Preference and Interest
- **Rothbard, "Man, Economy, and State"** - Section on Production and Investment
- **Your existing Austrian economics formalization** - `/src/Economics/Austrian/Types.hs`

### Supplementary Reading
- **Hazlitt, "Economics in One Lesson"** - Chapter on savings and investment
- **Menger, "Principles of Economics"** - Theory of the good and value

## Key Concepts

### 1. Human Action in Financial Contexts

**Praxeological Foundation**: Every financial action is purposeful behavior aimed at improving one's situation.

```haskell
-- Extending your existing framework
data FinancialAction = FinancialAction
  { actor :: Human
  , timeOfAction :: Time
  , financialPreconditions :: WorldState -> Bool
  , financialEffect :: WorldState -> WorldState
  , expectedOutcome :: FinancialState
  }

data FinancialState = FinancialState
  { wealth :: Wealth
  , portfolio :: Portfolio
  , timePreference :: TimePreference
  , riskPreference :: RiskPreference
  }
```

### 2. Subjective Value in Markets

**Core Insight**: Value is not inherent in assets but exists in the minds of actors.

**Application Questions**:
- Why do different investors value the same asset differently?
- How does subjective value create market opportunities?
- What role does information play in value formation?

### 3. Time Preference and Interest

**Fundamental Principle**: Present goods are preferred to future goods, creating the phenomenon of interest.

**Mathematical Representation**:
```
PV = FV / (1 + r)^t
where r reflects aggregate time preference
```

**Integration with Your Framework**:
- Connect to your `HumanState` preferences
- Model time preference as a function of personal circumstances
- Analyze how time preference varies across market participants

### 4. Opportunity Cost in Investment

**Praxeological Analysis**: Every investment choice represents a forgone alternative.

**Decision Framework**:
```
Action A is chosen if: Utility(A) > Utility(B) for all other possible actions B
```

## Analysis Exercises

### Exercise 1: Personal Investment Decision Analysis
Analyze a recent financial decision you made using praxeological framework:

1. **Identify the uneasiness**: What dissatisfaction prompted the action?
2. **Map the imagined state**: What future condition were you trying to achieve?
3. **Trace the means-ends chain**: How did the chosen action serve as a means?
4. **Evaluate the outcome**: Did the action actually reduce the original uneasiness?

### Exercise 2: Market Event Praxeology
Choose a recent market event (e.g., a stock price movement, policy change) and analyze:

1. **Actor identification**: Who were the key decision-makers?
2. **Purpose analysis**: What were they trying to achieve?
3. **Means assessment**: What resources did they employ?
4. **Unintended consequences**: What outcomes emerged beyond intentions?

### Exercise 3: Time Preference Observation
Observe time preference differences across market participants:

1. **Age and time preference**: How do different age groups approach investment horizons?
2. **Wealth effects**: How does wealth level influence time preference?
3. **Cultural factors**: How do different cultures express time preference in markets?

## Integration with Existing Frameworks

### Connecting to Your Austrian Types
Extend your existing `HumanState` type for financial applications:

```haskell
data FinancialHumanState = FinancialHumanState
  { baseState :: HumanState
  , financialKnowledge :: [FinancialFeature]
  , investmentExperience :: Experience
  , riskTolerance :: RiskTolerance
  , temporalHorizon :: TimeHorizon
  }

type FinancialFeature = String  -- e.g., "understands_compounding", "knows_dividend_policy"
```

### Game Theory Integration
Apply your game theory frameworks to financial competition:

- **Zero-sum vs positive-sum**: When is investing zero-sum vs positive-sum?
- **Strategic interaction**: How do market participants anticipate each other's actions?
- **Information asymmetry**: How does information advantage translate to financial outcomes?

### Complex Systems Perspective
View markets through your complex systems lens:

- **Emergent phenomena**: How do market prices emerge from individual actions?
- **Feedback loops**: What reinforcing/balancing loops operate in markets?
- **Phase transitions**: When do markets shift between regimes?

## Practical Application

### Personal Finance Praxeology
Apply the framework to your own financial situation:

1. **Current state assessment**: What is your current financial uneasiness?
2. **Goal identification**: What improved financial state are you aiming for?
3. **Means inventory**: What resources do you have available?
4. **Action planning**: What specific actions will move you toward your goal?

### Market Analysis Project
Choose one market (e.g., S&P 500, Bitcoin, real estate) and analyze:

1. **Participant motivations**: Why do different groups participate?
2. **Value formation**: How do participants determine value?
3. **Time preference effects**: How do different time horizons affect the market?
4. **Opportunity costs**: What are participants giving up to participate?

## Reflection Questions

1. **Subjective vs objective**: How does praxeology challenge objective notions of "fair value"?
2. **Prediction limits**: What can praxeology help us predict about markets? What are its limits?
3. **Policy implications**: How should governments approach financial regulation from a praxeological perspective?
4. **Personal application**: How does understanding human action theory change your approach to investing?

## Assessment Criteria

### Understanding
- Can explain financial decisions using praxeological framework
- Identifies time preference effects in market phenomena
- Recognizes subjective value in pricing mechanisms

### Application
- Applies framework to real-world market events
- Uses opportunity cost analysis in investment decisions
- Connects financial concepts to human action theory

### Integration
- Extends existing analytical frameworks to financial contexts
- Synthesizes Austrian economics with practical investment analysis
- Develops novel insights from cross-disciplinary connections

## Next Week Preview

Week 2 builds on this foundation by examining the institutional structure that facilitates human action in markets: the monetary and banking system. We'll explore how money emerges from barter, how banking extends human action across time, and how monetary policy affects the structure of production.
