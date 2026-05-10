---
type: source
title: Scaling Laws and Interpretability of Learning from Repeated Data
slug: scaling-laws-and-interpretability-of-learning-from-repeated-data
created: 2026-05-10
updated: 2026-05-10
sources: [scaling-laws-and-interpretability-of-learning-from-repeated-data]
tags: [interpretability, scaling-laws, double-descent, memorization, generalization, induction-heads]
---

# Scaling Laws and Interpretability of Learning from Repeated Data

- **URL:** https://www.anthropic.com/research/scaling-laws-and-interpretability-of-learning-from-repeated-data
- **Paper (arXiv):** https://arxiv.org/abs/2205.10487
- **Published:** 2022-05-21
- **Category:** Interpretability
- **Authors:** Danny Hernandez, Tom Brown, Tom Conerly, Nova DasSarma, Dawn Drain, Sheer El-Showk, Nelson Elhage, Zac Hatfield-Dodds, Tom Henighan, Tristan Hume, Scott Johnston, Ben Mann, Chris Olah, Catherine Olsson, Dario Amodei, Nicholas Joseph, Jared Kaplan, Sam McCandlish

## TL;DR

Anthropic trained families of language models where most data was unique but a controlled fraction was *repeated* a controlled number of times. They observe a **strong double descent phenomenon** in which a *small* amount of repeated data is disproportionately damaging: repeating just **0.1% of training data 100 times** degrades an **800M-parameter** model down to the performance of a **400M-parameter** model. Mechanistically, repetition **disproportionately damages copying mechanisms and induction heads** — internal structures associated with generalization — consistent with the model shifting capacity from generalization to memorization.

## Key claims

- **Striking magnitude of harm at small repeat fractions.** Repeating only 0.1% of training data 100 times is enough to halve effective model size for an 800M-parameter model — performance falls to that of a 400M-parameter model despite 99.9% of tokens still being unique (and 90% of *token impressions* still being unique).
- **Predictable repetition "danger zone."** There exists a predictable range of repetition frequency over which performance degrades severely; the harm is not monotone in repetition rate but instead has a worst-case middle regime.
- **Double descent in repetition.** The team observe a "strong double descent phenomenon" — test loss decreases, then increases, then can decrease again — driven by repeated data. ([scaling-laws-and-interpretability-of-learning-from-repeated-data](scaling-laws-and-interpretability-of-learning-from-repeated-data.md))
- **Capacity-consumption hypothesis.** They propose that "data can be memorized and doing so consumes a large fraction of the model's capacity," leaving less capacity for generalization. The shape of the double-descent curve is the externally observable signature of this capacity reallocation.
- **Mechanistic locus of harm: copying and induction heads.** Using mechanistic interpretability the team show that repeated data "disproportionately damages copying and internal structures associated with generalization, such as **induction heads**" — the diagnostic substrate introduced ~74 days earlier in the founding [In-context Learning and Induction Heads](in-context-learning-and-induction-heads.md) (Olsson et al., 2022-03-08). This paper is the earliest in-wiki *follow-up* reading [induction heads](../concepts/induction-heads.md) as the specific generalization-supporting structure damaged when models tip toward memorization.

## Methods / setup

- **Controlled-repetition training.** Model families were trained where the vast majority of tokens were unique while a small, controlled fraction was repeated a chosen number of times during training. By varying *(model size, repeat-fraction, repeat-count)* the team mapped scaling laws for the repetition-induced degradation.
- **Scaling-law sweep.** The team observe performance as a joint function of model parameter count and repetition parameters — the headline 800M → 400M result is one cell of that sweep.
- **Mechanistic inspection of damaged structures.** Beyond the loss-curve story, the team open up trained models and inspect which internal mechanisms are specifically degraded — locating the harm in **copying** mechanisms and **induction heads**, structures empirically associated with generalization in transformer language models.

## Findings

