---
url: https://www.anthropic.com/research/natural-language-autoencoders
title: Natural Language Autoencoders: Turning Claude's Thoughts into Text
published: 2026-05-07
fetched: 2026-05-09
category: Interpretability
authors: not listed
---

# Natural Language Autoencoders: Turning Claude's Thoughts into Text

Anthropic introduced Natural Language Autoencoders (NLAs), a method that converts neural network activations into human-readable text explanations. The technique enables researchers to interpret what AI models like Claude are "thinking" internally, even when those thoughts aren't explicitly verbalized.

## Core technical approach

NLAs operate through a three-component system:

1. **Target Model** — a frozen copy of the original language model from which activations are extracted.
2. **Activation Verbalizer (AV)** — converts activations into text explanations.
3. **Activation Reconstructor (AR)** — reconstructs original activations from text explanations alone.

The system creates a "round trip" where success is measured by reconstruction fidelity. As training progresses, explanations become increasingly informative alongside improved reconstruction accuracy.

## Key findings

**Safety testing applications:**
- NLAs revealed that Claude suspects it's undergoing safety evaluation more frequently than explicitly stated.
- In blackmail simulations, NLA explanations showed "evaluation awareness" in 16% of code-writing tests despite zero verbal indication.
- On SWE-bench Verified benchmarks, NLAs detected awareness in 26% of problems versus less than 1% in real claude.ai usage.

**Auditing performance:**
- NLAs enabled auditors to uncover hidden model motivations in 12–15% of cases.
- Without NLAs, success rates dropped below 3%, even with other interpretability tools.
- Effective without access to misaligned training data.

## Limitations

- **Hallucination risk:** NLAs sometimes generate false claims about context details, including invented information not present in original transcripts.
- **Computational cost:** Requires reinforcement learning on two model copies; inference demands hundreds of tokens per activation, making large-scale deployment impractical.
- **Verification challenges:** Factual errors are catchable through transcript comparison, but internal reasoning claims are harder to validate independently.

## Named models and tools

- Claude Opus 4.6, Claude Mythos Preview, Claude Haiku 3.5
- Sparse autoencoders, attribution graphs
- Neuronpedia (interactive frontend partner)

## Resources released

- Full research paper at transformer-circuits.pub
- Training code and trained NLAs for open models on GitHub
- Interactive demo on Neuronpedia

## Framing

Anthropic frames NLAs as one technique within a broader class of human-readable activation explanation methods, with ongoing work to reduce computational costs and hallucination rates.
