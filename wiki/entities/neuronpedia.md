---
type: entity
title: Neuronpedia
slug: neuronpedia
created: 2026-05-10
updated: 2026-05-10
sources: [mapping-mind-language-model, open-source-circuit-tracing, assistant-axis]
tags: [interpretability, third-party, hosting, decode-research]
---

# Neuronpedia

Independent third-party platform — operated under **Decode Research** (Johnny Lin, lead) — that hosts interactive interpretability artifacts for open-weight models. The recurring third-party home for [Anthropic Fellows Program](anthropic-fellow-program.md) [interpretability](../topics/interpretability.md) work in the wiki.

## What we know

- **Hosts the launch interface for [circuit tracing](../concepts/circuit-tracing.md).** The interactive [attribution-graph](../concepts/circuit-tracing.md) frontend for the `safety-research/circuit-tracer` library is hosted at `neuronpedia.org/gemma-2-2b/graph` ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Hosts the Research Demo for the [Assistant Axis](../concepts/assistant-axis.md).** The interactive demo for visualizing Assistant Axis activations during conversations across Gemma 2 27B, Qwen 3 32B, and Llama 3.3 70B is hosted on Neuronpedia, named alongside the **MATS program** and the [Anthropic Fellows Program](anthropic-fellow-program.md) as a collaborator on the work ([assistant-axis](../sources/assistant-axis.md)).
- **Decode Research personnel.** The [circuit-tracing release](../sources/open-source-circuit-tracing.md) names **Johnny Lin** (Neuronpedia lead) and **Curt Tigges** (Decode Research science lead/director) as collaborators on the release ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)).
- **Earliest ingested mention.** [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md) (2024-05-21, Anthropic — public-facing announcement of *Scaling Monosemanticity*) is now the wiki's **earliest ingested source naming Neuronpedia**, citing it alongside OpenAI's **Transformer Debugger** as a third-party effort applying [dictionary learning](../concepts/sparse-autoencoders.md)-style techniques to larger models. This predates the Neuronpedia-hosted *circuit-tracer* release ([open-source-circuit-tracing](../sources/open-source-circuit-tracing.md)) by ~one year ([mapping-mind-language-model](../sources/mapping-mind-language-model.md)).

## Sources

- [Mapping the Mind of a Large Language Model](../sources/mapping-mind-language-model.md) — 2024-05-21 — wiki's earliest ingested mention of Neuronpedia; named alongside OpenAI's Transformer Debugger as a third-party effort applying dictionary-learning-style techniques to larger models.
- [Open-sourcing circuit tracing tools](../sources/open-source-circuit-tracing.md) — 2025-05-29 — hosts the interactive attribution-graph frontend for the open-source circuit-tracer library.
- [The assistant axis: situating and stabilizing the character of large language models](../sources/assistant-axis.md) — 2026-01-19 — hosts the Research Demo for visualizing Assistant Axis activations during multi-turn conversations.

## Related

- Concept: [Circuit tracing / Attribution graphs](../concepts/circuit-tracing.md)
- Concept: [Assistant Axis](../concepts/assistant-axis.md)
- Entity: [Anthropic Fellow Program](anthropic-fellow-program.md)
- Topic: [Interpretability](../topics/interpretability.md)
