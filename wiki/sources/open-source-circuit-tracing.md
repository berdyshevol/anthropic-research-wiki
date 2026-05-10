---
type: source
title: Open-sourcing circuit tracing tools
slug: open-source-circuit-tracing
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/open-source-circuit-tracing
published: 2025-05-29
category: Interpretability
authors: Michael Hanna, Mateusz Piotrowski (Anthropic Fellows Program); mentored by Emmanuel Ameisen and Jack Lindsey; collaboration with Decode Research (Johnny Lin, Curt Tigges)
sources: [open-source-circuit-tracing]
tags: [interpretability, circuit-tracing, attribution-graphs, transcoders, open-source, neuronpedia]
---

# Open-sourcing circuit tracing tools

## TL;DR

[Anthropic Fellows Program](../entities/anthropic-fellow-program.md) work — in collaboration with **Decode Research** — that releases an open-source library for generating and analyzing **[attribution graphs](../concepts/circuit-tracing.md)** on popular open-weight models, plus an interactive frontend hosted by [Neuronpedia](../entities/neuronpedia.md). The library, `safety-research/circuit-tracer`, lets researchers trace the internal reasoning steps a model took to produce a particular output, annotate the resulting graph, and modify feature values to causally test hypotheses. Attribution graphs only **partially** reveal model internals; the article frames the release as lowering the barrier to community-led interpretability research because "AI understanding lags far behind the progress we're making in AI capabilities" ([open-source-circuit-tracing](open-source-circuit-tracing.md)).

## Key claims

- **Attribution graphs partially reveal internal reasoning steps.** They surface which features, in which layer, contributed how much to a particular model output — a structural artifact, not ground truth about computation ([open-source-circuit-tracing](open-source-circuit-tracing.md)).
- **AI understanding lags AI capability.** Anthropic's stated motivation for open-sourcing the tools: lower the barrier to community-led [interpretability](../topics/interpretability.md) research ([open-source-circuit-tracing](open-source-circuit-tracing.md)).
- **The library targets popular open-weight models.** Specifically Gemma-2-2b and Llama-3.2-1b at launch, built on transcoders trained via Google DeepMind's GemmaScope project ([open-source-circuit-tracing](open-source-circuit-tracing.md)).

## Methods / setup

- **Library:** `safety-research/circuit-tracer` — generates [attribution graphs](../concepts/circuit-tracing.md) by tracing feature contributions across the network. Supports interactive visualization, annotation, and feature-value modification (intervention) for hypothesis testing.
- **Models supported at launch:** Gemma-2-2b, Llama-3.2-1b.
- **Underlying decomposition:** built on **transcoders** trained via Google DeepMind's **GemmaScope** project rather than Anthropic-internal sparse-autoencoder dictionaries.
- **Frontend:** interactive [Neuronpedia](../entities/neuronpedia.md) interface at `neuronpedia.org/gemma-2-2b/graph` lets researchers explore generated graphs without local infrastructure.

## Findings / demonstrations

The release demonstrates the toolchain on:

- **Multi-step reasoning** in Gemma-2-2b and Llama-3.2-1b.
- **Multilingual representation** studies.
- An accompanying demo notebook with worked examples and analyses ([open-source-circuit-tracing](open-source-circuit-tracing.md)).

## Open questions / limitations

- Attribution graphs are described as only **partially** revealing model internals — they are an interpretability lens, not a ground-truth account of computation ([open-source-circuit-tracing](open-source-circuit-tracing.md)).
- Initial coverage is limited to small open-weight models (Gemma-2-2b, Llama-3.2-1b); scaling to frontier models is not addressed in the announcement.
- Methodology is research-stage; user experience and downstream analyses depend on community contributions.

## Connections

- **Foundational predecessor.** The circuit-tracing methodology builds on [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md) (2025-03-27) — the *founding* article that introduced circuit tracing on Claude with seven case studies (multilingual, planning ahead, mental arithmetic, unfaithful reasoning, hallucinations, multi-step reasoning, jailbreak coherence-vs-safety conflict) and two companion papers on transformer-circuits.pub. This release open-sources the methodology two months later for the open-weight Gemma-2-2b and Llama-3.2-1b. Both the founding article and this release share the explicit "*partial*-not-complete" caveat verbatim ([tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Anthropic Fellows Program track record.** This is the program's earliest ingested **circuit-tracing** contribution. Prior Fellows interpretability outputs ingested in the wiki — [Persona vectors](persona-vectors.md), [The Assistant Axis](assistant-axis.md), and the [Dedicated Feature Crosscoder](diff-tool.md) — operate at the level of **named directions** in activation space; circuit tracing operates at the level of **graphs of features and their connections**. The two methodologies are complementary lenses on the same underlying [interpretability](../topics/interpretability.md) goal of translating internals into something human-readable ([open-source-circuit-tracing](open-source-circuit-tracing.md), [persona-vectors](persona-vectors.md), [assistant-axis](assistant-axis.md), [diff-tool](diff-tool.md)).
- **Neuronpedia as the recurring host.** [Neuronpedia](../entities/neuronpedia.md) also hosts the interactive Research Demo for the [Assistant Axis](assistant-axis.md) work — its second ingested mention as the de facto third-party home for Anthropic-Fellows interpretability artifacts ([assistant-axis](assistant-axis.md), [open-source-circuit-tracing](open-source-circuit-tracing.md)).
- **Open-weight focus mirrors the DFC.** Like [the diff tool](diff-tool.md), the launch deliberately targets open-weight, smaller models rather than frontier Anthropic models — a recurring pattern in Fellows-program interpretability releases that lowers the barrier to community contribution while sidestepping the pre-deployment-review constraints attached to frontier-model internals ([diff-tool](diff-tool.md), [open-source-circuit-tracing](open-source-circuit-tracing.md)).
