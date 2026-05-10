---
type: concept
title: Linear Representation Hypothesis
slug: linear-representation-hypothesis
created: 2026-05-10
updated: 2026-05-10
sources: [distributed-representations-composition-superposition, circuits-updates-may-2023, interpretability-dreams, probes-catch-sleeper-agents, circuits-updates-july-2024]
tags: [interpretability, foundations, sparse-autoencoders, multidimensional-features]
---

# Linear Representation Hypothesis

**The conjecture that neural-network representations are mathematically linear** — features compose by vector addition and feature intensity is encoded by vector magnitude — and the substrate every named-direction interpretability method in the wiki implicitly relies on. The wiki's **new earliest in-prose anchor** for the hypothesis is now [Distributed Representations: Composition & Superposition](../sources/distributed-representations-composition-superposition.md) (Chris Olah, sole author, 2023-05-04) — an informal note on the Transformer Circuits Thread that sketches the **features-as-directions** continuous-case extension of its binary-neuron composition/superposition analysis: in the continuous case, *"features correspond to directions"* in vector space. The note predates the formal articulation in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 2 by ~14 months and predates the prior in-prose anchor [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) by 20 days. The next-earliest in-prose anchor is [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) (2023-05-24, ~14 months before the formal articulation), which names the hypothesis explicitly — "neural network features are represented by directions" — flags it as **fundamental but not yet known to be true**, and highlights the **Li et al. / Nanda Othello back-and-forth** as **"perhaps the strongest evidence yet from a Popperian perspective"**: the hypothesis made a prediction contrary to evidence at one point and was then validated. The same section also flags Turner et al.'s **activation-addition / vector-arithmetic control of language models** as supporting evidence — the wiki's earliest ingested external articulation of the steering-as-validation primitive that every later in-wiki named-direction method re-uses ([feature steering](feature-steering.md), [persona vectors](persona-vectors.md), [emotion vectors](emotion-vectors.md), the [Assistant Axis](assistant-axis.md), [model diffing](model-diffing.md)). The same-date manifesto sibling [Interpretability Dreams](../sources/interpretability-dreams.md) (Chris Olah, 2023-05-24) provides the **aspirational frame** that the LRH and its multidimensional-feature-manifold refinement operate inside: Section 3 names the **feature-families-and-equivariance dream** ("features often appear to form families of analogous features, parameterized by some variable"; "one of the biggest hopes for understanding large models") whose later wiki-formalization is the linear-multidimensional-feature admissibility framework in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 2 ("rays" through feature manifolds, near-orthogonality + intensity-as-ray-scaling constraints) ~14 months later. The earliest ingested *formal articulation* is then [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 2, where Chris Olah revisits and refines an earlier definition from *Toy Models of Superposition*. The wiki's earliest ingested *empirical exemplar* applied to a defection-relevant signal in a Claude-equivalent model is [Simple probes can catch sleeper agents](../sources/probes-catch-sleeper-agents.md) (2024-04-23, ~3 months before the formal articulation): a single d-model direction in the middle residual stream, built from generic contrast pairs, separates defection-trigger prompts from non-trigger prompts at AUROC > 99% on Claude-2-equivalent sleeper-agent models — see [defection probes](defection-probes.md).

## Why Anthropic re-defined the hypothesis

The original *Toy Models* statement said features "correspond to directions in activation space," which conflated two separate claims:
1. Features are fundamentally **one-dimensional** objects (directions); and
2. Features behave **mathematically linearly** (compose by addition, scale by magnitude).

Engels et al.'s work on **multidimensional features** prompted Olah to separate these. Anthropic's settled position is that mathematical linearity is the deeper property worth preserving; one-dimensionality is not ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

> Between "features are one-dimensional" and "features behave mathematically linearly", we believe the mathematical linearity property is much deeper and is generally the one we care about. — Olah ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md))

## What we know

### Definition (mathematical linearity)

A representation is **linear** if it satisfies:
- **Composition as Addition.** Multiple features active simultaneously are represented by the sum of their direction vectors. "Feedback" + "informal writing style" = vector sum.
- **Intensity as Scaling.** A feature's intensity (or model confidence in its presence) is encoded by the magnitude of the direction vector. Ambiguous "probably Monday" → smaller scale on the Monday direction.

A possible third criterion — **Almost Linear Readability** — is flagged for multidimensional features: feature intensity should be recoverable via a linear function up to bounded noise (cf. Vaintrob et al.). For one-dimensional features this follows from the other two; for multidimensional features it may need to be stated separately. Olah is uncommitted on whether this should be part of "linear representation" or a separate property ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

### Multidimensional features under mathematical linearity

The new definition admits multidimensional features (feature manifolds), but constrains their geometry:
- **Composition condition.** Each manifold must be (near-)orthogonal to other features so it can be added without interfering with them.
- **Intensity condition.** Every point on the manifold must form a "ray" that scales back to zero. Semantic changes happen as **angular movement orthogonal to the intensity ray**.
- **Continuity is the tell** for whether something is a true multidimensional feature vs. a collection of co-occurring 1D features. "Midnight on Tuesday" sitting between Tuesday and Wednesday is suggestive of a continuous representation.
- **Embedding can be richer than topology.** Manifolds may be embedded in ways more complex than the natural topological embedding — what looks like noise off the leading principal components may be load-bearing for the geometry the model needs ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

Binary "memorization features" may be an exception that does not continuously scale — a footnote-level open issue.

### Why this matters for downstream interpretability work

