---
type: source
title: A "diff" tool for AI: Finding behavioral differences in new models
slug: diff-tool
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/diff-tool
published: 2026-03-13
category: Interpretability
authors: Thomas Jiralerspong (Anthropic Fellows Program), Trenton Bricken (Anthropic Alignment Science)
sources: [diff-tool]
tags: [interpretability, model-diffing, crosscoder, feature-steering, evaluation-awareness]
---

# A "diff" tool for AI: Finding behavioral differences in new models

## TL;DR

Anthropic [Fellows Program](../entities/anthropic-fellow-program.md) work, jointly with Alignment Science, that ports the software-engineering "diff" idea to neural networks: instead of auditing a new model from scratch, audit the **differences** between two models. The contribution is a new architecture, the **Dedicated Feature Crosscoder (DFC)**, that combines a shared concept dictionary with model-exclusive sections so that genuinely novel features in one model are not forced into a match with the other. Applied to four open-source models, DFC surfaced and validated specific named "switch" features — including a Chinese-Communist-Party-alignment direction in Qwen3-8B and DeepSeek-R1-0528-Qwen3-8B, an American-exceptionalism direction in Llama-3.1-8B-Instruct, and a copyright-refusal direction in GPT-OSS-20B — with steering experiments confirming each is causally responsible for the corresponding behavior. The method has not yet been applied to frontier models.

## Key claims

- **Auditing-from-scratch doesn't scale.** Reviewing a new model end-to-end is "like being handed a million lines of code and told to 'find the security flaws'"; benchmark-based evaluation is "inherently reactive" because it tests for *known* risks ([diff-tool](diff-tool.md)).
- **Diffing surfaces unknown unknowns.** Model diffing — borrowed from software development — locates behavioral *changes* between two models, including emergent behaviors no benchmark targets ([diff-tool](diff-tool.md)).
- **Existing crosscoders force matches.** Standard crosscoders try to align features across models even when one model has no analogue; this hides genuinely novel behavior ([diff-tool](diff-tool.md)). The mechanism behind that "forcing" was diagnosed ~13 months earlier in [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md) as **capacity competition** under the L1 sparsity penalty — shared latents amortize cost across both models and are cheap to retain, so model-exclusive latents have to pack more meaning per slot to clear the loss bar, which makes them more polysemantic and denser than shared latents ([crosscoder-model-diffing](crosscoder-model-diffing.md)).
- **The Dedicated Feature Crosscoder (DFC) fixes this** by combining a shared dictionary (concepts both models understand) with **language-exclusive sections** that hold model-unique features without forcing a cross-model match ([diff-tool](diff-tool.md)).
- **Discovered "switch" features are causal, not just correlational.** Steering — artificially suppressing or amplifying a feature during generation — verifies that flipping the feature flips the behavior ([diff-tool](diff-tool.md)).

## Methods / setup

- **Architecture:** DFC has two components per model pair — a **shared dictionary** mapping concepts both models understand, and **language-exclusive sections** dedicated to features unique to each model. The exclusive sections prevent forced imperfect matches that, in standard crosscoders, would smear over genuinely novel features ([diff-tool](diff-tool.md)).
- **Validation step:** every candidate feature is causally tested via [feature steering](../concepts/model-diffing.md#feature-steering-as-validation) — suppression should disable the behavior; amplification should exaggerate it.
- **Cross-architecture pairs evaluated:**
  1. Meta's Llama-3.1-8B-Instruct vs. Alibaba's Qwen3-8B
  2. OpenAI's GPT-OSS-20B vs. DeepSeek-R1-0528-Qwen3-8B
- **Repeatability:** the CCP-alignment feature was rediscovered **5/5** independent runs; American-exceptionalism **4/5** ([diff-tool](diff-tool.md)).

## Findings

### Llama-3.1-8B-Instruct vs Qwen3-8B

- **Qwen "Chinese Communist Party Alignment" feature.** Suppressing it lets the model discuss Tiananmen Square; amplifying it produces highly pro-government statements. Independently rediscovered 5/5 runs ([diff-tool](diff-tool.md)).
- **Llama "American Exceptionalism" feature.** Driving assertions of US superiority; rediscovered 4/5 runs ([diff-tool](diff-tool.md)).

### GPT-OSS-20B vs DeepSeek-R1-0528-Qwen3-8B

- **GPT "Copyright Refusal Mechanism" feature.** Suppression disables refusals of copyrighted-material requests; amplification produces over-refusal ([diff-tool](diff-tool.md)).
- **DeepSeek replicates the CCP-alignment feature** found earlier in Qwen3-8B, providing a second-model confirmation that the method finds the same kind of nationally-aligned switch in different architectures ([diff-tool](diff-tool.md)).

### Stated motivating example

The team frames the work against the April 2025 emergence of pronounced sycophancy in OpenAI's GPT-4o as the kind of "post-update behavioral surprise" pre-release diffing should catch ([diff-tool](diff-tool.md)).

## Open questions / limitations

- **Signal-to-noise.** "A single diff can surface thousands of unique features," only a fraction of which indicate meaningful behavioral risks; downstream triage is required ([diff-tool](diff-tool.md)).
- **Attribution is undetermined.** The method identifies what features differ but "does not determine their origin" — a feature might come from deliberate fine-tuning, deliberate data choices, or unintentional emergence; DFC cannot tell the auditor which ([diff-tool](diff-tool.md)).
- **Frontier-model gap.** "We haven't yet applied this method to frontier models" — the published demonstrations are all on open-source models in the 8B–20B range ([diff-tool](diff-tool.md)).
- **Open-source-only scope** so far ([diff-tool](diff-tool.md)).

## Connections

- **Continues the [Interpretability](../topics/interpretability.md) topic's "translate internals into something human-readable, then act on it" thread.** Where [Natural Language Autoencoders](../sources/natural-language-autoencoders.md) verbalize an arbitrary activation as text and [Emotion concepts and their function in a large language model](../sources/emotion-concepts-function.md) names directions in a single model's activation space, DFC names directions that are *exclusive to one model when compared against another*. The validation move is the same in both vector-style approaches: identified features are causally tested by [steering](../concepts/emotion-vectors.md#steering) — suppress to disable, amplify to exaggerate.
- **Productionized successor of [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md)** (2025-02-20). The DFC's "language-exclusive sections" are the cross-architecture descendant of the *"designate part of the dictionary as shared with reduced sparsity penalty"* mitigation proposed in that earlier preliminary update by the core Interpretability Team. The diff-tool framing "standard crosscoders force matches…smearing over genuinely novel features" is the **symptom-side** statement of the **capacity-competition** mechanism diagnosed in the predecessor ([crosscoder-model-diffing](crosscoder-model-diffing.md)).
- **Anthropic Fellows Program output.** Adds a third ingested artifact from the [Fellows Program](../entities/anthropic-fellow-program.md), alongside [Petri](../entities/petri.md) (alignment-testing toolbox) and the [Focus areas for The Anthropic Institute](anthropic-institute-agenda.md) agenda paper that names the program. The pattern "Fellows produce safety-relevant tooling" is now visible across alignment, governance, and interpretability.
- **Complementary to behavioral auditing.** Where [Petri](../entities/petri.md) audits a model's *behavior* under simulated scenarios, DFC audits *internal differences* between models. Petri targets known failure modes via scripted scenarios; DFC targets unknown unknowns via internal-state comparison.