- **Magnitude.** A 2× effective-model-size penalty from repeating 0.1% of data 100×.
- **Shape.** Strong double descent as a function of training dynamics — test loss can rise and then recover; the worst regime is in the *middle* of plausible repetition frequencies.
- **Mechanism.** Damage is *not uniform* across the network. Copying and induction-head circuitry is hit disproportionately compared to other structure. This explains the shift from generalization toward memorization at the loss level.
- **Cross-tie to scaling laws.** The result complicates the simple "more parameters = better" reading of language-model scaling laws by showing dataset *composition* (specifically the long tail of how often particular sequences appear) can dominate the parameter-count axis at realistic dataset sizes.

## Open questions / limitations

- **Causality of the capacity-consumption story.** The paper proposes (and gives mechanistic evidence for) memorization consuming capacity, but the deeper question — *what about the optimization process makes the model preferentially burn capacity on repeated content rather than on generalization?* — is left implicit.
- **Where the "danger zone" sits at frontier scale.** The danger-zone width and location are characterized for these model families; their behavior under further scale-up of model and dataset (especially with deduplication strategies) is left open.
- **Implications for deduplication policy.** The paper qualitatively supports aggressive deduplication, but it does not provide a quantitative prescription for how much (or how) to deduplicate at frontier-model scale given the result.

## Connections

- **Direct conceptual successor — same toy-model lab line — on a different mechanism for double descent.** [Superposition, Memorization, and Double Descent](superposition-memorization-and-double-descent.md) (2023-01-05, ~7.5 months later — overlapping authors via Henighan / Olah / Elhage on the Transformer Circuits Thread) studies *double descent driven by dataset size* in a ReLU-output toy model and interprets it as the test-loss signature of a phase transition between **data-point superposition (memorization)** and **feature superposition (generalization)**. The 2022-05-21 paper here is the **wiki's earliest empirical scaling-law observation of double descent in real language models** under a *different* axis (repeated-fraction × repeat-count rather than dataset size in a toy model), and its "memorization consumes capacity at the expense of generalization" framing is the language-model-scale precursor of the same regime-transition story the toy model formalizes. See [double descent](../concepts/double-descent.md).
- **Earliest follow-up to the founding induction-heads paper.** The canonical Anthropic paper on induction heads — [In-context Learning and Induction Heads](in-context-learning-and-induction-heads.md) (Olsson et al., 2022-03-08, **74 days earlier**) — is the founding source for the [induction heads](../concepts/induction-heads.md) concept and the mechanism-side anchor under which this paper's mechanistic-inspection finding sits. This paper is the founding source's **earliest in-wiki follow-up**, reading induction heads as the *specific* generalization-supporting structure that data repetition disproportionately damages. Substantial authorship overlap with the founding source (Olsson, Elhage, Henighan, Johnston, Joseph, DasSarma, Mann, Hernandez, Brown, McCandlish, Olah are on both bylines).
- **Pre-superposition-naming era.** This paper predates [Toy Models of Superposition](toy-models-of-superposition.md) (2022-09-14) by ~4 months — i.e., it predates the formal naming of *superposition* in Anthropic's ingested corpus. The findings here are nonetheless consistent with the later superposition / regime-transition framing: a model that has tipped into memorization is *also*, in the toy-model picture, a model that has tipped into data-point superposition rather than feature superposition.
- **Methodological forerunner of training-process-side interpretability.** Like [Privileged Bases in the Transformer Residual Stream](privileged-bases-in-the-transformer-residual-stream.md) (2023-03-16) and [Superposition, Memorization, and Double Descent](superposition-memorization-and-double-descent.md) (2023-01-05), this paper locates a non-obvious interpretability phenomenon in the **training-process and dataset layer** (here: repetition frequency) rather than in the architecture or in a post-hoc decomposition. It is the wiki's earliest ingested instance of that methodological move.
- **Author lineage.** The author list overlaps substantially with [Softmax Linear Units](softmax-linear-units.md) (2022-06-17 — same-quarter sibling, with Hernandez, Elhage, Hume, Olsson, Henighan, Johnston, El-Showk, Joseph, DasSarma, Mann, Hernandez, Olah, Brown, McCandlish appearing on both), with [Toy Models of Superposition](toy-models-of-superposition.md), and with the Anthropic scaling-laws line generally — placing this paper at the intersection of the scaling-laws thread and the early mechanistic-interpretability thread inside Anthropic.
