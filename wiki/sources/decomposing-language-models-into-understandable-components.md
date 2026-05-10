---
type: source
title: Decomposing Language Models Into Understandable Components
slug: decomposing-language-models-into-understandable-components
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/decomposing-language-models-into-understandable-components
published: 2023-10-05
fetched: 2026-05-10
category: Interpretability
authors: not listed
sources: [decomposing-language-models-into-understandable-components, towards-monosemanticity-decomposing-language-models-with-dictionary-learning]
tags: [interpretability, sparse-autoencoders, dictionary-learning, monosemanticity, features]
---

# Decomposing Language Models Into Understandable Components

## TL;DR

Anthropic's public-facing announcement of the *Towards Monosemanticity: Decomposing Language Models With Dictionary Learning* result — the first ingested demonstration that **[dictionary learning](../concepts/sparse-autoencoders.md) can extract human-interpretable "features" (linear combinations of neuron activations) from a small transformer language model**, in numbers far exceeding the model's neuron count, with each feature corresponding to a narrow concept (DNA sequences, legal language, HTTP requests, Hebrew text, nutrition statements). Causal validation by artificial activation: amplifying a feature predictably steers the model. The article positions this as the foundational unit-of-analysis shift away from individual neurons (which fire across unrelated contexts) and toward features as the substrate of interpretability — the framing every later in-wiki SAE source builds on.

## Key claims

- **Individual neurons are not consistently interpretable.** A single neuron in a small language model fires across academic citations, English dialogue, HTTP requests, and Korean text simultaneously — "the activation of one neuron can mean different things in different contexts" ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **Features — linear combinations of neuron activations — are substantially more interpretable than neurons.** Under blinded human evaluation and an autointerpretability protocol (an LLM proposes a description of a feature; a separate model predicts feature activation from that description on held-out inputs), the dictionary-learned features score much higher than the underlying neurons ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **A 512-neuron layer decomposes into over 4,000 features.** Counts of features substantially exceed the dimension of the activation space — the founding empirical statement of what later sources call **superposition** ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **Features behave as causal handles.** Artificially activating a feature produces the predictable downstream behavior — the founding ingested instance of the steering-as-validation primitive that every later named-direction interpretability method in the wiki re-uses ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **Feature dictionaries appear largely universal across models.** Independently trained models yield similar features, suggesting the abstraction is not an artifact of any one network ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **The number of features is a tunable resolution knob.** Training SAEs of varying size yields coarser or finer decompositions of the same underlying activations ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **The remaining problem is engineering, not science.** *"For the first time, we feel that the next primary obstacle to interpreting large language models is engineering rather than science"* — the founding ingested articulation of the framing later operationalized at infrastructure scale by [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) (2024-06-13, ~8 months later) ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).

## Methods / setup

- **Target.** Small transformer language model (the article does not specify exact size; the companion *Towards Monosemanticity* paper applies the technique to a one-layer transformer — the next-task ingest will pin the precise spec).
- **Decomposition.** Dictionary learning trains a model that reconstructs neuron activations as a sparse linear combination of learned dictionary directions; each direction is a candidate "feature."
- **Interpretability evaluation.** Two complementary protocols: (1) blinded human raters score features vs. neurons on the consistency of their activation contexts; (2) **autointerpretability** — a large language model generates a description of a feature from sampled activating contexts, and a second model predicts whether the feature will activate on held-out inputs given only that description.
- **Causal validation.** Intervention experiments — activate features artificially during inference and observe downstream effects.
- **Cross-model comparison.** Apply the procedure independently to multiple models and check whether the resulting feature dictionaries align.

## Findings

