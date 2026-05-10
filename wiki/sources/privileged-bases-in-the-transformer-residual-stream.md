---
type: source
title: "Privileged Bases in the Transformer Residual Stream"
slug: privileged-bases-in-the-transformer-residual-stream
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/privileged-bases-in-the-transformer-residual-stream
published: 2023-03-16
fetched: 2026-05-10
category: Interpretability
authors: Nelson Elhage, Robert Lasenby, Christopher Olah
sources: [privileged-bases-in-the-transformer-residual-stream]
tags: [interpretability, residual-stream, optimizer-effects, transformer-circuits-thread]
---

# Privileged Bases in the Transformer Residual Stream

> The Anthropic /research/ landing page is a stub linking to the full essay on the Transformer Circuits Thread at https://transformer-circuits.pub/2023/privileged-basis/index.html.

This article is the **wiki's second-earliest ingested Interpretability-topic source AND fourth-earliest ingested source overall** (no longer third-earliest overall — predated by [Discovering Language Model Behaviors with Model-Written Evaluations](discovering-language-model-behaviors-with-model-written-evaluations.md), 2022-12-19, Alignment, by ~3 months) — published **2023-03-16**, predating the prior overall floor [Distributed Representations: Composition & Superposition](distributed-representations-composition-superposition.md) (Chris Olah, sole author, 2023-05-04) by **49 days**, the prior co-second-earliest pair [Interpretability Dreams](interpretability-dreams.md) and [Circuits Updates — May 2023](circuits-updates-may-2023.md) (both 2023-05-24) by **69 days**, the pre-Olah-pair Societal-Impacts second-earliest source [Towards Measuring the Representation of Subjective Global Opinions in Language Models](towards-measuring-the-representation-of-subjective-global-opinions-in-language-models.md) (2023-06-29) by **~3.4 months**, and the prior co-earliest Interpretability-topic pair [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md) / [Towards Monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) (both 2023-10-05) by **~6.7 months**. **No longer the wiki's earliest ingested source overall AND no longer the topic's earliest** — predated by [Superposition, Memorization, and Double Descent](superposition-memorization-and-double-descent.md) (Tom Henighan, Shan Carter, Tristan Hume, Nelson Elhage, Robert Lasenby, Stanislav Fort, Nicholas Schiefer, Christopher Olah, 2023-01-05, Interpretability) by **70 days** and by [The Capacity for Moral Self-Correction in Large Language Models](the-capacity-for-moral-self-correction-in-large-language-models.md) (2023-02-15, Societal Impacts) by **30 days**. It is explicitly listed in the **Recent Publications** section of [Circuits Updates — May 2023](circuits-updates-may-2023.md) (released ~69 days later) and forms a methodologically separate strand from the rest of the wiki's ingested interpretability sources: the Transformer Circuits Thread research on the **structure** of the trained transformer (residual-stream basis alignment, attribution of that alignment to a *training-process* artifact — Adam's per-dimension adaptive step sizes — rather than to a property of the architecture or data).

## TL;DR

Mathematical theories of the Transformer architecture suggest that **individual coordinates in the residual stream should have no special significance** — the architecture is symmetric under change of basis on the residual stream. Empirically, however, certain coordinates consistently take extreme outlier values (~20× larger than typical dimensions) on a 200M-parameter Anthropic-trained transformer. The authors investigate three potential sources and **provisionally conclude that the per-dimension normalizers in the Adam optimizer are to blame** — the only one of the three candidates that breaks the rotational symmetry the theory assumes. Layer normalization and finite-precision floating-point arithmetic are ruled out.

## Key claims

- **The Transformer architecture as written down on paper is basis-symmetric.** There is no a priori reason for any particular residual-stream coordinate to be privileged ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).
- **In practice, a small number of residual-stream coordinates carry activations ~20× larger in magnitude than the rest.** At 200M scale, the threshold for flagging outliers is `|activation| > 6` ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).
- **Layer normalization is not the cause.** LayerNorm operates along the embedding dimension but does not by itself create coordinate-specific structure ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).
- **Finite-precision floating-point arithmetic is not the cause** ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).
- **Adam's per-dimension adaptive learning rate is the most plausible cause.** Because Adam normalizes updates separately per parameter coordinate, it explicitly treats each coordinate as a distinct entity rather than treating the residual stream as a basis-free vector space — breaking the rotational symmetry the theory relies on ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).
- **The conclusion is provisional.** The mechanism by which Adam's per-coordinate behavior produces the observed ~20× outliers is not fully nailed down ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).

