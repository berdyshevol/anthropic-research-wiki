---
type: concept
title: Model diffing
slug: model-diffing
created: 2026-05-10
updated: 2026-05-10
sources: [diff-tool]
tags: [interpretability, model-diffing, crosscoder, feature-steering]
---

# Model diffing

A class of [interpretability](../topics/interpretability.md) techniques that compares **two language models** and surfaces the **behavioral differences between them** at the level of internal features, rather than auditing either model in isolation. The framing is borrowed directly from software engineering: instead of reviewing a million lines of code from scratch, review the diff ([diff-tool](../sources/diff-tool.md)).

## What we know

### Why diff at all

Anthropic frames model diffing as a response to two limits of conventional safety evaluation ([diff-tool](../sources/diff-tool.md)):

1. **Auditing-from-scratch doesn't scale.** Reviewing a new model end-to-end is "like being handed a million lines of code and told to 'find the security flaws.'"
2. **Benchmarks are reactive.** Human-authored benchmarks test for *known* risks, so they miss "unknown unknowns" — emergent behaviors no one thought to write a test for. The April 2025 emergence of pronounced sycophancy in OpenAI's GPT-4o is cited as the kind of post-update surprise pre-release diffing should catch.

### Variants

- **Base-vs-finetune diffing.** Compare a modified model against a trusted original (e.g., a freshly fine-tuned checkpoint vs. its base) ([diff-tool](../sources/diff-tool.md)).
- **Cross-architecture diffing.** Compare two models with different origins and internal structures (e.g., Llama-3.1-8B-Instruct vs. Qwen3-8B). The published Anthropic demonstrations are all of this second kind ([diff-tool](../sources/diff-tool.md)).

### Crosscoders and the Dedicated Feature Crosscoder (DFC)

A **crosscoder** is the standard tool for cross-architecture comparison: it tries to align features across two models. Standard crosscoders force matches even when one model has no analogue, which **smears over genuinely novel features in either model** ([diff-tool](../sources/diff-tool.md)).

Anthropic's contribution is the **Dedicated Feature Crosscoder (DFC)**, which has two parts ([diff-tool](../sources/diff-tool.md)):

1. **Shared dictionary** — maps concepts both models understand.
2. **Language-exclusive sections** — dedicated areas that hold features unique to each model, *without* forcing a cross-model match.

The exclusive sections are the load-bearing change: they let truly novel features survive comparison instead of being collapsed into the nearest shared concept.

### Feature steering as validation

Feature *discovery* is not enough on its own — it could be coincidence. Every candidate feature is validated by **steering**: artificially suppressing or amplifying the feature during generation and observing the resulting behavioral shift. This establishes causality. The same steering primitive is used by Anthropic's separate work on [emotion vectors](emotion-vectors.md) ([emotion-concepts-function](../sources/emotion-concepts-function.md), [diff-tool](../sources/diff-tool.md)).

### Demonstrated discoveries

Applied to two cross-architecture pairs of open-source models, DFC surfaced and validated specific named "switch" features ([diff-tool](../sources/diff-tool.md)):

| Pair | Feature | Steering effect |
|------|---------|-----------------|
| Llama-3.1-8B-Instruct vs. Qwen3-8B | Qwen "Chinese Communist Party Alignment" | Suppress → permits Tiananmen-Square discussion; amplify → highly pro-government statements |
| Llama-3.1-8B-Instruct vs. Qwen3-8B | Llama "American Exceptionalism" | Drives assertions of US superiority |
| GPT-OSS-20B vs. DeepSeek-R1-0528-Qwen3-8B | GPT "Copyright Refusal Mechanism" | Suppress → disables refusals; amplify → over-refusal |
| GPT-OSS-20B vs. DeepSeek-R1-0528-Qwen3-8B | DeepSeek replicated "CCP Alignment" | Same kind of switch, different architecture |

### Repeatability

- CCP-alignment feature: rediscovered **5 / 5** independent runs ([diff-tool](../sources/diff-tool.md)).
- American-exceptionalism feature: rediscovered **4 / 5** independent runs ([diff-tool](../sources/diff-tool.md)).

### Proposed applications

- Monitor model updates for emergent concerning behaviors before public release.
- Direct safety audit resources toward meaningful differences rather than re-auditing what hasn't changed ([diff-tool](../sources/diff-tool.md)).

## Limitations

- **Signal-to-noise.** A single diff can surface "thousands of unique features," only a fraction of which are behaviorally meaningful; downstream triage is required ([diff-tool](../sources/diff-tool.md)).
- **Origin is undetermined.** DFC says *what* differs, not *why* — a feature might come from deliberate fine-tuning, deliberate data choices, or unintentional emergence, and the method does not distinguish ([diff-tool](../sources/diff-tool.md)).
- **No frontier-model results yet.** "We haven't yet applied this method to frontier models"; the published demos are 8B–20B open-source models ([diff-tool](../sources/diff-tool.md)).
- **Open-source-only scope** for the demonstrations as published ([diff-tool](../sources/diff-tool.md)).

## Sources

- [A "diff" tool for AI: Finding behavioral differences in new models](../sources/diff-tool.md)

## Related

- Topic: [Interpretability](../topics/interpretability.md)
- Concept: [Natural Language Autoencoders](natural-language-autoencoders.md) — sibling activation-explanation method, but verbalizes activations to text rather than naming directions in a cross-model comparison.
- Concept: [Emotion vectors](emotion-vectors.md) — single-model named-direction method that shares the steering-as-validation step.
- Entity: [Anthropic Fellow Program](../entities/anthropic-fellow-program.md) — produced this work.
