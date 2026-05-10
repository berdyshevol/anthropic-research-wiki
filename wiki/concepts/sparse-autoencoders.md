---
type: concept
title: Sparse autoencoders (SAEs)
slug: sparse-autoencoders
created: 2026-05-10
updated: 2026-05-10
sources: [evaluating-feature-steering, auditing-hidden-objectives]
tags: [interpretability, dictionary-learning, features]
---

# Sparse autoencoders (SAEs)

**Neural networks trained to reconstruct a model's internal activations from a sparse linear combination of learned dictionary directions** — Anthropic's primary tool for identifying interpretable directions ("features") inside [Claude](../entities/claude.md). The output is a feature dictionary; each feature is a direction in activation space that fires for a (usually narrow) set of inputs and can be used as the substrate for [feature steering](feature-steering.md), [alignment audits](alignment-audits.md), or [crosscoder model diffing](model-diffing.md).

The wiki's earliest ingested in-Claude SAE deployment is the **34M-parameter SAE** trained on Claude 3 Sonnet's residual stream that produced the 29 candidate features in [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) (2024-10-25, the wiki's earliest ingested source overall) ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).

## What we know

### Construction

- **Dictionary learning objective.** SAEs are trained to reconstruct activations as sparse combinations of learned directions; the L1 penalty enforces that few directions are active for any given input. Each direction is the candidate "feature" ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Layer.** SAEs are typically trained on the residual stream at a chosen layer of the target model.
- **Scale.** The earliest ingested in-Claude SAE has 34M parameters on Claude 3 Sonnet ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)). Anthropic SAE scaling beyond this is referenced as an open research direction.

### Deployable use cases (in the wiki so far)

1. **[Feature steering](feature-steering.md).** Add a constant times a feature direction to the residual stream during inference to bias model behavior. The earliest ingested application examines 29 social-bias features; the "feature steering sweet spot" of factors -5 to 5 preserves capability ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
2. **[Alignment audits](alignment-audits.md).** SAE feature analysis is the technique the **best blue team used to win in 90 minutes** during the [auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) blind-auditing game on a Claude 3.5 Haiku variant trained with a hidden RM-sycophancy objective. SAEs win specifically where surface-level semantic search would miss connections (chocolate-in-omelettes-style biases) ([auditing-hidden-objectives](../sources/auditing-hidden-objectives.md)).

### "Label ≠ behavior"

- Automated feature labels reflect *activation contexts* (where the feature fires in normal forward passes), not the *behavioral effect* under steering. Cross-domain off-target effects in feature steering are the empirical statement of this gap ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- The capacity-competition diagnosis in [crosscoder model diffing](model-diffing.md) is the mechanism-side restatement of why this matters: shared latents amortize cost across uses, so exclusive latents pack more meaning per slot and are denser/more polysemantic ([crosscoder-model-diffing](../sources/crosscoder-model-diffing.md)).

## Relationship to other interpretability artifacts

- **[Crosscoders](model-diffing.md)** generalize the SAE construction across two models at once, yielding shared and model-exclusive feature dictionaries used for [model diffing](model-diffing.md).
- **[Natural language autoencoders](natural-language-autoencoders.md)** are a *complementary* primitive — instead of naming fixed directions, they verbalize an arbitrary activation as text and reconstruct it ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).
- **[Circuit tracing / attribution graphs](circuit-tracing.md)** consume features (typically from SAEs or crosscoders/transcoders) as nodes and link them into computational graphs ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md)).
- **[Persona vectors](persona-vectors.md)** and **[emotion vectors](emotion-vectors.md)** are extracted by activation contrast rather than dictionary learning, but operate in the same residual-stream activation space and are validated by the same steering primitive SAE features support.

## Open questions

- **SAE scaling.** Behavior of much larger SAEs on Claude is not characterized in ingested sources ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Polysemanticity of exclusive latents.** Capacity competition makes model-exclusive latents denser and more polysemantic in the basic L1 setup; the [crosscoder model diffing](../sources/crosscoder-model-diffing.md) update proposes a designated-shared-features mitigation ([crosscoder-model-diffing](../sources/crosscoder-model-diffing.md)).
- **Feature labels.** Automated labels capture activation context but not behavioral effect — the recurring caveat across feature-steering, alignment-audit, and model-diffing applications.

## Sources

- [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) — earliest ingested in-Claude SAE deployment; 34M-parameter SAE on Claude 3 Sonnet; 29 candidate social-bias features.
- [Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) — SAE feature analysis as the winning audit primitive in a blind game on a Claude 3.5 Haiku variant with a hidden RM-sycophancy objective.

## Related

- Concept: [Feature steering](feature-steering.md) — the primary deployable use of SAE features in the wiki.
- Concept: [Alignment audits](alignment-audits.md) — the audit application of SAE features.
- Concept: [Model diffing](model-diffing.md) — crosscoders generalize the SAE construction across two models.
- Concept: [Natural language autoencoders](natural-language-autoencoders.md) — complementary verbalization primitive.
- Concept: [Circuit tracing / Attribution graphs](circuit-tracing.md) — consumes features as graph nodes.
- Topic: [Interpretability](../topics/interpretability.md)
