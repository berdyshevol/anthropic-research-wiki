---
type: source
title: Towards Monosemanticity: Decomposing Language Models With Dictionary Learning
slug: towards-monosemanticity-decomposing-language-models-with-dictionary-learning
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/towards-monosemanticity-decomposing-language-models-with-dictionary-learning
published: 2023-10-05
fetched: 2026-05-10
category: Interpretability
authors: not listed on the article page
sources: [towards-monosemanticity-decomposing-language-models-with-dictionary-learning]
tags: [interpretability, sparse-autoencoders, dictionary-learning, monosemanticity, features, superposition]
---

# Towards Monosemanticity: Decomposing Language Models With Dictionary Learning

## TL;DR

The **formal technical paper companion** to the same-date Anthropic announcement [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md) (2023-10-05). The Anthropic /research/ URL above redirects to / serves the announcement page; the underlying technical write-up is hosted on transformer-circuits.pub (`/2023/monosemantic-features/index.html`). Both report the same result — **dictionary learning extracts thousands of interpretable "features" (linear combinations of neuron activations) from a small transformer**, a 512-neuron layer decomposing into **>4,000 features** corresponding to narrow concepts such as DNA sequences, legal language, HTTP requests, Hebrew text, and nutrition statements — and supply the wiki's founding articulations of the unit-of-analysis shift away from neurons and toward features as the substrate of interpretability. The transformer-circuits.pub paper is the canonical *scientific* citation; the announcement page is the public-facing summary. The two are co-earliest ingested **interpretability-topic** sources (same date). They are no longer the wiki's co-earliest ingested sources overall — that title now belongs to [Challenges in Evaluating AI Systems](evaluating-ai-systems.md) (2023-10-04, Policy, **1 day earlier**).

## Key claims

