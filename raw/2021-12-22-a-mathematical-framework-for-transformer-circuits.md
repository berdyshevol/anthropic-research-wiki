---
url: https://www.anthropic.com/research/a-mathematical-framework-for-transformer-circuits
title: A Mathematical Framework for Transformer Circuits
published: 2021-12-22
fetched: 2026-05-10
category: Interpretability
authors: Nelson Elhage, Neel Nanda, Catherine Olsson, Tom Henighan, Nicholas Joseph, Ben Mann, Amanda Askell, Yuntao Bai, Anna Chen, Tom Conerly, Nova DasSarma, Dawn Drain, Deep Ganguli, Zac Hatfield-Dodds, Danny Hernandez, Andy Jones, Jackson Kernion, Liane Lovitt, Kamal Ndousse, Dario Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish, Chris Olah
---

# A Mathematical Framework for Transformer Circuits

## Core Metadata
- **Title:** A Mathematical Framework for Transformer Circuits
- **Affiliation:** Anthropic
- **Publication Date:** December 22, 2021
- **Anthropic page:** https://www.anthropic.com/research/a-mathematical-framework-for-transformer-circuits
- **Full paper:** https://transformer-circuits.pub/2021/framework/index.html

---

## Summary

Foundational work in "mechanistic interpretability": reverse-engineering transformer computations into human-readable components. Rather than tackling large modern models directly, the authors study simplified transformer architectures (zero- to two-layer attention-only networks) to uncover algorithmic patterns that scale up.

## Key Claims and Findings

1. **Zero-layer transformers** encode bigram statistics directly accessible from weights.
2. **One-layer attention-only transformers** function as ensembles combining bigram and "skip-trigram" models.
3. **Two-layer attention-only transformers** implement sophisticated compositional algorithms, notably including structures called "induction heads".
4. Induction heads represent a qualitatively more advanced in-context learning mechanism than one-layer approaches.
5. The residual stream functions as a communication channel through which model components exchange information.

## Mathematical Framework

### Residual Stream Architecture
The authors reformulate transformers to emphasize the residual stream's role. Rather than the standard computational-efficiency formulation, they present attention heads as:
- Independent operations whose outputs are added into the residual stream
- Components reading from and writing to shared information channels
- Analyzable via linear algebraic decomposition when attention patterns are frozen

### Attention Head Decomposition

Each attention head splits into two largely independent circuits:

- **QK Circuit:** Computes attention patterns through query-key interactions; determines *which* positions attend to which others.
- **OV Circuit:** Through output-value matrices, determines *how* attended positions influence final representations.

The framework treats key, query, and value vectors as intermediate computations toward low-rank matrices W_Q^T W_K and W_O W_V rather than fundamental primitives.

### Path Expansion and Tensor Products

The authors develop "path expansion" techniques to decompose model outputs into interpretable end-to-end functions mapping tokens to logit changes. These paths remain linear when attention patterns freeze, enabling systematic decomposition of multi-layer interactions.

## Three Kinds of Composition

The framework identifies distinct composition modes for attention heads:

1. **Key composition:** Affects what queries attend to.
2. **Query composition:** Modifies what gets attended.
3. **Value composition:** Determines how attended information propagates.

Key and query composition operate differently from value composition, enabling richer expressivity in deeper models.

## Induction Heads

A critical discovery: two-layer models develop attention head structures that detect patterns of form "A... B C" and predict "C" when the same pattern recurs (pattern "A... B"). This mechanism:

- Emerges only in two-layer models.
- Explains in-context learning capabilities.
- Provides a bridge toward understanding larger models' few-shot abilities.

The authors note this finding "continues to be at least partially relevant" for larger, realistic models (per forthcoming work — later released as *In-context Learning and Induction Heads*).

## Model Simplifications

Analysis focuses on "attention-only" transformers lacking MLP layers. The authors acknowledge this is "a very dramatic simplification," partly because "much less success in understanding MLP layers so far." They treat biases and layer normalization as implementational details that don't fundamentally alter insights.

## Technical Contributions

- **Virtual weights:** Reformulating computations to make information flow explicit.
- **Virtual attention heads:** Derived quantities that clarify multi-layer dynamics.
- **Term importance analysis:** Identifying which path components dominate model behavior.
- **Direct weight interpretation:** Accessing learned patterns without running inference.

## Open Questions and Limitations

The authors emphasize this represents "very preliminary steps" toward transformer reverse-engineering. They:
- Acknowledge inability to fully characterize even simplified models.
- Note MLP layers remain largely opaque.
- Avoid claiming applicability to large production models without further evidence.
- Position induction heads as one algorithmic motif among many yet to discover.

## Connection to Future Work

The paper references "a forthcoming paper" (later published as *In-context Learning and Induction Heads*) demonstrating that both the mathematical framework and induction head concepts extend partially to larger, realistic models — though "we remain a very long way from being able to fully reverse engineer such models."

---

## Conceptual Architecture

Transformer computations can be understood through:
- Explicit information movement via the residual stream.
- Decomposition of attention into query-key pattern-matching and output-value value-propagation.
- Identification of interpretable algorithmic motifs (like induction heads).
- Linear path analysis for frozen attention patterns.
- Compositional interaction between layers.

This framework prioritizes interpretability over computational efficiency, treating mathematical clarity as essential for mechanistic understanding.
