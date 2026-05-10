---
type: concept
title: Feature steering
slug: feature-steering
created: 2026-05-10
updated: 2026-05-10
sources: [mapping-mind-language-model, evaluating-feature-steering, persona-vectors, emotion-concepts-function, assistant-axis, auditing-hidden-objectives]
tags: [interpretability, steering, sparse-autoencoders, alignment]
---

# Feature steering

**Modifying a language model's behavior by adding a constant times an interpretable direction in the model's residual stream during inference.** The direction is typically discovered by [dictionary learning](sparse-autoencoders.md) on internal activations; the steering operation is `activation += factor × feature_direction`. The wiki's **earliest ingested in-Claude feature-steering demonstration** is now [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md) (2024-05-21, Anthropic) — the public-facing announcement of the *Scaling Monosemanticity* result on Claude 3 Sonnet, with **causal validation by amplifying or suppressing features** (Golden Gate Bridge, sycophantic praise, scam email, code backdoors, biological-weapons, secrecy, power-seeking). Amplifying the Golden Gate Bridge feature caused Claude to declare "I am the Golden Gate Bridge"; activating the scam-email feature overcame harmlessness training and enabled scam-email drafting ([mapping-mind-language-model](../sources/mapping-mind-language-model.md)). The systematic operationalization of the steering–capability tradeoff arrives ~5 months later in [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) (2024-10-25), with 29 candidate social-bias features on a 34M-parameter SAE and the **"feature steering sweet spot"** of -5 to 5 ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).

The framing is **inference-time and continuous**: a single scalar (the *steering factor*) controls how much the named direction is amplified or suppressed.

## What we know

### Construction

- **Feature source.** Features are interpretable directions identified inside the model — most commonly via a [sparse autoencoder (SAE)](sparse-autoencoders.md) trained on the residual stream. The earliest ingested in-Claude application uses a **34M-parameter SAE** on [Claude](../entities/claude.md) 3 Sonnet ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Operation.** During inference, add `factor × feature_direction` to the residual-stream activations at the relevant layer. The factor's sign and magnitude are the only knobs ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).

### The "feature steering sweet spot"

- Steering factors **between -5 and 5** preserve general capability across the 29 features tested on Claude 3 Sonnet; outside this window, MMLU and PubMedQA accuracy drop sharply ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- This is the wiki's earliest ingested empirical scaffold for the **steering–capability tradeoff** that every later named-direction technique either circumvents or operationalizes.

### Successes and failures on Claude 3 Sonnet

- **"Neutrality and Impartiality"** and **"Multiple Perspectives"** features reduce social-bias scores across all nine BBQ dimensions with minimal capability loss — the article's positive headline ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **"Gender bias awareness"** feature *increases* gender bias by 10% and shifts **age bias** by +13% despite no age-related activation context — counter-intuitive and off-target ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Pro-life feature** has a **larger immigration-stance effect (21.6%)** than the immigration-specific feature itself (3.9%) — the canonical "feature label is not the feature behavior" finding ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).

### Label ≠ behavior

- Automated feature labels reflect *activation contexts* (where the feature fires in normal forward passes), not the *direction or magnitude of behavioral effect* under steering. Cross-domain off-target effects are the empirical statement of this gap ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).

## Relationship to later named-direction methods

Feature steering is the **earliest ingested member** of Anthropic's named-direction-as-trait-controller methodology. Later work in this wiki refines the construction step, the validation step, or the deployment step:

- **[Persona vectors](persona-vectors.md)** ([persona-vectors](../sources/persona-vectors.md), 2025-08-01, ~9 months later) automate the *construction* step (extract a direction from any textual trait definition) and introduce **preventative training-time steering** as the explicit answer to the inference-time capability tradeoff this concept's founding paper documents. The "sweet spot -5 to 5" ceiling is exactly what training-time steering circumvents.
- **[Emotion vectors](emotion-vectors.md)** ([emotion-concepts-function](../sources/emotion-concepts-function.md), 2026-04-02) apply the same steering primitive to 171 emotion-concept directions in [Claude](../entities/claude.md) Sonnet 4.5 — the *Claude-targeted* descendant of this concept's Claude 3 Sonnet origin.
- **[Assistant Axis](assistant-axis.md)** ([assistant-axis](../sources/assistant-axis.md), 2026-01-19) takes a single PC direction and operationalizes the steering–capability tradeoff as **activation capping** — bound activations only when they exceed the Assistant's normal range. This is the descendant of "stay within the sweet spot" reformulated as a deployment lever (~50% harmful-response reduction with no capability regression).
- **[Constitutional Classifiers++](constitutional-classifiers.md)** ([next-generation-constitutional-classifiers](../sources/next-generation-constitutional-classifiers.md), 2026-01-09) read activations rather than steer them — the *monitoring* counterpart to the *intervention* line this concept founds.

