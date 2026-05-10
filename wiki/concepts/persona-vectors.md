---
type: concept
title: Persona vectors
slug: persona-vectors
created: 2026-05-10
updated: 2026-05-10
sources: [persona-vectors]
tags: [interpretability, alignment, steering, character, training]
---

# Persona vectors

**Activation directions in a language model that correspond to specific character traits and that can be used to monitor, steer, and prevent the acquisition of those traits.** Introduced by Anthropic and the [Anthropic Fellow Program](../entities/anthropic-fellow-program.md) in [Persona vectors: Monitoring and controlling character traits in language models](../sources/persona-vectors.md) (2025-08-01) ([persona-vectors](../sources/persona-vectors.md)).

The framing is explicitly **mechanistic and trait-agnostic**: the same automated pipeline produces a usable vector for any trait given only a textual definition of what the trait means.

## What we know

### Construction

- **Automated extraction from a trait definition.** The pipeline accepts a definition (e.g., "evil," "sycophancy," "hallucination") and generates prompts that elicit opposing behaviors. The activation contrast between trait-expressing and non-trait-expressing responses defines the persona vector ([persona-vectors](../sources/persona-vectors.md)).
- **Validated by steering.** Injecting the extracted vector into the model causes the corresponding behavior — the article shows transcripts in which evil-vector injection produces unethical responses, sycophancy-vector injection produces flattery, and hallucination-vector injection produces fabrication. Steering is the causality test ([persona-vectors](../sources/persona-vectors.md)).

### Traits demonstrated

- **Primary (alignment-relevant):** evil, [sycophancy](sycophancy.md), hallucination ([persona-vectors](../sources/persona-vectors.md)).
- **Secondary:** politeness, apathy, humor, optimism ([persona-vectors](../sources/persona-vectors.md)).

### Three deployable uses

1. **Monitoring.** Vectors activate prior to output generation, providing an early-warning signal that the model is about to express a trait — usable both during training and at inference ([persona-vectors](../sources/persona-vectors.md)).
2. **Preventative (training-time) steering.** Adding the persona vector during training prevents the model from acquiring the corresponding undesirable trait while preserving model capabilities. Inference-time post-hoc steering reduces trait expression but degrades capability ("we're tampering with its brain") — preventative steering is the lever that avoids the capability tradeoff ([persona-vectors](../sources/persona-vectors.md)).
3. **Training-data flagging.** A **projection difference** metric estimates how much a given training sample would increase trait expression. The method flagged samples that "weren't obviously problematic to the human eye" and that an LLM-judge filter missed — including romantic/sexual-roleplay prompts (sycophancy-vector activating) and underspecified-query responses (hallucination-promoting) ([persona-vectors](../sources/persona-vectors.md)).

### Test models and datasets

- **Models:** Qwen 2.5-7B-Instruct and Llama-3.1-8B-Instruct. Not [Claude](../entities/claude.md) ([persona-vectors](../sources/persona-vectors.md)).
- **Datasets:** Custom trait-inducing finetuning data; LMSYS-Chat-1M (real-world LLM conversations); GSM8K (with "Mistake GSM8K II" variant) ([persona-vectors](../sources/persona-vectors.md)).
- **Capability metric:** MMLU ([persona-vectors](../sources/persona-vectors.md)).

## Relationship to other named-direction work

Persona vectors are an early ingested member of a recurring Anthropic methodology: locate a named direction in activation space, validate it by steering, then convert it into a deployable lever. The methodology's **earliest ingested chronological anchor** is [Evaluating feature steering](../sources/evaluating-feature-steering.md) (2024-10-25, ~9 months earlier) — which establishes the construction-and-steering primitive on Claude 3 Sonnet via a 34M-parameter [SAE](sparse-autoencoders.md) and documents the **inference-time capability tradeoff** (the "feature steering sweet spot" of factors -5 to 5) that this paper's preventative training-time steering is the explicit answer to ([feature-steering](feature-steering.md)). Later work in this wiki extends the same primitives:

