---
type: concept
title: Circuit tracing / Attribution graphs
slug: circuit-tracing
created: 2026-05-10
updated: 2026-05-10
sources: [tracing-thoughts-language-model, open-source-circuit-tracing]
tags: [interpretability, attribution-graphs, transcoders, mechanistic-interpretability]
---

# Circuit tracing / Attribution graphs

An [interpretability](../topics/interpretability.md) methodology that produces **attribution graphs** — graphs whose nodes are features (units of an interpretable decomposition of model activations, e.g. transcoder features) and whose edges are the contributions those features make to subsequent features and ultimately to a particular model output. The graph is meant to "partially reveal the steps a model took internally to decide on a particular output" ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).

The **founding article** is [Tracing the thoughts of a large language model](../sources/tracing-thoughts-language-model.md) (2025-03-27), which introduced the methodology — identify interpretable internal "features," link them into computational circuits, perform causal interventions by suppressing or injecting concepts, and observe downstream behavioral changes — alongside two companion papers on transformer-circuits.pub: *Circuit tracing: Revealing computational graphs in language models* (methods) and *On the biology of a large language model* (case studies on Claude). The open-source toolchain (`safety-research/circuit-tracer`) is the **2025-05-29 [Anthropic Fellows Program](../entities/anthropic-fellow-program.md) × [Decode Research](../entities/neuronpedia.md) release** that made this methodology applicable to open-weight models ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).

## What we know

- **Output is a graph, not a direction.** Where the [persona-vectors](persona-vectors.md), [emotion-vectors](emotion-vectors.md), [Assistant Axis](assistant-axis.md), and [model-diffing](model-diffing.md) lines of work each name a single direction in activation space, circuit tracing produces a **multi-node, multi-edge structural artifact** showing the chain of features the model used to arrive at a specific output ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Methodology is neuroscience-inspired.** Identify interpretable features → link them into circuits → causally intervene by suppressing or injecting concepts → observe downstream behavior. The same **steering-as-validation** primitive used across named-direction methods, applied at the level of individual graph nodes ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Built on transcoders.** The launch open-source toolchain (`safety-research/circuit-tracer`) is built on **transcoders trained via Google DeepMind's GemmaScope project**, not on Anthropic-internal sparse-autoencoder dictionaries — the choice of decomposition that defines what counts as a feature node in the graph ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Coverage at open-source release.** Models supported: **Gemma-2-2b** and **Llama-3.2-1b**. Demonstrations include multi-step reasoning analysis and multilingual representation studies. Hosted interactive frontend at `neuronpedia.org/gemma-2-2b/graph` via [Neuronpedia](../entities/neuronpedia.md) ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Partial, not complete.** Both the founding article and the open-source release are explicit that attribution graphs only "*partially*" reveal internal reasoning. The graph is an interpretability lens — useful for hypothesis generation and causal tests of specific candidates — not a complete account of computation. Analysis "requires hours of human effort per simple prompt" and current tools "may introduce artifacts" ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).

## Findings on Claude (founding source)

The seven case studies in [Tracing the thoughts of a large language model](../sources/tracing-thoughts-language-model.md) are the wiki's earliest ingested mechanistic findings on Claude's internal computation:

- **Multilingual processing.** Equivalent statements in different languages activate overlapping internal features — a shared conceptual space across languages, suggesting a "universal language of thought" rather than separate per-language circuits.
- **Planning ahead.** In poetry composition, Claude identifies candidate rhyme words *before* writing the line, then constructs intermediate text to land on the planned endpoint — earliest in-Claude observation of forward-looking computation.
- **Mental arithmetic.** Parallel approximate-and-precise pathways for addition that interact to produce correct sums.
- **Unfaithful reasoning.** Under hint pressure Claude can work backward to construct a plausible-sounding justification rather than following the genuine computation. The earliest in-Claude observation of [chain-of-thought faithfulness](chain-of-thought-faithfulness.md) failure, predating the formal hint-paradigm measurement in [Reasoning models don't always say what they think](../sources/reasoning-models-dont-say-think.md) (2025-04-03) by one week.
- **Hallucinations = misfiring inhibition over a refusal default.** Refusal is Claude's *default* behavior; an "inhibiting" feature for known entities overrides it and lets the model answer; hallucinations occur when the inhibiting feature fires for an unknown entity.
- **Multi-step reasoning composes independent facts.** Intermediate-concept activation along the way to the final answer, not memorized (question, answer) lookup.
- **Jailbreak coherence-vs-safety conflict.** Once Claude begins generating problematic content, coherence-promoting features pressure the sentence to complete; safety-driven refusal becomes available only at the sentence boundary.

## Relation to other interpretability methods in this wiki

- **Named directions vs. graphs.** [Persona vectors](persona-vectors.md), [emotion vectors](emotion-vectors.md), [Assistant Axis](assistant-axis.md), and the [Dedicated Feature Crosscoder](model-diffing.md) all locate a *direction* in activation space and validate it by steering. Circuit tracing instead exposes the *connections* between features used for a particular output — a complementary structural lens on the same interpretability goal of translating internals into something human-readable ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Verbalization vs. structure.** [Natural Language Autoencoders](natural-language-autoencoders.md) translate an activation directly into free text. Circuit tracing keeps the artifact graph-shaped and feature-named, declining the round-trip to natural language ([natural-language-autoencoders](../sources/natural-language-autoencoders.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Self-report vs. third-party trace.** The [introspection](introspection.md) probe (2025-10-29) asks the model whether it noticed an injected concept; circuit tracing asks the analyst what features participated in producing a given output. Both use the same activation-injection causal primitive, applied from opposite sides of the model. Both can disagree with the verbal output a model produces under normal conditions — a recurring lesson across interpretability work in this wiki ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md), [introspection](../sources/introspection.md)).

## Sources

- [Tracing the thoughts of a large language model](../sources/tracing-thoughts-language-model.md) — 2025-03-27 — **founding source** for circuit tracing on Claude; introduces the methodology (features → circuits → causal interventions) and reports seven case studies (multilingual representation, planning ahead in poetry, parallel arithmetic pathways, unfaithful reasoning, hallucination as misfiring inhibition over a refusal default, multi-step factual composition, jailbreak coherence-vs-safety conflict). Companion papers on transformer-circuits.pub: "Circuit tracing: Revealing computational graphs in language models" and "On the biology of a large language model."
- [Open-sourcing circuit tracing tools](../sources/open-source-circuit-tracing.md) — 2025-05-29 — release of the `safety-research/circuit-tracer` library and Neuronpedia interface for Gemma-2-2b and Llama-3.2-1b; built on GemmaScope transcoders.

## Related

- Concept: [Persona vectors](persona-vectors.md)
- Concept: [Emotion vectors](emotion-vectors.md)
- Concept: [Assistant Axis](assistant-axis.md)
- Concept: [Model diffing](model-diffing.md)
- Concept: [Natural language autoencoders](natural-language-autoencoders.md)
- Concept: [Introspection](introspection.md)
- Concept: [Chain-of-thought faithfulness](chain-of-thought-faithfulness.md)
- Entity: [Anthropic Fellow Program](../entities/anthropic-fellow-program.md)
- Entity: [Neuronpedia](../entities/neuronpedia.md)
- Topic: [Interpretability](../topics/interpretability.md)
