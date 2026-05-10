---
type: source
title: "Circuits Updates – August 2024"
slug: circuits-updates-august-2024
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/circuits-updates-august-2024
published: 2024-09-06
fetched: 2026-05-10
category: Interpretability
authors: Jack Lindsey, Hoagy Cunningham, Tom Conerly (Interpretability Evals for Dictionary Learning); Adly Templeton, Tom Conerly, Jack Lindsey, Hoagy Cunningham, Andrew Persic (Interpretability Evals Case Study); Self-explaining SAE Features authors not separately enumerated in fetched excerpt; Adly Templeton (editor)
sources: [circuits-updates-august-2024]
tags: [interpretability, sparse-autoencoders, sae-evals, transformer-circuits-thread]
---

# Circuits Updates – August 2024

> The Anthropic landing page is a stub pointing to the Transformer Circuits Thread post (https://transformer-circuits.pub/2024/august-update/index.html) where the substantive content lives. The framing is explicit: "treat these results like those of a colleague sharing some thoughts or preliminary experiments for a few minutes at a lab meeting, rather than a mature paper."

A three-section update from the Anthropic interpretability team. All three sections concern **how to evaluate whether [SAE](../concepts/sparse-autoencoders.md) features are interpretable** — the first defines two evaluation methods using Claude as the judge, the second applies those methods to compare six SAE variants at scale, and the third introduces self-explaining features as a complementary evaluation primitive.

This paper is the **wiki's third-earliest ingested source overall** (2024-09-06). Earlier sibling Transformer Circuits Updates: [Circuits Updates – June 2024](circuits-updates-june-2024.md) (2024-06-28, ~70 days earlier; same Cunningham / Conerly authors on Section 1) — replicates L0/MSE-tradeoff claims for **Gated** and **TopK** SAE variants over standard L1 and **explicitly defers the interpretability comparison** that this update closes — and [Circuits Updates – July 2024](circuits-updates-july-2024.md) (2024-07-31, ~37 days earlier; Olah / Jermyn / Turner / Pearce / Bricken / Batson) — establishes the "dark matter" upper-bound caveat and the specificity ↔ sensitivity distinction that this update's specificity-side methodology sits next to. This update closes the **interpretability-comparison gap** the June 2024 update flagged and sits 25 days before [Circuits Updates – September 2024](circuits-updates-sept-2024.md) (2024-10-01), the head-level + SAE-oversampling sibling.

## TL;DR

Three preliminary results from the Anthropic interpretability team, all organized around evaluating SAE feature quality via Claude as judge. (1) **Interpretability Evals for Dictionary Learning** introduces two evaluation methods — **contrastive eval** (predict which of two prompts activates a feature, given activation evidence) and **sort eval** (decide which of two similar features fires on a given example, in random and nearest-neighbor variants). (2) **Interpretability Evals Case Study** applies them to six SAE variants (Vanilla, TopK, TopK_fixed, Gated, Tanh, Jump_relu) trained at ~260K features × ~400M tokens on a medium non-frontier model, using Claude 3 Haiku as the evaluator; the headline metric is **"sort eval, on randomly selected pairs."** (3) **Self-explaining SAE features** has Claude generate natural-language explanations of features from their activation evidence, closing the loop with the contrastive-eval primitive.

## Key claims

- **Quantified autointerpretability is operationalizable.** Reconstruction loss + L0 sparsity alone do not say whether SAE features are *interpretable*. Two evaluation methods — contrastive eval and sort eval — let Claude predict feature behavior from visualization-style evidence; scores improve with training tokens and feature count and correlate with SAE eval loss, supporting their use as quality measures ([circuits-updates-august-2024](circuits-updates-august-2024.md)).
- **Sort eval (random pairs) is a reliable single-number SAE quality measure.** Of the candidate metrics that survived correlation against eval loss in the case study, the headline survivor is sort eval on randomly selected pairs ([circuits-updates-august-2024](circuits-updates-august-2024.md)).
- **Six SAE variants compared on the same eval substrate.** Vanilla, TopK, TopK_fixed, Gated, Tanh, Jump_relu — at ~260K features and ~400M training tokens on a medium non-frontier model. JumpReLU could not be reproduced in this setup; the team suspects setup-specific differences from the published recipe ([circuits-updates-august-2024](circuits-updates-august-2024.md)).
- **Self-explaining features close the eval loop.** Claude generates natural-language explanations of a feature from activation evidence; the explanations can themselves be fed back into contrastive evaluations as the "concept" side. This complements the methods in Section 1 ([circuits-updates-august-2024](circuits-updates-august-2024.md)).
- **Interpretability is one notion among many.** The post is explicit that these evals capture only one notion of interpretability — a "nebulous concept" that needs a diverse evaluation suite ([circuits-updates-august-2024](circuits-updates-august-2024.md)).

## Methods / setup

- **Base model.** A medium-sized non-frontier internal language model (not specified to be the same 18-layer transformer used by the September 2024 update and [features-as-classifiers](features-as-classifiers.md)). SAE training is on this model's activations.
- **SAE scale per variant.** ~260,000 features per SAE; ~400M training tokens.
- **Hyperparameter sweeps.** Feature count, training tokens, regularization coefficient.
- **Evaluator model.** Claude 3 Haiku — first ingested deployment of Claude as the judge for a quantified autointerpretability eval, four months before [features-as-classifiers](features-as-classifiers.md) and ~10 months before [auditing-hidden-objectives](auditing-hidden-objectives.md) build SAE-feature-analysis tooling that uses Claude to interpret features in deployed audits.
- **Contrastive eval substrate.** A manually-authored list of 80+ concepts (e.g., "photosynthesis," "sarcasm," "democracy") forming concept pairs; Claude is shown dataset examples where a feature activates strongly (string fragments + per-token activation scores) and asked which of two contrastive prompts would activate it.
- **Sort eval substrate.** Two features are presented along with one example; Claude is asked which feature would activate. Random-pair version (easier, broad coverage) and nearest-neighbor-pair version (harder, samples from the same concept neighborhood).
- **Validation checks.** Manual review confirms incorrect guesses tend to reflect genuinely difficult cases; chain-of-thought traces show sensible reasoning over activation evidence; scores improve monotonically with training tokens / feature count; metrics correlate with SAE eval loss (reconstruction + sparsity).

## Findings

- **Sort eval (random pairs) survives as the recommended single-number metric.** Out of the candidate metric suite (raw and activation-weighted contrastive scores; sort eval random and nearest-neighbor variants), three metrics correlate cleanly with SAE eval loss; sort eval on randomly selected pairs is the headline survivor.
- **Quality scales with the obvious knobs.** SAE eval scores rise with training-token count and feature count, validating the metric design.
- **JumpReLU could not be reproduced** in the team's setup, suspected to be infrastructure or model-specific divergence from the published recipe rather than a fundamental issue with the variant.
- **Self-explaining features as a closing-the-loop primitive.** Claude's natural-language explanations can be re-used as inputs to contrastive eval — turning the eval pipeline into an end-to-end interpretation generator + verifier.

## Open questions / limitations

- **Status disclaimer.** The team is explicit the results are "thoughts shared at a lab meeting" — preliminary work-in-progress rather than mature results ([circuits-updates-august-2024](circuits-updates-august-2024.md)).
- **One notion of interpretability.** The authors flag that quantified autointerpretability is "a nebulous concept" and that diverse evaluation is needed; these evals are a partial signal, not a definition ([circuits-updates-august-2024](circuits-updates-august-2024.md)).
- **Concept list is "rough first-pass."** The 80+ concept seed list for contrastive eval is manually authored and described as a first-pass effort.
- **Scale.** Results are on a medium-sized non-frontier internal model; generalization to frontier-scale SAEs (e.g., the 34M-parameter Claude 3 Sonnet SAE in [evaluating-feature-steering](evaluating-feature-steering.md)) is not claimed.
- **JumpReLU reproduction failure.** Cause is suspected setup-specific; the negative result is reported but not diagnosed.
- **Section 3 fidelity.** The fetched HTML excerpt did not capture the full Self-explaining SAE Features section; the wiki write-up here is based on the preserved overview. The Transformer Circuits Thread URL has the complete text.

## Connections

- **New earliest ingested source overall in the wiki** (2024-09-06), 25 days before the prior anchor [Circuits Updates – September 2024](circuits-updates-sept-2024.md) (2024-10-01). Both are Transformer Circuits Thread updates from the same team with the same "lab-meeting" framing; this update establishes the **evaluation methodology** for SAE features (contrastive eval, sort eval, self-explaining features), the September 2024 update establishes the **training-data lever** (oversampling) and pivots to head-level analysis (successor heads).
- **Author overlap with the [features-as-classifiers](features-as-classifiers.md) line.** Adly Templeton (editor here) — Adam Jermyn edited [features-as-classifiers](features-as-classifiers.md) ~6 weeks later; both papers are core Anthropic Interpretability Team output. The [features-as-classifiers](features-as-classifiers.md) bioweapon-prompt classifier inherits the **Claude-as-judge-of-feature-meaning** primitive that this update operationalizes — though that paper's specific use is for spurious-correlation discovery rather than systematic eval.
- **Author overlap with the [crosscoder model diffing](../concepts/model-diffing.md) line.** Jack Lindsey (Section 1 author here) edits the later [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md) (2025-02-20) Transformer Circuits Update; the crosscoder update's diagnosis of capacity competition between shared and exclusive latents is a downstream concern about *what* SAE/crosscoder features mean, sitting on top of the eval methodology this paper introduces.
- **First ingested deployment of Claude as a feature-interpretation judge.** Claude 3 Haiku as evaluator predates by months the use of SAE feature analysis as a deployed alignment-audit tool in [auditing-hidden-objectives](auditing-hidden-objectives.md) (2025-03-13) — where the best blue team won the blind game in 90 minutes using SAE feature analysis. The Section 1 / Section 3 Claude-as-judge methodology is the lower-stakes ancestor of that audit primitive.
- **No connection to deployed Claude.** The base model is described only as "medium-sized non-frontier"; no claim is made that the evaluation methodology has been re-run at frontier scale. Compare [evaluating-feature-steering](evaluating-feature-steering.md), which deploys an SAE on Claude 3 Sonnet directly.
- **Sister Transformer Circuits Update.** [Circuits Updates – September 2024](circuits-updates-sept-2024.md) is the chronological successor by 25 days, with overlapping authorship (Jack Lindsey edits both updates).

## Sources

- [circuits-updates-august-2024](circuits-updates-august-2024.md) — this article (Anthropic landing page + Transformer Circuits Thread post).
