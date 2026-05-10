---
type: concept
title: SAE evaluation methods (quantified autointerpretability)
slug: sae-evals
created: 2026-05-10
updated: 2026-05-10
sources: [circuits-updates-june-2024, circuits-updates-july-2024, circuits-updates-august-2024]
tags: [interpretability, sparse-autoencoders, evaluation]
---

# SAE evaluation methods (quantified autointerpretability)

**Methods for measuring whether [sparse-autoencoder](sparse-autoencoders.md) features are interpretable**, beyond the reconstruction-loss + L0-sparsity training objective. The wiki's earliest ingested source for this concept is [Circuits Updates – August 2024](../sources/circuits-updates-august-2024.md) (2024-09-06, Lindsey / Cunningham / Conerly; ed. Templeton), where the framing is called "**quantified autointerpretability**." The motivating gap is named ~70 days earlier in [Circuits Updates – June 2024](../sources/circuits-updates-june-2024.md) (2024-06-28, Cunningham / Conerly): the team replicated the L0/MSE-tradeoff improvements of Gated and TopK SAEs over standard L1 but **explicitly deferred the interpretability comparison** — especially for TopK, which Gao et al. had not tested on this axis — to a planned follow-up. The August update *is* that follow-up. The shared move across all of these methods is to use Claude as a judge of whether the features behave the way their activation evidence suggests they should.

A **second axis** of evaluation — **feature sensitivity** — is added one month earlier in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 5 (Turner / Jermyn / Batson; ed. Batson) and is methodologically separate from the contrastive eval / sort eval / self-explaining-features triple introduced in the August update. The August methods evaluate **specificity** (P(concept | feature fires)); sensitivity-via-dataset-filtering evaluates the converse — P(feature fires | concept present) — using Claude as a relevance judge over a corpus of snippets, with finding that even the *Scaling Monosemanticity* flagship features sit in the top 0.1–10% of features by sensitivity but are not the most sensitive, and **complementary feature families cooperate** to represent broad topics.

## Why this matters

SAE training optimizes a reconstruction + sparsity objective. Both signals are agnostic about whether the resulting features correspond to single, human-readable concepts (monosemanticity) or to mixtures (polysemanticity). Without a separate measurement, one cannot distinguish an SAE that reconstructs activations using interpretable features from one that does so using opaque ones. The Section 1 framing ([circuits-updates-august-2024](../sources/circuits-updates-august-2024.md)) is explicit that interpretability is "a nebulous concept" and that a diverse eval suite is needed.

## What we know

### Contrastive eval

Given dataset examples where a candidate feature activates strongly (string fragments + per-token activation scores), Claude is asked to predict which of two **contrastive prompts** would activate the feature. The concept side is drawn from a manually authored list of 80+ concepts (e.g., "photosynthesis," "sarcasm," "democracy"). Both raw-average and activation-weighted variants are reported ([circuits-updates-august-2024](../sources/circuits-updates-august-2024.md)).

### Sort eval

Given two similar features and one example, Claude is asked which feature would activate on that example. The pair-selection procedure determines difficulty:
- **Random pairs** — broad coverage, easier on average. The headline survivor in the case study.
- **Nearest-neighbor pairs** — drawn from the same concept neighborhood, harder; intended to probe monosemanticity.

Of the candidate metrics in the case study, **sort eval on randomly selected pairs** correlates cleanly with SAE eval loss (reconstruction + sparsity) and is the recommended single-number quality measure ([circuits-updates-august-2024](../sources/circuits-updates-august-2024.md)).

### Self-explaining features

Claude is asked to *generate* a natural-language description of a feature directly from its activation evidence. The explanation can then be re-used as input to a contrastive eval (the explanation is the "concept" side), turning the eval pipeline into a closed loop: generate an interpretation, then verify it predicts feature behavior on held-out evidence ([circuits-updates-august-2024](../sources/circuits-updates-august-2024.md)).

### Feature sensitivity via dataset filtering

A separate methodology introduced in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 5 to measure **sensitivity** — `P(detector fires | concept present)` — which the August-update methods do not directly capture. Pipeline: Claude (3.5 Sonnet) rates how relevant a fuzzy concept is to a 128-token snippet on a 0–10 scale within a 2048-token context, with chain-of-thought reasoning in tags. Ratings filter a broad text corpus into instances of the concept; the rate at which a feature fires on this filtered set is its sensitivity ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

**Validation:** Different Claude versions agree with each other and with human spot checks (high Spearman ρ; low rate of >2-point disagreements). Claude 3 Haiku gives more "all-or-nothing" ratings than other versions ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

