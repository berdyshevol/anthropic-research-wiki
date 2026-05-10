---
type: concept
title: Superposition
slug: superposition
created: 2026-05-10
updated: 2026-05-10
sources: [superposition-memorization-and-double-descent, distributed-representations-composition-superposition, interpretability-dreams, circuits-updates-may-2023, decomposing-language-models-into-understandable-components, towards-monosemanticity-decomposing-language-models-with-dictionary-learning, mapping-mind-language-model, circuits-updates-april-2024, circuits-updates-july-2024, engineering-challenges-interpretability]
tags: [interpretability, superposition, features, sparse-autoencoders]
---

# Superposition

**Superposition** is the phenomenon in which a neural network represents **more features than it has dimensions** by packing multiple features into shared activation directions, exploiting the sparsity of feature activations to keep interference manageable.

## One-line summary

Trained neural networks pack more interpretable "features" into a layer than the layer has neurons, by placing features along non-orthogonal directions and relying on the rarity of simultaneous co-activation to keep interference low. This is the conceptual reason a linear readout cannot disentangle features and the founding motivation for the sparse-autoencoder line of the wiki's interpretability work ([distributed-representations-composition-superposition](../sources/distributed-representations-composition-superposition.md), [superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md)).

## What we know

- **Composition vs. superposition (the founding split).** Olah's 2023-05-04 informal note splits "distributed representations" into two orthogonal axes: **composition** = factoring representations into independent feature axes; **superposition** = packing more features than dimensions. The note argues they are in **fundamental tension** — *"There's a trade-off that puts them fundamentally in tension!"* — and identifies superposition as the regime in which a simple linear readout fails ([distributed-representations-composition-superposition](../sources/distributed-representations-composition-superposition.md)).
- **Overfitting as data-point superposition.** Anthropic's earliest ingested deep treatment of superposition shows that in the **limited-data, overfitting regime** of a ReLU-output toy model, the network packs *training data points themselves* — not interpretable input features — into superposition. The transition to the **generalizing regime**, in which abstract features are packed instead, exhibits classic **double descent**. Central claim: *"Overfitting corresponds to storing data points, rather than features, in superposition."* ([superposition-memorization-and-double-descent](../sources/superposition-memorization-and-double-descent.md)).
- **Resolving superposition is the team's foundational bet.** [Interpretability Dreams](../sources/interpretability-dreams.md) (2023-05-24) makes this explicit: *"Our present research aims to create a foundation for mechanistic interpretability research. In particular, we're focused on trying to resolve the challenge of superposition."* The same-date methods sibling [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) operationalizes the bet via **"Approach 2"** — dictionary learning on activations of a trained dense model ([sparse autoencoders](sparse-autoencoders.md)).
- **Empirical decomposition of superposition.** [Decomposing Language Models Into Understandable Components](../sources/decomposing-language-models-into-understandable-components.md) and its formal companion [Towards Monosemanticity](../sources/towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) (both 2023-10-05) operationalize "Approach 2" at toy-transformer scale: a **512-neuron layer decomposes into >4,000 features** via dictionary learning, individual neurons fire across multiple unrelated topics (academic citations + English dialogue + HTTP requests + Korean text), and the recovered features are substantially more interpretable than neurons under blinded human evaluation. [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md) (2024-05-21) productionizes the technique at Claude 3 Sonnet scale on the middle-layer residual stream.
- **Weight superposition (constructive interference).** [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) Section 6 introduces **weight superposition** via the tensor product `U^W = U^X ⊗ U^Y` and observes that — in contrast to feature superposition, which is "always harmful" — **weight superposition admits constructive interference** ([circuits-updates-may-2023](../sources/circuits-updates-may-2023.md)).
- **Attention head superposition.** [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) Section 7 demonstrates that when ground-truth **OV-incoherent skip-trigrams** exceed head count, one-layer transformers place them in superposition across heads, with the warning that "circuits implemented in superposition can appear misleading when only partially interpreted." This is the conceptual predecessor of the **attention superposition** entry in the **Five Hurdles** taxonomy of [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 1 ~14 months later.
- **Engineering scale.** [The Engineering Challenges of Scaling Interpretability](../sources/engineering-challenges-interpretability.md) reframes the recovery of features from superposition as primarily an engineering problem at scale rather than a conceptual one — Olah's earlier thesis that *"the next primary obstacle to interpreting large language models is engineering rather than science"* operationalized at infrastructure scale.

## Why it matters for interpretability

Superposition is the conceptual reason why **individual neurons are not consistently interpretable** in trained networks: one neuron can carry parts of many features at once, and any feature can be spread across many neurons. Methods that interpret axis-aligned coordinates (looking at individual neurons) systematically underread the network. The entire **dictionary-learning / sparse-autoencoder line** — and downstream named-direction methods like [feature steering](feature-steering.md), [persona vectors](persona-vectors.md), [emotion vectors](emotion-vectors.md), the [Assistant Axis](assistant-axis.md), and [model diffing](model-diffing.md) — exists because of superposition: recovering interpretable features requires undoing the packing.

## Sources

- [Superposition, Memorization, and Double Descent](../sources/superposition-memorization-and-double-descent.md) — 2023-01-05 — Tom Henighan, Shan Carter, Tristan Hume, Nelson Elhage, Robert Lasenby, Stanislav Fort, Nicholas Schiefer, Christopher Olah. Wiki's earliest ingested deep treatment. Establishes data-point superposition in the overfitting regime and the double-descent transition.
- [Distributed Representations: Composition & Superposition](../sources/distributed-representations-composition-superposition.md) — 2023-05-04 — Chris Olah. Splits "distributed representations" into composition and superposition; identifies the trade-off.
- [Interpretability Dreams](../sources/interpretability-dreams.md) — 2023-05-24 — Chris Olah. Names *"resolving superposition"* as the team's foundation-laying goal.
- [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) — 2023-05-24. **Approach 2** declaration; weight superposition and attention-head superposition results.
- [Decomposing Language Models Into Understandable Components](../sources/decomposing-language-models-into-understandable-components.md) — 2023-10-05. Empirical decomposition of a 512-neuron layer into >4,000 features.
- [Towards Monosemanticity: Decomposing Language Models With Dictionary Learning](../sources/towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) — 2023-10-05. Formal companion.
- [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md) — 2024-05-21. Productionization at Claude 3 Sonnet scale.
- [Circuits Updates – April 2024](../sources/circuits-updates-april-2024.md). SAE training recipe refinements.
- [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md). Attention superposition in the Five Hurdles taxonomy.
- [The Engineering Challenges of Scaling Interpretability](../sources/engineering-challenges-interpretability.md). The engineering-scale reframing.

## Related

- [Sparse autoencoders](sparse-autoencoders.md) — the operational method for **recovering features from superposition**.
- [Linear Representation Hypothesis](linear-representation-hypothesis.md) — the features-as-directions assumption that superposition pushes against (more features than dimensions ⇒ features cannot all be orthogonal).
- [Double descent](double-descent.md) — the test-loss signature of the regime transition between data-point superposition (memorization) and feature superposition (generalization).
- [Privileged basis](privileged-basis.md) — a *training-process-side* basis-alignment phenomenon, methodologically adjacent to but distinct from the feature-side packing studied here.
- [Qualitative interpretability](qualitative-interpretability.md) — the methodological stance under the SAE / superposition line.
