---
url: https://www.anthropic.com/research/privileged-bases-in-the-transformer-residual-stream
title: Privileged Bases in the Transformer Residual Stream
published: 2023-03-16
fetched: 2026-05-10
category: Interpretability
authors: Nelson Elhage, Robert Lasenby, Christopher Olah
---

# Privileged Bases in the Transformer Residual Stream

**Publication date:** March 16, 2023
**Venue:** Transformer Circuits Thread (linked from anthropic.com/research)
**Authors:** Nelson Elhage, Robert Lasenby, Christopher Olah (Anthropic)

## Abstract / TL;DR

Mathematical theories of the Transformer architecture suggest that individual coordinates in the residual stream should have no special significance — no "privileged basis." Empirically, however, certain coordinates consistently take extreme outlier values, sometimes ~20x larger than others. The authors investigate three potential sources (Adam optimizer mechanics, layer normalization, finite-precision floating-point arithmetic) and **provisionally conclude that the per-dimension normalizers in the Adam optimizer are to blame** for breaking the theoretical symmetry.

## Key claims

- The Transformer architecture as written down on paper is symmetric under change of basis on the residual stream — there should be no special directions or coordinates.
- In practice, a small number of residual-stream coordinates are systematically far larger in magnitude than the rest (outliers >6 in absolute value at 200M scale).
- This basis alignment is not caused by layer normalization. LayerNorm operates along the embedding dimension but, the authors argue, does not by itself create coordinate-specific structure.
- This basis alignment is not caused by finite-precision floating-point arithmetic.
- The likely cause is **Adam's per-dimension adaptive learning rate**: because Adam normalizes updates separately per parameter coordinate, it breaks the rotational symmetry the theory assumes.
- Conclusion is described as **provisional** — Adam is identified as the most plausible culprit but the mechanism is not fully nailed down.

## Methods / setup

- Model: a 200M-parameter transformer from Anthropic's internal codebase.
- Test batch: 128 sequences × 1024 tokens.
- Diagnostic: look at the distribution of residual-stream activation values across coordinates; flag coordinates whose absolute values exceed a threshold of 6 as outliers.
- Ablation-style reasoning: rule out LayerNorm and float precision as sources of basis alignment by argument and experiment; isolate Adam's per-dimension normalizers as the remaining candidate.

## Findings

- Certain residual-stream dimensions reliably carry activations ~20× larger than typical dimensions.
- The pattern is consistent enough across training to point to a systematic cause, not noise.
- Adam's adaptive per-parameter step sizes appear to be sufficient to create the observed basis alignment, since they explicitly treat each coordinate as a separate entity rather than treating the residual stream as a basis-free vector space.

## Open questions / limitations

- The conclusion that Adam is the cause is **provisional**; a clean mechanistic story is not yet established.
- It is not investigated whether using a basis-agnostic optimizer (e.g. plain SGD, or a rotationally-invariant variant) would remove the privileged basis, though that is the natural next experiment.
- It is unclear how much of the broader interpretability program (which sometimes assumes no privileged basis in the residual stream) needs to be adjusted in light of this.
- Implications for downstream interpretability tools that look for feature directions in the residual stream are not worked out here.

## Named concepts / entities

- Residual stream (Transformer architecture)
- Privileged basis
- Adam optimizer (per-dimension normalizers)
- Layer normalization
- Transformer Circuits Thread (publication venue)
- Nelson Elhage, Robert Lasenby, Christopher Olah (authors)
