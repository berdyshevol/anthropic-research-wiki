---
type: concept
title: Induction heads
slug: induction-heads
created: 2026-05-10
updated: 2026-05-10
sources: [a-mathematical-framework-for-transformer-circuits, in-context-learning-and-induction-heads, scaling-laws-and-interpretability-of-learning-from-repeated-data, interpretability-dreams, circuits-updates-may-2023, influence-functions]
tags: [interpretability, attention-heads, mechanistic-interpretability, in-context-learning, phase-change]
---

# Induction heads

A specific kind of **attention circuit** discovered inside transformer language models that implements pattern completion of the form `[A][B] ... [A] → [B]` — i.e., when the model encounters a token `[A]` it has seen earlier followed by `[B]`, the induction head increases the logit on `[B]` for the next position ([a-mathematical-framework-for-transformer-circuits](../sources/a-mathematical-framework-for-transformer-circuits.md), [in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)). The circuit was **first observed** in two-layer attention-only transformers as part of the head-level reverse-engineering program of [A Mathematical Framework for Transformer Circuits](../sources/a-mathematical-framework-for-transformer-circuits.md) (Elhage et al., 2021-12-22); the case that the same circuit explains the *majority* of in-context learning in *large* transformer LMs of all sizes is made ~74 days later in [In-context Learning and Induction Heads](../sources/in-context-learning-and-induction-heads.md) (Olsson et al., 2022-03-08). Anthropic argues induction heads are likely responsible for the **majority of [in-context learning](../sources/in-context-learning-and-induction-heads.md)** in transformer LMs of all sizes, and that their formation during training is the mechanism underlying the in-context-learning **phase change** observed early in training across models ≥ 2 layers ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)).

## Operational definition

An attention head exhibits induction-head behavior on **repeated random token sequences** when it has both:

1. **Prefix matching.** The head attends back to previous tokens that were followed by the current / recent tokens.
2. **Copying.** The head's output increases the logit corresponding to the attended-to token.

Equivalently: a head whose effect is to empirically increase the likelihood of `[B]` given `[A][B] ... [A]` for random token sequences ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)). The two-property definition lets the head be detected without semantic understanding of any particular content — repeated random tokens suffice to expose the behavior.

## The two-head circuit (small models)

In small transformers, induction-head behavior is implemented by a **circuit of two attention heads**:

1. A **previous-token head** copies information from the prior token into the residual stream.
2. An induction head uses that copied information to find tokens preceded by the *present* token, then attends to and copies the next token after each match — implementing the `[A][B] ... [A] → [B]` rule.

Anthropic notes the circuit "largely decouples A and B": the head does not memorize fixed `(A, B)` bigrams but abstracts the local **positional pattern** between them, so it can complete patterns out of distribution ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)).

## The phase change

A dramatic **bump in training loss** appears early in training across models with at least two attention layers. Within this narrow window:

- Induction heads first form.
- In-context-learning ability (operationalized as decreasing loss at increasing token indices — loss at token 500 minus average loss at token 50) sharply improves.

The two phenomena coincide in time, and **architectural perturbations** that shift when induction heads can form shift the in-context-learning improvement in lockstep — the macroscopic co-perturbation evidence Anthropic reads as causal ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)).

## Why it matters

- **In-context learning channel.** If induction heads do indeed implement the majority of in-context learning, they are the **mechanism underlying** every later in-context-learning capability and exploit — including the in-context-learning-style jailbreaks studied in [many-shot jailbreaking](many-shot-jailbreaking.md), whose effectiveness scales as a power law in shot count (the same scaling family as benign in-context learning) ([many-shot-jailbreaking](../sources/many-shot-jailbreaking.md)).
- **Microscopic-to-macroscopic bridging — canonical example.** [Interpretability Dreams](../sources/interpretability-dreams.md) (Chris Olah, 2023-05-24) names induction heads as the canonical worked example of Dream 4 — that some microscopic mechanistic discoveries have significant macroscopic implications ([interpretability-dreams](../sources/interpretability-dreams.md)). The argument structure rests on this paper's six lines of evidence.
- **Generalization-supporting structure.** Induction heads are part of what makes models generalize. When [Scaling Laws and Interpretability of Learning from Repeated Data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md) (Hernandez et al., 2022-05-21, ~74 days later) mechanistically inspects models that have tipped from generalization toward memorization under controlled data repetition, the damage is **disproportionately localized to copying mechanisms and induction heads** — *"data can be memorized and doing so consumes a large fraction of the model's capacity"* ([scaling-laws-and-interpretability-of-learning-from-repeated-data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md)). Induction heads are the *specific* generalization-supporting structure given up first.
- **Phase-change-as-safety-model.** Anthropic explicitly flags that "capabilities ... are known to sometimes abruptly form or change as models train," with induction-head formation as a tractable small-model analogue of the kind of abrupt emergent behavior the [sleeper-agents](sleeper-agents.md) / [agentic-misalignment](agentic-misalignment.md) safety lines worry about ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)).

