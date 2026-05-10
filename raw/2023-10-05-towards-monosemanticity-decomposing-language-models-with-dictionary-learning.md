---
url: https://www.anthropic.com/research/towards-monosemanticity-decomposing-language-models-with-dictionary-learning
title: Towards Monosemanticity: Decomposing Language Models With Dictionary Learning
published: 2023-10-05
fetched: 2026-05-10
category: Interpretability
authors: not listed
---

# Towards Monosemanticity: Decomposing Language Models With Dictionary Learning

## Source notes

- The Anthropic research URL above redirects to / is the announcement page for the technical paper of the same name, originally hosted at https://transformer-circuits.pub/2023/monosemantic-features/index.html.
- The full transformer-circuits.pub paper was not directly fetchable (response size exceeded the WebFetch limit). The content below is what Anthropic's research-section page exposes; for the technical paper's full methods/results the reader should consult the transformer-circuits.pub HTML.
- Publication date and category from tasks.md.

## Abstract (from the Anthropic research page)

The research presents evidence that individual neurons are suboptimal units of analysis for understanding neural networks. The authors developed machinery to identify superior analytical units called "features" — linear combinations of neuron activations. Applied to small transformer models, this approach decomposed a 512-neuron layer into over 4,000 interpretable features representing distinct patterns such as DNA sequences, legal language, HTTP requests, Hebrew text, and nutrition statements. The authors note these properties remain "invisible when looking at the activations of individual neurons in isolation."

## Key claims and findings

- Features (linear combinations of activations) provide better interpretability than individual neurons.
- A single 512-neuron layer decomposes into 4,000+ distinct features.
- Features capture semantic meaning: DNA sequences, legal text, HTTP protocols, language scripts (Hebrew), nutrition statements.
- Most model properties are undetectable through neuron-level analysis alone.
- Dictionary learning enables discovery of these hidden units.
- Features represent patterns previously obscured in neuron-centric analysis.

## Direct quotes (from the announcement)

- "There are better units of analysis than individual neurons" and we've built tools to find them.
- "These units...correspond to patterns (linear combinations) of neuron activations."

## Named concepts and products

- **Concepts**: monosemanticity, features, dictionary learning, linear combinations of neuron activations, neural decomposition.
- **Specific features identified**: DNA sequences, legal language, HTTP requests, Hebrew text, nutrition statements.
- **Products/Tools**: Claude (Anthropic's language model) — though the experiments are on a small transformer, not on Claude itself.

## Methods / setup (as exposed on the announcement page)

- Target: small transformer language model. The announcement page does not specify exact model architecture or training data. The companion technical paper (transformer-circuits.pub/2023/monosemantic-features/) applies the technique to a one-layer transformer.
- Decomposition: dictionary learning trains a model that reconstructs neuron activations as a sparse linear combination of learned dictionary directions; each direction is a candidate "feature."
- Specific architecture, loss formulation, dictionary expansion factor, training token count, and evaluation protocols are detailed in the transformer-circuits.pub paper but not extracted here (paper exceeded fetch size limit).

## Limitations / open questions

Not explicitly detailed in the Anthropic announcement page content fetched. The companion announcement page (`/research/decomposing-language-models-into-understandable-components`) flags scaling from small models to frontier models as the main remaining problem and frames the next obstacle as engineering rather than science.

## Related Anthropic work mentioned

- Full paper: https://transformer-circuits.pub/2023/monosemantic-features/index.html
- The Anthropic research index also lists "Teaching Claude why," "Natural Language Autoencoders," and "Donating our open-source alignment tool" in adjacent positions.

## Relationship to the companion announcement source

This source is the **technical paper** counterpart to the same-date announcement page [Decomposing Language Models Into Understandable Components](https://www.anthropic.com/research/decomposing-language-models-into-understandable-components) (already in the wiki as `sources/decomposing-language-models-into-understandable-components.md`). Both share the publication date 2023-10-05 and report the same underlying result; the announcement page is the public-facing summary, this paper is the formal write-up.
