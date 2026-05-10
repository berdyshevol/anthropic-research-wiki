---
url: https://www.anthropic.com/research/distributed-representations-composition-superposition
title: "Distributed Representations: Composition & Superposition"
published: 2023-05-04
fetched: 2026-05-10
category: Interpretability
authors: Chris Olah (sole author)
---

# Distributed Representations: Composition & Superposition

**Author:** Chris Olah
**Date:** May 4, 2023
**Venue:** Transformer Circuits Thread — informal note (https://transformer-circuits.pub/2023/superposition-composition/index.html)
**Anthropic /research/ landing page:** category "Interpretability Research"
**Companion / predecessor:** original superposition paper *Toy Models of Superposition* (https://transformer-circuits.pub/2022/toy_model/index.html); *Mechanistic Interpretability, Variables, and the Importance of Interpretable Bases* essay (https://transformer-circuits.pub/2022/mech-interp-essay/index.html)

---

## Overview / abstract

This is an informal note on the Transformer Circuits Thread by Chris Olah. The core argument is that the term "distributed representations" — as historically used in connectionism — actually packs together **two different concepts** that have **very different properties in terms of generalization and what functions can be linearly computed from them**:

- **Composition** — one way representations can be "distributed."
- **Superposition** — a second, distinct way representations can be "distributed."

These two properties are in **fundamental tension** with one another: a representation cannot simultaneously maximize both. This trade-off has consequences for interpretability, for what a linear layer can compute, and for how networks generalize.

The note is framed as a follow-up clarification: prior treatments (notably Thorpe 1989) place representations on a single spectrum from "local" through "semi-local" and "semi-distributed" to "fully distributed." Olah's argument is that this spectrum confounds two independent axes.

The note explicitly limits its scope to **binary neuron activations**, acknowledging this "significantly simplifies the space of possibilities" but is "rich enough to have interesting questions." Extensions to continuous activations are sketched at the level of "features correspond to directions" in vector spaces — i.e., the linear-representation framing.

Olah closes by noting it is "very possible that [the composition/superposition distinction] has been previously observed by researchers in these fields" and inviting readers to point him at references.

---

## Core claims

### Distributed-representations-as-two-axes (rather than a one-dimensional spectrum)

The standard framing (Thorpe 1989 and follow-on connectionist work) treats representations on a spectrum:

- **Local code** — one neuron per (attribute, value) pair. Each neuron is monosemantic; the representation is sparse and trivially interpretable.
- **Semi-local code** — separate neurons for separate attributes (e.g., one neuron per shape, one neuron per color). Each neuron still represents one factor.
- **Semi-distributed code** — overlap begins; some neurons participate in encoding multiple attributes.
- **Fully distributed code** — every neuron participates in encoding (potentially) every attribute; no single neuron carries a complete semantic unit.

Olah argues this single axis actually mixes **two orthogonal things**:

1. **Composition** — to what extent the representation factors a complex object into independent components (factorization). A "semi-local" code that uses one neuron per shape and one per color is *compositional* — the (shape, color) object is recovered by combining independent feature axes. A "local" code (one neuron per (shape, color) pair) is *not* compositional in the same way — it enumerates rather than composes.
2. **Superposition** — to what extent multiple features share neural substrate (i.e., features fail to align with the basis directions, in a non-trivial sense). A compositional code can use neurons that **don't** align with the basis (rotated coordinates) — that's a "trivial" sense of distribution. The non-trivial sense is when more features are packed in than there are dimensions, so feature representations interfere.

The trivial-distribution / non-trivial-distribution split is load-bearing for the rest of the note: features not aligning with the basis is *not* superposition by itself — it is only superposition when this misalignment is structural and lossy.

### The fundamental tension

> *"There's a trade-off that puts them fundamentally in tension!"*

Composition (factorization into independent axes) makes linear computation easy: a linear layer can read out each factor on its own axis. Superposition (packing more features than dimensions) makes linear computation harder: there is no clean axis to read a feature off of, and one feature's read-off necessarily interferes with another.

So you cannot simultaneously maximize composition (clean independent factors) and superposition (efficient packing). The trade-off is the design constraint.

### Generalization implications

- **High composition / low superposition** — generalizes better to *novel combinations* of known factors (combinatorial generalization) because each factor is encoded independently. Uses more neurons.
- **High superposition / low composition** — encodes efficiently in fewer neurons, but loses combinatorial structure; harder to generalize to unseen feature combinations.

### Linear computability

A linear layer cannot easily disentangle two features that are in superposition (sharing dimensions). It *can* easily read off two features that compositionally occupy independent axes. So:

- Composition → linear separability good.
- Superposition → linear separability degrades; nonlinear processing or sparse decomposition (a dictionary/SAE) is needed to recover the features.

### Monosemanticity vs polysemanticity

A pure local code is **monosemantic** (one neuron, one meaning). Polysemanticity (a single neuron firing for multiple unrelated concepts) is the empirical fingerprint of superposition. Note: Olah explicitly classifies "pure local code" as monosemantic in this note and treats it as the limiting case in the (composition, superposition) plane.

### Basis-alignment is not enough

A merely rotated basis (features that point in non-axis-aligned directions but still occupy a clean low-dimensional subspace) is a *trivial* form of "distribution" — it adds nothing structural. Real distributed representations (in the sense that matters) are either compositionally factored (independent feature axes, possibly rotated) or in genuine superposition (more features than dimensions). The composition-superposition axes give the conceptual handle for which kind of "distribution" you have.

---

## Worked example (binary neurons, shapes × colors)

Following Thorpe (1989), Olah works through a shape × color example. Binary neurons, three shapes (e.g., circle / square / triangle) × two colors (e.g., red / blue), so six (shape, color) pairs.

Four canonical codes along the prior local-to-distributed spectrum:

| Code | Neurons | Per-neuron meaning | Composition | Superposition |
|------|---------|---------------------|-------------|----------------|
| Local | ~6 (one per pair) | (shape, color) | low (enumerated) | none |
| Semi-local | ~5 (3 shape + 2 color) | shape *or* color | **high** | none |
| Semi-distributed | ~3–4 | mixed | moderate | moderate |
| Fully distributed | ~2–3 | mixed | low | high |

The point: the semi-local code is the *most* compositional (clean per-attribute axes), even though it is described as more "distributed" than local in the standard framing. The standard framing's "more distributed" label conflates higher composition (going from local to semi-local — adding factorization) with higher superposition (going from semi-distributed to fully distributed — packing more features per dimension).

So the prior spectrum is really two moves stacked on top of each other:

1. Local → semi-local: increases composition (factors the representation).
2. Semi-distributed → fully distributed: increases superposition (packs more features per dimension).

These moves have different consequences and shouldn't be on a single axis.

---

## Why this matters

### For mechanistic interpretability

If features are organized compositionally, standard mechanistic-interpretability moves work — find the axis, read the feature. If features are in superposition, you need a dictionary-learning / sparse-autoencoder-style decomposition to recover them, because each neuron is polysemantic.

The note frames this as a precondition for the rest of the Transformer Circuits agenda: understanding which kind of "distributed" a network's representations are determines what tools apply.

### For neural network design

The composition–superposition trade-off is a real architectural constraint. How many neurons do you need? Can you afford superposition (and the loss of linear readout)? What generalization properties are required? These follow from where on the (composition, superposition) plane you sit.

### For scaling and emergence

As networks scale, pressure to use superposition (efficiency — encode more features in fewer parameters) increases, but this potentially compromises compositional structure needed for systematic generalization. This is the **efficiency vs. interpretability** tension that runs through later Transformer Circuits work.

---

## Open questions / future work (as posed in the note)

1. **Quantifying the trade-off** — can the composition–superposition trade-off be formalized into a measurable quantity?
2. **Optimal balance for a task** — given a task, what is the right point on the trade-off curve?
3. **Continuous activations** — extension of the binary-neuron analysis to continuous activations is sketched ("features correspond to directions") but not formalized in this note.
4. **Temporal dynamics** — does superposition level change during training?
5. **Cross-layer structure** — how do composition and superposition vary across layers of a deep network?
6. **Prior work on the same distinction** — Olah explicitly invites references: *"If you are aware of such prior work, we'd be very indebted to you for references."*

---

## Cited prior work / references

- **Thorpe (1989)** — neural coding paper from which the local / semi-local / semi-distributed / fully-distributed framing and the shape-color examples are drawn. Cited via the Persee neuroscience archive.
- **Toy Models of Superposition** (Elhage et al., Anthropic, 2022) — https://transformer-circuits.pub/2022/toy_model/index.html — predecessor paper introducing the superposition framing this note is clarifying.
- **Mechanistic Interpretability, Variables, and the Importance of Interpretable Bases** (Olah et al., 2022) — https://transformer-circuits.pub/2022/mech-interp-essay/index.html — predecessor essay on interpretable bases and the linear-representation framing.
- **Hinton, Rumelhart, and the broader connectionist literature** — referenced implicitly as the origin of "distributed representations" terminology.

---

## Named concepts and terms introduced or used

- **Composition** — independent factorization of representation into separable axes.
- **Superposition** — packing more features than dimensions, with overlap / interference between feature directions.
- **Distributed representations** (as an umbrella term) — encompasses both composition and superposition; the note's main move is to split this umbrella.
- **Local code** — one neuron per (attribute, value) pair.
- **Semi-local code** — separate axes per attribute.
- **Semi-distributed code** — partial overlap.
- **Fully distributed code** — dense overlap, no axis alignment.
- **Monosemantic** — one neuron, one meaning.
- **Polysemantic** — one neuron, multiple meanings (empirical fingerprint of superposition).
- **Linear separability / linear computability** — what a linear layer can read off.
- **Basis alignment** — features aligning with coordinate axes.
- **Feature factorization** — decomposing representations into independent components.
- **Curse of dimensionality** — referenced as motivation for compositional decomposition.
- **Linear representation hypothesis** (implicit) — "features correspond to directions" in continuous-activation extension.

---

## Notes on provenance / scope

- This is an **informal note** on the Transformer Circuits Thread, not a peer-reviewed paper. Olah is the sole listed author.
- Anthropic's /research/ page categorizes it under **Interpretability Research**.
- The note explicitly defers a lot — it is closer to a perspective essay than a methods or results paper. There are no experiments and no numerical claims.
- The note pairs naturally with *Toy Models of Superposition* (the predecessor methods/results paper on superposition) and with later perspective essays in the same line (notably *Interpretability Dreams*, 2023-05-24, also by Olah).