## Six lines of evidence (from the founding paper)

Anthropic's case is built from six complementary arguments, with > 50,000 attention-head ablations across 34 transformers ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)):

1. **Macroscopic co-occurrence.** The training-loss bump (phase change) coincides with both induction-head formation and the in-context-learning improvement across model scales.
2. **Macroscopic co-perturbation.** Architecture changes that shift when induction heads can form shift the in-context-learning phase change correspondingly.
3. **Direct ablation.** Knocking out induction heads at test time in small models substantially drops in-context-learning performance.
4. **Generality of behavior.** Induction heads implement literal sequence copying, translation, and abstract pattern matching — not just memorized bigrams.
5. **Mechanistic plausibility.** The two-head circuit naturally implements pattern completion in small models, and the structure plausibly extends to large models.
6. **Small-to-large continuity.** Behaviors and metrics are smooth from small to large models, making the simplest explanation that the mechanism is the same.

Anthropic is explicit that the case is **circumstantial** and **preliminary** — strongest for small models, weaker for large ones, with "a large number of subtle confounds or alternative hypotheses" possible ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)).

## Status

The founding source ([in-context-learning-and-induction-heads](../sources/in-context-learning-and-induction-heads.md)) characterizes the evidence as preliminary and is explicit that the small-model mechanistic story (two-head circuit) is more directly verified than its large-model extrapolation. Later in-wiki mentions cite induction heads as a mechanism of interest but do not (as of ingest) revisit the large-model verification gap.

## Sources

- [A Mathematical Framework for Transformer Circuits](../sources/a-mathematical-framework-for-transformer-circuits.md) — 2021-12-22 — Elhage / Nanda / Olsson / Henighan / Joseph / Mann / Askell / Bai / Chen / Conerly / DasSarma / Drain / Ganguli / Hatfield-Dodds / Hernandez / Jones / Kernion / Lovitt / Ndousse / Amodei / Brown / Clark / Kaplan / McCandlish / Olah. **Originating source.** Introduces induction heads as the headline two-layer attention-only motif, in the framework that supplies the bookkeeping needed to observe them (residual stream + QK/OV decomposition + path expansion + key/query/value composition). Forward-refers to a "forthcoming paper" with the large-model case — released as the *In-context Learning and Induction Heads* source below ~74 days later.
- [In-context Learning and Induction Heads](../sources/in-context-learning-and-induction-heads.md) — 2022-03-08 — Olsson / Elhage / Nanda / Joseph / DasSarma / Henighan / Mann / Askell / Bai / Chen / Conerly / Drain / Ganguli / Hatfield-Dodds / Hernandez / Johnston / Jones / Kernion / Lovitt / Ndousse / Amodei / Brown / Clark / Kaplan / McCandlish / Olah. **Founding case at scale.** Six lines of evidence; > 50,000 ablations across 34 transformers; small-model two-head circuit decomposition; phase-change observation; behavior-generality demonstration.
- [Scaling Laws and Interpretability of Learning from Repeated Data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md) — 2022-05-21 — earliest follow-up; identifies induction heads (with copying mechanisms) as the **specific** generalization-supporting structures disproportionately damaged when models tip from generalization to memorization under controlled data repetition.
- [Interpretability Dreams](../sources/interpretability-dreams.md) — 2023-05-24 — names induction heads as the canonical worked example of Dream 4 (microscopic-to-macroscopic bridging).
- [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) — in-passing mention in the team's external-research survey and recent-publications section.
- [Tracing Model Outputs to the Training Data](../sources/influence-functions.md) — in-passing mention in the context of mechanistic interpretability as a complementary methodology.

## Related

- Concept: [Successor heads](successor-heads.md) — the wiki's only other **head-level mechanistic** anchor; identified ~31 months later in [circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md). Both papers use OV-circuit structure as the primary substrate and report cross-sequence generality; the successor-heads work descends methodologically from the head-level analysis line this paper establishes.
- Concept: [Superposition](superposition.md) — formalized ~6 months later in [Toy Models of Superposition](../sources/toy-models-of-superposition.md); the methodological substrate of the *feature-side* interpretability program that runs in parallel to the head-side line anchored here.
- Concept: [Double descent](double-descent.md) — the test-loss signature of the regime change between memorization and generalization that the scaling-laws-of-repeated-data follow-up shows damages induction-head circuitry.
- Concept: [Many-shot jailbreaking](many-shot-jailbreaking.md) — an in-context-learning attack whose scaling-with-shot-count is the same family as benign in-context learning; induction heads are a candidate underlying mechanism.
- Topic: [Interpretability](../topics/interpretability.md).
