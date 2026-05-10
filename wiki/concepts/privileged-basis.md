---
type: concept
title: Privileged basis (residual stream)
slug: privileged-basis
created: 2026-05-10
updated: 2026-05-10
sources: [softmax-linear-units, privileged-bases-in-the-transformer-residual-stream]
tags: [interpretability, residual-stream, optimizer-effects]
---

# Privileged basis (residual stream)

A **privileged basis** is a coordinate system in a vector space — here the Transformer's **residual stream** — in which individual coordinates carry special significance, contradicting an architectural symmetry argument that there should be no such preferred basis.

## One-line summary

The Transformer architecture is, on paper, symmetric under change of basis on the residual stream; but trained models exhibit a small number of residual-stream coordinates with magnitudes ~20× larger than the rest — empirical evidence that the training process breaks the architectural symmetry. The **Adam optimizer**, via its per-dimension adaptive step sizes, is the most plausible culprit ([privileged-bases-in-the-transformer-residual-stream](../sources/privileged-bases-in-the-transformer-residual-stream.md)).

## What we know

- On a 200M-parameter Anthropic-trained transformer, a small number of residual-stream coordinates consistently take `|activation| > 6` — ~20× larger than the typical-coordinate magnitude across 128 sequences × 1024 tokens of test data ([privileged-bases-in-the-transformer-residual-stream](../sources/privileged-bases-in-the-transformer-residual-stream.md)).
- The basis alignment is **not** caused by **layer normalization** or by **finite-precision floating-point arithmetic** — both are ruled out by argument and diagnostic experiment ([privileged-bases-in-the-transformer-residual-stream](../sources/privileged-bases-in-the-transformer-residual-stream.md)).
- The most plausible cause is **Adam's per-dimension normalizers**: because Adam adapts step sizes independently for each parameter coordinate, it explicitly treats coordinates as distinct entities and breaks the rotational symmetry the architecture relies on ([privileged-bases-in-the-transformer-residual-stream](../sources/privileged-bases-in-the-transformer-residual-stream.md)).
- The conclusion is described in the source as **provisional** — the precise mechanism by which Adam's per-coordinate adaptation produces the observed outlier magnitudes is not isolated ([privileged-bases-in-the-transformer-residual-stream](../sources/privileged-bases-in-the-transformer-residual-stream.md)).

## Why it matters for interpretability

Several mechanistic-interpretability lines implicitly rely on the residual stream having **no special basis** — i.e., on features being arbitrary directions rather than axis-aligned. If a privileged basis exists, methods that interpret axis-aligned coordinates may pick up training-process structure rather than feature structure; conversely, methods looking for arbitrary directions (the [Linear Representation Hypothesis](linear-representation-hypothesis.md) and downstream [feature steering](feature-steering.md) / [persona vectors](persona-vectors.md) / [emotion vectors](emotion-vectors.md) / [Assistant Axis](assistant-axis.md) / [model diffing](model-diffing.md)) operate in a vector space whose basis is now known to be at least partially aligned with an optimizer artifact. The source does not work out the implications.

## Paired study: intended vs. unintended privileged-basis structure

The wiki carries **two ingested sources** treating privileged-basis structure from opposite directions:

- **Intended, architectural (MLP layer)**: [Softmax Linear Units](../sources/softmax-linear-units.md) (Elhage et al., 2022-06-17, **~9 months earlier**) explicitly *creates* a privileged basis in the MLP layer by replacing the activation with `softmax(x) ⊙ x` followed by an in-block LayerNorm — having neurons compete via softmax for activation magnitude in order to encourage **feature-neuron alignment**. SoLU reports this as an interpretability benefit (interpretable-neuron fraction ~35% → ~60% in blinded annotation), at the cost of LayerNorm "hiding" non-neuron-aligned features and a gain that diminishes at scale.
- **Unintended, optimizer-driven (residual stream)**: this note identifies a privileged basis in the residual stream — a place where the architecture is supposed to be basis-symmetric — and provisionally attributes it to Adam's per-dimension normalizers.

The two papers stand as the paired study of where the team *wants* a privileged basis (MLP, deliberately architecturally encouraged) and where it *finds* one it didn't want (residual stream, optimizer artifact). Author neighborhood overlap: Elhage / Lasenby / Olah on the residual-stream note; Elhage on SoLU.

## Sources

- [Softmax Linear Units](../sources/softmax-linear-units.md) — 2022-06-17 — Elhage / Hume / Olsson / Nanda / Henighan / Johnston / El Showk / Joseph / DasSarma / Mann / Hernandez / Askell / Ndousse / Jones. Architectural intervention that intentionally creates a privileged basis in the MLP layer; the **intended, architectural** counterpart to the unintended residual-stream privileged basis below.
- [Privileged Bases in the Transformer Residual Stream](../sources/privileged-bases-in-the-transformer-residual-stream.md) — 2023-03-16 — Nelson Elhage, Robert Lasenby, Christopher Olah. The **unintended, optimizer-driven** residual-stream case; provisionally attributed to Adam's per-dimension normalizers.

## Related

- [Sparse autoencoders](sparse-autoencoders.md) — the feature-side decomposition methodology that operates *within* the residual-stream vector space whose basis structure is examined here.
- [Linear Representation Hypothesis](linear-representation-hypothesis.md) — the assumption that features correspond to directions in activation space, formalized ~16 months later in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 2.
- [Superposition](superposition.md) — the feature-side phenomenon SoLU is trying to *partially counter* by architectural pressure; the team reads SoLU's net trade-off as evidence *for* superposition.
