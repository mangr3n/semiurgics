# TLDR: Knowledge Boundaries — The Archery Target Model

- Problem: Action needs certainty under finite resolution; language drifts between ontological absolutes and scoped reliabilities.
- Thesis: Model knowledge as concentric rings with ambiguous boundaries; thresholds convert admissible into functionally inevitable within declared scope and ε.
- Claims:
  - Geometry of constraints: outside/boundary/inside rings; bullseye as a regulative ideal.
  - Thresholds + nines: define Region‑of‑Acceptance R(ε) and Minimum Resolvable Region (MRR); inevitability is policy‑conditional, not metaphysical.
  - Error calculus: bias vs. spread; calibration tightens resolution while preserving an apophatic remainder.
- Anchor example: Microscopy — a pathogen “appears” only after visibility and discriminability thresholds; calibrated protocols make action inevitable for the lab.
- Implication: Adopt scope signatures, thresholds, and deferral to couple action‑certainty to calibrated reliability without metaphysical overreach.

---

# Knowledge Boundaries: The Archery Target Geometry

## Introduction

We seek a model of knowledge that:
- Makes error and accuracy formally tractable.
- Renders apophaticism and ineffability real (not rhetorical), as structurally necessary features of finite knowing.
- Avoids two traps: solipsistic idealism (mind‑only reality) and deterministic mechanical materialism (totalizing certainty).

## Key Terms and Scope Signature

- Scope signature: minimal tuple to evaluate truth/action — domain, conditions, horizon, quantification.
- Nines / horizon: target reliability across a decision horizon (e.g., 0.999 over a month of operations).
- Threshold(s): decision cut(s) that turn admissible into action; include a deferral zone for boundary cases.
- ε (epsilon tolerance): tolerated risk per decision or per ring; chosen by policy and cost/utility.
- Rings (formal): nested constraint regions R0 ⊇ R1 ⊇ … ⊇ Rn with boundary thickness τk capturing finite resolution.
- Bullseye and center: inner acceptable region has real thickness (bullseye); the ideal center c is regulative, not directly observable.
- Minimum Resolvable Region (MRR): smallest credible/usable region given scope, reliability target, and operational limits; sets bullseye thickness.
- Region‑of‑Acceptance R(ε): set of states/actions acceptable given thresholds/ε and nines across the horizon; boundary cases are deferred/escalated.

## The Target Model

- Universe of discourse: Ω (possibilities).
- Rings: R0 ⊇ R1 ⊇ … ⊇ Rn, nested levels of constraint/discriminability, with center c (bullseye) as a regulative, apophatic ideal.
- Boundaries: ∂Rk carry non‑zero thickness τk representing resolution limits; membership near ∂Rk is three‑valued: outside / boundary / inside.
- Three statuses at level k:
  - Outside: precluded by current constraints (P = 0 relative to the model).
  - Boundary: ambiguous/indeterminate (measurement/model cannot decide).
  - Inside: admissible (P > 0), with an action threshold for inevitability.

Crossing a boundary is a transition in constraint: outcomes that were impossible/inconceivable become admissible, and with sufficient evidence, decision‑inevitable under a selected policy threshold.

---

# From Inconceivable to Inevitable (Thresholds and Policy)

- Conceivability: P(H | data, model) > 0; hypothesis H enters admissible space.
- Inevitability (functional): Act as if H is true when P(H | data, model) ≥ 1 − εk, where εk is a policy‑level tolerance bound at ring k.
- Key point: inevitability is decision‑theoretic, not ontological determinism. It licenses action under bounded risk, not metaphysical identity.

Examples
- Physics measurement: Below detector sensitivity, a signal is “outside.” Crossing sensitivity (SNR threshold) moves it to “inside.” With repeated trials and calibration, it becomes “inevitable” for the purposes of inference/action.
- Law: “Beyond a reasonable doubt” as a high‑confidence threshold; “preponderance of evidence” as a lower threshold. Different ε encode different rings of adjudicative certainty.
- Machine learning: Classifier decision boundaries; calibrated probabilities turn admissibility into action with thresholding (e.g., P ≥ 0.95). OOD data resides “outside,” miscalibration manifests as thick boundaries.

---

# Epistemic Phase Transitions

- Visibility: resolution/SNR passes a limit H_v → phenomena become detectable.
- Discriminability: features separate at H_d → categories stabilize; false conflations drop.
- Actionability: calibrated belief passes threshold at H_a → alternatives fall below ε across horizon; “functional inevitability.”
- Bullseye dynamics: new capability often thickens the inner region (novel error), then thinning via calibration and error‑budgeting.
- Policy loop: detect → escalate → recalibrate thresholds/ε and error budgets → redeploy.

---

# Error, Accuracy, and Resolution

- Radial error: e(x) = ||x − c|| (distance from the bullseye).
- Accuracy: inverse of radial error; higher near the center.
- Resolution: boundary width τk; “on the line” reflects finite discriminability.
- Bias vs. spread:
  - Bias (systematic error): shift of estimated center ĉ away from c.
  - Spread (random error): variability of hits; manifests as ring thickness.
- Calibration shrinks τk (better instruments/models), relocates boundaries, and refines ĉ; yet c remains a regulative ideal (never exhaustively captured).