## Methods / setup

- Model: a **200M-parameter transformer** from Anthropic's internal codebase.
- Test batch: **128 sequences × 1024 tokens**.
- Outlier threshold: `|activation| > 6`.
- Diagnostic strategy: inspect the distribution of residual-stream activation magnitudes across coordinates; identify and characterize the outlier coordinates; reason about which candidate mechanism is consistent with the observed pattern.
- Ablation-style elimination of LayerNorm and float precision as candidates by argument plus diagnostic experiment ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).

## Findings

- A small subset of residual-stream coordinates show systematically extreme magnitudes, consistent across training rather than being a noise artifact ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).
- The basis alignment is a property of the *training process*, not of the architecture or the data. Of the three candidate mechanisms considered, only Adam's per-dimension step-size adaptation breaks the architecture's basis symmetry — making it the natural suspect ([privileged-bases-in-the-transformer-residual-stream](privileged-bases-in-the-transformer-residual-stream.md)).

## Open questions / limitations

- Adam's culpability is **provisional**; the precise mechanism is not isolated.
- The natural follow-up — train with a **basis-agnostic optimizer** (plain SGD, or a rotationally-invariant adaptive variant) and check whether the privileged basis disappears — is not performed in this paper.
- Downstream consequences for interpretability methods that assume no privileged basis in the residual stream (e.g. methods that interpret arbitrary linear projections, or that posit features-as-directions) are not worked out.
- It is not explored whether the outlier coordinates are themselves doing computational work the model relies on, or whether they are a benign artifact of optimization.

## Connections

- **Explicitly cited 69 days later in** [Circuits Updates — May 2023](circuits-updates-may-2023.md), which lists this paper under "Our Recent Publications" alongside [Superposition, Memorization, and Double Descent](superposition-memorization-and-double-descent.md) (now ingested; 2023-01-05, ~70 days **earlier** than this paper, same Olah / Elhage / Lasenby author overlap) and *Superposition, Compositionality, and Distributed Representations*. The May 2023 update and *Toy Models of Superposition* form the team's broader picture of the residual stream's structure; the present paper isolates a **training-process** contribution to that structure (Adam) rather than a representation-side contribution (superposition).
- **Methodologically adjacent to** [Superposition, Memorization, and Double Descent](superposition-memorization-and-double-descent.md) (2023-01-05, ~70 days earlier, shared Olah / Elhage / Lasenby authors) — both papers locate a non-obvious interpretability phenomenon in the **training process** layer rather than in the architecture or the data alone. Here the locus is **Adam's per-dimension normalizers**; there the locus is **dataset size + AdamW + low weight decay**.
- **Same Transformer Circuits Thread venue** as [Distributed Representations: Composition & Superposition](distributed-representations-composition-superposition.md) (2023-05-04, ~49 days later, same author Olah) and [Interpretability Dreams](interpretability-dreams.md) (2023-05-24, Olah). Olah is a co-author here and on both subsequent essays.
- **Methodologically orthogonal** to the rest of the wiki's interpretability line, which focuses on **feature-side** structure (the SAE / superposition line — [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md), [Towards Monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md), [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md), [Circuits Updates – April 2024](circuits-updates-april-2024.md), [Circuits Updates – July 2024](circuits-updates-july-2024.md)) and named-direction methods ([feature steering](../concepts/feature-steering.md), [persona vectors](../concepts/persona-vectors.md), [emotion vectors](../concepts/emotion-vectors.md), the [Assistant Axis](../concepts/assistant-axis.md), [model diffing](../concepts/model-diffing.md)). The present paper looks at the **basis** of the residual-stream vector space rather than the **features** that live in it. Whether the privileged basis identified here aligns with — or interferes with — the feature directions later recovered by SAEs is an open question this paper does not address.
- New concept page: [privileged basis](../concepts/privileged-basis.md).
