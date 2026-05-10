---
type: source
title: "Circuits Updates – September 2024"
slug: circuits-updates-sept-2024
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/circuits-updates-sept-2024
published: 2024-10-01
fetched: 2026-05-10
category: Interpretability
authors: Emmanuel Ameisen, Joshua Batson (Investigating Successor Heads); edited by Jack Lindsey; SAE-oversampling note authors not listed
sources: [circuits-updates-sept-2024]
tags: [interpretability, sparse-autoencoders, attention-heads, successor-heads, transformer-circuits-thread]
---

# Circuits Updates – September 2024

> The Anthropic landing page is a stub pointing to the Transformer Circuits Thread post (https://transformer-circuits.pub/2024/september-update/index.html) where the substantive content lives. The framing is explicit: "treat these results like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper."

A two-section update from the Anthropic interpretability team. The first section ("Investigating Successor Heads") replicates and extends a previously published mechanistic-interpretability finding on a Claude-team-trained 18-layer transformer. The second section ("Oversampling a Topic in the SAE Training Set Results in More Detailed Features Related to that Topic") is a one-paragraph methodological note about how data-distribution choices affect the granularity of [SAE](../concepts/sparse-autoencoders.md) features.

With this paper the wiki gains its **new earliest ingested source overall** (2024-10-01), predating the prior earliest anchor — [Using dictionary learning features as classifiers](features-as-classifiers.md) (2024-10-16) — by 15 days, and the prior earliest in-Claude-line interpretability anchor [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25) by 24 days. It is also the **source of the SAE-training-data oversampling methodology** that [features-as-classifiers](features-as-classifiers.md) cites by name ("methodology referenced as the Anthropic Circuits Updates September Update") for its bioweapon-prompt classifier ([features-as-classifiers](features-as-classifiers.md)).

## TL;DR

The Anthropic interpretability team publishes two preliminary results. (1) **Investigating Successor Heads:** four complementary methods — including a novel ICA-based one — identify ordinal-succession attention heads in an 18-layer transformer, replicating Gould et al. (2023) on Anthropic-internal infrastructure. The top-scoring head correctly maps ~80% of ordinal tokens to their successors and exhibits a strong super-diagonal OV-circuit structure, plus a block structure across equivalent tokens and a "don't go backwards" suppression of earlier tokens. (2) **SAE oversampling:** oversampling a topic in the SAE training set produces more detailed, granular features related to that topic — the methodological lever the [features-as-classifiers](features-as-classifiers.md) classifier pipeline inherits 15 days later for synthetic-biology data ([circuits-updates-sept-2024](circuits-updates-sept-2024.md), [features-as-classifiers](features-as-classifiers.md)).

## Key claims

- **Successor heads exist on the Anthropic-trained 18-layer transformer.** A small number of heads implement ordinal succession across multiple sequence types (numerals, alphabetic letters, weekday names, month names — all single-token); the top-scoring head maps ~80% of ordinal tokens to their successors ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **The OV circuit of the top successor head has interpretable structure.** A strong super-diagonal component (next-element mapping), block structure across equivalent ordinal-token spellings (e.g., "1" → both "2" and "two"), and systematic suppression of earlier tokens (lower diagonals are negative) ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **Four complementary methods identify the same heads.** Including a novel ICA-based identification method; consistency across methods is offered as evidence the head set is real rather than an artifact of any single approach ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **Oversampling a topic in SAE training yields more granular features for that topic.** Stated as a one-paragraph result; not quantified in the post but adopted as a load-bearing pipeline choice in downstream Anthropic work ([circuits-updates-sept-2024](circuits-updates-sept-2024.md), [features-as-classifiers](features-as-classifiers.md)).

## Methods / setup

- **Base model.** An Anthropic-trained 18-layer transformer — the **same model** later used as the base for [features-as-classifiers](features-as-classifiers.md) bioweapon-prompt classification work; that paper cites this update by name as the source of its SAE training methodology ([features-as-classifiers](features-as-classifiers.md)).
- **Data for successor-head analysis.** Single-token ordinal-sequence members (numerals, alphabetic letters, weekday names, month names); residual-stream representations captured after the first MLP layer.
- **Identification methods (successor heads).** Four complementary methods including an **Independent Component Analysis (ICA)**-based method introduced here; weight-inspection method materializes the **Output–Value (OV) circuit** of each head as an n_ordinal × n_ordinal matrix and scores heads by the fraction of ordinals mapped to their correct successors.
- **SAE training-set composition (oversampling note).** No explicit base distribution or oversampling factor reported in the post; result is qualitative.

## Findings

- **Top-scoring successor head:** ~80% correct successor mapping; strong super-diagonal OV component; block structure across equivalent spellings; lower-diagonal suppression of earlier tokens ("don't go backwards" effect) ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **Successor heads as a recurring mechanistic motif** across model scales — the finding is consistent with the Gould et al. (2023) result on a different model and is the wiki's first ingested in-Anthropic-team replication of an external mechanistic-interpretability finding.
- **Oversampling shifts SAE feature granularity** in the direction of the oversampled topic — qualitatively reported, productionized as a synthetic-biology oversampling step in [features-as-classifiers](features-as-classifiers.md) 15 days later.

## Open questions / limitations

- **Status disclaimer.** The team is explicit the results are "thoughts shared at a lab meeting" — preliminary work-in-progress rather than mature results. Some items in the post are flagged as "minor points we wish to share, since we're unlikely to ever write a paper about them" ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **Scale.** Successor-head analysis is reported on one 18-layer model. No claim is made about whether the same heads exist or are placed identically in larger models or at frontier scale ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **No quantification on oversampling.** The one-paragraph SAE-oversampling note states the qualitative effect (more granular features) but does not quantify the trade-off — e.g., what is lost elsewhere when training-data mass is reallocated ([circuits-updates-sept-2024](circuits-updates-sept-2024.md)).
- **Successor-head function vs. attribution.** The post identifies which heads implement succession but does not attribute downstream model outputs to them via causal interventions; that's left implicit.

## Connections

- **New earliest ingested source overall in the wiki** (2024-10-01), 15 days before the prior anchor [features-as-classifiers](features-as-classifiers.md) (2024-10-16). Replaces the prior anchor's "earliest ingested source overall" status; [features-as-classifiers](features-as-classifiers.md) remains the **earliest ingested SAE-as-classifier-substrate** source.
- **Methodological predecessor of [features-as-classifiers](features-as-classifiers.md).** [features-as-classifiers](features-as-classifiers.md) cites this update as the source of its **synthetic-biology data oversampling** approach during SAE training ("methodology referenced as the Anthropic Circuits Updates September Update") and uses the **same 18-layer transformer** ("from prior Anthropic work — Investigating Successor Heads") as its classification base ([features-as-classifiers](features-as-classifiers.md)). The two posts share the Transformer Circuits Thread venue and the "preliminary lab-meeting" framing.
- **Authorship overlap with the named-direction methodology line.** Joshua Batson appears on the byline here and on the [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25) byline 24 days later — placing him at the founding of both the **circuit-shaped attention-head analysis line** (this paper, successor heads → OV circuit → ICA-based identification) and the **named-direction-as-trait-controller line** in the wiki. Jack Lindsey, the editor of this update, edits the later [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md) (2025-02-20) Transformer Circuits Update.
- **First ingested non-feature interpretability artifact.** Every other ingested interpretability source in the wiki uses **features** (SAE features, persona vectors, emotion vectors, the Assistant Axis, transcoder features feeding attribution graphs) as the unit of analysis. This paper analyzes **attention heads and their OV circuits** directly — the substrate that the later [Tracing the thoughts of a large language model](tracing-thoughts-language-model.md) (2025-03-27) circuit-tracing methodology consumes alongside features. Successor heads are an instance of what Anthropic's later attribution-graph work treats as a graph node.
- **No connection to Claude (the deployed model).** The 18-layer model is small and Anthropic-internal; no claim is made that this is a frontier Claude internal nor that the same head decomposition holds in production Claude. Compare [diff-tool](diff-tool.md), [open-source-circuit-tracing](open-source-circuit-tracing.md), and [persona-vectors](persona-vectors.md), which deliberately work on open-weight non-Claude models.

## Sources

- [circuits-updates-sept-2024](circuits-updates-sept-2024.md) — this article (Anthropic landing page + Transformer Circuits Thread post).