---

# Formalization (Sketch)

- A1. Nestedness: Rk+1 ⊆ Rk for all k.
- A2. Boundary ambiguity: each ∂Rk has non‑zero thickness τk > 0; define a three‑valued membership μk(x) ∈ {0, 1/2, 1} for outside/boundary/inside (or a partial membership μk: Ω → [0,1] with a designated ambiguity band).
- A3. Threshold action rule: for decision Dk tied to ring k, act as if H is true iff P(H | data, model) ≥ 1 − εk (policy‑dependent).
- A4. Calibration: observations update boundary location and width (τk) and center estimate ĉ via proper scoring/calibration procedures (e.g., Brier, log score; reliability diagrams).
- A5. Error decomposition: total error decomposes into bias (||ĉ − c||) and spread (expected radial variance). Resolution limits cap achievable accuracy at each k.
- A6. Intersubjective invariance: for competent observers/instruments satisfying shared constraints, the ring structure is invariant up to isomorphism (stable under lawful transformations).
- A7. Region‑of‑Acceptance R(ε): for a decision tied to ring k and horizon H, act within R(ε)k when P(H | data, model) ≥ 1 − εk, aggregated appropriately across H; the boundary (μ = 1/2) defines a deferral/escalation zone.
- A8. Minimum Resolvable Region (MRR): the minimal region around c required to achieve the target nines under operational limits; bullseye thickness ≈ diameter(MRR). Calibration may shrink MRR but it is bounded below by instrument/model limits.

---

# Constraints and Non‑Goals

- Not claiming metaphysical identity or exhaustive knowledge.
- Not endorsing solipsistic idealism or deterministic mechanical materialism.
- Inevitability is decision‑theoretic/policy‑conditional, not ontological predestination.

---

# Practice Protocol and Diagnostics

- Freeze order and scope: separate order of being (logos, ordo essendi) from order of knowing (policy, ordo cognoscendi); declare scope signature up front.
- Declare MRR and R(ε); set thresholds/ε, safety buffers, and an error budget; calibrate; monitor drift; escalate on boundary (μ = 1/2).
- Diagnostics
  - Order test: “Is this about what is (logos) or about our grasp (policy)?”
  - Scope signature test: demand domain, conditions, horizon, quantification.
  - Quantifier‑shift test: track slides between exists/usually/always/never.
  - Motte‑and‑Bailey of certainty: detect retreat to weak scope with strong rhetoric.

---

# Relations to Existing Models

- Theory of Intelligibility: dimensional constraints that make reality stably knowable support the existence of nested, actionable rings. See: [theory_of_intelligibility.md](./theory_of_intelligibility.md)
- Ontology of Relations: boundaries are relations of admissibility; informing flows along constraints that define ring transitions. See: [ontology_of_relations.md](./ontology_of_relations.md)
- Enduring Realism: intersubjective invariants ground realism; convergence of rings across observers underwrites objectivity. See: [enduring_realism.md](./enduring_realism.md)
- General Framework: the target model instantiates finite‑agent epistemics with explicit thresholds and calibration. See: [general_framework.md](./general_framework.md)

---

# Examples and Applications

- Scientific inference: detection limits, confidence intervals as ring widths, preregistered decision thresholds.
- Engineering: specification tolerances as rings; pass/fail vs. margin zones (“boundary”) in QA.
- Policy: evidence thresholds for interventions; risk‑based εk selection.
- AI/ML: probability calibration, abstention/deferral in the boundary, OOD rejection as “outside.”
- Microscopy/pathogens: visibility and discriminability thresholds move pathogens from “outside” to “inside”; calibrated SOPs make action inevitable; boundary cases trigger deferral.
- Thermodynamic analogy: phase change as threshold behavior (e.g., freezing) illuminates visibility/discriminability/actionability transitions without implying ontological discreteness.

---

# Micro‑Lexicon and Claim Templates

- “X is true” → “Within [scope signature], X holds with ≥ [nines] reliability; boundary cases handled by [deferral/escalation].”
- “Always/Never” → “Across horizon H, with ≥ [nines] reliability within scope S.”
- “On target/Bullseye” → “Inside MRR with margin ≥ safety buffer; boundary cases deferred or escalated.”
- “Precision” → “Diameter of MRR; decreases with information; bounded below by operational limits.”

---

# Conclusion

The archery target model treats knowledge as finite, nested constraint regions with intrinsically ambiguous boundaries. Crossing a ring transforms outcomes from inconceivable to admissible, and—with thresholds—into functional inevitability. This yields resolvability and action‑level certainty without pretending to perfect resolution. Apophatic limits remain real, not as skepticism, but as the structural horizon that guides inquiry. Realism is preserved via intersubjective invariants; determinism is avoided by making inevitability explicitly policy‑conditional.

---

# Future Work

- Tighten formal measure/topology of rings and boundaries (τk) and their update dynamics.
- Standardize calibration protocols for εk selection by domain (science, law, safety‑critical systems).
- Integrate abstention/deferral policies for boundary cases in ML and decision systems.
- Map equivalences to alternative formalisms (belief functions, imprecise probabilities, rough sets).