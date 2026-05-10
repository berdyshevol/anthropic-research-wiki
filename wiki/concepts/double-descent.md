---
type: concept
title: Double descent
slug: double-descent
created: 2026-05-10
updated: 2026-05-10
sources: [scaling-laws-and-interpretability-of-learning-from-repeated-data, superposition-memorization-and-double-descent, circuits-updates-may-2023, privileged-bases-in-the-transformer-residual-stream]
tags: [interpretability, double-descent, memorization, generalization, superposition]
---

# Double descent

**Double descent** is the empirical machine-learning phenomenon in which test loss as a function of model capacity (or dataset size, or training time) **decreases, increases, then decreases again** — contradicting the classical bias–variance trade-off picture in which test loss would be a single U-shaped curve. The second descent occurs past the **interpolation threshold**, where the model has enough capacity to fit the training set exactly.

## One-line summary

In Anthropic's [toy models of superposition](superposition.md) — the program founded by [Toy Models of Superposition](../sources/toy-models-of-superposition.md) (2022-09-14) — double descent is the test-loss signature of a **phase transition between two regimes of superposition**: an **overfitting regime** in which the model packs *training data points* into superposition (memorization), and a **generalizing regime** in which it packs *abstract features* into superposition (generalization). The interpolation threshold corresponds to the regime change ([superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md), the ~7.5-month follow-up to the founding language-model-scale observation in [Scaling Laws and Interpretability of Learning from Repeated Data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md), 2022-05-21).

## What we know

- **Earliest in-Anthropic language-model-scale observation — repeated-data axis.** [Scaling Laws and Interpretability of Learning from Repeated Data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md) (Hernandez et al., 2022-05-21) is the wiki's **earliest ingested empirical observation of double descent in real language models** rather than in a toy model. The axis swept is not dataset size or model capacity but **how many times a fixed small fraction of training tokens is repeated**: a *predictable danger zone* of repetition frequency causes a strong rise-then-fall in test loss, and the harm is **disproportionately large** at small repeat fractions — repeating just **0.1% of training data 100 times** halves effective model size (an 800M-parameter model performs like a 400M-parameter model). The paper's framing — *"data can be memorized and doing so consumes a large fraction of the model's capacity"* — is the language-model-scale precursor of the regime-transition story the toy-model follow-up formalizes. Mechanistic inspection localizes the damage to **copying mechanisms and induction heads** — the **generalization-supporting structures** the model gives up in order to memorize ([scaling-laws-and-interpretability-of-learning-from-repeated-data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md)).
- **Regime-transition interpretation.** [Superposition, Memorization, and Double Descent](../sources/superposition-memorization-and-double-descent.md) (2023-01-05) provides the wiki's earliest ingested deep treatment of the phenomenon, framing it as the test-loss signature of a transition between **data-point superposition** (memorization) and **feature superposition** (generalization) in a ReLU-output toy model. The paper's central claim — *"Overfitting corresponds to storing data points, rather than features, in superposition"* — is a mechanistic-level reformulation of what is happening on either side of the double-descent bump ([superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md)).
- **Dataset-size axis.** The paper sweeps **dataset size T** (rather than model capacity) through the interpolation threshold and observes the decrease–increase–decrease pattern in test loss. The minimum past the interpolation threshold corresponds to the regime where features (not data points) are packed in superposition ([superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md)).
- **Optimization sensitivity.** The paper reports that producing clean double-descent curves requires **full-batch training**, **learning-rate annealing** (2,500-step warmup to 1e-3 then cosine decay), **many steps** (50,000), and notably **low weight decay** — *"double descent strongest with lower values"* of weight decay than the 1e-2 the paper uses by default ([superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md)).
- **Geometric evidence.** Across the transition, the regular-polytope arrangements characteristic of infinite-data superposition migrate from **hidden vectors `h_i = W X_i`** (the per-data-point representations, in the overfitting regime) to **columns of W** (the per-feature representations, in the generalizing regime). The double-descent bump in test loss tracks this migration ([superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md)).
- **Wiki context — adjacent in-prose mentions.** Prior in-wiki mentions of double descent appear in passing within [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) and [Privileged Bases in the Transformer Residual Stream](../sources/privileged-bases-in-the-transformer-residual-stream.md); neither source treats the phenomenon in depth, both predate (in publication date) [Superposition, Memorization, and Double Descent](../sources/superposition-memorization-and-double-descent.md) only in ingest order, not in time of writing.

## Why it matters for interpretability

If memorization and generalization are different *kinds* of superposition rather than different *amounts* of fit, then mechanistic interpretability methods that look for interpretable features in a network's weights must first know **which regime the network is in**: in the overfitting regime the natural "features" the model is packing are training data points (not concepts), so feature-side interpretability tooling would systematically misread the network. Double descent provides an externally observable signature of the regime change.

The phenomenon is methodologically adjacent to the **training-process-side attribution** later made for the [privileged basis](privileged-basis.md) in [Privileged Bases in the Transformer Residual Stream](../sources/privileged-bases-in-the-transformer-residual-stream.md) (2023-03-16, ~70 days later): both locate a non-obvious interpretability phenomenon in the optimizer / training-process layer rather than in the architecture or the data alone. Here the locus is **dataset size + AdamW + low weight decay**; in the privileged-basis paper the locus is **Adam's per-dimension normalizers**.

## Sources

- [Scaling Laws and Interpretability of Learning from Repeated Data](../sources/scaling-laws-and-interpretability-of-learning-from-repeated-data.md) — 2022-05-21 — Hernandez, Brown, Conerly, DasSarma, Drain, El-Showk, Elhage, Hatfield-Dodds, Henighan, Hume, Johnston, Mann, Olah, Olsson, Amodei, Joseph, Kaplan, McCandlish. **Wiki's earliest ingested deep treatment** and earliest language-model-scale empirical observation; sweeps the *repeated-data* axis rather than dataset size, with mechanistic evidence locating the damage in copying / induction-head structure.
- [Superposition, Memorization, and Double Descent](../sources/superposition-memorization-and-double-descent.md) — 2023-01-05 — Tom Henighan, Shan Carter, Tristan Hume, Nelson Elhage, Robert Lasenby, Stanislav Fort, Nicholas Schiefer, Christopher Olah. Toy-model formalization of the regime transition.
- [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) — in-passing mention.
- [Privileged Bases in the Transformer Residual Stream](../sources/privileged-bases-in-the-transformer-residual-stream.md) — in-passing mention.

## Related

- [Superposition](superposition.md) — the phenomenon whose regime change double descent signals.
- [Sparse autoencoders](sparse-autoencoders.md) — the method for recovering features from superposition in the generalizing regime.
- [Privileged basis](privileged-basis.md) — a methodologically adjacent training-process-side interpretability phenomenon.
