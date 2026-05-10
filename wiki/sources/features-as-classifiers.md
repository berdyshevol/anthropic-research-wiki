---
type: source
title: "Using dictionary learning features as classifiers"
slug: features-as-classifiers
created: 2026-05-10
updated: 2026-05-10
url: https://www.anthropic.com/research/features-as-classifiers
published: 2024-10-16
fetched: 2026-05-10
category: Interpretability
authors: Trenton Bricken, Jonathan Marcus, Siddharth Mishra-Sharma, Meg Tong, Ethan Perez, Mrinank Sharma, Kelley Rivoire, Thomas Henighan; edited by Adam Jermyn
sources: [features-as-classifiers]
tags: [interpretability, sparse-autoencoders, classifiers, safeguards]
---

# Using dictionary learning features as classifiers

> The Anthropic landing page is a stub framing the work as preliminary lab-meeting notes from the Anthropic interpretability team and linking out to the Transformer Circuits post that contains the substantive results.

Preliminary experiments from the Anthropic interpretability team on whether **features extracted via dictionary learning ([sparse autoencoders](../concepts/sparse-autoencoders.md))** can serve as inputs to classifier models. With this paper the wiki gains its **earliest ingested source overall** (2024-10-16), predating [Sabotage evaluations for frontier models](sabotage-evaluations.md) (2024-10-18) by 2 days, [Developing a computer use model](developing-computer-use.md) (2024-10-22) by 6 days, and the prior earliest interpretability anchor in the named-direction line — [Evaluating feature steering](evaluating-feature-steering.md) (2024-10-25) — by 9 days. It also predates the prior earliest ingested **SAE-as-deployment-substrate** anchor (the 34M-parameter SAE on Claude 3 Sonnet from [evaluating-feature-steering](evaluating-feature-steering.md)) and is the wiki's earliest ingested **SAE-features-as-classifier-input** source.

## TL;DR

The Anthropic interpretability team trains a sparse autoencoder on the residual stream of an 18-layer transformer and uses the resulting feature dictionary as input to harmful-content (bioweapon-prompt) classifiers. Linear classifiers on SAE features with **max-pooling** aggregation match — and sometimes slightly exceed — raw-activation baselines on synthetic test sets, but underperform on a held-out human-expert dataset (where **last-token** aggregation is preferred). Decision trees on features are less accurate but **"particularly interpretable"**; feature visualizations surface **spurious correlations** in labeled training data, which can in turn be turned into adversarial attacks. The team frames raw-activation classifiers as a **"strong baseline"** when performance is prioritized over interpretability and presents the entire result as preliminary lab-meeting work inviting external input ([features-as-classifiers](features-as-classifiers.md)).

## Key claims

- **SAE features can be inputs to classifiers.** Linear classifiers on SAE feature activations (with max-pooling aggregation) match or modestly exceed raw-activation linear classifiers on synthetic in-distribution and synthetic-different-generator held-out sets ([features-as-classifiers](features-as-classifiers.md)).
- **Decision trees on features sacrifice accuracy for interpretability.** Tree splits land on individual named features, making the classifier's logic auditable, but accuracy is below the linear classifier on either feature or raw-activation inputs ([features-as-classifiers](features-as-classifiers.md)).
- **Feature visualizations surface dataset artifacts.** The visualizations of the features driving classification reveal **spurious correlations** in the labeled training data — patterns the labeling process accidentally tracks ([features-as-classifiers](features-as-classifiers.md)).
- **Spurious correlations can be turned into adversarial attacks.** Once an unintended driver feature is identified, an attacker can craft inputs that activate it without containing the targeted harmful content, fooling the classifier ([features-as-classifiers](features-as-classifiers.md)).
- **Raw-activation classifiers remain a "strong baseline"** when performance is prioritized over interpretability ([features-as-classifiers](features-as-classifiers.md)).
- **Aggregation is dataset-dependent.** Max-pooling is best on synthetic data; **last-token** aggregation is best on the human-expert held-out dataset ([features-as-classifiers](features-as-classifiers.md)).
- **Pipeline conventions are load-bearing.** Consistent inclusion of the **Human/Assistant chat-format tags** across SAE training and classifier inputs, and oversampling of domain-relevant (synthetic biology) data during SAE training, are both reported as critical for downstream performance ([features-as-classifiers](features-as-classifiers.md)).

## Methods / setup

- **Base model.** An 18-layer transformer from prior Anthropic work ("Investigating Successor Heads"); classification operates on **middle-residual-stream** activations ([features-as-classifiers](features-as-classifiers.md)).
- **Sparse autoencoder.** Dictionary learning on the middle residual stream, with **oversampling of domain-relevant (synthetic biology) data** during SAE training (methodology referenced as the Anthropic Circuits Updates "September Update") ([features-as-classifiers](features-as-classifiers.md)).
- **Task.** Bioweapon-related prompt classification; the SAE feature space is repurposed as the input space for a runtime safeguard.
- **Classifiers.**
  - **Feature-based linear classifier:** L1-regularized — produces a sparse weight vector over features, so the active features are a small inspectable set.
  - **Raw-activation baseline:** L2-regularized linear classifier on middle-residual activations.
  - **Decision trees on features:** more aggressively interpretable alternative; each split corresponds to a single feature ([features-as-classifiers](features-as-classifiers.md)).
- **Aggregation strategies compared:** **last-token** vs. **max-pooling** across the context window ([features-as-classifiers](features-as-classifiers.md)).
- **Evaluation datasets:** within-distribution synthetic validation split, plus three held-out sets — synthetic from a different generator model, multilingual / encoded variants, and **human-expert-written questions** ([features-as-classifiers](features-as-classifiers.md)).

## Findings

