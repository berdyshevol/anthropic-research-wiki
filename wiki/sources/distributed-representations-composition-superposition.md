---
type: source
title: "Distributed Representations: Composition & Superposition"
slug: distributed-representations-composition-superposition
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/distributed-representations-composition-superposition
published: 2023-05-04
fetched: 2026-05-10
category: Interpretability
authors: Chris Olah (sole author)
sources: [distributed-representations-composition-superposition]
tags: [interpretability, superposition, composition, distributed-representations, perspective-essay, transformer-circuits-thread]
---

# Distributed Representations: Composition & Superposition

An informal note by Chris Olah on the Transformer Circuits Thread (https://transformer-circuits.pub/2023/superposition-composition/index.html) arguing that the historical term "distributed representations" actually packs together **two distinct concepts** — **composition** and **superposition** — which have very different properties for generalization and for what a linear layer can compute. The Anthropic /research/ landing page is a stub for the full essay on transformer-circuits.pub.

This is the **wiki's new earliest ingested source overall** — published 2023-05-04, twenty days before the prior co-earliest pair [Interpretability Dreams](interpretability-dreams.md) and [Circuits Updates — May 2023](circuits-updates-may-2023.md), both 2023-05-24. Same author as [Interpretability Dreams](interpretability-dreams.md) (Chris Olah, sole author in both cases); together they form a **two-essay perspective-essay sequence by Olah** at the topic's chronological floor (this note 2023-05-04, the manifesto 2023-05-24, twenty days later).

## TL;DR

The "local → semi-local → semi-distributed → fully distributed" representation spectrum of Thorpe (1989) and the connectionist tradition actually mixes two orthogonal dimensions: **composition** (factoring representations into independent feature axes) and **superposition** (packing more features into a vector space than there are dimensions, with feature interference). These two axes are in **fundamental tension** — increasing one trades against the other — and the trade-off shapes what a linear readout can compute, how the network generalizes, and which interpretability tools apply. The note is restricted to binary neurons but sketches an extension to continuous activations via "features correspond to directions" (the linear-representation framing). Olah explicitly invites references to prior articulations of the same distinction.

## Key claims

- **"Distributed representations" is two things, not one.** The historical local-to-distributed spectrum mixes (a) the move from a *local code* (one neuron per (attribute, value) pair) to a *semi-local code* (one neuron per attribute) — which increases **composition** — and (b) the move from a *semi-distributed* code to a *fully distributed* code — which increases **superposition**. These moves have different consequences and should not be plotted on a single axis ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).
- **Composition and superposition are in fundamental tension.** *"There's a trade-off that puts them fundamentally in tension!"* — a representation cannot simultaneously maximize both. The conceptual predecessor of the **superposition hypothesis as a working-but-discardable framing** that [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 6 later re-articulates as the caloric-theory analogy ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).
- **Composition supports linear computability; superposition degrades it.** A linear layer can easily read off a feature that occupies its own axis (composition). It cannot easily disentangle two features sharing the same subspace (superposition) — recovering the features requires a sparse decomposition like [dictionary learning / sparse autoencoders](../concepts/sparse-autoencoders.md). The wiki's earliest in-prose articulation of why the rest of the [SAE](../concepts/sparse-autoencoders.md) line exists ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).
- **Generalization implications.** Higher composition (independent factor axes) generalizes better to *novel combinations* of known factors. Higher superposition (efficient packing) trades combinatorial structure for parameter efficiency ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).
- **Monosemantic = local code; polysemantic = superposition fingerprint.** A pure local code is monosemantic (one neuron, one meaning); polysemanticity is the empirical fingerprint of superposition. Wiki's earliest in-prose anchor for the monosemantic/polysemantic distinction (predates the founding empirical anchor [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md), 2023-10-05, by ~5 months) ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).
- **Basis-rotation alone is "trivial" distribution.** Features not aligning with the basis is only *non-trivially* distributed when this misalignment is structural — i.e., features genuinely share neural substrate (superposition), not when the coordinate system has merely been rotated ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).
- **Features as directions (continuous case).** The note sketches an extension of the binary-neuron analysis to continuous activations via "features correspond to directions" — the wiki's earliest in-prose anchor for the **features-as-directions** primitive that the [Linear Representation Hypothesis](../concepts/linear-representation-hypothesis.md) later formalizes ([distributed-representations-composition-superposition](distributed-representations-composition-superposition.md)).

## Methods / setup

No experiments. The note is a conceptual / perspective piece. Worked examples are limited to binary neurons representing shape × color pairs (3 shapes × 2 colors), following Thorpe (1989). The four canonical codes (local / semi-local / semi-distributed / fully distributed) are tabulated against the two new axes (composition / superposition) to demonstrate that the prior spectrum confounds them.

## Findings

The argumentative payoff is conceptual: the local-to-distributed spectrum should be replaced by a **two-dimensional plane** with composition and superposition as orthogonal axes. The trade-off curve in that plane is the design surface every later choice in the Transformer Circuits agenda sits on:

- "Local" sits at (low composition, no superposition).
- "Semi-local" sits at (high composition, no superposition) — the corner that maximizes linear computability.
- "Semi-distributed" sits at (moderate composition, moderate superposition).
- "Fully distributed" sits at (low composition, high superposition) — the corner that maximizes parameter efficiency.

The semi-local code is identified as the *most compositional*, even though the prior framing calls it less "distributed" than the fully distributed code — exposing how the prior framing's "more distributed" label conflated efficiency gains (superposition) with factorization gains (composition).

## Open questions / limitations

