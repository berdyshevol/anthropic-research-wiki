---
type: concept
title: SAE evaluation methods (quantified autointerpretability)
slug: sae-evals
created: 2026-05-10
updated: 2026-05-10
sources: [circuits-updates-august-2024]
tags: [interpretability, sparse-autoencoders, evaluation]
---

# SAE evaluation methods (quantified autointerpretability)

**Methods for measuring whether [sparse-autoencoder](sparse-autoencoders.md) features are interpretable**, beyond the reconstruction-loss + L0-sparsity training objective. The wiki's earliest ingested source for this concept is [Circuits Updates – August 2024](../sources/circuits-updates-august-2024.md) (2024-09-06, Lindsey / Cunningham / Conerly; ed. Templeton), where the framing is called "**quantified autointerpretability**." The shared move across all of these methods is to use Claude as a judge of whether the features behave the way their activation evidence suggests they should.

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

- [Circuits Updates – August 2024](../sources/circuits-updates-august-2024.md) — 2024-09-06 — wiki's earliest ingested source overall and founding source for this concept; introduces contrastive eval, sort eval (random and nearest-neighbor), and self-explaining features; six-variant case study identifies sort eval (random pairs) as a reliable single-number SAE quality measure.

## Related

- Concept: [Sparse autoencoders](sparse-autoencoders.md)
- Concept: [Alignment audits](alignment-audits.md)
- Concept: [Natural language autoencoders](natural-language-autoencoders.md)
- Topic: [Interpretability](../topics/interpretability.md)
