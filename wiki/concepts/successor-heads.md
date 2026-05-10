---
type: concept
title: Successor heads
slug: successor-heads
created: 2026-05-10
updated: 2026-05-10
sources: [circuits-updates-sept-2024]
tags: [interpretability, attention-heads, mechanistic-interpretability]
---

# Successor heads

Attention heads inside a transformer that implement **ordinal succession** — mapping a member of an ordinal sequence to its successor across many sequence types: 2 → 3, Wednesday → Thursday, G → H ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md)). Originally identified in Gould et al. (2023); replicated and extended on a Claude-team-trained 18-layer transformer in the Anthropic interpretability team's [Circuits Updates – September 2024](../sources/circuits-updates-sept-2024.md).

## What we know

- **A small number of heads carry succession.** On the 18-layer model studied, the top-scoring head correctly maps approximately **80%** of single-token ordinal members to their successors, indicating succession is concentrated rather than diffuse ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md)).
- **Cross-sequence generalization.** The same heads handle numerals, alphabetic letters, weekday names, and month names — i.e., succession is implemented as an abstract operation, not separately per-list ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md)).
- **OV-circuit structure.** The Output–Value (OV) circuit of the top successor head displays:
  - A strong **super-diagonal** component (next-element mapping).
  - **Block structure** across equivalent ordinal-token spellings (e.g., "1" mapped to both "2" and "two") — succession respects spelling-equivalence classes.
  - **Systematic suppression of earlier tokens** (lower diagonals are negative) — interpretable as a "don't go backwards" signal layered onto the next-element map ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md)).
- **Multi-method identification.** Four complementary methods locate the same heads, including a novel method based on **Independent Component Analysis (ICA)**. Method-agreement is offered as the evidence that the head set is real ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md)).

## Status

The result is preliminary and explicitly framed as "thoughts shared at a lab meeting" rather than a mature paper. It is reported on a single 18-layer transformer; no claim is made about whether the same head decomposition holds in much larger or frontier models ([circuits-updates-sept-2024](../sources/circuits-updates-sept-2024.md)).

## Relation to other interpretability artifacts in this wiki

- **Substrate.** Successor heads are an **attention-head-level** mechanistic motif — the only ingested instance of head-level analysis in the wiki. Most ingested interpretability work uses **features** (SAE features, persona vectors, emotion vectors, the [Assistant Axis](assistant-axis.md), transcoder features feeding attribution graphs) as the unit of analysis. The later [circuit tracing / attribution graphs](circuit-tracing.md) methodology ([tracing-thoughts-language-model](../sources/tracing-thoughts-language-model.md), 2025-03-27) consumes both feature-level and head-level units as graph nodes.
- **OV circuit as analysis target.** The OV-circuit-materialization technique used here is the same primitive — an attention head's effective input→output map — that the broader Transformer Circuits Thread program treats as a building block for circuit-level interpretability.
- **Replication, not novelty of motif.** The motif itself comes from Gould et al. (2023); the contribution here is methodological (four-method identification including ICA) and infrastructural (replication on Anthropic-internal training).

## Sources

- [Circuits Updates – September 2024](../sources/circuits-updates-sept-2024.md) — 2024-10-01 — Anthropic interpretability team (Emmanuel Ameisen, Joshua Batson; edited by Jack Lindsey); replicates Gould et al. (2023) successor-heads finding on an 18-layer transformer using four complementary identification methods (including ICA); top head ~80% correct successor mapping; OV-circuit super-diagonal + block structure across equivalent spellings + lower-diagonal suppression of earlier tokens.

## Related

- Concept: [Sparse autoencoders](sparse-autoencoders.md) — the SAE oversampling note in the same Sept 2024 update is the methodological predecessor of [features-as-classifiers](../sources/features-as-classifiers.md)' synthetic-biology data oversampling pipeline.
- Concept: [Circuit tracing / Attribution graphs](circuit-tracing.md) — graph-shaped successor methodology that consumes both feature- and head-level units.
- Topic: [Interpretability](../topics/interpretability.md)
