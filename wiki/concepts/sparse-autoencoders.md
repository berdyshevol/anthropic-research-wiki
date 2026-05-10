---
type: concept
title: Sparse autoencoders (SAEs)
slug: sparse-autoencoders
created: 2026-05-10
updated: 2026-05-10
sources: [circuits-updates-sept-2024, features-as-classifiers, evaluating-feature-steering, auditing-hidden-objectives]
tags: [interpretability, dictionary-learning, features]
---

# Sparse autoencoders (SAEs)

**Neural networks trained to reconstruct a model's internal activations from a sparse linear combination of learned dictionary directions** — Anthropic's primary tool for identifying interpretable directions ("features") inside [Claude](../entities/claude.md). The output is a feature dictionary; each feature is a direction in activation space that fires for a (usually narrow) set of inputs and can be used as the substrate for [feature steering](feature-steering.md), classification, [alignment audits](alignment-audits.md), or [crosscoder model diffing](model-diffing.md).

The wiki's **earliest ingested SAE-related source** is the preliminary [Circuits Updates – September 2024](../sources/circuits-updates-sept-2024.md) (2024-10-01, Anthropic interpretability team) — a one-paragraph methodological note reporting that **oversampling a topic in the SAE training set yields more granular features for that topic**. This is the methodological lever the next ingested SAE source — [Using dictionary learning features as classifiers](../sources/features-as-classifiers.md) (2024-10-16, Bricken / Marcus / Mishra-Sharma / Tong / Perez / Sharma / Rivoire / Henighan, edited by Jermyn) — adopts as a load-bearing pipeline choice (synthetic-biology data oversampling during SAE training), and which [features-as-classifiers](../sources/features-as-classifiers.md) cites by name ("methodology referenced as the Anthropic Circuits Updates September Update"). Both work on the **same 18-layer Anthropic-trained transformer**. The wiki's **earliest ingested deployment of SAE features** is therefore [features-as-classifiers](../sources/features-as-classifiers.md), the wiki's **earliest ingested in-Claude SAE deployment** remains the **34M-parameter SAE** trained on Claude 3 Sonnet's residual stream that produced the 29 candidate features in [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) (2024-10-25, 24 days after the Sept 2024 update) ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)). The three papers occupy adjacent niches: Sept 2024 contributes the **training-data lever**, [features-as-classifiers](../sources/features-as-classifiers.md) uses SAE features as **classifier inputs**, [evaluating-feature-steering](../sources/evaluating-feature-steering.md) uses SAE features as **steering directions**.

## What we know

### Construction

- **Dictionary learning objective.** SAEs are trained to reconstruct activations as sparse combinations of learned directions; the L1 penalty enforces that few directions are active for any given input. Each direction is the candidate "feature" ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Layer.** SAEs are typically trained on the residual stream at a chosen layer of the target model.
- **Scale.** The earliest ingested in-Claude SAE has 34M parameters on Claude 3 Sonnet ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)). Anthropic SAE scaling beyond this is referenced as an open research direction.
- **Training-data composition matters.** **Oversampling a topic in the SAE training set yields more detailed, granular features related to that topic** — a one-paragraph qualitative result in [Circuits Updates – September 2024](../sources/circuits-updates-sept-2024.md) and the methodological lever [features-as-classifiers](../sources/features-as-classifiers.md) adopts as a load-bearing pipeline choice for its synthetic-biology bioweapon-prompt classifier 15 days later ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md), [features-as-classifiers](../sources/features-as-classifiers.md)).

### Deployable use cases (in the wiki so far)

