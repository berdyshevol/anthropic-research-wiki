---
type: concept
title: Circuit tracing / Attribution graphs
slug: circuit-tracing
created: 2026-05-10
updated: 2026-05-10
sources: [open-source-circuit-tracing]
tags: [interpretability, attribution-graphs, transcoders, mechanistic-interpretability]
---

# Circuit tracing / Attribution graphs

An [interpretability](../topics/interpretability.md) methodology that produces **attribution graphs** — graphs whose nodes are features (units of an interpretable decomposition of model activations, e.g. transcoder features) and whose edges are the contributions those features make to subsequent features and ultimately to a particular model output. The graph is meant to "partially reveal the steps a model took internally to decide on a particular output" ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).

## What we know

- **Output is a graph, not a direction.** Where the [persona-vectors](persona-vectors.md), [emotion-vectors](emotion-vectors.md), [Assistant Axis](assistant-axis.md), and [model-diffing](model-diffing.md) lines of work each name a single direction in activation space, circuit tracing produces a **multi-node, multi-edge structural artifact** showing the chain of features the model used to arrive at a specific output ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Built on transcoders.** The launch open-source toolchain (`safety-research/circuit-tracer`) is built on **transcoders trained via Google DeepMind's GemmaScope project**, not on Anthropic-internal sparse-autoencoder dictionaries — the choice of decomposition that defines what counts as a feature node in the graph ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Causal validation is in-tool.** The library exposes feature-value modification (intervention): once a candidate feature appears in a graph, the analyst can suppress or amplify its value during generation to test whether the behavior depends on it. This is the same **steering-as-validation** primitive used across the named-direction interpretability methods, applied at the level of individual graph nodes ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Coverage at release.** Models supported: **Gemma-2-2b** and **Llama-3.2-1b**. Demonstrations include multi-step reasoning analysis and multilingual representation studies. Hosted interactive frontend at `neuronpedia.org/gemma-2-2b/graph` via [Neuronpedia](../entities/neuronpedia.md) ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Partial, not complete.** The article is explicit that attribution graphs "*partially*" reveal internal reasoning. The graph is an interpretability lens — useful for hypothesis generation and causal tests of specific candidates — not a complete account of computation ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).

## Relation to other interpretability methods in this wiki

- **Named directions vs. graphs.** [Persona vectors](persona-vectors.md), [emotion vectors](emotion-vectors.md), [Assistant Axis](assistant-axis.md), and the [Dedicated Feature Crosscoder](model-diffing.md) all locate a *direction* in activation space and validate it by steering. Circuit tracing instead exposes the *connections* between features used for a particular output — a complementary structural lens on the same interpretability goal of translating internals into something human-readable ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Verbalization vs. structure.** [Natural Language Autoencoders](natural-language-autoencoders.md) translate an activation directly into free text. Circuit tracing keeps the artifact graph-shaped and feature-named, declining the round-trip to natural language ([natural-language-autoencoders](../sources/natural-language-autoencoders.md), [open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Self-report vs. third-party trace.** The [introspection](introspection.md) probe asks the model whether it noticed an injected concept; circuit tracing asks the analyst what features participated in producing a given output. Both can disagree with the verbal output a model produces under normal conditions — a recurring lesson across interpretability work in this wiki ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md), [introspection](../sources/introspection.md)).

## Sources

- [Open-sourcing circuit tracing tools](../sources/open-source-circuit-tracing.md) — 2025-05-29 — release of the `safety-research/circuit-tracer` library and Neuronpedia interface for Gemma-2-2b and Llama-3.2-1b; built on GemmaScope transcoders.

## Related

- Concept: [Persona vectors](persona-vectors.md)
- Concept: [Emotion vectors](emotion-vectors.md)
- Concept: [Assistant Axis](assistant-axis.md)
- Concept: [Model diffing](model-diffing.md)
- Concept: [Natural language autoencoders](natural-language-autoencoders.md)
- Concept: [Introspection](introspection.md)
- Entity: [Anthropic Fellow Program](../entities/anthropic-fellow-program.md)
- Entity: [Neuronpedia](../entities/neuronpedia.md)
- Topic: [Interpretability](../topics/interpretability.md)
