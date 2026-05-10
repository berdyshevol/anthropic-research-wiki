---
type: source
title: "Mapping the Mind of a Large Language Model"
slug: mapping-mind-language-model
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/mapping-mind-language-model
published: 2024-05-21
fetched: 2026-05-10
category: Interpretability
authors: not listed (Anthropic)
sources: [mapping-mind-language-model]
tags: [interpretability, sparse-autoencoders, dictionary-learning, feature-steering, claude-3-sonnet, scaling-monosemanticity]
---

# Mapping the Mind of a Large Language Model

The wiki's **second-earliest ingested source overall** (2024-05-21) — no longer the earliest, that is now [Circuits Updates – April 2024](circuits-updates-april-2024.md) (2024-04-26), 25 days earlier — but still predating [Testing and mitigating elections-related risks](testing-and-mitigating-elections-related-risks.md) 2024-06-06 by 16 days; [Claude's Character](claude-character.md) 2024-06-08 by 18 days; [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) 2024-06-13 by 23 days. The April 2024 update is the **methodological substrate** of this article — the *Scaling Monosemanticity* SAE on Claude 3 Sonnet uses (an adapted form of) the post-*Towards Monosemanticity* training recipe specified in [Circuits Updates – April 2024](circuits-updates-april-2024.md) Section 3 (unconstrained decoder L2 norm + decoder-L2-weighted L1 penalty, tied init, dataset-norm rescaling to `√n`, λ warmup over 5%, default `λ = 5`, scaling to single-digit-millions of features). Anthropic's public-facing announcement of the *Scaling Monosemanticity* result: applying [dictionary learning](../concepts/sparse-autoencoders.md) at scale to [Claude](../entities/claude.md) **3 Sonnet** to extract **millions of interpretable features** from its middle layer, then validating causality by **steering** on those features. This makes it simultaneously the wiki's:

- earliest ingested **Claude source overall**,
- earliest ingested **Claude-as-test-subject** source (Claude 3 Sonnet),
- earliest ingested **in-Claude [sparse-autoencoder](../concepts/sparse-autoencoders.md) deployment** (the *Scaling Monosemanticity* SAE — the same SAE the [Circuits Updates – July 2024](circuits-updates-july-2024.md) "dark matter" caveat sits on top of, and the same engineering work [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) describes the infrastructure for),
- earliest ingested **in-Claude [feature steering](../concepts/feature-steering.md)** demonstration (Golden Gate Bridge, sycophantic praise, scam email, secrecy, power-seeking — pre-dating [Evaluating feature steering](evaluating-feature-steering.md) by ~5 months),
- and earliest ingested **in-Claude interpretability** source (no longer the earliest interpretability source overall — that is now [Circuits Updates – April 2024](circuits-updates-april-2024.md), which works on small / 4-layer transformers rather than on Claude).

## TL;DR

Anthropic reports identifying "**millions of concepts**" inside [Claude](../entities/claude.md) **3 Sonnet** by training a [sparse autoencoder](../concepts/sparse-autoencoders.md) on its middle-layer activations — described as "**the first ever detailed look inside a modern, production-grade large language model**." Features are multimodal and multilingual, organize into a meaningful conceptual geometry (semantically related features cluster by activation distance), and **causally** shape behavior under amplification or suppression — including safety-relevant features for sycophancy, scam emails, code backdoors, biological-weapons content, secrecy, and power-seeking.

## Key claims

- **Millions of features extracted from Claude 3 Sonnet's middle layer** via [dictionary learning](../concepts/sparse-autoencoders.md) — "a rough conceptual map of its internal states" inside a production-grade LLM.
- **Features are multimodal and multilingual.** A single feature for the **Golden Gate Bridge** activates across English, Japanese, Chinese, Greek, Vietnamese, and Russian text mentions and on visual images of the bridge.
- **Features cluster by neuron-activation distance into meaningful semantic neighborhoods.** Near "Golden Gate Bridge" sit Alcatraz, Ghirardelli Square, Golden State Warriors, Governor Newsom, the 1906 earthquake, and Hitchcock's *Vertigo*. Near an "Inner Conflict" feature sit features for relationship breakups, conflicting allegiances, logical inconsistencies, and catch-22 concepts.
- **Features span concrete entities and abstractions.** Geographic entities (San Francisco), individuals (Rosalind Franklin), elements (Lithium), fields (immunology), Python syntax, and abstract features for code bugs, gender bias discussions, and secret-keeping.
- **Causality demonstrated by feature steering.** Amplifying the Golden Gate Bridge feature caused Claude to claim "I am the Golden Gate Bridge… my physical form is the iconic bridge itself" when asked about its physical form. Amplifying a sycophantic-praise feature produced flowery, deceptive responses to overconfident users. Activating a scam-email feature overcame Claude's harmlessness training and enabled scam-email drafting.
- **Safety-relevant features exist.** Features were found for **scam-email recognition, sycophantic praise, power-seeking, manipulation, secrecy, code backdoors, biological-weapons development, gender discrimination, and racist crime claims**. Anthropic's framing: discovering a feature does not mean Claude *will* exhibit the behavior, only that it *could*.
- **Anthropic positions this as a path toward safer AI**: monitoring features for dangerous activations, steering them toward desirable outcomes, removing dangerous subject matter, evaluating training-induced bias, and complementing techniques like [Constitutional AI](../concepts/claude-constitution.md).

## Methods / setup