- **Linear probes** and **steering vectors** rely on mathematical linearity, not on dimensionality. Under the new definition they continue to make sense, since each "ray" inside a multidimensional feature has fixed semantic meaning and can be probed/steered like a 1D feature ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).
- If representations turned out **not** to be mathematically linear, "it's back to the drawing board — a huge number of questions like 'how should we think about weights?' are reopened." So mathematical linearity is the load-bearing assumption ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).
- **All ingested named-direction methods in the wiki implicitly assume mathematical linearity** — [feature steering](feature-steering.md), [persona vectors](persona-vectors.md), [emotion vectors](emotion-vectors.md), the [Assistant Axis](assistant-axis.md), [model diffing](model-diffing.md). Steering by adding `factor × direction` to the residual stream is a direct exercise of Composition as Addition + Intensity as Scaling.

## Open questions

- **Right formalization of Almost Linear Readability** is uncommitted ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).
- **Memorization features and binary scaling.** May not satisfy continuous Intensity as Scaling; implications for the definition are unresolved ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).
- **Multidimensional vs. collection-of-1D-features distinction.** Continuity is suggestive; a fully principled criterion (and a notion of "privileged basis" for the manifold) remains open ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).
- **Definitions are expected to evolve.** Olah cites Lakatos's *Proofs and Refutations*: "I'm not at all confident that any of the definitions or frames above will stand up to the test of time" ([circuits-updates-july-2024](../sources/circuits-updates-july-2024.md)).

## Sources

- [Distributed Representations: Composition & Superposition](../sources/distributed-representations-composition-superposition.md) — 2023-05-04 — **wiki's new earliest in-prose anchor for the Linear Representation Hypothesis** (predates the prior in-prose anchor pair [Interpretability Dreams](../sources/interpretability-dreams.md) and [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md), both 2023-05-24, by 20 days; predates the formal articulation in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) by ~14 months; predates the empirical defection-relevant exemplar in [Simple probes can catch sleeper agents](../sources/probes-catch-sleeper-agents.md) by ~11.5 months). Chris Olah, sole author; informal note on the Transformer Circuits Thread. The binary-neuron composition/superposition analysis extends to continuous activations via **"features correspond to directions"** — the wiki's earliest in-prose statement of the features-as-directions primitive on which the LRH is built. The note is uncommitted between the one-dimensional features framing and richer geometric extensions — both formal refinements ([Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 2) come later. Same-author manifesto-side successor [Interpretability Dreams](../sources/interpretability-dreams.md) (2023-05-24) builds the **feature-families-and-equivariance dream** on top of this framing 20 days later.
- [Interpretability Dreams](../sources/interpretability-dreams.md) — 2023-05-24 — **same-date manifesto sibling** of [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md). Chris Olah's perspective essay; the wiki's earliest ingested **aspirational frame** that the LRH and its multidimensional-feature-manifold refinement operate inside. Section 3 names the **feature-families-and-equivariance dream** ("features often appear to form families of analogous features, parameterized by some variable") whose wiki-formalization at the linear-multidimensional-feature admissibility level is [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) Section 2 ~14 months later.
- [Circuits Updates — May 2023](../sources/circuits-updates-may-2023.md) — 2023-05-24 — **wiki's earliest ingested in-prose anchor for the Linear Representation Hypothesis** (same-date methods/results sibling of [Interpretability Dreams](../sources/interpretability-dreams.md)) (predates the formal articulation in [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) by ~14 months and the empirical defection-relevant exemplar in [Simple probes can catch sleeper agents](../sources/probes-catch-sleeper-agents.md) by ~11 months). Names the hypothesis explicitly — "neural network features are represented by directions" — flags it as **fundamental but not yet known to be true**, and highlights the **Li et al. / Nanda Othello back-and-forth** as **"perhaps the strongest evidence yet from a Popperian perspective"**: the hypothesis made a prediction contrary to evidence at one point and was then validated. Section 11 also flags **Turner et al.'s activation-addition / vector-arithmetic control of language models** as supporting evidence — the wiki's earliest ingested external articulation of the steering-as-validation primitive that every later in-wiki named-direction method re-uses.
- [Simple probes can catch sleeper agents](../sources/probes-catch-sleeper-agents.md) — 2024-04-23 — wiki's earliest ingested empirical exemplar of the hypothesis applied to a *defection-relevant* signal in a Claude-equivalent model; load-bearing empirical predecessor (~3 months before) the founding formal articulation generalizes from. Single d-model contrast-pair direction at the final-prompt token in middle residual layers separates defection-trigger from non-defection prompts at AUROC > 99%; PCA finds the trigger direction is the *most variance-explaining* axis on the relevant contrast set; null result on the unmodified base model.
- [Circuits Updates – July 2024](../sources/circuits-updates-july-2024.md) — 2024-07-31 — founding *formal articulation* of the Linear Representation Hypothesis as a refinement of the original *Toy Models of Superposition* statement; introduces the Composition as Addition + Intensity as Scaling formulation, the Almost Linear Readability candidate criterion, and the linear-multidimensional-features admissibility framework.

## Related

- Concept: [Defection probes](defection-probes.md) — the wiki's earliest ingested empirical exemplar of the hypothesis applied to a defection-relevant signal in a Claude-equivalent model.
- Concept: [Sparse autoencoders](sparse-autoencoders.md) — the primary tool for finding directions that satisfy the hypothesis on real models.
- Concept: [Feature steering](feature-steering.md) — the steering primitive is a direct exercise of Composition as Addition + Intensity as Scaling.
- Concept: [Persona vectors](persona-vectors.md), [Emotion vectors](emotion-vectors.md), [Assistant Axis](assistant-axis.md) — named-direction methods that depend on the hypothesis.
- Topic: [Interpretability](../topics/interpretability.md)
