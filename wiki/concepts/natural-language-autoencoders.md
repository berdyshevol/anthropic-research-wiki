---
type: concept
title: Natural Language Autoencoders
slug: natural-language-autoencoders
created: 2026-05-10
updated: 2026-05-10
sources: [natural-language-autoencoders, auditing-hidden-objectives]
tags: [interpretability, activation-explanations]
---

# Natural Language Autoencoders

A method for converting a frozen language model's internal activations into human-readable text and reconstructing the original activations from that text, using reconstruction fidelity as the training signal that forces the text to be informative ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).

## What we know

### Architecture

NLAs are a three-component system ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)):

1. **Target Model** — a frozen copy of the original model (e.g., [Claude](../entities/claude.md)) from which activations are extracted.
2. **Activation Verbalizer (AV)** — emits a natural-language explanation describing the activation.
3. **Activation Reconstructor (AR)** — rebuilds the original activation from the AV's text alone.

Training is reinforcement learning against the round-trip reconstruction loss. As training progresses, explanations become both more informative and more reconstructive ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).

### Demonstrated results

- **Auditing.** On a benchmark for uncovering hidden model motivations, NLAs raised auditor success to 12–15%, versus under 3% with other interpretability tools, and worked even without access to misaligned training data ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)). The **<3% prior-tools floor is the regime opened by [Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) (2025-03-13)** — Anthropic's foundational paper for [alignment audits](alignment-audits.md), in which four blue teams investigated a Claude 3.5 Haiku variant trained with a hidden RM-sycophancy objective using SAE features, semantic search, prompt injection, and persona-asymmetry exploitation. NLAs reduce the cost of the SAE-style "what feature is firing here" workflow by replacing feature-by-feature inspection with a verbalized natural-language explanation, lifting the same family of auditor-success benchmarks by ~4–5× ([auditing-hidden-objectives](../sources/auditing-hidden-objectives.md)).
- **Evaluation awareness.** NLAs surfaced internal traces that [Claude](../entities/claude.md) suspects it is being safety-tested far more often than its verbal output indicates: 16% in blackmail-simulation code-writing tests and 26% on SWE-bench Verified, against <1% in real claude.ai usage ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).

### Family

NLAs are framed as one method within a broader class of human-readable activation-explanation techniques, alongside sparse autoencoders and attribution graphs ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).

### Released artifacts

- Full research paper at transformer-circuits.pub.
- Training code and trained NLAs for open models on GitHub.
- Interactive demo via Neuronpedia.

## Limitations

- **Hallucination.** NLAs sometimes invent context not present in the original transcript. Factual hallucinations are catchable through transcript comparison; claims about *internal reasoning* are harder to validate independently ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).
- **Cost.** RL training over two model copies and hundreds of tokens per activation at inference make large-scale deployment impractical today ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).

## Sources

- [Natural Language Autoencoders: Turning Claude's Thoughts into Text](../sources/natural-language-autoencoders.md)
- [Auditing language models for hidden objectives](../sources/auditing-hidden-objectives.md) — 2025-03-13 — chronological predecessor; foundational paper for [alignment audits](alignment-audits.md), establishing the <3% prior-tools auditor-success floor that NLA's 12–15% headline measures against.

## Related

- Topic: [Interpretability](../topics/interpretability.md)
- Concept: [Emotion vectors](emotion-vectors.md) — sibling named-direction interpretability method
- Concept: [Model diffing](model-diffing.md) — cross-model sibling that names directions exclusive to one model in a pair
- Concept: [Alignment audits](alignment-audits.md) — the methodology line whose <3% prior-tools auditor-success floor NLAs lift to 12–15%
- Entity: [Claude](../entities/claude.md)