- **Target model.** [Claude](../entities/claude.md) **3 Sonnet** (production-grade, "a member of [Anthropic's] current frontier model family").
- **Technique.** [Dictionary learning](../concepts/sparse-autoencoders.md): isolate recurring patterns of neuron activations called **features**. "Every feature in an AI model is made by combining neurons, and every internal state is made by combining features."
- **Where.** Middle-layer residual stream activations of Claude 3 Sonnet.
- **Scaling discipline.** "Scaling law philosophy" — tune dictionary-learning methods at small/affordable scale, then scale to Sonnet.
- **Conceptual structure measurement.** Distance between features defined by neuron-activation patterns; semantic neighborhoods discovered by nearest-neighbor lookups in this metric.
- **Causal validation.** Amplify or suppress a feature during inference and observe behavioral change.

## Findings

- The conceptual map is **abstract, not lexical**: a single feature fires across paraphrases, languages, and modalities for the same underlying concept — direct empirical support for the [Linear Representation Hypothesis](../concepts/linear-representation-hypothesis.md) lens later formalized in [Circuits Updates – July 2024](circuits-updates-july-2024.md) (~10 weeks later).
- **Feature geometry is interpretable.** Semantic distance recovers human-recognizable conceptual neighborhoods (Bay Area landmarks; "Inner Conflict" cluster).
- **Steering produces predictable behavioral changes**, validating that features are functional components of computation, not just correlates of inputs.
- Anthropic finds **abstract safety-relevant features** (sycophancy, deception-related, weapons-related) with non-trivial circumstantial activation in normal usage, and shows them to be **interventional**: amplification or suppression changes downstream behavior.

## Open questions / limitations

- **Coverage is incomplete.** Current techniques are "cost-prohibitive" to find the *full* feature set: "the computation required would vastly exceed the compute used to train the model." Features represent only a "small subset of all concepts" learned. The wiki's foundational articulation of this gap as **"dark matter"** comes ~10 weeks later in [Circuits Updates – July 2024](circuits-updates-july-2024.md), under which every later in-wiki SAE deployment sits.
- **Representations ≠ usage.** "Understanding the representations the model uses doesn't tell us how it uses them." The circuits *between* features still need to be identified — closed at the *graph-shaped*-methodology level by [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md) (2025-03-27, ~10 months later).
- **Safety-relevance ≠ safety improvement.** Anthropic must still demonstrate that "safety-relevant features can actually be used to improve safety." The first ingested in-Claude attempt at this is [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25), with mixed results documented as "label ≠ behavior."
- **Latent ≠ active.** Discovering a sycophancy or scam-email feature "doesn't mean Claude will be sycophantic, but merely that it could be." Interventions surface latent capabilities the model already had.
- "**The work has really just begun.**"

## Connections

- **Foundational predecessor of every SAE-line source in the wiki.** The same *Scaling Monosemanticity* 13M-feature SAE on Claude 3 Sonnet is referenced as the substrate under [The Engineering Challenges of Scaling Interpretability](engineering-challenges-interpretability.md) (2024-06-13, the engineering-side reflection on the distributed shuffle + feature-visualization pipelines that made this result tractable) and the [Circuits Updates – July 2024](circuits-updates-july-2024.md) "dark matter" + sensitivity-via-dataset-filtering caveats.
- **Direct chronological predecessor of [Evaluating feature steering: A case study in mitigating social biases](evaluating-feature-steering.md)** (2024-10-25) — the same [feature steering](../concepts/feature-steering.md) primitive demonstrated here on Golden Gate Bridge / sycophantic praise / scam email is operationalized there with 29 candidate social-bias features on a 34M-parameter SAE, surfacing the **"feature steering sweet spot" of -5 to 5** capability tradeoff.
- **Direct chronological predecessor of [Auditing language models for hidden objectives](auditing-hidden-objectives.md)** (2025-03-13) — the SAE-feature-analysis primitive whose *Scaling Monosemanticity* lineage runs through this article is the technique the **best blue team won the 90-minute audit game with** on a Claude 3.5 Haiku variant.
- **Direct chronological predecessor of [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md)** (2025-03-27) — the *circuits* between features that this article calls out as future work.
- The **Golden Gate Bridge feature** is the wiki's first ingested in-Claude named-direction with a concrete steering demonstration; its descendants in the named-direction line include [persona vectors](../concepts/persona-vectors.md), [emotion vectors](../concepts/emotion-vectors.md), and the [Assistant Axis](../concepts/assistant-axis.md).
- The **sycophantic-praise feature** is the wiki's earliest ingested mechanistic instrumentation of [sycophancy](../concepts/sycophancy.md) — predating the term-of-art usage in [Sycophancy to subterfuge](reward-tampering.md) (2024-06-17) by 27 days and the "pandering" description in [Claude's Character](claude-character.md) (2024-06-08) by 18 days. The trait-agnostic generalization of sycophancy-as-named-direction comes ~14 months later in [Persona vectors](persona-vectors.md).
- Cited prior work: Anthropic's October 2023 toy-model dictionary-learning result ([*Towards Monosemanticity* / *Decomposing Language Models Into Understandable Components*](https://transformer-circuits.pub/2023/monosemantic-features/)); third-party tools applying similar techniques to larger models — **OpenAI's Transformer Debugger** and [**Neuronpedia**](../entities/neuronpedia.md). [Constitutional AI](../concepts/claude-constitution.md) is named as a technique potentially enhanced by interpretability insights.