- **Synthetic distributions: features ≈ raw-activations.** With max-pooling, the feature linear classifier shows "similar — or perhaps slightly stronger — performance than raw-activations" on the synthetic in-distribution split and on the synthetic-different-generator held-out set ([features-as-classifiers](features-as-classifiers.md)).
- **Human-expert distribution: last-token activations win.** On the hardest held-out distribution shift, **last-token aggregation outperforms max-pooling**, and feature classifiers no longer dominate raw-activations ([features-as-classifiers](features-as-classifiers.md)).
- **Decision trees: less accurate, more interpretable.** Each tree split corresponds to a specific feature direction with an activation visualization, making the classifier auditable in a way the linear classifier's weights alone are not ([features-as-classifiers](features-as-classifiers.md)).
- **Spurious-correlation discovery via visualizations.** Feature inspection on positives reveals labeling artifacts — patterns the dataset's authors did not intend the classifier to depend on ([features-as-classifiers](features-as-classifiers.md)).
- **Adversarial attacks follow.** Inputs constructed to activate the spurious feature without containing the targeted harmful content fool the classifier — presented as a *consequence* of the interpretability gain rather than a flaw of feature-based classification ([features-as-classifiers](features-as-classifiers.md)).

## Open questions / limitations

- **Interpretability vs. performance trade-off unresolved.** The paper does not claim feature classifiers dominate raw-activation classifiers — only that they are competitive on some distributions while being more interpretable. Whether the interpretability gain justifies the added complexity is left to the reader's deployment context ([features-as-classifiers](features-as-classifiers.md)).
- **Distribution-shift weakness.** On the human-expert held-out dataset (the most realistic distribution), feature classifiers underperform — limiting the practical case for them as drop-in replacements for raw-activation classifiers ([features-as-classifiers](features-as-classifiers.md)).
- **Adversarial-robustness suite missing.** The paper exhibits one adversarial-attack construction route (via the visualized spurious feature) but does not run a systematic adversarial benchmark comparing feature- and raw-activation classifiers ([features-as-classifiers](features-as-classifiers.md)).
- **Scale.** Only an 18-layer transformer with one SAE; no frontier-Claude or multi-domain replication ([features-as-classifiers](features-as-classifiers.md)).
- **Status disclaimer.** Authors explicitly frame this as "thoughts shared at a lab meeting" — preliminary experiments inviting researcher input rather than final results ([features-as-classifiers](features-as-classifiers.md)).

## Connections

- **Earliest ingested SAE source in the wiki.** Predates the prior anchor for in-Claude SAE deployment — [evaluating-feature-steering](evaluating-feature-steering.md) (2024-10-25, 34M-parameter SAE on Claude 3 Sonnet, the founding [feature steering](../concepts/feature-steering.md) paper) — by 9 days. The two papers occupy adjacent niches in the SAE-application space: this one uses SAE features as **classifier inputs**, [evaluating-feature-steering](evaluating-feature-steering.md) uses SAE features as **steering directions**. Both treat SAE feature directions as the substrate; they differ in what is done with them downstream ([features-as-classifiers](features-as-classifiers.md), [evaluating-feature-steering](evaluating-feature-steering.md)). See [sparse autoencoders](../concepts/sparse-autoencoders.md).
- **Earliest ingested predecessor of SAE-feature-classification as a runtime safeguard.** The "internal probe classifiers" added to [Constitutional Classifiers](../concepts/constitutional-classifiers.md)++ in [next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md) (2026-01-09) read [Claude](../entities/claude.md)'s neural activations to capture "Claude's gut intuitions" about harmful content — a deployed-at-frontier-scale descendant of the architectural pattern explored here on an 18-layer model. That production line uses raw activations rather than SAE-feature decompositions, consistent with this paper's "raw-activation classifiers remain a strong baseline" finding when interpretability is not the priority ([next-generation-constitutional-classifiers](next-generation-constitutional-classifiers.md), [features-as-classifiers](features-as-classifiers.md)).
- **Earliest ingested empirical statement of the "interpretability surfaces dataset/feature artifacts that can be turned into adversarial attacks" concern.** Subsequent named-direction work picks this thread up under the **"label ≠ behavior"** framing — [evaluating-feature-steering](evaluating-feature-steering.md)'s cross-domain off-target effects (Gender bias awareness feature *increases* gender bias by 10%) is the steering-side analog of the classifier-side spurious-correlation finding here. Both reduce to: an automated label for a feature reflects activation contexts, not behavioral effect under intervention ([features-as-classifiers](features-as-classifiers.md), [evaluating-feature-steering](evaluating-feature-steering.md)).
- **Decision-tree-on-features as the most aggressively interpretable substrate.** The wiki has no other ingested source that uses feature-based decision trees; this is the lone instance of that primitive so far. The interpretability team's later **circuit-tracing / attribution-graphs** methodology ([tracing-thoughts-language-model](tracing-thoughts-language-model.md), 2025-03-27) is the next ingested step toward graph-shaped interpretability with similar inspection ergonomics, though for a different question (per-output computation rather than classification rule) ([features-as-classifiers](features-as-classifiers.md), [tracing-thoughts-language-model](tracing-thoughts-language-model.md)).
- **Authorship overlap with the crosscoder line.** Trenton Bricken, Siddharth Mishra-Sharma, Adam Jermyn, and others on this byline also appear in the core Anthropic Interpretability Team byline of [Insights on Crosscoder Model Diffing](crosscoder-model-diffing.md) (2025-02-20, ~4 months later). The two papers share the same Transformer Circuits venue and the same "preliminary update" framing ([features-as-classifiers](features-as-classifiers.md), [crosscoder-model-diffing](crosscoder-model-diffing.md)).

## Sources

- [features-as-classifiers](features-as-classifiers.md) — this article (Anthropic landing page + Transformer Circuits Thread post).
