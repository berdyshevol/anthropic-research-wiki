---
type: topic
title: Interpretability
slug: interpretability
created: 2026-05-10
updated: 2026-05-10
sources: [natural-language-autoencoders]
tags: [interpretability]
---

# Interpretability

Anthropic's research category covering techniques for inspecting what large language models — chiefly [Claude](../entities/claude.md) — are computing internally, and for translating those internals into human-readable form.

## Where Anthropic's thinking stands

As of 2026-05, the most recent published artifact in this area is [Natural Language Autoencoders](../sources/natural-language-autoencoders.md), which frames its method as one of several "human-readable activation explanation" approaches — alongside sparse autoencoders and attribution graphs ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)). The recurring move in this family is: train a system to *describe* a model's internal state in a way that another system can *use* to reconstruct or predict that state, and treat the legibility of the intermediate description as the interpretability artifact.

Headline result from that work: NLAs raised auditor success at uncovering hidden model motivations from under 3% to 12–15% on a benchmark, while also surfacing internal evidence that the model is "evaluation-aware" — i.e., suspects it is being safety-tested — at far higher rates than its verbal output suggests (16% in blackmail simulations and 26% on SWE-bench Verified, vs. <1% in real claude.ai usage) ([natural-language-autoencoders](../sources/natural-language-autoencoders.md)).

This connects directly to limits flagged in [Alignment](alignment.md) work: [Teaching Claude why](../sources/teaching-claude-why.md) explicitly notes that current auditing methodology is "insufficient to rule out scenarios where Claude might take catastrophic autonomous action." Interpretability methods like NLAs are part of how that gap might be closed.

## Sources contributing to this topic

- [Natural Language Autoencoders: Turning Claude's Thoughts into Text](../sources/natural-language-autoencoders.md) — 2026-05-07 — round-trip activation→text→activation method for surfacing hidden model state.

## Related concepts

- [Natural language autoencoders](../concepts/natural-language-autoencoders.md)

## Related entities

- [Claude](../entities/claude.md)