1. **Classifier input substrate.** SAE features as inputs to **L1-regularized linear classifiers** (and decision trees on features as a more aggressively interpretable, less accurate alternative). On synthetic in-distribution and synthetic-different-generator distributions, feature classifiers with **max-pooling** aggregation match or slightly exceed raw-activation L2 baselines; on a human-expert held-out distribution, **last-token** aggregation outperforms max-pooling and feature classifiers no longer dominate. Decision trees on features are flagged as "particularly interpretable" — the only ingested instance of that substrate. The paper's framing of **raw-activation classifiers as a "strong baseline"** when performance is prioritized over interpretability is the position the production-scale **internal-probe classifier** branch of [Constitutional Classifiers++](constitutional-classifiers.md) ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)) effectively adopts at frontier scale ~15 months later — that branch reads raw [Claude](../entities/claude.md) activations to capture "Claude's gut intuitions" rather than SAE-feature decompositions ([features-as-classifiers](../sources/features-as-classifiers.md), [next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md)).
2. **[Feature steering](feature-steering.md).** Add a constant times a feature direction to the residual stream during inference to bias model behavior. The earliest ingested application examines 29 social-bias features; the "feature steering sweet spot" of factors -5 to 5 preserves capability ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
3. **[Alignment audits](alignment-audits.md).** SAE feature analysis is the technique the **best blue team used to win in 90 minutes** during the [auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) blind-auditing game on a Claude 3.5 Haiku variant trained with a hidden RM-sycophancy objective. SAEs win specifically where surface-level semantic search would miss connections (chocolate-in-omelettes-style biases) ([auditing-hidden-objectives](../sources/auditing-hidden-objectives.md)).

### "Label ≠ behavior"

- Automated feature labels reflect *activation contexts* (where the feature fires in normal forward passes), not the *behavioral effect* under steering. Cross-domain off-target effects in feature steering are the empirical statement of this gap ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- The classifier-side analog is **spurious correlations** discoverable via feature visualizations — the labeled-data patterns the classifier ends up tracking are not the patterns the dataset's authors intended, and once identified can be turned into adversarial inputs that activate the spurious feature without containing the targeted harmful content. The wiki's earliest ingested empirical statement of this concern, predating the steering-side off-target findings by 9 days ([features-as-classifiers](../sources/features-as-classifiers.md)).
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

- [Circuits Updates – September 2024](../sources/circuits-updates-sept-2024.md) — 2024-10-01 — **wiki's earliest ingested SAE-related source overall**; one-paragraph methodological note that **oversampling a topic in the SAE training set yields more granular features for that topic** — the lever later inherited by [features-as-classifiers](../sources/features-as-classifiers.md). Same 18-layer Anthropic-trained transformer used as both papers' base.
- [Using dictionary learning features as classifiers](../sources/features-as-classifiers.md) — 2024-10-16 — **earliest ingested SAE-deployment source**; SAE on the middle residual stream of an 18-layer transformer with synthetic-biology data oversampling (methodology from the Sept 2024 update), used as input space for bioweapon-prompt classifiers; the L1-feature-classifier vs. L2-raw-activation comparison and the feature-visualization-driven spurious-correlation discovery are the wiki's earliest ingested SAE-as-classifier-substrate primitives. Authorship overlaps with the later [crosscoder model diffing](model-diffing.md) line (Bricken / Mishra-Sharma / Jermyn).
- [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) — earliest ingested **in-Claude** SAE deployment; 34M-parameter SAE on Claude 3 Sonnet; 29 candidate social-bias features.
- [Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) — SAE feature analysis as the winning audit primitive in a blind game on a Claude 3.5 Haiku variant with a hidden RM-sycophancy objective.

## Related

- Concept: [Feature steering](feature-steering.md) — the primary deployable use of SAE features in the wiki.
- Concept: [Alignment audits](alignment-audits.md) — the audit application of SAE features.
- Concept: [Model diffing](model-diffing.md) — crosscoders generalize the SAE construction across two models.
- Concept: [Natural language autoencoders](natural-language-autoencoders.md) — complementary verbalization primitive.
- Concept: [Circuit tracing / Attribution graphs](circuit-tracing.md) — consumes features as graph nodes.
- Topic: [Interpretability](../topics/interpretability.md)