- A **512-neuron layer** decomposed into **>4,000 features**.
- Features identified for: DNA sequences, legal language, HTTP requests, Hebrew text, nutrition statements (the article's listed examples).
- Features score substantially higher than neurons on the blinded-human and autointerpretability evaluations.
- Feature ablation/amplification steers the model in the direction the feature's label predicts — the **first ingested causal-validation result** for the SAE substrate (the more elaborated **ablate-and-amplify** protocol is the one [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 4 establishes against magnitude-matched random controls ~7 months later).
- Larger feature counts split coarse features into finer ones — the "feature splitting" / resolution-knob behavior.
- Feature dictionaries align across independently trained models, supporting the universality claim.

## Open questions / limitations

- **Scale.** Demonstration is on a small transformer. The article explicitly flags scaling to frontier models as the main remaining problem: *"to extend it from small models to frontier models which are many times larger and substantially more complicated."*
- **Engineering vs. science framing.** The article's headline thesis. The infrastructure burden is described qualitatively here; [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) (2024-06-13) is the in-wiki concrete continuation.
- **Behavioral coverage.** "Understanding the representations the model uses doesn't tell us how it uses them" is a closely related limitation later flagged explicitly by [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md) (2024-05-21) and addressed at the graph-shaped-methodology level by [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md).

## Connections

- **Direct companion technical paper:** [Towards Monosemanticity: Decomposing Language Models With Dictionary Learning](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md) — same publication date (2023-10-05); the technical write-up of the same result. Hosted on transformer-circuits.pub. Now ingested as a co-earliest same-date sibling source.
- **Methodological successor — recipe:** [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3 (post-*Towards Monosemanticity* SAE training recipe — unconstrained decoder L2 norm + decoder-L2-weighted L1 penalty named by the team as "the most important change we made from Towards Monosemanticity"; tied init; dataset-norm rescaling; ~200k-step Adam; <1% dead features; scales to single-digit-millions of features). The April update names *Towards Monosemanticity* as its predecessor — this article is the public-facing companion to that predecessor.
- **Methodological successor — causal validation:** [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 4 (the elaborated **ablate-and-amplify** protocol with magnitude-matched random controls and the residual-error pathological-reconstruction connection) is the methodological refinement of the intervention primitive this article introduces.
- **In-Claude scaling successor:** [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md) (2024-05-21) — the *Scaling Monosemanticity* result on Claude 3 Sonnet; **millions** of features extracted from the middle-layer residual stream, validated causally by [feature steering](../concepts/feature-steering.md). The wiki's earliest ingested **in-Claude SAE deployment** of any kind (this article's experiments are not on Claude — they are on a small toy transformer).
- **Infrastructure successor:** [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) (2024-06-13) — the concrete realization of this article's "engineering, not science" thesis: distributed shuffle for 100TB+ activation datasets and the sharded feature visualization pipeline behind the **Feature Browser**.
- **Variant-frontier successors:** [Circuits Updates – June 2024](circuits-updates-june-2024.md) (Gated / TopK SAEs vs. standard L1, addressing the **shrinkage issue**) and [Circuits Updates – August 2024](circuits-updates-august-2024.md) (six-variant interpretability comparison; sort-eval as a single-number quality measure) — all sit downstream of the basic dictionary-learning frame this article announces.
- **Upper-bound caveat successor:** [Circuits Updates – July 2024](circuits-updates-july-2024.md) Section 3 ("dark matter") — even the 13M-feature *Scaling Monosemanticity* SAE only resolves the "brightest stars," with at least 100×+ rarer features below the resolution floor. The this-article-side framing ("more features = finer resolution") sets up the later finding that there is a floor.
- **Linear Representation Hypothesis substrate:** [Circuits Updates – July 2024](circuits-updates-july-2024.md) Section 2 formalizes the **[Linear Representation Hypothesis](../concepts/linear-representation-hypothesis.md)** the dictionary-learning frame relies on (Composition as Addition + Intensity as Scaling).
- **Application — classification:** [Using dictionary learning features as classifiers](features-as-classifiers.md) (2024-10-16) — SAE features as classifier inputs for harmful-content detection.
- **Application — steering:** [Evaluating feature steering: A case study in mitigating social biases](evaluating-feature-steering.md) (2024-10-25) — 34M-parameter SAE on Claude 3 Sonnet; 29 candidate social-bias features; "feature steering sweet spot" of factors -5 to 5; cross-domain off-target effects (the wiki's earliest ingested empirical statement of the **"label ≠ behavior"** caveat).
- **Application — alignment audits:** [Auditing language models for hidden objectives](auditing-hidden-objectives.md) (2025-03-13) — SAE feature analysis is the technique the best blue team used to win in 90 minutes.
- **Methodological-stance predecessor in the topic:** [Reflections on Qualitative Research](transformer-circuits.md) (2024-03-08, ~5 months later) — Olah & Jermyn's methodological essay argues even the **"features" abstraction** itself is contested ("does it make sense to think of a model in terms of 'features'?") — the epistemological critique that sits over the abstraction this article introduces.
