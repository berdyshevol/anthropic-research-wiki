---
url: https://www.anthropic.com/research/superposition-memorization-and-double-descent
title: Superposition, Memorization, and Double Descent
published: 2023-01-05
fetched: 2026-05-10
category: Interpretability
authors: Tom Henighan, Shan Carter, Tristan Hume, Nelson Elhage, Robert Lasenby, Stanislav Fort, Nicholas Schiefer, Christopher Olah
---

# Superposition, Memorization, and Double Descent

**Publication Date:** January 5, 2023
**Series:** Transformer Circuits Thread
**Affiliation:** Anthropic

## Abstract / Summary

This research extends prior work on superposition in neural networks by investigating how the phenomenon manifests during *overfitting* on limited datasets. The authors find that networks store *data points* (rather than interpretable features) in superposition when memorizing limited datasets, and that the transition between this overfitting regime and a generalizing regime can exhibit double descent.

## Key Claims

1. **Superposition in overfitting contexts:** Networks store data points (rather than interpretable features) in superposition when memorizing limited datasets.
2. **Dual regimes:** Models exhibit two distinct behavioral regimes depending on dataset size — an **overfitting regime** focused on data-point storage versus a **generalizing regime** centered on feature storage.
3. **Double descent phenomenon:** The transition between these regimes exhibits double descent — the well-known machine-learning pattern where test error decreases, increases, then decreases again as model capacity grows.
4. **Mechanistic interpretability relevance:** Understanding overfitting is essential for developing mechanistic interpretability; current knowledge about how models memorize remains limited.
5. **Central claim:** "Overfitting corresponds to storing data points, rather than features, in superposition."

## Methods / Setup

**Model architecture (ReLU output toy model):**
- `h = Wx`
- `x' = ReLU(W^T h + b) = ReLU(W^T W x + b)`
- Trained to minimize mean-squared reconstruction error.

**Data:** Sparse, high-dimensional, non-negative input vectors with n = 10,000 features and sparsity S = 0.999. Datasets of finite size T (contrasting with prior infinite-data work).

**Hidden dimension:** Two-dimensional hidden spaces (m = 2) used primarily for visualization; m = 3 also explored.

**Training:** 50,000 full-batch updates using AdamW. Learning rate: 2,500-step linear warmup to 1e-3, then cosine decay. Weight decay: 1e-2 (authors note double descent is strongest with lower values). Inputs rescaled to unit norm (||x||² = 1) to facilitate memorization analysis.

**Visualization protocol:** Inspect columns of W (the per-feature weights) but also hidden vectors `h_i = W X_i` (the per-data-point representations).

## Findings

- **"Datapoint features" vs. "generalizing features":** When visualizing columns of W from limited-data models, structure appears messy. However, examining hidden vectors h_i = W X_i reveals clean geometric structure — evidence that models encode specific training examples as their effective "features."
- **Phase change:** As dataset size T grows, the model transitions from arranging training data points in regular polytopes (memorization) to arranging abstract features in regular polytopes (generalization).
- **Double descent:** Test error along this transition exhibits classic double descent. The interpolation threshold corresponds to the regime change between data-point storage and feature storage in superposition.
- **Geometric evidence:** Models with finite datasets show hidden activations forming clean geometric structures when training points are treated as features, contrasting with the regular polytope arrangements found in infinite-data superposition.
- **Optimization sensitivity:** Full-batch training, annealed learning rates, and many steps proved essential for the phenomenon to manifest cleanly.

## Open Questions / Limitations

- Focuses on extremely simplified toy models.
- Limited to very low-dimensional hidden spaces (primarily m=2, m=3).
- Extreme sparsity (S=0.999) creates conditions favoring this phenomenon; unclear how strongly results transfer to less sparse regimes.
- Results specific to ReLU output architecture.
- Authors acknowledge these are preliminary investigations.
- It remains unclear how memorization-via-superposition manifests in realistic large models.

## Connections

- **Extends:** Anthropic's earlier "Toy Models of Superposition" (Elhage et al., 2022), moving from the infinite-data, underfitting regime into a limited-data, overfitting regime.
- **Connects three previously separate domains:**
  1. Superposition (efficient feature encoding)
  2. Memorization and overfitting
  3. Double descent (the counterintuitive phenomenon where test loss improves as model capacity increases beyond the interpolation threshold)
- The work argues understanding overfitting is crucial for mechanistic interpretability, since real networks may employ memorization through superposition.

## Concepts / Entities Mentioned

- Superposition
- Toy models of superposition
- Double descent
- Memorization / overfitting
- Datapoint features (vs. generalizing features)
- Phase change / regime transition
- ReLU output toy model
- AdamW optimizer
- Mechanistic interpretability
- Transformer Circuits Thread
- Anthropic