**Worked-example finding (160K snippets per concept on the four flagship *Scaling Monosemanticity* features):** the highlighted features mostly do not respond within snippets where Claude (and humans) rate the concept as highly relevant. They sit in the top 0.1–10% of features by sensitivity but are far from the most sensitive. The most-sensitive features still don't capture all snippets and often have reduced specificity (the most-responsive "brain sciences" feature actually fires on experimental methodology with human subjects; the most-responsive transit-infrastructure feature is uninterpretable). Best case: feature 1M/11480 fires on all snippets rated ≥9 for popular tourist attractions. Top-50 features that respond to highest-rated snippets show **vertical banding** — multiple snippet sub-types within one filtered concept, captured by different cooperating features. Implication: **a single feature's sensitivity is not representative of how well the SAE captures a concept** ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

### Validation checks reported

- Manual review confirms incorrect guesses reflect genuinely difficult cases rather than methodology failure.
- Chain-of-thought traces show sensible reasoning over the activation evidence.
- Scores improve monotonically with SAE training tokens and feature count.
- Metrics correlate with SAE evaluation loss (reconstruction + sparsity).

### Worked-example case study

Six SAE variants compared at ~260K features × ~400M tokens on a medium non-frontier model, evaluated via Claude 3 Haiku: Vanilla, TopK, TopK_fixed, Gated, Tanh, Jump_relu. Three metrics from the candidate suite survived correlation against eval loss; sort eval on random pairs is the headline. JumpReLU reproduction failed in the team's setup ([circuits-updates-august-2024](../sources/circuits-updates-august-2024.md)).

## Limitations

- **Captures one notion of interpretability.** The post is explicit that quantified autointerpretability is partial; a diverse evaluation suite is needed.
- **Concept list is rough.** The 80+ concept seed list for contrastive eval is manually authored and described as a first-pass effort.
- **Non-frontier scale.** Methods are validated on a medium non-frontier model with SAEs at ~260K features; frontier-scale validation is not claimed.

## Relationship to other interpretability artifacts

- **[Sparse autoencoders](sparse-autoencoders.md)** — the substrate these evals score. The eval signal is what tells you that one SAE variant produces more interpretable features than another.
- **Claude-as-judge in [alignment audits](alignment-audits.md)** — using Claude to interpret SAE feature activations is the same primitive the best blue team in [auditing-hidden-objectives](../sources/auditing-hidden-objectives.md) (2025-03-13) deployed to win in 90 minutes. The eval methods here are the lower-stakes ancestor of that audit-time primitive.
- **Self-explaining features ↔ [natural language autoencoders](natural-language-autoencoders.md).** Both ask the model to produce text from activations. NLAs train an explicit verbalize-then-reconstruct round trip; self-explaining features ask Claude one-shot for an explanation of an SAE feature given its activation evidence.

## Sources

- [Circuits Updates – June 2024](../sources/circuits-updates-june-2024.md) — 2024-06-28 — **wiki's new earliest ingested source overall** (predates the prior anchor [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) by 33 days). Short preliminary Transformer Circuits Update (Cunningham / Conerly) replicating L0/MSE-tradeoff claims for Gated and TopK SAE variants over standard L1; **explicitly defers the interpretability comparison** — especially for TopK — to a planned follow-up. The motivating gap the August update closes.
- [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) — 2024-07-31 — second-earliest ingested source overall (no longer the earliest — that is now [Circuits Updates – June 2024](../sources/circuits-updates-june-2024.md), 33 days earlier); introduces the **feature sensitivity via dataset filtering** methodology — Claude as relevance judge over 160K snippets per concept — finding that the four flagship *Scaling Monosemanticity* features sit in the top 0.1–10% of features by sensitivity but are not the most sensitive, and that complementary feature families cooperate to represent broad topics.
- [Circuits Updates – August 2024](../sources/circuits-updates-august-2024.md) — 2024-09-06 — second-earliest ingested source overall (no longer the earliest — that is now [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md), 37 days earlier). Founding source for the **specificity** axis of this concept; introduces contrastive eval, sort eval (random and nearest-neighbor), and self-explaining features; six-variant case study identifies sort eval (random pairs) as a reliable single-number SAE quality measure.

## Related

- Concept: [Sparse autoencoders](sparse-autoencoders.md)
- Concept: [Alignment audits](alignment-audits.md)
- Concept: [Natural language autoencoders](natural-language-autoencoders.md)
- Topic: [Interpretability](../topics/interpretability.md)