1. **Quantifying the trade-off.** Can the composition–superposition trade-off be formalized into a measurable quantity?
2. **Optimal balance.** For a given task, what is the right point on the trade-off curve?
3. **Continuous activations.** The binary-neuron analysis extends to continuous activations via "features correspond to directions," but the formalization is not given in this note.
4. **Temporal dynamics, cross-layer structure.** Open whether composition / superposition vary across training time or across layers.
5. **Prior articulations.** Olah explicitly invites references to any prior work making the same distinction: *"If you are aware of such prior work, we'd be very indebted to you for references."*

## Connections

- **Same-author manifesto-side successor.** [Interpretability Dreams](interpretability-dreams.md) (Chris Olah, 2023-05-24, twenty days later) explicitly frames "resolving the challenge of [superposition](../concepts/sparse-autoencoders.md)" as the foundation under everything else, citing the present note's framing as the conceptual grounding. Dream 3 (feature-families-and-equivariance) is the manifesto-side aspirational statement of what would become possible *if* superposition can be resolved cleanly enough that compositional factors survive recovery — i.e., the dream-side statement of the composition pole of this note's trade-off. Same author; the two essays form a **two-piece perspective-essay sequence** at the topic's chronological floor.
- **Methods/results-side successor.** [Circuits Updates — May 2023](circuits-updates-may-2023.md) (edited by Olah / Batson / Carter; same date as Interpretability Dreams, twenty days after this note) is the methods/results-side lab-meeting digest that **operationalizes** the framing here: Section 6 names **weight superposition** via the tensor product `U^W = U^X ⊗ U^Y` admitting **constructive interference** (the explicit-instance class for the "superposition is harmful" framing this note generalizes — weight superposition is constructive in a way feature superposition is not); Section 7 demonstrates **attention head superposition** on small one-layer transformers (OV-incoherent skip-trigrams placed in superposition across heads when ground-truth incompatible trigrams exceed head count) — the empirical version of "superposition is the regime where simple readout fails" from this note; Section 8's **feature-manifold toy model** (continuous manifolds via families of equivariant discrete units) is the methods-side instance of the *continuous-extension* this note sketches at the level of "features correspond to directions." The May 2023 update's "Approach 2" declaration — dictionary learning on activations of a trained, dense model as the team's primary research direction — is the methods-side response to the composition–superposition trade-off named here: if features are in superposition (no clean composition), recover them with sparse decomposition.
- **SAE-line conceptual ancestor.** This note is the wiki's earliest in-prose statement of **why dictionary learning / sparse autoencoders are needed at all** — a linear layer cannot disentangle features in superposition, so a sparse decomposition is required to recover them. The founding empirical statement is [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md) / [Towards Monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) (both 2023-10-05, ~5 months later) — >4,000 features extracted from a 512-neuron layer is the empirical confirmation that the dictionary route works on real models in the superposition regime this note diagnoses. See [sparse autoencoders](../concepts/sparse-autoencoders.md).
- **Linear-Representation-Hypothesis ancestor.** "Features correspond to directions" is the framing this note sketches for the continuous case. That framing becomes the load-bearing substrate for the entire named-direction line — [feature steering](../concepts/feature-steering.md), [persona vectors](../concepts/persona-vectors.md), [emotion vectors](../concepts/emotion-vectors.md), the [Assistant Axis](../concepts/assistant-axis.md), [model diffing](../concepts/model-diffing.md) — and gets its first formal articulation in [Circuits Updates – July 2024](circuits-updates-july-2024.md) Section 2 (Composition as Addition + Intensity as Scaling, admitting multidimensional features under near-orthogonality + intensity-as-ray-scaling constraints). See [Linear Representation Hypothesis](../concepts/linear-representation-hypothesis.md).
- **Anchor for the "features" abstraction debate.** [Reflections on Qualitative Research](transformer-circuits.md) (Olah & Jermyn, 2024-03-08, ~10 months later) parenthetically scepticizes the "features" abstraction itself — *"does it make sense to think of a model in terms of 'features'?"* The present note's contribution to that debate is to identify two distinct senses in which "distributed" representations might fail to make features easy to read off (composition deficit vs. superposition).
- **Predecessor for the superposition-as-discardable-hypothesis framing.** [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 6 (the caloric-theory analogy) reframes the **superposition hypothesis** as potentially-incorrect-but-load-bearing — the methods-side epistemological-uncertainty restatement of this note's "trade-off" framing (which is itself an articulation, not a proof).
- **Conceptual ancestor of the Five Hurdles taxonomy.** [Circuits Updates – July 2024](circuits-updates-july-2024.md) Section 1 names the **Five Hurdles** after superposition — missing features ("dark matter"), cross-layer superposition, attention superposition, interference weights, macroscopic understanding. The "attention superposition" entry has its conceptual ancestor in this note's framing and its empirical predecessor in [Circuits Updates — May 2023](circuits-updates-may-2023.md) Section 7.

## Editorial notes

- The Anthropic /research/ landing page is a stub; substantive content is at https://transformer-circuits.pub/2023/superposition-composition/index.html.
- The note is described as *informal* — closer in form to a perspective essay than a methods or results paper, and shorter than [Interpretability Dreams](interpretability-dreams.md). Olah is the sole listed author.
- The note explicitly invites prior-art references; Olah is uncertain whether the composition/superposition distinction was previously made in connectionist literature.
- Restricted scope: binary neurons only. Extensions to continuous activations are sketched but not formalized.
- Cites *Toy Models of Superposition* (https://transformer-circuits.pub/2022/toy_model/index.html) and *Mechanistic Interpretability, Variables, and the Importance of Interpretable Bases* (https://transformer-circuits.pub/2022/mech-interp-essay/index.html) as the predecessor superposition + interpretable-bases pieces this note clarifies.