- **Individual neurons are not consistently interpretable.** A single neuron in a small language model fires across academic citations, English dialogue, HTTP requests, and Korean text simultaneously — *"the activation of one neuron can mean different things in different contexts"* ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **Features — linear combinations of neuron activations — are substantially more interpretable than neurons.** *"There are better units of analysis than individual neurons, and we've built tools to find them."* The units *"correspond to patterns (linear combinations) of neuron activations"* ([towards-monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md)).
- **A 512-neuron layer decomposes into over 4,000 features** — the founding empirical statement of what later sources call **superposition** ([towards-monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md), [decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **Features capture specific semantic content** invisible at neuron level: DNA sequences, legal language, HTTP requests, Hebrew text, nutrition statements are the article-page exemplars ([towards-monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md)).
- **Most model properties are undetectable through neuron-level analysis alone** — features make visible structure that is *"invisible when looking at the activations of individual neurons in isolation"* ([towards-monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md)).
- **Dictionary learning is the procedure that finds the features** — reconstructing activations as sparse linear combinations of learned dictionary directions ([towards-monosemanticity](towards-monosemanticity-decomposing-language-models-with-dictionary-learning.md), [decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).

## Methods / setup

- **Target.** A small transformer language model. The companion announcement page does not specify exact architecture; the transformer-circuits.pub technical paper applies the technique to a **one-layer transformer**.
- **Decomposition.** Dictionary learning — a [sparse autoencoder](../concepts/sparse-autoencoders.md) reconstructs neuron activations as a sparse linear combination of learned dictionary directions. Each direction is a candidate "feature."
- **Specific architecture, expansion factor, loss formulation, optimizer settings, training-token count, and per-feature evaluation protocols** are detailed in the transformer-circuits.pub paper (HTML at `/2023/monosemantic-features/`); the WebFetch of that paper exceeded the fetcher's content-size limit, so the precise numerical recipe is not reproduced here. The corresponding recipe at scale is given by [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3, which describes itself by reference to this paper ("the most important change we made from Towards Monosemanticity").
- **Interpretability validation.** Per the announcement-page summary, the same evaluation protocols described for the result: blinded human comparison of features vs. neurons; an **autointerpretability** protocol in which a large language model proposes a description of a feature from sampled activating contexts and a separate model predicts whether the feature activates on held-out inputs given only that description; intervention experiments artificially activating features to confirm causal effect.

## Findings

- A **512-neuron layer** decomposed into **>4,000 features**.
- Identified feature examples: **DNA sequences, legal language, HTTP requests, Hebrew text, nutrition statements**.
- Features score substantially higher than neurons on blinded-human and autointerpretability evaluations (announcement-page summary).
- Feature ablation / amplification steers the model in the direction the feature label predicts — the **founding ingested causal-validation primitive** ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- Larger feature counts split coarse features into finer ones — the **feature splitting** / resolution-knob behavior.
- Independently trained models yield aligned feature dictionaries — **universality** across runs ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).

## Open questions / limitations

- **Scaling.** The demonstration is on a small toy transformer. Extending to frontier models is named as the main remaining challenge in the companion announcement ([decomposing-language-models-into-understandable-components](decomposing-language-models-into-understandable-components.md)).
- **The full technical paper text was not extractable here** (the transformer-circuits.pub HTML exceeded the WebFetch content-size limit), so the paper's own self-stated limitations beyond what the announcement summarizes are not reproduced in this wiki page.
- **Engineering vs. science framing.** The companion announcement frames the next obstacle as *"engineering rather than science"* — operationalized at infrastructure scale ~8 months later by [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md).

## Connections

- **Direct same-date companion (public-facing announcement):** [Decomposing Language Models Into Understandable Components](decomposing-language-models-into-understandable-components.md) — same publication date 2023-10-05; same underlying result; richer ingested-content surface because the Anthropic /research/ URL for that slug serves the long-form announcement directly. Both pages are co-earliest ingested **Interpretability-topic** sources in the wiki (no longer co-earliest overall — that is now [Challenges in Evaluating AI Systems](evaluating-ai-systems.md), 2023-10-04, 1 day earlier).
- **Methodological successor — recipe:** [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3 — the post-*Towards Monosemanticity* SAE training recipe (unconstrained decoder L2 norm + decoder-L2-weighted L1 penalty, named by the team as *"the most important change we made from Towards Monosemanticity"*; tied init; dataset-norm rescaling; ~200k-step Adam; <1% dead features; scales to single-digit-millions of features). The April update names *Towards Monosemanticity* (i.e., this paper) as its predecessor.
- **Methodological successor — causal validation:** [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 4 — the elaborated **ablate-and-amplify** protocol with magnitude-matched random controls and the residual-error pathological-reconstruction connection is the refinement of the intervention primitive this paper introduces.
- **In-Claude scaling successor:** [Mapping the Mind of a Large Language Model](mapping-mind-language-model.md) (2024-05-21) — *Scaling Monosemanticity* on Claude 3 Sonnet; **millions** of features from the middle-layer residual stream. The wiki's earliest ingested **in-Claude** SAE deployment (this paper's experiments are on a small toy transformer, not on Claude).
- **Infrastructure successor:** [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) (2024-06-13) — the concrete realization of the announcement's "engineering, not science" thesis.
- **Variant-frontier successors:** [Circuits Updates – June 2024](circuits-updates-june-2024.md) (Gated / TopK SAEs addressing the **shrinkage issue**) and [Circuits Updates – August 2024](circuits-updates-august-2024.md) (six-variant interpretability comparison; sort eval).
- **Upper-bound caveat successor:** [Circuits Updates – July 2024](circuits-updates-july-2024.md) Section 3 ("dark matter") — even a 13M-feature SAE only resolves the brightest stars.
- **Linear Representation Hypothesis substrate:** [Circuits Updates – July 2024](circuits-updates-july-2024.md) Section 2 formalizes the **[Linear Representation Hypothesis](../concepts/linear-representation-hypothesis.md)** the dictionary-learning frame relies on.
- **Methodological-stance critique:** [Reflections on Qualitative Research](transformer-circuits.md) (2024-03-08) — Olah & Jermyn argue even the *"features"* abstraction itself is contested.
- **Applications:** [Using dictionary learning features as classifiers](features-as-classifiers.md), [Evaluating feature steering](evaluating-feature-steering.md), [Auditing language models for hidden objectives](auditing-hidden-objectives.md).
