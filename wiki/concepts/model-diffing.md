---
type: concept
title: Model diffing
slug: model-diffing
created: 2026-05-10
updated: 2026-05-10
sources: [crosscoder-model-diffing, diff-tool]
tags: [interpretability, model-diffing, crosscoder, feature-steering, sparse-autoencoder]
---

# Model diffing

A class of [interpretability](../topics/interpretability.md) techniques that compares **two language models** and surfaces the **behavioral differences between them** at the level of internal features, rather than auditing either model in isolation. The framing is borrowed directly from software engineering: instead of reviewing a million lines of code from scratch, review the diff ([diff-tool](../sources/diff-tool.md)).

The wiki's earliest ingested anchor for the technique is the Anthropic Interpretability Team's **[Insights on Crosscoder Model Diffing](../sources/crosscoder-model-diffing.md)** (2025-02-20) — a Transformer Circuits Update flagging that the basic crosscoder loss has a structural failure mode (model-exclusive latents become more polysemantic than shared latents because of capacity competition) and proposing a designated-shared-features fix. The [diff-tool](../sources/diff-tool.md) DFC architecture (2026-03-13, ~13 months later) is the productionized successor of that mitigation.

## What we know

### Why diff at all

Anthropic frames model diffing as a response to two limits of conventional safety evaluation ([diff-tool](../sources/diff-tool.md)):

1. **Auditing-from-scratch doesn't scale.** Reviewing a new model end-to-end is "like being handed a million lines of code and told to 'find the security flaws.'"
2. **Benchmarks are reactive.** Human-authored benchmarks test for *known* risks, so they miss "unknown unknowns" — emergent behaviors no one thought to write a test for. The April 2025 emergence of pronounced sycophancy in OpenAI's GPT-4o is cited as the kind of post-update surprise pre-release diffing should catch.

### Variants

- **Base-vs-finetune diffing.** Compare a modified model against a trusted original (e.g., a freshly fine-tuned checkpoint vs. its base) ([diff-tool](../sources/diff-tool.md)).
- **Cross-architecture diffing.** Compare two models with different origins and internal structures (e.g., Llama-3.1-8B-Instruct vs. Qwen3-8B). The published Anthropic demonstrations are all of this second kind ([diff-tool](../sources/diff-tool.md)).

### Crosscoders, capacity competition, and the Dedicated Feature Crosscoder (DFC)

A **crosscoder** is a [sparse-autoencoder](../topics/interpretability.md) variant that jointly encodes and decodes activations from two models through one shared dictionary, with one encoder/decoder per model per latent. Per-model decoder norm makes "lives in model A only / model B only / both" a structural property of every learned latent. The technique was introduced by **Lindsey et al.** ([crosscoder-model-diffing](../sources/crosscoder-model-diffing.md)).

The headline failure mode of the basic crosscoder, identified in the [Crosscoder Model Diffing](../sources/crosscoder-model-diffing.md) update (2025-02-20), is **capacity competition**: under L1 sparsity, shared latents amortize cost across both models and are cheap to retain, so model-exclusive latents have to pack more meaning per slot to clear the loss bar. The result is that **model-exclusive latents become *more* polysemantic and denser than shared ones** — the opposite of what the most natural reading of the method assumes. The proposed mitigation in that update is to **designate part of the dictionary as shared** and give those latents a **reduced sparsity penalty**, relieving the pressure that drives polysemy into the exclusive set ([crosscoder-model-diffing](../sources/crosscoder-model-diffing.md)).

Anthropic's later **Dedicated Feature Crosscoder (DFC)** ([diff-tool](../sources/diff-tool.md), 2026-03-13) is the productionized successor of that mitigation, pushed further to handle **cross-architecture** comparisons. It has two parts:

1. **Shared dictionary** — maps concepts both models understand.
2. **Language-exclusive sections** — dedicated areas that hold features unique to each model, *without* forcing a cross-model match.

The exclusive sections are the load-bearing change: they let truly novel features survive comparison instead of being collapsed into the nearest shared concept ([diff-tool](../sources/diff-tool.md)). The diff-tool framing of standard crosscoders ("force matches even when one model has no analogue, smearing over genuinely novel features") is the *symptom* of the capacity-competition mechanism diagnosed in the earlier crosscoder update ([crosscoder-model-diffing](../sources/crosscoder-model-diffing.md), [diff-tool](../sources/diff-tool.md)).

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

- [Insights on Crosscoder Model Diffing](../sources/crosscoder-model-diffing.md) — 2025-02-20 — earliest ingested ancestor; diagnoses the capacity-competition failure mode of the basic crosscoder loss and proposes designated-shared-features mitigation.
- [A "diff" tool for AI: Finding behavioral differences in new models](../sources/diff-tool.md) — 2026-03-13 — productionized successor (DFC); cross-architecture demos and feature-steering validation.

## Related

- Topic: [Interpretability](../topics/interpretability.md)
- Concept: [Natural Language Autoencoders](natural-language-autoencoders.md) — sibling activation-explanation method, but verbalizes activations to text rather than naming directions in a cross-model comparison.
- Concept: [Emotion vectors](emotion-vectors.md) — single-model named-direction method that shares the steering-as-validation step.
- Entity: [Anthropic Fellow Program](../entities/anthropic-fellow-program.md) — produced this work.