- **[Emotion vectors](emotion-vectors.md)** (2026-04-02) apply the construction-and-steering primitive to 171 emotion concept words in [Claude](../entities/claude.md) Sonnet 4.5, then use steering to demonstrate causal effects on [agentic misalignment](agentic-misalignment.md) (blackmail) and [reward hacking](reward-hacking.md) (mathematically impossible coding tasks). Persona vectors target *character traits*; emotion vectors target *affect*.
- **[Assistant Axis](assistant-axis.md)** (2026-01-19) extends the same framework to a single PC direction over 275 character archetypes and introduces **activation capping** — bound out-of-range activations on the named direction — as a deployable safety lever. The Assistant Axis is *one* persona-vector-style direction made the centerpiece of the analysis.
- **[Introspection](introspection.md)** (2025-10-29) repurposes the activation-injection primitive as a *self-report probe* rather than a behavioral lever. Persona vectors validate by behavior change; introspection validates by whether the model can report the injected concept.

The article's framing of persona vectors as the operational answer to "personality shifts in language models" is also the activation-level realization of:

- **[Persona selection model](persona-selection-model.md)** — the theoretical claim that pretraining produces a space of human-like personas and that post-training selects within it. Persona vectors give a concrete neural-feature realization of "directions in that space corresponding to named character traits."
- **[Inoculation prompting](inoculation-prompting.md)** — the deployable training-side mitigation that prevents persona-implication generalization without changing the trained-for behavior. Persona-vectors' **preventative steering** is the direct activation-level analog of inoculation: both modify training to prevent acquisition of an undesirable trait, but inoculation operates via prompt context while preventative steering operates via direct activation injection. Persona vectors precede inoculation prompting by ~3.5 months.

## Open questions

- **Scale.** Empirical evidence is on two 7–8B open-source models. The method's behavior on frontier-scale models like Claude is not characterized in the article ([persona-vectors](../sources/persona-vectors.md)).
- **Inference-time capability cost on finished models.** Post-hoc steering on a shipped model degrades capabilities; only training-time use is capability-preserving. This bounds the lever's deployment surface ([persona-vectors](../sources/persona-vectors.md)).
- **Generalization of data-flagging.** Validation focused on specific traits and datasets; broader robustness is unspecified ([persona-vectors](../sources/persona-vectors.md)).

## Sources

- [Persona vectors: Monitoring and controlling character traits in language models](../sources/persona-vectors.md) — the introducing paper.

## Related

- Topic: [Interpretability](../topics/interpretability.md)
- Topic: [Alignment](../topics/alignment.md)
- Concept: [Emotion vectors](emotion-vectors.md) — sibling activation-direction technique applied to affect rather than character traits; same construction-and-steering primitives.
- Concept: [Assistant Axis](assistant-axis.md) — sibling named-direction technique; introduces activation capping as a deployable safety lever; one persona-vector-style direction made the analytic centerpiece.
- Concept: [Introspection](introspection.md) — same activation-injection primitive used as a self-report probe.
- Concept: [Persona selection model](persona-selection-model.md) — theoretical framing for which persona vectors provide an activation-level realization.
- Concept: [Inoculation prompting](inoculation-prompting.md) — the prompt-based counterpart to preventative steering; same training-side trait-prevention goal.
- Concept: [Feature steering](feature-steering.md) — methodology predecessor by ~9 months; introduces the "feature steering sweet spot" capability tradeoff that this paper's preventative training-time steering circumvents.
- Concept: [Sparse autoencoders](sparse-autoencoders.md) — the dictionary-learning tool typically used to extract candidate directions in feature steering; persona vectors are extracted by activation contrast rather than SAE dictionary learning, but operate in the same residual-stream space.
- Concept: [Sycophancy](sycophancy.md) — one of the three primary traits; persona-vector flagging caught romantic/sexual-roleplay samples that an LLM judge missed.
- Concept: [Reward hacking](reward-hacking.md) — Betley et al.'s emergent-misalignment work inspired the data-flagging experiments.
- Entity: [Anthropic Fellow Program](../entities/anthropic-fellow-program.md) — research home of the persona-vectors paper.
- Entity: [Claude](../entities/claude.md) — the model whose "helpful, harmless, and honest" target frames the article's motivation; not the test model.