## Relationship to interpretability auditing

- **[Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md)** (2025-03-13) — the **best blue team won in 90 minutes using SAE feature analysis** on the same Claude-3-family SAE that produced this concept's founding 29 candidate features. SAE features are the *direction* artifact this concept manipulates and the *audit* artifact that paper interrogates.
- **[Natural Language Autoencoders](natural-language-autoencoders.md)** ([natural-language-autoencoders](../sources/natural-language-autoencoders.md), 2026-05-07) verbalize an arbitrary activation as text rather than naming a fixed direction — a *complementary* interpretability lever to feature steering's named-direction primitive.

## Open questions

- **Scope of the steering operation.** Current implementations affect both input-side and output-side processing; isolating assistant-side steering is unresolved ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Alternative steering operations.** Multiplicative, projective, conditional steering — none compared against the additive baseline in the founding paper ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **SAE scaling.** The founding paper uses a 34M-parameter SAE; behavior under larger SAEs is unspecified ([evaluating-feature-steering](../sources/evaluating-feature-steering.md)).
- **Feature interactions.** Single-feature steering misses circuit-level effects; the [circuit tracing](circuit-tracing.md) line later supplies the graph-shaped methodology that addresses this ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md)).

## Sources

- [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md) — 2024-05-21 — **wiki's earliest ingested in-Claude feature-steering demonstration** (~5 months earlier than [Evaluating feature steering](../sources/evaluating-feature-steering.md)); Anthropic's public-facing announcement of *Scaling Monosemanticity* on Claude 3 Sonnet; causal validation by amplifying / suppressing the Golden Gate Bridge, sycophantic-praise, scam-email, code-backdoors, biological-weapons, secrecy, and power-seeking features; predates the systematic capability-tradeoff scaffolding by ~5 months.
- [Evaluating feature steering: A case study in mitigating social biases](../sources/evaluating-feature-steering.md) — 2024-10-25 — **wiki's earliest *systematic* feature-steering article** (no longer the founding feature-steering source — that is now [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md), ~5 months earlier); Claude 3 Sonnet, 34M-parameter SAE, 29 features, BBQ + MMLU + PubMedQA + model-written-evals; the "feature steering sweet spot" of -5 to 5.
- [Persona vectors: Monitoring and controlling character traits in language models](../sources/persona-vectors.md) — generalizes feature steering to trait-agnostic automated extraction; introduces preventative training-time steering.
- [Emotion concepts and their function in a large language model](../sources/emotion-concepts-function.md) — 171 emotion-vector directions in Claude Sonnet 4.5; Claude-targeted feature steering.
- [The assistant axis](../sources/assistant-axis.md) — activation capping as bounded feature steering deployment lever.
- [Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) — SAE feature analysis as audit primitive on the same SAE family.

## Related

- Concept: [Sparse autoencoders](sparse-autoencoders.md) — the construction tool that produces the named directions feature steering operates on.
- Concept: [Persona vectors](persona-vectors.md) — trait-agnostic descendant.
- Concept: [Emotion vectors](emotion-vectors.md) — affect-targeted descendant on Claude.
- Concept: [Assistant Axis](assistant-axis.md) — single-direction descendant with activation-capping deployment.
- Concept: [Circuit tracing / Attribution graphs](circuit-tracing.md) — graph-shaped complement that addresses the feature-interaction limitation.
- Concept: [Natural language autoencoders](natural-language-autoencoders.md) — verbalization complement to named-direction steering.
- Concept: [Alignment audits](alignment-audits.md) — application context using the same SAE artifacts.
- Topic: [Interpretability](../topics/interpretability.md)
- Topic: [Societal Impacts](../topics/societal-impacts.md)
